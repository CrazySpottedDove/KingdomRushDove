local LU = require("level_utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")

local level = {}

local portals = {
	[3] = {{3, "enemy_footman"}, {5, "enemy_footman"}, {7, "enemy_footman"}},
	[6] = {{3, "enemy_elite_footman"}, {5, "enemy_elite_footman"}, {7, "enemy_elite_footman"}},
	[12] = {{8, "enemy_elven_warrior"}, {10, "enemy_elven_warrior"}, {12, "enemy_elven_warrior"}, {22, "enemy_arcane_magus"}, {24, "enemy_arcane_magus"}}
}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		SU.insert_sprite(store, "decal_kr4_015_ladle", V.v(120, 331))
		SU.insert_sprite(store, "decal_kr4_015_magnus", V.v(487, 372))
		SU.insert_sprite(store, "decal_kr4_015_toad", V.v(794, 602))
		for _, cfg in ipairs({{6, 589, 642}, {10, 303, 138}, {13, 689, 138, true}}) do
			local house = SU.insert_sprite(store, "decal_kr4_015_house", V.v(cfg[2], cfg[3]), cfg[4])
			house.wave = cfg[1]
		end
		for _, wave in ipairs({3, 6, 12}) do
			while store.wave_group_number < wave do
				coroutine.yield()
			end
			local portal = SU.insert_sprite(store, "controller_kr4_015_portal", V.v(553, 105))
			portal.spawns = portals[wave]
		end
	end

	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
