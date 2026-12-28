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
local pick_desktop, open_desktop

if platform == "Android" then
	ffi.cdef[[
		void *SDL_IOFromFile(const char *, const char *);
		size_t SDL_ReadIO(void *, void *, size_t);
		int SDL_GetIOStatus(void *);
		bool SDL_CloseIO(void *);
		enum { SDL_IO_STATUS_EOF = 2 };
	]]
end

if platform == "Windows" then
	ffi.cdef[[
		int __stdcall WideCharToMultiByte(unsigned int, uint32_t, const wchar_t *, int, char *, int, const char *, int *);
		void *__stdcall GetActiveWindow(void);
		int __stdcall GetOpenFileNameW(void *);
		uint32_t __stdcall CommDlgExtendedError(void);
		void *SDL_RWFromFile(const char *, const char *);
		int64_t SDL_RWsize(void *);
		int64_t SDL_RWseek(void *, int64_t, int);
		size_t SDL_RWread(void *, void *, size_t, size_t);
		int SDL_RWclose(void *);
	]]

	local OpenFileName = ffi.typeof([[
		struct {
			uint32_t lStructSize;
			void *hwndOwner, *hInstance;
			const wchar_t *lpstrFilter;
			wchar_t *lpstrCustomFilter;
			uint32_t nMaxCustFilter, nFilterIndex;
			wchar_t *lpstrFile;
			uint32_t nMaxFile;
			wchar_t *lpstrFileTitle;
			uint32_t nMaxFileTitle;
			const wchar_t *lpstrInitialDir, *lpstrTitle;
			uint32_t Flags;
			uint16_t nFileOffset, nFileExtension;
			const wchar_t *lpstrDefExt;
			intptr_t lCustData;
			void *lpfnHook;
			const wchar_t *lpTemplateName;
			void *pvReserved;
			uint32_t dwReserved, FlagsEx;
		}
	]])

	function pick_desktop()
		local dialog = ffi.load("comdlg32")
		local name = ffi.new("wchar_t[32768]")
		local filter = FW.wide("ZIP (*.zip)\0*.zip\0")
		local opts = OpenFileName()
		opts.lStructSize = ffi.sizeof(opts)
		opts.hwndOwner = ffi.load("user32").GetActiveWindow()
		opts.lpstrFilter = filter
		opts.lpstrFile = name
		opts.nMaxFile = ffi.sizeof(name) / ffi.sizeof("wchar_t")
		opts.Flags = 0x8180c

		if dialog.GetOpenFileNameW(opts) == 0 then
			return nil, dialog.CommDlgExtendedError() ~= 0
		end

		local size = ffi.C.WideCharToMultiByte(65001, 0, name, -1, nil, 0, nil, nil)
		local path = ffi.new("char[?]", size)
		ffi.C.WideCharToMultiByte(65001, 0, name, -1, path, size, nil, nil)

		return ffi.string(path)
	end

	function open_desktop(path)
		local sdl = ffi.load("SDL2")
		local file = sdl.SDL_RWFromFile(path, "rb")

		if file == nil then
			return nil
		end

		return tonumber(sdl.SDL_RWsize(file)), function(offset, length)
			if sdl.SDL_RWseek(file, offset, 0) == offset then
				local buffer = ffi.new("char[?]", length)

				if sdl.SDL_RWread(file, buffer, 1, length) == length then
					return ffi.string(buffer, length)
				end
			end
		end, function()
			sdl.SDL_RWclose(file)
		end
	end
else
	function pick_desktop()
		local command

		if platform == "Linux" then
			command = [[
				if command -v zenity >/dev/null; then
					zenity --file-selection --file-filter='ZIP | *.zip *.ZIP' --file-filter='*'
				elif command -v kdialog >/dev/null; then
					kdialog --getopenfilename . '*.zip *.ZIP|ZIP'
				else
					exit 127
				fi
				[ "$?" = 1 ] && echo
			]]
		elseif platform == "OS X" then
			command = [[osascript -e 'try' -e 'POSIX path of (choose file of type {"com.pkware.zip-archive"})' -e 'on error number -128' -e 'return ""' -e 'end try']]
		else
			return nil, true
		end

		local pipe = io.popen(command)
		if not pipe then
			return nil, true
		end

		local path = pipe:read("*l")
		pipe:close()

		return path ~= "" and path or nil, path == nil
	end

	function open_desktop(path)
		local file = io.open(path, "rb")

		if not file then
			return nil
		end

		return file:seek("end"), function(offset, length)
			if file:seek("set", offset) then
				return file:read(length)
			end
		end, function()
			file:close()
		end
	end
end

---@param cancelled function
---@return string|nil, boolean|nil
function plugin_file.pick(cancelled)
	if not (love.window.showFileDialog and FS.openNativeFile) then
		return pick_desktop()
	end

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
	local size, read_at, close
	local cache

	if FS.openNativeFile then
		local file = FS.openNativeFile(path, "r")

		if not file then
			return false, "open"
		end

		size = file:getSize()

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

		read_at = function(offset, length)
			if file:seek(offset) then
				return file:read(length)
			end
		end
		close = function()
			file:close()
		end
	else
		size, read_at, close = open_desktop(path)
	end

	if not close then
		return false, "open"
	end

	local ok, err, reason = false, "open", nil

	if size and size >= 0 then
		ok, err, reason = zip.unzip_reader(size, read_at, output_dir, options)
	end

	close()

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
