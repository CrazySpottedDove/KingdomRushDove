if not love then
	local pipe = assert(io.popen("mktemp -d /tmp/krd-update-XXXXXXXX"))
	local tmp = assert(pipe:read())
	pipe:close()
	local sources = "all/file_utils.lua lib/klua/*.lua lib/hump/*.lua lib/json.lua lib/utf8_utils.lua dove_modules/network.lua dove_modules/file_worker.lua dove_modules/gitignore.lua dove_modules/updater/*.lua"
	local status = os.execute(("cp --parents %s %q && cp scripts/test/updater.lua %q/main.lua && cd %q && XDG_DATA_HOME=%q SDL_VIDEODRIVER=offscreen ALSOFT_DRIVERS=null EGL_PLATFORM=surfaceless GALLIUM_DRIVER=llvmpipe timeout 20s \"${LOVE:-love}\" ."):format(sources, tmp, tmp, tmp, tmp))
	local passed = os.remove(tmp .. "/passed")
	local files = assert(io.popen("find " .. tmp .. " -depth"))
	for path in files:lines() do
		assert(os.remove(path))
	end
	files:close()
	assert((status == 0 or status == true) and passed, "updater test failed")
	print("updater tests passed")
	return
end

function love.errorhandler(message)
	print(debug.traceback(message))
	return function()
		return 1
	end
end

