if not love then
	local pipe = assert(io.popen("mktemp -d /tmp/krd-update-XXXXXXXX"))
	local tmp = assert(pipe:read())
	pipe:close()
	local sources = "all/file_utils.lua lib/klua/*.lua lib/hump/*.lua lib/json.lua lib/zip.lua lib/utf8_utils.lua dove_modules/network.lua dove_modules/file_worker.lua dove_modules/gitignore.lua dove_modules/updater/*.lua"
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
local zip = require("lib.zip")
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
	if url == "local/commits" then
		body = json.encode({
			commits = {{
				message = "test"
			}},
			added_or_modified_files = {"src/sample.lua", "https.so", "https.dll"},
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
local attempt = 1

function love.load()
	assert(fs.getWorkingDirectory():match("^/tmp/krd%-update%-"))
	assert(FU.write_file(version, old))
	assert(FU.write_file("obsolete", "old"))
	assert(fs.createDirectory("code/src"))
	assert(fs.write("code/src/sample.lua", "sample"))
	bundles.code = assert(zip.create_from_dir("code"))
	assert(fs.createDirectory("assets/test"))
	assert(fs.write("assets/" .. path, "oops"))
	bundles.assets = assert(zip.create_from_dir("assets"))
	assert(fs.createDirectory(cache))
	assert(fs.write(cache .. "/bundle_assets_1.zip.part", bundles.assets:sub(1, 5)))
	assert(fs.createDirectory("tmp/update_old/nested"))
	manager:init({
		update_enabled = true,
		update_last_site = "local/"
	}, error)
end

function love.update(dt)
	manager:update(dt)
	local dialog = manager._dialog
	if not dialog then
		return
	end
	if dialog.title == "UPDATER_UI_NEW_VERSION_FOUND" then
		manager:_activate_dialog_button(1)
	elseif attempt == 1 then
		assert(dialog.message:find("资源校验失败", 1, true), dialog.message)
		assert(resumed and fs.read(version) == old and fs.getInfo("obsolete"))
		assert(not fs.getInfo("tmp/update_old") and not fs.getInfo(cache .. "/assets/" .. path))
		assert(fs.write("assets/" .. path, payload))
		bundles.assets = assert(zip.create_from_dir("assets"))
		attempt = 2
		manager:init({
			update_enabled = true,
			update_last_site = "local/"
		}, error)
	else
		assert(dialog.title == "UPDATER_UI_UPGRADE_COMPLETE", dialog.message)
		assert(fs.read(version) == new and not fs.getInfo("obsolete"))
		assert(fs.read("_assets/" .. path) == payload and fs.read("src/sample.lua") == "sample")
		assert(not fs.getInfo("https.so.pending") and not fs.getInfo("https.so") and not fs.getInfo("https.dll"))
		assert(not fs.getInfo(cache))
		require("dove_modules.file_worker").stop()
		assert(FU.write_file("passed", "ok"))
		love.event.quit()
	end
end
