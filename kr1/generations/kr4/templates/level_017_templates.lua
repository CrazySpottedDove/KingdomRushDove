local E = require("entity_db")
local P = require("path_db")
local signal = require("lib.hump.signal")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local scripts = require("game_scripts")
local simulation = require("simulation")
local v = V.v

for _, attack in ipairs({E:get_template("enemy_elven_warrior").ranged.attacks[1], E:get_template("enemy_musketeer").ranged.attacks[1], E:get_template("enemy_musketeer").timed_attacks.list[1], E:get_template("enemy_griffin_bombardier").ranged.attacks[1], E:get_template("enemy_arcane_magus").timed_attacks.list[2]}) do
	local cd = attack.cooldown
	attack.cooldown = {cd, cd, cd, cd}
end

local tt = E:register_t("fx_kr4_017_wall_smoke", "fx")
tt.render.sprites[1].name = "stage_kr4_017_veznan_wall_smoke_run"
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 2
tt.render.sprites[1].anchor.y = 0

tt = E:register_t("fx_kr4_017_soul_impact", "decal")
E:add_comps(tt, "main_script")
tt.render.sprites[1].loop = false
tt.render.sprites[1].name = "power_soul_impact_run"
tt.render.sprites[1].anchor.y = 0
tt.render.sprites[1].z = Z_OBJECTS_SKY
tt.main_script.update = function(this, store)
	U.y_wait_unconditional(store, 0.2)
	S:queue("Stage11VeznanSoulImpactImpact")
	SU.insert_sprite(store, "fx_kr4_017_wall_smoke", this.pos)
	SU.insert_sprite(store, "fx_kr4_017_soul_explosion", v(this.pos.x, this.pos.y + 2))
	SU.insert_sprite(store, "decal_kr4_017_soul_crater", this.pos)
	U.y_animation_wait_default(this)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("fx_kr4_017_soul_explosion", "fx")
tt.render.sprites[1].name = "power_soul_impact_explosion_run"
tt.render.sprites[1].scale = v(0.85, 0.85)
tt.render.sprites[1].z = Z_EFFECTS

tt = E:register_t("decal_kr4_017_soul_crater", "decal_tween")
tt.render.sprites[1].name = "power_soul_impact_explosion_decal"
tt.render.sprites[1].animated = false
tt.render.sprites[1].scale = v(0.85, 0.85)
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 1
tt.render.sprites[1].alpha = 0
tt.tween.props[1].keys = {{0, 0}, {0.6, 0}, {0.64, 255}, {2.3, 255}, {2.6, 0}}

tt = E:register_t("fx_kr4_017_wall_flash", "fx_screen_white_flash")
tt.tween.props[1].keys = {{0, 0}, {0.1, 255}, {0.6, 255}, {1.9, 0}}

tt = E:register_t("controller_kr4_017_breach")
E:add_comps(tt, "pos", "main_script")
tt.main_script.update = function(this, store)
	local left = math.max(this.pos.x - 102, store.visible_coords.left + 5)
	local right = this.pos.x + 8
	for i = 1, 8 do
		for j = 1, 2 do
			local x = left + (right - left) * (j - 1 + math.random()) / 2
			local y = ((i * 3 + j * 4) % 8 + math.random()) * REF_H / 8
			local ray = SU.insert_sprite(store, "fx_kr4_017_soul_impact", v(x, y), j == 2)
			ray.render.sprites[1].scale = v(1.75, (store.visible_coords.top - y + 60) / 210)
			U.y_wait_unconditional(store, U.fts(2))
		end
		local shake = E:create_entity("aura_screen_shake")
		shake.aura.amplitude = i == 8 and 0.7 or 0.12
		shake.aura.duration = i == 8 and 0.7 or 0.22
		shake.aura.freq_factor = 3
		simulation:queue_insert_entity(shake)
		U.y_wait_unconditional(store, U.fts(5))
	end
	S:queue("stage_kr4_017_walldestruction")
	SU.insert_sprite(store, "fx_kr4_017_wall_flash", v(REF_W / 2, REF_H / 2))
	U.y_wait_unconditional(store, 0.15)
	for _, part in ipairs(store.level.wall) do
		simulation:queue_remove_entity(part)
	end
	store.level.wall = nil
	for i = 1, 20 do
		local pos = v(math.random(left, right), ((i * 7) % 20 + 0.5) * REF_H / 20)
		SU.insert_sprite(store, "fx_kr4_017_wall_smoke", pos, i % 2 == 0)
		U.y_wait_unconditional(store, U.fts(3))
	end
	U.y_wait_unconditional(store, 1)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_017_summon", "decal_tween")
