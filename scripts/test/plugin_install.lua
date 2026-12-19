if not love then
	local pipe = assert(io.popen("mktemp -d /tmp/krd-plugin-XXXXXXXX"))
	local tmp = assert(pipe:read())
	pipe:close()

	local save = tmp .. "/love/" .. require("version").identity
	local setup = ("mkdir -p %q && cp scripts/test/plugin_install.lua %q"):format(save, save .. "/args.lua")
	local env = ("XDG_DATA_HOME=%q XDG_CONFIG_HOME=%q"):format(tmp, tmp) .. " KRD_TEST_ANDROID=1 KRD_START_PAGE=plugins SDL_VIDEODRIVER=offscreen" .. " ALSOFT_DRIVERS=null EGL_PLATFORM=surfaceless GALLIUM_DRIVER=llvmpipe"
	local status = os.execute(setup .. " && " .. env .. ' timeout 30s "${LOVE:-love}" .')
	local completed = os.remove(save .. "/passed")

	local files = assert(io.popen("find " .. tmp .. " -depth"))
	for path in files:lines() do
		assert(os.remove(path))
	end
	files:close()

	assert((status == 0 or status == true) and completed, "plugin installation tests did not complete")
	print("plugin installation tests passed")
	return
end

local fs, update = love.filesystem, love.update
local open = fs.openFile or fs.newFile
local selected

love.window.showFileDialog = function(kind, callback, options)
	assert(kind == "openfile" and not options.filters)
	callback(selected and {"content://downloads/42"} or {})
end

fs.openNativeFile = function(uri, mode)
	assert(uri == "content://downloads/42" and mode == "r")
	return open(selected, mode)
end

local checks = coroutine.create(function()
	local view = require("dove_launcher").plugin_manager
	local paths = require("plugin_paths")
	local zip = require("lib.zip")
	local manual, apply = view.manual_install_btn, view._apply_btn
	view._ensure_store_data_if_needed = function()
	end

	assert(manual.size.x == apply.size.x and manual.size.y == apply.size.y)
	assert(manual.pos.y == apply.pos.y and manual._label.font_size == apply._label.font_size)

	assert(fs.createDirectory("fixture/插件"))
	assert(fs.write("fixture/插件/config.lua", 'return {entry="demo", enabled=false}'))
	assert(fs.write("fixture/插件/demo.lua", "return {}"))
	assert(fs.write("fixture/插件/demo_config.lua", "return {value=1}"))
	assert(fs.write("root.bin", assert(zip.create_from_dir("fixture/插件"))))

	assert(fs.write("fixture/插件/config.lua", 'return {entry="demo", enabled=true}'))
	assert(fs.write("fixture/插件/demo.lua", "return {version = 2}"))
	assert(fs.write("fixture/插件/demo_config.lua", "return {value=2, added=true}"))
	assert(fs.write("fixture/插件/marker.txt", "marker"))
	local status = os.execute(('cd %q && zip -0q ../wrapped.zip 插件/*'):format(fs.getSaveDirectory() .. "/fixture"))
	assert(status == 0 or status == true)

	local unsafe, count = fs.read("wrapped.zip"):gsub("插件/marker%.txt", "../../escaped.txt")
	assert(count == 2)
	assert(fs.write("unsafe.zip", unsafe))
	assert(fs.write("invalid.zip", "not a zip"))

	local function install(file, action)
		local prompted = false
		selected = file
		assert(not manual.hidden and manual.enabled)
		manual.on_press()
		assert(view._active_task and not manual.enabled)

		while view._active_task do
			if view._pack_confirm_layer then
				prompted = true
				local buttons = view._pack_confirm_layer._panel.children
				buttons[action == "install" and #buttons - 1 or #buttons].on_press()
			end
			coroutine.yield()
		end

		assert(prompted == (action ~= nil), view._status_text)
		assert(not fs.getInfo("tmp/plugin_manual_stage"))
		return assert(view._task_result, view._status_text).ok
	end

	assert(install(nil))
	assert(install("root.bin", "install"))
	assert(view.local_by_entry.demo and not view.local_by_entry.demo.config.enabled)

	local config = paths.load_plugin_config("demo")
	config.value = 42
	assert(paths.write_lua_table(paths.plugin_config_path("demo"), config))
	local old = fs.read("plugins/demo/config.lua")

	assert(install("wrapped.zip", "cancel"))
	assert(not install("invalid.zip"))
	assert(not install("unsafe.zip"))
	assert(fs.read("plugins/demo/config.lua") == old and not fs.getInfo("escaped.txt"))

	view.scope_btn.segments[2].on_press()
	assert(manual.hidden and not view.new_group_btn.hidden)
	view.mode_btn.segments[2].on_press()
	assert(manual.hidden and view.new_group_btn.hidden)
	view.scope_btn.segments[1].on_press()
	assert(view.mode == "store" and not view.prev_page_btn.hidden)
	assert(manual.pos.x + manual.size.x <= view.prev_page_btn.pos.x)
	assert(install("wrapped.zip", "install"))
	assert(view.mode == "store" and not manual.hidden and manual.enabled)
	view.mode_btn.segments[1].on_press()
	assert(view.mode == "local" and not manual.hidden and manual.enabled)

	config = paths.load_plugin_config("demo")
	assert(config.value == 42 and config.added and not view.local_by_entry.demo.config.enabled)
	assert(fs.read("plugins/demo/demo.lua") == "return {version = 2}")
	assert(fs.read("plugins/demo/marker.txt") == "marker")
	assert(not fs.getInfo("tmp/plugin_backup_demo"))
	assert(fs.write("passed", "ok"))
	love.event.quit(0)
end)

love.update = function(dt)
	update(dt)
	local ok, err = coroutine.resume(checks)
	if not ok then
		print(debug.traceback(checks, err))
		love.event.quit(1)
	end
end
return {}
