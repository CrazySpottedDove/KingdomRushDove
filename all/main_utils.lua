-- chunkname: @./all/main_utils.lua
local log = require("lib.klua.log")

require("lib.klua.table")

local i18n = require("i18n")
local mu = {}

function mu.basic_init()
	collectgarbage("setpause", 110)
	collectgarbage("setstepmul", 100)
	math.randomseed(os.time())
	love.keyboard.setKeyRepeat(true)
end

function mu.parse_args(arg, params)
	local function arg_keys(key)
		return "-" .. key, "-" .. key:gsub("_", "-")
	end

	local function has_arg(key)
		local underscore_key, hyphen_key = arg_keys(key)

		return table.contains(arg, underscore_key) or table.contains(arg, hyphen_key)
	end

	local function argv(key)
		local underscore_key, hyphen_key = arg_keys(key)
		local idx = table.keyforobject(arg, underscore_key)

		if not idx then
			idx = table.keyforobject(arg, hyphen_key)
		end

		return idx and arg[idx + 1] or nil
	end

	if has_arg("fps") then
		params.fps = argv("fps")
	end

	local logic_hz = tonumber(argv("logic_hz"))
	if logic_hz then
		params.logic_hz = logic_hz
	end

	if has_arg("fullscreen") then
		params.fullscreen = true
	end

	if has_arg("height") then
		params.height = tonumber(argv("height"))
	end

	if has_arg("large_pointer") then
		params.large_pointer = true
	end

	if has_arg("msaa") then
		params.msaa = tonumber(argv("msaa"))
	end

	if has_arg("nojit") then
		params.nojit = true
	end

	if has_arg("vsync") then
		params.vsync = true
	end

	if has_arg("width") then
		params.width = tonumber(argv("width"))
	end

	if has_arg("windowed") then
		params.fullscreen = false
	end

	if has_arg("highdpi") then
		params.highdpi = true
	end

	if has_arg("pause_on_switch") then
		params.pause_on_switch = true
	end

	if has_arg("custom") then
		params.custom = argv("custom")
	end

	if has_arg("debug") then
		params.debug = true
	end

	if has_arg("diff") then
		params.diff = argv("diff")
	end

	if has_arg("level") then
		params.level = argv("level")
	end

	if has_arg("gen") then
		params.gen_id = argv("gen")
	end

	if has_arg("locale") then
		params.locale = argv("locale")
	end

	if has_arg("log_file") then
		params.log_file = argv("log_file")
	end

	if has_arg("log_level") then
		params.log_level = argv("log_level")
	end

	if has_arg("mode") then
		params.mode = argv("mode")
	end

	if has_arg("screen") then
		params.screen = argv("screen")
	end

	if has_arg("wpos") then
		params.wpos = string.split(argv("wpos"), ",")
	end

	if has_arg("atlas_manager_on") then
		params.atlas_manager_on = true
	end

	-- 命令行测试：-test [script.jsonl]
	-- 只保留这一个测试入口；无头、跳过启动界面、error 退出、命令通道都由它开启。
	if has_arg("test") then
		local script = argv("test")

		if script and (script == "" or script:sub(1, 1) == "-") then
			script = nil
		end

		params.test = script or true
	end

	if has_arg("skip_settings") then
		params.launch_options = params.launch_options or {}
		params.launch_options.skip_settings = true
	end
end

