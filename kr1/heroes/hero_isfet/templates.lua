local E = require("entity_db")
local HU = require("hero_utils")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local bit = require("bit")
local km = require("lib.klua.macros")
local scripts = require("scripts")

local band = bit.band
local bor = bit.bor
local fts = U.fts
local queue_damage = U.queue_damage
local ready_to_use_skill = HU.ready_to_use_skill
local v = V.v
local tt

local function hero_isfet_level_up(this)
	local hl, ls = HU.level_up_basic(this)
	local melee = this.melee.attacks[1]
	local bullet = E:get_template("bolt_isfet").bullet
	local attacks = this.timed_attacks.list

	melee.damage_min, melee.damage_max = ls.melee_damage_min[hl], ls.melee_damage_max[hl]
	bullet.damage_min, bullet.damage_max = ls.ranged_damage_min[hl], ls.ranged_damage_max[hl]

	HU.upgrade_skill(this, "necromancy", function(_, skill)
		E:get_template("hero_isfet_mummy").health.hp_max = skill.hp_max[skill.level]
	end)
	HU.upgrade_skill(this, "black_cloud", function(_, skill)
		local dps = E:get_template("mod_isfet_locust_damage").dps
		local damage = skill.damage[skill.level]

		dps.damage_min, dps.damage_max = damage, damage
		attacks[1].disabled = false
	end)
	HU.upgrade_skill(this, "frog_curse", function(_, skill)
		attacks[2].disabled = false
		attacks[2].health_threshold = skill.health_threshold[skill.level]
	end)
	HU.upgrade_skill(this, "rain", function(_, skill)
		local attack = attacks[3]

		E:get_template(attack.entity).count = skill.count[skill.level]
		attack.disabled = false
	end)
	HU.upgrade_skill(this, "blood_pool", function(_, skill)
		E:get_template("mod_isfet_blood_vulnerability").received_damage_factor = skill.damage_factor[skill.level]
		attacks[4].disabled = false
	end)
	HU.upgrade_skill(this, "ultimate", function(_, skill)
		E:get_template(skill.controller_name).damage = skill.damage[skill.level]
		this.ultimate.disabled = false
	end)
end

local function isfet_frog_target(this, store, attack)
	if not ready_to_use_skill(attack, store, this.unit.cooldown_factor) then
		return nil
	end

	local targets = U.find_enemies_in_range(store, this.pos, attack.min_range, attack.max_range, attack.vis_flags, attack.vis_bans, function(e)
		return e.health.hp < attack.health_threshold
	end)

	if not targets then
		return nil
	end

	local best = targets[1]

	for i = 2, #targets do
		if targets[i].health.hp > best.health.hp then
			best = targets[i]
		end
	end

	return best
end

