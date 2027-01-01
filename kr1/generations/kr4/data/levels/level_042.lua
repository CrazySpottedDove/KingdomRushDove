local LU = require("level_utils")

local level = {}

function level:init(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		for _, item in ipairs(self.data.entities_list) do
			if item.open_step then
				item["render.sprites[1].hidden"] = true
				if item.template == "decal_defend_point" then
					item["render.sprites[2].hidden"] = true
					item["tween.disabled"] = true
				end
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
