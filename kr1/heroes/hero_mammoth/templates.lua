local E = require("entity_db")
local GR = require("grid_db")
local HU = require("hero_utils")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local bit = require("bit")
local scripts = require("scripts")
local band = bit.band
local bor = bit.bor
local bnot = bit.bnot
local fts = U.fts
local level_up_basic = HU.level_up_basic
local queue_damage = U.queue_damage
local ready_to_use_skill = HU.ready_to_use_skill
local upgrade_skill = HU.upgrade_skill
local v = V.v
local tt

local function hero_mammoth_level_up(this, store)
	local hl, ls = level_up_basic(this)

	this.melee.attacks[1].damage_min = ls.melee_damage_min[hl]
	this.melee.attacks[1].damage_max = ls.melee_damage_max[hl]

	upgrade_skill(this, "fissure", function(this, s)
		local a = this.timed_attacks.list[1]

		a.disabled = nil
		a.damage = s.damage[s.level]
		a.stun_duration = s.stun_duration[s.level]
	end)
	upgrade_skill(this, "frenzy", function(this, s)
		local a = this.timed_attacks.list[2]

		a.disabled = nil
		a.duration = s.duration[s.level]
		a.attack_cooldown = s.attack_cooldown[s.level]
	end)
	upgrade_skill(this, "whirlwind", function(this, s)
		local a = this.timed_attacks.list[3]

		a.disabled = nil
		a.hit_count = s.hit_count[s.level]
		a.damage_bonus = s.damage_bonus[s.level]
	end)
	upgrade_skill(this, "legacy", function(this, s)
		local effect = E:get_template("aura_mammoth_legacy")

		effect.damage = s.damage[s.level]
		effect.slow_factor = s.slow_factor[s.level]
	end)

	upgrade_skill(this, "ultimate", function(this, s)
		local controller = E:get_template(s.controller_name)

		controller.damage = s.damage
		this.ultimate.cooldown = s.cooldown[s.level]
		this.ultimate.disabled = nil
	end)

end

local function hero_mammoth_on_damage(this, store, damage)
	local damage_type = damage.damage_type or 0
	local bypasses_frenzy = band(damage_type, bor(DAMAGE_INSTAKILL, DAMAGE_EAT)) ~= 0
	local frenzy = this.timed_attacks.list[2]
	local predicted_damage = damage.value and U.predict_damage(this, damage) or 0

	if frenzy and not frenzy.disabled and not bypasses_frenzy and store.tick_ts - (frenzy.ts or 0) >= frenzy.cooldown and predicted_damage >= this.health.hp then
		damage.value = math.max(0, this.health.hp - 1)
		this.mammoth_frenzy_pending = true
	end

	return true
end

local function mammoth_ultimate_can_fire(this, x, y)
	return GR:cell_is_only(x, y, bor(TERRAIN_LAND, TERRAIN_ICE)) and P:valid_node_nearby(x, y, nil, NF_RALLY)
end

