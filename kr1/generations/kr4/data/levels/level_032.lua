local LU = require("level_utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")

local level = {}

function level:init(store)
	self.nests = {}
	self.awaiting_boss = store.level_mode == GAME_MODE_CAMPAIGN
end

function level:update(store)
	SU.insert_sprite(store, "decal_kr4_bush_easter_egg", V.v(675, 460))
	SU.insert_sprite(store, "decal_kr4_special_moai", V.v(230, 702))
	local cave = SU.insert_sprite(store, "decal_kr4_cueva_break", V.v(888, 347))
	if store.level_mode ~= GAME_MODE_IRON then
		self.plants = {SU.insert_sprite(store, "decal_kr4_carnivorous_plant_def", V.v(590, 390)), SU.insert_sprite(store, "decal_kr4_carnivorous_plant_def", V.v(345, 390))}
		self.plants[1].centers = {{70, -30, 3, 106, 4}}
		self.plants[2].centers = {{120, 0, 2, 116}}
		self.plants[1].tongue_range, self.plants[2].tongue_range = 70, 70
		self.plants[1].active_waves = self.awaiting_boss and {5, 6, 8, 10, 13, 15} or {4, 6}
		self.plants[2].active_waves = self.awaiting_boss and {9, 10, 12, 14, 15} or {2, 4, 5}
	end
	if self.awaiting_boss then
		local shaman = SU.insert_sprite(store, "decal_kr4_great_t_shaman", V.v(831, 432))
		shaman.cave = cave
		if not store.restarted then
			shaman.wave_thread, store.wave_spawn_thread = store.wave_spawn_thread, nil
		end
	end
	while not store.waves_finished or LU.has_alive_enemies(store) or self.awaiting_boss do
		coroutine.yield()
	end
end

return level
