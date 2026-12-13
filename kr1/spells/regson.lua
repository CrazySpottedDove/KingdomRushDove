local M = {}

M.name = "regson"
M.i18n = "POWER_REGSON"
M.control = "power_regson_control"
M.button_icon = "in_game_icon_power_regson"
M.pointer_icon = "pointer_power_regson"
M.portrait = "power_portraits_big_regson"
M.name_style = {
	font_name = "h",
	font_size = 30,
	color = {222, 179, 255, 255},
	shaders = {"p_outline", "p_glow"},
	shader_args = {{
		thickness = 3,
		outline_color = {0.17, 0.04, 0.24, 1}
	}, {
		thickness = 2,
		glow_color = {0.65, 0.27, 0.92, 0.7}
	}},
	shader_margin = 16
}
M.resources = {
	game = {
		required_textures = {"go_power_regson"},
		plugin_required_textures = {},
		required_sounds = {"spell_regson"},
		plugin_required_sounds = {},
		required_exoskeletons = {"animations_regsonDef", "animations_regson_areastunDef", "animations_regson_cutsDef", "animations_regson_hitDef", "animations_regson_slowDef"},
		plugin_required_exoskeletons = {}
	}
}

function M.register_templates(E)
	local V = require("lib.klua.vector")
	local U = require("utils")
	local SU = require("script_utils")
	local S = require("sound_db")
	local GR = require("grid_db")
	local P = require("path_db")
	local game_gui = require("game_gui")
	local scripts = require("game_scripts")
	local signal = require("lib.hump.signal")
	local bit = require("bit")
	local band, bor = bit.band, bit.bor
	local casts, recast = 0, false

	local function fts(frames)
		return frames / FPS
	end

	local function pick(targets, origin, radius, use_body, by_hp)
		local best, best_hp, best_d

		for _, e in pairs(targets) do
			local p = e.pos

			if use_body then
				local ho = e.unit.hit_offset

				p = V.v(p.x + ho.x, p.y + ho.y)
			end

			if U.is_inside_ellipse(p, origin, radius) then
				local hp = e.health.hp_max
				local d = V.dist2(p.x, p.y, origin.x, origin.y)
				local better

				if not best then
					better = true
				elseif by_hp and hp ~= best_hp then
					better = best_hp < hp
				else
					better = d < best_d
				end

				if better then
					best, best_hp, best_d = e, hp, d
				end
			end
		end

		return best
	end

	local function fx_at_hit(store, fx_t, e)
		local ho = e.unit.hit_offset
		local fx = E:create_entity(fx_t)

		fx.pos = V.v(e.pos.x + ho.x, e.pos.y + ho.y)

		if fx.anim_variants then
			fx.render.sprites[1].name = table.random(fx.anim_variants)
		end

		fx.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(fx)
	end

	local function leave(this)
		local button = game_gui.power_3
		if button.mode == "cooldown" then
			if this._refresh_cooldown then
				button:set_mode("ready")
			elseif this._cooldown_reduction then
				button:early_wave_bonus(this._cooldown_reduction)
			end
		end
		simulation:queue_remove_entity(this)
	end

	local tt = E:register_t(M.control, "power_control_custom")
	tt.cooldown = 50
	tt.target_radius = 80
	tt.prioritize_hp = true
	tt.sound_taunt = "PowersDeadlySentenceTauntSummon"
	tt.sound_taunt_lvl6 = "PowersDeadlySentenceTauntSummonLvl6"
	tt.sound_taunt_recast = "PowersDeadlySentenceTauntRecast"
	tt.user_selection.can_select_point_fn = function(this, x, y)
		return GR:cell_is(x, y, bor(TERRAIN_LAND, TERRAIN_ICE)) and not GR:cell_is(x, y, TERRAIN_NOWALK) and P:valid_node_nearby(x, y, nil, NF_RALLY)
	end
	tt.main_script.insert = function(this, store)
		local targets = U.find_enemies_in_range(store, this.pos, 0, this.target_radius + 100, F_RANGED, 0, function(e)
			return e.ui and e.ui.can_click and not e.health.ignore_damage and not U.has_modifier_types(store, e, MOD_TYPE_TELEPORT)
		end)
		local target
		if targets then
			target = pick(targets, this.pos, this.target_radius, false, this.prioritize_hp) or pick(targets, this.pos, this.target_radius, true, this.prioritize_hp)
		end

		local e = E:create_entity("decal_power_regson")

		e._click = V.vclone(this.pos)

		if target then
			if recast then
				recast = false

				S:queue(this.sound_taunt_recast)
			elseif this.refresh_every then
				S:queue(this.sound_taunt_lvl6)
			else
				S:queue(this.sound_taunt)
			end

			e.pos = V.vclone(target.pos)
			e._target_id = target.id

			if this.refresh_every then
				casts = casts + 1
				e._refresh_cooldown = casts % this.refresh_every == 0
				recast = e._refresh_cooldown
			end
		else
			e.pos = V.vclone(this.pos)
			e._refresh_cooldown = true
		end

		simulation:queue_insert_entity(e)
		return true
	end
	tt.main_script.update = function(this, store)
		coroutine.yield()
		simulation:queue_remove_entity(this)
	end
	E:set_template("user_power_3", tt)

	tt = E:register_t("decal_power_regson", "decal_scripted")
	tt.render.sprites[1].prefix = "animations_regsonDef"
	tt.render.sprites[1].name = "idle"
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].z = Z_OBJECTS
	tt.render.sprites[1].hidden = true
	tt.render.sprites[1].sort_y_offset = -10
	tt.instakill_hp_max = 2000
	tt.hp_max_damage_factor = 0.25
	tt.boss_hp_max_damage_factor = 0.05
	tt.anim_summon = "summon_lvl1"
	tt.anim_instakill = "instakill_lvl1"
	tt.anim_air = "air_in_lvl1"
	tt.anim_spin = "spin"
	tt.anim_frustration = "frustracion_lvl1"
	tt.anim_exit = "dash_in_lvl_1"
	tt.summon_durations = {
		summon_lvl1 = fts(22),
		summon_lvl2 = fts(23)
	}
	tt.hit_times = {
		instakill_lvl1 = fts(20),
		instakill_lvl2 = fts(34),
		instakill_lvl3 = fts(54),
		air_in_lvl1 = fts(28),
		air_in_lvl2 = fts(28)
	}
	tt.strike_times = {
		instakill_lvl1 = {fts(6), fts(12)},
		instakill_lvl2 = {fts(10), fts(20), fts(32)},
		instakill_lvl3 = {fts(8), fts(16), fts(24), fts(30), fts(38)},
		air_in_lvl1 = {fts(4), fts(14), fts(20), fts(26)},
		air_in_lvl2 = {fts(4), fts(14), fts(20), fts(26)}
	}
	tt.strike_fx = {
		air_in_lvl1 = "fx_power_regson_cut",
		instakill_lvl1 = "fx_power_regson_hit",
		air_in_lvl2 = "fx_power_regson_cut",
		instakill_lvl2 = "fx_power_regson_cut"
	}
	tt.strike_offsets = {
		air_in_lvl1 = 18,
		air_in_lvl2 = 18,
		instakill_lvl3 = 27,
		instakill_lvl2 = 27,
		instakill_lvl1 = 35
	}
	tt.exit_distance = 95
	tt.lock_mod_t = "mod_power_regson_lock"
	tt.hold_mod_t = "mod_power_regson_hold"
	tt.hit_fx_t = "fx_power_regson_hit"
	tt.cut_fx_t = "fx_power_regson_cut"
	tt.stun_fx_t = "fx_power_regson_areastun"
	tt.stun_radius = 80
	tt.stun_time = fts(8)
	tt.spin_active = false
	tt.spin_turns = {{
		start = fts(2),
		duration = fts(9)
	}, {
		start = fts(12),
		duration = fts(8)
	}}
	tt.spin_radius = 85
	tt.spin_damage_min = 120
	tt.spin_damage_max = 200
	tt.spin_damage_type = DAMAGE_PHYSICAL
	tt.sound_summon = "PowersDeadlySentenceBaseCastLvl3"
	tt.sound_hits = {
		air_in_lvl1 = "PowersDeadlySentenceBaseAerialHits",
		air_in_lvl2 = "PowersDeadlySentenceBaseAerialHits",
		instakill_lvl3 = "PowersDeadlySentenceBaseHitsLvl3",
		instakill_lvl2 = "PowersDeadlySentenceBaseHitsLvl2",
		instakill_lvl1 = "PowersDeadlySentenceBaseHitsLvl1"
	}
	tt.sound_hits_times = {
		instakill_lvl1 = fts(7),
		instakill_lvl2 = fts(7),
		instakill_lvl3 = fts(7),
		air_in_lvl1 = fts(3),
		air_in_lvl2 = fts(3)
	}
	tt.sound_spin = "PowersDeadlySentenceSpinningBladesCast"
	tt.sound_frustration = "PowersDeadlySentenceBaseNoEnemies"
	tt.main_script.update = function(this, store)
		local s = this.render.sprites[1]

		if not this._target_id then
			local vc = store.visible_coords

			s.flip_x = this.pos.x + this.exit_distance > vc.right
			s.hidden = false

			S:queue(this.sound_summon)
			U.y_animation_play(this, this.anim_summon, nil, store.tick_ts)
			S:queue(this.sound_frustration)
			U.y_animation_play(this, this.anim_frustration, nil, store.tick_ts)
			U.y_animation_play(this, this.anim_exit, nil, store.tick_ts)
			leave(this)

			return
		end

		local target = store.entities[this._target_id]

		local function target_gone()
			return not target or target.health.dead or target.pending_removal or store.entities[target.id] ~= target
		end

		if target_gone() then
			leave(this)

			return
		end

		local is_elite = band(target.vis.flags, F_BOSS) ~= 0
		local will_kill = not is_elite and target.health.hp_max <= this.instakill_hp_max and band(target.vis.bans, F_INSTAKILL) == 0 and band(target.health.immune_to, DAMAGE_INSTAKILL) == 0
		local flying = band(target.vis.flags, F_FLYING) ~= 0
		local anim_hit = flying and this.anim_air or this.anim_instakill
		local hit_time = this.hit_times[anim_hit]
		local strike_offset = this.strike_offsets[anim_hit]
		local hold_t = will_kill and this.lock_mod_t or this.hold_mod_t
		local held = U.flags_pass(target.vis, E:get_template(hold_t).modifier)
		local spot

		if held then
			spot = V.vclone(target.pos)
		elseif this.stun_mod_t and U.flags_pass(target.vis, E:get_template(this.stun_mod_t).modifier) then
			spot = P:predict_enemy_pos(target, this.stun_time)
		else
			spot = P:predict_enemy_pos(target, this.summon_durations[this.anim_summon] + hit_time)
		end

		local dir = this._click.x <= spot.x and 1 or -1
		local vc = store.visible_coords

		do
			local x = spot.x - dir * strike_offset
			local exit_x = x + dir * this.exit_distance

			if x < vc.left or x > vc.right or exit_x < vc.left or exit_x > vc.right then
				dir = -dir
			end
		end

		this.pos = V.v(spot.x - dir * strike_offset, spot.y)
		s.flip_x = dir < 0

		local lock

		if held then
			lock = E:create_entity(hold_t)
			lock.modifier.target_id = target.id
			lock.modifier.source_id = this.id

			simulation:queue_insert_entity(lock)
		end

		local summon_break = not this.spin_active and target_gone or nil

		s.hidden = false

		U.animation_start(this, this.anim_summon, nil, store.tick_ts, false)
		S:queue(this.sound_summon)

		if this.stun_mod_t and not U.y_wait(store, this.stun_time, summon_break) then
			local sm = E:get_template(this.stun_mod_t).modifier
			local stunned = U.find_enemies_in_range(store, this.pos, 0, this.stun_radius, sm.vis_flags, sm.vis_bans) or {}

			if not target_gone() and not table.contains(stunned, target) then
				table.insert(stunned, target)
			end

			for _, e in pairs(stunned) do
				local m = E:create_entity(this.stun_mod_t)

				m.modifier.target_id = e.id
				m.modifier.source_id = this.id

				simulation:queue_insert_entity(m)
			end

			local fx = E:create_entity(this.stun_fx_t)

			fx.pos = V.vclone(this.pos)
			fx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(fx)
		end

		while not U.animation_finished(this) and (not summon_break or not summon_break()) do
			coroutine.yield()
		end

		local kills, hit = 0, false

		if not target_gone() then
			U.animation_start(this, anim_hit, nil, store.tick_ts, false)

			S:queue(this.sound_hits[anim_hit], {
				delay = this.sound_hits_times[anim_hit]
			})

			local start_ts = store.tick_ts
			local strikes = {}
			local strike_fx_t = this.strike_fx[anim_hit]
			local times = this.strike_times[anim_hit]
			local n = #times + 1
			local weights = n * (n + 1) / 2
			local mark = this.cutthroat_mod_t and U.get_modifier(target, this.cutthroat_mod_t)
			local factor = band(target.vis.flags, F_BOSS) ~= 0 and this.boss_hp_max_damage_factor or this.hp_max_damage_factor
			local total = (will_kill and target.health.hp or target.health.hp_max * factor) / (mark and mark.received_damage_factor or 1)

			for i, t in ipairs(times) do
				if U.y_wait(store, t - (store.tick_ts - start_ts), target_gone) then
					break
				end

				local d = E:create_entity("damage")

				d.source_id = this.id
				d.target_id = target.id
				d.damage_type = DAMAGE_TRUE
				d.value = math.floor(total * i / weights)

				store.damage_queue[#store.damage_queue + 1] = d
				table.insert(strikes, d)

				if strike_fx_t then
					fx_at_hit(store, strike_fx_t, target)
				end
			end

			if not U.y_wait(store, hit_time - (store.tick_ts - start_ts), target_gone) then
				hit = true

				local d = E:create_entity("damage")

				d.source_id = this.id
				d.target_id = target.id

				if will_kill then
					d.damage_type = bor(DAMAGE_INSTAKILL, flying and DAMAGE_FX_NOT_EXPLODE or DAMAGE_FX_EXPLODE, DAMAGE_NO_SPAWNS, DAMAGE_IGNORE_SHIELD)
				else
					d.damage_type = DAMAGE_TRUE
					d.value = math.ceil(total * n / weights)
				end

				store.damage_queue[#store.damage_queue + 1] = d
				fx_at_hit(store, this.hit_fx_t, target)
				table.insert(strikes, d)
				coroutine.yield()
			end

			for _, d in pairs(strikes) do
				if band(d.damage_result, DR_KILL) ~= 0 then
					kills = 1
				end
			end

			U.y_animation_wait(this)
		end

		if this.spin_active and (kills > 0 or not hit) then
			U.animation_start(this, this.anim_spin, nil, store.tick_ts, false)
			S:queue(this.sound_spin)

			local start_ts = store.tick_ts
			local turns = #this.spin_turns
			local hits = {}

			for _, turn in ipairs(this.spin_turns) do
				U.y_wait(store, turn.start - (store.tick_ts - start_ts))

				local sweep = {}

				for _, e in pairs(U.find_enemies_in_range(store, this.pos, 0, this.spin_radius, F_AREA, 0) or {}) do
					local a = math.atan2(e.pos.y - this.pos.y, (e.pos.x - this.pos.x) * dir)

					if a < 0 then
						a = a + 2 * math.pi
					end

					table.insert(sweep, {
						e = e,
						t = turn.start + a / (2 * math.pi) * turn.duration
					})
				end

				table.sort(sweep, function(p, q)
					return p.t < q.t
				end)

				for _, p in ipairs(sweep) do
					U.y_wait(store, p.t - (store.tick_ts - start_ts))

					local e = p.e

					if store.entities[e.id] == e and not e.health.dead then
						local d = E:create_entity("damage")

						d.source_id = this.id
						d.target_id = e.id
						d.damage_type = this.spin_damage_type
						d.value = math.ceil(U.frandom(this.spin_damage_min, this.spin_damage_max) / turns)

						store.damage_queue[#store.damage_queue + 1] = d
						table.insert(hits, d)
						fx_at_hit(store, this.cut_fx_t, e)
					end
				end
			end

			coroutine.yield()

			for _, d in pairs(hits) do
				if band(d.damage_result, DR_KILL) ~= 0 then
					kills = kills + 1
				end
			end

			U.y_animation_wait(this)
		end

		if kills > 0 and this.cooldown_reduction_per_kill then
			this._cooldown_reduction = kills * this.cooldown_reduction_per_kill
		end

		if hit and this.cutthroat_mod_t and not target_gone() then
			local m = E:create_entity(this.cutthroat_mod_t)

			m.modifier.target_id = target.id
			m.modifier.source_id = this.id

			simulation:queue_insert_entity(m)
		end

		if lock and store.entities[lock.id] and not lock.pending_removal then
			simulation:queue_remove_entity(lock)
		end

		U.y_animation_play(this, this.anim_exit, nil, store.tick_ts)
		leave(this)
	end

	tt = E:register_t("mod_power_regson_hold", "mod_stun")
	tt.modifier.duration = 6
	tt.modifier.vis_flags = bor(F_MOD, F_STUN)
	tt.modifier.vis_bans = F_BOSS
	tt.render = nil
	tt.main_script.update = function(this, store)
		local m = this.modifier
		local target = store.entities[m.target_id]
		local decal = store.entities[m.source_id]
		while target and not target.health.dead and decal and not decal.pending_removal and store.tick_ts - m.ts < m.duration do
			coroutine.yield()
			target = store.entities[m.target_id]
			decal = store.entities[m.source_id]
		end
		simulation:queue_remove_entity(this)
	end

	tt = E:register_t("mod_power_regson_lock", "mod_power_regson_hold")
	tt.main_script.insert = function(this, store)
		if not scripts.mod_stun.insert(this, store) then
			return false
		end
		this.target = store.entities[this.modifier.target_id]
		U.bans_add(this.target.vis, F_ALL)
		return true
	end
	tt.main_script.remove = function(this, store)
		U.bans_remove(this.target.vis, F_ALL)
		return scripts.mod_stun.remove(this, store)
	end

	tt = E:register_t("mod_power_regson_stun", "mod_stun")
	tt.modifier.duration = 3.5
	tt.modifier.vis_flags = bor(F_MOD, F_STUN)
	tt.modifier.vis_bans = F_BOSS

	tt = E:register_t("mod_power_regson_cutthroat", "modifier")
	E:add_comps(tt, "render")
	tt.modifier.vis_flags = F_MOD
	tt.modifier.duration = 6
	tt.received_damage_factor = 1.25
	tt.render.sprites[1].prefix = "animations_regson_slowDef"
	tt.render.sprites[1].name = "in"
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].draw_order = DO_MOD_FX
	tt.main_script.insert = function(this, store)
		local target = store.entities[this.modifier.target_id]
		if not target or target.health.dead or not U.flags_pass(target.vis, this.modifier) then
			return false
		end
		this.target = target
		this.pos = target.pos
		this.render.sprites[1].offset = V.vclone(target.unit.mod_offset)
		SU.insert_received_damage_factor_mul_buff(target, this.received_damage_factor)
		this.modifier.ts = store.tick_ts
		signal.emit("mod-applied", this, target)
		return true
	end
	tt.main_script.update = function(this, store)
		local m = this.modifier
		U.animation_start(this, "in", nil, store.tick_ts, false)
		local phase = "in"
		while store.entities[m.target_id] and not this.target.health.dead do
			local expired = store.tick_ts - m.ts >= m.duration
			if phase == "in" and U.animation_finished(this) or phase == "out" and not expired then
				phase = "run"
				U.animation_start(this, phase, nil, store.tick_ts, true)
			elseif phase == "run" and expired then
				phase = "out"
				U.animation_start(this, phase, nil, store.tick_ts, false)
			elseif phase == "out" and U.animation_finished(this) then
				break
			end
			coroutine.yield()
		end
		simulation:queue_remove_entity(this)
	end
	tt.main_script.remove = function(this, store)
		SU.remove_received_damage_factor_mul_buff(this.target, this.received_damage_factor)
		return true
	end

	tt = E:register_t("fx_power_regson_hit", "fx")
	tt.render.sprites[1].prefix = "animations_regson_hitDef"
	tt.render.sprites[1].name = "run"
	tt.render.sprites[1].exo = true

	tt = E:register_t("fx_power_regson_cut", "fx")
	tt.render.sprites[1].prefix = "animations_regson_cutsDef"
	tt.render.sprites[1].name = "variant1"
	tt.render.sprites[1].exo = true
	tt.anim_variants = {"variant1", "variant2", "variant3"}

	tt = E:register_t("fx_power_regson_areastun", "fx")
	tt.render.sprites[1].prefix = "animations_regson_areastunDef"
	tt.render.sprites[1].name = "run"
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].z = Z_DECALS
end

function M.apply(level)
	local E = require("entity_db")
	local ctrl = E:get_template(M.control)
	local decal = E:get_template("decal_power_regson")

	if level >= 2 then
		ctrl.cooldown = 45
		decal.instakill_hp_max = 2600
	end
	if level >= 3 then
		decal.stun_mod_t = "mod_power_regson_stun"
		decal.anim_summon = "summon_lvl2"
		decal.anim_instakill = "instakill_lvl2"
		decal.anim_air = "air_in_lvl2"
		decal.anim_exit = "dash_in_lvl2"
		decal.anim_frustration = "frustracion_lvl2"
	end
	if level >= 4 then
		ctrl.prioritize_hp = false
		decal.spin_active = true
		decal.hp_max_damage_factor = 0.35
		decal.boss_hp_max_damage_factor = 0.1
	end
	if level >= 5 then
		decal.cooldown_reduction_per_kill = 4
		decal.cutthroat_mod_t = "mod_power_regson_cutthroat"
	end
	if level >= 6 then
		ctrl.refresh_every = 4
		decal.anim_instakill = "instakill_lvl3"
	end
end

return M