for i, name in ipairs({"summon_rune", "summon_rune_yellow"}) do
	local sprite = E:clone_c("sprite")
	tt.render.sprites[i] = sprite
	sprite.animated = false
	sprite.name = "stage_kr4_017_asset_" .. name
	sprite.z = Z_DECALS + i
	sprite.alpha = 0
	local alpha = E:clone_c("tween_prop")
	alpha.sprite_id = i
	alpha.keys = {{0, 0}, {0.4, i == 1 and 255 or 0}, {1.5, i == 1 and 255 or 80}, {2.3, i == 1 and 255 or 20}, {3, 255}, {3.5, 255}, {4.2, 0}}
	tt.tween.props[i * 2 - 1] = alpha
	local scale = E:clone_c("tween_prop")
	scale.sprite_id = i
	scale.name = "scale"
	scale.keys = {{0, v(0.4, 0.16)}, {0.5, v(1.1, 0.43)}, {2.7, v(1.1, 0.43)}, {3.2, v(1.3, 0.51)}, {4.2, v(1.3, 0.51)}}
	tt.tween.props[i * 2] = scale
end

for i = 1, 5 do
	local sprite = E:clone_c("sprite")
	tt.render.sprites[i + 2] = sprite
	sprite.animated = false
	sprite.name = "stage_kr4_017_asset_summon_light"
	sprite.z = Z_OBJECTS
	sprite.anchor.y = 0.08
	sprite.offset = v((i - 3) * 23, -12 + (i - 3) ^ 2 * 4)
	sprite.scale = v(0.75, 1.4 - math.abs(i - 3) * 0.23)
	sprite.alpha = 0
	local alpha = E:clone_c("tween_prop")
	alpha.sprite_id = i + 2
	alpha.keys = {{0, 0}, {1.8 + i * 0.13, 0}, {2.85, 110}, {3, 240}, {3.35, 0}}
	tt.tween.props[i + 4] = alpha
end

for _, cfg in ipairs({
	{"denas", 1, 0.138},
	{"veznan", 5, 0.138},
	{"stage16_archer", 1, 0.325},
	{"big_berta", 8, 0.1, "idle", false, Z_OBJECTS},
	{"big_berta_chickens", 3, 0.1, "idle", false, Z_OBJECTS},
	{"fire_deco", 1, 0.1, "run"},
	{"veznan_projectile", 1, 0.5, "run"},
	{"veznan_projectile_hit", 1, 0.18, "run", true},
	{"veznan_projectile_hit_decal", 1, 0.5, "run", true},
	{"big_berta_brea_explotion", 9, 0.18, "run", true},
	{"demon_hit", 1, 0.5, "run", true},
	{"demon_hit_door", 1, 0.5, "run", true},
	{"demon_hit_explotion", 1, 0.2, "run", true},
	{"demon_hit_light", 1, 0.2, "run", true}
}) do
	tt = E:register_t("decal_kr4_017_" .. cfg[1], cfg[5] and "fx" or "decal")
	for i = 1, cfg[2] do
		local s = E:clone_c("sprite")
		tt.render.sprites[i] = s
		s.prefix = "stage_kr4_017_" .. cfg[1] .. (cfg[2] > 1 and "_layer" .. i or "")
		s.name = cfg[4] or "idle"
		s.anchor.y = cfg[3]
		s.loop = not cfg[5]
		s.z = cfg[6] or (cfg[5] and Z_EFFECTS or Z_OBJECTS_COVERS)
	end
end

for _, cfg in ipairs({{"door", "run"}, {"tap", "anim"}, {"hit", "run"}}) do
	tt = E:register_t("decal_kr4_017_" .. cfg[1], cfg[1] == "hit" and "fx" or "decal")
	local s = tt.render.sprites[1]
	s.exo = true
	s.prefix = "kr4_017_" .. cfg[1]
	s.name = cfg[2]
	s.z = cfg[1] == "door" and Z_DECALS + 1 or Z_EFFECTS
end