local function hero_mammoth_update(this, store)
	local h = this.health
	local fissure = this.timed_attacks.list[1]
	local frenzy = this.timed_attacks.list[2]
	local whirlwind = this.timed_attacks.list[3]
	local whirlwind_hits = 0
	local brk, sta

	local lone_wolf_fx = E:create_entity(this.mammoth_lone_wolf.controller)

	lone_wolf_fx.source_id = this.id
	lone_wolf_fx.pos = V.vclone(this.pos)
	simulation:queue_insert_entity(lone_wolf_fx)

	this.mammoth_frenzy_active = false
	this.mammoth_frenzy_pending = false
	this.mammoth_base_attack_cooldown = this.melee.attacks[1].cooldown
	this.health_bar.hidden = false
	this.melee.attacks[1].ts = store.tick_ts
	fissure.ts = store.tick_ts
	frenzy.ts = store.tick_ts
	whirlwind.ts = store.tick_ts
	U.animation_start(this, "idle", nil, store.tick_ts, true)

	while true do
		if h.dead then
			SU.y_hero_death_and_respawn(store, this)
			fissure.ts = store.tick_ts
			frenzy.ts = store.tick_ts
			whirlwind_hits = 0
		end

		if this.unit.is_stunned then
			SU.soldier_idle(store, this)
		else
			if SU.hero_level_up(store, this) then
				S:queue("HeroLevelUp")
				U.y_animation_play(this, "levelUp", nil, store.tick_ts, 1)
			end

			if this.nav_rally.new then
				SU.y_hero_new_rally(store, this)
				goto label_mammoth_end
			end

			if ready_to_use_skill(this.ultimate, store, this.unit.cooldown_factor) then
				local target = HU.find_target_at_critical_moment(this, 250, F_RANGED, bor(F_FLYING, F_CLIFF), nil, nil, true)

				if target and mammoth_ultimate_can_fire(this, target.pos.x, target.pos.y) then
					HU.apply_ultimate(this, store, target.pos, nil)
				else
					this.ultimate.ts = this.ultimate.ts + 0.1
				end
			end

			if ready_to_use_skill(frenzy, store, this.unit.cooldown_factor) and not this.mammoth_frenzy_active and (this.mammoth_frenzy_pending or h.hp / h.hp_max < frenzy.health_threshold) then
				frenzy.ts = store.tick_ts
				this.mammoth_frenzy_pending = false
				this.mammoth_frenzy_active = true
				this.melee.attacks[1].cooldown = frenzy.attack_cooldown
				SU.hero_gain_xp_from_skill(this, this.hero.skills.frenzy)
				S:queue(frenzy.sound, {
					delay = frenzy.sound_delay
				})

				local controller = E:create_entity(frenzy.controller)

				controller.source_id = this.id
				controller.duration = frenzy.duration
				controller.base_attack_cooldown = this.mammoth_base_attack_cooldown
				controller.pos = V.vclone(this.pos)
				controller.added_immunity = band(controller.immunity, bnot(h.immune_to))
				h.immune_to = bor(h.immune_to, controller.immunity)
				simulation:queue_insert_entity(controller)
				U.y_animation_play(this, frenzy.animation, nil, store.tick_ts, 1)
				goto label_mammoth_end
			end

			if ready_to_use_skill(fissure, store, this.unit.cooldown_factor) then
				local enemies = U.find_enemies_in_range(store, this.pos, fissure.min_range, fissure.max_range, fissure.vis_flags, fissure.vis_bans)
				local target = this.soldier.target_id and store.entities[this.soldier.target_id]

				if target and (not target.enemy or not target.enemy.blockers or not target.health or target.health.dead or not table.keyforobject(target.enemy.blockers, this.id)) then
					target = nil
				end

				if not target and enemies then
					for _, enemy in ipairs(enemies) do
						if table.keyforobject(enemy.enemy.blockers, this.id) then
							target = enemy
							break
						end
					end
				end

				if target then
					if SU.soldier_move_to_slot_step(store, this, target) then
						goto label_mammoth_end
					end

					fissure.ts = store.tick_ts
					SU.hero_gain_xp_from_skill(this, this.hero.skills.fissure)
					S:queue(fissure.sound, {
						delay = fissure.sound_delay
					})

					local flip = target.pos.x < this.pos.x

					U.animation_start(this, fissure.animation, flip, store.tick_ts, false)

					if not SU.y_hero_wait(store, this, fissure.cast_time) then
						local fx = E:create_entity(fissure.fx)

						fx.pos = V.vclone(this.pos)

						for _, sprite in pairs(fx.render.sprites) do
							sprite.flip_x = flip
						end

						simulation:queue_insert_entity(fx)

						local hit_fx = E:create_entity(fissure.hit_fx)

						hit_fx.pos = V.vclone(target.pos)
						simulation:queue_insert_entity(hit_fx)

						queue_damage(store, E.assign_damage(fissure.damage_type, math.floor(fissure.damage * this.unit.damage_factor), this.id, target.id))

						local stun = E:create_entity(fissure.stun_mod)

						stun.modifier.source_id = this.id
						stun.modifier.target_id = target.id
						stun.modifier.duration = fissure.stun_duration
						simulation:queue_insert_entity(stun)

						local feared = U.find_enemies_in_range(store, this.pos, 0, fissure.fear_range, fissure.vis_flags, fissure.vis_bans)

						if feared then
							for _, enemy in pairs(feared) do
								if enemy.id ~= target.id then
									if SU.is_valid_scare_target(enemy) then
										SU.scare_enemy(enemy, {
											duration = fissure.fear_duration
										})
									end

									local mod = E:create_entity(fissure.fear_mod)

									mod.modifier.source_id = this.id
									mod.modifier.target_id = enemy.id
									mod.modifier.level = this.hero.skills.fissure.level
									simulation:queue_insert_entity(mod)
								end
							end
						end

						SU.y_hero_animation_wait(this)
					end

					goto label_mammoth_end
				end
			end

			if ready_to_use_skill(whirlwind, store, this.unit.cooldown_factor) and whirlwind_hits >= whirlwind.hit_count then
				local targets = U.find_enemies_in_range(store, this.pos, 0, whirlwind.range, whirlwind.vis_flags, whirlwind.vis_bans)

				if targets then
					whirlwind_hits = 0
					S:queue(whirlwind.sound, {
						delay = whirlwind.sound_delay
					})
					U.animation_start(this, whirlwind.animation, nil, store.tick_ts, false)

					if not SU.y_hero_wait(store, this, whirlwind.cast_time) then
						local bonus = whirlwind.damage_bonus
						local damage_min = (this.melee.attacks[1].damage_min + bonus + this.unit.damage_buff) * this.unit.damage_factor
						local damage_max = (this.melee.attacks[1].damage_max + bonus + this.unit.damage_buff) * this.unit.damage_factor

						for _, target in ipairs(targets) do
							local d = E.assign_damage(whirlwind.damage_type, math.random(damage_min, damage_max), this.id, target.id)
							d.xp_dest_id = this.id
							d.xp_gain_factor = this.melee.attacks[1].xp_gain_factor
							queue_damage(store, d)

							local fx = E:create_entity(whirlwind.hit_fx)

							fx.pos = V.vclone(target.pos)
							simulation:queue_insert_entity(fx)
						end

						SU.y_hero_animation_wait(this)
					end

					goto label_mammoth_end
				end
			end

			brk, sta = SU.y_soldier_melee_block_and_attacks(store, this)

			if not brk and sta == A_DONE and not whirlwind.disabled then
				whirlwind_hits = whirlwind_hits + 1
			end

			if not brk and sta == A_NO_TARGET then
				if not SU.soldier_go_back_step(store, this) then
					SU.soldier_idle(store, this)
					SU.soldier_regen(store, this)
				end
			end
		end

		::label_mammoth_end::
		coroutine.yield()
	end
