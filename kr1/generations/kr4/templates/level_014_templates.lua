local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local scripts = require("scripts")
local signal = require("lib.hump.signal")
local simulation = require("simulation")
local v = V.v

local tt = E:register_t("tunnel_kr4_014", "tunnel_KR5")
tt.tunnel.pick_ni = 101
tt.tunnel.duration = 0.5
tt.main_script.insert = function(this, store)
	store.level.tunnels[this.tunnel.pick_pi] = this.tunnel
	return true
end

tt = E:register_t("decal_kr4_014_gummi_bears", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-49, -39, 102, 61)
for i = 1, 4 do
	local sprite = E:clone_c("sprite")
	sprite.prefix = "stage_kr4_014_gummi_bears_layer" .. i
	sprite.name = "idle"
	sprite.z = Z_OBJECTS
	tt.render.sprites[i] = sprite
end

tt.main_script.update = function(this, store)
	for i = 1, 3 do
		this.ui.can_click = true
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		S:queue("stage_kr4_014_bearsmalldoor_open")
		U.y_animation_play_default(this, "gummi" .. i .. "Eyes", nil, store.tick_ts)
		U.y_animation_play_default(this, "gummi" .. i, nil, store.tick_ts)
		S:queue("stage_kr4_014_bearsmalldoor_close")
	end
	U.animation_start_default(this, "idle", nil, store.tick_ts, true)
end

tt = E:register_t("fx_kr4_014_alleria_end", "fx")
tt.render.sprites[1].name = "stage_kr4_014_alleria_cutscene"
tt.render.sprites[1].anchor.y = 0.25
tt.render.sprites[1].z = Z_OBJECTS

tt = E:register_t("fx_kr4_014_alleria_leaves", "fx")
tt.render.sprites[1].name = "stage_kr4_014_alleria_leaves_run"
tt.render.sprites[1].anchor.y = 0.25
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = E:register_t("decal_kr4_014_alleria_arrow", "decal_timed")
tt.render.sprites[1].name = "stage_kr4_014_alleria_arrow_decal_run"
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("bullet_kr4_014_alleria", "arrow")
tt.render.sprites[1].name = "alleria_arrow"
tt.render.sprites[1].flip_x = true
tt.bullet.damage_min = 40
tt.bullet.damage_max = 80
tt.bullet.hit_fx = "decal_kr4_014_alleria_arrow"
tt.bullet.miss_decal = nil
tt.bullet.miss_fx = "decal_kr4_014_alleria_arrow"

tt = E:register_t("enemy_alleria", "enemy")
E:add_comps(tt, "melee", "ranged")
tt.enemy.gold = 0
tt.enemy.lives_cost = 1
tt.enemy.melee_slot = v(20, 0)
tt.health.hp_max = 500
tt.health_bar.offset = v(0, 48)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.info.portrait = "info_portraits_heroes_0002"
tt.melee.attacks[1].animation = "melee1"
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_min = 50
tt.melee.attacks[1].damage_max = 60
tt.melee.attacks[1].hit_time = 0.3
tt.motion.max_speed = 60
tt.ranged.attacks[1].animation = "shootPrep"
tt.ranged.attacks[1].shoot_time = 0.3
tt.ranged.attacks[1].bullet = "bullet_kr4_014_alleria"
tt.ranged.attacks[1].bullet_start_offset = {v(9, 20)}
tt.ranged.attacks[1].cooldown = 2
tt.ranged.attacks[1].max_range = 400
tt.ranged.attacks[1].min_range = 25
tt.ranged.attacks[1].vis_bans = F_FLYING
tt.render.sprites[1].prefix = "stage_kr4_014_alleria"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].anchor.y = 0.25
tt.render.sprites[1].angles.walk = {"walk"}
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "alleria_shadow"
tt.render.sprites[2].anchor.y = 0.25
tt.render.sprites[2].z = Z_DECALS + 1
tt.ui.click_rect = V.r(-22, 0, 44, 48)
tt.unit.hit_offset = v(0, 20)
tt.unit.mod_offset = v(0, 21)
tt.unit.head_offset = v(0, 48)
tt.vis.flags = bit.bor(F_ENEMY, F_BOSS)
tt.lifetime = 15

