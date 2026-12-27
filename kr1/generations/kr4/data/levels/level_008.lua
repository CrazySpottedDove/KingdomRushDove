local LU = require("level_utils")
local level = {}

level.init = require("kr1.generations.kr4.frozen_north")

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		signal.emit("wave-notification", "view", "TOWER_MELTING_FURNACE")
	end
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
