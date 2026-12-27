local bit = require("bit")
local EXO = require("all.exoskeleton")
local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local P = require("path_db")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_012_ice", "decal_static")

tt = E:register_t("decal_kr4_012_dragon", "decal_kr4_viking_boss")
tt.taunts.offset = V.v(0, 152)
tt.taunts.shoutbox.tail = "bottom"
tt.taunts.sets.intro = E:clone_c("taunt_set")
tt.taunts.sets.intro.format = "ENEMY_VIKING_BOSS_INTRO_TAUNT_%d"
tt.taunts.sets.intro.end_idx = 2
tt.taunts.sets.out = E:clone_c("taunt_set")
tt.taunts.sets.out.format = "ENEMY_VIKING_BOSS_OUT_TAUNT_%d"
tt.taunts.sets.out.end_idx = 2
for i = 1, 3 do
	local sprite = E:clone_c("sprite")
	sprite.prefix = "stage_kr4_012_dragon_" .. i
	sprite.name = "idle"
	sprite.anchor = V.v(0.5, i == 2 and 0.26 * 638 / 508 or 0.26)
	sprite.z = Z_OBJECTS + 4 + i
	tt.render.sprites[i] = sprite
end

tt = E:register_t("decal_kr4_012_king", "decal_kr4_viking_boss")
E:add_comps(tt, "main_script")
tt.taunts.sets.battle.format = "ENEMY_VIKING_BOSS_BATTLE_TAUNT_%d"
tt.taunts.sets.battle.end_idx = 4
tt.taunts.sets.reveal = E:clone_c("taunt_set")
tt.taunts.sets.reveal.format = "ENEMY_VIKING_BOSS_SHOW_DRAGON_TAUNT"
tt.render.sprites[1].prefix = "stage_kr4_012_dragon_2"
tt.render.sprites[1].name = "toIdle"
tt.render.sprites[1].anchor.y = 0.26
tt.render.sprites[1].z = Z_OBJECTS + 8
tt.main_script.update = function(this, store)
	while not this.dragon do
		coroutine.yield()
	end
	local body = this.dragon.render.sprites[1]
	local exo = EXO.exos[body.prefix]
	while not body.exo_frame do
		coroutine.yield()
	end
	while true do
		local frame = body.exo_frame
		local o = frame.base + (frame.count - 1) * 10
		if exo.floats[o] ~= 8 then
			break
		end
		this.pos.x = this.dragon.pos.x + exo.floats[o + 3] * body.scale.x
		this.pos.y = this.dragon.pos.y - exo.floats[o + 4] * body.scale.y
		this.render.sprites[1].r = -exo.floats[o + 7]
		coroutine.yield()
	end
	simulation:queue_remove_entity(this)
end

for i = 1, 3 do
	tt = E:register_t("fx_kr4_012_breath_" .. i, "fx")
	tt.render.sprites[1].name = "stage_kr4_012_breath_" .. i
	tt.render.sprites[1].z = Z_BULLETS
end

for _, fx in ipairs({{"dragon_camouflage_grietas", Z_TOWER_BASES, 0.5}, {"dragon_camouflage_iceshards", Z_OBJECTS + 6, 0.5}, {"mega_boss_dragon_explotion", Z_OBJECTS + 8, 0.18}, {"mega_boss_dragon_proyectile_smoke", Z_OBJECTS + 8, 0.5}, {"viking_boss_dragon_breath_floor", Z_DECALS, 0.5}, {"viking_boss_dragon_breath_hits", Z_OBJECTS + 1, 0.5}, {"spawn", Z_OBJECTS + 1, 0.16}}) do
	tt = E:register_t("fx_kr4_012_" .. fx[1], "fx")
	tt.render.sprites[1].name = "stage_kr4_012_" .. fx[1]
	tt.render.sprites[1].z = fx[2]
	tt.render.sprites[1].anchor.y = fx[3]
end

