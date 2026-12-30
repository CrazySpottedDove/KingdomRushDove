local ffi = require("ffi")
local step_array = ffi.typeof([[
	struct {
		double tick_ts;
		double fps;
		double speed_factor;
	}[?]
]])

local ADJUST_FRAMES = 6
local M = {
	max_fps = 144,
	min_fps = 30,
	counter = 0
}

function M:set_scene(scene)
	self.scene = scene
	self.counter = 0
	self.max_fps = scene.max_fps or self.max_fps
	self.fps = self.max_fps
	self.tick_length = 1 / self.fps
end

function M:destroy()
	self.scene = nil
end

function M:reset_step_changes(enabled)
	self.step_count = 0
	self.step_capacity = 64
	self.step_changes = enabled and step_array(self.step_capacity) or nil
end

--- 调整帧率，回溯开启时按游戏时间记录画面帧率和倍速。
function M:set_fps(fps)
	self.fps = fps
	self.tick_length = 1 / fps
	self.scene.limit_fps = fps

	local changes = self.step_changes
	if not changes then
		return
	end

	local store = self.scene.simulation.store
	local n = self.step_count
	if n > 0 and changes[n - 1].tick_ts == store.tick_ts then
		n = n - 1
	elseif n == self.step_capacity then
		self.step_capacity = n * 2
		local expanded = step_array(self.step_capacity)
		ffi.copy(expanded, changes, ffi.sizeof(changes))
		self.step_changes = expanded
		changes = expanded
	end
	local change = changes[n]
	change.tick_ts = store.tick_ts
	change.fps = fps
	change.speed_factor = store.speed_factor
	self.step_count = n + 1
end

function M:update(dt)
	if dt > self.tick_length * 1.1 then
		self.counter = self.counter + 1
		if self.counter >= ADJUST_FRAMES then
			self.counter = 0
			if self.fps > self.min_fps then
				self:set_fps(math.max(self.min_fps, 1 / dt))
			end
		end
		dt = math.min(dt, 1 / self.min_fps)
	elseif self.fps < self.max_fps then
		self.counter = self.counter - 1
		if self.counter <= -ADJUST_FRAMES then
			self.counter = 0
			self:set_fps(math.floor(self.fps + 1))
		end
	else
		self.counter = 0
	end
	return dt
end

return M