local function hero_isfet_update(this, store)
	local h = this.health
	local black_cloud_attack = this.timed_attacks.list[1]
	local frog_attack = this.timed_attacks.list[2]
	local rain_attack = this.timed_attacks.list[3]
	local blood_pool_attack = this.timed_attacks.list[4]
	local brk, sta

	this.health_bar.hidden = true
	U.y_animation_play(this, "levelup", nil, store.tick_ts, 1)
	this.health_bar.hidden = false

	while true do
		if h.dead then
			SU.y_hero_death_and_respawn(store, this)
		end

		if this.unit.is_stunned then
			SU.soldier_idle(store, this)
		else
			if SU.hero_level_up(store, this) then
				U.y_animation_play(this, "levelup", nil, store.tick_ts, 1)
			end

			local frog_target = isfet_frog_target(this, store, frog_attack)
			local rally = this.nav_rally

			while not frog_target and rally.new do
				local waypoints = this.nav_grid.waypoints
				local destination = rally.pos
				local immune_to = h.immune_to

				rally.new = false
				U.unblock_target(store, this)
				S:queue(this.sound_events.change_rally_point)
				U.bans_add(this.vis, F_ALL)
				h.immune_to = rally.immune_to

				while not V.veq(this.pos, destination) and not rally.new and not h.dead do
					local waypoint = table.remove(waypoints, 1) or destination
					local unsnap = #waypoints > 0

					U.set_destination(this, waypoint)
					local animation, flip = U.animation_name_facing_point(this, "walk", this.motion.dest)
					U.animation_start_default(this, animation, flip, store.tick_ts, true)

					while not this.motion.arrived and not rally.new and not h.dead do
						frog_target = isfet_frog_target(this, store, frog_attack)

						if frog_target then
							if waypoint ~= destination then
								table.insert(waypoints, 1, waypoint)
							end

							rally.new = true
							break
						end

						U.walk(this, store.tick_length, nil, unsnap)
						coroutine.yield()
						this.motion.speed.x, this.motion.speed.y = 0, 0
					end
				end

				U.bans_remove(this.vis, F_ALL)
				h.immune_to = immune_to

				if h.dead then
					goto label_isfet_end
				end

				if not frog_target and not rally.new then
					U.animation_start_default(this, "idle", nil, store.tick_ts, true)
					goto label_isfet_end
				end
			end

			if frog_target then
				local flip = frog_target.pos.x < this.pos.x
				local resume_rally = rally.new

				rally.new = false
				frog_attack.ts = store.tick_ts
				SU.hero_gain_xp_from_skill(this, this.hero.skills.frog_curse)
				S:queue(frog_attack.sound)
				U.animation_start_default(this, frog_attack.animation, flip, store.tick_ts, false)

				if not SU.y_hero_wait(store, this, frog_attack.cast_time) then
					local projectile = E:create_entity(frog_attack.projectile)

					projectile.pos:set(this.pos.x + (flip and -13 or 13), this.pos.y + 27)
					projectile.source_id = this.id
					projectile.target_id = frog_target.id
					simulation:queue_insert_entity(projectile)
					SU.y_hero_animation_wait(this)
				end

				rally.new = rally.new or resume_rally

				goto label_isfet_end
			end

			if ready_to_use_skill(this.ultimate, store, this.unit.cooldown_factor) then
				local target = HU.find_target_at_critical_moment(this, this.ultimate.range, F_RANGED, F_FLYING)

				if target then
					HU.apply_ultimate(this, store, target.pos, "levelup")
				else
					this.ultimate.ts = this.ultimate.ts + 1
				end
			end

			if ready_to_use_skill(black_cloud_attack, store, this.unit.cooldown_factor) then
				local nodes = P:nearest_nodes(this.pos.x, this.pos.y, nil, nil, true, NF_RALLY)
				local target_counts = {}
				local cloud_node

				for _, node in ipairs(nodes) do
					target_counts[node[1]] = 0
				end

				local enemies = #nodes > 0 and U.find_enemies_in_range_filter_on(this.pos, black_cloud_attack.trigger_range, black_cloud_attack.vis_flags, black_cloud_attack.vis_bans, function(enemy)
					return target_counts[enemy.nav_path.pi] ~= nil
				end)

				if enemies and #enemies >= black_cloud_attack.min_targets then
					for _, enemy in ipairs(enemies) do
						local pi = enemy.nav_path.pi
						target_counts[pi] = target_counts[pi] + 1
					end

					for _, node in ipairs(nodes) do
						if target_counts[node[1]] >= black_cloud_attack.min_targets then
							cloud_node = node
							break
						end
					end
				end

				if not cloud_node then
					black_cloud_attack.ts = black_cloud_attack.ts + 0.2
				else
					local start_ts = store.tick_ts
					local skill = this.hero.skills.black_cloud
					local pi, spi, ni = unpack(cloud_node)
					local road_pos = P:node_pos(pi, spi, math.max(1, ni - 1))
					local cast_flip = road_pos.x < this.pos.x

					S:queue(black_cloud_attack.sound, {
						delay = black_cloud_attack.sound_delay
					})
					U.animation_start_default(this, black_cloud_attack.animation, cast_flip, store.tick_ts, false)

					if SU.y_hero_wait(store, this, black_cloud_attack.cast_time) then
						goto label_isfet_end
					end

					black_cloud_attack.ts = start_ts
					SU.hero_gain_xp_from_skill(this, skill)

					local cloud = E:create_entity(black_cloud_attack.entity)
					local offset = black_cloud_attack.spawn_offset

					cloud.pos = V.v(this.pos.x + (cast_flip and -1 or 1) * offset.x, this.pos.y + offset.y)
					cloud.aura.source_id = this.id
					cloud.aura.level = skill.level
					cloud.aura.damage_factor = this.unit.damage_factor
					cloud.nav_path.pi, cloud.nav_path.spi, cloud.nav_path.ni = pi, spi, ni
					simulation:queue_insert_entity(cloud)
					SU.y_hero_animation_wait(this)
				end
			end

			if ready_to_use_skill(rain_attack, store, this.unit.cooldown_factor) then
				local enemies = U.find_enemies_in_range_filter_off(this.pos, rain_attack.range, rain_attack.vis_flags, rain_attack.vis_bans)

				if not enemies then
					rain_attack.ts = rain_attack.ts + 0.2
				else
					S:queue(rain_attack.sound, {
						delay = rain_attack.sound_delay
					})
					U.animation_start_default(this, rain_attack.animation_in, nil, store.tick_ts, false)
					if SU.y_hero_animation_wait(this) then
						goto label_isfet_end
					end

					rain_attack.ts = store.tick_ts
					SU.hero_gain_xp_from_skill(this, this.hero.skills.rain)

					U.animation_start_default(this, rain_attack.animation_loop, nil, store.tick_ts, true)

					local controller = E:create_entity(rain_attack.entity)
					controller.pos = V.vclone(this.pos)
					controller.source_id = this.id
					controller.damage_factor = this.unit.damage_factor
					controller.range = rain_attack.range + 20
					controller.vis_flags = rain_attack.vis_flags
					controller.vis_bans = rain_attack.vis_bans
					simulation:queue_insert_entity(controller)
					U.y_wait_unconditional(store, rain_attack.loop_duration)

					U.animation_start_default(this, rain_attack.animation_out, nil, store.tick_ts, false)
					SU.y_hero_animation_wait(this)
					goto label_isfet_end
				end
			end

			if ready_to_use_skill(blood_pool_attack, store, this.unit.cooldown_factor) then
				local attack = blood_pool_attack
				local candidates = U.find_enemies_in_range(store, this.pos, attack.min_range, attack.max_range, attack.vis_flags, attack.vis_bans)
				local target
				local best_count = attack.min_targets - 1

				if candidates then
					for _, candidate in ipairs(candidates) do
						local crowd = U.find_enemies_in_range_filter_off(candidate.pos, attack.crowd_range, attack.vis_flags, attack.vis_bans)

						if crowd and #crowd > best_count then
							target, best_count = candidate, #crowd
						end
					end
				end

				if not target then
					blood_pool_attack.ts = blood_pool_attack.ts + 0.2
				else
					S:queue(blood_pool_attack.sound, {
						delay = blood_pool_attack.sound_delay
					})
					U.animation_start_default(this, blood_pool_attack.animation, target.pos.x < this.pos.x, store.tick_ts, false)
					if SU.y_hero_wait(store, this, blood_pool_attack.cast_time) then
						goto label_isfet_end
					end

					blood_pool_attack.ts = store.tick_ts
					SU.hero_gain_xp_from_skill(this, this.hero.skills.blood_pool)
					local pool = E:create_entity(blood_pool_attack.entity)
					pool.pos = V.vclone(target.pos)
					pool.aura.source_id = this.id
					pool.aura.level = this.hero.skills.blood_pool.level
					pool.aura.damage_factor = this.unit.damage_factor
					S:queue(pool.sound)
					simulation:queue_insert_entity(pool)
					SU.y_hero_animation_wait(this)
				end
			end

			brk, sta = SU.y_soldier_melee_block_and_attacks(store, this)

			if not brk and sta == A_NO_TARGET then
				brk, sta = SU.y_soldier_ranged_attacks(store, this)
				if not brk and not SU.soldier_go_back_step(store, this) then
					SU.soldier_idle(store, this)
					SU.soldier_regen(store, this)
				end
			end
		end

		::label_isfet_end::
		coroutine.yield()
	end
