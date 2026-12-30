local FS = love.filesystem
local FU = require("all.file_utils")
local FW = require("dove_modules.file_worker")
local index = require("dove_modules.updater.assets_index_bin")
local sync = {}
local version_file = "current_version_commit_hash.txt"

function sync.finish_download(part, path, size)
	if FW.sync.move(part, path) then
		return true
	end

	local data = FS.read(part)
	if not data or #data ~= size then
		return false, part
	end
	if not FS.write(path, data) then
		FS.remove(path)
		return false, path
	end
	FS.remove(part)
	return true
end

function sync.diff_assets(path)
	local remote = index.parse(FS.read(path))
	local ok, current = pcall(index.load, "_assets/assets_index.bin")
	local previous = ok and current and current.map or {}
	local files, changed = {}, {}

	for _, entry in ipairs(remote.entries) do
		local old = previous[entry.path]
		if not old or old.size ~= entry.size or old.sha256 ~= entry.sha256 then
			files[#files + 1] = entry.path
			changed[entry.path] = {
				size = entry.size,
				sha256 = entry.sha256
			}
		end
	end

	return files, changed
end

function sync.missing(dir, files)
	local missing = {}
	for _, path in ipairs(files) do
		local info = FS.getInfo(dir .. "/" .. path, "file")
		if not info or info.size == 0 then
			missing[#missing + 1] = path
		end
	end
	return missing
end

local function packed(roots, path)
	return roots and path:sub(-4) == ".lua" and roots[path:match("^([^/]+)/")]
end

function sync.stage_bundle(dir, files, roots)
	local bundle = FS.getSaveDirectory() .. "/" .. dir .. "/bundle_code.zip"
	local entries = FS.validateZip(bundle)
	if not entries then
		return false
	end

	local loose = {}
	for _, path in ipairs(files) do
		if not entries[path] then
			return false
		elseif not packed(roots, path) then
			loose[#loose + 1] = path
		end
	end
	if #loose == 0 then
		return true
	end

	local mount = dir .. "/bundle"
	if not FS.mountZip(bundle, mount) then
		return false
	end

	local ok = true
	for _, path in ipairs(loose) do
		local data = FS.read(mount .. "/" .. path)
		if not data or not FW.sync.write(dir .. "/code/" .. path, data) then
			ok = false
			break
		end
	end
	return FS.unmount(bundle) and ok
end

local function update_scripts(dir, info, changed, deleted)
	local archive = FS.getSource() .. "/scripts.zip"
	local output = archive .. ".tmp"
	local patch = info.script_bundle
	if next(changed) and not patch then
		patch = dir .. "/script_delta.zip"
		local files = {}
		for path in pairs(changed) do
			files[#files + 1] = path
		end
		local bytes, err = FS.createZip(dir .. "/code", files)
		if not bytes or not FS.write(patch, bytes) then
			return false, err or patch
		end
	end

	os.remove("scripts.zip.tmp")
	local source = patch and FS.getSaveDirectory() .. "/" .. patch
	local ok, err = FS.mergeZip(archive, source, output, deleted, changed)
	if not ok then
		return false, err
	end
	local files, reason = FS.validateZip(output)
	if not files then
		os.remove("scripts.zip.tmp")
		return false, reason
	end

	local replaced, failure = FS.replaceFile(output, archive)
	if not replaced then
		os.remove("scripts.zip.tmp")
	end
	return replaced, failure
end

function sync.commit(dir, info, opts)
	local hash = info.target_commit_hash
	if type(hash) ~= "string" or #hash ~= 40 or not hash:match("^%x+$") then
		return false, {
			key = "UPDATER_UI_ERR_UPDATE_VERSION",
			path = ""
		}
	end
	local assets = info.added_or_modified_assets
	local code = info.added_or_modified_files
	local total = #assets + #code + #info.deleted_files
	local warnings = {}
	local parents = {}
	local changed, deleted = {}, {}

	for i = 1, #assets + #code do
		local asset = i <= #assets
		local path = asset and assets[i] or code[i - #assets]
		if not asset and packed(info.script_roots, path) then
			changed[path] = path
		else
			local cache = dir .. (asset and "/assets/" or "/code/") .. path
			local content = FS.read(cache)
			if not content then
				return false, {
					key = asset and "UPDATER_UI_ERR_READ_ASSET_CACHE" or "UPDATER_UI_ERR_READ_CACHE",
					path = cache
				}
			end

			local target = path
			if asset then
				local expected = info.asset_index[path]
				if #content ~= expected.size or index.hash_string(content) ~= expected.sha256 then
					FS.remove(cache)
					return false, "资源校验失败: " .. path
				end
				target = "_assets/" .. path
			end

			local parent = target:match("(.+)[/\\]")
			if parent and not parents[parent] then
				FU.ensure_parent_dir(target)
				parents[parent] = true
			end
			if not FU.write_file(target, content) then
				return false, {
					key = asset and "UPDATER_UI_ERR_WRITE_ASSET" or "UPDATER_UI_ERR_WRITE_CODE",
					path = target
				}
			end
		end
		if not opts.on_progress(i, total) then
			return false, "cancelled"
		end
	end

	for i, path in ipairs(info.deleted_files) do
		if packed(info.script_roots, path) then
			deleted[#deleted + 1] = path
			local stale = io.open(path, "rb")
			if stale then
				stale:close()
				if not FU.delete_file(path) then
					return false, path
				end
			end
		elseif path ~= version_file and FS.getInfo(path) and not FU.delete_file(path) then
			warnings[#warnings + 1] = path
		end
		if not opts.on_progress(#assets + #code + i, total) then
			return false, "cancelled"
		end
	end

	if next(changed) or #deleted > 0 then
		local ok, err = update_scripts(dir, info, changed, deleted)
		if not ok then
			return false, err
		end
	end

	local output = version_file .. ".tmp"
	if not FU.write_file(output, hash) or not FS.replaceFile(output, version_file) then
		os.remove(output)
		return false, {
			key = "UPDATER_UI_ERR_UPDATE_VERSION",
			path = ""
		}
	end
	return warnings
end

return {
	sync = sync
}
