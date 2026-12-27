local E = require("entity_db")
local P = require("path_db")
local signal = require("lib.hump.signal")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")
local v = V.v

local tt = E:register_t("fx_kr4_017_wall_smoke", "fx")
tt.render.sprites[1].name = "stage_kr4_017_veznan_wall_smoke_run"
tt.render.sprites[1].z = Z_OBJECTS_COVERS
tt.render.sprites[1].anchor.y = 0

tt = E:register_t("controller_kr4_017_tower_swap", "controller_tower_swap")
tt.fx_out = nil
tt.fx_in = "fx_tower_sell_dust"
tt.swap_sound = nil
tt.fx_spawn_delay = 0

for _, cfg in ipairs({
	{"denas", 1, 0.138},
	{"veznan", 5, 0.138},
	{"stage16_archer", 1, 0.325},
	{"big_berta", 8, 0.1},
	{"big_berta_chickens", 3, 0.1},
	{"veznan_teleporter", 1, 0.18, "spawn"},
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
		s.z = cfg[5] and Z_EFFECTS or Z_OBJECTS_COVERS
	end
end

for _, cfg in ipairs({{"door", "run"}, {"tap", "anim"}, {"hit", "run"}, {"demon", "spawn"}}) do
	tt = E:register_t("decal_kr4_017_" .. cfg[1], cfg[1] == "hit" and "fx" or "decal")
	local s = tt.render.sprites[1]
	s.exo = true
	s.prefix = "kr4_017_" .. cfg[1]
	s.name = cfg[2]
	s.z = cfg[1] == "door" and Z_OBJECTS or Z_EFFECTS
end

tt = E:get_template("decal_kr4_017_veznan")
E:add_comps(tt, "ui", "user_selection")
tt.ui.can_click = false
tt.ui.can_select = true
tt.ui.click_rect = V.r(-35, -12, 70, 92)
tt.user_selection.direct_point = true

local function fly(store, shot, dest, duration, height)
	local pos = shot.pos
	local dx, dy = dest.x - pos.x, dest.y - pos.y
	U.y_ease_keys(store, {pos, pos}, {"x", "y"}, {pos.x, pos.y}, {dest.x, dest.y}, duration, nil, function(dt, phase)
		pos.y = pos.y + height * phase * (1 - phase)
		shot.render.sprites[1].r = math.atan2(dy + height * (1 - 2 * phase), dx)
	end)
	simulation:queue_remove_entity(shot)
end

tt = E:get_template("decal_kr4_017_stage16_archer")
E:add_comps(tt, "main_script")
tt.exterior = true
tt.main_script.update = function(this, store)
	while store.wave_group_number == 0 do
		coroutine.yield()
	end
	while not store.level.transition do
		U.y_wait_unconditional(store, math.random(5, 7))
		local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 2000, F_RANGED, F_FLYING)
		if soldiers and not store.level.transition then
			local target = table.random(soldiers)
			U.animation_start_default(this, "shoot", false, store.tick_ts, false)
			U.y_wait_unconditional(store, 0.4)
			local arrow = SU.insert_sprite(store, "decal_static", v(this.pos.x + 10, this.pos.y + 18))
			arrow.render.sprites[1].name = "stage16_archer_arrow"
			arrow.render.sprites[1].z = Z_BULLETS
			fly(store, arrow, target.pos, 0.65, 220)
			if store.entities[target.id] and not target.health.dead then
				U.queue_damage(store, E.assign_damage(DAMAGE_PHYSICAL, math.random(3, 4), this.id, target.id))
			end
			U.animation_start_default(this, "idle", false, store.tick_ts, true)
		end
	end
end

tt = E:register_t("controller_kr4_017_spell")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	local mage = this.mage
	local cooldown = 14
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
		local tap = SU.insert_sprite(store, "decal_kr4_017_tap", v(mage.pos.x, mage.pos.y + 78))
		mage.ui.can_click = true
		while not mage.user_selection.new_pos and not store.level.transition do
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
		local shot = SU.insert_sprite(store, "decal_kr4_017_veznan_projectile", v(mage.pos.x - 20, mage.pos.y + 45))
		fly(store, shot, dest, 0.5, 0)
		S:queue("stage_kr4_017_veznan_spell_impact")
		SU.insert_sprite(store, "decal_kr4_017_veznan_projectile_hit_decal", dest)
		SU.insert_sprite(store, "decal_kr4_017_veznan_projectile_hit", dest)
		for _, enemy in ipairs(U.find_enemies_in_range(store, dest, 0, 90, F_AREA, 0) or {}) do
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
tt.render.sprites[1].z = Z_OBJECTS_COVERS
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
tt.particle_system.emission_rate = 100
tt.particle_system.track_rotation = true
tt.particle_system.particle_lifetime = {46 / 30, 46 / 30}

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

tt = E:get_template("decal_kr4_017_big_berta")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	local chickens = SU.insert_sprite(store, "decal_kr4_017_big_berta_chickens", this.pos)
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
			U.animation_start_default(this, "fire", nil, ts, false)
			U.y_wait_unconditional(store, 1.33)
			S:queue("stage_kr4_017_bertha_load")
			U.y_wait_unconditional(store, 0.303)
			S:queue("stage_kr4_017_bertha_shot")
			U.animation_start_default(chickens, "jump", nil, store.tick_ts, false)
			local shell = SU.insert_sprite(store, "decal_static", v(this.pos.x + 28, this.pos.y + 58))
			shell.render.sprites[1].name = "stage_kr4_017_big_berta_brea_proyectile"
			shell.render.sprites[1].z = Z_BULLETS
			local trail = SU.insert_sprite(store, "ps_kr4_017_tar", shell.pos)
			trail.particle_system.track_id = shell.id
			fly(store, shell, target.pos, 1, 780)
			S:queue("stage_kr4_017_bertha_impact")
			SU.insert_sprite(store, "decal_kr4_017_big_berta_brea_explotion", target.pos)
			if store.entities[target.id] and not target.tower.blocked and not store.level.finished then
				SU.tower_block_inc(target)
				local tar = SU.insert_sprite(store, "tower_kr4_017_tar", target.pos)
				tar.target = target
			end
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		end
		U.y_wait_unconditional(store, 0.5)
	end
end

tt = E:get_template("decal_kr4_017_demon")
E:add_comps(tt, "health", "health_bar")
tt.health.hp_max = 9999
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.health_bar.offset = v(0, 112)
tt.render.sprites[1].anchor.y = 0.228
tt.render.sprites[1].z = Z_OBJECTS
tt.node = 82
tt.knockback = 0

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
	for i = 1, 3 do
		U.y_wait_unconditional(store, 3)
		local last = guards[i - 1]
		while last and not last.health.dead and last.nav_path.ni < 50 and not store.level.finished do
			coroutine.yield()
		end
		if store.level.finished then
			break
		end
		this.render.sprites[1].hidden = false
		U.animation_start_default(this, "miniWalk", false, store.tick_ts, true)
		U.y_ease_keys(store, {this.pos, this.pos}, {"x", "y"}, {start.x, start.y}, {dest.x, dest.y}, 1.4)
		U.y_animation_play_default(this, "miniDrink", false, store.tick_ts)
		S:queue("stage_kr4_017_bossfight_paragongrow")
		U.y_animation_play_default(this, "miniGrow", false, store.tick_ts)
		this.render.sprites[1].hidden = true
		if store.level.finished then
			break
		end
		local guard = E:create_entity("enemy_mega_knight")
		guard.nav_path.pi, guard.nav_path.spi, guard.nav_path.ni = 1, 1, 33
		guard.pos = P:node_pos(1, 1, 33)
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