end

local function controller_mammoth_lone_wolf_update(this, store)
	local source = store.entities[this.source_id]
	local active = false
	local last_check = -math.huge

	while true do
		source = store.entities[this.source_id]

		if not source then
			simulation:queue_remove_entity(this)
			return
		end

		local cfg = source.mammoth_lone_wolf

		if store.tick_ts - last_check >= cfg.check_time then
			last_check = store.tick_ts

			local nearby = false
			local range_sq = cfg.range * cfg.range

			for _, entity in pairs(store.soldiers) do
				if entity.id ~= source.id and entity.health and not entity.health.dead then
					local dx = entity.pos.x - source.pos.x
					local dy = entity.pos.y - source.pos.y

					if dx * dx + dy * dy <= range_sq then
						nearby = true
						break
					end
				end
			end

			local next_active = not source.health.dead and not nearby

			if next_active ~= active then
				if next_active then
					SU.insert_received_damage_factor_by_factor(source, 1 - cfg.damage_reduction)
					SU.insert_unit_damage_factor_by_factor(source, cfg.damage_factor)
				else
					SU.remove_received_damage_factor_by_factor(source, 1 - cfg.damage_reduction)
					SU.remove_unit_damage_factor_by_factor(source, cfg.damage_factor)
				end

				active = next_active
			end
		end

		this.pos.x, this.pos.y = source.pos.x, source.pos.y
		this.render.sprites[1].hidden = source.health.dead or not active
		coroutine.yield()
	end
end

