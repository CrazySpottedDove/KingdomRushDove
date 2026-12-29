local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local simulation = require("simulation")
local winter = require("kr1.generations.kr4.data.winter")
local level = {}

function level:init(store)
	winter.init(self, store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		store.hud_wave_total = 15
	end
end

local function speak(store, queen, set)
	local speech = V.v(562, 696)
	U.y_animation_play_default(queen, "tauntIn", nil, store.tick_ts)
	U.animation_start(queen, "taunt", nil, store.tick_ts, true, nil, true)
	if set == "INTRO" then
		for i = 1, 2 do
			SU.y_show_taunt_set(store, queen.taunts, set, i, speech, queen.taunts.duration, true)
		end
	else
		local battle = set == "BATTLE"
		local duration = battle and 5 or queen.taunts.duration
		SU.y_show_taunt_set(store, queen.taunts, set, nil, speech, duration, false)
		U.y_wait(store, duration, function()
			return battle and store.wave_group_number >= 16
		end)
	end
	U.y_animation_play_default(queen, "tauntOut", nil, store.tick_ts)
	U.animation_start_default(queen, "throne", nil, store.tick_ts, true)
end

function level:update(store)
	local queen
	if store.level_mode == GAME_MODE_CAMPAIGN then
		local throne = SU.insert_sprite(store, "decal_static", V.v(525, 651))
		throne.render.sprites[1].name = "stage_kr4_023_stage_22_back_throne"
		throne.render.sprites[1].anchor.y = 0.245
		throne.render.sprites[1].z = Z_DECALS
		queen = SU.insert_sprite(store, "decal_kr4_023_queen", V.v(530, 664), true)
		if not store.restarted then
			coroutine.yield()
			signal.emit("hide-gui")
			signal.emit("start-cinematic")
			speak(store, queen, "INTRO")
			signal.emit("end-cinematic")
			signal.emit("show-gui")
		end
	else
		local snow = SU.insert_sprite(store, "decal_static", V.v(525, 680))
		snow.render.sprites[1].name = "stage_kr4_023_stage_22_modes_nieveBg"
		snow.render.sprites[1].z = Z_DECALS
		SU.insert_sprite(store, "decal_kr4_023_goblins", V.v(525, 680))
	end
	while store.wave_group_number == 0 do
		coroutine.yield()
	end
	SU.insert_sprite(store, "decal_kr4_023_yeti", P:node_pos_ref(6, 1, 1))
	if store.level_mode == GAME_MODE_CAMPAIGN then
		local next_taunt = store.tick_ts + math.random(40, 60)
		while store.wave_group_number < 16 do
			if store.tick_ts >= next_taunt then
				next_taunt = store.tick_ts + math.random(40, 60)
				speak(store, queen, "BATTLE")
			end
			coroutine.yield()
		end
		speak(store, queen, "BOSSFIGHT")
		U.y_wait_unconditional(store, 0.4)
		S:queue("stage_kr4_023_winterqueen_awake")
		local shake = E:create_entity("aura_screen_shake")
		shake.aura.duration = 1
		simulation:queue_insert_entity(shake)
		U.y_wait_unconditional(store, shake.aura.duration)
		SU.insert_sprite(store, "fx_kr4_023_awake_flash", V.v(REF_W / 2, REF_H / 2))
		U.y_wait_unconditional(store, 0.7)
		U.animation_start_default(queen, "idleBreak", nil, store.tick_ts, true)
		SU.insert_sprite(store, "fx_kr4_023_ice_explotion", queen.pos)
		SU.insert_sprite(store, "fx_kr4_023_icecube", queen.pos)
		U.y_wait_unconditional(store, U.fts(16))
		simulation:queue_remove_entity(queen)
		local boss = E:create_entity("enemy_winter_queen")
		boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = 3, 1, 45
		boss.pos = V.vclone(queen.pos)
		boss.motion.forced_waypoint = P:node_pos(3, 1, 45)
		simulation:queue_insert_entity(boss)
		S:queue("MusicBossFight_kr4_023")
		signal.emit("boss_fight_start", boss)
		coroutine.yield()
		while store.entities[boss.id] and not boss.health.dead do
			coroutine.yield()
		end
		signal.emit("boss_fight_end")
		store.force_next_wave = true
		if boss.health.dead then
			while not boss.defeated do
				coroutine.yield()
			end
			simulation:queue_remove_entity(boss)
			signal.emit("boss-killed", boss)
		end
	end
	winter.update(self, store)
end

return level
