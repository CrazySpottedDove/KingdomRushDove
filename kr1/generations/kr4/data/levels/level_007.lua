local E = require("entity_db")
local LU = require("level_utils")
local P = require("path_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local simulation = require("simulation")

local level = {}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		local king = E:create_entity("decal_kr4_007_boss")
		king.pos = V.v(260, 628)
		simulation:queue_insert_entity(king)

		local next_steal_ts = store.tick_ts + math.random(45, 50)
		while store.wave_group_number < store.wave_group_total do
			if store.wave_group_number > 0 and store.tick_ts >= next_steal_ts and store.player_gold >= 1000 then
				next_steal_ts = store.tick_ts + math.random(45, 50)
				U.animation_start_once_specific_no_flip(king, "steal", store.tick_ts, 1)
				signal.emit("hud-gold-fx", "stage_kr4_007_boss_dwarf_coins_run", V.v(0.28, 0.2))
				S:queue("dwarves_boss_dwarf_coin_steal")
				for i = 1, 10 do
					if store.wave_group_number == store.wave_group_total then
						break
					end
					store.player_gold = math.max(0, store.player_gold - 1)
					U.y_wait_unconditional(store, 0.05)
				end
				while store.wave_group_number < store.wave_group_total and not U.animation_finished(king, 1) do
					coroutine.yield()
				end
				U.animation_start_loop_specific(king, "idle", false, store.tick_ts, 1)
			end
			coroutine.yield()
		end

		S:queue("dwarves_boss_dwarf_throne")
		for _, animation in ipairs({"up", "jump", "downOut"}) do
			U.y_animation_play_once_specific_no_flip(king, animation, store.tick_ts, 1)
		end
		simulation:queue_remove_entity(king)

		local boss = E:create_entity("enemy_boss_dwarf_mecha_kr4_007")
		boss.pos = V.v(263, 534.66)
		boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = 2, 1, P:get_start_node(2)
		boss.motion.forced_waypoint = P:node_pos(2, 1, boss.nav_path.ni)
		simulation:queue_insert_entity(boss)
		S:queue("MusicBossFight_kr4_007")
		signal.emit("boss_fight_start", boss)

		coroutine.yield()
		while store.entities[boss.id] and not boss.health.dead do
			coroutine.yield()
		end
		signal.emit("boss_fight_end")
		if boss.health.dead then
			store.force_next_wave = true
			U.y_wait_unconditional(store, 2)
			signal.emit("boss-killed", boss)
		end
	end

	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