local function controller_mammoth_frenzy_update(this, store)
	local start_ts = store.tick_ts
	local running = false
	local source = store.entities[this.source_id]

	if source then
		source.health.immune_to = bor(source.health.immune_to, this.immunity)
	end

	U.animation_start(this, "start", nil, store.tick_ts, false)

	while store.tick_ts - start_ts < this.duration do
		source = store.entities[this.source_id]

		if not source or source.health.dead then
			break
		end

		this.pos.x, this.pos.y = source.pos.x, source.pos.y
		this.render.sprites[1].flip_x = source.render.sprites[1].flip_x

		if not running and store.tick_ts - start_ts >= 0.25 then
			running = true
			U.animation_start(this, "run", nil, store.tick_ts, true)
		end

		coroutine.yield()
	end

	source = store.entities[this.source_id]

	if source then
		source.health.immune_to = band(source.health.immune_to, bnot(this.added_immunity))
		source.mammoth_frenzy_active = false
		source.melee.attacks[1].cooldown = this.base_attack_cooldown
	end

	S:queue(this.sound_off)
	U.animation_start(this, "end", nil, store.tick_ts, false)
	U.y_wait(store, 0.3)
	simulation:queue_remove_entity(this)
end

local function mammoth_timed_fx_update(this, store)
	for i, sprite in ipairs(this.render.sprites) do
		U.animation_start(this, sprite.name, sprite.flip_x, store.tick_ts, sprite.loop, i)
	end

	U.y_wait(store, this.duration)
	simulation:queue_remove_entity(this)
end

local function fx_mammoth_fissure_update(this, store)
	U.animation_start(this, "start", nil, store.tick_ts, false, 1)
	U.animation_start(this, "run", nil, store.tick_ts, false, 2)
	U.animation_start(this, "run", nil, store.tick_ts, false, 3)
	U.y_wait(store, 0.2)
	U.animation_start(this, "run", nil, store.tick_ts, true, 1)
	U.y_wait(store, math.max(0, this.duration - 0.4))
	U.animation_start(this, "end", nil, store.tick_ts, false, 1)
	U.y_wait(store, 0.2)
	simulation:queue_remove_entity(this)
end

local function aura_mammoth_legacy_update(this, store)
	S:queue(this.sound)

	for i = 1, #this.render.sprites do
		U.animation_start(this, "start", nil, store.tick_ts, false, i)
	end

	U.y_wait(store, 0.25)

	for i = 1, #this.render.sprites do
		U.animation_start(this, "run", nil, store.tick_ts, true, i)
	end

	local next_tick = store.tick_ts
	local end_ts = store.tick_ts + this.duration

	while store.tick_ts < end_ts do
		if store.tick_ts >= next_tick then
			next_tick = next_tick + this.tick_time

			local targets = U.find_enemies_in_range(store, this.pos, 0, this.range, bor(F_AREA, F_BLOCK), bor(F_FLYING, F_CLIFF))

			if targets then
				for _, target in pairs(targets) do
					queue_damage(store, E.assign_damage(this.damage_type, this.damage, this.source_id, target.id))

					local mod = E:create_entity(this.slow_mod)

					mod.modifier.source_id = this.source_id
					mod.modifier.target_id = target.id
					mod.slow.factor = this.slow_factor
					simulation:queue_insert_entity(mod)
				end
			end
		end

		coroutine.yield()
	end

	for i = 1, #this.render.sprites do
		U.animation_start(this, "end", nil, store.tick_ts, false, i)
	end

	U.y_wait(store, 0.3)
	simulation:queue_remove_entity(this)
end

local function aura_mammoth_burial_update(this, store)
	local last_ts = store.tick_ts - this.aura.cycle_time

	while true do
		local source = store.entities[this.aura.source_id]

		if not source then
			simulation:queue_remove_entity(this)
			return
		end

		if not source.health.dead and store.tick_ts - last_ts >= this.aura.cycle_time then
			last_ts = store.tick_ts

			local skill = source.hero.skills.legacy

			if skill.level > 0 then
				local dead_enemies = U.find_enemies_in_range_filter_override(source.pos, this.aura.radius, function(v)
					return v.health.dead and not v.mammoth_burial_done and band(v.vis.bans, F_SKELETON) == 0 and band(v.health.last_damage_types, DAMAGE_EAT) == 0 and band(v.vis.flags, F_FLYING) == 0
				end)

				for _, dead in ipairs(dead_enemies) do
					dead.mammoth_burial_done = true

					if math.random() < this.chance then
						local legacy = E:create_entity(this.legacy_entity)

						legacy.pos = V.vclone(dead.pos)
						legacy.source_id = source.id
						simulation:queue_insert_entity(legacy)
						SU.hero_gain_xp_from_skill(source, source.hero.skills.legacy)
					end
				end
			end
		end

		coroutine.yield()
	end
