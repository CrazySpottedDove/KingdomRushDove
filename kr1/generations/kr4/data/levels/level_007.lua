local A = require("animation_db")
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

local function waves_active(store)
	return not store.waves_finished or LU.has_alive_enemies(store)
end

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		local king = E:create_entity("decal_kr4_007_boss")
		king.pos = V.v(260, 628)
		simulation:queue_insert_entity(king)

		local taunts = king.taunts
		local next_steal_ts = store.tick_ts + math.random(45, 50)
		local next_swim_ts = store.tick_ts + math.random(12, 18)
		U.y_wait_unconditional(store, 1)
		for i = 1, taunts.sets.intro.end_idx do
			U.animation_start_once_specific_no_flip(king, "angry", store.tick_ts, 1)
			SU.y_show_taunt_set(store, taunts, "intro", i, king.pos, nil, true)
		end

		local next_taunt_ts = store.tick_ts + math.random(taunts.delay_min, taunts.delay_max)
		local count = taunts.sets.battle.end_idx
		local line = math.random(count)
		while waves_active(store) do
			if store.wave_group_number > 0 and store.tick_ts >= next_steal_ts and store.player_gold >= 1000 then
				next_steal_ts = store.tick_ts + math.random(45, 50)
				king.render.sprites[1].hidden = true
				local coins = "stage_kr4_007_boss_dwarf_coins_run"
				local grab_delay = 5 / FPS
				local grab_duration = grab_delay + A:animation_duration(coins)
				for i = 1, 5 do
					local end_ts = store.tick_ts + grab_duration
					signal.emit("hud-gold-fx", "stage_kr4_007_boss_dwarf_steal", V.v(0.25, 0.16), grab_duration)
					U.y_wait_unconditional(store, grab_delay)
					if waves_active(store) and store.player_gold > 0 then
						store.player_gold = math.max(0, store.player_gold - 2)
						signal.emit("hud-gold-fx", coins, V.v(0.28, 0.2))
						S:queue("dwarves_boss_dwarf_coin_steal")
					end
					U.y_wait_unconditional(store, end_ts - store.tick_ts)
					if not waves_active(store) or store.player_gold == 0 then
						break
					end
				end
				king.render.sprites[1].hidden = false
			elseif store.tick_ts >= next_swim_ts then
				U.y_animation_play_once_specific_no_flip(king, "swim", store.tick_ts, 1)
				next_swim_ts = store.tick_ts + math.random(22, 32)
			elseif store.tick_ts >= next_taunt_ts then
				U.animation_start_once_specific_no_flip(king, "angry", store.tick_ts, 1)
				SU.y_show_taunt_set(store, taunts, "battle", line, king.pos, nil, true)
				line = (line + math.random(1, count - 1) - 1) % count + 1
				next_taunt_ts = store.tick_ts + math.random(taunts.delay_min, taunts.delay_max)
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

		local reinforcements = E:create_entity("spawner_kr4_007_boss")
		simulation:queue_insert_entity(reinforcements)
		local next_spawn_ts = store.tick_ts + reinforcements.cycle_time
		coroutine.yield()
		while store.entities[boss.id] and not boss.health.dead do
			if store.tick_ts >= next_spawn_ts then
				reinforcements.respawn = true
				next_spawn_ts = store.tick_ts + reinforcements.cycle_time
			end
			coroutine.yield()
		end
		reinforcements.interrupt = true
		signal.emit("boss_fight_end")
		if boss.health.dead then
			store.force_next_wave = true
			U.y_wait_unconditional(store, 2)
			signal.emit("boss-killed", boss)
		end
	end

	while waves_active(store) do
		coroutine.yield()
	end
end

return level