tt = E:register_t("decal_kr4_012_fog", "decal_scripted")
tt.render.sprites[1].name = "stage_kr4_012_mega_boss_dragon_breath_freeze"
tt.render.sprites[1].loop = false
tt.render.sprites[1].z = Z_EFFECTS
tt.main_script.update = function(this, store)
	local pos = this.pos
	U.y_ease_keys(store, {pos, pos}, {"x", "y"}, {pos.x, pos.y}, {pos.x + this.dx, pos.y + this.dy}, U.fts(19))
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_012_traffic", "decal_scripted")
tt.render.sprites[1].prefix = "stage_kr4_012_traffic"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor.y = 0.2
tt.main_script.update = function(this, store)
	while true do
		U.y_wait_unconditional(store, math.random(5, 10))
		U.y_animation_play_default(this, "signs" .. math.random(1, 3), nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end

tt = E:register_t("decal_kr4_012_shell", "decal_static")
tt.render.sprites[1].name = "bombs_0005"
tt.render.sprites[1].z = Z_BULLETS

tt = E:register_t("decal_kr4_012_spike_shadow", "decal_static")
tt.render.sprites[1].name = "mega_boss_dragon_proyectile_shadow"
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("decal_kr4_012_spike", "decal_scripted")
tt.render.sprites[1].name = "mega_boss_dragon_proyectile"
tt.render.sprites[1].animated = false
tt.render.sprites[1].anchor.x = 0
tt.render.sprites[1].r = -math.pi / 2
tt.render.sprites[1].z = Z_BULLETS
tt.main_script.update = function(this, store)
	local sprite = this.render.sprites[1]
	local sky = store.world_bounds.top + 80
	U.y_ease_key(store, this.pos, "y", this.pos.y, sky, 0.42)
	local hit = this.hit
	local shadow = SU.insert_sprite(store, "decal_kr4_012_spike_shadow", hit)
	local shade = shadow.render.sprites[1]
	shade.alpha = 0
	shade.scale = V.v(0.2, 0.2)
	U.y_ease_keys(store, {shade, shade.scale, shade.scale}, {"alpha", "x", "y"}, {0, 0.2, 0.2}, {255, 1, 1}, 2.5)
	this.pos.x = hit.x
	sprite.r = math.pi / 2
	U.y_ease_key(store, this.pos, "y", sky, hit.y, 1, "quad-out")
	simulation:queue_remove_entity(shadow)
	simulation:queue_remove_entity(this)
	if store.entities[this.source_id].health.dead then
		return
	end
	S:queue("barbarians_jokull_peakimpact")
	SU.insert_sprite(store, "fx_kr4_012_mega_boss_dragon_explotion", hit)
	SU.insert_sprite(store, "fx_kr4_012_mega_boss_dragon_proyectile_smoke", V.v(hit.x, hit.y + 18))
	local damage = math.random(150, 250)
	for _, soldier in ipairs(U.find_soldiers_in_range(store.soldiers, hit, 0, 110, 0, F_FLYING) or {}) do
		U.queue_damage(store, E.assign_damage(bit.bor(DAMAGE_EXPLOSION, DAMAGE_FX_EXPLODE), damage, this.source_id, soldier.id))
	end
end

tt = E:register_t("fx_kr4_012_cannon_explosion", "fx")
tt.render.sprites[1].prefix = "kr4_012_cannon_explosion"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_EFFECTS

tt = E:register_t("decal_kr4_012_cannon", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_click = false
tt.ui.can_select = false
tt.ui.click_rect = V.r(-60, -18, 120, 135)
tt.cooldown = 30
tt.action_time = 0.4
tt.hit_time = 0.35
for i = 1, 9 do
	local sprite = E:clone_c("sprite")
	sprite.prefix = "stage_kr4_012_cannon_layer" .. i
	sprite.name = "smokeIn"
	sprite.loop = false
	sprite.anchor = V.v(0.5, 0.2)
	sprite.z = Z_OBJECTS + 2
	tt.render.sprites[i] = sprite
end

tt.render.sprites[10] = E:clone_c("sprite")
tt.render.sprites[10].name = "decal_veznan_tap"
tt.render.sprites[10].offset = V.v(0, 86)
tt.render.sprites[10].ignore_start = true
tt.render.sprites[10].hidden = true
tt.render.sprites[10].z = Z_OBJECTS_COVERS

tt.main_script.update = function(this, store)
	local tap = this.render.sprites[10]
	local boss = store.entities[this.boss_id]
	S:queue("stage_kr4_012_goblincannon_drop")
	local left = this.id == boss.left_cannon_id
	U.y_ease_key(store, this.pos, "y", this.pos.y, this.pos.y - 800, U.fts(24), "quad-out")
	U.y_animation_play_default(this, "shockSmoke", nil, store.tick_ts)
	U.y_animation_play_default(this, "smokeOut", nil, store.tick_ts)

	local function disabled()
		return boss.health.dead or left and boss.hits >= boss.max_hits - 1
	end

	while not disabled() do
		U.y_animation_play_default(this, "startcharge", nil, store.tick_ts)
		U.animation_start(this, "loopcharge", nil, store.tick_ts, true, nil, true)
		if U.y_wait_conditional(store, this.cooldown - U.fts(88), disabled) then
			break
		end
		U.y_animation_play_default(this, "endcharge", nil, store.tick_ts)
		U.animation_start(this, "loopready", nil, store.tick_ts, true, nil, true)
		tap.hidden = false
		this.ui.can_click = true
		while not this.ui.clicked and not disabled() do
			coroutine.yield()
		end
		tap.hidden = true
		this.ui.can_click = false
		this.ui.clicked = nil
		if disabled() then
			break
		end
		local final = boss.hits == boss.max_hits - 1
		S:queue("stage_kr4_012_goblincannon_fire")
		U.animation_start_default(this, "shoot", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, this.action_time)
		local start = V.v(this.pos.x + (left and 30 or -30), this.pos.y + 80)
		local hit = V.v(boss.pos.x, boss.pos.y + 45)
		local shell = SU.insert_sprite(store, "decal_kr4_012_shell", start)
		U.y_ease_keys(store, {shell.pos, shell.pos}, {"x", "y"}, {start.x, start.y}, {hit.x, hit.y}, this.hit_time)
		simulation:queue_remove_entity(shell)
		SU.insert_sprite(store, "fx_kr4_012_mega_boss_dragon_explotion", hit)
		SU.insert_sprite(store, "fx_kr4_012_mega_boss_dragon_proyectile_smoke", V.v(hit.x, hit.y + 18))
		if final or boss.hits < boss.max_hits - 1 then
			boss.hits = boss.hits + 1
			local damage = final and boss.health.hp_max or math.ceil(boss.health.hp_max / boss.max_hits)
			U.queue_damage(store, E.assign_damage(DAMAGE_TRUE, damage, this.id, boss.id))
		end
		U.y_animation_wait_default(this)
	end
	if left then
		S:queue("stage_kr4_012_goblincannon_explodes")
		SU.insert_sprite(store, "fx_kr4_012_cannon_explosion", V.v(this.pos.x, this.pos.y + 42))
		U.y_animation_play_default(this, "dead", nil, store.tick_ts)
		U.animation_start(this, "loopdead", nil, store.tick_ts, true, nil, true)
	end
end

local groups = {
	wyv0 = {
		path = 7,
		node = 1,
		delay = 1,
		interval = 0,
		{"enemy_blue_wyvern", 5, 1}
	},
	wyv1 = {
		path = 3,
		node = 31,
		delay = 1,
		interval = 0,
		{"enemy_blue_wyvern", 1, 1}
	},
	wyv2 = {
		path = 6,
		node = 1,
		delay = 1,
		interval = 0,
		{"enemy_blue_wyvern", 1, 1}
	},
	t1a0 = {
		path = 1,
		delay = 1,
		interval = 1.2,
		{"enemy_northern_wildling", 5, 1},
		{"enemy_northern_huntress", 3, 1},
		{"enemy_northern_berserker", 4, 1.2}
	},
	t1b0 = {
		path = 1,
		delay = 1,
		interval = 1.2,
		{"enemy_nanoq_warbear", 3, 3}
	},
	t1c0 = {
		path = 1,
		delay = 1,
		interval = 1.2,
		{"enemy_frost_giant", 2, 3}
	},
	t1d0 = {
		path = 1,
		delay = 1,
		interval = 1.2,
		{"enemy_northern_berserker", 6, 1}
	},
	t1a3 = {
		path = 4,
		delay = 1,
		interval = 1.2,
		{"enemy_glacial_wolf", 6, 1.2},
		{"enemy_apex_stalker", 3, 2}
	},
	t1b3 = {
		path = 4,
		delay = 1,
		interval = 1.2,
		{"enemy_ice_witch", 2, 1},
		{"enemy_glacial_wolf", 8, 1}
	},
	t1c3 = {
		path = 4,
		delay = 1,
		interval = 1.2,
		{"enemy_frost_giant", 1, 1}
	},
	t2a0 = {
		path = 1,
		delay = 1,
		interval = 1.2,
		{"enemy_frost_giant", 2, 2},
		{"enemy_northern_huntress", 6, 1}
	},
	t2b0 = {
		path = 1,
		delay = 1,
		interval = 1,
		{"enemy_northern_wildling", 12, 1},
		{"enemy_valkyrie", 2, 1}
	},
	t2c0 = {
		path = 1,
		delay = 1,
		interval = 1,
		{"enemy_northern_berserker", 8, 2}
	},
	t2d0 = {
		path = 1,
		delay = 1,
		interval = 1.3,
		{"enemy_nanoq_warbear", 3, 3}
	},
	t2a3 = {
		path = 4,
		delay = 1,
		interval = 1.2,
		{"enemy_apex_stalker", 2, 1.5}
	},
	t2b3 = {
		path = 4,
		delay = 1,
		interval = 1,
		{"enemy_frost_giant", 1, 1},
		{"enemy_svell_druid", 1, 1}
	},
	t2c3 = {
		path = 4,
		delay = 1,
		interval = 1,
		{"enemy_ice_witch", 2, 3}
	},
	t3a0 = {
		path = 1,
		delay = 1,
		interval = 2,
		{"enemy_frost_giant", 3, 2}
	},
	t3b0 = {
		path = 1,
		delay = 3,
		interval = 1,
		{"enemy_leap_dragon", 3, 1.5},
		{"enemy_leap_dragon", 3, 1.5}
	},
	t3c0 = {
		path = 1,
		delay = 1,
		interval = 1.1,
		{"enemy_northern_berserker", 4, 1.1},
		{"enemy_northern_huntress", 6, 1}
	},
	t3d0 = {
		path = 1,
		delay = 1,
		interval = 1.5,
		{"enemy_northern_wildling", 15, 0.8},
		{"enemy_valkyrie", 3, 1}
	},
	t3a3 = {
		path = 4,
		delay = 1,
		interval = 2,
		{"enemy_glacial_wolf", 8, 1},
		{"enemy_apex_stalker", 4, 1}
	},
	t3b3 = {
		path = 4,
		delay = 1,
		interval = 2,
		{"enemy_svell_druid", 3, 1.5}
	},
	t3c3 = {
		path = 4,
		delay = 1,
		interval = 2,
		{"enemy_frost_giant", 3, 2},
		{"enemy_glacial_wolf", 4, 1}
	}
}

local tiers = {{"t1a0", "t1b0", "t1c0", "t1d0", "t1a3", "t1b3", "t1c3"}, {"t2a0", "t2b0", "t2c0", "t2a3", "t2b3", "t2c3"}, {"t3a0", "t3b0", "t3c0", "t3c0", "t3a3", "t3b3", "t3c3"}, {"t3a0"}}

local function y_spawn_group(store, group, finished)
	local pi = group.path
	local delay = group.delay
	for _, unit in ipairs(group) do
		for i = 1, unit[2] do
			if U.y_wait_conditional(store, delay, finished) then
				return
			end
			local e = E:create_entity(unit[1])
			local spi, ni = group.node and 1 or math.random(1, 3), group.node or P:get_start_node(pi)
			e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = pi, spi, ni
			e.pos = P:node_pos(pi, spi, ni)
			if group.node then
				SU.insert_sprite(store, "fx_kr4_012_spawn", e.pos)
			end
			simulation:queue_insert_entity(e)
			delay = unit[3]
		end
		delay = group.interval
	end
end

tt = E:register_t("controller_kr4_012_waves")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	local boss = store.entities[this.boss_id]
	local start = store.tick_ts

	local function current_tier()
		local elapsed = store.tick_ts - start
		return boss.hits >= 4 and 4 or elapsed >= 140 and 3 or elapsed >= 75 and 2 or 1
	end

	local tier = current_tier()
	local function interrupted()
		return boss.health.dead or boss.hits == boss.max_hits or tier ~= current_tier()
	end

	while not boss.health.dead and boss.hits < boss.max_hits do
		tier = current_tier()
		y_spawn_group(store, groups[table.random(tiers[tier])], interrupted)
		U.y_wait_conditional(store, math.random(5, 10), interrupted)
	end
	simulation:queue_remove_entity(this)
end

tt = E:register_t("controller_kr4_012_spawns")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	local boss = store.entities[this.boss_id]
	local group = groups[this.group]
	y_spawn_group(store, group, function()
		return boss.health.dead or boss.hits == boss.max_hits or boss.hits >= 4 and group.path ~= 7
	end)
	simulation:queue_remove_entity(this)
end
