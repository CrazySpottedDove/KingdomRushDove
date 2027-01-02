local FS = love.filesystem
local ffi = require("ffi")
local FW = require("dove_modules.file_worker")
local json = require("lib.json")
local paths = require("plugin_paths")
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
---@param cache string
---@param options table
---@return boolean, string|nil
function plugin_file.copy_package(path, cache, options)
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

		return true
	end

	local output = FS.createDirectory("tmp") and FS.openFile(cache, "w")
	if not output then
		file:close()
		return false, "write"
	end
	local bytes, failure = 0, nil
	while bytes < size do
		local data = file:read(math.min(1024 * 1024, size - bytes))
		if not data or #data == 0 then
			failure = "open"
		elseif not output:write(data) then
			failure = "write"
		elseif not options.on_progress(bytes + #data, size) then
			failure = "cancelled"
		end
		if failure then
			break
		end
		bytes = bytes + #data
	end
	file:close()
	local saved = output:close()
	if failure or not saved then
		FS.remove(cache)
		return false, failure or "write"
	end
	return true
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

			if id and paths.valid_entry(id) and FS.getInfo(candidate .. "/" .. id .. ".lua", "file") then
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
		saved = FS.getInfo(saved, "file") and (FS.read(saved) or false),
		staged = FS.getInfo(staged, "file") and (FS.read(staged) or false)
	}
end

function plugin_file.sync.upload_hashes(entry, opts)
	local info, err = FW.sync.compute_hashes(paths.plugin_dir(entry), opts)
	if not info then
		return false, err
	end

	local seen = {}
	for name in pairs(info.hashes) do
		if name:find('[<>:"\\|?*%c]') or name:find("[. ]/") or name:find("[. ]$") then
			return false, {"PLUGIN_MGR_ZIP_PATH", name}
		end
		local key = name:lower()
		if seen[key] then
			return false, {"PLUGIN_MGR_ZIP_DUPLICATE", seen[key], name}
		end
		seen[key] = name
	end

	for _, required in ipairs({"config.lua", entry .. ".lua"}) do
		if not info.hashes[required] then
			return false, {"PLUGIN_MGR_ZIP_MISSING", required}
		end
	end
	return info
end

function plugin_file.sync.pack_upload(entry, files, opts)
	local data, err = FW.sync.zip(paths.plugin_dir(entry), files, opts)
	if not data then
		if err == "cancelled" then
			return false, err
		end
		return false, {"PLUGIN_MGR_ZIP_PACK_FAILED", err}
	end

	local main = entry .. ".lua"
	local entries, source, file
	if FS.validateZipData then
		entries, source, file = FS.validateZipData(data, main, function(done, total)
			return opts.on_progress(done, total, "validate")
		end)
	else
		local path = "tmp/plugin_upload.zip"
		local archive = FS.getSaveDirectory() .. "/" .. path
		local stage = "tmp/plugin_inspect"
		if FW.sync.write(path, data) then
			entries, source = FS.validateZip(archive)
			if entries and entries[main] then
				if FS.mountZip(archive, stage) then
					source = FS.read(stage .. "/" .. main)
					FS.unmount(archive)
				end
				if not source then
					entries = nil
				end
			end
		end
		FS.remove(path)
	end

	if not entries then
		if source == "cancelled" then
			return false, source
		end
		return false, {"PLUGIN_MGR_ERR_INVALID_ZIP", source, file}
	end
	if not opts.extra and (not entries["config.lua"] or not entries[main]) then
		return false, {"PLUGIN_MGR_ZIP_MISSING", not entries["config.lua"] and "config.lua" or main}
	end
	if entries[main] then
		local chunk, reason = load(source, "@" .. main, "t")
		if not chunk then
			return false, {"PLUGIN_MGR_ZIP_SCRIPT", main, reason}
		end
	end
	return data
end

function plugin_file.sync.inspect_zip(path, expected)
	local root = FS.getSaveDirectory() .. "/"
	local files = FS.validateZip(root .. path)
	local stage = "tmp/plugin_inspect"
	if not files or not FS.mountZip(root .. path, stage) then
		return false, "PLUGIN_MGR_ERR_INVALID_ZIP"
	end

	local info, err = plugin_file.sync.inspect(stage, expected)
	FS.unmount(root .. path)
	if not info then
		return false, err
	end

	if info.dir ~= stage then
		local prefix = info.dir:sub(#stage + 2) .. "/"
		local selected = {}
		for name in pairs(files) do
			if name:sub(1, #prefix) == prefix then
				selected[name] = name:sub(#prefix + 1)
			end
		end
		local temp = path .. ".root"
		FS.remove(temp)
		if not FS.mergeZip(nil, root .. path, root .. temp, {}, selected) or not FS.replaceFile(root .. temp, root .. path) then
			FS.remove(temp)
			return false, "PLUGIN_MGR_ERR_INSTALL_MOVE"
		end
	end
	info.archive = path
	return info
end

function plugin_file.sync.hash_zip(path)
	local hashes, err = FS.getZipHashes(FS.getSaveDirectory() .. "/" .. path)
	if not hashes then
		return false, err
	end
	return {
		hashes = hashes
	}
end

function plugin_file.sync.merge_zip(archive, patch, changed, deleted)
	local root = FS.getSaveDirectory() .. "/"
	local stage = "tmp/plugin_delta"
	local files = FS.validateZip(root .. patch)
	if not files or not files["_patch_manifest.json"] or not FS.mountZip(root .. patch, stage) then
		return false
	end
	local manifest = FS.read(stage .. "/_patch_manifest.json")
	FS.unmount(root .. patch)
	local removed = json.decode(manifest).deleted
	if type(removed) ~= "table" or #removed ~= #deleted then
		return false
	end
	for i, name in ipairs(deleted) do
		if name ~= removed[i] then
			return false
		end
	end
	local selected = {}
	for _, name in ipairs(changed) do
		if not files[name] or name == "_patch_manifest.json" then
			return false
		end
		selected[name] = name
	end
	local output = patch .. ".merged"
	FS.remove(output)
	if not FS.mergeZip(root .. archive, root .. patch, root .. output, deleted, selected) then
		return false
	end
	if not FS.replaceFile(root .. output, root .. patch) then
		FS.remove(output)
		return false
	end
	return true
end

function plugin_file.install_zip(package, state)
	local entry = package.entry
	local previous = paths.archive(entry)
	local target = previous or paths.plugin_dir(entry) .. ".zip"
	local backup = target .. ".krd-rollback"
	if previous then
		if FS.getInfo(backup) or not paths.unmount(entry) then
			return false, "move"
		end
		if not FW.sync.move(previous, backup) then
			paths.mount(entry, previous)
			return false, "move"
		end
	end

	local moved = FW.sync.move(package.archive, target)
	if moved and paths.mount(entry, target) and paths.set_state(entry, state) then
		if previous then
			FS.remove(backup)
		end
		return true
	end
	if moved then
		paths.unmount(entry)
		FS.remove(target)
	end
	if previous then
		if not FW.sync.move(backup, previous) then
			return false, "restore"
		end
		paths.mount(entry, previous)
	end
	return false, "move"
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
