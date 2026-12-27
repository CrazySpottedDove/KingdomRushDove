local E = require("entity_db")
local LU = require("level_utils")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local scripts = require("game_scripts")
local signal = require("lib.hump.signal")
local simulation = require("simulation")

local level = {
	init = require("kr1.generations.kr4.frozen_north")
}

function level:update(store)
	local bounds = store.world_bounds
	local snow = E:create_entity("ps_stage_snow")
	local ps = snow.particle_system
	local drift = (bounds.top - bounds.bottom) * math.tan(ps.emit_spread * 0.5)
	snow.pos = V.v((bounds.left + bounds.right) * 0.5, bounds.top)
	ps.name = "asset_snow_particle"
	ps.emit_area_spread.x = bounds.right - bounds.left + 2 * drift
	ps.scale_var = {0.12, 0.28}
	ps.ts_offset = -25
	simulation:queue_insert_entity(snow)

	if store.level_mode == GAME_MODE_CAMPAIGN then
		signal.emit("wave-notification", "view", "TOWER_BONE_FLINGERS")
		local home = V.v(481, 448)
		local rider = SU.insert_sprite(store, "decal_kr4_012_dragon", home)
		scripts.enemy_mega_boss_dragon_kr4_012.y_patrol(rider, store, home)

		S:queue("MusicBossFight_kr4_012")
		rider.render.sprites[2].hidden = true
		local king = SU.insert_sprite(store, "decal_kr4_012_king", home)
		U.y_animation_play_default(king, "toIdle", nil, store.tick_ts)
		U.animation_start_default(king, "stand", nil, store.tick_ts, true)
		S:queue("stage_kr4_012_dragonflight_land_takeoff")
		U.y_animation_play_default(rider, "toFly", nil, store.tick_ts)
		scripts.enemy_mega_boss_dragon_kr4_012.y_fly(rider, store, V.v(bounds.right + 120, 650), 4)
		simulation:queue_remove_entity(rider)
		S:queue("stage_kr4_012_vikings_horn")
		U.y_animation_play_default(king, "callBoss", nil, store.tick_ts)
		U.animation_start_default(king, "stand", nil, store.tick_ts, true)
		S:queue("barbarians_jokull_icebreak")
		SU.insert_sprite(store, "fx_kr4_012_dragon_camouflage_grietas", home)
		U.y_wait_unconditional(store, 0.35)
		SU.insert_sprite(store, "fx_kr4_012_dragon_camouflage_iceshards", home)
		local ice
		for _, e in pairs(store.entities) do
			if e.template_name == "decal_kr4_012_ice" then
				ice = e
				break
			end
		end
		SU.insert_sprite(store, "fx_kr4_012_mega_boss_dragon_explotion", home)
		local boss = E:create_entity("enemy_mega_boss_dragon_kr4_012")
		boss.pos = V.v(home.x, home.y - 116)
		boss.king = king
		king.dragon = boss
		boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = 2, 2, 111
		simulation:queue_insert_entity(boss)
		U.y_ease_key(store, boss.pos, "y", boss.pos.y, home.y, 1.4, "quad-out", function(dt)
			ice.render.sprites[1].alpha = 255 * math.max(0, 1 - dt)
		end)
		simulation:queue_remove_entity(ice)
		U.animation_start_default(king, "talks", nil, store.tick_ts, false)
		SU.y_show_taunt_set(store, king.taunts, "reveal", 1, king.pos, nil, true)
		U.animation_start_default(king, "stand", nil, store.tick_ts, true)
		local left = SU.insert_sprite(store, "decal_kr4_012_cannon", V.v(115, 988), true)
		boss.left_cannon_id = left.id
		left.boss_id = boss.id
		local waves = E:create_entity("controller_kr4_012_waves")
		waves.boss_id = boss.id
		simulation:queue_insert_entity(waves)
		SU.insert_sprite(store, "decal_kr4_012_traffic", V.v(172, 225))
		signal.emit("show-gui")
		signal.emit("end-cinematic")
		signal.emit("boss_fight_start", boss)
		coroutine.yield()
		if store.game_gui then
			store.game_gui:set_boss(boss)
		end
		U.y_wait_unconditional(store, 15)
		local right = SU.insert_sprite(store, "decal_kr4_012_cannon", V.v(870, 1000))
		boss.right_cannon_id = right.id
		right.boss_id = boss.id
		while store.entities[boss.id] do
			coroutine.yield()
		end
		signal.emit("boss_fight_end")
		store.force_next_wave = true
		signal.emit("boss-killed", boss)
	end

	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
