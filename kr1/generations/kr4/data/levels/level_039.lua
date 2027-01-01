local LU = require("level_utils")
local V = require("lib.klua.vector")

local level = {}

function level:init(store)
	if store.level_mode == GAME_MODE_HEROIC then
		for _, item in ipairs(self.data.entities_list) do
			if item["tower.holder_id"] == "1" then
				item.pos = V.v(173, 311)
			elseif item["tower.holder_id"] == "10" then
				item.pos = V.v(212, 452)
			elseif item["tower.holder_id"] == "13" then
				item.pos = V.v(667, 160)
			end
		end
	end
end

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		self.wave_thread, store.wave_spawn_thread = store.wave_spawn_thread, nil
	end
	while not store.waves_finished or LU.has_alive_enemies(store) or store.level_mode == GAME_MODE_CAMPAIGN and (not store.pirate_final_boss or store.pirate_final_boss.pirate_entering or store.entities[store.pirate_final_boss.id]) do
		coroutine.yield()
	end
end

return level