end

local function aura_isfet_necromancy_update(this, store)
	local last_ts = store.tick_ts - this.cycle_time

	while true do
		local source = store.entities[this.aura.source_id]

		if not source or source.pending_removal then
			simulation:queue_remove_entity(this)
			return
		end

		if not source.health.dead and store.tick_ts - last_ts >= this.cycle_time then
			last_ts = store.tick_ts

			local corpses = U.find_enemies_in_range_filter_override(source.pos, this.range, function(enemy)
				return enemy.health.dead and not enemy.pending_removal and not enemy._isfet_necromancy_checked and band(enemy.vis.bans, F_SKELETON) == 0 and band(enemy.vis.flags, bor(F_FLYING, F_BOSS)) == 0 and band(enemy.health.last_damage_types, bor(DAMAGE_EAT, DAMAGE_NO_SPAWNS)) == 0 and store.tick_ts - enemy.health.death_ts >= enemy.health.dead_lifetime - this.cycle_time
			end)

			for _, dead in ipairs(corpses) do
				dead._isfet_necromancy_checked = true

				if math.random() < this.chance then
					U.bans_add(dead.vis, F_SKELETON)
					dead.health.delete_after = 0

					local mummy = E:create_entity(this.entity)
					mummy.pos:copy(dead.pos)

					local offset = dead.enemy.necromancer_offset
					if offset then
						mummy.pos.x = mummy.pos.x + offset.x * (dead.render.sprites[1].flip_x and -1 or 1)
						mummy.pos.y = mummy.pos.y + offset.y
					end

					mummy.default_rally_pos = V.vclone(mummy.pos)
					mummy.nav_rally.center:copy(mummy.pos)
					mummy.nav_rally.pos:copy(mummy.pos)
					mummy.owner_id = source.id
					mummy.health.hp = mummy.health.hp_max
					mummy.melee.attacks[1].xp_dest_id = source.id
					mummy.nav_path.spi = dead.nav_path.spi
					mummy.nav_path.pi = dead.nav_path.pi
					mummy.nav_path.ni = dead.nav_path.ni
					simulation:queue_insert_entity(mummy)
				end
			end
		end

		coroutine.yield()
	end
end

local function hero_isfet_mummy_update(this, store)
	U.bans_remove(this.vis, F_ALL)
	this.vis._bans_added = nil

	this.health_bar.hidden = true
	S:queue(this.spawn_sound, {
		delay = this.spawn_sound_delay
	})
	U.y_animation_play(this, "spawn", nil, store.tick_ts, 1)
	this.health_bar.hidden = false

	while true do
		if this.health.dead or (not U.has_valid_rally_node_nearby(this.pos)) then
			U.unblock_target(store, this)
			this.ui.can_click = false
			this.health_bar.hidden = true
			this.render.sprites[2].hidden = true
			U.y_animation_play(this, "death", nil, store.tick_ts, 1)
			simulation:queue_remove_entity(this)
			return
		end

		if this.unit.is_stunned then
			SU.soldier_idle(store, this)
		else
			local brk, sta = SU.y_soldier_melee_block_and_attacks(store, this)

			if not brk and sta == A_NO_TARGET then
				local next_pos = this.nav_path.pi and P:next_entity_node(this, store.tick_length)

				if not next_pos or not P:is_node_valid(this.nav_path.pi, this.nav_path.ni) then
					this.health.dead = true
					this.health.death_ts = store.tick_ts
				else
					U.set_destination(this, next_pos)
					local animation, flip = U.animation_name_facing_point(this, "walk", this.motion.dest)
					U.animation_start_default(this, animation, flip, store.tick_ts, true)
					U.walk(this, store.tick_length)
					this.nav_rally.pos:copy(this.pos)
					this.nav_rally.center:copy(this.pos)
					this.motion.speed.x, this.motion.speed.y = 0, 0
				end
			end
		end

		coroutine.yield()
	end
end

local function aura_isfet_locust_swarm_update(this, store)
	local start_ts = store.tick_ts

	U.y_animation_play(this, "spawn", nil, store.tick_ts, 1)

	local infection = E:create_entity(this.infection_aura)
	infection.aura.source_id = this.id
	infection.aura.level = this.aura.level
	infection.aura.damage_factor = this.aura.damage_factor
	simulation:queue_insert_entity(infection)

	while store.tick_ts - start_ts < this.aura.duration do
		if this.nav_path.pi then
			local nearest = P:nearest_nodes(this.pos.x, this.pos.y, {this.nav_path.pi}, {this.nav_path.spi})

			if nearest and nearest[1] and nearest[1][3] < this.nav_path.ni then
				this.nav_path.ni = nearest[1][3]
			end

			local next_pos = P:next_entity_node(this, store.tick_length)

			if next_pos and P:is_node_valid(this.nav_path.pi, this.nav_path.ni) then
				U.set_destination(this, next_pos)
				local animation, flip = U.animation_name_facing_point(this, "walk", this.motion.dest)
				U.animation_start_default(this, animation, flip, store.tick_ts, true)
				U.walk(this, store.tick_length)
				this.motion.speed.x, this.motion.speed.y = 0, 0
			end
		end

		coroutine.yield()
	end

	U.y_animation_play(this, "death", nil, store.tick_ts, 1)
	simulation:queue_remove_entity(this)
end

