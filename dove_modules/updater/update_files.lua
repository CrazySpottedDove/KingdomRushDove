local FS = love.filesystem
local FU = require("all.file_utils")
local FW = require("dove_modules.file_worker")
local index = require("dove_modules.updater.assets_index_bin")
local sync = {}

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

function sync.commit(dir, info, https_lib, opts)
	local assets = info.added_or_modified_assets
	local code = info.added_or_modified_files
	local total = #assets + #code + #info.deleted_files
	local warnings = {}
	local parents = {}

	for i = 1, #assets + #code do
		local asset = i <= #assets
		local path = asset and assets[i] or code[i - #assets]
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
		elseif path:match("[^/\\]+$") == https_lib then
			target = https_lib .. ".pending"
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
		if not opts.on_progress(i, total) then
			return false, "cancelled"
		end
	end

	for i, path in ipairs(info.deleted_files) do
		if FS.getInfo(path) and not FU.delete_file(path) then
			warnings[#warnings + 1] = path
		end
		if not opts.on_progress(#assets + #code + i, total) then
			return false, "cancelled"
		end
	end

	if info.target_commit_hash and not FU.write_file("current_version_commit_hash.txt", info.target_commit_hash) then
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