tt = E:register_t("decal_kr4_017_veznan_teleporter", "decal_sequence")
tt.render.sprites[1].prefix = "stage_kr4_017_veznan_teleporter"
tt.render.sprites[1].name = "spawn"
tt.render.sprites[1].anchor.y = 0.18
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 1
tt.sequence.steps = {"spawn", "loopOut"}

tt = E:get_template("decal_kr4_017_veznan")
E:add_comps(tt, "ui", "user_selection")
tt.ui.can_click = false
tt.ui.can_select = true
tt.ui.click_rect = V.r(-35, -12, 85, 92)
tt.user_selection.direct_point = true

tt = E:register_t("decal_kr4_017_arrow", "decal_tween")
tt.render.sprites[1].name = "stage16_archer_arrow_decal_run"
tt.render.sprites[1].z = Z_DECALS
tt.render.sprites[1].anchor.y = 0
tt.render.sprites[1].loop = false
tt.tween.props[1].keys = {{0, 255}, {0.5, 255}, {0.8, 0}}

tt = E:register_t("arrow_kr4_017_archer", "arrow")
tt.render.sprites[1].name = "stage16_archer_arrow"
tt.render.sprites[1].flip_x = true
tt.bullet.damage_min = 3
tt.bullet.damage_max = 4
tt.bullet.flight_time = U.fts(40)
tt.bullet.reset_to_target_pos = true
tt.bullet.miss_decal = nil
tt.bullet.miss_fx = "decal_kr4_017_arrow"

tt = E:get_template("decal_kr4_017_stage16_archer")
E:add_comps(tt, "main_script")
tt.exterior = true
tt.range = 1000
tt.main_script.update = function(this, store)
	while store.wave_group_number == 0 or store.level.transition do
		coroutine.yield()
	end
	while not store.level.transition do
		U.y_wait_unconditional(store, math.random(5, 7))
		local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, this.range, F_RANGED, F_FLYING)
		if soldiers and not store.level.transition then
			U.animation_start_default(this, "shoot", false, store.tick_ts, false)
			U.y_wait_unconditional(store, 0.4)
			soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, this.range, F_RANGED, F_FLYING)
			if soldiers and not store.level.transition then
				local target = table.random(soldiers)
				local arrow = E:create_entity("arrow_kr4_017_archer")
				arrow.pos:set(this.pos.x + 4, this.pos.y + 9)
				arrow.bullet.from = V.vclone(arrow.pos)
				arrow.bullet.source_id, arrow.bullet.target_id = this.id, target.id
				simulation:queue_insert_entity(arrow)
			end
			U.y_animation_wait_default(this)
			U.animation_start_default(this, "idle", false, store.tick_ts, true)
		end
	end
end

tt = E:register_t("controller_kr4_017_spell")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	local mage = this.mage
	local cooldown = 14
	U.animation_start_default(mage, "charingGreenIdle", nil, store.tick_ts, true)
	while store.wave_group_number == 0 or store.level.transition do
		coroutine.yield()
	end
	while not store.level.transition do
		U.animation_start_default(mage, "charingGreenIdle", nil, store.tick_ts, true)
		if U.y_wait(store, cooldown, function()
			return store.level.transition
		end) then
			break
		end
		U.y_animation_play_default(mage, "charge1InGreen", nil, store.tick_ts)
		S:queue("stage_kr4_017_veznan_spell_ready")
		U.animation_start_default(mage, "readyLoop", nil, store.tick_ts, true)
		local tap = SU.insert_sprite(store, "decal_kr4_017_tap", v(mage.pos.x + 14, mage.pos.y + 23))
		mage.ui.can_click = true
		while not mage.user_selection.new_pos and not store.level.transition do
			tap.render.sprites[1].hidden = mage.user_selection.in_progress
			coroutine.yield()
		end
		mage.ui.can_click = false
		simulation:queue_remove_entity(tap)
		if store.level.transition then
			break
		end
		local dest = mage.user_selection.new_pos
		mage.user_selection.new_pos = nil
		U.animation_start_default(mage, "shot", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, 0.3)
		S:queue("stage_kr4_017_veznan_spell_shot")
		local shot = SU.insert_sprite(store, "decal_kr4_017_veznan_projectile", v(mage.pos.x, mage.pos.y + 55))
		local top = math.max(REF_H, store.visible_coords.top) + 64
		local gravity = 4200
		U.y_ease_key(store, shot.pos, "y", shot.pos.y, top, math.sqrt(2 * (top - shot.pos.y) / gravity), "quad-in")
		shot.pos.x = dest.x
		U.y_ease_key(store, shot.pos, "y", top, dest.y, math.sqrt(2 * (top - dest.y) / gravity), "quad-out")
		simulation:queue_remove_entity(shot)
		S:queue("stage_kr4_017_veznan_spell_impact")
		SU.insert_sprite(store, "decal_kr4_017_veznan_projectile_hit_decal", dest)
		SU.insert_sprite(store, "decal_kr4_017_veznan_projectile_hit", dest)
		for _, enemy in ipairs(U.find_enemies_in_range(store, dest, 0, 45, F_AREA, 0) or {}) do
			U.queue_damage(store, E.assign_damage(DAMAGE_TRUE, math.random(800, 1000), mage.id, enemy.id))
		end
		U.y_animation_play_default(mage, "outShot", nil, store.tick_ts)
		cooldown = 28
	end
	U.animation_start_default(mage, "idle", nil, store.tick_ts, true)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("tower_kr4_017_tar", "tower")