local fs = love.filesystem
local json = require("lib.json")
local network = require("dove_modules.network")
local FU = require("all.file_utils")
local hash = require("dove_modules.updater.assets_index_bin").hash_string
local old, new = ("a"):rep(40), ("b"):rep(40)
local version = "current_version_commit_hash.txt"
local cache = "tmp/update_aaaaaaaa_bbbbbbbb"
local path = "test/data"
local payload = "good"
local header = love.data.pack("string", "<c4I2I2I4I8", "KRIR", 2, 0, 1, #payload) .. ("0"):rep(64)
local index = header .. love.data.pack("string", "<I2I2", 0, #path) .. path .. love.data.pack("string", "<I8", #payload) .. hash(payload)
index = index .. hash(index)
local bundles = {}
local resumed = false
local attempt = 0
local reinstall = "本次更新需要重新安装游戏本体，已拒绝增量更新。\n请下载并安装最新完整版本。"

function _(key)
	return key
end

package.loaded["all.storage"] = {}
package.loaded["lib.klove.font_db"] = {
	f = function()
		return love.graphics.getFont()
	end
}
package.loaded.version = {
	branch = "master"
}

function network.request(url, options)
	local body
	if attempt == 0 then
		assert(url == "local/commits" and json.decode(options.data).commit_hash == old)
		return {
			code = 409,
			body = reinstall
		}
	end
	if url == "local/commits" then
		body = json.encode({
			commits = {{
				message = "test"
			}},
			added_or_modified_files = {"src/sample.lua", version},
			deleted_files = {"obsolete"},
			target_commit_hash = new
		})
	elseif url:find("assets_index.bin", 1, true) then
		body = index
	elseif options.method == "POST" then
		local kind = assert(url:match("bundle/(%w+)$"))
		if kind == "code" then
			local files = json.decode(options.data).files
			assert(#files == 1 and files[1] == "src/sample.lua")
		end
		body = json.encode({
			bundle_id = kind,
			size = #bundles[kind]
		})
	else
		local kind = assert(url:match("id=(%w+)$"))
		body = bundles[kind]
		if options.headers.Range:match("^bytes=5%-") then
			resumed = true
			return {
				code = 206,
				body = body:sub(6),
				headers = {
					["Content-Range"] = ("bytes 5-%d/%d"):format(#body - 1, #body)
				}
			}
		end
	end
	return {
		code = 200,
		body = body
	}
end

local manager = require("dove_modules.updater.update_manager")

local function check_script_update()
	local sync = require("dove_modules.updater.update_files").sync
	local function hex(data)
		return love.data.encode("string", "hex", hash(data))
	end
	local roots = {
		src = true
	}
	local bundle = cache .. "/bundle_code.zip"
	local archive = fs.getSource() .. "/scripts.zip"
	local info = {
		script_roots = roots,
		script_bundle = bundle,
		added_or_modified_files = {"src/sample.lua", "loose.txt"},
		added_or_modified_assets = {},
		deleted_files = {"src/gone.lua"},
		target_commit_hash = new
	}
	local opts = {
		on_progress = function()
			return true
		end
	}
	assert(fs.createDirectory("base/src") and fs.createDirectory(cache))
	assert(fs.write("base/src/keep.lua", "keep"))
	assert(fs.write("base/src/gone.lua", "gone"))
	assert(fs.write("base/src/sample.lua", "original"))
	assert(FU.write_file("scripts.zip", assert(fs.createZip("base"))))
	assert(fs.mountZip(archive, "mounted_scripts"))
	assert(fs.createDirectory("delta/src"))
	assert(fs.write("delta/src/sample.lua", "updated") and fs.write("delta/loose.txt", "loose"))
	assert(fs.write(bundle, assert(fs.createZip("delta"))))
	assert(not sync.stage_bundle(cache, {"src/missing.lua"}, roots))
	assert(sync.stage_bundle(cache, info.added_or_modified_files, roots))
	assert(not fs.getInfo(cache .. "/code/src/sample.lua"))
	assert(sync.commit(cache, info, opts))
	assert(fs.read("mounted_scripts/src/sample.lua") == "original")
	assert(fs.unmount(archive))
	local hashes = assert(fs.getZipHashes(archive))
	assert(hashes["src/keep.lua"] == hex("keep") and hashes["src/sample.lua"] == hex("updated"))
	assert(not hashes["src/gone.lua"] and not hashes["loose.txt"] and fs.read("loose.txt") == "loose")
	assert(fs.read(version) == new and not fs.getInfo("src/sample.lua"))
	info.script_bundle = nil
	info.added_or_modified_files = {}
	info.deleted_files = {"src/sample.lua"}
	assert(sync.commit(cache, info, opts))
	assert(not fs.validateZip(archive)["src/sample.lua"])
	info.added_or_modified_files = {"src/fallback.lua"}
	info.deleted_files = {}
	info.target_commit_hash = old
	assert(fs.createDirectory(cache .. "/code/src"))
	assert(fs.write(cache .. "/code/src/fallback.lua", "fallback"))
	assert(sync.commit(cache, info, opts))
	assert(fs.getZipHashes(archive)["src/fallback.lua"] == hex("fallback"))
	info.script_bundle = bundle
	info.target_commit_hash = new
	info.deleted_files = {version}
	assert(not sync.commit(cache, info, opts))
	assert(fs.read(version) == old and fs.getZipHashes(archive)["src/fallback.lua"] == hex("fallback"))
	info.added_or_modified_files = {}
	local replace = fs.replaceFile
	fs.replaceFile = function()
		return false
	end
	assert(not sync.commit(cache, info, opts))
	fs.replaceFile = replace
	assert(fs.read(version) == old and not fs.getInfo(version .. ".tmp"))
	info.target_commit_hash = "invalid"
	assert(not sync.commit(cache, info, opts) and fs.read(version) == old)
	assert(fs.remove(bundle))
end

function love.load()
	assert(fs.getWorkingDirectory():match("^/tmp/krd%-update%-"))
	check_script_update()
	assert(FU.write_file(version, old))
	assert(FU.write_file("obsolete", "old"))
	assert(fs.createDirectory("code/src"))
	assert(fs.write("code/src/sample.lua", "sample"))
	bundles.code = assert(fs.createZip("code"))
	assert(fs.createDirectory("assets/test"))
	assert(fs.write("assets/" .. path, "oops"))
	bundles.assets = assert(fs.createZip("assets"))
	assert(fs.createDirectory(cache))
	assert(fs.write(cache .. "/bundle_assets_1.zip.part", bundles.assets:sub(1, 5)))
	assert(fs.createDirectory("tmp/update_old/nested"))
	manager:init({
		update_enabled = true,
		update_last_site = "local/"
	}, function()
		attempt = 1
	end)
end

function love.update(dt)
	manager:update(dt)
	local dialog = manager._dialog
	if not dialog then
		return
	end
	if attempt == 0 then
		assert(dialog.title == "UPDATER_UI_UPGRADE_FAILED" and dialog.message == reinstall, dialog.message)
		assert(#dialog.buttons == 1 and dialog.buttons[1].value == "ok")
		manager:_activate_dialog_button(1)
		assert(attempt == 1 and fs.read(version) == old and fs.getInfo("obsolete"))
		assert(fs.getInfo("tmp/update_old") and not fs.getInfo("src/sample.lua"))
		manager:init(manager.params, error)
	elseif dialog.title == "UPDATER_UI_NEW_VERSION_FOUND" then
		manager:_activate_dialog_button(1)
	elseif attempt == 1 then
		assert(dialog.message:find("资源校验失败", 1, true), dialog.message)
		assert(resumed and fs.read(version) == old and fs.getInfo("obsolete"))
		assert(not fs.getInfo("tmp/update_old") and not fs.getInfo(cache .. "/assets/" .. path))
		assert(fs.write("assets/" .. path, payload))
		bundles.assets = assert(fs.createZip("assets"))
		attempt = 2
		manager:init({
			update_enabled = true,
			update_last_site = "local/"
		}, error)
	else
		assert(dialog.title == "UPDATER_UI_UPGRADE_COMPLETE", dialog.message)
		assert(fs.read(version) == new and not fs.getInfo("obsolete"))
		assert(fs.read("_assets/" .. path) == payload and fs.read("src/sample.lua") == "sample")
		assert(not fs.getInfo(cache))
		require("dove_modules.file_worker").stop()
		assert(FU.write_file("passed", "ok"))
		love.event.quit()
	end
end
