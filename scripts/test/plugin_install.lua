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
local open = fs.openFile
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
	local FW = require("dove_modules.file_worker")
	assert(FW.write("tree/nested/data", "first"))
	assert(FW.append("tree/nested/data", " second"))
	assert(FW.write("tree/cover.png", "cover"))
	assert(FW.write("tree/.backup/data", "backup"))
	assert(FW.write("tree/_patch_manifest.json", "{}"))
	assert(FW.copy_dir("tree", "copy"))
	assert(FW.move("copy", "moved"))
	assert(not fs.getInfo("copy") and fs.read("moved/nested/data") == "first second")
	local info = assert(FW.compute_hashes("moved"))
	assert(info.hashes["cover.png"] and info.hashes[".backup/data"] and info.hashes["_patch_manifest.json"])
	assert(info.sizes["nested/data"] == 12)
	assert(FW.write("archive.zip", assert(fs.createZip("moved"))))
	local progressed = false
	assert(FW.unzip("archive.zip", "output", {
		on_progress = function(done, total)
			assert(done <= total and total == 4)
			progressed = true
		end
	}))
	assert(progressed and fs.getInfo("archive.zip") and fs.read("output/nested/data") == "first second")
	assert(FW.remove_dir("output") and not fs.getInfo("output"))
	do
		local extra = {
			["_patch_manifest.json"] = '{"deleted":["old"]}',
			["空.txt"] = ""
		}
		local delta = assert(FW.zip("moved", {"nested/data"}, {
			extra = extra
		}))
		assert(FW.write("delta.zip", delta))
		assert(FW.unzip("delta.zip", "filtered"))
		assert(fs.read("filtered/nested/data") == "first second" and not fs.getInfo("filtered/cover.png"))
		assert(fs.read("filtered/_patch_manifest.json") == extra["_patch_manifest.json"] and fs.read("filtered/空.txt") == "")
		assert(fs.createZip("moved", {}, {
			["_patch_manifest.json"] = "{}"
		}))
		assert(not fs.createZip("moved", {"missing"}))
		assert(not fs.createZip("moved", {"nested/data", "nested/data"}))
		assert(not fs.createZip("moved", {"../tree/cover.png"}))
		local _, err = fs.createZip("moved", nil, nil, function()
			return false
		end)
		assert(err == "cancelled")
	end
	FW.stop()

	local launcher = require("dove_launcher")
	launcher:show_page("plugins")
	local view = launcher.plugin_manager
	local paths = require("plugin_paths")
	local settings = "demo_config.lua"
	local parsed = assert(paths.parse_install_config(settings, [[
		local values = {}
		for i, value in ipairs({"2.9", "1.1"}) do
			table.insert(values, math.floor(tonumber(value)))
		end
		table.sort(values)
		local result = table.map(table.deepclone(values), function(k, v)
			return k, string.format("%s=%d", type(v), v)
		end)
		assert(table.unpack(table.filter(values, function(k, v) return v > 1 end)) == 2)
		table.deepclone = nil
		math.floor, string.format, table.insert = nil, nil, nil
		return {value = table.concat(result, ",")}
	]]))
	assert(parsed.value == "number=1,number=2")
	assert(paths.parse_install_config(settings, [[
		assert(math.floor and string.format and table.insert and table.deepclone)
		assert(not require and not io and not os and not love and not package and not debug and not load and not math.randomseed)
		return {}
	]]))
	local unreadable, read_error = paths.parse_install_config(settings, false)
	assert(not unreadable and read_error == string.format(_("PLUGIN_MGR_ERR_CONFIG_READ"), settings))
	local manual, apply = view.manual_install_btn, view._apply_btn
	view._ensure_store_data_if_needed = function()
	end

	assert(manual.size.x == apply.size.x and manual.size.y == apply.size.y)
	assert(manual.pos.y == apply.pos.y and manual._label.font_size == apply._label.font_size)

	assert(fs.createDirectory("fixture/插件"))
	assert(fs.write("fixture/插件/config.lua", 'return {entry="demo", enabled=false}'))
	assert(fs.write("fixture/插件/demo.lua", "return {}"))
	assert(fs.write("fixture/插件/demo_config.lua", "return {value=1}"))
	assert(fs.write("fixture/插件/cover.png", "cover"))
	assert(fs.write("root.bin", assert(fs.createZip("fixture/插件"))))

	assert(fs.write("fixture/插件/config.lua", 'return {entry="demo", enabled=true}'))
	assert(fs.write("fixture/插件/demo.lua", "return {version = 2}"))
	assert(fs.write("fixture/插件/demo_config.lua", "return {value=2, added=true}"))
	assert(fs.write("fixture/插件/marker.txt", "marker"))
	local status = os.execute(('cd %q && zip -0q ../wrapped.zip 插件/*'):format(fs.getSaveDirectory() .. "/fixture"))
	assert(status == 0 or status == true)

	local unsafe, count = fs.read("wrapped.zip"):gsub("插件/marker%.txt", "../../escaped.txt")
	assert(count == 2)
	assert(fs.write("unsafe.zip", unsafe))
	assert(not FW.unzip("unsafe.zip", "unsafe") and not fs.getInfo("escaped.txt"))
	assert(fs.write("invalid.zip", "not a zip"))

	launcher:show_config_confirm()
	assert(#launcher._config_confirm._buttons == 3)
	launcher:keypressed("escape", false)
	assert(launcher._config_confirm.hidden)

	local items = {}
	for i = 1, 60 do
		items[i] = {
			entry = "plugin" .. i,
			min_version = "99.0"
		}
	end
	view:_show_min_version_blocked_dialog(items)
	local list = view._pack_confirm_layer._list
	assert(#list.children == #items and not list:is_at_bottom())
	list:scroll_to_bottom()
	coroutine.yield()
	assert(list:is_at_bottom())
	view._pack_confirm_layer._buttons[1].on_press()
	assert(not view:has_secondary_view())

	local picker = love.window.showFileDialog
	love.window.showFileDialog = function()
	end
	manual.on_press()
	coroutine.yield()
	local fill = view.task_dialog._progress
	local x = fill.pos.x
	coroutine.yield()
	assert(fill.pos.x ~= x and fill.size.x == fill.parent.size.x / 4)
	view:keypressed("escape", false)
	coroutine.yield()
	assert(not view.task_dialog and not view:task_running())
	love.window.showFileDialog = picker

	local function install(file, action)
		local prompted = false
		selected = file
		assert(not manual.hidden and manual.enabled)
		manual.on_press()
		assert(view._active_task and not manual.enabled)
		assert(view.task_dialog._panel.children[1].text == manual._text)

		while view._active_task do
			if view._pack_confirm_layer then
				prompted = true
				assert(view.task_dialog.hidden)
				local buttons = view._pack_confirm_layer._buttons
				buttons[action == "install" and 1 or 2].on_press()
			end
			coroutine.yield()
		end

		assert(prompted == (action ~= nil), view._status_text)
		assert(not fs.getInfo("tmp/plugin_manual_stage.zip"))
		return assert(view._task_result, view._status_text).ok
	end

	assert(install(nil))
	assert(install("root.bin", "install"))
	assert(view.local_by_entry.demo and not view.local_by_entry.demo.config.enabled)

	assert(fs.getInfo("plugins/demo.zip", "file") and fs.read("plugins/demo/cover.png") == "cover")
	view:_handle_upload_plugin({
		config = {
			entry = "demo",
			name = "Demo",
			branch = "dev"
		}
	})
	local prompt = view._pack_confirm_layer
	assert(#prompt._buttons == 3 and not view.task_dialog)
	prompt._buttons[2].on_press()
	assert(prompt._message.text:find("cover.png", 1, true))
	local upload = view._upload_plugin
	view._upload_plugin = function(self, plugin, cover)
		assert(plugin.config.entry == "demo" and not cover)
		self:_set_status("Uploading", 50)
		coroutine.yield()
		return true
	end
	prompt._buttons[2].on_press()
	coroutine.yield()
	fill = view.task_dialog._progress
	assert(fill.pos.x == 0 and fill.size.x > 0 and fill.size.x <= fill.parent.size.x / 2)
	coroutine.yield()
	assert(view._task_result.ok and not view:has_secondary_view())
	view._upload_plugin = upload

	local config = paths.load_plugin_config("demo")
	config.value = 42
	assert(paths.write_lua_table(paths.plugin_config_path("demo"), config))
	local old = fs.read("plugins/demo/config.lua")

	assert(install("wrapped.zip", "cancel"))
	assert(not install("invalid.zip"))
	assert(not install("unsafe.zip"))
	for _, case in ipairs({{"", string.format(_("PLUGIN_MGR_ERR_CONFIG_EMPTY"), settings)}, {"local x = 1\nreturn }", settings .. ":2:"}, {"local x = 1\nreturn require('example')", settings .. ":2:"}, {"error('missing option', 0)", settings .. ": missing option"}, {"return true", string.format(_("PLUGIN_MGR_ERR_CONFIG_RETURN"), settings, "boolean")}}) do
		assert(fs.write("fixture/插件/demo_config.lua", case[1]))
		assert(fs.write("bad-config.zip", assert(fs.createZip("fixture/插件"))))
		assert(not install("bad-config.zip", "install"))
		assert(view._task_result.err:find(case[2], 1, true), view._task_result.err)
		assert(paths.load_plugin_config("demo").value == 42)
	end
	assert(fs.write("fixture/插件/config.lua", 'return {entry="demo" .. "2"}'))
	assert(fs.write("mismatch.zip", assert(fs.createZip("fixture/插件"))))
	assert(not install("mismatch.zip", "install"))
	assert(view._task_result.err == string.format(_("PLUGIN_MGR_ERR_CONFIG_ENTRY"), "demo", "demo2"))
	assert(fs.write("fixture/插件/config.lua", 'return {entry="demo", enabled=true}'))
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
	assert(not fs.getInfo("plugins/demo.zip.krd-rollback"))
	assert(require("demo.demo_config").value == 42)
	assert(paths.unmount("demo"))
	assert(FW.move("plugins/demo.zip", "plugins/demo.zip.krd-rollback"))
	assert(#paths.list_plugin_entries(true) == 0 and not fs.getInfo("plugins/demo"))
	assert(paths.list_plugin_entries()[1] == "demo")
	assert(require("demo.demo_config").value == 42 and not paths.load_plugin("demo").config.enabled)
	assert(paths.unmount("demo"))
	assert(fs.write("fixture/插件/demo_config.lua", "return {value=3, added=false, extra=7}"))
	local replacement = assert(fs.createZip("fixture/插件"))
	assert(fs.write("plugins/demo.zip", replacement))
	assert(#paths.list_plugin_entries(true) == 0 and not fs.getInfo("plugins/demo"))
	assert(paths.list_plugin_entries()[1] == "demo")
	config = require("plugins.demo.demo_config")
	assert(config.value == 42 and config.added == false and config.extra == 7)
	assert(not paths.load_plugin("demo").config.enabled)
	assert(paths.unmount("demo") and fs.remove("plugins/demo.zip"))
	assert(#paths.list_plugin_entries() == 0)
	local state_path = "plugins/plugin_states.lua"
	local saved = assert(fs.load(state_path))().demo
	assert(saved.enabled == nil and saved.config.value == 42)
	assert(fs.write("plugins/demo.zip", replacement))
	assert(paths.list_plugin_entries()[1] == "demo" and not paths.load_plugin("demo").config.enabled)
	assert(require("demo.demo_config").value == 42)
	assert(paths.unmount("demo"))
	assert(fs.write("fixture/插件/config.lua", 'return {entry="wrong",enabled=true}'))
	assert(fs.remove("fixture/插件/demo_config.lua"))
	assert(fs.write("plugins/demo.zip", assert(fs.createZip("fixture/插件"))))
	assert(paths.list_plugin_entries()[1] == "demo" and not paths.load_plugin("demo"))
	assert(assert(fs.load(state_path))().demo.config.value == 42)
	assert(fs.write("plugins/demo.zip", replacement))
	assert(fs.createDirectory("plugins/legacy"))
	assert(fs.write("plugins/legacy/config.lua", 'return {entry="legacy",enabled=true}'))
	assert(fs.write("plugins/legacy/legacy.lua", "return {}"))
	assert(fs.createDirectory("legacy"))
	assert(fs.write("legacy/config.lua", 'return {entry="legacy",enabled=false}'))
	assert(fs.write("legacy/legacy.lua", "return {updated=true}"))
	assert(fs.write("legacy.zip", assert(fs.createZip("legacy"))))
	view:_reload_local_plugins()
	assert(install("legacy.zip", "install"))
	assert(not fs.getInfo("plugins/legacy.zip") and paths.load_plugin("legacy").config.enabled)
	assert(fs.read("plugins/legacy/legacy.lua") == "return {updated=true}")
	assert(fs.createDirectory("store/data"))
	assert(fs.write("store/config.lua", 'return {entry="sample", name="Sample", version="1.0", enabled=false}'))
	assert(fs.write("store/sample.lua", "return {}"))
	for i = 1, 8 do
		assert(fs.write("store/data/" .. i, "sample"))
	end

	local payload = string.rep("0123456789", 240000)
	assert(fs.write("store/data/large", payload))
	do
		local compressed = assert(FW.zip("store", {"data/large"}))
		local ok_data, cancelled = fs.validateZipData(compressed, "data/large", function(done, total)
			assert(total == 1)
			return done == 0
		end)
		assert(not ok_data and cancelled == "cancelled")
		local progress = 0
		local entries, content = fs.validateZipData(compressed, "data/large", function(done, total)
			assert(done >= progress and done <= total)
			progress = done
		end)
		assert(progress == 1 and entries["data/large"] == #payload and content == payload)
		local damaged = compressed:sub(1, 40) .. string.char((compressed:byte(41) + 1) % 256) .. compressed:sub(42)
		local valid, reason, file = fs.validateZipData(damaged, "data/large", function()
		end)
		assert(not valid and reason and file == "data/large")
		assert(fs.write("large.zip", compressed))
		local ok, err = fs.extractZip(fs.getSaveDirectory() .. "/large.zip", "cancelled", function(done)
			return done == 0
		end)
		assert(not ok and err == "cancelled" and not fs.getInfo("cancelled/data/large"))
		assert(FW.unzip("large.zip", "roundtrip") and fs.read("roundtrip/data/large") == payload)
	end
	do
		local module = "dove_modules.plugin_file"
		local files = {"config.lua", "upload_test.lua"}
		assert(FW.write("plugins/upload_test/config.lua", 'return {entry="upload_test"}'))
		assert(FW.write("plugins/upload_test/upload_test.lua", "return {}"))
		assert(FW.run(module, "pack_upload", {"upload_test", files}, {}))
		local request, base, token = view._request, view._select_store_base_url, view._developer_token
		view._developer_token = "test"
		view._select_store_base_url = function()
			return "test"
		end
		view._request = function(self, url, opts)
			if url == "test/upload/chunked/start" then
				return {
					code = 200,
					body = '{"upload_id":"test"}'
				}
			end
			if opts.method == "PUT" then
				return {
					code = 200
				}
			end
			assert(opts.headers["X-Plugin-Zip-Validated"] == "1")
			return {
				code = 202
			}
		end
		assert(view:_upload_patch({
			config = {}
		}, "upload_test", "1", files, {}, 0))
		assert(view:_upload_chunked("test", "data", {
			phase = "test"
		}).code == 202)
		view._request, view._select_store_base_url, view._developer_token = request, base, token
		assert(not FW.run(module, "pack_upload", {"upload_test", {"config.lua"}}, {}))
		assert(FW.write("plugins/upload_test/upload_test.lua", "return {"))
		assert(not FW.run(module, "pack_upload", {"upload_test", files}, {}))
		local hash_check = view._hash_check
		view._developer_token = "test"
		view._hash_check = function()
			return false, nil, 404
		end
		view._request = function()
			error("invalid ZIP sent to store")
		end
		view:_handle_upload_plugin(assert(paths.load_plugin("upload_test")))
		view._pack_confirm_layer._buttons[1].on_press()
		while view:task_running() do
			coroutine.yield()
		end
		assert(not view._task_result.ok and view._pack_confirm_layer._message.text:find("upload_test.lua:", 1, true))
		view:_hide_pack_confirm()
		view._developer_token, view._hash_check, view._request = token, hash_check, request
		local delta = {
			extra = {
				["_patch_manifest.json"] = "{}"
			}
		}
		assert(FW.run(module, "pack_upload", {"upload_test", {}}, delta))
		assert(not FW.run(module, "pack_upload", {"upload_test", {"upload_test.lua"}}, delta))
		assert(not fs.getInfo("tmp/plugin_upload.zip"))
		assert(FW.remove_dir("plugins/upload_test"))
	end
	local packed = os.execute(('cd %q && zip -0qr ../store.zip .'):format(fs.getSaveDirectory() .. "/store"))
	assert(packed == 0 or packed == true)
	local data = assert(fs.read("store.zip"))
	local request, select_base = view._request, view._select_store_base_url
	local files = require("dove_modules.plugin_file")
	local parts = 0
	local cleaned
	view._select_store_base_url = function()
		return "test"
	end
	view._request = function(self, url, options)
		if url:find("broken", 1, true) then
			cleaned = not fs.getInfo(files.download_path) and not fs.getInfo("tmp/plugin_store_stage")
			return {
				code = 200,
				body = "invalid"
			}
		end
		local first, last = options.headers.Range:match("bytes=(%d+)%-(%d+)")
		local start, finish = tonumber(first), math.min(tonumber(last), #data - 1)
		if start > 0 and url == "interrupted" then
			return {
				code = 404
			}
		elseif start > 0 and url == "full" then
			return {
				code = 200,
				body = data
			}
		end
		if url:find("sample", 1, true) then
			parts = parts + 1
		end
		return {
			code = 206,
			headers = {
				["Content-Range"] = ("bytes %d-%d/%d"):format(start, finish, #data)
			},
			body = data:sub(start + 1, finish + 1)
		}
	end

	assert(not view:_download_url_chunked("interrupted", {}))
	assert(not fs.getInfo(files.download_path))
	local whole = assert(view:_download_url_chunked("full", {}))
	assert(fs.read(whole) == data)
	FW.stop()
	assert(not fs.getInfo(whole))

	local cancel = view:_enqueue_download({
		entry = "cancel",
		name = "Cancel",
		filename = "cancel.zip"
	})
	local broken = view:_enqueue_download({
		entry = "broken",
		name = "Broken",
		filename = "broken.zip"
	})
	local sample = view:_enqueue_download({
		entry = "sample",
		name = "Sample",
		filename = "sample.zip"
	})
	view:_toggle_dl_view()
	local frames = 0
	while view:task_running() do
		coroutine.yield()
		if cancel.state == "running" and cancel.progress == 90 then
			assert(broken.state == "queued" and sample.state == "queued")
			view:_cancel_dl_task(cancel)
		elseif sample.state == "running" then
			assert(cleaned and cancel.state == "cancelled" and broken.state == "failed")
			assert(not view._download_spinner.hidden)
			if sample.progress >= 90 and sample.progress < 98 then
				frames = frames + 1
			end
		end
	end
	assert(sample.state == "done" and frames > 0, sample.error)
	assert(parts > 1 and fs.read("plugins/sample/data/large") == payload)
	assert(not fs.getInfo(files.download_path))
	assert(view.local_by_entry.sample and not fs.getInfo("tmp/plugin_store_stage"))
	assert(view._download_spinner.hidden and manual.enabled)
	local hash_check = view._hash_check
	view._hash_check = function(self, entry, version, hashes)
		assert(hashes["data/large"] == love.data.encode("string", "hex", love.data.hash("string", "sha256", payload)))
		return true, {
			changed = {"data/1"},
			deleted = {"data/2"}
		}
	end
	assert(fs.createDirectory("patch/data"))
	assert(fs.write("patch/data/1", "updated"))
	assert(fs.write("patch/_patch_manifest.json", '{"deleted":["data/2"]}'))
	data = assert(fs.createZip("patch"))
	local update_task = view:_enqueue_download({
		entry = "sample",
		name = "Sample",
		version = "2.0"
	}, true)
	frames = 0
	while view:task_running() do
		coroutine.yield()
		if update_task.committing and update_task.state == "running" then
			assert(not update_task._cancel_btn.enabled)
			frames = frames + 1
		end
	end
	assert(frames > 0 and update_task.state == "done", update_task.error)
	assert(fs.read("plugins/sample/data/1") == "updated" and not fs.getInfo("tmp/plugin_patch_apply"))
	assert(not fs.getInfo("plugins/sample/data/2") and not fs.getInfo("plugins/sample/_patch_manifest.json"))
	view._hash_check = hash_check
	view:_toggle_dl_view()
	view._request, view._select_store_base_url = request, select_base

	view:_confirm_delete_plugin("sample", "Sample")
	view._pack_confirm_layer._buttons[1].on_press()
	frames = 0
	while view:task_running() do
		if not view.task_dialog._buttons[1].enabled then
			frames = frames + 1
			view:keypressed("escape", false)
			assert(not view._cancel_requested)
		end
		coroutine.yield()
	end
	assert(frames > 0 and view._task_result.ok and manual.enabled)
	assert(not view.local_by_entry.sample and not fs.getInfo("plugins/sample") and not fs.getInfo("plugins/sample.zip"))
	assert(paths.unmount("demo"))
	assert(fs.write("plugins/legacy.zip", fs.read("legacy.zip")))
	assert(fs.write("plugins/drop.ZIP", fs.read("store.zip")))
	assert(fs.write("plugins/sample.zip", fs.read("store.zip")))
	local fresh = assert(fs.load("plugin/all/plugin_paths.lua"))()
	local replace, writes = fs.replaceFile, 0
	fs.replaceFile = function(src, dst)
		writes = writes + 1
		return replace(src, dst)
	end
	local enabled = fresh.list_plugin_entries(true)
	assert(#enabled == 1 and enabled[1] == "legacy" and not fresh.archive("legacy"))
	assert(fresh.load_plugin("legacy").config.enabled and writes == 1)
	assert(not assert(fs.load(state_path))().sample.enabled)
	assert(fresh.unmount("sample"))
	assert(#fresh.list_plugin_entries(true) == 1 and not fs.getInfo("plugins/sample") and writes == 1)
	fs.replaceFile = replace
	assert(fs.write(state_path, "return {"))
	fresh = assert(fs.load("plugin/all/plugin_paths.lua"))()
	assert(#fresh.list_plugin_entries(true) == 1 and fresh.load_plugin("legacy").config.enabled)
	assert(fs.read(state_path .. ".invalid") == "return {")
	assert(not assert(fs.load(state_path))().demo.enabled)
	assert(fresh.unmount("demo") and fresh.unmount("sample"))
	assert(fs.write(state_path, "return {demo={enabled=true},sample=42}"))
	fresh = assert(fs.load("plugin/all/plugin_paths.lua"))()
	assert(#fresh.list_plugin_entries(true) == 2)
	assert(fresh.load_plugin("demo").config.enabled and not fresh.load_plugin("sample").config.enabled)
	view:hide()
	assert(#view._pack_confirm_layer._buttons == 3)
	view:keypressed("escape", false)
	assert(not view.hidden and not view:has_secondary_view())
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