end

local function controller_hero_mammoth_ultimate_update(this, store)
	local nodes = P:nearest_nodes(this.pos.x, this.pos.y, nil, nil, true, NF_RALLY)

	if #nodes < 1 then
		simulation:queue_remove_entity(this)
		return
	end

	local pi = nodes[1][1]
	local spi = 1
	local ni = P:get_end_node(pi)
	local start_ni = P:get_start_node(pi)
	local damage_value = this.damage[this.level] * this.damage_factor
	local last_hit_ts = {}

	S:queue(this.sound)

	while ni >= start_ni do
		local wave_pos = P:node_pos(pi, spi, ni)

		if not wave_pos then
			break
		end

		local fx = E:create_entity(this.wave_fx)

		fx.pos = V.vclone(wave_pos)
		simulation:queue_insert_entity(fx)

		local targets = U.find_enemies_in_range_filter_off(wave_pos, this.radius, this.damage_flags, this.damage_bans)

		if targets then
			for _, target in ipairs(targets) do
				if not last_hit_ts[target.id] or store.tick_ts - last_hit_ts[target.id] >= this.hit_interval then
					last_hit_ts[target.id] = store.tick_ts

					queue_damage(store, E.assign_damage(this.damage_type, damage_value, this.id, target.id))

					local stun = E:create_entity(this.stun_mod)

					stun.modifier.source_id = this.id
					stun.modifier.target_id = target.id
					stun.modifier.duration = this.stun_duration
					simulation:queue_insert_entity(stun)
				end
			end
		end

		local next_step_ts = store.tick_ts + this.step_delay

		while store.tick_ts < next_step_ts do
			coroutine.yield()
		end

		ni = ni - this.step_distance
	end

	simulation:queue_remove_entity(this)
end

tt = RT("controller_mammoth_lone_wolf", "decal_scripted")
tt.main_script.update = controller_mammoth_lone_wolf_update
tt.render.sprites[1].anchor = v(0.5, 0.5)
tt.render.sprites[1].exo = true
tt.render.sprites[1].loop = true
tt.render.sprites[1].name = "run"
tt.render.sprites[1].prefix = "hero_mammoth_lone_wolf_decal"
tt.render.sprites[1].z = Z_DECALS + 1

tt = RT("controller_mammoth_frenzy", "decal_scripted")
tt.main_script.update = controller_mammoth_frenzy_update
tt.render.sprites[1].anchor = v(0.5, 0.12)
tt.render.sprites[1].exo = true
tt.render.sprites[1].loop = false
tt.render.sprites[1].name = "start"
tt.render.sprites[1].prefix = "hero_mammoth_frency_fire"
tt.render.sprites[1].z = Z_DECALS + 1
tt.immunity = DAMAGE_BASE_TYPES
tt.sound_off = "hero_mammoth_combat_frenzy_off"

tt = RT("fx_mammoth_fissure", "decal_scripted")
tt.main_script.update = fx_mammoth_fissure_update
tt.duration = 1.2
tt.render.sprites[1].anchor = v(0.5, 0.5)
tt.render.sprites[1].exo = true
tt.render.sprites[1].loop = false
tt.render.sprites[1].name = "start"
tt.render.sprites[1].prefix = "hero_mammoth_ancestral_decal"
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].anchor = v(0.5, 0.5)
tt.render.sprites[2].exo = true
tt.render.sprites[2].loop = false
tt.render.sprites[2].name = "run"
tt.render.sprites[2].prefix = "hero_mammoth_ancestral_back"
tt.render.sprites[3] = CC("sprite")
tt.render.sprites[3].anchor = v(0.5, 0.5)
tt.render.sprites[3].exo = true
tt.render.sprites[3].loop = false
tt.render.sprites[3].name = "run"
tt.render.sprites[3].prefix = "hero_mammoth_ancestral_front"