E:add_comps(tt, "user_selection")
tt.tower.type = "kr4_017_tar"
tt.tower.can_be_mod = false
tt.tower.can_be_sold = false
tt.tower.can_hover = false
tt.tower_action = {
	cost = 125
}
tt.info.fn = function(this)
	return {
		type = STATS_TYPE_TEXT,
		desc = "TOWER_KR4_017_TAR_DESC"
	}
end
tt.ui.click_rect = V.r(-44, -18, 88, 100)
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_017_tar"
tt.render.sprites[1].name = "anim"
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -1
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].exo = true
tt.render.sprites[2].prefix = "kr4_017_tap"
tt.render.sprites[2].name = "anim"
tt.render.sprites[1].offset.y = 20
tt.render.sprites[2].offset.y = 21
tt.render.sprites[2].z = Z_EFFECTS
tt.main_script.update = function(this, store)
	local until_ts = store.tick_ts + 40
	local fire, tap = this.render.sprites[1], this.render.sprites[2]
	U.y_ease_keys(store, {fire, tap}, {"alpha", "alpha"}, {0, 0}, {255, 255}, 0.2)
	while store.tick_ts < until_ts and store.entities[this.target.id] and not store.level.finished do
		if this.user_selection.in_progress and store.player_gold >= this.tower_action.cost then
			store.player_gold = store.player_gold - this.tower_action.cost
			break
		end
		coroutine.yield()
	end
	this.ui.can_click = false
	SU.tower_block_dec(this.target)
	U.y_ease_keys(store, {fire, tap}, {"alpha", "alpha"}, {255, 255}, {0, 0}, 0.25)
	simulation:queue_remove_entity(this)
end

