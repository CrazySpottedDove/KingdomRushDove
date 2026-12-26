local LU = require("level_utils")
local signal = require("lib.hump.signal")
require("all.constants")
local level = {}
function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		signal.emit("wave-notification", "view", "TOWER_GENERATION4_FOUNDAMENTALS")
	end
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end
return level