tt.main_script.update = function(this, store)
	local expires = store.tick_ts + this.lifetime
	local function expired()
		return store.tick_ts >= expires
	end

	U.y_animation_play_default(this, "in", true, store.tick_ts)
	while not this.health.dead and not expired() do
		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		else
			SU.y_enemy_mixed_walk_melee_ranged(store, this, false, expired, expired, expired)
			coroutine.yield()
		end
	end

	if not this.health.dead then
		local damage_type = bit.bor(DAMAGE_INSTAKILL, DAMAGE_NO_SPAWNS, DAMAGE_IGNORE_SHIELD, DAMAGE_NO_DODGE, DAMAGE_FX_NOT_EXPLODE)
		U.queue_damage(store, E.assign_damage(damage_type, this.health.hp, this.id, this.id))
		while not this.health.dead do
			coroutine.yield()
		end
	end
	SU.y_enemy_death(store, this)
end

tt = E:register_t("mod_spider_nest_web_slow", "mod_slow")
tt.modifier.duration = 0.5
tt.modifier.resets_same = false
tt.slow.factor = 0.8

tt = E:register_t("aura_spider_nest_web", "aura")
E:add_comps(tt, "render")
tt.aura.mod = "mod_spider_nest_web_slow"
tt.aura.duration = -1
tt.aura.cycle_time = 0.2
tt.aura.radius = 160
tt.aura.track_source = true
tt.aura.vis_flags = F_RANGED
tt.aura.vis_bans = bit.bor(F_FRIEND, F_FLYING)
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod.update

local webs = {
	{-24, 4, 1},
	{11, 5, 1},
	{14, 26, 1},
	{-24, 27, 1},
	{-15, 110, 1},
	{-32, 84, 0.7},
	{20, 80, 1},
	{40, 113, 0.7},
	{70, 85, 0.7},
	{-35, -80, 1},
	{-84, -67, 0.7},
	{-92, -36, 1},
	{-41, -45, 1},
	{0, -60, 0.7}
}

for i, cfg in ipairs(webs) do
	local sprite = E:clone_c("sprite")
	sprite.name = "special_spider_tower_web_special_0012"
	sprite.animated = false
	sprite.offset = v(cfg[1], cfg[2])
	sprite.scale = v(cfg[3], cfg[3])
	sprite.z = Z_DECALS
	tt.render.sprites[i] = sprite
end

tt = E:register_t("soldier_spider_nest_babyspider", "soldier_militia")
tt.health.dead_lifetime = 3
tt.health.hp_max = 90
tt.health_bar.offset = v(0, 30)
tt.info.i18n_key = "TOWER_SPIDER_NEST_UNIT"
tt.info.portrait = "kr4_info_portraits_soldiers_0025"
tt.info.random_name_format = nil
tt.melee.attacks[1].damage_min = 30
tt.melee.attacks[1].damage_max = 50
tt.melee.attacks[1].hit_time = 0.6
tt.motion.max_speed = 60
tt.regen.cooldown = 2
tt.regen.health = 0
tt.render.sprites[1].prefix = "special_spider_tower_babyspider"
tt.render.sprites[1].anchor.y = 0.109
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "special_spider_tower_babyspider_shadow"
tt.render.sprites[2].anchor.y = 0.109
tt.render.sprites[2].z = Z_DECALS + 1
tt.soldier.melee_slot_offset = v(12, 0)
tt.sound_events.change_rally_point = "ReinforcementTaunt"
tt.unit.price = 0
tt.self_damage = {
	cooldown = 2,
	damage = 9
}

tt = E:register_t("spider_nest", "tower_barrack_1")
E:add_comps(tt, "powers")
tt.tower.type = "spider_nest"
tt.tower.price = 150
tt.tower.can_be_sold = false
tt.tower.can_be_mod = false
tt.tower.menu_offset = v(0, 18)
tt.info.i18n_key = "TOWER_SPIDER_NEST"
tt.info.portrait = "kr4_info_portraits_towers_0023"
tt.barrack.has_door = false
tt.barrack.max_soldiers = 1
tt.barrack.rally_range = 160
tt.barrack.soldier_type = "soldier_spider_nest_babyspider"
tt.powers.spiderlings = E:clone_c("power")
tt.powers.spiderlings.price_base = 90
tt.powers.spiderlings.price_inc = 90
tt.powers.spiderlings.max_level = 2
tt.powers.sticky_web = E:clone_c("power")
tt.powers.sticky_web.price_base = 220
tt.powers.sticky_web.price_inc = 0
tt.powers.sticky_web.max_level = 1
tt.ui.click_rect = V.r(-58, -18, 116, 85)
tt.sound_events.mute_on_level_insert = true
tt.sound_events.change_rally_point = "ReinforcementTaunt"
tt.render.sprites = {E:clone_c("sprite"), E:clone_c("sprite"), E:clone_c("sprite")}
tt.render.sprites[1].animated = false
tt.render.sprites[1].offset = v(0, 10)
tt.render.sprites[1].z = Z_DECALS + 1
tt.render.sprites[1].hidden = true
tt.render.sprites[1].hover_off_hidden = true
U.set_terrain_style(tt, TERRAIN_STYLE_KR4_LINIREA)
tt.render.sprites[2].name = "special_spider_tower_terrain"
tt.render.sprites[2].animated = false
tt.render.sprites[2].z = Z_DECALS
tt.render.sprites[3].name = "special_spider_tower_idle"
tt.render.sprites[3].anchor.y = 0.22
tt.render.sprites[3].offset = v(0, -12)
tt.render.sprites[3].z = Z_OBJECTS
tt.egg_refresh_cooldown = 15
tt.egg_open_duration = 0.6

