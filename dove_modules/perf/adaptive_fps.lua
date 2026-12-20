local ffi = require("ffi")
local step_array = ffi.typeof([[
	struct {
		double tick_ts;
		double tick_length;
		double fps;
		double speed_factor;
	}[?]
]])

local M = {
	max_fps = 144,
	min_fps = 30,
	counter = 0,
	scene = nil
}
local perf = require("dove_modules.perf.perf")
-- Called once on game init to bind to the game scene
function M:set_scene(scene)
	self.scene = scene
	self.counter = 0
	-- scene 的初始 max_fps 意味着渲染的最高帧率，max_fps 大于这个值是没有意义的
	if scene.max_fps then
		self.max_fps = scene.max_fps
	end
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

--- 调整帧率，回溯开启时按游戏时间记录逻辑步长、画面步长和倍速。
function M:set_fps(fps)
	self.fps = fps
	self.tick_length = 1 / self.fps
	local store = self.scene.simulation.store
	local dt = math.min(self.tick_length * math.max(store.speed_factor, 1), 1 / self.min_fps)
	local changes = self.step_changes
	if changes then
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
		change.tick_length = dt
		change.fps = fps
		change.speed_factor = store.speed_factor
		self.step_count = n + 1
	end
	store.tick_length = dt
	self.scene.limit_fps = self.fps
end

function M:update(dt)
	if dt > self.tick_length * 1.1 then
		self.counter = self.counter + 1
		if self.counter > 5 then
			self.counter = 0
			if self.fps > self.min_fps then
				self:set_fps(math.max(self.min_fps, 1 / dt))
			end
		end
		-- 如果 dt 太大了，说明性能不足了，这时候不可以直接返回 dt，否则大的耗时会进一步放大下一次 dt，造成游戏卡死。这里使用 min_fps 来限制 dt 的最大值，来避免这种情况的发生。
		if dt * self.min_fps > 1 then
			return 1 / self.min_fps
		else
			return dt
		end
	elseif self.max_fps > self.fps then
		self.counter = self.counter - 1
		if self.counter < -5 then
			self.counter = 0
			self:set_fps(math.floor(self.fps + 1))
		end
		return dt
	end
	self.counter = 0
	return dt
end

return M
