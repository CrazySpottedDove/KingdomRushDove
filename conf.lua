-- chunkname: @./conf.lua
function love.conf(t)
	t.modules.physics = false
	t.modules.joystick = false
	t.modules.video = false
	t.accelerometerjoystick = false
	local version = require("version")
	if version.script_roots then
		love.filesystem.mountZip(love.filesystem.getSource() .. "/scripts.zip", "/")
	end
	t.console = true
	t.identity = version.identity
	love.filesystem.setIdentity(t.identity, true)
	local ok, settings = require("all.storage_io_generic"):load_file("settings.lua")
	t.highdpi = ok and settings.highdpi or false
	local platform = love.system.getOS()
	t.window.usedpiscale = platform ~= "Windows"

	-- 命令行测试（love . -test ...）：窗口不可见，避免打断正在全屏游玩的本体
	local test = false
	for _, v in pairs(arg) do
		if v == "-highdpi" then
			t.highdpi = true
		elseif v == "-test" then
			test = true
			t.window.width = 320
			t.window.height = 240
			t.window.borderless = true
			t.window.x = -32000
			t.window.y = -32000
			t.window.vsync = 0
		end
	end

	local android = platform == "Android"
	if android then
		love.arg.options.renderers.set = false
		love.arg.options.excluderenderers.set = false
	end

	if android or (ok and settings.renderer == "opengl") then
		t.graphics.renderers = {"opengl"}
	else
		t.graphics.renderers = {"vulkan", "opengl"}
		t.graphics.vulkanfallback = not test
	end

	if platform == "Windows" and not test then
		t.window = false
	end
end
