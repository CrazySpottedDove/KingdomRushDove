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
	if store.level_mode == GAME_MODE_CAMPAIGN then
		local home = V.v(481, 448)
		local rider = SU.insert_sprite(store, "decal_kr4_012_dragon", home)
		scripts.enemy_mega_boss_dragon_kr4_012.y_patrol(rider, store)

		S:queue("stage_kr4_012_dragonflight_land_takeoff")
		U.y_animation_play_default(rider, "outFly", nil, store.tick_ts)
		simulation:queue_remove_entity(rider)
		S:queue("barbarians_jokull_icebreak")
		SU.insert_sprite(store, "fx_kr4_012_dragon_camouflage_grietas", home)
		U.y_wait_unconditional(store, 0.35)
		SU.insert_sprite(store, "fx_kr4_012_dragon_camouflage_iceshards", home)
		for _, e in pairs(store.entities) do
			if e.template_name == "decal_kr4_012_ice" then
				simulation:queue_remove_entity(e)
			end
		end
		SU.insert_sprite(store, "fx_kr4_012_mega_boss_dragon_explotion", home)
		local boss = E:create_entity("enemy_mega_boss_dragon_kr4_012")
		boss.pos = V.v(481, 429)
		boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = 2, 2, 111
		simulation:queue_insert_entity(boss)
		S:queue("stage_kr4_012_goblincannon_drop")
		local left = SU.insert_sprite(store, "decal_kr4_012_cannon", V.v(101, 1009), true)
		local right = SU.insert_sprite(store, "decal_kr4_012_cannon", V.v(863, 1015), false)
		boss.left_cannon_id, boss.right_cannon_id = left.id, right.id
		left.boss_id, right.boss_id = boss.id, boss.id
		SU.insert_sprite(store, "decal_kr4_012_traffic", V.v(172, 225))
		S:queue("MusicBossFight_kr4_012")
		signal.emit("boss_fight_start", boss)
		coroutine.yield()
		if store.game_gui then
			store.game_gui:set_boss(boss)
		end
		while not boss.health.dead do
			coroutine.yield()
		end
		signal.emit("boss_fight_end")
		store.force_next_wave = true
		U.y_wait_unconditional(store, 2)
		signal.emit("boss-killed", boss)
	end

	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
