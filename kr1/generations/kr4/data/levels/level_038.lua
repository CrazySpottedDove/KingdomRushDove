local LU = require("level_utils")

local level = {}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		self.wave_thread, store.wave_spawn_thread = store.wave_spawn_thread, nil
	end
	while not store.waves_finished or (store.pirate_pending or 0) > 0 or LU.has_alive_enemies(store) or store.level_mode == GAME_MODE_CAMPAIGN and not store.pirate_finale_complete and (not store.pirate_final_boss or store.pirate_final_boss.pirate_entering or store.entities[store.pirate_final_boss.id]) do
		coroutine.yield()
	end
end

return level
