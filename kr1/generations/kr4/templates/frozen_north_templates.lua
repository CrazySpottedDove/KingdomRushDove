local E = require("entity_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local scripts = require("scripts")
local signal = require("lib.hump.signal")
local simulation = require("simulation")
local v = V.v

local tt = E:register_t("tower_holder_blocked_kr4_ice", "tower_holder_blocked")
U.set_terrain_style(tt, TERRAIN_STYLE_KR4_ICE)
tt.tower_holder.unblock_price = 80
tt.render.sprites[1].name = "kr4_terrain_ice_blocked_flag"

tt = E:register_t("mercenary_troll_hut", "tower_barrack_1")
tt.tower.type = "mercenary_troll_hut"
tt.tower.price = 0
tt.tower.can_be_sold = false
tt.tower.can_be_mod = false
tt.tower.menu_offset = v(0, 18)
tt.mercenary = true
tt.info.fn = scripts.tower_barrack_mercenaries.get_info
tt.info.portrait = "kr4_info_portraits_towers_0024"
U.set_terrain_style(tt, TERRAIN_STYLE_KR4_ICE)

for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix = "mercenary_troll_hut_layer" .. i
	s.name = "idle"
	s.group = "hut"
	s.anchor.y = 0.118
	s.z = Z_OBJECTS
	tt.render.sprites[i + 1] = s
end

tt.barrack.door_hold_time = 1
tt.barrack.soldier_type = "mercenary_troll_hunter_spear"
tt.barrack.respawn_offset = v(0, -14)
tt.ui.click_rect = V.r(-58, -20, 116, 85)
tt.sound_events.mute_on_level_insert = true
tt.sound_events.change_rally_point = "ReinforcementTaunt"

tt.main_script.update = function(this, store)
	local b = this.barrack
	while true do
		for i = #b.soldiers, 1, -1 do
			if not store.entities[b.soldiers[i].id] then
				table.remove(b.soldiers, i)
				for j = i, #b.soldiers do
					b.soldiers[j].soldier.tower_soldier_idx = j
				end
				b.rally_fn(this, store, true)
			end
		end

		if b.unit_bought then
			local soldier = E:create_entity(b.unit_bought)
			b.unit_bought = nil
			if #b.soldiers < b.max_soldiers and store.player_gold >= soldier.unit.price then
				store.player_gold = store.player_gold - soldier.unit.price
				if not b.door_open then
					U.y_animation_play_group(this, "open", nil, store.tick_ts, 1, "hut")
					b.door_open = true
				end
				b.door_open_ts = store.tick_ts
				table.insert(b.soldiers, soldier)
				soldier.soldier.tower_id = this.id
				soldier.soldier.tower_soldier_idx = #b.soldiers
				soldier.pos = v(V.add(this.pos.x, this.pos.y, b.respawn_offset.x, b.respawn_offset.y))
				SU.soldier_inherit_tower_buff_factor(soldier, this, store.tick_ts)
				simulation:queue_insert_entity(soldier)
				b.rally_fn(this, store, true)
				signal.emit("tower-spawn", this, soldier)
			end
		end

		if b.door_open and store.tick_ts - b.door_open_ts > b.door_hold_time then
			U.y_animation_play_group(this, "close", nil, store.tick_ts, 1, "hut")
			b.door_open = false
		end
		coroutine.yield()
	end
end

tt = E:register_t("mercenary_troll_hunter_spear", "soldier_militia")
tt.health.dead_lifetime = 3
tt.health.hp_max = 120
tt.health_bar.offset = v(0, 34)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.info.portrait = "kr4_info_portraits_soldiers_0009"
tt.info.random_name_format = nil
tt.melee.attacks[1].damage_min = 6
tt.melee.attacks[1].damage_max = 8
tt.melee.attacks[1].hit_time = 0.47
tt.regen.cooldown = 2
tt.regen.health = 10
tt.render.sprites[1].prefix = "mercenary_troll_spear"
tt.render.sprites[1].anchor.y = 0.23
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "mercenary_troll_spear_shadow"
tt.render.sprites[2].anchor.y = 0.23
tt.render.sprites[2].z = Z_DECALS + 1
tt.soldier.melee_slot_offset = v(18, 0)
tt.sound_events.change_rally_point = nil
tt.unit.price = 40

tt = E:register_t("mercenary_troll_hunter_axe", "mercenary_troll_hunter_spear")
E:add_comps(tt, "ranged")
tt.health.hp_max = 180
tt.health_bar.offset = v(0, 37)
tt.info.portrait = "kr4_info_portraits_soldiers_0010"
tt.info.ranged_damage_icon = "physical"
tt.melee.attacks[1].damage_min = 15
tt.melee.attacks[1].damage_max = 20
tt.melee.attacks[1].hit_time = 0.33
tt.ranged.go_back_during_cooldown = true
tt.ranged.attacks[1].animation = "attackRange"
tt.ranged.attacks[1].bullet = "mercenary_troll_hunter_axe_projectile"
tt.ranged.attacks[1].bullet_start_offset = {v(14, 44)}
tt.ranged.attacks[1].cooldown = 1.3
tt.ranged.attacks[1].max_range = 150
tt.ranged.attacks[1].min_range = 61
tt.ranged.attacks[1].shoot_time = U.fts(10)
tt.motion.max_speed = 60
tt.regen.health = 22
tt.render.sprites[1].prefix = "mercenary_troll_hunter"
tt.render.sprites[1].anchor.y = 0.29
tt.render.sprites[2].name = "mercenary_troll_hunter_shadow"
tt.render.sprites[2].anchor.y = 0.29
tt.unit.price = 80

tt = E:register_t("mercenary_troll_hunter_axe_projectile", "arrow")
tt.bullet.damage_min = 8
tt.bullet.damage_max = 12
tt.bullet.damage_type = DAMAGE_PHYSICAL
tt.bullet.flight_time = U.fts(10)
tt.bullet.miss_decal = "mercenary_troll_hunter_axe_decal"
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "mercenary_troll_hunter_proy"

tt = E:register_t("mercenary_troll_hunter_axe_decal", "decal_timed")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "mercenary_troll_hunter_decal"
tt.render.sprites[1].z = Z_DECALS
tt.timed.duration = 1.5

tt = E:register_t("decal_kr4_viking_boss", "decal")
E:add_comps(tt, "taunts")
tt.taunts.offset = v(0, -8)
tt.taunts.shoutbox = {
	tail = "top",
	dialog = {255, 153, 0, 255},
	bg_color = {0, 0, 0, 255},
	duration = tt.taunts.duration
}
tt.taunts.sets.battle = E:clone_c("taunt_set")
tt.taunts.sets.battle.format = "ENEMY_VIKING_BOSS_TAUNT_%d"
tt.taunts.sets.battle.end_idx = 6

tt = E:register_t("mod_kr4_blizzard", "mod_svell_druid_tower_frost")
tt.required_clicks = 3
tt.sound_events.remove = "ice_break"