local function projectile_isfet_frog_curse_update(this, store)
	local sprite = this.render.sprites[1]
	local target

	U.animation_start_once_specific_no_flip(this, sprite.name, store.tick_ts, 1)
	while true do
		target = store.entities[this.target_id]
		if not target or target.health.dead then
			simulation:queue_remove_entity(this)
			return
		end

		local dx = target.pos.x + target.unit.hit_offset.x - this.pos.x
		local dy = target.pos.y + target.unit.hit_offset.y - this.pos.y
		sprite.r = V.angleTo(dx, dy)
		sprite.scale.x = (V.dist(0, 0, dx, dy)) / this.image_width

		if (store.tick_ts - sprite.ts) * FPS > this.hit_frame - 1 then
			break
		end
		coroutine.yield()
	end

	S:queue(this.sound_hit)
	S:queue(this.sound_frog)

	local damage = E.assign_damage(DAMAGE_EAT, target.health.hp_max, this.source_id, target.id)
	queue_damage(store, damage)

	local smoke = E:create_entity("fx_isfet_frog_smoke")
	smoke.pos = V.vclone(target.pos)
	simulation:queue_insert_entity(smoke)

	local frog = E:create_entity("decal_isfet_frog")
	frog.pos = V.vclone(target.pos)
	frog.render.sprites[1].flip_x = target.render.sprites[1].flip_x
	simulation:queue_insert_entity(frog)

	U.y_animation_wait_default(this)
	simulation:queue_remove_entity(this)
end

local function decal_isfet_frog_update(this, store)
	local start_ts = store.tick_ts

	U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	while store.tick_ts - start_ts < this.lifetime do
		if store.tick_ts - start_ts > this.lifetime * 0.5 and this.render.sprites[1].name ~= "talk" then
			U.animation_start_default(this, "talk", nil, store.tick_ts, true)
		end
		coroutine.yield()
	end

	U.y_animation_play(this, "death", nil, store.tick_ts, 1)
	simulation:queue_remove_entity(this)
end

