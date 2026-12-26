local E = require("entity_db")
local LU = require("level_utils")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local simulation = require("simulation")

local level = {}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		local chair = SU.insert_sprite(store, "decal_kr4_016_chair", V.v(113, 350))
		local drink_ts = store.tick_ts + math.random(20, 30)
		while not store.waves_finished do
			if store.tick_ts >= drink_ts then
				U.y_animation_play_default(chair, "drink", nil, store.tick_ts)
				U.animation_start_default(chair, "idle", nil, store.tick_ts, true)
				drink_ts = store.tick_ts + math.random(20, 30)
			end
			coroutine.yield()
		end

		U.y_animation_play_default(chair, "standUp", nil, store.tick_ts)
		simulation:queue_remove_entity(chair)

		local boss = E:create_entity("enemy_lightseeker_kr4_016")
		boss.pos = V.v(140, 310)
		boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = 4, 1, 99
		boss.motion.forced_waypoint = P:node_pos(4, 1, 99)
		simulation:queue_insert_entity(boss)
		S:queue("MusicBossFight_kr4_016")
		signal.emit("boss_fight_start", boss)

		coroutine.yield()
		while store.entities[boss.id] and not boss.health.dead do
			coroutine.yield()
		end
		signal.emit("boss_fight_end")
		if boss.health.dead then
			for _, tower in pairs(store.towers) do
				if tower.converting then
					tower.converting = false
				end
			end
			store.force_next_wave = true
			U.y_wait_unconditional(store, 3)
			signal.emit("boss-killed", boss)
		end
	end

	while not store.waves_finished or LU.has_alive_enemies(store) or table.find(store.towers, function(_, tower)
		return tower.converting
	end) do
		coroutine.yield()
	end
end

return level
