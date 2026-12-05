local LU = require("level_utils")
local U = require("utils")
local level = {
	gate_ready = false
}
function level:update(store)
	local wave_spawn_thread = store.wave_spawn_thread
	store.wave_spawn_thread = nil
	while not self.gate_ready do
		coroutine.yield()
	end
	store.wave_spawn_thread = wave_spawn_thread
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end
return level
