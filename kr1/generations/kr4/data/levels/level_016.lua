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
		local chair = SU.insert_sprite(store, "decal_kr4_016_chair", V.v(113, 408))
		SU.insert_sprite(store, "decal_kr4_016_flag", V.v(266, 354))
		for _, cfg in ipairs({{"shield", 186, 397}, {"tower_sun_flag_0002", 90, 320}}) do
			local decal = SU.insert_sprite(store, "decal_static", V.v(cfg[2], cfg[3]))
			decal.render.sprites[1].name = "stage_kr4_016_stage15_" .. cfg[1]
			decal.render.sprites[1].z = Z_OBJECTS + 1
		end
		if not store.restarted then
			coroutine.yield()
			signal.emit("hide-gui")
			signal.emit("start-cinematic")
			U.y_wait_unconditional(store, 0.5)
			for i = 1, 2 do
				SU.y_show_taunt_set(store, chair.taunts, "INTRO", i, V.v(135, 500), nil, true)
			end
			U.y_wait_unconditional(store, 0.75)
			signal.emit("end-cinematic")
			signal.emit("show-gui")
		end
		signal.emit("wave-notification", "view", "TOWER_ORC_SHAMAN_TOWER_BALLOON")
		while store.wave_group_number == 0 do
			coroutine.yield()
		end
		local drinks = 0
		local drink_ts = store.tick_ts + math.random(30, 35)
		local taunt_ts = store.tick_ts + math.random(40, 60)
		while not store.waves_finished or LU.has_alive_enemies(store) do
			if store.tick_ts >= taunt_ts then
				SU.y_show_taunt_set(store, chair.taunts, "BATTLE", nil, V.v(180, 490))
				taunt_ts = store.tick_ts + math.random(40, 60)
			end
			if store.tick_ts >= drink_ts then
				U.y_animation_play_default(chair, "drink", nil, store.tick_ts)
				drinks = drinks + 1
				if drinks == 2 then
					local waiter = SU.insert_sprite(store, "decal_kr4_016_waiter", V.v(chair.pos.x - 70.8, chair.pos.y - 14.8))
					local sprite = waiter.render.sprites[1]
					sprite.z = Z_OBJECTS
					U.y_animation_play_default(waiter, "in", nil, store.tick_ts)
					sprite.z = Z_OBJECTS_COVERS + 1
					U.animation_start_default(chair, "idleEmptyGlass", nil, store.tick_ts, true)
					U.y_animation_play_default(waiter, "serve", nil, store.tick_ts)
					U.animation_start_default(chair, "idle", nil, store.tick_ts, true)
					sprite.z = Z_OBJECTS
					U.y_animation_play_default(waiter, "out", nil, store.tick_ts)
					simulation:queue_remove_entity(waiter)
					drinks = 0
				else
					U.animation_start_default(chair, "idle", nil, store.tick_ts, true)
				end
				drink_ts = store.tick_ts + math.random(30, 35)
			end
			coroutine.yield()
		end

		signal.emit("hide-gui")
		signal.emit("start-cinematic")
		SU.y_show_taunt_set(store, chair.taunts, "BOSSFIGHT", 1, V.v(125, 500), nil, true)
		U.y_animation_play_default(chair, "standUp", nil, store.tick_ts)
		U.animation_start_default(chair, "idleEmpty", nil, store.tick_ts, true)
		local dummy = SU.insert_sprite(store, "decal_kr4_016_dummy", chair.pos)
		U.animation_start_default(dummy, "walk", true, store.tick_ts, true)
		U.y_ease_keys(store, {dummy.pos}, {"x"}, {chair.pos.x}, {67}, 0.6)
		U.animation_start_default(dummy, "walkDown", false, store.tick_ts, true)
		U.y_ease_keys(store, {dummy.pos}, {"y"}, {chair.pos.y}, {386}, 0.9)
		dummy.render.sprites[1].z = Z_OBJECTS
		U.y_animation_play_default(dummy, "climbDown", nil, store.tick_ts)
		simulation:queue_remove_entity(dummy)

		U.y_wait_unconditional(store, 2)
		local boss = E:create_entity("enemy_lightseeker_kr4_016")
		local entry = SU.insert_sprite(store, "decal_kr4_016_gerald", V.v(140, 310))
		entry.render.sprites[1].z = Z_OBJECTS
		local dest = P:node_pos(4, 1, 99)
		local pos = entry.pos
		local duration = V.dist(pos.x, pos.y, dest.x, dest.y) / boss.motion.max_speed
		U.y_ease_keys(store, {pos, pos}, {"x", "y"}, {pos.x, pos.y}, {dest.x, dest.y}, duration)
		U.y_animation_play_default(entry, "spawnEnd", nil, store.tick_ts)
		simulation:queue_remove_entity(entry)
		signal.emit("end-cinematic")
		signal.emit("show-gui")
		boss.pos = V.vclone(dest)
		boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = 4, 1, 99
		simulation:queue_insert_entity(boss)
		S:queue("MusicBossFight_kr4_016")
		signal.emit("boss_fight_start", boss)

		coroutine.yield()
		while store.entities[boss.id] and not boss.health.dead do
			coroutine.yield()
		end
		signal.emit("boss_fight_end")
		if boss.health.dead then
			boss.render.sprites[1].z = Z_OBJECTS_COVERS
			for _, tower in pairs(store.towers) do
				if tower.converting then
					tower.converting = false
				end
			end
			store.force_next_wave = true
			LU.kill_all_enemies(store, true)
			signal.emit("hide-gui")
			signal.emit("start-cinematic")
			while not boss.defeated and store.entities[boss.id] do
				coroutine.yield()
			end
			local pos = V.v(math.max(135, math.min(889, boss.pos.x)), boss.pos.y + 65)
			for i = 1, 2 do
				SU.y_show_taunt_set(store, chair.taunts, "END", i, pos, nil, true)
			end
			local cage = SU.insert_sprite(store, "decal_kr4_016_cage", boss.pos)
			U.y_animation_play_default(cage, "in", nil, store.tick_ts)
			U.y_animation_play_default(cage, "loop", nil, store.tick_ts)
			simulation:queue_remove_entity(boss)
			signal.emit("end-cinematic")
			signal.emit("show-gui")
			signal.emit("boss-killed", boss)
		end
	else
		local flag = SU.insert_sprite(store, "decal_kr4_016_flag", V.v(280, 347))
		flag.render.sprites[1].prefix = "stage_kr4_016_stage15_modos_flag"
		for _, cfg in ipairs({{"modos_shield", 207, 260}, {"tower_sun_flag_0001", 90, 320}, {"modos_banderines", 83, 363}, {"modos_papelpicado", 115, 410}}) do
			local decal = SU.insert_sprite(store, "decal_static", V.v(cfg[2], cfg[3]))
			decal.render.sprites[1].name = "stage_kr4_016_stage15_" .. cfg[1]
			decal.render.sprites[1].z = Z_OBJECTS + 1
		end
		SU.insert_sprite(store, "decal_kr4_016_party", V.v(114, 359))
	end

	while not store.waves_finished or LU.has_alive_enemies(store) or table.find(store.towers, function(_, tower)
		return tower.converting
	end) do
		coroutine.yield()
	end
end

return level
