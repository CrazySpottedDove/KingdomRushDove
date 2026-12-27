local LU = require("level_utils")
local level = {
	factory_finished = false
}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		signal.emit("wave-notification", "view", "TOWER_DARK_KNIGHTS")
	end
	while not store.waves_finished or not self.factory_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
