local FS = love.filesystem
local ffi = require("ffi")
local zip = require("lib.zip")
local FW = require("dove_modules.file_worker")
local json = require("lib.json")
local paths = require("plugin.all.plugin_paths")
local platform = IS_ANDROID and "Android" or love.system.getOS()
local plugin_file = {
	download_path = "tmp/plugin_store_download.zip",
	sync = {}
}

if platform == "Android" then
	ffi.cdef[[
		void *SDL_IOFromFile(const char *, const char *);
		size_t SDL_ReadIO(void *, void *, size_t);
		int SDL_GetIOStatus(void *);
		bool SDL_CloseIO(void *);
		enum { SDL_IO_STATUS_EOF = 2 };
	]]
end

---@param cancelled function
---@return string|nil, boolean|nil
function plugin_file.pick(cancelled)
	local result
	local options = {}

	if platform ~= "Android" then
		options.filters = {
			ZIP = "zip"
		}
	end

	love.window.showFileDialog("openfile", function(files, filter, err)
		result = err and {
			failed = true
		} or {
			path = files[1]
		}
	end, options)

	while not result and not cancelled() do
		coroutine.yield()
	end

	return result and result.path, result and result.failed
end

---@param path string
---@param output_dir string
---@param options table
---@return boolean, string|nil
function plugin_file.extract(path, output_dir, options)
	local cache
	local file = FS.openNativeFile(path, "r")

	if not file then
		return false, "open"
	end

	local size = file:getSize()

	if not size or size <= 0 or not file:seek(0) then
		file:close()

		if platform ~= "Android" then
			return false, "open"
		end

		local loaded, sdl = pcall(ffi.load, "libSDL3.so")
		local stream = loaded and sdl.SDL_IOFromFile(path, "rb") or nil

		if stream == nil then
			return false, "open"
		end

		cache = output_dir .. ".zip"
		local output = FS.createDirectory("tmp") and FS.openFile(cache, "w")

		if not output then
			sdl.SDL_CloseIO(stream)

			return false, "write"
		end

		local buffer = ffi.new("uint8_t[?]", 1024 * 1024)
		local failure
		size = 0

		while not failure do
			local count = tonumber(sdl.SDL_ReadIO(stream, buffer, ffi.sizeof(buffer)))

			if count == 0 then
				if sdl.SDL_GetIOStatus(stream) ~= ffi.C.SDL_IO_STATUS_EOF then
					failure = "open"
				end

				break
			end

			size = size + count

			if not options.on_progress(0, 1) then
				failure = "cancelled"
			elseif not output:write(ffi.string(buffer, count)) then
				failure = "write"
			end
		end

		sdl.SDL_CloseIO(stream)
		local saved = output:close()

		if failure or not saved then
			FS.remove(cache)

			return false, failure or "write"
		end

		file = FS.openFile(cache, "r")
		if not file then
			FS.remove(cache)

			return false, "open"
		end
	end

	local function read_at(offset, length)
		if file:seek(offset) then
			return file:read(length)
		end
	end

	local ok, err, reason = zip.unzip_reader(size, read_at, output_dir, options)
	file:close()

	if cache then
		FS.remove(cache)
	end

	return ok, reason or err
end

local cover_pattern = "^cover%..+"

function plugin_file.is_cover_file(name)
	return name:lower():match(cover_pattern) ~= nil
end