tt = RT("fx_mammoth_fissure_hit", "decal_scripted")
tt.main_script.update = mammoth_timed_fx_update
tt.duration = 0.8
tt.render.sprites[1].anchor = v(0.5, 0.5)
tt.render.sprites[1].exo = true
tt.render.sprites[1].loop = false
tt.render.sprites[1].name = "run"
tt.render.sprites[1].prefix = "hero_mammoth_ancestral_hit"

tt = RT("fx_mammoth_whirlwind_hit", "decal_scripted")
tt.main_script.update = mammoth_timed_fx_update
tt.duration = 0.6
tt.render.sprites[1].anchor = v(0.5, 0.5)
tt.render.sprites[1].exo = true
tt.render.sprites[1].loop = false
tt.render.sprites[1].name = "run"
tt.render.sprites[1].prefix = "hero_mammoth_whirlwind_hit"

tt = RT("mod_mammoth_fissure_stun", "mod_stun")

tt = RT("mod_mammoth_fissure_fear", "modifier")
AC(tt, "render")
tt.modifier.duration = 1.5
tt.main_script.insert = scripts.mod_track_target.insert
tt.main_script.update = scripts.mod_track_target.update
tt.render.sprites[1].anchor = v(0.5, 0.5)
tt.render.sprites[1].exo = true
tt.render.sprites[1].loop = false
tt.render.sprites[1].name = "run"
tt.render.sprites[1].prefix = "hero_mammoth_ancestral_force_fear"

tt = RT("aura_mammoth_legacy", "decal_scripted")
tt.main_script.update = aura_mammoth_legacy_update
tt.slow_mod = "mod_mammoth_legacy_slow"
tt.sound = "hero_mammoth_legacy"
tt.damage = 15
tt.damage_type = DAMAGE_PHYSICAL
tt.range = 60
tt.slow_factor = 0.7
tt.tick_time = 0.5
tt.duration = 2

local mammoth_legacy_exos = {"hero_mammoth_legacy_floor", "hero_mammoth_legacy_back_1", "hero_mammoth_legacy_back_2", "hero_mammoth_legacy_middle", "hero_mammoth_legacy_front"}

for i, prefix in ipairs(mammoth_legacy_exos) do
	tt.render.sprites[i] = tt.render.sprites[i] or CC("sprite")
	tt.render.sprites[i].anchor = v(0.5, 0.5)
	tt.render.sprites[i].exo = true
	tt.render.sprites[i].loop = false
	tt.render.sprites[i].name = "start"
	tt.render.sprites[i].prefix = prefix
end

tt = RT("aura_mammoth_burial", "aura")
tt.chance = 0.2
tt.legacy_entity = "aura_mammoth_legacy"
tt.aura.cycle_time = 0.1
tt.aura.duration = -1
tt.aura.radius = 150
tt.main_script.update = aura_mammoth_burial_update

tt = RT("mod_mammoth_legacy_slow", "mod_slow")
tt.modifier.duration = 0.65

tt = RT("controller_hero_mammoth_ultimate")
AC(tt, "pos", "main_script")
tt.can_fire_fn = mammoth_ultimate_can_fire
tt.main_script.update = controller_hero_mammoth_ultimate_update
tt.cooldown = 50
tt.damage = {20, 40, 60, 80}
tt.damage_bans = bor(F_FLYING, F_CLIFF)
tt.damage_flags = bor(F_AREA, F_BLOCK)
tt.damage_type = DAMAGE_PHYSICAL
tt.hit_interval = 0.5
tt.radius = 55
tt.sound = "hero_mammoth_primal_terror"
tt.step_delay = 0.2
tt.step_distance = 8
tt.stun_duration = 3
tt.stun_mod = "mod_mammoth_ultimate_stun"
tt.wave_fx = "fx_mammoth_ultimate_wave"

tt = RT("mod_mammoth_ultimate_stun", "mod_stun")
tt.modifier.duration = 3