local function controller_isfet_fire_ice_rain_update(this, store)
	for _ = 1, this.count do
		local enemies = U.find_enemies_in_range_filter_off(this.pos, this.range, this.vis_flags, this.vis_bans)

		if enemies then
			local target = enemies[math.random(1, #enemies)]
			local projectile = E:create_entity(this.projectiles[math.random(1, #this.projectiles)])
			local destination = U.calculate_enemy_ffe_pos(target, projectile.flight_time)
			local scale = this.scale_min + math.random() * (this.scale_max - this.scale_min)

			projectile.pos = V.v(destination.x + math.random(-40, 40), destination.y + 120)
			projectile.to = destination
			projectile.source_id = this.source_id
			projectile.damage_factor = this.damage_factor
			projectile.render.sprites[1].scale = V.v(scale, scale)
			S:queue(projectile.release_sound)
			simulation:queue_insert_entity(projectile)
		end

		U.y_wait_unconditional(store, this.spawn_delay)
	end

	simulation:queue_remove_entity(this)
end

local function projectile_isfet_rain_update(this, store)
	local start_ts = store.tick_ts
	local from = V.vclone(this.pos)

	this.render.sprites[1].r = V.angleTo(this.to.x - from.x, this.to.y - from.y)
	while store.tick_ts - start_ts < this.flight_time do
		local phase = km.clamp(0, 1, (store.tick_ts - start_ts) / this.flight_time)

		this.pos.x = from.x + (this.to.x - from.x) * phase
		this.pos.y = from.y + (this.to.y - from.y) * phase
		coroutine.yield()
	end

	this.pos:copy(this.to)
	S:queue(this.hit_sound)
	local fx = E:create_entity(this.hit_fx)
	fx.pos:copy(this.to)
	U.animation_start_once_specific_no_flip(fx, fx.render.sprites[1].name, store.tick_ts, 1)
	simulation:queue_insert_entity(fx)

	local targets = U.find_enemies_in_range_filter_off(this.to, this.damage_radius, this.vis_flags, this.vis_bans)
	if targets then
		for _, target in ipairs(targets) do
			local damage = E.assign_damage(this.damage_type, this.damage * this.damage_factor, this.source_id, target.id)
			damage.xp_dest_id = this.source_id
			queue_damage(store, damage)

			local mod = E:create_entity(this.mod)
			mod.modifier.source_id = this.source_id
			mod.modifier.target_id = target.id
			mod.modifier.level = 1
			mod.modifier.damage_factor = this.damage_factor
			simulation:queue_insert_entity(mod)
		end
	end

	simulation:queue_remove_entity(this)
end

local function controller_hero_isfet_ultimate_update(this, store)
	local damage_value = this.damage * this.damage_factor
	local ticks = math.floor(this.duration / this.tick_time + 0.5)
	local spread = this.lightning_spread
	local target_range = math.max(spread.x, spread.y / ASPECT)

	S:queue(this.sound)
	U.y_animation_play(this, "in", nil, store.tick_ts, 1)
	U.animation_start_default(this, "run", nil, store.tick_ts, true)

	local slow_aura = E:create_entity(this.slow_aura)
	slow_aura.aura.source_id = this.id
	slow_aura.aura.damage_factor = this.damage_factor
	slow_aura.aura.duration = this.duration
	slow_aura.aura.radius = this.cloud_radius
	simulation:queue_insert_entity(slow_aura)

	local start_ts = store.tick_ts
	for tick = 1, ticks do
		while store.tick_ts < start_ts + tick * this.tick_time do
			coroutine.yield()
		end

		local targets = U.find_enemies_in_range_filter_on(this.pos, target_range, this.damage_flags, this.damage_bans, function(enemy, origin)
			local dx = (enemy.pos.x - origin.x) / spread.x
			local dy = (enemy.pos.y - origin.y) / spread.y
			return dx * dx + dy * dy <= 1
		end)
		local impact_pos

		if targets then
			impact_pos = targets[math.random(1, #targets)].pos
		else
			local angle = math.random() * math.pi * 2
			local radius = math.sqrt(math.random())
			impact_pos = V.v(this.pos.x + math.cos(angle) * radius * spread.x, this.pos.y + math.sin(angle) * radius * spread.y)
		end

		local scale = this.lightning_random_scale_min + math.random() * (this.lightning_random_scale_max - this.lightning_random_scale_min)

		local lightning = E:create_entity(this.lightning_fx)
		lightning.pos:copy(impact_pos)
		lightning.render.sprites[1].scale = V.v((this.lightning_cloud_height + this.pos.y - impact_pos.y) / this.lightning_length, scale)
		U.animation_start_once_specific_no_flip(lightning, lightning.render.sprites[1].name, store.tick_ts, 1)
		simulation:queue_insert_entity(lightning)

		local hit_fx = E:create_entity(this.lightning_hit_fx)
		hit_fx.pos:copy(impact_pos)
		hit_fx.render.sprites[1].scale = V.v(scale, scale)
		U.animation_start_once_specific_no_flip(hit_fx, hit_fx.render.sprites[1].name, store.tick_ts, 1)
		simulation:queue_insert_entity(hit_fx)

		local damaged_targets = U.find_enemies_in_range_filter_off(impact_pos, this.damage_radius, this.damage_flags, this.damage_bans)
		if damaged_targets then
			for _, target in ipairs(damaged_targets) do
				local damage = E.assign_damage(this.damage_type, damage_value, this.id, target.id)
				queue_damage(store, damage)
			end
		end
	end

	U.y_animation_play(this, "out", nil, store.tick_ts, 1)
	simulation:queue_remove_entity(this)
end

tt = RT("bolt_isfet", "bolt")
AC(tt, "force_motion")
tt.render.sprites[1].prefix = "hero_isfet_bolt"
tt.render.sprites[1].name = "flying"
tt.main_script.update = scripts.bolt_force_motion_kr5.update
tt.bullet.xp_gain_factor = 2.2
tt.bullet.acceleration_factor = 0.3
tt.bullet.hit_fx = "hero_isfet_bolt_hit"
tt.bullet.particles_name = "ps_hero_isfet_bolt_trail"
tt.bullet.max_speed = 1800
tt.bullet.min_speed = 150
tt.initial_impulse = 9000
tt.initial_impulse_duration = 0.1
tt.initial_impulse_angle = math.pi / 2
tt.force_motion.max_a = 1800
tt.force_motion.max_v = 450
tt.sound_events.insert = nil

tt = RT("hero_isfet_bolt_hit", "fx")
tt.render.sprites[1].name = "hero_isfet_bolt_hit"

tt = RT("ps_hero_isfet_bolt_trail")
AC(tt, "pos", "particle_system")
tt.particle_system.name = "hero_isfet_bolt_particle"
tt.particle_system.loop = false
tt.particle_system.particle_lifetime = {fts(10), fts(10)}
tt.particle_system.emission_rate = 45
tt.particle_system.emit_area_spread = v(8, 8)
tt.particle_system.emit_rotation_spread = math.pi * 2
tt.particle_system.scales_y = {1, 1.5}
tt.particle_system.scales_x = {1, 1.5}

tt = RT("aura_isfet_necromancy", "aura")
tt.main_script.update = aura_isfet_necromancy_update
tt.range = 200
tt.chance = 0.35
tt.cycle_time = 0.1
tt.entity = "hero_isfet_mummy"

tt = RT("hero_isfet_mummy", "soldier_militia")
AC(tt, "nav_path")
tt.main_script.update = hero_isfet_mummy_update
tt.health.hp_max = 90
tt.health.dead_lifetime = 0
tt.health_bar.offset = v(0, 32)
tt.info.portrait = "kr4_info_portraits_soldiers_0011"
tt.info.random_name_count = nil
tt.info.random_name_format = nil
tt.motion.max_speed = 20
tt.nav_path.dir = -1
tt.render.sprites[1].anchor = v(0.5, 0.065)
tt.render.sprites[1].prefix = "hero_isfet_mummy"
tt.render.sprites[1].name = "spawn"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk", "walkUp", "walkDown"}
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "hero_isfet_mummy_shadow"
tt.render.sprites[2].anchor.y = tt.render.sprites[1].anchor.y
tt.render.sprites[2].z = Z_DECALS + 1
tt.melee.range = 60
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_min = 8
tt.melee.attacks[1].damage_max = 12
tt.melee.attacks[1].animation = "melee"
tt.melee.attacks[1].hit_time = fts(9)
tt.melee.attacks[1].vis_flags = F_BLOCK
tt.melee.attacks[1].vis_bans = bor(F_FLYING, F_CLIFF)
tt.melee.attacks[1].xp_gain_factor = 0.22
tt.unit.hit_offset = v(0, 11)
tt.unit.mod_offset = v(0, 12)
tt.spawn_sound = "group_party_sarcophagus_mummy_moan"
tt.spawn_sound_delay = 0.2

tt = RT("aura_isfet_locust_swarm", "aura")
AC(tt, "nav_path", "motion", "render")
tt.main_script.update = aura_isfet_locust_swarm_update
tt.aura.duration = 7
tt.infection_aura = "aura_isfet_locust_infection"
tt.motion.max_speed = 30
tt.nav_path.dir = -1
tt.render.sprites[1].prefix = "hero_isfet_cloud"
tt.render.sprites[1].name = "spawn"
tt.render.sprites[1].offset = v(0, 20)
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk"}
tt.render.sprites[1].z = Z_FLYING_HEROES

tt = RT("aura_isfet_locust_infection", "aura")
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod.update
tt.aura.duration = 7
tt.aura.cycle_time = 0.1
tt.aura.radius = 110
tt.aura.track_source = true
tt.aura.mods = {"mod_isfet_locust_damage", "mod_isfet_locust_silence"}
tt.aura.vis_flags = bor(F_RANGED, F_MOD)
tt.aura.vis_bans = bor(F_FRIEND)

tt = RT("mod_isfet_locust_damage", "modifier")
AC(tt, "dps")
tt.main_script.insert = scripts.mod_dps.insert
tt.main_script.update = scripts.mod_dps.update
tt.modifier.duration = 5
tt.modifier.vis_flags = F_MOD
tt.dps.damage_every = 0.25
tt.dps.damage_type = DAMAGE_EXPLOSION

tt = RT("mod_isfet_locust_silence", "modifier")
AC(tt, "render")
tt.main_script.insert = scripts.mod_silence.insert
tt.main_script.remove = scripts.mod_silence.remove
tt.main_script.update = scripts.mod_track_target.update
tt.modifier.duration = 5
tt.modifier.vis_flags = F_MOD
tt.render.sprites[1].prefix = "hero_isfet_cloud_modifier"
tt.render.sprites[1].name = "loop"
tt.render.sprites[1].draw_order = 2

tt = RT("projectile_isfet_frog_curse")
AC(tt, "pos", "main_script", "render")
tt.main_script.update = projectile_isfet_frog_curse_update
tt.hit_frame = 5
tt.image_width = 140
tt.sound_hit = "hero_isfet_polymorph_spell_impact"
tt.sound_frog = "hero_isfet_polymorph_spell_frog"
tt.render.sprites[1].prefix = "hero_isfet_frog_ray"
tt.render.sprites[1].name = "travel"
tt.render.sprites[1].anchor = v(14 / 276, 1 - 25 / 44)
tt.render.sprites[1].scale = v(1, 1)
tt.render.sprites[1].z = Z_BULLETS

tt = RT("fx_isfet_frog_smoke", "fx")
tt.render.sprites[1].prefix = "hero_isfet_frog_smoke"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].anchor = v(0.5, 0.34)
tt.render.sprites[1].offset = v(0, 2)

tt = RT("decal_isfet_frog")
AC(tt, "pos", "main_script", "render")
tt.main_script.update = decal_isfet_frog_update
tt.lifetime = 6
tt.render.sprites[1].prefix = "hero_isfet_frog"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor = v(0.5, 0.11)
tt.render.sprites[1].z = Z_DECALS + 1

tt = RT("controller_isfet_fire_ice_rain")
AC(tt, "pos", "main_script")
tt.main_script.update = controller_isfet_fire_ice_rain_update
tt.spawn_delay = 0.2
tt.projectiles = {"projectile_isfet_rain_fire", "projectile_isfet_rain_ice"}
tt.scale_min = 0.65
tt.scale_max = 0.8

tt = RT("projectile_isfet_rain")
AC(tt, "pos", "main_script", "render")
tt.main_script.update = projectile_isfet_rain_update
tt.render.sprites[1].animated = false
tt.flight_time = 0.25
tt.damage = 60
tt.damage_radius = 40
tt.damage_type = DAMAGE_TRUE
tt.vis_flags = bor(F_RANGED, F_AREA)
tt.vis_bans = F_NONE

tt = RT("projectile_isfet_rain_fire", "projectile_isfet_rain")
tt.mod = "mod_isfet_rain_burn"
tt.hit_fx = "fx_isfet_rain_fire"
tt.release_sound = "group_hero_isfet_fire_proyectil"
tt.hit_sound = "bomb_hit_sound"
tt.render.sprites[1].name = "hero_isfet_fireice_fire_proy"
tt.render.sprites[1].z = Z_BULLETS
tt.render.sprites[1].flip_x = true

tt = RT("projectile_isfet_rain_ice", "projectile_isfet_rain")
tt.mod = "mod_isfet_rain_freeze"
tt.hit_fx = "fx_isfet_rain_ice"
tt.release_sound = "group_hero_isfet_ice_proyectile"
tt.hit_sound = "bomb_hit_sound"
tt.render.sprites[1].name = "hero_isfet_fireice_ice_proy"
tt.render.sprites[1].anchor = v(0, 0.5)
tt.render.sprites[1].z = Z_BULLETS
tt.render.sprites[1].flip_x = true

tt = RT("fx_isfet_rain_fire", "fx")
tt.render.sprites[1].prefix = "hero_isfet_fireice_fire_explotion"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].anchor = v(0.5, 0.341)
tt.render.sprites[1].offset = v(0, 3)

tt = RT("fx_isfet_rain_ice", "fx")
tt.render.sprites[1].prefix = "hero_isfet_fireice_ice_explotion"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].anchor = v(0.5, 0.341)
tt.render.sprites[1].offset = v(0, 3)

tt = RT("mod_isfet_rain_burn", "modifier")
AC(tt, "dps")
tt.main_script.insert = scripts.mod_dps.insert
tt.main_script.update = scripts.mod_dps.update
tt.modifier.duration = 8
tt.modifier.vis_flags = F_MOD
tt.dps.damage_min = 3
tt.dps.damage_max = 3
tt.dps.damage_every = 0.2
tt.dps.damage_type = DAMAGE_TRUE

tt = RT("mod_isfet_rain_freeze", "mod_freeze")
tt.modifier.duration = 8
tt.modifier.vis_bans = F_BOSS

tt = RT("aura_isfet_blood_pool", "aura")
AC(tt, "render")
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod.update
tt.aura.duration = 6
tt.aura.cycle_time = 0.2
tt.aura.radius = 75
tt.aura.mod = "mod_isfet_blood_vulnerability"
tt.aura.use_mod_offset = false
tt.aura.vis_flags = F_MOD
tt.aura.vis_bans = bor(F_FRIEND)
tt.sound = "hero_isfet_bloodpool"
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "hero_isfet_blood_decal"
tt.render.sprites[1].z = Z_DECALS
for i, offset in ipairs({v(12, 6), v(13, -10), v(-15, 7), v(-10, -9)}) do
	tt.render.sprites[i + 1] = CC("sprite")
	tt.render.sprites[i + 1].prefix = "hero_isfet_blood_bubble"
	tt.render.sprites[i + 1].name = "run"
	tt.render.sprites[i + 1].loop = true
	tt.render.sprites[i + 1].anchor.y = 0.25
	tt.render.sprites[i + 1].offset = offset
end

tt = RT("mod_isfet_blood_vulnerability", "modifier")
AC(tt, "render")
tt.main_script.insert = scripts.mod_damage_factors.insert
tt.main_script.remove = scripts.mod_damage_factors.remove
tt.main_script.update = scripts.mod_track_target.update
tt.modifier.duration = 6
tt.modifier.vis_flags = F_MOD
tt.render.sprites[1].prefix = "hero_isfet_blood_modifier"
tt.render.sprites[1].name = "loop"
tt.render.sprites[1].draw_order = 2

tt = RT("controller_hero_isfet_ultimate")
AC(tt, "pos", "main_script", "render")
tt.main_script.update = controller_hero_isfet_ultimate_update
tt.cloud_radius = 120
tt.damage_radius = 70
tt.duration = 4
tt.tick_time = 0.2
tt.damage_factor = 1
tt.damage_type = DAMAGE_TRUE
tt.damage_flags = bor(F_RANGED, F_AREA)
tt.damage_bans = F_NONE
tt.slow_aura = "aura_isfet_ultimate_slow"
tt.sound = "hero_isfet_ultimate"
tt.lightning_fx = "fx_isfet_ultimate_lightning"
tt.lightning_hit_fx = "fx_isfet_ultimate_lightning_hit"
tt.lightning_spread = v(36, 9)
tt.lightning_cloud_height = 235
tt.lightning_length = (218 - 30) * 0.71
tt.lightning_random_scale_min = 0.7
tt.lightning_random_scale_max = 1
tt.render.sprites[1] = CC("sprite")
tt.render.sprites[1].prefix = "hero_isfet_storm_clouds"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].anchor = v(0.5, 0.14)
tt.render.sprites[1].offset = v(0, 100)
tt.render.sprites[1].z = Z_FLYING_HEROES
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "hero_isfet_storm_shadow"
tt.render.sprites[2].z = Z_DECALS

tt = RT("aura_isfet_ultimate_slow", "aura")
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod.update
tt.aura.cycle_time = 0.2
tt.aura.track_source = true
tt.aura.mod = "mod_isfet_ultimate_slow"
tt.aura.vis_flags = bor(F_RANGED, F_MOD)
tt.aura.vis_bans = F_FLYING

tt = RT("mod_isfet_ultimate_slow", "mod_slow")
tt.modifier.duration = 0.25
tt.slow.factor = 0.4

tt = RT("fx_isfet_ultimate_lightning", "fx")
tt.render.sprites[1].prefix = "hero_isfet_storm_lightning"
tt.render.sprites[1].name = "travel"
tt.render.sprites[1].anchor = v(218 / 230, 1 - 112 / 212)
tt.render.sprites[1].r = -math.pi / 2
tt.render.sprites[1].z = Z_FLYING_HEROES - 1

tt = RT("fx_isfet_ultimate_lightning_hit", "fx")
tt.render.sprites[1].prefix = "hero_isfet_storm_lightning_hit"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_FLYING_HEROES - 1

tt = RT("hero_isfet", "hero")
AC(tt, "melee", "ranged", "timed_attacks", "auras")
tt.auras.list[1] = CC("aura_attack")
tt.auras.list[1].name = "aura_isfet_necromancy"
tt.auras.list[1].cooldown = 0
tt.melee.range = 45
tt.health_bar.offset = v(0, 46)
tt.health.dead_lifetime = 15
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.hero.tombstone_show_time = fts(90)
tt.main_script.update = hero_isfet_update
tt.hero.fn_level_up = hero_isfet_level_up
tt.info.hero_portrait = "kr4_hero_portraits_0016"
tt.info.portrait = "kr4_info_portraits_heroes_0017"
tt.motion.max_speed = 1.4 * FPS
tt.soldier.melee_slot_offset = v(5, 0)
tt.sound_events.change_rally_point = "group_hero_isfet_taunt"
tt.sound_events.death = "hero_isfet_taunt_death"
tt.sound_events.hero_room_select = "hero_isfet_room_select"
tt.sound_events.insert = "group_hero_isfet_taunt"
tt.sound_events.respawn = "HeroLevelUp"
tt.unit.hit_offset = v(0, 18)
tt.unit.mod_offset = v(0, 18)
tt.hero.skills.necromancy = CC("hero_skill")
tt.hero.skills.necromancy.xp_level_steps = {
	[1] = 1,
	[4] = 2,
	[7] = 3,
	[10] = 4
}
tt.hero.skills.necromancy.hp_max = {90, 120, 150, 180}
tt.hero.skills.black_cloud = CC("hero_skill")
tt.hero.skills.black_cloud.xp_level_steps = {
	[2] = 1,
	[5] = 2,
	[8] = 3
}
tt.hero.skills.black_cloud.xp_gain = {405, 607.5, 810}
tt.hero.skills.black_cloud.damage = {4, 6, 9}
tt.hero.skills.frog_curse = CC("hero_skill")
tt.hero.skills.frog_curse.xp_level_steps = {
	[3] = 1,
	[6] = 2,
	[9] = 3
}
tt.hero.skills.frog_curse.xp_gain = {315, 472.5, 630}
tt.hero.skills.frog_curse.health_threshold = {800, 1800, 3000}
tt.hero.skills.rain = CC("hero_skill")
tt.hero.skills.rain.xp_level_steps = {
	[3] = 1,
	[6] = 2,
	[9] = 3
}
tt.hero.skills.rain.xp_gain = {630, 945, 1260}
tt.hero.skills.rain.count = {4, 7, 10}
tt.hero.skills.blood_pool = CC("hero_skill")
tt.hero.skills.blood_pool.xp_level_steps = {
	[2] = 1,
	[5] = 2,
	[8] = 3
}
tt.hero.skills.blood_pool.xp_gain = {180, 270, 360}
tt.hero.skills.blood_pool.damage_factor = {1.25, 1.5, 1.75}
tt.hero.skills.ultimate = CC("hero_skill")
tt.hero.skills.ultimate.xp_level_steps = {
	[1] = 1,
	[4] = 2,
	[7] = 3,
	[10] = 4
}
tt.hero.skills.ultimate.xp_gain = {432, 576, 720, 864}
tt.hero.skills.ultimate.controller_name = "controller_hero_isfet_ultimate"
tt.hero.skills.ultimate.damage = {4, 6, 12, 20}
tt.hero.level_stats.armor = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
tt.hero.level_stats.hp_max = {204, 228, 252, 276, 300, 324, 348, 372, 396, 420}
tt.hero.level_stats.melee_damage_max = {7, 8, 9, 11, 13, 14, 15, 16, 18, 20}
tt.hero.level_stats.melee_damage_min = {4, 5, 6, 7, 8, 9, 10, 12, 12, 13}
tt.hero.level_stats.ranged_damage_max = {22, 26, 31, 35, 39, 44, 48, 53, 58, 62}
tt.hero.level_stats.ranged_damage_min = {12, 14, 16, 19, 21, 24, 26, 29, 31, 33}
tt.regen.cooldown = 1
tt.render.sprites[1].anchor = v(0.5, 0.28)
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].prefix = "hero_isfet"
tt.render.sprites[1].angles.walk = {"walk"}
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].offset = v(0, 20)
tt.render.sprites[2].name = "hero_isfet_shadow"
tt.render.sprites[2].z = Z_DECALS + 1
tt.melee.attacks[1] = CC("melee_attack")
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].hit_time = fts(15)
tt.melee.attacks[1].sound = "MeleeSword"
tt.melee.attacks[1].vis_bans = bor(F_FLYING, F_CLIFF)
tt.melee.attacks[1].vis_flags = F_BLOCK
tt.melee.attacks[1].xp_gain_factor = 2
tt.ranged.attacks[1] = CC("bullet_attack")
tt.ranged.attacks[1].cooldown = 1.5
tt.ranged.attacks[1].min_range = 0
tt.ranged.attacks[1].max_range = 175
tt.ranged.attacks[1].animation = "rangedAttack"
tt.ranged.attacks[1].bullet = "bolt_isfet"
tt.ranged.attacks[1].shoot_time = fts(32)
tt.ranged.attacks[1].sound_shoot = "ember_lords_mage_attack"
tt.ranged.attacks[1].bullet_start_offset = {v(-12, 44)}
tt.ranged.attacks[1].check_target_before_shot = true
tt.timed_attacks.list[1] = CC("mod_attack")
tt.timed_attacks.list[1].animation = "specialCloud"
tt.timed_attacks.list[1].cooldown = 45
tt.timed_attacks.list[1].cast_time = fts(18)
tt.timed_attacks.list[1].trigger_range = 300
tt.timed_attacks.list[1].min_targets = 2
tt.timed_attacks.list[1].entity = "aura_isfet_locust_swarm"
tt.timed_attacks.list[1].sound = "hero_isfet_blackcloud"
tt.timed_attacks.list[1].sound_delay = 0.23
tt.timed_attacks.list[1].spawn_offset = v(45, 35)
tt.timed_attacks.list[1].disabled = true
tt.timed_attacks.list[1].vis_flags = F_RANGED
tt.timed_attacks.list[1].vis_bans = F_FLYING
tt.timed_attacks.list[2] = CC("mod_attack")
tt.timed_attacks.list[2].animation = "specialFrog"
tt.timed_attacks.list[2].cooldown = 35
tt.timed_attacks.list[2].cast_time = fts(20)
tt.timed_attacks.list[2].min_range = 150
tt.timed_attacks.list[2].max_range = 330
tt.timed_attacks.list[2].projectile = "projectile_isfet_frog_curse"
tt.timed_attacks.list[2].sound = "hero_isfet_polymorph_spell"
tt.timed_attacks.list[2].disabled = true
tt.timed_attacks.list[2].vis_flags = bor(F_RANGED, F_INSTAKILL, F_EAT, F_POLYMORPH)
tt.timed_attacks.list[2].vis_bans = bor(F_FLYING, F_BOSS)
tt.timed_attacks.list[3] = CC("mod_attack")
tt.timed_attacks.list[3].animation_in = "specialFirestormIn"
tt.timed_attacks.list[3].animation_loop = "specialFirestormLoop"
tt.timed_attacks.list[3].animation_out = "specialFirestormOut"
tt.timed_attacks.list[3].cooldown = 70
tt.timed_attacks.list[3].range = 120
tt.timed_attacks.list[3].loop_duration = 1.5
tt.timed_attacks.list[3].entity = "controller_isfet_fire_ice_rain"
tt.timed_attacks.list[3].sound = "hero_isfet_fireice_cast"
tt.timed_attacks.list[3].sound_delay = 0.26
tt.timed_attacks.list[3].disabled = true
tt.timed_attacks.list[3].vis_flags = F_RANGED
tt.timed_attacks.list[3].vis_bans = F_FLYING
tt.timed_attacks.list[4] = CC("mod_attack")
tt.timed_attacks.list[4].animation = "specialBlood"
tt.timed_attacks.list[4].cooldown = 20
tt.timed_attacks.list[4].cast_time = fts(10)
tt.timed_attacks.list[4].min_range = 0
tt.timed_attacks.list[4].max_range = 175
tt.timed_attacks.list[4].crowd_range = 100
tt.timed_attacks.list[4].min_targets = 2
tt.timed_attacks.list[4].entity = "aura_isfet_blood_pool"
tt.timed_attacks.list[4].sound = "hero_mortemis_rotten"
tt.timed_attacks.list[4].sound_delay = 0.32
tt.timed_attacks.list[4].disabled = true
tt.timed_attacks.list[4].vis_flags = F_RANGED
tt.timed_attacks.list[4].vis_bans = F_FLYING
tt.ultimate = {
	ts = 0,
	cooldown = 48,
	disabled = true,
	range = 200
}
