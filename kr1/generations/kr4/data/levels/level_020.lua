local E = require("entity_db")
local LU = require("level_utils")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local simulation = require("simulation")
local v = V.v

local level = {
	crystals = {}
}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		local sage = SU.insert_sprite(store, "decal_kr4_020_polyx", v(102, 381))
		local water = SU.insert_sprite(store, "decal_kr4_020_water", v(100, 384))
		local mask = SU.insert_sprite(store, "decal_static", v(93, 324))
		mask.render.sprites[1].name = "stage_kr4_020_stage_19_mask_2"
		mask.render.sprites[1].anchor.y = 0
		mask.render.sprites[1].z = Z_OBJECTS + 2
		local speech = v(128, 500)
		if not store.restarted then
			coroutine.yield()
			signal.emit("hide-gui")
			signal.emit("start-cinematic")
			U.y_wait_unconditional(store, 0.5)
			for i = 1, 2 do
				U.animation_start_default(sage, "talk", nil, store.tick_ts, true)
				SU.y_show_taunt_set(store, sage.taunts, "INTRO", i, speech, nil, true)
				U.animation_start_default(sage, "walk", nil, store.tick_ts, true)
				U.y_wait_unconditional(store, 0.5)
			end
			signal.emit("end-cinematic")
			signal.emit("show-gui")
		end
		local next_taunt = store.tick_ts + math.random(40, 60)
		while store.wave_group_number < 16 do
			if store.wave_group_number > 0 and store.tick_ts >= next_taunt then
				SU.y_show_taunt_set(store, sage.taunts, "BATTLE", nil, speech)
				U.y_animation_play_default(sage, math.random() < 0.5 and "talk" or "inflate", nil, store.tick_ts)
				U.animation_start_default(sage, "walk", nil, store.tick_ts, true)
				next_taunt = store.tick_ts + math.random(40, 60)
			end
			coroutine.yield()
		end
		signal.emit("hide-gui")
		signal.emit("start-cinematic")
		U.animation_start_default(sage, "talk", nil, store.tick_ts, true)
		SU.y_show_taunt_set(store, sage.taunts, "BOSSFIGHT", 1, speech, nil, true)
		U.y_animation_play_default(sage, "out", nil, store.tick_ts)
		simulation:queue_remove_entity(water)
		local dest = P:node_pos(2, 1, 47)
		U.animation_start_default(sage, "walk", nil, store.tick_ts, true)
		U.y_ease_keys(store, {sage.pos, sage.pos}, {"x", "y"}, {sage.pos.x, sage.pos.y}, {dest.x, dest.y}, V.dist(sage.pos.x, sage.pos.y, dest.x, dest.y) / 50)
		simulation:queue_remove_entity(sage)
		local boss = E:create_entity("enemy_boss_anurian")
		boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = 2, 1, 47
		boss.pos = V.vclone(dest)
		simulation:queue_insert_entity(boss)
		S:queue("MusicBossFight_kr4_020")
		signal.emit("end-cinematic")
		signal.emit("show-gui")
		signal.emit("boss_fight_start", boss)
		coroutine.yield()
		while store.entities[boss.id] and not boss.health.dead do
			coroutine.yield()
		end
		signal.emit("boss_fight_end")
		if boss.health.dead then
			store.force_next_wave = true
			LU.kill_all_enemies(store, true)
			signal.emit("hide-gui")
			signal.emit("start-cinematic")
			while not boss.defeated do
				coroutine.yield()
			end
			simulation:queue_remove_entity(boss)
			signal.emit("end-cinematic")
			signal.emit("show-gui")
			signal.emit("boss-killed", boss)
		end
	else
		for _, item in ipairs({{"decorations", 37, 474}, {"drinks", 174, 423}}) do
			local deco = SU.insert_sprite(store, "decal_static", v(item[2], item[3]))
			deco.render.sprites[1].name = "stage_kr4_020_Stage_19_pool_party_" .. item[1]
		end
		for _, item in ipairs({{"goblin_1", 91, 405}, {"goblin_2", 132, 434}, {"ball", 114, 471}}) do
			local deco = SU.insert_sprite(store, "decal", v(item[2], item[3]))
			deco.render.sprites[1].name = "stage_kr4_020_stage_19_pool_party_" .. item[1] .. "_run"
		end
		SU.insert_sprite(store, "decal_kr4_020_goblin", v(82, 450))
	end
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