function plugin_file.sync.inspect(stage, expected)
	local dir, entry
	local dirs = {stage}
	local first = 1

	for depth = 1, expected and 4 or 1 do
		local last = #dirs

		for i = first, last do
			for _, name in ipairs(FS.getDirectoryItems(dirs[i])) do
				local child = dirs[i] .. "/" .. name

				if name ~= "__MACOSX" and FS.getInfo(child, "directory") then
					dirs[#dirs + 1] = child
				end
			end
		end

		first = last + 1
	end

	for _i, candidate in ipairs(dirs) do
		local metadata = candidate .. "/config.lua"

		if FS.getInfo(metadata, "file") then
			local id = expected

			if not expected then
				local source = FS.read(metadata) or ""

				id = source:match([=[%f[%w_]entry%s*=%s*["']([^"']+)["']]=]) or source:match([=[%[%s*["']entry["']%s*%]%s*=%s*["']([^"']+)["']]=])
			end

			local safe = id and id:lower() ~= "config" and not id:find('[<>:"/\\|?*%c]') and not id:find("^[. ]") and not id:find("[. ]$")

			if safe and FS.getInfo(candidate .. "/" .. id .. ".lua", "file") then
				if entry then
					return false, "PLUGIN_MGR_ERR_MULTIPLE_PLUGINS"
				end

				dir, entry = candidate, id
			end
		end
	end

	if not entry then
		return false, "PLUGIN_MGR_ERR_PACKAGE_STRUCTURE"
	end

	local main_path = dir .. "/" .. entry .. ".lua"
	local main_source = FS.read(main_path)

	if not main_source or not load(main_source, "@" .. main_path, "t") then
		return false, "PLUGIN_MGR_ERR_PACKAGE_STRUCTURE"
	end

	local target = paths.plugin_dir(entry)
	local saved = paths.plugin_config_path(entry)
	local staged = dir .. "/" .. entry .. "_config.lua"
	local backup = "tmp/plugin_backup_" .. entry

	if FS.getInfo(backup) then
		return false, "PLUGIN_MGR_ERR_INSTALL_CONFLICT"
	end

	return {
		dir = dir,
		entry = entry,
		backup = FS.getInfo(target) and backup,
		metadata = FS.read(dir .. "/config.lua"),
		saved = FS.getInfo(saved, "file") and (FS.read(saved) or ""),
		staged = FS.getInfo(staged, "file") and (FS.read(staged) or "")
	}
end

function plugin_file.sync.install(job)
	if not FS.write(job.path .. "/config.lua", job.metadata) then
		return false, "metadata"
	end

	if job.config and not FS.write(job.staged_path, job.config) then
		return false, "config"
	end

	if job.backup and not FW.sync.move(job.target, job.backup) then
		return false, "move"
	end

	if not FW.sync.move(job.path, job.target) then
		if job.backup and not FW.sync.move(job.backup, job.target) then
			return false, "restore"
		end

		return false, "move"
	end

	if job.backup then
		FW.sync.remove_dir(job.backup)
	end

	return true
end

function plugin_file.sync.patch(stage, target)
	local manifest_path = stage .. "/_patch_manifest.json"
	local manifest = FS.read(manifest_path)
	local deleted = manifest and json.decode(manifest).deleted or {}

	for _, path in ipairs(deleted) do
		if path == "" or path:find("^/") or path:find("[:\\%c]") or path:find("//", 1, true) then
			return false
		end

		for part in path:gmatch("[^/]+") do
			if part:find("[. ]$") then
				return false
			end
		end
	end

	if manifest and not FS.remove(manifest_path) then
		return false
	end

	if not FW.sync.copy_dir(stage, target) then
		return false
	end

	for _, path in ipairs(deleted) do
		if not FW.sync.remove_dir(target .. "/" .. path) then
			return false
		end
	end

	return true
end

function plugin_file.inspect(stage, entry)
	return FW.run("dove_modules.plugin_file", "inspect", {stage, entry})
end

function plugin_file.install(job)
	return FW.run("dove_modules.plugin_file", "install", {job})
end

function plugin_file.patch(stage, target)
	return FW.run("dove_modules.plugin_file", "patch", {stage, target})
end

function plugin_file.hash_options(ignore)
	return {
		gitignore = ignore,
		exclude = "/.git\n/.backup\n/.tmp",
		exclude_root = cover_pattern
	}
end

return plugin_file