local eggs = {{
	id = 1,
	anchor = v(0.258, 0.45),
	offset = v(-30, 8),
	spawn = v(-30, 21)
}, {
	id = 3,
	anchor = v(0.75, 0.34),
	offset = v(35, -2),
	spawn = v(35, 11)
}, {
	id = 5,
	anchor = v(0.333, 0.18),
	offset = v(-14, -17),
	spawn = v(-14, 0)
}}

for i, egg in ipairs(eggs) do
	local sprite = E:clone_c("sprite")
	sprite.prefix = "special_spider_tower_egg_" .. egg.id
	sprite.name = "idleClosed"
	sprite.anchor = egg.anchor
	sprite.offset = egg.offset
	sprite.hidden = i > 1
	sprite.z = Z_OBJECTS + 1
	tt.render.sprites[3 + i] = sprite
end

tt.main_script.update = function(this, store)
	local b = this.barrack
	local p = this.powers
	local spawned = {}
	for i = 1, #eggs do
		spawned[i] = store.tick_ts - this.egg_refresh_cooldown
	end

	while true do
		if p.spiderlings.changed then
			p.spiderlings.changed = nil
			b.max_soldiers = 1 + p.spiderlings.level
			for i = 1, b.max_soldiers do
				this.render.sprites[3 + i].hidden = false
			end
			b.rally_fn(this, store, true)
		end

		if p.sticky_web.changed then
			p.sticky_web.changed = nil
			local web = E:create_entity("aura_spider_nest_web")
			web.aura.source_id = this.id
			web.pos = V.vclone(this.pos)
			simulation:queue_insert_entity(web)
		end

		local in_range
		for i = 1, b.max_soldiers do
			local sid = 3 + i
			local egg = this.render.sprites[sid]
			local soldier = b.soldiers[i]
			if not egg.loop and store.tick_ts - spawned[i] >= this.egg_open_duration then
				U.animation_start_loop_specific(this, "idleClosed", false, store.tick_ts, sid)
			end

			if soldier and not soldier.health.dead then
				local decay = soldier.self_damage
				if store.tick_ts - decay.ts >= decay.cooldown then
					decay.ts = store.tick_ts
					U.queue_damage(store, E.assign_damage(DAMAGE_TRUE, decay.damage, soldier.id, soldier.id))
				end
			elseif not this.tower.blocked and (not soldier or not store.entities[soldier.id]) and store.tick_ts - spawned[i] >= this.egg_refresh_cooldown then
				if in_range == nil then
					in_range = U.has_enemy_in_range(store, this.pos, 0, b.rally_range, F_RANGED, F_FLYING)
				end
				if in_range then
					local offset = eggs[i].spawn
					soldier = E:create_entity(b.soldier_type)
					soldier.soldier.tower_id = this.id
					soldier.soldier.tower_soldier_idx = i
					soldier.pos = v(this.pos.x + offset.x, this.pos.y + offset.y)
					soldier.self_damage.ts = store.tick_ts
					SU.soldier_inherit_tower_buff_factor(soldier, this, store.tick_ts)
					simulation:queue_insert_entity(soldier)
					b.soldiers[i] = soldier
					b.rally_fn(this, store, true)
					signal.emit("tower-spawn", this, soldier)
					spawned[i] = store.tick_ts
					U.animation_start_once_specific_no_flip(this, "spawn", store.tick_ts, sid)
					S:queue("stage_kr4_014_spideregg")
				end
			end
		end
		coroutine.yield()
	end
end