tt = E:get_template("decal_kr4_017_big_berta_chickens")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	while not store.level.finished do
		U.y_wait_unconditional(store, 5)
		U.y_animation_play_default(this, (math.random(2) == 1 and "eat" or "walk") .. math.random(3), nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end

tt = E:register_t("ps_kr4_017_tar", "particle_system")
tt.particle_system.name = "stage_kr4_017_big_berta_brea_particle_run"
tt.particle_system.animated = true
tt.particle_system.loop = false
tt.particle_system.emission_rate = 30
tt.particle_system.track_rotation = true
tt.particle_system.particle_lifetime = {0.4, 0.4}
tt.particle_system.scales_x = {0.55}
tt.particle_system.scales_y = {0.55}
tt.particle_system.alphas = {179, 0}

local cannon = {
	[GAME_MODE_CAMPAIGN] = {
		start = 9,
		change = 18,
		cooldown = 20,
		fast = 7
	},
	[GAME_MODE_HEROIC] = {
		start = 3,
		change = 5,
		cooldown = 35,
		fast = 10
	},
	[GAME_MODE_IRON] = {
		start = 1,
		change = 1,
		cooldown = 15,
		fast = 15
	}
}

tt = E:register_t("controller_kr4_017_cannons")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	local gun = this.upper
	local cfg = cannon[store.level_mode]
	while store.wave_group_number < cfg.start do
		coroutine.yield()
	end
	local ts = store.tick_ts
	while not store.level.finished do
		while not store.level.finished and (store.level.transition or store.tick_ts - ts < (store.wave_group_number >= cfg.change and cfg.fast or cfg.cooldown)) do
			U.y_wait_unconditional(store, 0.25)
		end
		local targets = table.filter(store.towers, function(_, e)
			return e.tower.can_be_mod and not e.tower_holder and not e.tower.blocked and not e.pending_removal
		end)
		if #targets > 0 and not store.level.finished then
			if store.level.guards then
				local near = table.filter(targets, function(_, tower)
					return table.find(store.level.guards, function(_, guard)
						return not guard.health.dead and U.is_inside_ellipse(guard.pos, tower.pos, 400)
					end)
				end)
				if #near > 0 then
					targets = near
				end
			end
			local target = table.random(targets)
			ts = store.tick_ts
			U.animation_start_default(gun, "fire", nil, ts, false)
			U.y_wait_unconditional(store, 1.33)
			S:queue("stage_kr4_017_bertha_load")
			U.y_wait_unconditional(store, 0.303)
			S:queue("stage_kr4_017_bertha_shot")
			U.animation_start_default(gun.chickens, "jump", nil, store.tick_ts, false)
			local shell = SU.insert_sprite(store, "decal_static", v(gun.pos.x + 28, gun.pos.y + 58))
			shell.render.sprites[1].name = "stage_kr4_017_big_berta_brea_proyectile"
			shell.render.sprites[1].z = Z_BULLETS
			local trail = SU.insert_sprite(store, "ps_kr4_017_tar", shell.pos)
			trail.particle_system.track_id = shell.id
			local pos = shell.pos
			local dx, dy = target.pos.x - pos.x, target.pos.y - pos.y
			U.y_ease_keys(store, {pos, pos}, {"x", "y"}, {pos.x, pos.y}, {target.pos.x, target.pos.y}, 1, nil, function(dt, phase)
				pos.y = pos.y + 780 * phase * (1 - phase)
				shell.render.sprites[1].r = math.atan2(dy + 780 * (1 - 2 * phase), dx)
			end)
			simulation:queue_remove_entity(shell)
			S:queue("stage_kr4_017_bertha_impact")
			SU.insert_sprite(store, "decal_kr4_017_big_berta_brea_explotion", target.pos)
			if store.entities[target.id] and not target.tower.blocked and not store.level.finished then
				SU.tower_block_inc(target)
				local tar = SU.insert_sprite(store, "tower_kr4_017_tar", target.pos)
				tar.target = target
			end
			U.animation_start_default(gun, "idle", nil, store.tick_ts, true)
			gun = gun == this.upper and this.lower or this.upper
		end
		U.y_wait_unconditional(store, 0.5)
	end
end

tt = E:register_t("soldier_kr4_017_demon", "soldier")
E:add_comps(tt, "melee")
tt.info.fn = function(this)
	local stats = scripts.soldier_barrack.get_info(this)
	stats.respawn = nil
	return stats
end
tt.info.portrait = "kr3_info_portraits_soldiers_0011"
tt.ui.can_click = false
tt.ui.click_rect = V.r(-44, -6, 88, 108)
tt.unit.size = UNIT_SIZE_LARGE
tt.unit.hit_offset = v(0, 40)
tt.unit.mod_offset = v(0, 40)
tt.vis.bans = F_ALL
tt.motion.max_speed = 12
tt.melee.range = 70
tt.melee.attacks[1].damage_min = 100
tt.melee.attacks[1].damage_max = 160
tt.melee.attacks[1].damage_type = DAMAGE_MAGICAL
tt.melee.attacks[1].hit_times = {0.7, 1.8}
tt.melee.attacks[1].cooldown = 1.5
tt.regen.health = 0
tt.health.ignore_delete_after = true
tt.render.sprites[1] = E:clone_c("sprite")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_017_demon"
tt.render.sprites[1].name = "spawn"
tt.health.hp_max = 14999
tt.goal_node = 33
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.health_bar.offset = v(0, 112)
tt.render.sprites[1].anchor.y = 0.228
tt.knockback = 0
tt.main_script.update = function(this, store)
	while not store.level.finished do
		coroutine.yield()
	end
	if this.health.hp > 0 then
		U.animation_start_default(this, "walk", true, store.tick_ts, true)
		while this.node > this.goal_node do
			local pos = this.pos
			local dest = P:node_pos(1, 1, this.node - 1)
			local duration = V.dist(pos.x, pos.y, dest.x, dest.y) / this.motion.max_speed
			U.y_ease_keys(store, {pos, pos}, {"x", "y"}, {pos.x, pos.y}, {dest.x, dest.y}, duration)
			this.node = this.node - 1
		end
		U.animation_start_default(this, "idle", true, store.tick_ts, true)
	end
end

tt = E:register_t("mod_kr4_017_punch", "mod_stun")
tt.modifier.vis_bans = 0
tt.modifier.duration = 1

tt = E:register_t("decal_kr4_017_guard", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "imperial_guard"
tt.render.sprites[1].name = "miniWalk"
tt.render.sprites[1].anchor.y = 0.156
tt.render.sprites[1].z = Z_OBJECTS_COVERS
tt.render.sprites[1].hidden = true
tt.main_script.update = function(this, store)
	local guards = store.level.guards
	local start = P:node_pos(1, 1, 26)
	local dest = P:node_pos(1, 1, 33)
	U.y_wait_unconditional(store, 3)
	this.render.sprites[1].hidden = false
	U.animation_start_default(this, "miniWalk", false, store.tick_ts, true)
	U.y_ease_keys(store, {this.pos, this.pos}, {"x", "y"}, {start.x, start.y}, {dest.x, dest.y}, 1.4)
	U.y_animation_play_default(this, "miniDrink", false, store.tick_ts)
	S:queue("stage_kr4_017_bossfight_paragongrow")
	U.y_animation_play_default(this, "miniGrow", false, store.tick_ts)
	this.render.sprites[1].hidden = true
	for i = 1, 3 do
		if i > 1 then
			local last = guards[i - 1]
			while not last.health.dead and not store.level.finished do
				coroutine.yield()
			end
			U.y_wait_unconditional(store, 3)
		end
		if store.level.finished then
			break
		end
		local guard = E:create_entity("enemy_mega_knight")
		local ni = i == 1 and 33 or 1
		guard.nav_path.pi, guard.nav_path.spi, guard.nav_path.ni = 1, 1, ni
		guard.pos = P:node_pos(1, 1, ni)
		guards[i] = guard
		simulation:queue_insert_entity(guard)
		coroutine.yield()
		signal.emit("boss_fight_start", guard)
	end
	simulation:queue_remove_entity(this)
end

tt = E:get_template("enemy_mega_knight")
tt.health.magic_armor = 0
tt.main_script.update = function(this, store)
	local demon = store.level.demon
	local special_ts = store.tick_ts + 10
	local function close()
		return U.is_inside_ellipse(demon.pos, this.pos, 70)
	end
	while not this.health.dead do
		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		elseif not close() then
			SU.y_enemy_mixed_walk_melee_ranged(store, this, false, close, close)
		elseif store.tick_ts >= special_ts and demon.node <= 110 then
			special_ts = store.tick_ts + 10
			S:queue("linirea_mega_knight_knockback_charge")
			U.animation_start_default(this, "specialIn", false, store.tick_ts, false)
			if not SU.y_enemy_animation_wait(this) then
				U.animation_start_default(this, "specialLoop", false, store.tick_ts, true)
				if not SU.y_enemy_wait(store, this, 2) then
					U.animation_start_default(this, "specialOut", false, store.tick_ts, false)
					if not SU.y_enemy_wait(store, this, 0.1) and close() then
						S:queue("linirea_mega_knight_knockback_hit")
						demon.knockback = demon.knockback + 6
						demon.health.hp = math.max(0, demon.health.hp - 1000)
						SU.y_enemy_animation_wait(this)
					end
				end
			end
		else
			local attack = this.melee.attacks[1]
			U.animation_start_default(this, "attack", false, store.tick_ts, false)
			S:queue(attack.sound)
			if not SU.y_enemy_wait(store, this, attack.hit_time) then
				local point = v(this.pos.x + 33, this.pos.y)
				SU.insert_sprite(store, attack.hit_fx, point)
				if close() then
					demon.health.hp = math.max(0, demon.health.hp - math.random(attack.damage_min, attack.damage_max))
				end
				local soldiers = U.find_soldiers_in_range(store.soldiers, point, 0, attack.damage_radius, F_AREA, F_FLYING)
				if soldiers then
					for i = 1, math.min(attack.count, #soldiers) do
						U.queue_damage(store, E.assign_damage(attack.damage_type, math.random(attack.damage_min, attack.damage_max), this.id, soldiers[i].id))
					end
				end
				SU.y_enemy_animation_wait(this)
			end
		end
		coroutine.yield()
	end
	SU.y_enemy_death(store, this)
end
