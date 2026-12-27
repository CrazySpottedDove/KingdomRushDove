local E = require("entity_db")
local P = require("path_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local scripts = require("game_scripts")
local signal = require("lib.hump.signal")
local simulation = require("simulation")
local v = V.v

local tt = E:register_t("decal_kr4_016_chair", "decal")
tt.render.sprites[1].prefix = "stage_kr4_016_lightseeker_chair"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor.y = 0.05
tt.render.sprites[1].z = Z_OBJECTS

E:add_comps(tt, "taunts")
tt.taunts.duration = 2.5
tt.taunts.shoutbox = {
	tail = "bottom",
	border_color = {69, 112, 175, 255}
}
for key, count in pairs({
	INTRO = 2,
	BATTLE = 6,
	BOSSFIGHT = 1,
	END = 2
}) do
	local set = E:clone_c("taunt_set")
	set.format = "ENEMY_GERALD_" .. key .. "_TAUNT_%d"
	set.end_idx = count
	tt.taunts.sets[key] = set
end

for _, cfg in ipairs({{"waiter", "lightseeker_waiter", "in", 0.5}, {"dummy", "lightseeker_dummy", "walk", 0.53}, {"gerald", "lightseeker", "spawnWalk", 0.21}, {"cage", "veznan_cage", "in", 0.18}, {"flag", "stage15_tower_flag", "run", 0.06}}) do
	tt = E:register_t("decal_kr4_016_" .. cfg[1], "decal")
	tt.render.sprites[1].prefix = "stage_kr4_016_" .. cfg[2]
	tt.render.sprites[1].name = cfg[3]
	tt.render.sprites[1].anchor.y = cfg[4]
	tt.render.sprites[1].z = Z_OBJECTS_COVERS + 1
end
tt = E:get_template("decal_kr4_016_cage")
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 2
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "stage_kr4_016_veznan_cage_decal"
tt.render.sprites[2].animated = false
tt.render.sprites[2].z = Z_DECALS

tt = E:register_t("decal_kr4_016_party", "decal_scripted")
for i, name in ipairs({"chair", "dance2", "dance3", "chori", "choriSmoke", "dance1", "idle"}) do
	local sprite = E:clone_c("sprite")
	tt.render.sprites[i] = sprite
	sprite.prefix = "stage_kr4_016_stage15_modos_tower_party"
	sprite.name = name
	sprite.z = Z_OBJECTS_COVERS
end
tt.main_script.update = function(this, store)
	while true do
		U.y_wait_unconditional(store, math.random(4, 8))
		U.y_animation_play(this, "mozo", nil, store.tick_ts, 1, 7)
		U.animation_start_specific(this, "idle", nil, store.tick_ts, true, 7)
	end
end

tt = E:register_t("mod_kr4_016_courage", "modifier")
E:add_comps(tt, "render", "armor_buff", "tween")
tt.armor_buff.max_factor = 0.8
tt.modifier.duration = 4
tt.modifier.use_mod_offset = false
tt.main_script.insert = scripts.mod_armor_buff.insert
tt.main_script.update = scripts.mod_armor_buff.update
tt.main_script.remove = scripts.mod_armor_buff.remove
tt.render.sprites[1].name = "stage_kr4_016_paladin_modifier_effect_run"
tt.render.sprites[1].anchor.y = 0.1
tt.render.sprites[1].z = Z_EFFECTS
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "stage_kr4_016_paladin_modifier_decal_run"
tt.render.sprites[2].z = Z_DECALS
tt.tween.remove = false
for i = 1, 2 do
	local prop = E:clone_c("tween_prop")
	prop.sprite_id = i
	prop.keys = {{0, 0}, {i == 1 and 0.25 or 0.15, 255}, {3.75, 255}, {4, 0}}
	tt.tween.props[i] = prop
end

tt = E:register_t("decal_kr4_016_courage", "decal_tween")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "lightseeker_decal"
tt.render.sprites[1].z = Z_DECALS
tt.render.sprites[1].scale = v(0.25, 0.25)
tt.tween.props[1].keys = {{0, 255}, {0.7, 0}}
tt.tween.props[2] = E:clone_c("tween_prop")
tt.tween.props[2].name = "scale"
tt.tween.props[2].keys = {{0, v(0.25, 0.25)}, {0.7, v(1, 1)}}

tt = E:register_t("decal_kr4_016_groot", "decal_scripted")
E:add_comps(tt, "ui")
tt.render.sprites[1].prefix = "stage_kr4_016_stage15_groot"
tt.render.sprites[1].name = "idle1"
tt.render.sprites[1].anchor.y = 0.14
tt.ui.can_select = false
tt.ui.click_rect = V.r(-48, -12, 96, 96)
tt.ui.can_click = true
tt.main_script.update = function(this, store)
	for _, anim in ipairs({"call1", "call2", "to2", "toGroot"}) do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		U.y_animation_play_default(this, anim, nil, store.tick_ts)
		U.animation_start_default(this, anim == "to2" and "idle2" or "idle1", nil, store.tick_ts, true)
	end
	this.ui.can_click = false
	U.animation_start_default(this, "dance", nil, store.tick_ts, true)
end

local function spawn(template, pi, spi, ni, pos)
	local enemy = E:create_entity(template)
	enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = pi, spi, ni
	local node = P:node_pos(pi, spi, ni)
	enemy.pos = pos or node
	if pos then
		enemy.motion.forced_waypoint = node
	end
	simulation:queue_insert_entity(enemy)
	return enemy
end

local groups = {
	riders = {
		path = 2,
		delay = 0,
		spawns = {{"enemy_knight_rider", 2}, {"enemy_banner_bearer", 1}, {"enemy_elite_footman", 4}}
	},
	sorcerer = {
		path = 5,
		delay = 3,
		spawns = {{"enemy_high_sorcerer", 1, 1}}
	},
	elves = {
		path = 5,
		delay = 0,
		spawns = {{"enemy_elven_warrior", 4}}
	},
	paladins = {
		path = 2,
		delay = 0,
		spawns = {{"enemy_paladin", 2}}
	},
	shields = {
		path = 2,
		delay = 0,
		spawns = {{"enemy_tower_shield_knight", 2}}
	},
	elites = {
		path = 2,
		delay = 0,
		spawns = {{"enemy_elite_footman", 6}}
	},
	elites_south = {
		path = 5,
		delay = 3,
		spawns = {{"enemy_elite_footman", 6}}
	}
}

tt = E:register_t("controller_kr4_016_reinforcements")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	local group = groups[this.group]
	U.y_wait_unconditional(store, group.delay)
	for _, item in ipairs(group.spawns) do
		for i = 1, item[2] do
			local boss = store.entities[this.boss_id]
			if not boss or boss.health.dead then
				simulation:queue_remove_entity(this)
				return
			end
			spawn(item[1], group.path, item[3] or math.random(1, 3), 2)
			U.y_wait_unconditional(store, 1)
		end
	end
	simulation:queue_remove_entity(this)
end

local houses = {
	blacksmith = {
		anchor = 0.18,
		source = "enemy_footman",
		result = "enemy_paladin",
		paths = {5},
		node = 120,
		enter_offset_x = -30,
		enter_radius = 45,
		out_path = 1,
		out_subpath = 1,
		out_node = 3,
		out_offset = v(10, 20),
		schedules = {
			[GAME_MODE_CAMPAIGN] = {{5, 2}, {11, 4}, {13, 2}},
			[GAME_MODE_HEROIC] = {{4, 4}},
			[GAME_MODE_IRON] = {}
		}
	},
	stable = {
		anchor = 0.22,
		source = "enemy_paladin",
		result = "enemy_knight_rider",
		paths = {2, 3},
		node = 84,
		enter_offset_x = -50,
		enter_radius = 40,
		out_path = 6,
		out_subpath = 3,
		out_node = 2,
		out_offset = v(35, 60),
		schedules = {
			[GAME_MODE_CAMPAIGN] = {{9, 3}, {14, 3}, {15, 1}, {16, 1}},
			[GAME_MODE_HEROIC] = {{4, 4}, {6, 6}},
			[GAME_MODE_IRON] = {{1, 3}}
		}
	}
}

local function update_house(this, store)
	local cfg = houses[this.house]
	local schedule = cfg.schedules[store.level_mode]
	local units, jobs = {}, {}
	local batch, index, spawn_ts = 1, 1, 0
	local door_x = this.pos.x + cfg.enter_offset_x

	this.converting = true
	while this.converting and (schedule[batch] or #units > 0 or #jobs > 0) do
		for i = #units, 1, -1 do
			local unit = units[i]
			if not store.entities[unit.id] or unit.health.dead then
				table.remove(units, i)
			elseif unit.nav_path.ni >= cfg.node and V.dist(unit.pos.x, unit.pos.y, door_x, this.pos.y) <= cfg.enter_radius then
				simulation:queue_remove_entity(unit)
				table.remove(units, i)
				jobs[#jobs + 1] = store.tick_ts + this.change_delay
				U.animation_start_default(this, "run", nil, store.tick_ts, true)
			end
		end
		if jobs[1] and store.tick_ts >= jobs[1] then
			spawn(cfg.result, cfg.out_path, cfg.out_subpath, cfg.out_node, v(this.pos.x + cfg.out_offset.x, this.pos.y + cfg.out_offset.y))
			table.remove(jobs, 1)
			if #jobs == 0 then
				U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			end
		end

		local event = schedule[batch]
		if event and (store.wave_group_number >= event[1] or store.waves_finished) and store.tick_ts >= spawn_ts then
			local pi = cfg.paths[(index - 1) % #cfg.paths + 1]
			units[#units + 1] = spawn(cfg.source, pi, 2, P:get_start_node(pi))
			spawn_ts = store.tick_ts + this.spawn_interval
			if index == event[2] then
				batch, index = batch + 1, 1
			else
				index = index + 1
			end
		end
		coroutine.yield()
	end
	this.converting = false
end

for name, cfg in pairs(houses) do
	local template = "linirea_house_swap_" .. name
	tt = E:register_t(template, "tower")
	E:add_comps(tt, "tower_holder")
	tt.tower.type = template
	tt.tower.price = 0
	tt.tower.can_be_sold = false
	tt.tower.can_be_mod = false
	tt.tower_holder.blocked = false
	tt.ui.can_click = false
	tt.ui.can_select = false
	tt.main_script.update = update_house
	tt.house = name
	tt.change_delay = 8
	tt.spawn_interval = 0.6
	for i = 1, 2 do
		local sprite = E:clone_c("sprite")
		sprite.prefix = "stage_kr4_016_" .. name .. "_" .. i
		sprite.name = "idle"
		sprite.anchor.y = cfg.anchor
		sprite.z = Z_OBJECTS
		tt.render.sprites[i] = sprite
	end
	U.set_terrain_style(tt, TERRAIN_STYLE_KR4_LINIREA)
end

tt = E:register_t("fx_kr4_016_caravan_call", "decal_tween")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "caravan_thief_call"
tt.render.sprites[1].z = Z_OBJECTS_COVERS
tt.tween.props[1].keys = {{0, 255}, {1.65, 255}, {1.9, 0}}
tt.tween.props[2] = E:clone_c("tween_prop")
tt.tween.props[2].name = "scale"
tt.tween.props[2].keys = {{0, v(0.5, 0.5)}, {0.2, v(1.1, 1.1)}, {0.35, v(1, 1)}, {1.5, v(1, 1)}, {1.65, v(1.05, 1.05)}, {1.9, v(0.3, 0.3)}}

tt = E:register_t("linirea_caravan", "tower")
E:add_comps(tt, "attacks", "user_selection")
tt.tower.type = "linirea_caravan"
tt.tower.price = 0
tt.tower.can_be_sold = false
tt.tower.can_be_mod = false
tt.tower.can_hover = true
tt.tower.menu_offset = v(0, 18)
tt.info.i18n_key = "TOWER_CARAVAN"
tt.info.portrait = "kr4_info_portraits_towers_0025"
tt.info.fn = scripts.tower_barrack_mercenaries.get_info
tt.ui.click_rect = V.r(-55, -18, 110, 80)
tt.user_selection.allowed = true
tt.user_selection.can_select_point_fn = scripts.power_reinforcements_control.can_select_point
tt.render.sprites[1].animated = false
tt.render.sprites[1].offset = v(0, 10)
tt.render.sprites[1].z = Z_DECALS
U.set_terrain_style(tt, TERRAIN_STYLE_KR4_LINIREA)
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "caravan"
tt.render.sprites[2].anchor.y = 0.22
tt.render.sprites[2].z = Z_OBJECTS
tt.render.sprites[3] = E:clone_c("sprite")
tt.render.sprites[3].prefix = "stage_kr4_016_caravan_thief"
tt.render.sprites[3].name = "idle"
tt.render.sprites[3].anchor.y = 0.12
tt.render.sprites[3].offset = v(0, 18)
tt.render.sprites[3].z = Z_OBJECTS
tt.attacks.hide_range = true
tt.attacks.list[1] = E:clone_c("custom_attack")
tt.attacks.list[1].price = 60
tt.attacks.list[1].packs = {{"soldier_linirea_caravan_bandit", "soldier_linirea_caravan_raider"}, {"soldier_linirea_caravan_bandit", "soldier_linirea_caravan_marauder"}, {"soldier_linirea_caravan_bandit", "soldier_linirea_caravan_bandit"}}
tt.attacks.list[2] = E:clone_c("custom_attack")
tt.attacks.list[2].price = 120
tt.attacks.list[2].packs = {{"soldier_linirea_caravan_bandit", "soldier_linirea_caravan_bandit", "soldier_linirea_caravan_raider"}, {"soldier_linirea_caravan_bandit", "soldier_linirea_caravan_bandit", "soldier_linirea_caravan_marauder"}}
tt.caravan_offsets = {
	[2] = {v(-12, 0), v(12, 0)},
	[3] = {v(-18, -4), v(0, 10), v(18, -4)}
}
tt.main_script.update = function(this, store)
	local us = this.user_selection
	local thief = this.render.sprites[3]
	local next_ts = store.tick_ts + math.random(20, 30)
	local next_tip = store.tick_ts + 25
	while true do
		if store.tick_ts >= next_tip then
			local fx = SU.insert_sprite(store, "fx_kr4_016_caravan_call", v(this.pos.x, this.pos.y + thief.offset.y + 50))
			fx.tween.ts = store.tick_ts
			next_tip = next_tip + 25
		end
		if us.new_pos then
			local dest, attack = us.new_pos, this.attacks.list[us.arg]
			us.arg, us.new_pos = nil, nil
			if store.player_gold >= attack.price then
				store.player_gold = store.player_gold - attack.price
				U.animation_start_once_specific_no_flip(this, "call", store.tick_ts, 3)

				local pack = table.random(attack.packs)
				local offsets = this.caravan_offsets[#pack]
				for i, template in ipairs(pack) do
					local soldier = E:create_entity(template)
					soldier.pos = v(dest.x, dest.y + 36)
					soldier.nav_rally.center = V.vclone(dest)
					soldier.nav_rally.pos = v(dest.x + offsets[i].x, dest.y + offsets[i].y)
					soldier.nav_rally.new = true
					soldier.tween.ts = store.tick_ts
					SU.soldier_inherit_tower_buff_factor(soldier, this, store.tick_ts)
					simulation:queue_insert_entity(soldier)
					signal.emit("tower-spawn", this, soldier)
				end
			end
		elseif thief.name ~= "idle" and U.animation_finished(this, 3) then
			U.animation_start_loop_specific(this, "idle", false, store.tick_ts, 3)
		elseif thief.name == "idle" and store.tick_ts >= next_ts and not us.in_progress and not us.menu_shown then
			U.animation_start_once_specific_no_flip(this, "throwCoin", store.tick_ts, 3)
			next_ts = store.tick_ts + math.random(20, 30)
		end
		coroutine.yield()
	end
end

local function caravan_soldier(name, portrait, hp, armor, anchor, bar_y, slot_x, hit_y)
	local tt = E:register_t("soldier_linirea_caravan_" .. name, "soldier_militia")
	E:add_comps(tt, "reinforcement", "nav_grid", "tween")
	tt.health.dead_lifetime = 3
	tt.health.hp_max = hp
	tt.health.armor = armor
	tt.health_bar.offset = v(0, bar_y)
	tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
	tt.info.fn = scripts.soldier_reinforcement.get_info
	tt.info.i18n_key = string.upper(name)
	tt.info.portrait = "kr4_info_portraits_enemies_" .. portrait
	tt.info.random_name_count = 0
	tt.info.random_name_format = nil
	tt.main_script.insert = scripts.soldier_reinforcement.insert
	tt.main_script.update = scripts.soldier_reinforcement.update
	tt.melee.attacks[1].animation = "attack"
	tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
	tt.regen.cooldown = 2
	tt.regen.health = 0
	tt.reinforcement.duration = 18
	tt.reinforcement.fade = nil
	tt.reinforcement.fade_in = nil
	tt.reinforcement.fade_out = nil
	tt.render.sprites[1].prefix = "stage_kr4_016_" .. name
	tt.render.sprites[1].name = "walkDown"
	tt.render.sprites[1].anchor.y = anchor
	tt.render.sprites[1].angles.walk = {"walk", "walk", "walkDown"}
	tt.render.sprites[2] = E:clone_c("sprite")
	tt.render.sprites[2].animated = false
	tt.render.sprites[2].name = "linirea_caravan_" .. name .. "_shadow"
	tt.render.sprites[2].anchor.y = anchor
	tt.render.sprites[2].z = Z_DECALS
	tt.render.sprites[2].is_shadow = true
	tt.tween.remove = false
	tt.tween.run_once = true
	for i = 1, 2 do
		tt.render.sprites[i].alpha = 0
		tt.tween.props[i] = E:clone_c("tween_prop")
		tt.tween.props[i].sprite_id = i
		tt.tween.props[i].keys = {{0, 0}, {0.25, 255}}
	end
	tt.soldier.melee_slot_offset = v(slot_x, 0)
	tt.ui.click_rect = V.r(-16, 0, 32, math.max(32, bar_y))
	tt.unit.hit_offset = v(0, hit_y)
	tt.unit.marker_offset = v(0, 0)
	tt.unit.mod_offset = v(0, hit_y)
	tt.unit.price = 0
	return tt
end

tt = caravan_soldier("bandit", "0049", 180, 0, 0.12, 30, 12, 12)
tt.melee.attacks[1].cooldown = 0.6
tt.melee.attacks[1].damage_min = 15
tt.melee.attacks[1].damage_max = 25
tt.melee.attacks[1].hit_time = 0.23
tt.melee.attacks[1].hit_times = {0.23, 0.43}
tt.melee.attacks[1].loops = 1
tt.melee.attacks[1].animations = {nil, "attack"}

tt = caravan_soldier("raider", "0050", 220, 0, 0.15, 42, 19, 20)
E:add_comps(tt, "ranged")
tt.info.ranged_damage_icon = "physical"
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_min = 15
tt.melee.attacks[1].damage_max = 25
tt.melee.attacks[1].hit_time = 0.33
tt.ranged.go_back_during_cooldown = true
tt.ranged.attacks[1].animation = "range"
tt.ranged.attacks[1].bullet = "linirea_caravan_raider_projectile"
tt.ranged.attacks[1].bullet_start_offset = {v(0, 20)}
tt.ranged.attacks[1].cooldown = 1.5
tt.ranged.attacks[1].max_range = 300
tt.ranged.attacks[1].min_range = 120
tt.ranged.attacks[1].shoot_time = 0.7
tt.ranged.attacks[1].vis_bans = F_NIGHTMARE
tt.ranged.attacks[1].vis_flags = F_RANGED

tt = E:register_t("linirea_caravan_raider_projectile", "arrow")
tt.bullet.damage_min = 25
tt.bullet.damage_max = 40
tt.bullet.flight_time = U.fts(18)
tt.bullet.miss_decal = "linirea_caravan_raider_projectile_decal"
tt.render.sprites[1].name = "linirea_caravan_raider_projectile"

tt = E:register_t("linirea_caravan_raider_projectile_decal", "fx")
tt.render.sprites[1].name = "stage_kr4_016_raider_projectile_decal_run"

tt = caravan_soldier("marauder", "0051", 380, 0.5, 0.12, 45, 22, 22)
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_min = 40
tt.melee.attacks[1].damage_max = 60
tt.melee.attacks[1].hit_time = 0.33