tt = RT("fx_mammoth_ultimate_wave", "decal_scripted")
tt.main_script.update = mammoth_timed_fx_update
tt.duration = 1.1
tt.render.sprites[1].anchor = v(0.5, 0.5)
tt.render.sprites[1].exo = true
tt.render.sprites[1].loop = false
tt.render.sprites[1].name = "run"
tt.render.sprites[1].prefix = "hero_mammoth_ultimate_back"
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -1
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].anchor = v(0.5, 0.5)
tt.render.sprites[2].exo = true
tt.render.sprites[2].loop = false
tt.render.sprites[2].name = "run"
tt.render.sprites[2].prefix = "hero_mammoth_ultimate_front"
tt.render.sprites[2].z = Z_OBJECTS
tt.render.sprites[2].sort_y_offset = 1

tt = RT("hero_mammoth", "hero")
AC(tt, "melee", "timed_attacks", "auras")
tt.melee.range = 65
tt.health_bar.offset = v(0, 60)
tt.health.dead_lifetime = 15
tt.health.on_damage = hero_mammoth_on_damage
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.hero.tombstone_show_time = fts(90)
tt.main_script.update = hero_mammoth_update
tt.hero.fn_level_up = hero_mammoth_level_up
tt.info.portrait = "kr4_info_portraits_heroes_0016"
tt.info.hero_portrait = "kr4_hero_portraits_0015"
tt.motion.max_speed = 1.8 * FPS
tt.soldier.melee_slot_offset = v(5, 0)
tt.sound_events.change_rally_point = "group_hero_mammoth_taunt"
tt.sound_events.death = "hero_mammoth_taunt_death"
tt.sound_events.hero_room_select = "group_hero_mammoth_taunt"
tt.sound_events.insert = "group_hero_mammoth_taunt"
tt.sound_events.respawn = "HeroLevelUp"
tt.unit.marker_offset = v(0, 0)
tt.unit.hit_offset = v(0, 15)
tt.unit.mod_offset = v(0, 18)
tt.render.sprites[1].anchor = v(0.5, 0.12)
tt.render.sprites[1].prefix = "hero_mammoth"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].exo = true
tt.mammoth_lone_wolf = {
	range = 90,
	damage_reduction = 0.25,
	damage_factor = 1.3,
	check_time = 0.15,
	controller = "controller_mammoth_lone_wolf"
}
tt.auras.list[1] = CC("aura_attack")
tt.auras.list[1].name = "aura_mammoth_burial"
tt.auras.list[1].cooldown = 0
tt.hero.skills.fissure = CC("hero_skill")
tt.hero.skills.fissure.damage = {160, 240, 320}
tt.hero.skills.fissure.stun_duration = {1, 1.5, 2}
tt.hero.skills.fissure.xp_gain = {50, 100, 150}
tt.hero.skills.fissure.xp_level_steps = {
	[2] = 1,
	[5] = 2,
	[8] = 3
}
tt.hero.skills.frenzy = CC("hero_skill")
tt.hero.skills.frenzy.duration = {6, 7, 8}
tt.hero.skills.frenzy.attack_cooldown = {0.88, 0.81, 0.75}
tt.hero.skills.frenzy.xp_level_steps = {
	[3] = 1,
	[6] = 2,
	[9] = 3
}
tt.hero.skills.whirlwind = CC("hero_skill")
tt.hero.skills.whirlwind.hit_count = {5, 4, 3}
tt.hero.skills.whirlwind.damage_bonus = {35, 55, 75}
tt.hero.skills.whirlwind.xp_level_steps = {
	[1] = 1,
	[4] = 2,
	[7] = 3
}
tt.hero.skills.legacy = CC("hero_skill")
tt.hero.skills.legacy.damage = {15, 20, 25}
tt.hero.skills.legacy.slow_factor = {0.7, 0.65, 0.6}
tt.hero.skills.legacy.xp_gain = {20, 40, 60}
tt.hero.skills.legacy.xp_level_steps = {
	[1] = 1,
	[4] = 2,
	[7] = 3
}
tt.hero.skills.ultimate = CC("hero_skill")
tt.hero.skills.ultimate.controller_name = "controller_hero_mammoth_ultimate"
tt.hero.skills.ultimate.cooldown = {40, 40, 40, 40}
tt.hero.skills.ultimate.damage = {20, 40, 60, 80}
tt.hero.skills.ultimate.xp_gain = {100, 200, 300, 400}
tt.hero.skills.ultimate.xp_level_steps = {
	[1] = 1,
	[4] = 2,
	[7] = 3,
	[10] = 4
}
tt.hero.level_stats.armor = {0.06, 0.08, 0.1, 0.12, 0.14, 0.16, 0.18, 0.2, 0.22, 0.24}
tt.hero.level_stats.hp_max = {312, 360, 408, 456, 504, 552, 600, 648, 696, 744}
tt.hero.level_stats.melee_damage_max = {25, 30, 33, 38, 41, 46, 49, 54, 57, 62}
tt.hero.level_stats.melee_damage_min = {17, 19, 22, 25, 28, 30, 33, 36, 39, 41}
tt.regen.cooldown = 1
tt.melee.attacks[1] = CC("melee_attack")
tt.melee.attacks[1].animation = "melee"
tt.melee.attacks[1].basic_attack = true
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_max = 25
tt.melee.attacks[1].damage_min = 17
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].hit_time = fts(14)
tt.melee.attacks[1].sound = "MeleeSword"
tt.melee.attacks[1].vis_bans = bor(F_FLYING, F_CLIFF)
tt.melee.attacks[1].vis_flags = F_BLOCK
tt.melee.attacks[1].xp_gain_factor = 1
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].animation = "ancestralForce"
tt.timed_attacks.list[1].cast_time = 0.3
tt.timed_attacks.list[1].cooldown = 25
tt.timed_attacks.list[1].damage_type = DAMAGE_RUDE
tt.timed_attacks.list[1].disabled = true
tt.timed_attacks.list[1].fx = "fx_mammoth_fissure"
tt.timed_attacks.list[1].hit_fx = "fx_mammoth_fissure_hit"
tt.timed_attacks.list[1].max_range = 65
tt.timed_attacks.list[1].min_range = 0
tt.timed_attacks.list[1].fear_mod = "mod_mammoth_fissure_fear"
tt.timed_attacks.list[1].fear_range = 60
tt.timed_attacks.list[1].fear_duration = 1.5
tt.timed_attacks.list[1].sound = "hero_mammoth_ancestral_force_impact"
tt.timed_attacks.list[1].sound_delay = 0.3
tt.timed_attacks.list[1].stun_mod = "mod_mammoth_fissure_stun"
tt.timed_attacks.list[1].vis_bans = bor(F_FLYING, F_CLIFF)
tt.timed_attacks.list[1].vis_flags = bor(F_AREA, F_BLOCK)
tt.timed_attacks.list[2] = CC("custom_attack")
tt.timed_attacks.list[2].animation = "combatFrenzy"
tt.timed_attacks.list[2].cooldown = 40
tt.timed_attacks.list[2].disabled = true
tt.timed_attacks.list[2].health_threshold = 0.2
tt.timed_attacks.list[2].controller = "controller_mammoth_frenzy"
tt.timed_attacks.list[2].sound = "hero_mammoth_combat_frenzy_on"
tt.timed_attacks.list[2].sound_delay = 0.2666
tt.timed_attacks.list[3] = CC("custom_attack")
tt.timed_attacks.list[3].animation = "whirlWind"
tt.timed_attacks.list[3].cast_time = 0.4
tt.timed_attacks.list[3].cooldown = 0
tt.timed_attacks.list[3].damage_type = DAMAGE_PHYSICAL
tt.timed_attacks.list[3].disabled = true
tt.timed_attacks.list[3].hit_fx = "fx_mammoth_whirlwind_hit"
tt.timed_attacks.list[3].range = 65
tt.timed_attacks.list[3].sound = "hero_mammoth_whirlwind"
tt.timed_attacks.list[3].sound_delay = 0.3666
tt.timed_attacks.list[3].vis_bans = bor(F_FLYING, F_CLIFF)
tt.timed_attacks.list[3].vis_flags = bor(F_AREA, F_BLOCK)
tt.ultimate = {
	ts = 0,
	cooldown = 40,
	disabled = true
}
tt.vis.bans = bor(tt.vis.bans, F_EAT, F_NET)
