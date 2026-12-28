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

function level:init(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		store.hud_wave_total = 15
	end
end

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		local sage = SU.insert_sprite(store, "decal_kr4_020_polyx", v(102, 381))
		local water = SU.insert_sprite(store, "decal_kr4_020_water", v(100, 384))
		local mask = SU.insert_sprite(store, "decal_static", v(87.988, 323.319))
		mask.render.sprites[1].name = "stage_kr4_020_stage_19_mask_2"
		mask.render.sprites[1].anchor.y = 0
		mask.render.sprites[1].z = Z_DECALS + 4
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
		while store.wave_group_number == 0 do
			coroutine.yield()
		end
		local next_inflate = store.tick_ts + math.random(40, 60)
		local next_taunt = store.tick_ts + math.random(40, 60)
		while store.wave_group_number < 16 do
			if store.tick_ts >= next_taunt then
				U.animation_start_default(sage, "talk", nil, store.tick_ts, true)
				U.y_wait_unconditional(store, 0.067)
				SU.y_show_taunt_set(store, sage.taunts, "BATTLE", nil, speech, 3.5, true)
				U.animation_start_default(sage, "walk", nil, store.tick_ts, true)
				next_taunt = store.tick_ts + math.random(40, 60)
			elseif store.tick_ts >= next_inflate then
				U.y_animation_play_default(sage, "inflate", nil, store.tick_ts)
				U.animation_start_default(sage, "walk", nil, store.tick_ts, true)
				next_inflate = store.tick_ts + math.random(40, 60)
			end
			coroutine.yield()
		end
		signal.emit("hide-gui")
		signal.emit("start-cinematic")
		U.animation_start_default(sage, "talk", nil, store.tick_ts, true)
		SU.y_show_taunt_set(store, sage.taunts, "BOSSFIGHT", 1, speech, nil, true)
		U.animation_start_default(sage, "out", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, U.fts(10))
		sage.render.sprites[1].z = Z_OBJECTS
		sage.render.sprites[2].z = Z_OBJECTS + 1
		sage.render.sprites[3].z = Z_OBJECTS + 1
		U.y_animation_wait_default(sage)
		simulation:queue_remove_entity(water)
		local dest = P:node_pos(2, 1, 47)
		U.animation_start_default(sage, "walk", nil, store.tick_ts, true)
		SU.insert_sprite(store, "fx_kr4_020_teleport", sage.pos)
		U.y_wait_unconditional(store, 0.5)
		simulation:queue_remove_entity(sage)
		SU.insert_sprite(store, "fx_kr4_020_teleport_back", dest)
		U.y_wait_unconditional(store, 0.5)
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