function mu.get_display_modes()
	local _, _, flags = love.window.getMode()
	local modes = love.window.getFullscreenModes(flags.displayindex)
	local rates = {}
	local seen = {}

	for _, mode in ipairs(modes) do
		local fps = math.floor(mode.refreshrate + 0.5)

		if fps > 0 and fps < math.huge and not seen[fps] then
			seen[fps] = true
			rates[#rates + 1] = fps
		end
	end

	if #rates == 0 then
		rates[1] = flags.refreshrate > 0 and math.floor(flags.refreshrate + 0.5) or 60
	end

	table.sort(rates)

	return rates, modes
end

function mu.default_params(params, game_name, game_target, game_platform)
	local function d(k, v, override)
		if params[k] == nil or override then
			params[k] = v
		end
	end

	d("width", 1024)
	d("height", 768)
	d("texture_size", "fullhd", true)
	if not params.fps then
		local rates = mu.get_display_modes()
		params.fps = rates[#rates]
	end
	d("msaa", 0)
	d("vsync", false)
	d("volume_music", 0.5)
	d("volume_fx", 1)
	d("highdpi", false)
	d("pause_on_switch", false)

	if params.locale and not i18n.locale_names[params.locale] then
		log.error("Invalid locale %s in settings.lua. Falling back to default.", params.locale)

		params.locale = nil
	end

	d("locale", "zh-Hans") -- 默认中文
end

function mu.apply_fps(fps, logic_hz)
	DRAW_FPS = tonumber(fps)
	local default_hz = (IS_ANDROID or DRAW_FPS == 30) and 30 or 60
	TICK_LENGTH = 1 / (logic_hz or default_hz)

	love.system.setTargetFrameRate(DRAW_FPS)
end

function mu.apply_params(params, game_name, game_target, game_platform)
	mu.apply_fps(params.fps, params.logic_hz)
	SOUND_POOL_SIZE_FACTOR = 1

	-- 测试模式不重置窗口：conf.lua 已经把窗口建成不可见。
	if not IS_ANDROID and not params.test then
		local windows = love.system.getOS() == "Windows"
		local open = love.window.isOpen()
		local set_mode = open and love.window.updateMode or love.window.setMode
		local w, h = params.width, params.height
		if not open and params.fullscreen then
			w, h = 0, 0
		end
		local flags = {
			centered = not open,
			fullscreen = params.fullscreen,
			usedpiscale = not windows,
			vsync = params.vsync,
			msaa = params.msaa
		}
		if windows and not params.fullscreen then
			flags.centered = true
			flags.borderless = false
		end
		assert(set_mode(w, h, flags))
	elseif IS_ANDROID and not params.test then
		local w, h = love.window.getDesktopDimensions()
		love.window.setMode(w, h, {
			fullscreen = true,
			vsync = params.vsync,
			msaa = params.msaa
		})
	end

	local aw, ah = love.graphics.getDimensions()

	if aw and ah and (aw ~= params.width or ah ~= params.height) then
		params.width, params.height = aw, ah
	end

	if params.wpos then
		local x, y = unpack(params.wpos)

		love.window.setPosition(x or 1, y or 1)
	end

	if params.nojit then
		jit.off()
		log.info("jit.status: %s", jit.status())
	end
end

function mu.redirect_output(params)
	local out_f

	if params.log_file then
		local path = params.log_file

		if not path:match("^/.-") then
			path = love.filesystem.getSaveDirectory() .. "/" .. path
		end

		local f, err = io.open(path, "w")

		if f then
			io.stderr:write(string.format("redirecting log output to %s\n", path))
			io.output(f)

			out_f = f
		else
			log.error("Failed to open log file %s for writing. Error: %s", path, err)
		end
	end

	return out_f
end

function mu.start_debugger(params)
	if DEBUG then
		if params.debug then
			local m = require("mobdebug")

			m.coro()
			m.start()
		end
	end
end

function mu.get_version_info(v)
	local o = "\n"

	o = o .. string.format("-- VERSION INFO -- \n")
	o = o .. string.format("identity  : %s\n", v.identity)
	o = o .. string.format("title     : %s\n", v.title)
	o = o .. string.format("bundle_id : %s\n", v.bundle_id)
	o = o .. string.format("string    : %s\n", v.string)

	return o
end

function mu.get_graphics_features()
	local o = "\n"

	o = o .. string.format("-- GRAPHICS FEATURES -- \n")

	local gfeatures = love.graphics.getSupported()
	local limits = love.graphics.getSystemLimits()

	for k, v in pairs(gfeatures) do
		o = o .. string.format("%s: %s\n", k, v)
	end

	for k, v in pairs(limits) do
		o = o .. string.format("%s: %s\n", k, v)
	end

	local name, version, vendor, device = love.graphics.getRendererInfo()

	o = o .. string.format("name  : %s\n", name)
	o = o .. string.format("ver   : %s\n", version)
	o = o .. string.format("vendor: %s\n", vendor)
	o = o .. string.format("device: %s\n", device)

	return o
end

function mu.get_debug_info(params)
	local o = "\n"

	o = o .. string.format("-------------------------------------------------------\n")
	o = o .. string.format("------------------- DEBUG IS ON -----------------------\n")
	o = o .. string.format("-------------------------------------------------------\n")
	o = o .. string.format("KR_GAME-KR_TARGET KR_PLATFORM: %s-%s %s\n", KR_GAME, KR_TARGET, KR_PLATFORM)
	o = o .. string.format("--\n")
	o = o .. string.format("sourceBase  : %s\n", love.filesystem.getSourceBaseDirectory())
	o = o .. string.format("working     : %s\n", love.filesystem.getWorkingDirectory())
	o = o .. string.format("realDir(\"\") : %s\n", love.filesystem.getRealDirectory(""))
	o = o .. string.format("saveDir     : %s\n", love.filesystem.getSaveDirectory())
	o = o .. string.format("userDir     : %s\n", love.filesystem.getUserDirectory())
	o = o .. string.format("--\n")
	o = o .. string.format("require path: %s\n", love.filesystem.getRequirePath())
	o = o .. string.format("package.path: %s\n", package.path)
	o = o .. string.format("-------------------------------------------------------\n")
	o = o .. string.format("-- SCREEN SETTINGS \n")
	o = o .. string.format("FPS: %s  VSYNC: %s\n", DRAW_FPS, params.vsync)
	o = o .. string.format("screen: %s,%s pixel scale:%s\n", love.graphics.getWidth(), love.graphics.getHeight(), love.window.getDPIScale())
	o = o .. string.format("supported full screen modes for display 1:\n")

	for _, v in pairs(love.window.getFullscreenModes(1)) do
		o = o .. string.format("%s,%s  ", v.width, v.height)
	end

	o = o .. "\n"
	o = o .. string.format("-------------------------------------------------------\n")
	o = o .. string.format("-- STARTING PARAMS \n")
	o = o .. string.format("\n%s", getfulldump(params))
	o = o .. string.format("-------------------------------------------------------\n")

	return o
end

return mu
