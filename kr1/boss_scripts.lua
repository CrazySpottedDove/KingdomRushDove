local I = require("lib.klove.image_db")
local shoutbox = require("shoutbox")
require("lib.klua.table")
require("i18n")
local scripts = require("tower_scripts")

local log = require("lib.klua.log"):new("game_scripts")
local SH = require("klove.shader_db")
local EXO = require("all.exoskeleton")
require("lib.klua.table")
require("all.constants")

local km = require("lib.klua.macros")
local signal = require("lib.hump.signal")
local E = require("entity_db")
local GR = require("grid_db")
local GS = require("kr1.game_settings")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local TU = require("all.tower_utils")
local LU = require("level_utils")
local UP = require("kr1.upgrades")

local V = require("lib.klua.vector")
local W = require("wave_db")
local bit = require("bit")
local band = bit.band
local bor = bit.bor
local bnot = bit.bnot
-- local simulation = require("simulation")
local v = V.v

local enemy_ready_to_magic_attack = U.enemy_ready_to_magic_attack
local fts = U.fts
local queue_damage = U.queue_damage
scripts.eb_juggernaut = {}

function scripts.eb_juggernaut.update(this, store)
	local ma = this.timed_attacks.list[1]
	local ba = this.timed_attacks.list[2]

	local function ready_to_shoot()
		for _, a in pairs(this.timed_attacks.list) do
			if enemy_ready_to_magic_attack(this, store, a) then
				return true
			end
		end

		return false
	end

	local spawn_level = 0

	ma.ts = store.tick_ts
	ba.ts = store.tick_ts

	::label_129_0::

	while true do
		if this.health.dead then
			if store.gen_id == "kr1" and store.level_idx == 6 then
				LU.kill_all_enemies(store, true)
			end

			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			for _, a in pairs(this.timed_attacks.list) do
				if store.tick_ts - a.ts < a.cooldown then
				-- block empty
				else
					local target

					if a == ma then
						local targets = U.find_soldiers_in_range(store.soldiers, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

						if not targets then
							SU.delay_attack(store, a, 0.5)

							goto label_129_1
						end

						target = targets[1]
					end

					U.animation_start_default(this, a.animation, nil, store.tick_ts, false)
					U.y_wait_unconditional(store, a.shoot_time)

					local af = this.render.sprites[1].flip_x
					local o = a.bullet_start_offset
					local b = E:create_entity(a.bullet)

					b.bullet.source_id = this.id
					b.bullet.target_id = target and target.id
					b.bullet.from = v(this.pos.x + (af and -1 or 1) * o.x, this.pos.y + o.y)
					b.pos = V.vclone(b.bullet.from)

					if a == ma then
						b.bullet.to = v(b.pos.x + a.launch_vector.x, b.pos.y + a.launch_vector.y)
					else
						b.bullet.to = P:get_random_position(20, TERRAIN_LAND, NF_RANGE, 30)
						E:get_template(b.bullet.hit_payload).level = spawn_level < 7 and spawn_level or 7
						b.bullet.hit_payload = E:create_entity(b.bullet.hit_payload)
						b.bullet.hit_payload.spawner.owner_id = this.id
						spawn_level = spawn_level + 1
					end

					if b.bullet.to then
						simulation:queue_insert_entity(b)
					else
						log.debug("could not find random position to shoot juggernaut bomb. skipping...")
					end

					U.y_animation_wait_default(this)

					a.ts = store.tick_ts
				end

				::label_129_1::
			end

			local cont, blocker = SU.y_enemy_walk_until_blocked(store, this, false, ready_to_shoot)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_129_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_shoot() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_129_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.eb_jt = {}

function scripts.eb_jt.on_damage(this, store, damage)
	local pd = U.predict_damage(this, damage)

	if pd >= this.health.hp then
		this.dying = true
		this.health_bar.hidden = true
		this.health.ignore_damage = true
		this.ui.can_select = false
		U.bans_add(this.vis, F_ALL)

		SU.remove_modifiers(store, this)
		SU.stun_inc(this)

		return false
	end

	return true
end

function scripts.eb_jt.heal(this, store, damage, target)
	U.heal(this, 100)
end

function scripts.eb_jt.update(this, store)
	local fa = this.timed_attacks.list[1]

	local function ready_to_freeze()
		return enemy_ready_to_magic_attack(this, store, fa)
	end

	fa.ts = store.tick_ts

	::label_133_0::

	while true do
		if this.health.dead then
			this.dying = true
		end
		if this.dying then
			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)

			local tap = SU.insert_sprite(store, this.tap_decal, this.pos)

			this.ui.clicked = nil

			while not this.ui.clicked do
				coroutine.yield()
			end

			simulation:queue_remove_entity(tap)

			S:stop_all()
			S:queue(this.sound_events.death_explode)
			U.y_animation_play(this, "death_end", nil, store.tick_ts)

			this.health.ignore_damage = false
			this.health.hp = 0

			coroutine.yield()
			LU.kill_all_enemies(store, true)
			signal.emit("boss-killed", this)

			return
		end

		if this.unit.is_stunned and not this.dying then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_freeze() then
				local towers = U.find_towers_in_range(store.towers, this.pos, fa, function(t)
					return t.tower.can_be_mod
				end)

				if not towers then
					fa.ts = fa.ts + 0.5
				else
					SU.hide_modifiers(store, this, true)
					U.animation_start_default(this, "freeze", nil, store.tick_ts, false)
					S:queue(fa.sound, fa.sound_args)
					U.y_wait_unconditional(store, fa.hit_time)

					local hit_pos = V.vclone(this.pos)
					local af = this.render.sprites[1].flip_x

					if fa.hit_offset then
						hit_pos.x = hit_pos.x + (af and -1 or 1) * fa.hit_offset.x
						hit_pos.y = hit_pos.y + fa.hit_offset.y
					end

					SU.insert_sprite(store, fa.hit_decal, hit_pos)

					for i, t in ipairs(towers) do
						if i >= fa.count then
							break
						end

						local m = E:create_entity(fa.mod)

						m.modifier.target_id = t.id
						m.modifier.source_id = this.id

						simulation:queue_insert_entity(m)
					end

					U.y_animation_wait_default(this)
					SU.show_modifiers(store, this, true)

					fa.ts = store.tick_ts

					U.animation_start_default(this, "breath", nil, store.tick_ts, true)
					S:queue(fa.exhausted_sound, fa.exhausted_sound_args)

					if SU.y_enemy_wait(store, this, fa.exhausted_duration) then
						goto label_133_0
					end
				end
			end

			local cont, blocker = SU.y_enemy_walk_until_blocked(store, this, false, ready_to_freeze)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_133_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_freeze() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_133_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.jt_spawner_aura = {}

function scripts.jt_spawner_aura.update(this, store)
	local spawn_ts = {}

	for i = 1, #this.spawn_data do
		spawn_ts[i] = store.tick_ts
	end

	local owner = store.entities[this.aura.source_id]

	if not owner then
		log.error("owner %s was not found. baling out", this.aura.source_id)
	else
		while not owner.dying do
			for i, v in ipairs(this.spawn_data) do
				local template, cooldown, delay, pi, spi = unpack(v)

				if store.tick_ts - spawn_ts[i] >= cooldown + delay then
					local e = E:create_entity(template)

					e.nav_path.pi = pi
					e.nav_path.spi = spi
					e.nav_path.ni = P:get_start_node(pi)

					simulation:queue_insert_entity(e)

					spawn_ts[i] = store.tick_ts - delay
				end
			end

			coroutine.yield()
		end
	end

	simulation:queue_remove_entity(this)
end

scripts.mod_jt_tower = {}

function scripts.mod_jt_tower.update(this, store)
	local clicks = 0
	local s_tap = this.render.sprites[2]
	local target = store.entities[this.modifier.target_id]

	if not target then
		simulation:queue_remove_entity(this)

		return
	end

	SU.tower_block_inc(target)

	this.pos.x, this.pos.y = target.pos.x, target.pos.y

	U.y_animation_play(this, "start", nil, store.tick_ts, 1, 1)

	s_tap.hidden = nil

	SU.ui_click_proxy_add(target, this)

	while clicks < this.required_clicks do
		if this.ui.clicked then
			S:queue(this.sound_events.click)
			SU.insert_sprite(store, this.ui.click_fx, target.pos)

			this.ui.clicked = nil
			clicks = clicks + 1
		end

		coroutine.yield()
	end

	SU.ui_click_proxy_remove(target, this)

	this.ui.can_click = false
	s_tap.hidden = true

	U.animation_start(this, "end", nil, store.tick_ts, false, 1)
	U.y_wait_unconditional(store, this.end_delay)
	SU.tower_block_dec(target)
	U.y_animation_wait_default(this)

	if this.tween then
		this.tween.ts = store.tick_ts
		this.tween.props[1].disabled = nil

		U.y_wait_unconditional(store, 2)
	end

	simulation:queue_remove_entity(this)
end

scripts.eb_veznan = {}

function scripts.eb_veznan.on_damage(this, store, damage)
	if this.phase == "battle" then
		local pd = U.predict_damage(this, damage)

		if pd >= this.health.hp then
			this.phase_signal = true

			return false
		end
	elseif this.phase == "demon" then
		local pd = U.predict_damage(this, damage)

		if pd >= this.health.hp then
			this.phase_signal = true

			return false
		end
	end

	return true
end

function scripts.eb_veznan.update(this, store)
	local ba = this.timed_attacks.list[1]
	local pa = this.timed_attacks.list[2]
	local sda = this.timed_attacks.list[3]
	local taunt_ts
	local portals = LU.list_entities(store.entities, pa.portal_name)
	local initial_hp = this.health.hp_max

	local function y_taunt(idx, set)
		U.animation_start_default(this, "laugh", nil, store.tick_ts, true)
		SU.y_show_taunt_set(store, this.taunts, set or this.phase, idx, nil, nil, true)
		U.y_animation_wait_default(this)
		U.animation_start_default(this, "idleDown", nil, store.tick_ts, true)
	end

	local function y_block_towers()
		local towers = table.filter(store.towers, function(_, e)
			return e.tower.can_be_mod and not U.has_modifiers(store, e, ba.mod)
		end)

		if not towers or #towers == 0 then
			SU.delay_attack(store, ba, 0.5)

			return
		end

		local start_ts = store.tick_ts

		local random_towers = table.random_order(towers)
		local first_tower = random_towers and random_towers[1]
		local af = first_tower and first_tower.pos and (first_tower.pos.x < this.pos.x) or nil

		U.animation_start_default(this, ba.animation, af, store.tick_ts)
		U.y_wait_unconditional(store, ba.hit_time)
		S:queue(ba.sound)

		for i, t in ipairs(random_towers) do
			if i > ba.count then
				break
			end

			local m = E:create_entity(ba.mod)

			m.modifier.target_id = t.id
			m.modifier.source_id = this.id

			simulation:queue_insert_entity(m)
		end

		U.y_animation_wait_default(this)
		U.y_wait_unconditional(store, ba.attack_duration - (store.tick_ts - start_ts))

		ba.ts = store.tick_ts

		if this.phase == "castle" then
			U.animation_start_default(this, "idleDown", nil, store.tick_ts, true)
		end
	end

	local function y_portal()
		local start_ts = store.tick_ts

		local af = this.render and this.render.sprites and this.render.sprites[1] and this.render.sprites[1].flip_x or nil
		if af == nil and portals and portals[1] and portals[1].pos then
			af = portals[1].pos.x < this.pos.x
		end

		U.animation_start_default(this, pa.animation, af, store.tick_ts)
		U.y_wait_unconditional(store, pa.hit_time)
		S:queue(pa.sound)

		pa.count = pa.count + 1

		for _, p in pairs(portals or {}) do
			local pidx = p and p.portal_idx

			if pidx and pa.portals and pa.portals[pidx] == 1 then
				p.spawn_signal = true
			end
		end

		U.y_animation_wait_default(this)
		U.y_wait_unconditional(store, pa.attack_duration - (store.tick_ts - start_ts))

		pa.ts = store.tick_ts

		if this.phase == "castle" then
			U.animation_start_default(this, "idleDown", nil, store.tick_ts, true)
		end
	end

	local function is_soul_drain_immune(target)
		local tn = target and target.template_name and string.lower(target.template_name) or ""

		return string.find(tn, "elemental", 1, true) ~= nil
	end

	local function spawn_soul_to_veznan(target)
		if not target or not target.pos or not sda or not sda.soul_effect then
			return 0
		end

		local soul = E:create_entity(sda.soul_effect)
		local mo = target.unit and target.unit.mod_offset or v(0, 0)
		local from_x = target.pos.x + mo.x
		local from_y = target.pos.y + mo.y
		local s1 = this.render and this.render.sprites and this.render.sprites[1]
		local hand_sign = s1 and s1.flip_x and -1 or 1
		local hand_x = this.pos.x + sda.soul_hand_offset.x * hand_sign
		local hand_y = this.pos.y + sda.soul_hand_offset.y
		local dist = V.dist(from_x, from_y, hand_x, hand_y)
		local speed = tonumber(sda.soul_speed) or 0

		if speed <= 0 then
			speed = 1
		end

		soul.pos = V.v(from_x, from_y)
		soul.soul_phase = 1
		soul.angle = V.angleTo(hand_x - from_x, hand_y - from_y)
		soul.angle_variation = 0
		soul.min_angle = 0
		soul.max_angle = 0
		soul.speed = {speed, speed}
		soul.duration = dist / speed

		simulation:queue_insert_entity(soul)

		return soul.duration
	end

	local function y_soul_drain()
		if not sda then
			return false
		end

		local started_ts = store.tick_ts
		local last_soul_arrival_ts = started_ts
		local drained_ids = {}
		local function abort_soul_drain()
			SU.delay_attack(store, sda, 0.2)

			return false
		end

		local function find_soul_drain_targets()
			return U.find_soldiers_in_range(store.soldiers, this.pos, 0, sda.range, sda.vis_flags, sda.vis_bans, function(e)
				return not is_soul_drain_immune(e)
			end)
		end

		local function has_soul_drain_targets()
			local t = find_soul_drain_targets()

			return t ~= nil and #t > 0
		end

		if not has_soul_drain_targets() then
			SU.delay_attack(store, sda, 0.2)

			return false
		end

		local hold_started = false

		U.animation_start_default(this, sda.animation_start or sda.animation, nil, store.tick_ts, false)

		while store.tick_ts - started_ts < sda.kill_start_time do
			if this.unit.is_stunned or this.phase_signal then
				return abort_soul_drain()
			end

			coroutine.yield()
		end

		S:queue(sda.sound)

		while store.tick_ts - started_ts <= sda.kill_end_time do
			local targets = find_soul_drain_targets()
			local elapsed = store.tick_ts - started_ts

			if not hold_started and elapsed >= (sda.loop_start_time or sda.kill_start_time) then
				U.animation_start_default(this, sda.animation_hold or sda.animation, nil, store.tick_ts, true)
				hold_started = true
			end

			if this.unit.is_stunned or this.phase_signal then
				return abort_soul_drain()
			end

			if targets then
				for i = 1, #targets do
					local target = targets[i]

					if not drained_ids[target.id] then
						local d = E.assign_damage(bor(DAMAGE_DISINTEGRATE, DAMAGE_INSTAKILL), (tonumber(target.health.hp_max) or 0) + 1, this.id, target.id)

						queue_damage(store, d)
						local soul_duration = spawn_soul_to_veznan(target)
						last_soul_arrival_ts = math.max(last_soul_arrival_ts, store.tick_ts + soul_duration)
						U.heal(this, this.health.hp_max * sda.heal_hp_factor)

						drained_ids[target.id] = true
					end
				end
			end

			coroutine.yield()
		end

		local enter_end_ts = math.max(started_ts + sda.kill_end_time, last_soul_arrival_ts)

		while store.tick_ts < enter_end_ts do
			if this.unit.is_stunned or this.phase_signal then
				return abort_soul_drain()
			end

			coroutine.yield()
		end

		if sda.animation_end then
			U.animation_start_default(this, sda.animation_end, nil, store.tick_ts, false)

			while not U.animation_finished_default(this) do
				if this.unit.is_stunned or this.phase_signal then
					return abort_soul_drain()
				end

				coroutine.yield()
			end

			if sda.animation_end_extra_time and sda.animation_end_extra_time > 0 then
				if U.y_wait_conditional(store, sda.animation_end_extra_time, function(st, time)
					return this.unit.is_stunned or this.phase_signal
				end) then
					return abort_soul_drain()
				end
			end
		end

		sda.ts = store.tick_ts

		if this.phase == "castle" then
			U.animation_start_default(this, "idleDown", nil, store.tick_ts, true)
		end

		return true
	end

	local function signal_ready()
		return this.phase_signal
	end

	local function battle_started()
		return store.wave_group_number >= 1
	end

	local function ready_to_block()
		return not ba.disabled and enemy_ready_to_magic_attack(this, store, ba)
	end

	local function ready_to_portal()
		return not pa.disabled and enemy_ready_to_magic_attack(this, store, pa) and pa.count < pa.max_count
	end

	local function ready_to_soul_drain()
		if not sda then
			return false
		end

		return not sda.disabled and enemy_ready_to_magic_attack(this, store, sda)
	end

	local function can_break_battle_walk()
		return ready_to_block() or ready_to_portal() or ready_to_soul_drain() or this.phase_signal
	end

	this.phase_signal = nil

	while not this.phase_signal do
		coroutine.yield()
	end

	this.phase = "welcome"

	for i, d in ipairs(this.taunts.sets.welcome.delays) do
		if U.y_wait_conditional(store, d, battle_started) then
			break
		end

		y_taunt(i)
	end

	while not battle_started() do
		coroutine.yield()
	end

	y_taunt(5)

	this.phase = "castle"

	local last_lives = store.lives
	local last_wave
	local taunt_cooldown = math.random(this.taunts.delay_min, this.taunts.delay_max)

	ba.ts = store.tick_ts
	pa.ts = store.tick_ts

	if sda then
		sda.ts = store.tick_ts
	end

	taunt_ts = store.tick_ts
	this.phase_signal = nil

	while not this.phase_signal do
		if store.wave_group_number ~= last_wave and not this.phase_signal then
			local ba_wave_data = ba.data and ba.data[store.wave_group_number]

			ba.disabled = not ba_wave_data

			if not ba.disabled then
				ba.cooldown = ba_wave_data and ba_wave_data[1] or 0
				ba.count = ba_wave_data and ba_wave_data[2] or 0
			end

			local pa_wave_data = pa.data and pa.data[store.wave_group_number]

			pa.disabled = not pa_wave_data

			if not pa.disabled then
				pa.cooldown, pa.max_count, pa.portals = unpack(pa_wave_data)
				pa.count = 0
			end

			last_wave = store.wave_group_number
		end

		if taunt_cooldown <= store.tick_ts - taunt_ts and not this.phase_signal then
			y_taunt(nil, last_lives > store.lives and "damage" or nil)

			last_lives = store.lives
			taunt_ts = store.tick_ts
			taunt_cooldown = math.random(this.taunts.delay_min, this.taunts.delay_max)
		end

		if ready_to_block() and not this.phase_signal then
			y_block_towers()
		end

		if ready_to_portal() and not this.phase_signal then
			y_portal()
		end

		if ready_to_soul_drain() and not this.phase_signal then
			y_soul_drain()
		end

		coroutine.yield()
	end

	this.phase = "pre_battle"

	local battle_ts = store.tick_ts

	pa.cooldown = this.battle.pa_cooldown
	pa.max_count = this.battle.pa_max_count
	pa.animation = this.battle.pa_animation
	ba.animation = this.battle.ba_animation

	U.y_wait_unconditional(store, fts(24))
	y_taunt()
	U.y_wait_unconditional(store, battle_ts + fts(115) - store.tick_ts)
	U.y_animation_play(this, "walkAway", nil, store.tick_ts)

	this.nav_path.pi, this.nav_path.spi, this.nav_path.ni = 1, 1, 1
	this.pos = P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)
	pa.ts = store.tick_ts
	ba.ts = store.tick_ts

	if sda then
		sda.ts = store.tick_ts
	end

	U.bans_remove(this.vis, F_ALL)
	this.health.ignore_damage = false
	this.health_bar.hidden = nil
	this.phase_signal = nil
	this.phase = "battle"

	while not this.phase_signal do
		if this.health.dead then
			break
		end
		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_block() and not this.phase_signal then
				y_block_towers()
			end

			if ready_to_portal() and not this.phase_signal then
				y_portal()
			end

			if ready_to_soul_drain() and not this.phase_signal then
				y_soul_drain()
			end

			if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, can_break_battle_walk, can_break_battle_walk) then
			-- block empty
			else
				coroutine.yield()
			end
		end
	end

	this.health_bar.hidden = true
	U.bans_add(this.vis, F_ALL)

	SU.remove_modifiers(store, this)
	S:queue(this.demon.transform_sound)
	U.y_animation_play(this, "demonTransform", nil, store.tick_ts, 1)

	this.enemy.melee_slot = this.demon.melee_slot
	this.health.hp = initial_hp * 1.5
	this.health.hp_max = initial_hp * 1.5
	-- this.health_bar.offset = this.demon.health_bar_offset
	U.change_health_bar_offset_run_time(this.health_bar, this.demon.health_bar_offset.y)
	do
		local hb = this.health_bar
		local f1 = hb.frames[1]
		local f2 = hb.frames[2]
		local sc = this.demon.health_bar_scale

		if f1 and f2 and sc then
			f1.bar_width = f1.bar_width * sc
			f2.bar_width = f2.bar_width * sc
			f1.scale.x = f1.scale.x * sc
			f2.scale.x = f2.scale.x * sc
		end
	end
	this.melee.attacks[1].disabled = true
	this.melee.attacks[2].disabled = false
	U.update_max_speed(this, this.demon.speed)
	if this.render and this.render.sprites and this.render.sprites[1] then
		this.render.sprites[1].prefix = this.demon.sprites_prefix
	end
	this.ui.click_rect = this.demon.ui_click_rect
	this.unit.hit_offset = this.demon.unit_hit_offset
	this.unit.mod_offset = this.demon.unit_mod_offset
	this.unit.size = this.demon.unit_size
	this.info.portrait = this.demon.info_portrait
	this.health_bar.hidden = nil
	U.bans_remove(this.vis, F_ALL)
	this.phase_signal = nil
	this.phase = "demon"

	while not this.phase_signal do
		if this.health.dead then
			break
		end
		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		elseif not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, signal_ready, signal_ready) then
		-- block empty
		else
			coroutine.yield()
		end
	end

	this.phase = "death"
	this.health_bar.hidden = true
	this.health.ignore_damage = true
	this.ui.can_click = false
	U.bans_add(this.vis, F_ALL)

	SU.remove_modifiers(store, this)
	LU.kill_all_enemies(store, true)
	S:stop_all()
	S:queue(this.sound_events.death)
	signal.emit("boss-killed", this)
	U.animation_start_default(this, "death", nil, store.tick_ts, false)
	signal.emit("hide-gui")
	U.y_wait_unconditional(store, fts(110))
	LU.kill_all_enemies(store, true)

	local sc = E:create_entity(this.souls_aura)

	sc.pos = V.vclone(this.pos)
	sc.pos.y = sc.pos.y + 14

	simulation:queue_insert_entity(sc)
	U.y_animation_wait_default(this)
	U.animation_start_default(this, "deathLoop", nil, store.tick_ts, true)
	U.y_wait_unconditional(store, fts(90))

	sc.interrupt = true

	LU.kill_all_enemies(store, true)
	U.animation_start_default(this, "deathEnd", nil, store.tick_ts, true)

	local circle = E:create_entity(this.white_circle)

	circle.pos.x, circle.pos.y = this.pos.x + 6, this.pos.y + 12
	circle.tween.ts = store.tick_ts
	circle.render.sprites[1].ts = store.tick_ts

	simulation:queue_insert_entity(circle)
	U.y_wait_unconditional(store, fts(65) + 2)

	this.phase = "death-end"

	simulation:queue_remove_entity(this)
end

scripts.mod_veznan_tower = {}

function scripts.mod_veznan_tower.update(this, store)
	local clicks = 0
	local s_tap = this.render.sprites[2]
	local target = store.entities[this.modifier.target_id]

	if not target then
		simulation:queue_remove_entity(this)

		return
	end

	this.pos.x, this.pos.y = target.pos.x, target.pos.y

	U.y_animation_play(this, "start", nil, store.tick_ts, 1, 1)

	s_tap.hidden = nil

	U.animation_start(this, "preHold", nil, store.tick_ts, true, 1)
	SU.tower_block_inc(target)

	local hold_ts = store.tick_ts

	SU.ui_click_proxy_add(target, this)

	while clicks < this.required_clicks and store.tick_ts - hold_ts < this.click_time do
		if this.ui.clicked then
			S:queue(this.sound_click)

			this.ui.clicked = nil
			clicks = clicks + 1

			if clicks >= this.required_clicks then
				goto label_151_0
			end
		end

		coroutine.yield()
	end

	s_tap.hidden = true

	S:queue(this.sound_blocked)
	U.animation_start(this, "hold", nil, store.tick_ts, false, 1)
	U.y_wait_unconditional(store, this.duration)

	::label_151_0::

	SU.ui_click_proxy_remove(target, this)

	s_tap.hidden = true

	S:queue(this.sound_released)
	U.y_animation_play(this, "remove", nil, store.tick_ts, 1, 1)
	SU.tower_block_dec(target)
	simulation:queue_remove_entity(this)
end

scripts.veznan_souls_aura = {}

function scripts.veznan_souls_aura.update(this, store)

	for i = 1, this.souls.count do
		if this.interrupt then
			break
		end

		local e = E:create_entity(this.souls.entity)

		e.angle = U.frandom(this.souls.angles[1], this.souls.angles[2])
		e.pos = V.vclone(this.pos)
		e.soul_phase = 1 - i / this.souls.count

		simulation:queue_insert_entity(e)

		if this.souls.delay_frames >= 2 then
			this.souls.delay_frames = this.souls.delay_frames - 1
		end

		U.y_wait_unconditional(store, fts(this.souls.delay_frames))
	end

	simulation:queue_remove_entity(this)
end

scripts.veznan_soul = {}

function scripts.veznan_soul.update(this, store)
	if not this.render or not this.render.sprites or not this.render.sprites[1] then
		simulation:queue_remove_entity(this)

		return
	end

	local speed = math.random(this.speed[1], this.speed[2])
	local inc = math.random() > 0.5 and this.angle_variation or -this.angle_variation
	local angle_var = 0
	local start_ts = store.tick_ts
	local last_ts = store.tick_ts
	local ps = E:create_entity(this.particles_name)

	ps.particle_system.track_id = this.id

	local pl = ps.particle_system.particle_lifetime

	if pl and pl[1] and pl[2] then
		pl[1], pl[2] = pl[1] * this.soul_phase, pl[2] * this.soul_phase
	end

	simulation:queue_insert_entity(ps)

	while store.tick_ts - start_ts < this.duration do
		local dt = store.tick_ts - last_ts
		local a = this.angle + angle_var
		local x_step, y_step = V.rotate(a, speed * dt, 0)

		this.render.sprites[1].r = a
		this.pos.x = this.pos.x + x_step
		this.pos.y = this.pos.y + y_step
		angle_var = angle_var + inc

		if angle_var >= this.max_angle then
			inc = -this.angle_variation
		elseif angle_var <= this.min_angle then
			inc = this.angle_variation
		end

		last_ts = store.tick_ts

		coroutine.yield()
	end

	simulation:queue_remove_entity(this)
end

scripts.eb_greenmuck = {}

function scripts.eb_greenmuck.update(this, store)
	local ba = this.timed_attacks.list[1]

	local function ready_to_shoot()
		return enemy_ready_to_magic_attack(this, store, ba)
	end

	ba.ts = store.tick_ts

	::label_155_0::

	while true do
		if this.health.dead then
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)
			SU.fade_out_entity(store, this, this.unit.fade_time_after_death)

			local spawner = LU.list_entities(store.entities, "s15_rotten_spawner")[1]

			if spawner then
				spawner.interrupt = true
			end

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_shoot() then
				local targets = table.filter(store.soldiers, function(_, e)
					return not e.pending_removal and not e.health.dead and band(e.vis.flags, ba.vis_bans) == 0 and band(e.vis.bans, ba.vis_flags) == 0
				end)

				if #targets < 1 then
					SU.delay_attack(store, ba, 0.5)
				else
					U.animation_start_default(this, ba.animation, nil, store.tick_ts, false)
					U.y_wait_unconditional(store, ba.shoot_time)

					local af = this.render.sprites[1].flip_x
					local o = ba.bullet_start_offset
					local random_targets = table.random_order(targets)

					for i, t in ipairs(random_targets) do
						if i > ba.count then
							break
						end

						local b = E:create_entity(ba.bullet)

						b.bullet.source_id = this.id
						b.bullet.target_id = t
						b.bullet.from = v(this.pos.x + (af and -1 or 1) * o.x, this.pos.y + o.y)
						b.bullet.to = V.vclone(t.pos)
						b.pos = V.vclone(b.bullet.from)

						simulation:queue_insert_entity(b)
					end

					U.y_animation_wait_default(this)

					ba.ts = store.tick_ts
				end
			end

			local cont, blocker = SU.y_enemy_walk_until_blocked(store, this, false, ready_to_shoot)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_155_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_shoot() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_155_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.eb_kingpin = {}

function scripts.eb_kingpin.update(this, store)
	local hs = this.timed_attacks.list[1]
	local ho = this.timed_attacks.list[2]
	local stop_ts

	local function ready_to_stop()
		return store.tick_ts - stop_ts > this.stop_cooldown
	end

	stop_ts = store.tick_ts

	::label_159_0::

	while true do
		if this.health.dead then
			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)
			SU.fade_out_entity(store, this, this.unit.fade_time_after_death)

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_stop() then
				local stop_start = store.tick_ts
				local a = table.random(this.timed_attacks.list)

				U.animation_start_default(this, a.animation, nil, store.tick_ts, false)

				if SU.y_enemy_wait(store, this, this.stop_wait) then
					goto label_159_0
				end

				local targets

				if a == hs and this.health.hp < this.health.hp_max then
					targets = {this}
				elseif a == ho then
					targets = U.find_enemies_in_range_filter_on(this.pos, a.max_range, a.vis_flags, a.vis_bans, function(e)
						return e.health.hp < e.health.hp_max and e ~= this
					end)
				end

				if targets then
					for i = 1, #targets do
						local target = targets[i]
						local m = E:create_entity(a.mod)

						m.modifier.source_id = this.id
						m.modifier.target_id = target.id

						simulation:queue_insert_entity(m)
					end
				end

				if SU.y_enemy_animation_wait(this) then
					goto label_159_0
				end

				U.animation_start_default(this, a.animation, nil, store.tick_ts, false)

				if SU.y_enemy_animation_wait(this) then
					goto label_159_0
				end

				if SU.y_enemy_wait(store, this, this.stop_time - (store.tick_ts - stop_start)) then
					goto label_159_0
				end

				stop_ts = store.tick_ts
			end

			SU.y_enemy_walk_until_blocked(store, this, false, ready_to_stop)
		end
	end
end

scripts.eb_ulgukhai = {}

function scripts.eb_ulgukhai.update(this, store)
	::label_163_0::

	while true do
		if this.health.dead then
			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)
			SU.fade_out_entity(store, this, this.unit.fade_time_after_death)

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			this.health.ignore_damage = true
			this.unit.blood_color = BLOOD_NONE
			U.bans_add(this.vis, this.shielded_extra_vis_bans)

			local cont, blocker = SU.y_enemy_walk_until_blocked(store, this, false)

			if not cont then
			-- block empty
			else
				if blocker then
					this.health.ignore_damage = nil
					this.unit.blood_color = BLOOD_RED
					U.bans_remove(this.vis, this.shielded_extra_vis_bans)

					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_163_0
					end

					while SU.can_melee_blocker(store, this, blocker) do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_163_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.eb_moloch = {}

function scripts.eb_moloch.update(this, store)
	local ha = this.timed_attacks.list[1]

	local function ready_to_horn()
		return enemy_ready_to_magic_attack(this, store, ha)
	end

	U.animation_start_default(this, "sitting", nil, store.tick_ts, true)

	this.phase = "sitting"
	this.phase_signal = nil
	this.health_bar.hidden = true
	while not this.phase_signal do
		coroutine.yield()
	end

	U.y_wait_unconditional(store, this.stand_up_wait_time)
	S:queue(this.stand_up_sound)
	U.y_animation_play(this, "raise", nil, store.tick_ts)

	this.health_bar.hidden = nil
	this.health.ignore_damage = nil
	U.bans_remove(this.vis, band(F_ALL, bnot(this.active_vis_bans)))
	ha.ts = store.tick_ts

	::label_165_0::

	while true do
		if this.health.dead then
			-- store.force_next_wave = true
			this.phase = "dead"

			-- LU.kill_all_enemies(store, true)
			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)

			-- LU.kill_all_enemies(store, true)
			this.phase = "death-complete"

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_horn() then
				local dest = V.vclone(this.pos)
				local af = this.render.sprites[1].flip_x and -1 or 1

				if ha.hit_offset then
					dest.x = dest.x + af * ha.hit_offset.x
					dest.y = dest.y + ha.hit_offset.y
				end

				local targets = U.find_soldiers_in_range(store.soldiers, dest, 0, ha.damage_radius, ha.vis_flags or 0, ha.vis_bans or 0)

				if not targets or #targets < ha.min_targets then
					SU.delay_attack(store, ha, 0.5)
				else
					SU.hide_modifiers(store, this, true)
					S:queue(ha.sound, ha.sound_args)
					U.animation_start_default(this, ha.animation, nil, store.tick_ts, false)

					if SU.y_enemy_wait(store, this, ha.hit_time) then
						goto label_165_0
					end

					targets = U.find_soldiers_in_range(store.soldiers, dest, 0, ha.damage_radius, ha.vis_flags or 0, ha.vis_bans or 0)

					if targets then
						for i = 1, #targets do
							local t = targets[i]
							local d = SU.create_attack_damage(ha, t.id, this)

							queue_damage(store, d)
						end
					end

					for _, f in pairs(ha.fx_list) do
						local fx_name, positions = unpack(f)

						for _, p in pairs(positions) do
							local xo, yo = unpack(p)
							local fx = E:create_entity(fx_name)

							fx.render.sprites[1].ts = store.tick_ts
							fx.pos.x = this.pos.x + xo * af
							fx.pos.y = this.pos.y + yo

							simulation:queue_insert_entity(fx)
						end
					end

					U.y_wait_unconditional(store, fts(12))
					SU.show_modifiers(store, this, true)
					U.y_animation_wait_default(this)

					ha.ts = store.tick_ts
				end
			end

			local cont, blocker = SU.y_enemy_walk_until_blocked(store, this, false, ready_to_horn)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_165_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_horn() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_165_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.eb_myconid = {}

function scripts.eb_myconid.update(this, store)
	local sa = this.timed_attacks.list[1]
	local si = 1

	local function ready_to_spore()
		return enemy_ready_to_magic_attack(this, store, sa) and this.nav_path.ni > sa.min_nodes
	end

	local function spawn_mushrooms(count, owner)
		local sp = E:create_entity(this.spawner_entity)

		sp.spawner.pi = this.nav_path.pi
		sp.spawner.spi = this.nav_path.spi
		sp.spawner.ni = this.nav_path.ni
		sp.spawner.random_cycle = {0, 1 / count}
		sp.spawner.count = count
		sp.spawner.owner_id = owner

		simulation:queue_insert_entity(sp)
	end

	sa.ts = store.tick_ts

	::label_168_0::

	while true do
		if this.health.dead then
			S:queue(this.sound_events.death)
			U.animation_start_default(this, "death", nil, store.tick_ts, false)
			U.y_wait_unconditional(store, this.on_death_spawn_wait)
			spawn_mushrooms(this.on_death_spawn_count, nil)
			signal.emit("boss-killed", this)
			SU.fade_out_entity(store, this, this.unit.fade_time_after_death)

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_spore() then
				local fx_wait, mod_wait, spawner_wait = unpack(sa.wait_times)

				S:queue(sa.sound)
				U.animation_start_default(this, "spores", nil, store.tick_ts, false)

				if SU.y_enemy_wait(store, this, fx_wait) then
					goto label_168_0
				end

				local fx = E:create_entity(sa.fx)

				fx.render.sprites[1].ts = store.tick_ts
				fx.pos = V.vclone(this.pos)

				if sa.fx_offset then
					fx.pos.x = fx.pos.x + sa.fx_offset.x
					fx.pos.y = fx.pos.y + sa.fx_offset.y
				end

				simulation:queue_insert_entity(fx)

				if SU.y_enemy_wait(store, this, mod_wait) then
					goto label_168_0
				end

				local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, sa.radius, sa.vis_flags, sa.vis_bans)

				if targets then
					for i = 1, #targets do
						local target = targets[i]
						local m = E:create_entity(sa.mod)

						m.modifier.target_id = target.id
						m.modifier.source_id = this.id

						simulation:queue_insert_entity(m)
					end
				end

				if SU.y_enemy_wait(store, this, spawner_wait) then
					goto label_168_0
				end

				spawn_mushrooms(sa.summon_counts[si] or sa.summon_counts[#sa.summon_counts], this.id)

				si = si + 1

				if SU.y_enemy_wait(store, this, sa.final_wait) then
					goto label_168_0
				end

				sa.ts = store.tick_ts
			end

			local cont, blocker = SU.y_enemy_walk_until_blocked(store, this, false, ready_to_spore)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_168_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_spore() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_168_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.eb_blackburn = {}

function scripts.eb_blackburn.update(this, store)
	local sa = this.timed_attacks.list[1]

	local function ready_to_smash()
		if not enemy_ready_to_magic_attack(this, store, sa) then
			return false
		end
		local towers = U.find_towers_in_range(store.towers, this.pos, sa, function(t)
			return t.tower.can_be_mod
		end)
		if towers then
			return true
		end
		if U.has_soldier_in_range(store.soldiers, this.pos, 0, sa.damage_radius, sa.vis_flags, sa.vis_bans) then
			return true
		end
		sa.ts = sa.ts + 0.1
		return false
	end

	sa.ts = store.tick_ts

	::label_172_0::

	while true do
		if this.health.dead then
			if store.gen_id == "kr1" and store.level_idx == 26 then
				LU.kill_all_enemies(store, true)
			end

			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)

			this.ui.can_click = false

			local megaspawner = LU.list_entities(store.entities, "mega_spawner")[1]

			if megaspawner then
				megaspawner.interrupt = true
			end

			if store.gen_id == "kr1" and store.level_idx == 26 then
				store.force_next_wave = true
			end

			U.animation_start_default(this, "death_end", nil, store.tick_ts, true)
			signal.emit("boss-killed", this)

			if store.gen_id == "kr1" and store.level_idx == 26 then
				LU.kill_all_enemies(store, true)
			end

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_smash() then
				U.animation_start_default(this, sa.animation, nil, store.tick_ts, false)
				S:queue(sa.sound, sa.sound_args)

				if SU.y_enemy_wait(store, this, sa.hit_time) then
					goto label_172_0
				end

				local a = E:create_entity(sa.aura_shake)

				simulation:queue_insert_entity(a)

				local af = this.render.sprites[1].flip_x
				local fx = E:create_entity(sa.fx)

				fx.pos = V.vclone(this.pos)
				fx.render.sprites[1].ts = store.tick_ts
				fx.pos.x = fx.pos.x + (af and -1 or 1) * sa.fx_offset.x
				fx.pos.y = fx.pos.y + (af and -1 or 1) * sa.fx_offset.y

				simulation:queue_insert_entity(fx)
				SU.insert_sprite(store, sa.hit_decal, fx.pos, af, fts(2))

				local towers = U.find_towers_in_range(store.towers, this.pos, sa, function(t)
					return t.tower.can_be_mod
				end)

				if towers then
					for i = 1, #towers do
						local tt = towers[i]
						local tm = E:create_entity(sa.mod_towers)

						tm.modifier.source_id = this.id
						tm.modifier.target_id = tt.id

						simulation:queue_insert_entity(tm)
					end
				end

				local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, sa.damage_radius, sa.vis_flags, sa.vis_bans)

				if targets then
					for i = 1, #targets do
						local t = targets[i]
						local d = E.assign_damage(sa.damage_type, math.random(sa.damage_min, sa.damage_max), this.id, t.id)

						queue_damage(store, d)

						local tm = E:create_entity(sa.mod)

						tm.modifier.source_id = this.id
						tm.modifier.target_id = t.id

						simulation:queue_insert_entity(tm)
					end
				end

				U.y_animation_wait_default(this)

				if SU.y_enemy_wait(store, this, sa.after_hit_wait) then
					goto label_172_0
				end

				sa.cooldown = sa.after_cooldown
				sa.ts = store.tick_ts
			end

			local cont, blocker = SU.y_enemy_walk_until_blocked(store, this, false, ready_to_smash)

			if not cont then
			-- block empty
			else
				if blocker and blocker.unit and not blocker.unit.is_stunned then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_172_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_smash() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_172_0
						end

						coroutine.yield()
					end
				else
					U.unblock_target(store, blocker)
				end

				coroutine.yield()
			end
		end
	end
end

scripts.mod_blackburn_tower = {}

function scripts.mod_blackburn_tower.update(this, store)
	local m = this.modifier
	local target = store.entities[m.target_id]

	if not target then
		simulation:queue_remove_entity(this)

		return
	end

	m.ts = store.tick_ts

	SU.tower_block_inc(target)

	this.pos.x, this.pos.y = target.pos.x, target.pos.y

	if this.tween then
		this.tween.disabled = false
		this.tween.reverse = false
		this.tween.ts = store.tick_ts
	end

	U.y_wait_unconditional(store, m.duration)

	if this.tween then
		this.tween.ts = store.tick_ts
		this.tween.reverse = true
	end

	SU.tower_block_dec(target)
	U.y_wait_unconditional(store, this.tween.props[1].keys[2][1])
	simulation:queue_remove_entity(this)
end

scripts.blackburn_aura = {}

function scripts.blackburn_aura.update(this, store)
	local last_ts = store.tick_ts
	local cg = store.count_groups[this.count_group_type]

	while true do
		local source = store.entities[this.aura.source_id]

		if not source or source.health.dead then
			simulation:queue_remove_entity(this)

			return
		end

		this.pos = source.pos

		if store.tick_ts - last_ts >= this.aura.cycle_time then
			last_ts = store.tick_ts

			local max_spawns = this.count_group_max - (cg[this.count_group_name] or 0)

			if max_spawns < 1 then
			-- block empty
			else
				local dead_soldiers = table.filter(store.soldiers, function(k, v)
					return v.soldier and v.health and v.health.dead and band(v.vis.bans or 0, F_SKELETON) == 0 and store.tick_ts - v.health.death_ts >= this.aura.cycle_time and U.is_inside_ellipse(v.pos, this.pos, this.aura.radius)
				end)

				dead_soldiers = table.slice(dead_soldiers, 1, max_spawns)

				local spii = math.random(1, 3)

				for _, dead in pairs(dead_soldiers) do
					local nearest_nodes = P:nearest_nodes(dead.pos.x, dead.pos.y, {source.nav_path.pi})

					if #nearest_nodes < 1 then
					-- block empty
					else
						local pi, _, ni = unpack(nearest_nodes[1])

						if not P:is_node_valid(pi, ni) then
						-- block empty
						else
							U.sprites_hide(dead)

							U.bans_add(dead.vis, F_SKELETON)

							local e = E:create_entity(this.aura.raise_entity)

							spii = km.zmod(spii + 1, 3)
							e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = pi, spii, ni
							e.enemy.gold = 0
							e.pos = V.vclone(dead.pos)
							e.render.sprites[1].name = "raise"

							E:add_comps(e, "count_group")

							e.count_group.name = this.count_group_name
							e.count_group.type = this.count_group_type

							simulation:queue_insert_entity(e)
						end
					end
				end
			end
		end

		coroutine.yield()
	end
end

scripts.eb_efreeti = {}

function scripts.eb_efreeti.get_info(this)
	return {
		damage_min = 500,
		damage_max = 800,
		type = STATS_TYPE_ENEMY,
		hp = this.health.hp,
		hp_max = this.health.hp_max,
		armor = this.health.armor,
		magic_armor = this.health.magic_armor,
		lives = this.enemy.lives_cost
	}
end

function scripts.eb_efreeti.insert(this, store)
	local next = P:next_entity_node(this, store.tick_length)

	if not next then
		log.debug("(%s) %s has no valid next node", this.id, this.template_name)

		return false
	end

	U.set_destination(this, next)

	if not this.pos or this.pos.x == 0 and this.pos.y == 0 then
		this.pos = P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)
	end

	return true
end

function scripts.eb_efreeti.update(this, store)
	local a_poly = this.attacks.list[1]
	local a_des = this.attacks.list[2]
	local a_sand = this.attacks.list[3]
	local a_spawn = this.attacks.list[4]
	local powers_ts = store.tick_ts
	local blocker

	local function do_death()
		local death_start_ts = store.tick_ts

		S:queue(this.sound_events.death)
		U.animation_start(this, "death", nil, store.tick_ts, false, 2)

		local image_x, image_y = 206, 198
		local anchor_x, anchor_y = 0.5, 0.1
		local fx_offsets_and_delays = {{v(127, 74), 1.1}, {v(78, 93), 1.2}, {v(108, 133), 1.3}, {v(96, 47), 1.4}, {v(76, 106), 1.5}, {v(129, 101), 1.6}, {v(136, 82), 1.7}, {v(101, 140), 1.8}, {v(79, 64), 1.9}}

		for _, p in pairs(fx_offsets_and_delays) do
			local pos, delay = unpack(p)
			local fx = E:create_entity("fx")

			fx.pos.x = this.pos.x + pos.x - image_x * anchor_x
			fx.pos.y = this.pos.y + pos.y - image_y * anchor_y
			fx.render.sprites[1].name = "efreeti_explosion"
			fx.render.sprites[1].ts = store.tick_ts + delay

			simulation:queue_insert_entity(fx)
		end

		while store.tick_ts - death_start_ts < 1.9 do
			coroutine.yield()
		end

		this.render.sprites[1].hidden = true

		while store.tick_ts - death_start_ts < 2.2 do
			coroutine.yield()
		end

		local lamp = E:create_entity("decal")

		lamp.render.sprites[1].loop = false
		lamp.render.sprites[1].anchor.y = 0.09
		lamp.render.sprites[1].name = "efreeti_lamp_fall"
		lamp.render.sprites[1].ts = store.tick_ts
		lamp.render.sprites[1].z = Z_EFFECTS
		lamp.pos.x, lamp.pos.y = this.pos.x, this.pos.y

		simulation:queue_insert_entity(lamp)

		while not U.animation_finished(this, 2) do
			coroutine.yield()
		end
	end

	local function spawn_efreeti_small(pos, subpath)
		local nodes = P:nearest_nodes(pos.x, pos.y)

		if #nodes > 0 then
			local pi, spi, ni = unpack(nodes[1])

			if subpath then
				spi = subpath
			end

			local e = E:create_entity("enemy_efreeti_small")

			e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = pi, spi, ni

			simulation:queue_insert_entity(e)

			local fx = E:create_entity("fx")

			fx.pos.x, fx.pos.y = pos.x, pos.y
			fx.render.sprites[1].name = "enemy_efreeti_small_raise"
			fx.render.sprites[1].ts = store.tick_ts
			fx.render.sprites[1].anchor.y = e.render.sprites[1].anchor.y
			fx.render.sprites[1].z = Z_OBJECTS
			fx.render.sprites[1].draw_order = 2

			simulation:queue_insert_entity(fx)
		else
			log.debug("no nodes nearby %s,%s to spanw enemy_efreeti_small", pos.x, pos.y)
		end
	end

	local function can_polymorph()
		for _, e in pairs(store.soldiers) do
			if not e.health.dead and band(e.vis.bans, F_POLYMORPH) == 0 and U.is_inside_ellipse(e.pos, this.pos, a_poly.max_range) and not U.is_inside_ellipse(e.pos, this.pos, a_poly.min_range) then
				return true
			end
		end

		return false
	end

	local function do_polymorph()
		local targets = table.filter(store.soldiers, function(_, e)
			return not e.health.dead and band(e.vis.bans, F_POLYMORPH) == 0 and U.is_inside_ellipse(e.pos, this.pos, a_poly.max_range) and not U.is_inside_ellipse(e.pos, this.pos, a_poly.min_range)
		end)

		for i = 1, math.min(#targets, a_poly.max_count) do
			local target = targets[i]
			local d = E.assign_damage(DAMAGE_EAT, 0, this.id, target.id)

			queue_damage(store, d)
			spawn_efreeti_small(target.pos)
		end
	end

	local function do_desintegrate()
		local targets = table.filter(store.soldiers, function(_, e)
			return not e.health.dead and U.is_inside_ellipse(e.pos, this.pos, a_des.max_range)
		end)

		for i = 1, math.min(#targets, a_des.max_count) do
			local target = targets[i]
			local d = E.assign_damage(bor(DAMAGE_DISINTEGRATE, DAMAGE_INSTAKILL), 0, this.id, target.id)

			queue_damage(store, d)
		end
	end

	local function can_sand()
		for _, e in pairs(store.towers) do
			if not e.tower_holder and not e.tower.blocked and V.dist2(e.pos.x, e.pos.y, this.pos.x, this.pos.y) < a_sand.max_range * a_sand.max_range then
				return true
			end
		end

		return false
	end

	local function do_sand()
		local towers = table.filter(store.towers, function(_, e)
			return not e.tower_holder and not e.tower.blocked and V.dist(e.pos.x, e.pos.y, this.pos.x, this.pos.y) < a_sand.max_range
		end)

		for i = 1, math.min(#towers, a_sand.max_count) do
			local t = towers[i]
			local m = E:create_entity(a_sand.mod)

			m.modifier.target_id = t.id
			m.modifier.source_id = this.id
			m.pos = t.pos

			simulation:queue_insert_entity(m)
		end
	end

	local function do_spawn(spawn_cycle)
		local places = this.health.hp < a_spawn.health_threshold and math.random(3, 4) or 2

		for i = 1, places do
			spawn_efreeti_small(a_spawn.coords[i], km.zmod(spawn_cycle, 3))
		end
	end

	this.phase = "spawn"
	this.health_bar.hidden = true
	local an, af = U.animation_name_facing_point(this, "idle", this.motion.dest)

	U.animation_start_default(this, an, af, store.tick_ts)

	this.render.sprites[1].ts = store.tick_ts
	this.render.sprites[3].ts = store.tick_ts

	U.y_wait_unconditional(store, 1.5)
	S:queue(this.sound_events.laugh)

	this.tween.disabled = true

	U.y_animation_play(this, "laugh", nil, store.tick_ts, 6)

	this.health_bar.hidden = false
	U.bans_remove(this.vis, band(F_ALL, bnot(this.vis.bans_in_battlefield)))
	this.phase = "loop"

	::label_235_0::

	while true do
		if this.health.dead then
			this.phase = "dead"

			LU.kill_all_enemies(store, true)
			do_death()
			simulation:queue_remove_entity(this)
			signal.emit("boss-killed", this)

			return
		end

		if this.unit.is_stunned then
			coroutine.yield()

			powers_ts = store.tick_ts
		else
			if store.tick_ts - powers_ts > this.attacks.cooldown then
				if math.random() < a_sand.chance then
					if can_sand() then
						S:queue(this.sound_events.sand)
						U.animation_start_default(this, a_sand.animation, nil, store.tick_ts)
						U.y_wait_unconditional(store, a_sand.shoot_time)

						if this.unit.is_stunned then
							goto label_235_0
						end

						do_sand()
						U.y_animation_wait(this, 2)
						S:queue(this.sound_events.laugh)
						U.y_animation_play(this, "laugh", nil, store.tick_ts, 6)

						goto label_235_1
					end
				elseif math.random() < a_poly.chance and can_polymorph() then
					S:queue(this.sound_events.polymorph, {
						delay = fts(15)
					})
					U.animation_start_default(this, a_poly.animation, nil, store.tick_ts, false)
					U.y_wait_unconditional(store, a_poly.hit_time)

					if this.unit.is_stunned then
						goto label_235_0
					end

					do_polymorph()
					U.y_animation_wait(this, 2)

					goto label_235_1
				end

				S:queue(this.sound_events.spawn, {
					delay = fts(15)
				})
				U.animation_start_default(this, a_spawn.animation, nil, store.tick_ts, false)

				for i = 1, a_spawn.max_count do
					U.y_wait_unconditional(store, a_spawn.spawn_time)

					if this.unit.is_stunned then
						goto label_235_0
					end

					do_spawn(i)
				end

				U.y_animation_wait(this, 2)

				::label_235_1::

				powers_ts = store.tick_ts
			end

			blocker = U.get_blocker(store, this)

			if blocker and SU.y_wait_for_blocker(store, this, blocker) then
				S:queue(this.sound_events.desintegrate, {
					delay = fts(15)
				})
				U.animation_start_default(this, "attack", nil, store.tick_ts, false)
				U.y_wait_unconditional(store, a_des.hit_time)

				if this.unit.is_stunned then
					goto label_235_0
				end

				do_desintegrate()
				U.y_animation_wait(this, 2)
			end

			if not U.get_blocker(store, this) then
				if not SU.y_enemy_walk_step_default(store, this) then
					return
				end
			else
				coroutine.yield()
			end
		end
	end
end

scripts.eb_gorilla = {}

function scripts.eb_gorilla.insert(this, store)
	if this.melee then
		this.melee.order = U.attack_order(this.melee.attacks)
	end

	return true
end

function scripts.eb_gorilla.update(this, store)
	local a_spawn = this.attacks.list[1]
	local a_heal = this.attacks.list[2]
	local a_ranged = this.attacks.list[3]
	local on_tower = false
	local on_tower_ts, blocker

	local function y_jump(from, to, flight_time)
		local from = V.vclone(from)
		local g = -0.9 / (fts(1) * fts(1))

		if not flight_time then
			local dist = V.dist(to.x, to.y, from.x, from.y)

			flight_time = fts(23 + math.floor(dist * 1 / 60))
		end

		local speed = SU.initial_parabola_speed(from, to, flight_time, g)
		local ts = store.tick_ts
		local warped_time = (store.tick_ts - ts) * 2

		while warped_time <= flight_time do
			this.pos.x, this.pos.y = SU.position_in_parabola(warped_time, from, speed, g)

			coroutine.yield()

			warped_time = (store.tick_ts - ts) * 2
		end

		this.pos.x, this.pos.y = to.x, to.y

		coroutine.yield()
	end

	local enter_from = V.vclone(this.pos)
	local enter_to = P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)

	U.animation_start_default(this, "fly", nil, store.tick_ts, true)

	this.render.sprites[1].z = Z_OBJECTS_SKY

	y_jump(enter_from, enter_to, 1)

	this.render.sprites[1].z = Z_OBJECTS

	S:queue(this.sound_events.drop_from_sky)
	U.y_animation_play(this, "jump_down_end", nil, store.tick_ts)
	S:queue(a_spawn.sound)
	U.y_animation_play(this, "call", nil, store.tick_ts)

	a_spawn.ts = store.tick_ts
	a_heal.ts = store.tick_ts
	a_ranged.ts = store.tick_ts
	on_tower_ts = store.tick_ts

	::label_249_0::

	while true do
		if this.health.dead then
			S:queue(this.sound_events.death)
			LU.kill_all_enemies(store, true)
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)

			return
		end

		if this.unit.is_stunned then
			coroutine.yield()
		else
			if on_tower then
				if store.tick_ts - on_tower_ts > this.on_tower_time then
					local left_side = this.nav_path.pi == 1

					if not left_side then
						this.nav_path.ni = this.nav_path.ni + this.jump_down_advance_nodes
					end

					U.bans_add(this.vis, F_FREEZE)

					U.y_animation_play(this, "jump_down_start", nil, store.tick_ts)
					U.animation_start_default(this, "fly", left_side, store.tick_ts, true)

					this.render.sprites[1].z = Z_OBJECTS_SKY

					y_jump(this.pos, P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni))

					this.render.sprites[1].z = Z_OBJECTS
					this.render.sprites[1].sort_y_offset = nil

					S:queue(this.sound_events.drop_from_sky)
					U.y_animation_play(this, "jump_down_end", nil, store.tick_ts)

					on_tower = false
					U.bans_remove(this.vis, F_BLOCK)
					U.bans_remove(this.vis, F_FREEZE)
					a_spawn.ts = store.tick_ts

					goto label_249_0
				end

				if store.tick_ts - this.idle_flip.ts > this.idle_flip.cooldown then
					this.idle_flip.ts = store.tick_ts
					U.bans_add(this.vis, F_FREEZE)

					U.y_animation_play(this, "tower_flip_start", nil, store.tick_ts)

					local left_side = this.nav_path.pi == 1

					if left_side then
						this.pos.x, this.pos.y = this.tower_pos_right.x, this.tower_pos_right.y
						this.nav_path.pi = 2
					else
						this.pos.x, this.pos.y = this.tower_pos_left.x, this.tower_pos_left.y
						this.nav_path.pi = 1
					end

					this.render.sprites[1].flip_x = left_side

					U.y_animation_play(this, "tower_flip_end", nil, store.tick_ts)

					U.bans_remove(this.vis, F_FREEZE)
				end

				if store.tick_ts - a_ranged.ts > a_ranged.cooldown then
					local left_side = this.nav_path.pi == 1
					local target = U.find_random_target(store.entities, this.pos, a_ranged.min_range, a_ranged.max_range, a_ranged.vis_flags, a_ranged.vis_bans, function(e)
						return e and e.pos and (left_side and e.pos.x < this.pos.x or not left_side and e.pos.x > this.pos.x)
					end)

					if target then
						a_ranged.ts = store.tick_ts

						U.animation_start_default(this, "throw_barrel", nil, store.tick_ts)
						U.y_wait_unconditional(store, a_ranged.shoot_time)

						if this.unit.is_stunned then
							goto label_249_0
						end

						local bullet = E:create_entity(a_ranged.bullet)
						local offset = a_ranged.bullet_start_offset[1]

						bullet.pos.x, bullet.pos.y = this.pos.x + (left_side and -1 or 1) * offset.x, this.pos.y + offset.y
						bullet.bullet.from = V.vclone(bullet.pos)
						bullet.bullet.to = v(target.pos.x, target.pos.y)
						bullet.bullet.target_id = target.id
						bullet.bullet.rotation_speed = bullet.bullet.rotation_speed * (left_side and 1 or -1)

						simulation:queue_insert_entity(bullet)
						U.y_animation_wait_default(this)
					end
				end
			else
				if store.tick_ts - a_spawn.ts > a_spawn.cooldown then
					a_spawn.ts = store.tick_ts

					S:queue(a_spawn.sound)
					U.y_animation_play(this, "call", nil, store.tick_ts)

					if this.unit.is_stunned then
						goto label_249_0
					end

					for i = 1, a_spawn.max_count do
						local pi = math.random() < 0.5 and 1 or 2
						local area = math.random() < 0.7 and 1 or 2
						local right_side = pi == 2
						local node_min, node_max = unpack(a_spawn.spawn_node_ranges[pi][area])
						local ni = math.random(node_min, node_max)
						local spi = math.random(1, 3)
						local dest = P:node_pos(pi, spi, ni)
						local e = E:create_entity(a_spawn.entity)

						e.pos = right_side and v(store.visible_coords.right, dest.y) or v(store.visible_coords.left, dest.y)
						e.render.sprites[1].flip_x = right_side
						e.spawn_dest = dest
						e.delay = 0.3 * (i - 1)

						simulation:queue_insert_entity(e)
					end

					a_spawn.ts = store.tick_ts

					coroutine.yield()

					if this.unit.is_stunned then
						goto label_249_0
					end

					if this.health.dead then
						goto label_249_0
					end

					local other_pi = this.nav_path.pi == 1 and 2 or 1

					if #P:path(other_pi, 1) - this.nav_path.ni > this.nodes_limit then
						U.unblock_all(store, this)

						U.bans_add(this.vis, F_BLOCK)
						U.bans_add(this.vis, F_FREEZE)

						local fx = E:create_entity("fx_gorilla_boss_jump_smoke")

						fx.pos = V.vclone(this.pos)
						fx.render.sprites[1].ts = store.tick_ts + 0.45

						simulation:queue_insert_entity(fx)

						local right_side = this.nav_path.pi == 2

						U.y_animation_play(this, "jump", right_side, store.tick_ts, 1)
						S:queue(this.sound_events.jump_to_tower)
						U.animation_start_default(this, "fly", right_side, store.tick_ts, true)

						this.render.sprites[1].z = Z_OBJECTS_SKY

						if right_side then
							y_jump(this.pos, this.tower_pos_right)
						else
							y_jump(this.pos, this.tower_pos_left)
						end

						this.render.sprites[1].z = Z_OBJECTS
						this.render.sprites[1].sort_y_offset = -35

						U.y_animation_play(this, "jump_reach", right_side, store.tick_ts, 1)

						on_tower = true
						on_tower_ts = store.tick_ts
						this.idle_flip.ts = store.tick_ts
						U.bans_remove(this.vis, F_FREEZE)

						goto label_249_0
					end
				end

				if store.tick_ts - a_heal.ts > a_heal.cooldown and this.health.hp / this.health.hp_max < 0.9 then
					a_heal.ts = store.tick_ts
					U.heal(this, a_heal.points)

					S:queue(a_heal.sound)

					local fx = E:create_entity("fx_gorilla_boss_heal")

					fx.pos = this.pos
					fx.render.sprites[1].ts = store.tick_ts
					fx.render.sprites[1].flip_x = this.render.sprites[1].flip_x

					simulation:queue_insert_entity(fx)
					U.y_animation_play(this, "heal", nil, store.tick_ts)

					goto label_249_0
				end

				blocker = U.get_blocker(store, this)

				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_249_0
					end

					while SU.can_melee_blocker(store, this, blocker) do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_249_0
						end

						coroutine.yield()
					end
				end

				if not U.get_blocker(store, this) then
					if not SU.y_enemy_walk_step_default(store, this) then
						return
					end

					goto label_249_0
				end
			end

			coroutine.yield()
		end
	end
end

scripts.eb_umbra = {}

function scripts.eb_umbra.get_info(this)
	local b = E:get_template("ray_umbra")
	local min, max = b.bullet.damage_min, b.bullet.damage_max

	return {
		type = STATS_TYPE_ENEMY,
		hp = this.health.hp,
		hp_max = this.health.hp_max,
		damage_min = 2 * min,
		damage_max = 2 * max,
		armor = this.health.armor,
		magic_armor = this.health.magic_armor,
		lives = this.enemy.lives_cost
	}
end

function scripts.eb_umbra.insert(this, store)
	this.health_bar.black_bar_hp = this.health.hp_max

	return true
end

function scripts.eb_umbra.update(this, store)
	local as = this.attacks.list[1]
	local at = this.attacks.list[2]
	local ars = this.attacks.list[3]
	local art = this.attacks.list[4]
	local ap = this.attacks.list[5]
	local taunt = this.taunt
	local is_in_pieces = false
	local is_at_home = true
	local pieces = {}
	local max_pieces = 10
	local pieces_alive = max_pieces
	local death_cycles = 0
	local teleport_jumps = 0
	local last_jump_center = false
	local last_ray_towers_inner = false
	local piece_arrival_node = 4
	local hp_per_piece = this.health.hp_max / max_pieces
	local body_sid = 1
	local eyes_sid = 2
	local home_node = this.home_node

	local function update_cooldowns()
		if is_at_home then
			as.cooldown = as.cooldowns.at_home[pieces_alive]
			at.cooldown = at.cooldowns.at_home[pieces_alive]
			art.cooldown = art.cooldowns.at_home[pieces_alive]
		else
			as.cooldown = as.cooldowns.on_battlefield[pieces_alive]
			at.cooldown = at.cooldowns.on_battlefield[pieces_alive]
			art.cooldown = art.cooldowns.on_battlefield[pieces_alive]
		end

		as.ts = store.tick_ts
		at.ts = store.tick_ts
		art.ts = store.tick_ts
	end

	local function y_shoot_rays(attack, target, to_offset_y, fake_shot)
		to_offset_y = to_offset_y or 0
		this.render.sprites[eyes_sid].hidden = false

		local start_ts = store.tick_ts

		S:queue(attack.sound)
		U.animation_start(this, attack.animation, nil, store.tick_ts, false, eyes_sid)

		while store.tick_ts - start_ts < attack.shoot_time do
			coroutine.yield()
		end

		for _, o in pairs(attack.bullet_start_offset) do
			local r = E:create_entity(attack.bullet)

			r.bullet.from = v(this.pos.x + o.x, this.pos.y + o.y)
			r.bullet.to = v(target.pos.x, target.pos.y + to_offset_y)
			r.bullet.source_id = this.id
			r.bullet.target_id = target.id
			r.pos = V.vclone(r.bullet.from)

			if fake_shot then
				r.bullet.hit_fx = "fx_ray_umbra_explosion_smoke"
				r.bullet.damage_type = DAMAGE_NONE
			end

			simulation:queue_insert_entity(r)
		end

		while not U.animation_finished(this, eyes_sid) do
			coroutine.yield()
		end

		this.render.sprites[eyes_sid].hidden = true
	end

	local function show_taunt(idx, duration, flip_x)
		return shoutbox.show(store, {
			world = taunt.world,
			text = _(string.format(taunt.format, idx)),
			pos = flip_x and taunt.left_pos or taunt.right_pos,
			flip_x = flip_x,
			duration = duration,
			font_size = idx == 1 and 24 or idx == 2 and 23 or 18
		})
	end

	update_cooldowns()

	this.nav_path = home_node
	this.pos = P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)
	this.phase = "intro"

	U.animation_start(this, "idle", nil, store.tick_ts, true, body_sid)
	U.y_wait_unconditional(store, fts(113))

	local off = v(90, 8)
	local fake_target = {}
	local guy = store.level.guy

	fake_target.id = guy.id
	fake_target.pos = v(guy.pos.x + off.x, guy.pos.y + off.y)

	y_shoot_rays(ars, fake_target, nil, true)
	U.y_wait_unconditional(store, 0.6)
	show_taunt(1, 2)
	U.y_wait_unconditional(store, 2)
	show_taunt(2, 2)
	U.y_wait_unconditional(store, 2)
	show_taunt(3, 2)
	U.y_wait_unconditional(store, 2)

	this.health_bar.hidden = false
	this.phase = "loop"

	update_cooldowns()

	local force_taunt

	while true do
		if is_in_pieces then
			local callback_pieces = ap.callback_pieces[km.clamp(1, 3, death_cycles)]

			while store.tick_ts - ap.ts < ap.cooldown do
				coroutine.yield()

				for i = #pieces, 1, -1 do
					local p = pieces[i]

					if pieces_alive <= callback_pieces then
						goto label_254_0
					elseif piece_arrival_node > P:nodes_to_goal(p.nav_path.pi, p.nav_path.spi, p.nav_path.ni) then
						goto label_254_0
					elseif p.health.dead then
						pieces_alive = pieces_alive - 1

						table.remove(pieces, i)
						log.debug("died %s,  alive:%s, pieces:%s", p.id, pieces_alive, #pieces)
					end
				end
			end

			::label_254_0::

			for i = 1, #pieces do
				local p = pieces[i]

				U.unblock_all(store, p)
				SU.remove_modifiers(store, p)

				U.update_max_speed(p, p.motion.max_speed_called)

				SU.stun_dec(p, true)

				U.bans_add(p.vis, F_ALL)
				p.health.immune_to = DAMAGE_ALL
				p.health_bar.hidden = true
				p.health.dead = false
				p.health.hp = p.health.hp_max
				p.render.sprites[1].hidden = false
				p.call_back = true

				if not p.main_script.co then
					log.debug("rebooting umbra_piece coroutine")

					p.main_script.runs = 1
				end
			end

			local recovered_hp = 0
			local pieces_returned = {}
			local recover_pos = P:node_pos(home_node.pi, 1, P:get_end_node(home_node.pi) - piece_arrival_node)

			while #pieces > 0 do
				for i = #pieces, 1, -1 do
					local p = pieces[i]

					if piece_arrival_node > P:nodes_to_goal(p.nav_path.pi, p.nav_path.spi, p.nav_path.ni) then
						table.remove(pieces, i)
						table.insert(pieces_returned, p)

						recovered_hp = recovered_hp + hp_per_piece
						U.update_max_speed(p, 0)

						S:queue("FrontiersFinalBossPiecesRegroup")

						if this.render.sprites[1].hidden and #pieces_returned == 2 then
							for _, pr in pairs(pieces_returned) do
								pr.recovered = true
								pr.health.dead = true
								pr.pos = V.vclone(recover_pos)
							end

							this.render.sprites[1].hidden = false
							this.render.sprites[1].scale = v(0.5, 0.5)

							U.animation_start_default(this, "ball_idle", nil, store.tick_ts, true)
						elseif #pieces_returned > 2 then
							local scale = this.render.sprites[1].scale.x

							scale = km.clamp(0.5, 1, scale + 0.1)
							this.render.sprites[1].scale.x = scale
							this.render.sprites[1].scale.y = scale
							p.recovered = true
							p.health.dead = true
							p.pos = V.vclone(recover_pos)
						end
					end
				end

				coroutine.yield()
			end

			log.debug("waiting for fuse")
			U.y_wait_unconditional(store, 0.5)
			log.debug("transform")
			S:queue("FrontiersFinalBossRespawn")

			this.render.sprites[1].scale.x = 1
			this.render.sprites[1].scale.y = 1

			U.y_animation_play(this, "transform", nil, store.tick_ts, 1)

			pieces_alive = #pieces_returned
			this.health.hp = recovered_hp
			this.health.hp_max = recovered_hp
			this.health.dead = false
			this.health.immune_to = DAMAGE_NONE
			this.health_bar.hidden = false
			local _old_bans = this.vis.bans
			U.bans_add(this.vis, band(this.vis.bans_at_home, bnot(_old_bans)))
			U.bans_remove(this.vis, band(_old_bans, bnot(this.vis.bans_at_home)))
			is_in_pieces = false

			update_cooldowns()

			force_taunt = true

			U.animation_start(this, "idle", nil, store.tick_ts, true, body_sid)
		else
			if this.health.dead then
				LU.kill_all_enemies(store, true)
				SU.remove_modifiers(store, this)
				U.unblock_all(store, this)

				if pieces_alive < ap.min_pieces_to_respawn then
					this.phase = "death-animation"

					S:stop_all()
					S:queue("FrontiersFinalBossDeath")

					local fx_explosions = {
						{v(99, 103), 0},
						{v(99, 103), 0.9},
						{v(99, 103), 1.8},
						{v(99, 103), 2.7},
						{v(134, 54), 0.13},
						{v(134, 54), 1.03},
						{v(134, 54), 1.93},
						{v(134, 54), 2.83},
						{v(147, 104), 0.26},
						{v(147, 104), 1.16},
						{v(147, 104), 2.06},
						{v(147, 104), 2.96},
						{v(68, 78), 0.4},
						{v(68, 78), 1.3},
						{v(68, 78), 2.2},
						{v(68, 78), 3.1},
						{v(169, 76), 0.56},
						{v(169, 76), 1.46},
						{v(169, 76), 2.33},
						{v(118, 89), 0.73},
						{v(118, 89), 1.63},
						{v(118, 89), 2.5}
					}
					local fx_rays = {{v(119, 88), 0.96}, {v(119, 88), 1.2}, {v(119, 88), 1.43}, {v(119, 88), 1.63}, {v(119, 88), 1.86}}

					U.animation_start_default(this, "death", nil, store.tick_ts, true)
					U.y_wait_unconditional(store, 3)

					local image_x, image_y = 238, 176
					local anchor_x, anchor_y = 0.5, 0.18

					for _, p in pairs(fx_explosions) do
						local pos, delay = unpack(p)
						local fx = E:create_entity("fx")

						fx.pos.x = this.pos.x + pos.x - image_x * anchor_x
						fx.pos.y = this.pos.y + pos.y - image_y * anchor_y
						fx.render.sprites[1].name = "umbra_death_explosion"
						fx.render.sprites[1].ts = store.tick_ts + delay

						simulation:queue_insert_entity(fx)
					end

					for _, p in pairs(fx_rays) do
						local pos, delay = unpack(p)
						local fx = E:create_entity("fx")

						fx.pos.x = this.pos.x + pos.x - image_x * anchor_x
						fx.pos.y = this.pos.y + pos.y - image_y * anchor_y
						fx.render.sprites[1].name = "umbra_death_rays"
						fx.render.sprites[1].ts = store.tick_ts + delay

						simulation:queue_insert_entity(fx)
					end

					local pos, delay = v(119, 85), 2.3
					local fx = E:create_entity("fx")

					fx.pos.x = this.pos.x + pos.x - image_x * anchor_x
					fx.pos.y = this.pos.y + pos.y - image_y * anchor_y
					fx.render.sprites[1].name = "umbra_death_blast_long"
					fx.render.sprites[1].ts = store.tick_ts + delay

					simulation:queue_insert_entity(fx)
					U.y_wait_unconditional(store, 2.5)

					local pos = v(119, 80)
					local fx = E:create_entity("fx_umbra_white_circle")

					fx.pos.x = this.pos.x + pos.x - image_x * anchor_x
					fx.pos.y = this.pos.y + pos.y - image_y * anchor_y
					fx.render.sprites[1].ts = store.tick_ts

					simulation:queue_insert_entity(fx)
					U.y_wait_unconditional(store, 1)

					this.phase = "dead"

					simulation:queue_remove_entity(this)
					signal.emit("boss-killed", this)

					return
				else
					S:queue("FrontiersFinalBossExplode")

					this.health_bar.hidden = true
					this.health.immune_to = DAMAGE_ALL
					ap.ts = store.tick_ts

					local fx = E:create_entity("fx_umbra_death_blast")

					fx.render.sprites[1].name = "short"
					fx.render.sprites[1].ts = store.tick_ts
					fx.pos.x, fx.pos.y = this.pos.x, this.pos.y

					simulation:queue_insert_entity(fx)

					pieces = {}

					for i = 1, pieces_alive do
						local p = E:create_entity(ap.payload_entity)

						p.nav_path.pi = table.random(ap.dest_pi)
						p.nav_path.spi = math.random(1, 3)
						p.nav_path.ni = math.random(P:get_start_node(p.nav_path.pi) + ap.initial_ni, P:get_end_node(p.nav_path.pi) - ap.limit_ni)
						p.pos = P:node_pos(p.nav_path.pi, p.nav_path.spi, p.nav_path.ni)

						if death_cycles > 0 then
							p.piece_respawn_delay = p.piece_respawn_delay_repeating
						end

						table.insert(pieces, p)

						local s = E:create_entity(ap.entity)

						s.pos.x, s.pos.y = this.pos.x, this.pos.y
						s.pos.x = s.pos.x + math.random(ap.start_offset_x[1], ap.start_offset_x[2])
						s.pos.y = s.pos.y + math.random(ap.start_offset_y[1], ap.start_offset_y[2])
						s.bullet.from = V.vclone(s.pos)
						s.bullet.to = V.vclone(p.pos)

						local dist = V.dist(s.bullet.from.x, s.bullet.from.y, s.bullet.to.x, s.bullet.to.y)

						s.bullet.flight_time = s.bullet.flight_time + fts(dist / 30)
						s.bullet.hit_payload = p
						s.render.sprites[1].ts = store.tick_ts

						simulation:queue_insert_entity(s)
					end

					U.y_animation_play(this, "explode", nil, store.tick_ts, 1)

					this.render.sprites[1].hidden = true
					this.nav_path = home_node
					this.pos = P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)
					local _old_bans = this.vis.bans
					U.bans_add(this.vis, band(this.vis.bans_in_pieces, bnot(_old_bans)))
					U.bans_remove(this.vis, band(_old_bans, bnot(this.vis.bans_in_pieces)))
					is_at_home = true
					is_in_pieces = true
					death_cycles = death_cycles + 1

					goto label_254_2
				end
			end

			if is_at_home and (force_taunt or store.tick_ts - taunt.ts > taunt.cooldown) and store.tick_ts - at.ts < at.cooldown - 2 then
				force_taunt = nil

				local i = math.random(taunt.start_idx, taunt.end_idx)
				local t = show_taunt(i, taunt.duration, math.random() < 0.5)

				taunt.ts = store.tick_ts + taunt.duration
				taunt.last_id = t.id
			end

			if not this.render.sprites[1].sync_flag or this.render.sprites[1].runs == 0 then
			-- block empty
			else
				if as.cooldown > 0 and store.tick_ts - as.ts > as.cooldown then
					S:queue("FrontiersFinalBossPortal")
					U.animation_start(this, as.animation, nil, store.tick_ts, false, body_sid)

					local nleft = table.random(as.nodes_left)
					local nright = table.random(as.nodes_right)
					local nodes = {nleft, nright}

					for _, n in pairs(nodes) do
						local s = E:create_entity(as.entity)

						s.pos = P:node_pos(n[1].pi, n[1].spi, n[1].ni)
						s.spawner.allowed_nodes = n
						s.spawner.count = as.count_min + math.floor((max_pieces - pieces_alive) * as.add_per_missing_piece)

						simulation:queue_insert_entity(s)
					end

					while not U.animation_finished(this, body_sid) and not this.health.dead do
						coroutine.yield()
					end

					as.ts = store.tick_ts

					goto label_254_1
				end

				if store.tick_ts - at.ts > at.cooldown then
					this.health_bar.hidden = true
					this.health.ignore_damage = true

					S:queue("FrontiersFinalBossTeleport")
					U.y_animation_play(this, "teleport_out", nil, store.tick_ts, 1, body_sid)
					U.unblock_all(store, this)

					local jump_node

					if is_at_home then
						teleport_jumps = teleport_jumps + 1

						local idx

						if last_jump_center and teleport_jumps <= at.max_side_jumps then
							idx = math.random(2, 3)
							last_jump_center = false
						else
							idx = 1
							last_jump_center = true
						end

						jump_node = at.nodes_battlefield[idx]
						is_at_home = false
					-- if taunt.last_id and store.entities[last_id] then
					--     simulation:queue_remove_entity(store.entities[last_id])
					--     taunt.last_id = nil
					-- end
					else
						jump_node = home_node
						is_at_home = true
						force_taunt = true
					end

					this.nav_path = jump_node
					this.pos = P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)
					local _target_bans = is_at_home and this.vis.bans_at_home or this.vis.bans_in_battlefield
					local _old_bans = this.vis.bans
					U.bans_add(this.vis, band(_target_bans, bnot(_old_bans)))
					U.bans_remove(this.vis, band(_old_bans, bnot(_target_bans)))

					U.y_animation_play(this, "teleport_in", nil, store.tick_ts, 1, body_sid)

					this.health_bar.hidden = false
					this.health.ignore_damage = is_at_home

					update_cooldowns()

					at.ts = store.tick_ts

					goto label_254_1
				end

				if art.cooldown > 0 and store.tick_ts - art.ts > art.cooldown then
					local start_ts = store.tick_ts
					local inner, outer = {}, {}

					for _, e in pairs(store.towers) do
						if not e.tower_holder and not e.tower.blocked and (not is_at_home or not table.contains(art.lower_towers, e.tower.holder_id)) and e.pos.y < this.pos.y then
							if table.contains(art.inner_towers, e.tower.holder_id) then
								table.insert(inner, e)
							else
								table.insert(outer, e)
							end
						end
					end

					local set

					if last_ray_towers_inner then
						set = #outer > 0 and outer or inner
					else
						set = #inner > 0 and inner or outer
					end

					last_ray_towers_inner = set == inner

					if #set > 0 then
						log.debug("Umbra ray set: %s\n outer:%s\n inner:%s", getdump(table.map(set, function(k, v)
							return v.tower.holder_id
						end)), getdump(table.map(outer, function(k, v)
							return v.tower.holder_id
						end)), getdump(table.map(inner, function(k, v)
							return v.tower.holder_id
						end)))

						local target = set[math.random(1, #set)]

						S:queue("VeznanHoldCast")
						y_shoot_rays(art, target, 20)

						art.ts = start_ts + 2
					else
						art.ts = store.tick_ts - art.cooldown + 1
					end

					goto label_254_1
				end

				if store.tick_ts - ars.ts > ars.cooldown then
					local target = U.find_nearest_soldier(store.soldiers, this.pos, ars.min_range, ars.max_range, ars.vis_flags, ars.vis_bans, function(t)
						return t.pos.y - 10 < this.pos.y
					end)

					if target then
						y_shoot_rays(ars, target)

						ars.ts = store.tick_ts
					else
						ars.ts = store.tick_ts - ars.cooldown + 0.5
					end
				end

				::label_254_1::

				U.animation_start(this, "idle", nil, store.tick_ts, true, body_sid)
			end
		end

		::label_254_2::

		coroutine.yield()
	end
end

scripts.umbra_portal = {}

function scripts.umbra_portal.update(this, store)
	local sp = this.spawner
	local spawn_ts

	if sp.animation_start then
		U.y_animation_play(this, sp.animation_start, nil, store.tick_ts, false)
	end

	if sp.animation_loop then
		U.animation_start_default(this, sp.animation_loop, nil, store.tick_ts, true)
	end

	for i = 1, sp.count do
		if sp.interrupt then
			break
		end

		local no = table.random(sp.allowed_nodes)
		local spawn = E:create_entity(sp.entity)

		spawn.nav_path.pi = no.pi
		spawn.nav_path.spi = km.zmod(i, 3)
		spawn.nav_path.ni = no.ni + math.random(-sp.ni_var, sp.ni_var)
		spawn.unit.spawner_id = this.id
		spawn.pos = P:node_pos(spawn.nav_path.pi, spawn.nav_path.spi, spawn.nav_path.ni)

		simulation:queue_insert_entity(spawn)

		if sp.spawn_fx then
			local fx = E:create_entity(sp.spawn_fx)
			fx.pos.x, fx.pos.y = spawn.pos.x, spawn.pos.y - 1
			fx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(fx)
		end

		spawn_ts = store.tick_ts

		while store.tick_ts - spawn_ts < sp.cycle_time do
			if sp.interrupt then
				goto label_262_0
			end

			coroutine.yield()
		end
	end

	::label_262_0::

	if sp.animation_end then
		U.y_animation_play(this, sp.animation_end, nil, store.tick_ts, 1)
	end

	simulation:queue_remove_entity(this)
end

scripts.enemy_umbra_piece = {}

function scripts.enemy_umbra_piece.update(this, store)
	this.health_bar.hidden = true
	U.y_animation_play(this, "fall", nil, store.tick_ts, 1)
	U.y_wait_unconditional(store, this.piece_respawn_delay)
	S:queue(this.sound_events.raise)
	U.y_animation_play(this, "raise", nil, store.tick_ts, 1)

	U.bans_remove(this.vis, band(F_ALL, bnot(this.vis.bans_walking)))
	this.health_bar.hidden = false
	::label_263_0::

	this.call_back = false

	U.animation_start_default(this, "idle", nil, store.tick_ts, true)

	::label_263_1::

	while true do
		if this.recovered then
			U.y_animation_play(this, "fuse", nil, store.tick_ts, 1)
			simulation:queue_remove_entity(this)

			return
		end

		if this.health.dead then
			coroutine.yield()

			if this.call_back then
				goto label_263_0
			end

			SU.y_enemy_death(store, this)

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			local cont, blocker = SU.y_enemy_walk_until_blocked_off__ignore_soldiers__func(store, this)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_263_1
					end

					while SU.can_melee_blocker(store, this, blocker) do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_263_1
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.umbra_guy = {}

function scripts.umbra_guy.update(this, store)
	local at = this.attacks.list[1]
	local taunt = this.taunt
	local last_lives = store.lives

	local function show_taunt(idx, duration)
		return shoutbox.show(store, {
			world = taunt.world,
			text = _(string.format(taunt.format, idx)),
			pos = taunt.normal_pos,
			duration = duration
		})
	end

	U.animation_start_default(this, "taunt", nil, store.tick_ts, true)

	while this.phase ~= "intro" do
		coroutine.yield()
	end

	show_taunt(1, 4)
	U.y_wait_unconditional(store, 4)
	show_taunt(2, 4)
	U.y_wait_unconditional(store, 4)

	at.ts = store.tick_ts
	taunt.ts = store.tick_ts
	this.phase = "intro-finished"

	while true do
		if this.phase == "death" then
			this.phase = "death-started"

			show_taunt(50, 3)
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			U.y_wait_unconditional(store, 4.1)
			U.animation_start_default(this, "death", nil, store.tick_ts, false)
			U.y_wait_unconditional(store, fts(49))

			local t = show_taunt(0, fts(58))

			t.pos.x, t.pos.y = taunt.death_pos.x, taunt.death_pos.y

			U.y_animation_wait_default(this)
			simulation:queue_remove_entity(this)

			return
		end

		if last_lives ~= store.lives and store.tick_ts - taunt.ts > taunt.cooldown * 0.5 then
			last_lives = store.lives

			local i = math.random(taunt.lost_life_idx[1], taunt.lost_life_idx[2])
			show_taunt(i, taunt.duration)

			U.animation_start_default(this, "taunt", nil, store.tick_ts, true)
			U.y_wait_unconditional(store, taunt.duration)

			taunt.ts = store.tick_ts

			if store.tick_ts - at.ts + 2 > at.cooldown then
				at.ts = at.ts + 2
			end

			goto label_264_0
		end

		if store.tick_ts - taunt.ts > taunt.cooldown then
			local i = math.random(taunt.normal_idx[1], taunt.normal_idx[2])
			show_taunt(i, taunt.duration)

			U.animation_start_default(this, "taunt", nil, store.tick_ts, true)
			U.y_wait_unconditional(store, taunt.duration)

			taunt.ts = store.tick_ts

			if store.tick_ts - at.ts + 2 > at.cooldown then
				at.ts = at.ts + 2
			end

			goto label_264_0
		end

		if store.wave_group_number > 0 and store.tick_ts - at.ts > at.cooldown then
			local target = U.find_random_target(store.entities, this.pos, 0, at.max_range, at.vis_flags, at.vis_bans)

			if not target then
			-- block empty
			else

				log.debug(">>> %s: umbra_guy firing at (%s) %s", store.tick_ts, target.id, target.template_name)

				local i = math.random(taunt.attack_idx[1], taunt.attack_idx[2])

				show_taunt(i, taunt.attack_duration)

				taunt.ts = store.tick_ts + taunt.attack_duration

				U.animation_start_default(this, at.animation, nil, store.tick_ts, false)
				U.y_wait_unconditional(store, at.shoot_time)

				local off = at.bullet_start_offset
				local toff = v(0, 0)

				if target.unit and target.unit.hit_offset then
					toff.x, toff.y = target.unit.hit_offset.x, target.unit.hit_offset.y
				end

				local r = E:create_entity(at.bullet)

				r.bullet.from = v(this.pos.x + off.x, this.pos.y + off.y)
				r.bullet.to = v(target.pos.x + toff.x, target.pos.y + toff.y)
				r.bullet.source_id = this.id
				r.bullet.target_id = target.id
				r.pos = V.vclone(r.bullet.from)

				simulation:queue_insert_entity(r)
				U.y_animation_wait_default(this)

				at.ts = store.tick_ts

				if store.tick_ts - taunt.ts + 2 > taunt.cooldown then
					taunt.ts = taunt.ts + 2
				end
			end
		end

		::label_264_0::

		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		coroutine.yield()
	end
end

scripts.eb_leviathan = {}

function scripts.eb_leviathan.get_info(this)
	return {
		damage_min = 500,
		damage_max = 800,
		type = STATS_TYPE_ENEMY,
		hp = this.health.hp,
		hp_max = this.health.hp_max,
		armor = this.health.armor,
		magic_armor = this.health.magic_armor,
		lives = this.enemy.lives_cost
	}
end

function scripts.eb_leviathan.insert(this, store)
	local next = P:next_entity_node(this, store.tick_length)

	if not next then
		log.debug("(%s) %s has no valid next node", this.id, this.template_name)

		return false
	end

	U.set_destination(this, next)

	if not this.pos or this.pos.x == 0 and this.pos.y == 0 then
		this.pos = P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)
	end

	return true
end

function scripts.eb_leviathan.update(this, store)
	local sid = 2
	local a_t = this.attacks.list[1]
	local tentacles = {}
	local tentacle_seq_idx = 1
	local tentacle_seq = this.tentacle_seq
	local tentacle_pos = this.tentacle_pos

	local function do_death()
		S:queue(this.sound_events.death)
		U.animation_start_default(this, "death", nil, store.tick_ts, false)

		this.render.sprites[1].hidden = true

		local fxs = {
			{v(-50, 35), fts(20)},
			{v(-22, 49), fts(22)},
			{v(-15, 16), fts(22)},
			{v(30, 47), fts(24)},
			{v(26, 10), fts(24)},
			{v(3, 64), fts(26)},
			{v(-33, 31), fts(27)},
			{v(49, 53), fts(29)},
			{v(48, 31), fts(31)},
			{v(-38, 55), fts(33)},
			{v(-14, 59), fts(36)},
			{v(-3, 41), fts(36)},
			{v(28, 48), fts(36)},
			{v(-2, 37), fts(39)},
			{v(4, 66), fts(39)},
			{v(19, 53), fts(39)},
			{v(3, 63), fts(45)},
			{v(-25, 50), fts(45)},
			{v(-18, 74), fts(45)},
			{v(12, 38), fts(45)},
			{v(47, 41), fts(45)},
			{v(3, 44), fts(50)},
			{v(-6, 59), fts(50)},
			{v(12, 59), fts(50)},
			{v(-4, 64), fts(58)},
			{v(16, 59), fts(58)},
			{v(3, 42), fts(58)}
		}
		local fx_scale = 1

		for i, p in ipairs(fxs) do
			fx_scale = fx_scale - (i % 5 == 0 and 0.1 or 0)

			local offset, delay = unpack(p)
			local fx = E:create_entity("fx_explosion_water")

			fx.pos.x = this.pos.x + offset.x
			fx.pos.y = this.pos.y + offset.y - 15
			fx.render.sprites[1].ts = store.tick_ts + delay
			fx.render.sprites[1].scale = v(fx_scale, fx_scale)

			simulation:queue_insert_entity(fx)
		end

		U.y_animation_wait(this, sid)
	end

	this.phase = "spawn"

	U.sprites_hide(this)

	this.health_bar.hidden = true
	local fx = E:create_entity("fx_leviathan_incoming")

	fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
	fx.render.sprites[1].ts = store.tick_ts

	simulation:queue_insert_entity(fx)
	U.y_wait_unconditional(store, 3)
	S:queue("RTBossSpawn")

	this.render.sprites[sid].hidden = nil

	local an, af = U.animation_name_facing_point(this, "spawn", this.motion.dest)

	U.y_animation_play(this, an, af, store.tick_ts, 1, sid)

	local an, af = U.animation_name_facing_point(this, "idle", this.motion.dest)

	U.animation_start(this, an, af, store.tick_ts, true, sid)

	this.render.sprites[1].hidden = nil
	this.health_bar.hidden = nil
	this.phase = "loop"
	local _old_bans = this.vis.bans
	U.bans_add(this.vis, band(this.vis.bans_in_battlefield, bnot(_old_bans)))
	U.bans_remove(this.vis, band(_old_bans, bnot(this.vis.bans_in_battlefield)))
	a_t.ts = store.tick_ts

	::label_268_0::

	while true do
		if this.health.dead then
			this.phase = "dead"

			LU.kill_all_enemies(store, true)

			for _, t in pairs(tentacles) do
				t.interrupt = true
			end

			do_death()
			simulation:queue_remove_entity(this)
			signal.emit("boss-killed", this)

			return
		end

		if this.unit.is_stunned then
			coroutine.yield()
		else
			if store.tick_ts - a_t.ts > a_t.cooldown then
				local seq = tentacle_seq[tentacle_seq_idx]

				tentacle_seq_idx = km.zmod(tentacle_seq_idx + 1, #tentacle_seq)

				for _, idx in pairs(seq) do
					local tp = tentacle_pos[idx]
					local e = E:create_entity("leviathan_tentacle")

					e.pos.x, e.pos.y = tp[1], tp[2]
					e.flip = tp[3]

					simulation:queue_insert_entity(e)
					table.insert(tentacles, e)
					U.y_wait_unconditional(store, U.frandom(0.1, 0.2))
				end

				while #tentacles > 0 do
					U.y_wait_unconditional(store, 0.25)

					if this.health.dead then
						goto label_268_0
					end

					for i = #tentacles, 1, -1 do
						local t = tentacles[i]

						if not store.entities[t.id] then
							table.remove(tentacles, i)
						end
					end
				end

				a_t.ts = store.tick_ts
			end

			if not SU.y_enemy_walk_step_default(store, this) then
				return
			end
		end

		if false then
			coroutine.yield()
		end
	end
end

scripts.leviathan_tentacle = {}

function scripts.leviathan_tentacle.update(this, store)
	local s = this.render.sprites[1]

	s.flip_x = this.flip

	local search_pos = v(this.pos.x + (this.flip and -1 or 1) * this.search_off_x, this.pos.y)

	S:queue("RTBossTentacle")
	U.y_animation_play(this, "show", nil, store.tick_ts)
	U.animation_start_default(this, "wiggle", nil, store.tick_ts, true)

	local start_ts = store.tick_ts

	while not this.interrupt and store.tick_ts - start_ts < this.duration do
		U.y_wait_unconditional(store, 2)

		local targets = table.filter(store.towers, function(k, e)
			return e and not e.tower_holder and e.tower.type ~= "build_animation" and not e.tower.blocked and not table.contains(this.tower_bans, e.template_name) and U.is_inside_ellipse(e.pos, search_pos, this.range)
		end)

		if #targets > 0 then
			local target = targets[1]

			SU.tower_block_inc(target)
			S:queue("RTBossTentacleAttack")
			U.y_animation_play(this, "attack", nil, store.tick_ts)
			U.animation_start_default(this, "hold", nil, store.tick_ts, true)

			start_ts = store.tick_ts

			while not this.interrupt and store.tick_ts - start_ts < this.duration do
				coroutine.yield()
			end

			SU.tower_block_dec(target)
			U.y_animation_play(this, "release", nil, store.tick_ts)

			break
		end
	end

	U.y_animation_play(this, "hide", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end

scripts.eb_dracula = {}

function scripts.eb_dracula.insert(this, store)
	this.melee.order = U.attack_order(this.melee.attacks)

	return true
end

function scripts.eb_dracula.can_lifesteal(this, store, attack, target)
	return not U.is_wraith(target.template_name)
end

function scripts.eb_dracula.update(this, store)
	local function y_fly_to(pos)
		U.animation_start_default(this, "bat_fly", nil, store.tick_ts, true)
		U.set_destination(this, pos)

		U.update_max_speed(this, this.motion.max_speed_bat)

		while not this.motion.arrived do
			U.walk_off__accel__unsnapped(this, store.tick_length)
			coroutine.yield()
		end

		local nodes = P:nearest_nodes(this.pos.x, this.pos.y, {this.nav_path.pi})

		this.nav_path.ni = nodes[1][3]
		U.update_max_speed(this, this.motion.max_speed_default)
	end

	this.phase = "intro"

	y_fly_to(v(520, 590))
	U.y_animation_play(this, "bat_exit", nil, store.tick_ts)
	U.animation_start_default(this, "idle", nil, store.tick_ts, true)

	local t = shoutbox.show(store, {
		world = this.world,
		text = _("DRACULA_TAUNT_FIGHT_0001"),
		pos = v(this.pos.x - 1, this.pos.y - 57),
		duration = 4.7
	})
	U.y_wait_unconditional(store, t.duration + 1)

	this.phase = "fight"

	::label_275_0::

	while true do
		if this.health.dead then
			U.unblock_all(store, this)

			if this.phase == "fight" then
				this.nav_path.pi = 3
				this.health_bar.hidden = true

				U.bans_add(this.vis, F_ALL)

				y_fly_to(v(525, 540))
				y_fly_to(v(525, 790))

				U.bans_remove(this.vis, F_ALL)
				this.phase = "angry"
				this.health_bar.hidden = nil
				this.health.hp = this.health.hp_max
				this.health.dead = false
				U.update_max_speed(this, this.motion.max_speed_angry)

				local e = E:create_entity("dracula_damage_aura")

				e.aura.source_id = this.id

				simulation:queue_insert_entity(e)
			else
				this.phase = "dead"

				LU.kill_all_enemies(store, true)
				S:stop_all()
				S:queue(this.sound_events.death)
				U.y_animation_play(this, "death", nil, store.tick_ts)
				signal.emit("boss-killed", this)

				return true
			end
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			local ok, blocker = SU.y_enemy_walk_until_blocked_off__ignore_soldiers__func(store, this)

			if not ok then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_275_0
					end

					while SU.can_melee_blocker(store, this, blocker) do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_275_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.dracula_damage_aura = {}

function scripts.dracula_damage_aura.update(this, store)
	local a = this.aura

	a.ts = store.tick_ts

	local last_ts = store.tick_ts
	local source = store.entities[a.source_id]

	if not source then
		simulation:queue_remove_entity(this)

		return
	end

	this.pos = source.pos

	while not source.health.dead and source.enemy.can_do_magic do
		if store.tick_ts - last_ts >= a.cycle_time then
			local dt = store.tick_ts - last_ts

			last_ts = store.tick_ts

			local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, a.radius, a.vis_flags, a.vis_bans)

			if targets then
				for i = 1, #targets do
					local target = targets[i]
					local value = math.random(a.dps_min, a.dps_max)

					value = value * dt * (target.hero and a.hero_damage_factor or 1)

					if a.dist_factor_min_radius then
						local dist_factor = U.dist_factor_inside_ellipse(target.pos, this.pos, a.radius, a.dist_factor_min_radius)

						value = value * (1 - dist_factor)
					end

					local d = E.assign_damage(a.damage_type, value, this.id, target.id)

					queue_damage(store, d)
				end
			end
		end

		coroutine.yield()
	end

	simulation:queue_remove_entity(this)
end

scripts.mod_dracula_lifesteal = {}

function scripts.mod_dracula_lifesteal.update(this, store)
	local m = this.modifier
	local source = store.entities[m.source_id]
	local target = store.entities[m.target_id]

	m.ts = store.tick_ts

	local last_ts = store.tick_ts

	SU.stun_inc(target)

	while not source.health.dead and store.tick_ts - m.ts < m.duration do
		if store.tick_ts - last_ts > this.cycle_time then
			last_ts = store.tick_ts
			U.heal(source, this.heal_hp)
		end

		coroutine.yield()
	end

	SU.stun_dec(target)

	local d = E.assign_damage(target.hero and DAMAGE_TRUE or DAMAGE_INSTAKILL, this.damage, this.id, target.id)

	queue_damage(store, d)
	simulation:queue_remove_entity(this)
end

scripts.eb_saurian_king = {}

function scripts.eb_saurian_king.get_info(this)
	local m = E:get_template("mod_saurian_king_tongue")
	local min, max = m.modifier.damage_min, m.modifier.damage_max

	return {
		type = STATS_TYPE_ENEMY,
		hp = this.health.hp,
		hp_max = this.health.hp_max,
		damage_min = min,
		damage_max = max,
		armor = this.health.armor,
		magic_armor = this.health.magic_armor,
		lives = this.enemy.lives_cost
	}
end

function scripts.eb_saurian_king.update(this, store)
	local ha = this.timed_attacks.list[1]

	local function ready_to_hammer()
		if not enemy_ready_to_magic_attack(this, store, ha) then
			return false
		end
		if U.has_soldier_in_range(store.soldiers, this.pos, 0, ha.damage_radius, ha.vis_flags, ha.vis_bans) then
			return true
		end
		ha.ts = ha.ts + 0.1
		return false
	end

	local function hammer_hit(idx)
		S:queue("SaurianKingBossQuake", {
			delay = fts(4)
		})

		local a = E:create_entity("aura_screen_shake")

		a.aura.amplitude = idx / #ha.max_damages

		simulation:queue_insert_entity(a)

		local dmin, dmax = ha.min_damages[idx], ha.max_damages[idx]
		local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, ha.damage_radius, ha.vis_flags, ha.vis_bans)

		if targets then
			for i = 1, #targets do
				local target = targets[i]
				local dist_factor = U.dist_factor_inside_ellipse(target.pos, this.pos, ha.damage_radius, ha.max_damage_radius)
				local d = E.assign_damage(ha.damage_type, dmax - (dmax - dmin) * dist_factor, this.id, target.id)

				queue_damage(store, d)
			end
		end

		local fx = E:create_entity("decal_saurian_king_hammer")
		local o = ha.fx_offsets[km.zmod(idx, 2)]

		fx.pos = v(this.pos.x + o.x * (this.render.sprites[1].flip_x and -1 or 1), o.y + this.pos.y)
		fx.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(fx)
	end

	ha.ts = store.tick_ts

	::label_281_0::

	while true do
		if this.health.dead then
			LU.kill_all_enemies(store, true)
			S:stop_all()
			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)

			return true
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)

			ha.ts = store.tick_ts

			coroutine.yield()
		else
			if ready_to_hammer() then
				U.y_animation_play(this, ha.animations[1], nil, store.tick_ts)

				for i = 1, #ha.max_damages * 0.5 do
					if this.health.dead then
						goto label_281_1
					end

					if this.unit.is_stunned then
						goto label_281_1
					end

					U.animation_start_default(this, ha.animations[2], nil, store.tick_ts)
					S:queue(ha.sound, {
						delay = fts(3)
					})
					U.y_wait_unconditional(store, ha.hit_times[1])

					if this.unit.is_stunned then
						goto label_281_1
					end

					hammer_hit(2 * i - 1)
					S:queue(ha.sound, {
						delay = fts(10)
					})
					U.y_wait_unconditional(store, ha.hit_times[2])

					if this.unit.is_stunned then
						goto label_281_1
					end

					hammer_hit(2 * i)
					U.y_animation_wait_default(this)
				end

				ha.ts = store.tick_ts
			end

			::label_281_1::

			local ok, blocker = SU.y_enemy_walk_until_blocked(store, this, false, function(this, store)
				return ready_to_hammer()
			end)

			if not ok then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_281_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_hammer() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_281_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.mod_saurian_king_tongue = {}

function scripts.mod_saurian_king_tongue.insert(this, store)
	local m = this.modifier
	local target = store.entities[m.target_id]

	if not target then
		return false
	end

	local d = E.assign_damage(target.hero and DAMAGE_TRUE or DAMAGE_EAT, math.random(m.damage_min, m.damage_max), this.id, target.id)

	queue_damage(store, d)

	return false
end

scripts.eb_gnoll = {}

function scripts.eb_gnoll.update(this, store)
	local fa = this.timed_attacks.list[1]
	local ha = this.timed_attacks.list[2]

	fa.ts = store.tick_ts

	local function ready_to_howl()
		if (not ha._last_ni or this.nav_path.ni > ha._last_ni) and table.contains(ha.nis, this.nav_path.ni) then
			return true
		end
	end

	local function ready_to_flail()
		return store.tick_ts - fa.ts > fa.cooldown and not this.health.dead and P:nodes_to_defend_point(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni) > 0
	end

	local function y_do_howl()
		S:queue(ha.sound)
		U.animation_start_default(this, ha.animation, nil, store.tick_ts)
		U.y_wait_unconditional(store, ha.hit_time)

		ha.wave_idx = km.zmod((ha.wave_idx or 0) + 1, #ha.wave_names)
		this.mega_spawner.manual_wave = ha.wave_names[ha.wave_idx]

		U.y_animation_wait_default(this)
	end

	this.phase = "intro"
	this.health_bar.hidden = true
	y_do_howl()

	this.phase = "loop"
	this.health_bar.hidden = nil
	::label_321_0::

	while true do
		if this.health.dead then
			this.phase = "dead"
			this.mega_spawner.interrupt = true

			LU.kill_all_enemies(store, true)
			S:stop_all()
			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)
			LU.kill_all_enemies(store, true)

			this.phase = "death-complete"

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_howl() then
				log.debug("+++++++++++ howling")
				y_do_howl()

				ha._last_ni = this.nav_path.ni
			end

			if ready_to_flail() then
				U.animation_start_default(this, fa.animation, nil, store.tick_ts)
				U.y_wait_unconditional(store, fa.hit_time)
				S:queue(fa.sound)

				local targets = U.find_soldiers_in_range(store.soldiers, this.pos, fa.min_range, fa.max_range, fa.vis_flags, fa.vis_bans)

				if targets then
					for i = 1, #targets do
						local target = targets[i]
						local val = bit.band(target.vis.flags, F_HERO) ~= 0 and math.random(fa.damage_min_hero, fa.damage_max_hero) or math.random(fa.damage_min, fa.damage_max)
						local d = E.assign_damage(fa.damage_type, val, this.id, target.id)

						queue_damage(store, d)
					end
				end

				local a = E:create_entity("aura_screen_shake")

				simulation:queue_insert_entity(a)
				U.y_animation_wait_default(this)

				fa.ts = store.tick_ts

				goto label_321_0
			end

			local ok, blocker = SU.y_enemy_walk_until_blocked(store, this, false, function(this, store)
				return ready_to_flail() or ready_to_howl()
			end)

			if not ok then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_321_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_flail() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_321_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.mod_gnoll_boss = {}

function scripts.mod_gnoll_boss.insert(this, store)
	local m = this.modifier
	local target = store.entities[m.target_id]

	if not target or not target.health or target.health.dead or not target.unit then
		return false
	end

	this._hp_bonus = math.floor(target.health.hp_max * this.extra_health_factor)
	target.health.hp_max = target.health.hp_max + this._hp_bonus
	U.heal(target, this._hp_bonus)
	SU.insert_unit_damage_factor_by_factor(target, this.inflicted_damage_factor)

	return true
end

function scripts.mod_gnoll_boss.remove(this, store)
	local m = this.modifier
	local target = store.entities[m.target_id]

	if target then
		target.health.hp_max = target.health.hp_max - this._hp_bonus
		local d = E.assign_damage(DAMAGE_TRUE, this._hp_bonus, this.id, target.id)
		queue_damage(store, d)
		SU.remove_unit_damage_factor_by_factor(target, this.inflicted_damage_factor)
	end

	return true
end

scripts.eb_drow_queen = {}

function scripts.eb_drow_queen.on_damage(this, store, damage)
	if this.phase == "fighting" then
		if this.enemy.can_do_magic then
			this.shield.shield_dps = 0
			this.shield.health.hp = 1
			damage.value = damage.value * 0.6
		else
			this.shield.health.hp = 0
		end

		return true
	elseif this.phase == "casting" then
		log.debug("eb_drow_queen shield takes damage: %s", damage.value)

		this.shield.health.hp = this.shield.health.hp - damage.value

		return false
	end

	return false
end

function scripts.eb_drow_queen.update(this, store)
	local sid_body = 1
	local s_body = this.render.sprites[sid_body]
	local d_shield = E:create_entity("decal_drow_queen_shield")

	d_shield.pos = this.pos

	simulation:queue_insert_entity(d_shield)

	this.shield = d_shield

	local d_flying = E:create_entity("decal_drow_queen_flying")
	local s_flying = d_flying.render.sprites[1]

	simulation:queue_insert_entity(d_flying)

	local ps = E:create_entity("ps_drow_queen_trail")

	simulation:queue_insert_entity(ps)

	ps.particle_system.track_id = d_flying.id

	local function block_tower_ids(holder_ids, duration)
		for _, e in pairs(store.towers) do
			if e.tower.can_be_mod and table.contains(holder_ids, e.tower.holder_id) then
				local m = E:create_entity("mod_drow_queen_tower_block")

				m.modifier.source_id = this.id
				m.modifier.target_id = e.id
				m.pos.x, m.pos.y = e.pos.x, e.pos.y

				if duration then
					m.modifier.duration = duration
				end

				simulation:queue_insert_entity(m)
			end
		end
	end

	local function block_random_tower()
		local towers = table.filter(store.towers, function(_, e)
			return e.tower.can_be_mod and not e.tower.blocked
		end)
		local tower, tower_id = table.random(towers)

		if tower then
			block_tower_ids({tower.tower.holder_id})
		end

		if #towers > 5 then
			local tower_2 = table.random(towers)

			if tower_2 and nil ~= tower_id then
				block_tower_ids({tower_2.tower.holder_id})
			end
		end
	end

	local function block_all_towers()
		local towers = table.filter(store.towers, function(_, e)
			return e.tower and e.tower.can_be_mod and not e.tower.blocked
		end)
		local holder_ids = table.map(towers, function(k, v)
			return v.tower.holder_id
		end)

		block_tower_ids(holder_ids, 1000000000)
	end

	local function y_fly(from, to, speed, dest_pi)
		SU.remove_modifiers(store, this)

		local af = to.x < from.x

		s_flying.r = V.angleTo(to.x - from.x, to.y - from.y)
		s_flying.flip_y = math.abs(s_flying.r) > math.pi * 0.5

		S:queue("ElvesMaliciaTransformIn")
		U.y_animation_play(this, "teleportStart", af, store.tick_ts, 1, sid_body)

		s_body.hidden = true
		s_flying.hidden = false

		local fly_dist = V.dist(to.x, to.y, from.x, from.y)
		local fly_time = this.fly_loop_time * math.ceil(fly_dist / speed / this.fly_loop_time)
		local particles_dist = 10
		local emission_rate = fly_dist / particles_dist / fly_time

		ps.particle_system.emission_rate = emission_rate
		ps.particle_system.emit = true

		local start_ts = store.tick_ts
		local phase

		repeat
			phase = (store.tick_ts - start_ts) / fly_time
			d_flying.pos.x = U.ease_value(from.x, to.x, phase, "sine-outin")
			d_flying.pos.y = U.ease_value(from.y, to.y, phase, "sine-outin") + this.fly_offset_y

			coroutine.yield()
		until phase >= 1

		ps.particle_system.emit = false
		this.pos.x, this.pos.y = to.x, to.y
		s_flying.hidden = true
		s_body.hidden = false

		S:queue("ElvesMaliciaTransformOut")
		U.y_animation_play(this, "teleportEnd", af, store.tick_ts, 1, sid_body)

		this.nav_path.pi = dest_pi
		this.nav_path.ni = P:nearest_nodes(this.pos.x, this.pos.y, {dest_pi})[1][3]
	end

	local function y_power(shield_hp, shield_duration, pow_cooldown_min, pow_chances)
		U.bans_remove(this.vis, bor(F_RANGED, F_MOD))
		this.health_bar.hidden = false
		this.shield.health.hp = shield_hp
		this.shield.health.hp_max = shield_hp
		this.shield.shield_dps = shield_hp / shield_duration

		local pow_cooldown = pow_cooldown_min
		local cast_ts = store.tick_ts
		local fx

		SU.y_show_taunt_set(store, this.taunts, this.phase)

		::label_337_0::

		U.y_animation_play(this, "shoutStart", true, store.tick_ts, 1, sid_body)
		U.animation_start_specific(this, "shoutLoop", true, store.tick_ts, true, sid_body)

		while pow_cooldown > store.tick_ts - cast_ts and this.shield.health.hp > 0 do
			coroutine.yield()
		end

		U.y_animation_play(this, "shoutEnd", true, store.tick_ts, 1, sid_body)

		if this.shield.health.hp <= 0 then
		-- block empty
		else
			if not this.enemy.can_do_magic then
				pow_cooldown = pow_cooldown_min
				cast_ts = store.tick_ts

				if this.shield.health.hp > 0 then
					goto label_337_0
				end
			end

			S:queue("ElvesMaliciaSpellCast")
			U.animation_start_specific(this, "cast", true, store.tick_ts, false, sid_body)

			fx = E:create_entity("fx_drow_queen_cast")
			fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
			fx.render.sprites[1].ts = store.tick_ts
			fx.render.sprites[1].flip_x = s_body.flip_x

			simulation:queue_insert_entity(fx)
			U.y_wait_unconditional(store, fts(13))
			-- if U.random_table_idx(pow_chances) == 2 then
			--     block_random_tower()
			-- else
			--     signal.emit("block-random-power", this.power_block_duration, "drow_queen")
			-- end
			block_random_tower()
			U.y_animation_wait_default(this)

			pow_cooldown = pow_cooldown_min
			cast_ts = store.tick_ts

			if this.shield.health.hp > 0 then
				goto label_337_0
			end
		end

		U.y_wait_unconditional(store, fts(12))

		this.health_bar.hidden = true
		U.bans_add(this.vis, bor(F_RANGED, F_MOD))
	end

	local function y_fight()
		this.health_bar.hidden = false
		U.bans_remove(this.vis, bor(F_BLOCK, F_RANGED, F_MOD, F_TELEPORT))
		this.tween.disabled = false
		this.tween.reverse = true
		this.tween.ts = store.tick_ts

		while true do
			if this.health.hp <= this.hp_threshold then
				break
			end

			if this.unit.is_stunned then
				U.animation_start_default(this, "idle", nil, store.tick_ts, true)
				coroutine.yield()
			else
				local function break_fn(store, this)
					return this.health.hp <= this.hp_threshold
				end

				if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, break_fn, break_fn) then
				-- block empty
				else
					coroutine.yield()
				end
			end
		end

		U.unblock_all(store, this)
		SU.remove_modifiers(store, this)

		this.tween.reverse = false
		this.tween.ts = store.tick_ts
		this.health_bar.hidden = true
		U.bans_add(this.vis, bor(F_BLOCK, F_RANGED, F_MOD, F_TELEPORT))
	end

	local function y_death()
		this.ui.can_select = false

		S:queue(this.sound_events.death)
		U.y_animation_play(this, "death", true, store.tick_ts)
		U.y_wait_unconditional(store, 0.5)
		U.y_animation_play(this, "deathEnd", true, store.tick_ts)

		local spider = E:create_entity("decal_s11_mactans")

		spider.pos_drop = v(this.pos.x + 8, this.pos.y - 15)
		spider.pos_start = v(spider.pos_drop.x, 1100)
		spider.pos.x, spider.pos.y = spider.pos_start.x, spider.pos_start.y

		simulation:queue_insert_entity(spider)

		local shadow = E:create_entity("decal_mactans_shadow")

		shadow.pos.x, shadow.pos.y = spider.pos_drop.x, spider.pos_drop.y + 16

		simulation:queue_insert_entity(shadow)

		shadow.tween.ts = store.tick_ts

		local thread = E:create_entity("decal_mactans_thread")

		thread.pos = spider.pos

		simulation:queue_insert_entity(thread)
		U.animation_start_default(spider, "falling", nil, store.tick_ts, true)
		S:queue("ElvesFinalBossSpiderIn", {
			delay = spider.drop_duration - fts(25)
		})
		U.y_ease_key(store, spider.pos, "y", spider.pos_start.y, spider.pos_drop.y, spider.drop_duration, "quad-in")
		S:queue("ElvesFinalBossWebspin")
		U.y_animation_play(spider, "startingWeb", nil, store.tick_ts)
		U.animation_start_default(spider, "web", nil, store.tick_ts, true)

		local webbing = E:create_entity("decal_mactans_webbing")

		webbing.pos = v(spider.pos.x, spider.pos.y + 40)

		for i, sprite in ipairs(webbing.render.sprites) do
			sprite.ts = store.tick_ts + (i - 1) * fts(5)
		end

		simulation:queue_insert_entity(webbing)
		U.y_wait_unconditional(store, fts(13))

		local cocoon = E:create_entity("decal_s11_drow_queen_cocoon")

		cocoon.pos = spider.pos
		cocoon.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(cocoon)
		U.y_wait_unconditional(store, fts(25))

		this.tween.ts = store.tick_ts
		this.tween.disabled = nil
		this.tween.props[1].disabled = nil
		this.tween.props[2].disabled = true
		this.tween.props[3].disabled = true

		U.y_wait_unconditional(store, fts(41))
		simulation:queue_remove_entity(webbing)
		U.animation_start_default(spider, "malicia_grab", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, fts(13))
		U.y_ease_key(store, cocoon.render.sprites[1].offset, "y", 15, 8, fts(5), "quad-in")
		U.y_animation_wait_default(spider)
		U.animation_start_default(cocoon, "netAnim", nil, store.tick_ts, true)

		cocoon.render.sprites[1].offset.y = -4
		shadow.tween.ts = store.tick_ts
		shadow.tween.reverse = true

		S:queue("ElvesFinalBossSpiderOut")
		U.animation_start_default(spider, "malicia_climbUp", nil, store.tick_ts, true)
		U.y_ease_key(store, spider.pos, "y", spider.pos_drop.y, spider.pos_start.y, spider.drop_duration)
	end

	this.health.hp_max = this.health.hp_max_rounds[store.level_difficulty][1]
	this.health.hp = this.health.hp_max
	this.pos.x, this.pos.y = this.pos_sitting.x, this.pos_sitting.y
	this.nav_path.pi = this.cast_pi
	this.nav_path.ni = P:nearest_nodes(this.pos.x, this.pos.y, {this.cast_pi})[1][3]
	this.ui.click_rect = this.ui.click_rect_sitting
	this.ui.can_select = false

	U.animation_start_default(this, "sittingIdle", false, store.tick_ts, true)

	this.phase_signal = nil

	while not this.phase_signal do
		coroutine.yield()
	end

	this.phase = "welcome"

	U.y_wait_unconditional(store, 1.5)
	SU.y_show_taunt_set(store, this.taunts, this.phase, 1, nil, 3, true)
	SU.y_show_taunt_set(store, this.taunts, this.phase, 2, nil, 3, true)

	this.phase = "prebattle"
	this.phase_signal = nil

	while not this.phase_signal do
		local delay = math.random(this.taunts.delay_min, this.taunts.delay_max)

		if U.y_wait_conditional(store, delay, function()
			return this.phase_signal ~= nil
		end) then
			break
		end

		SU.y_show_taunt_set(store, this.taunts, this.phase, nil, nil, nil, true)
	end

	this.phase_signal = nil
	this.phase = "sitting"

	while true do
		if this.phase_signal == "summoner" then
			this.phase_signal = nil

			U.y_animation_play(this, "throneCast", false, store.tick_ts, 1, sid_body)
		elseif this.phase_signal == "taunt" then
			this.phase_signal = nil

			SU.y_show_taunt_set(store, this.taunts, this.phase)
		elseif this.phase_signal == "powers" then
			this.phase_signal = nil

			U.y_animation_play(this, "standUp", false, store.tick_ts, 1, sid_body)

			this.ui.click_rect = this.ui.click_rect_default
			this.phase = "flying"

			y_fly(this.pos, this.pos_casting, this.fly_speed_normal, this.cast_pi)

			this.phase = "casting"
			this.ui.can_select = true

			local _, _, shield_hp, pow_cooldown_min, _, pow_chances, shield_duration = unpack(this.phase_params, 1, 7)

			y_power(shield_hp, shield_duration, pow_cooldown_min, pow_chances)

			this.phase = "flying"
			this.ui.can_select = false

			y_fly(this.pos, this.pos_sitting, this.fly_speed_return, this.cast_pi)
			U.y_animation_play(this, "sitDown", false, store.tick_ts)

			this.phase = "sitting"
			this.ui.click_rect = this.ui.click_rect_sitting
		elseif this.phase_signal == "fight" then
			this.ui.click_rect = this.ui.click_rect_default
			this.phase = "flying"

			y_fly(this.pos, this.pos_casting, this.fly_speed_normal, this.cast_pi)

			this.phase = "casting"
			this.ui.can_select = true

			for i, fight_round in ipairs(this.fight_rounds) do
				local shield_hp, pow_cooldown_min, _, pow_chances, shield_duration, packs, pack_pis, fight_pi, tower_set = unpack(fight_round, 1, 9)

				y_power(shield_hp, shield_duration, pow_cooldown_min, pow_chances)

				this.hp = this.health.hp_max_rounds[store.level_difficulty][i]
				this.hp_threshold = this.health.hp_max_rounds[store.level_difficulty][i + 1] or 0

				block_tower_ids(this.tower_block_sets[tower_set])

				this.megaspawner.manual_wave = "BOSSFIGHT0"

				for i, pack_id in ipairs(packs) do
					this.portals[i].pack = {
						pi = pack_pis[i],
						waves = this.portal_packs[pack_id]
					}
					this.portals[i].pack_finished = nil
				end

				this.phase = "flying"
				this.ui.can_select = false

				y_fly(this.pos, this.pos_fighting, this.fly_speed_fight, fight_pi)

				this.ui.can_select = true
				this.phase = "fighting"
				this.health_bar.hidden = nil
				y_fight()

				this.health.hp = this.hp_threshold
				this.health_bar.hidden = true
				if this.health.hp > 0 then
					this.megaspawner.manual_wave = "BOSSRETURN0"
					this.health.dead = false
				else
					-- this.enemy.can_do_magic = false
					this.shield.health.hp = 0

					block_all_towers()

					this.megaspawner.interrupt = true

					for _, portal in pairs(this.portals) do
						portal.pack = nil
					end

					store.wave_spawn_thread = nil
					store.waves_finished = true
					store.waves_active = {}

					LU.kill_all_enemies(store, true)
				end

				this.phase = "flying"
				this.ui.can_select = false

				y_fly(this.pos, this.pos_casting, this.hp == 0 and this.fly_speed_return_die or this.fly_speed_return, this.cast_pi)

				this.phase = "casting"
				this.ui.can_select = true
			end

			this.phase = "mactans"

			S:stop_all()
			y_death()

			this.phase = "dead"

			signal.emit("boss-killed", this)

			return
		end

		coroutine.yield()
	end
end

scripts.decal_drow_queen_shield = {}

function scripts.decal_drow_queen_shield.update(this, store)
	while true do
		while this.health.hp <= 0 do
			coroutine.yield()
		end

		this.tween.reverse = false
		this.tween.ts = store.tick_ts
		this.tween.disabled = nil
		this.health_bar.hidden = false
		while this.health.hp > 0 do
			coroutine.yield()

			this.health.hp = this.health.hp - this.shield_dps * store.tick_length
		end

		this.health_bar.hidden = true
		this.tween.reverse = true
		this.tween.ts = store.tick_ts

		local fx = E:create_entity("fx_drow_queen_shield_break")

		fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
		fx.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(fx)
	end
end

scripts.eb_spider = {}

function scripts.eb_spider.update(this, store)
	local boss_rounds = store.level.boss_rounds
	local round_idx = 1
	local hp_max_rounds = this.health.hp_max_rounds[store.level_difficulty]

	this.health.hp_max = hp_max_rounds[round_idx]
	this.health.hp = this.health.hp_max

	local shadow = E:create_entity("decal_shadow_eb_spider")

	simulation:queue_insert_entity(shadow)

	local function y_jump_out()
		U.unblock_all(store, this)
		SU.remove_modifiers(store, this)

		U.bans_add(this.vis, bor(F_BLOCK, F_RANGED, F_MOD, F_TELEPORT))
		this.health_bar.hidden = true
		shadow.pos = v(this.pos.x, this.pos.y)

		U.animation_start_default(this, "jump", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, fts(10))

		shadow.tween.reverse = true
		shadow.tween.ts = store.tick_ts

		U.y_animation_wait_default(this)
		S:queue("ElvesFinalBossJump")

		local smoke = E:create_entity("fx_eb_spider_jump_smoke")

		smoke.pos.x, smoke.pos.y = this.pos.x, this.pos.y
		smoke.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(smoke)
		U.animation_start_default(this, "flyingUp", nil, store.tick_ts, false)

		for _, s in pairs(this.render.sprites) do
			s.sort_y = this.pos.y
		end

		local spatial_bounds = store.enemy_spatial_index.get_bounds()

		U.y_ease_key(store, this.pos, "y", this.pos.y, math.min(this.pos.y + REF_H, spatial_bounds.top - 1), 1, "quad-in")
	end

	local function y_jump_in(round_idx)
		this.megaspawner.manual_wave = string.format("BOSS%i", round_idx - 1)
		this.hp_threshold = hp_max_rounds[round_idx + 1] or 0

		local round = boss_rounds[round_idx]
		local pis = P:get_connected_paths(round.pi)
		local nodes = P:nearest_nodes(round.pos.x, round.pos.y, pis, nil, true)
		local dest_node

		if #nodes < 0 then
			log.error("eb_spider: could not find node near %s,%s in paths:%s", round.pos.x, round.pos.y, getdump(pis))

			return
		else
			dest_node = {
				spi = 1,
				dir = 1,
				pi = nodes[1][1],
				ni = nodes[1][3]
			}
		end

		local dest = P:node_pos(dest_node.pi, dest_node.spi, dest_node.ni)

		this.nav_path.pi = dest_node.pi
		this.nav_path.ni = dest_node.ni + 1
		this.pos.x, this.pos.y = dest.x, REF_H + 20

		for _, s in pairs(this.render.sprites) do
			s.sort_y = dest.y
		end

		shadow.tween.reverse = nil
		shadow.tween.ts = store.tick_ts
		shadow.pos.x, shadow.pos.y = dest.x, dest.y

		U.animation_start_default(this, "flyingDown", nil, store.tick_ts, false)

		local landing = false

		U.y_ease_key(store, this.pos, "y", this.pos.y, dest.y, 0.6, "quad-out", function(dt, ph)
			if dt >= 0.5 and not landing then
				landing = true

				S:queue("ElvesFinalBossSpiderGoddessFall")
				U.animation_start_default(this, "land", nil, store.tick_ts, false)
			end
		end)

		for _, s in pairs(this.render.sprites) do
			s.sort_y = nil
		end

		U.y_animation_wait_default(this)

		shadow.pos = this.pos
		this.health_bar.hidden = nil
		U.bans_remove(this.vis, bor(F_BLOCK, F_RANGED, F_MOD, F_TELEPORT))

		local aura = E:create_entity("aura_eb_spider_path_web")

		aura.pos.x, aura.pos.y = dest.x, dest.y
		aura.aura.ts = store.tick_ts
		aura.eggs = store.level.mactans_eggs
		aura.qty_per_egg = round.qty_per_egg
		aura.pi = dest_node.pi
		aura.ni = dest_node.ni

		simulation:queue_insert_entity(aura)
	end

	local function y_death()
		this.health_bar.hidden = true
		S:queue(this.sound_events.death)
		U.y_animation_play(this, "death_first_start", nil, store.tick_ts)
		SU.y_show_taunt_set(store, this.taunts, "death", 1, this.pos, 2, false)
		U.y_animation_play(this, "death_first_loop", nil, store.tick_ts, 10)
		U.animation_start_default(this, "death_second_start", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, fts(6))

		local rays = E:create_entity("decal_eb_spider_death_second_rays")

		rays.pos.x, rays.pos.y = this.pos.x, this.pos.y + 68
		rays.tween.ts = store.tick_ts

		simulation:queue_insert_entity(rays)
		U.y_animation_wait_default(this)
		U.animation_start_default(this, "death_second_loop", nil, store.tick_ts, true)
		U.y_wait_unconditional(store, fts(7) + 2)

		local circle = E:create_entity("decal_eb_spider_death_white_circle")

		circle.pos.x, circle.pos.y = rays.pos.x, rays.pos.y
		circle.tween.ts = store.tick_ts

		simulation:queue_insert_entity(circle)
		U.y_wait_unconditional(store, 0.5)
	end

	local function y_destroy_tower()
		local a = this.timed_attacks.list[3]
		local towers = table.filter(store.towers, function(_, e)
			return e.tower.can_be_mod and not e.tower.blocked and not table.contains(a.excluded_templates, e.template_name) and math.abs(e.pos.x - this.pos.x) > 45 and U.is_inside_ellipse(e.pos, this.pos, a.max_range)
		end)

		if #towers < 1 then
			return
		end

		local tower = table.random(towers)

		S:queue(a.sound)

		local af = tower.pos.x < this.pos.x

		U.y_animation_play(this, a.animations[1], af, store.tick_ts)
		U.y_animation_play(this, a.animations[2], af, store.tick_ts, 2)
		U.animation_start_default(this, a.animations[3], af, store.tick_ts, false)
		U.y_wait_unconditional(store, a.shoot_time)

		local o = a.bullet_start_offset[1]
		local b = E:create_entity(a.bullet)

		b.bullet.from = v(this.pos.x + (af and -1 or 1) * o.x, this.pos.y + o.y)
		b.bullet.to = v(tower.pos.x, tower.pos.y + 8)
		b.bullet.source_id = this.id
		b.bullet.target_id = tower.id
		b.pos = V.vclone(b.bullet.from)

		simulation:queue_insert_entity(b)
		U.y_animation_wait_default(this)
	end

	local function reset_cooldowns()
		this.ranged.attacks[1].ts = store.tick_ts
		this.timed_attacks.list[1].ts = store.tick_ts
		this.timed_attacks.list[2].ts = store.tick_ts
	end

	local function ready_to_jump()
		return this.health.hp > 0 and this.health.hp <= this.hp_threshold
	end

	local function ready_to_long_range()
		local a = this.timed_attacks.list[1]

		return store.tick_ts - a.ts > a.cooldown
	end

	local function ready_to_block()
		local a = this.timed_attacks.list[2]

		return store.tick_ts - a.ts > a.cooldown and this.enemy.can_do_magic
	end

	local function break_fn()
		-- return ready_to_jump() or ready_to_long_range() or ready_to_block() or this.unit.is_stunned
		return ready_to_jump() or ready_to_block() or this.unit.is_stunned
	end

	this.health_bar.hidden = true
	shadow.pos = this.pos
	shadow.tween.reverse = nil
	shadow.tween.ts = 0

	local fx = E:create_entity("fx_eb_spider_spawn")

	fx.pos.x, fx.pos.y = this.pos.x, this.pos.y - 1

	simulation:queue_insert_entity(fx)
	U.y_wait_unconditional(store, fts(45))

	fx.tween.disabled = nil
	fx.tween.ts = store.tick_ts

	U.animation_start_default(this, "shoutOurs", nil, store.tick_ts, false)
	U.y_wait_unconditional(store, fts(6))
	SU.y_show_taunt_set(store, this.taunts, "intro", 1, v(this.pos.x, this.pos.y - 30), fts(48), true)
	y_jump_out()
	U.y_wait_unconditional(store, 1)
	y_jump_in(round_idx)
	reset_cooldowns()

	this.phase = "fight"

	local cont, blocker

	::label_344_0::

	while true do
		if this.health.dead then
			this.phase = "death-animation"
			this.megaspawner.interrupt = true

			LU.kill_all_enemies(store, true)
			S:stop_all()
			y_death()
			signal.emit("boss-killed", this)

			this.phase = "dead"

			LU.kill_all_enemies(store, true)

			return
		end

		if ready_to_jump() then
			y_destroy_tower()

			round_idx = round_idx + 1

			y_jump_out()
			U.y_wait_unconditional(store, 1)
			y_jump_in(round_idx)
		elseif this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_long_range() then
				local a = this.timed_attacks.list[1]
				local targets = U.find_soldiers_in_range(store.soldiers, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

				if not targets then
					SU.delay_attack(store, a, 1)
				else
					local target = table.random(targets)

					a.ts = store.tick_ts

					SU.y_enemy_do_ranged_attack(store, this, target, a)

					a.ts = store.tick_ts
				end
			end

			if ready_to_block() then
				local a = this.timed_attacks.list[2]

				U.animation_start_default(this, "blockTower", nil, store.tick_ts, false)
				U.y_wait_unconditional(store, a.hit_time)
				S:queue(a.hit_sound)

				local towers = table.filter(store.towers, function(_, e)
					return e.tower and e.tower.can_be_mod and not e.tower.blocked
				end)
				local sel_towers = {}

				while #towers > 0 and #sel_towers < a.tower_count[round_idx] + 1 do
					local t, i = table.random(towers)

					table.insert(sel_towers, t)
					table.remove(towers, i)
				end

				for _, e in pairs(sel_towers) do
					local m = E:create_entity(a.mod)

					m.modifier.source_id = this.id
					m.modifier.target_id = e.id
					m.pos.x, m.pos.y = e.pos.x, e.pos.y

					simulation:queue_insert_entity(m)
				end

				-- signal.emit("block-random-power", a.power_block_duration, "eb_spider")
				-- U.y_animation_wait_default(this)
				a.ts = store.tick_ts

				goto label_344_0
			end

			cont, blocker = SU.y_enemy_walk_until_blocked(store, this, false, break_fn)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_344_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not break_fn() do
						if not SU.y_enemy_range_attacks(store, this, blocker) then
							goto label_344_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.eb_bram = {}

function scripts.eb_bram.update(this, store)
	local ac = this.timed_attacks.list[1]

	local function ready_to_convert()
		return store.tick_ts - ac.ts > ac.cooldown and P:nodes_to_defend_point(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni) > ac.nodes_limit
	end

	this.phase_signal = nil

	while not this.phase_signal do
		coroutine.yield()
	end

	this.phase = "welcome"

	U.y_wait_unconditional(store, 1.5)
	SU.y_show_taunt_set(store, this.taunts, this.phase, 1, nil, 3, true)
	SU.y_show_taunt_set(store, this.taunts, this.phase, 2, nil, 3, true)

	this.phase = "sitting"
	this.phase_signal = nil

	while not this.phase_signal do
		local delay = math.random(this.taunts.delay_min, this.taunts.delay_max)

		if U.y_wait_conditional(store, delay, function()
			return this.phase_signal ~= nil
		end) then
			break
		end

		SU.y_show_taunt_set(store, this.taunts, this.phase, nil, nil, nil, true)
	end

	this.phase = "prebattle"

	U.y_wait_unconditional(store, 1.5)
	SU.y_show_taunt_set(store, this.taunts, this.phase, 1, nil, 3, true)
	SU.y_show_taunt_set(store, this.taunts, this.phase, 2, nil, 3, true)

	this.phase = "battle"
	this.health_bar.hidden = nil
	U.bans_remove(this.vis, bor(F_BLOCK, F_RANGED, F_MOD))

	U.y_animation_play(this, "raise", nil, store.tick_ts)

	::label_358_0::

	while true do
		if this.health.dead then
			this.phase = "dead"

			LU.kill_all_enemies(store, true)
			S:stop_all()
			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)
			LU.kill_all_enemies(store, true)

			this.phase = "death-complete"

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_convert() then
				local a = ac
				local targets = U.find_enemies_in_range_filter_on(this.pos, a.max_range, a.vis_flags, a.vis_bans, function(e)
					return table.contains(a.allowed_templates, e.template_name)
				end)

				if not targets or #targets < a.min_count then
					SU.delay_attack(store, a, 0.5)
				else
					a.ts = store.tick_ts

					U.animation_start_default(this, a.animation, nil, store.tick_ts, false)

					while store.tick_ts - a.ts < a.cast_time do
						if this.health.dead or this.unit.is_stunned then
							goto label_358_0
						end

						coroutine.yield()
					end

					local decal = E:create_entity(a.hit_decal)

					decal.pos.x, decal.pos.y = this.pos.x, this.pos.y
					decal.tween.ts = store.tick_ts

					simulation:queue_insert_entity(decal)

					for i, target in ipairs(targets) do
						if i > a.max_count then
							break
						end

						local e = E:create_entity(a.mod)

						e.modifier.target_id = target.id

						simulation:queue_insert_entity(e)
					end

					SU.y_enemy_animation_wait(this)

					goto label_358_0
				end
			end

			local ok, blocker = SU.y_enemy_walk_until_blocked(store, this, false, function(this, store)
				return ready_to_convert()
			end)

			if not ok then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_358_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_convert() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_358_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.mod_bram_slap = {}

function scripts.mod_bram_slap.insert(this, store)
	local target = store.entities[this.modifier.target_id]

	if not target then
		return false
	end

	U.bans_add(target.vis, F_ALL)

	SU.stun_inc(target)
	return true
end

function scripts.mod_bram_slap.update(this, store)
	local target = store.entities[this.modifier.target_id]
	local source = store.entities[this.modifier.source_id]

	if not target or not source then
		simulation:queue_remove_entity(this)

		return
	end

	local af = source.pos.x > target.pos.x

	this.pos.x, this.pos.y = target.pos.x, target.pos.y

	local d = E.assign_damage(DAMAGE_EAT, 0, this.id, target.id)

	queue_damage(store, d)

	local es = E:create_entity("decal_bram_enemy_clone")

	es.pos.x, es.pos.y = target.pos.x + target.unit.hit_offset.x, target.pos.y + target.unit.hit_offset.y
	es.render = U.render_clone(target.render)
	es.render.sprites[1].anchor = this.custom_anchors[target.template_name] or this.custom_anchors.default
	es.tween.disabled = nil
	es.tween.ts = store.tick_ts

	local dx, dy = V.rotate(math.random(20, 45) * math.pi / 180, math.random(180, 240), 0)

	dx = (af and -1 or 1) * dx
	es.tween.props[2].keys[2][2].x, es.tween.props[2].keys[2][2].y = dx, dy
	es.tween.props[3].keys[2][2] = (af and -1 or 1) * math.random(300, 400) * math.pi / 180

	simulation:queue_insert_entity(es)
	simulation:queue_remove_entity(this)
end

scripts.eb_bajnimen = {}

function scripts.eb_bajnimen.on_damage(this, store, damage)
	log.debug("  EB_BAJNIMEN ON_DAMAGE: %s", damage.value)

	local ar = this.timed_attacks.list[2]

	if this.health.dead or ar.current_step > #ar.steps then
		return true
	end

	if ar.active then
		return false
	end

	local pd = U.predict_damage(this, damage)

	if ar.steps[ar.current_step].hp_threshold > (this.health.hp - pd) / this.health.hp_max then
		ar.active = true
	end

	return true
end

function scripts.eb_bajnimen.update(this, store)
	local as = this.timed_attacks.list[1]
	local ar = this.timed_attacks.list[2]
	local cont, blocker, ranged

	local function spawn_meteor(pi, spi, ni)
		spi = spi or math.random(1, 3)

		local pos = P:node_pos(pi, spi, ni)

		pos.x = pos.x + math.random(-4, 4)
		pos.y = pos.y + math.random(-5, 5)

		local b = E:create_entity(as.bullet)

		b.bullet.from = v(pos.x + math.random(190, 160), pos.y + REF_H)
		b.bullet.to = pos
		b.pos = V.vclone(b.bullet.from)

		simulation:queue_insert_entity(b)
	end

	local function ready_to_storm()
		return store.tick_ts - as.ts > as.cooldown
	end

	local function ready_to_regen()
		return ar.active
	end

	local function break_fn()
		return ready_to_storm() or ready_to_regen() or this.unit.is_stunned
	end

	as.ts = store.tick_ts
	ar.ts = store.tick_ts

	::label_366_0::

	while true do
		if this.health.dead then
			this.phase = "dead"

			LU.kill_all_enemies(store, true)
			S:stop_all()
			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)
			LU.kill_all_enemies(store, true)

			this.phase = "death-complete"

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_storm() then
				local a = as
				local hero = store.main_hero
				local target

				if hero and not hero.health.dead and band(hero.vis.bans, F_RANGED) == 0 then
					target = hero
				else
					target = U.find_random_target(store.entities, this.pos, 0, a.max_range, a.vis_flags, a.vis_bans)
				end

				if not target then
					SU.delay_attack(store, a, 0.2)
				else
					a.ts = store.tick_ts

					S:queue(a.sound)
					U.y_animation_play(this, a.animations[1], nil, store.tick_ts)
					U.animation_start_default(this, a.animations[2], nil, store.tick_ts, true)

					local nearest = P:nearest_nodes(target.pos.x, target.pos.y)

					if #nearest > 0 then
						local pi, spi, ni = unpack(nearest[1])

						spawn_meteor(pi, spi, ni)

						local count = a.spread
						local sequence = {}

						for i = 1, count do
							sequence[i] = i
						end

						while #sequence > 0 do
							local i = table.remove(sequence, math.random(1, #sequence))
							local delay = U.frandom(0, 1 / count)

							U.y_wait_unconditional(store, delay * 0.5)

							if P:is_node_valid(pi, ni + i) then
								spawn_meteor(pi, nil, ni + i)
							else
								spawn_meteor(pi, nil, ni - i)
							end

							U.y_wait_unconditional(store, delay * 0.5)

							if P:is_node_valid(pi, ni - i) then
								spawn_meteor(pi, nil, ni - i)
							else
								spawn_meteor(pi, nil, ni + i)
							end
						end
					end

					if SU.y_enemy_wait(store, this, 1) then
					-- block empty
					else
						U.y_animation_play(this, a.animations[3], nil, store.tick_ts)

						a.ts = store.tick_ts
					end

					goto label_366_0
				end
			end

			if ready_to_regen() then
				local a = ar
				local hp_heal = a.steps[a.current_step].hp_heal

				S:queue(a.sound)
				U.y_animation_play(this, a.animations[1], nil, store.tick_ts)

				local prev_hit_offset = this.unit.hit_offset
				local prev_mod_offset = this.unit.mod_offset

				this.unit.hit_offset = a.hit_offset
				this.unit.mod_offset = a.mod_offset

				U.animation_start_default(this, a.animations[2], nil, store.tick_ts, true)

				local start_ts, tick_ts = store.tick_ts, store.tick_ts - a.heal_every

				while store.tick_ts - start_ts <= a.duration do
					if store.tick_ts - tick_ts >= a.heal_every then
						tick_ts = tick_ts + a.heal_every
						U.heal(this, hp_heal)
					end

					coroutine.yield()
				end

				U.y_animation_play(this, a.animations[3], nil, store.tick_ts)

				this.unit.hit_offset = prev_hit_offset
				this.unit.mod_offset = prev_mod_offset
				a.current_step = a.current_step + 1
				a.active = false

				goto label_366_0
			end

			cont, blocker, ranged = SU.y_enemy_walk_until_blocked(store, this, false, break_fn)

			if not cont then
			-- block empty
			else
				if ranged then
					if not SU.can_range_soldier(store, this, ranged) then
						goto label_366_0
					end

					if not SU.y_enemy_range_attacks(store, this, ranged) then
						goto label_366_0
					end
				elseif blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_366_0
					end

					if not SU.can_melee_blocker(store, this, blocker) then
						coroutine.yield()

						goto label_366_0
					end

					if not SU.y_enemy_melee_attacks(store, this, blocker) then
						goto label_366_0
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.eb_balrog = {}

function scripts.eb_balrog.update(this, store)
	local at = this.timed_attacks.list[1]
	local stage_hero = LU.list_entities(store.soldiers, "hero_bolverk")[1]

	local function ready_to_taint()
		return store.tick_ts - at.ts > at.cooldown
	end

	at.ts = store.tick_ts

	::label_371_0::

	while true do
		if this.health.dead then
			this.phase = "dead"

			LU.kill_all_enemies(store, true)
			S:stop_all()
			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)
			signal.emit("boss-killed", this)
			LU.kill_all_enemies(store, true)

			this.phase = "death-complete"

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_taint() then
				local a = at
				local hero = store.main_hero
				local target

				if hero and not hero.health.dead and U.flags_pass(hero.vis, at) then
					target = hero
				elseif stage_hero and not stage_hero.health.dead and U.flags_pass(stage_hero.vis, at) then
					target = stage_hero
				else
					target = U.find_random_target(store.entities, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)
				end

				if not target then
					SU.delay_attack(store, at, 0.2)
				else
					local nearest = P:nearest_nodes(target.pos.x, target.pos.y)

					if #nearest < 1 then
						SU.delay_attack(store, at, 0.2)
					else
						local pi, _, ni = unpack(nearest[1])
						local shoot_dest = P:node_pos(pi, 1, ni)

						S:queue(a.sound)

						local _, af = U.animation_name_facing_point(this, a.animation, shoot_dest)

						U.animation_start_default(this, a.animation, af, store.tick_ts, false)
						U.y_wait_unconditional(store, a.shoot_time)

						local o = a.bullet_start_offset[1]
						local b = E:create_entity(a.bullet)

						b.bullet.to = shoot_dest
						b.bullet.from = v(this.pos.x + (af and -1 or 1) * o.x, this.pos.y + o.y)
						b.bullet.source_id = this.id
						b.pos = V.vclone(b.bullet.from)

						simulation:queue_insert_entity(b)

						a.ts = store.tick_ts

						U.y_animation_wait_default(this)

						goto label_371_0
					end
				end
			end

			local cont, blocker = SU.y_enemy_walk_until_blocked(store, this, false, ready_to_taint)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_371_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_taint() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_371_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.boss_corrupted_denas = {}

function scripts.boss_corrupted_denas.update(this, store)
	local path_pi, path_spi, path_ni
	local spawn_entities_attack = this.timed_attacks.list[1]
	local nearest = P:nearest_nodes(this.pos.x, this.pos.y, {4}, {1})

	if #nearest > 0 then
		path_pi, path_spi, path_ni = unpack(nearest[1])
	end

	this.nav_path.pi = path_pi
	this.nav_path.spi = path_spi
	this.nav_path.ni = path_ni

	local spawners = LU.list_entities(store.entities, "mega_spawner")
	local megaspawner_boss

	for _, value in pairs(spawners) do
		if value.load_file == "level_011_spawner" then
			megaspawner_boss = value
		end
	end

	local current_life_threshold_stun_index = 1
	local next_life_threshold_stun = this.life_threshold_stun.life_percentage[1]
	local cult_leader = table.filter(store.entities, function(k, v)
		return v.template_name == this.cult_leader_template_name
	end)[1]

	local function check_life_threshold_stun()
		if next_life_threshold_stun and this.health.hp * 100 / this.health.hp_max <= next_life_threshold_stun then
			return true
		end

		return false
	end

	local function break_fn()
		if store.tick_ts - spawn_entities_attack.ts >= spawn_entities_attack.cooldown then
			return true
		end

		if this.cage_applied then
			return true
		end

		return check_life_threshold_stun()
	end

	local function y_on_death()
		LU.kill_all_enemies(store, true)
		S:stop_all()

		megaspawner_boss.interrupt = true

		S:queue(this.sound_transform_in)
		U.y_animation_play(this, "stunin", nil, store.tick_ts)
		U.animation_start_default(this, "stunloop", nil, store.tick_ts, true)
		LU.kill_all_enemies(store, true)
		signal.emit("boss-killed", this)
	end

	U.flags_add(this.vis, bor(F_ENEMY, F_BOSS))
	U.bans_add(this.vis, bor(F_RANGED, F_BLOCK))
	this.render.sprites[1].flip_x = true

	U.y_animation_play(this, "spawn", nil, store.tick_ts)

	local start_ts = store.tick_ts

	while store.tick_ts - start_ts < 10 do
		U.y_animation_play(this, "cagein", nil, store.tick_ts)
		U.y_animation_play(this, "cageloop", nil, store.tick_ts)
		U.y_animation_play(this, "cageout", nil, store.tick_ts)
		U.y_wait_unconditional(store, 3.5)
	end

	spawn_entities_attack.ts = store.tick_ts

	signal.emit("boss_fight_start", this)

	megaspawner_boss.manual_wave = "BOSS"
	U.flags_remove(this.vis, bor(F_ENEMY, F_BOSS))
	U.bans_remove(this.vis, bor(F_RANGED, F_BLOCK))

	::label_1216_0::

	while true do
		if this.health.dead then
			y_on_death()

			return
		end

		if this.unit.is_stunned and not this.cage_applied then
			SU.y_enemy_stun(store, this)
		else
			if this.cage_applied then
				this.cage_applied = nil

				U.y_animation_play(this, "cagein", nil, store.tick_ts)
				U.animation_start_default(this, "cageloop", nil, store.tick_ts, true)

				while true do
					if this.unit.stun_count <= 0 then
						break
					end

					coroutine.yield()
				end

				U.y_animation_play(this, "cageout", nil, store.tick_ts)
			end

			if check_life_threshold_stun() then
				S:queue(this.sound_transform_in)
				U.y_animation_play(this, "stunin", nil, store.tick_ts)

				cult_leader.denas = this

				U.animation_start_default(this, "stunloop", nil, store.tick_ts, true)

				local stun_ts = store.tick_ts

				while store.tick_ts - stun_ts < this.life_threshold_stun.stun_duration do
					if this.health.dead then
						y_on_death()

						return
					end

					coroutine.yield()
				end

				S:queue(this.sound_transform_out)
				U.y_animation_play(this, "stunout", nil, store.tick_ts)

				current_life_threshold_stun_index = current_life_threshold_stun_index + 1
				next_life_threshold_stun = (not (current_life_threshold_stun_index > #this.life_threshold_stun.life_percentage) or nil) and this.life_threshold_stun.life_percentage[current_life_threshold_stun_index]
				spawn_entities_attack.ts = store.tick_ts
			end

			if store.tick_ts - spawn_entities_attack.ts >= spawn_entities_attack.cooldown then
				local start_ts = store.tick_ts

				this.available_nodes = {}

				local nodes = P:get_all_valid_pos(this.pos.x, this.pos.y, spawn_entities_attack.min_range, spawn_entities_attack.max_range, nil, nil, nil, {1, 2, 3})

				nodes = table.random_order(nodes)

				for j = 1, #nodes do
					local is_far = true

					for k = 1, #this.available_nodes do
						local distance = V.dist(nodes[j].x, nodes[j].y, this.available_nodes[k].x, this.available_nodes[k].y)

						if distance < spawn_entities_attack.distance_between_entities then
							is_far = false

							break
						end
					end

					if is_far then
						table.insert(this.available_nodes, nodes[j])

						if #this.available_nodes >= spawn_entities_attack.entities_amount then
							break
						end
					end
				end

				U.animation_start_default(this, spawn_entities_attack.animation, nil, store.tick_ts)
				U.y_wait_unconditional(store, fts(28))

				for i = 1, #this.available_nodes do
					local b = E:create_entity(spawn_entities_attack.bullet)
					local bullet_start_offset = spawn_entities_attack.bullet_start_offset

					b.pos.x, b.pos.y = this.pos.x + bullet_start_offset.x, this.pos.y + bullet_start_offset.y
					b.bullet.from = V.vclone(b.pos)
					b.bullet.to = this.available_nodes[i]
					b.bullet.source_id = this.id

					simulation:queue_insert_entity(b)
					U.y_wait_unconditional(store, spawn_entities_attack.delay_between)
				end

				U.y_animation_wait_default(this)
				U.y_wait_unconditional(store, spawn_entities_attack.idle_time)

				spawn_entities_attack.ts = start_ts
			end

			local cont, blocker, ranged = SU.y_enemy_walk_until_blocked(store, this, nil, break_fn)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_1216_0
					end

					while SU.can_melee_blocker(store, this, blocker) do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_1216_0
						end

						coroutine.yield()
					end
				elseif ranged then
					while SU.can_range_soldier(store, this, ranged) and #this.enemy.blockers == 0 do
						if not SU.y_enemy_range_attacks(store, this, ranged) then
							goto label_1216_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.bullet_boss_corrupted_denas_spawn_entities = {}

function scripts.bullet_boss_corrupted_denas_spawn_entities.update(this, store)
	local b = this.bullet
	local ps

	if b.particles_name then
		ps = E:create_entity(b.particles_name)
		ps.particle_system.track_id = this.id

		simulation:queue_insert_entity(ps)
	end

	while store.tick_ts - b.ts + store.tick_length < b.flight_time do
		coroutine.yield()

		b.last_pos.x, b.last_pos.y = this.pos.x, this.pos.y
		this.pos.x, this.pos.y = SU.position_in_parabola(store.tick_ts - b.ts, b.from, b.speed, b.g)

		if b.align_with_trajectory then
			this.render.sprites[1].r = V.angleTo(this.pos.x - b.last_pos.x, this.pos.y - b.last_pos.y)
		elseif b.rotation_speed then
			this.render.sprites[1].r = this.render.sprites[1].r + b.rotation_speed * store.tick_length
		end

		if b.hide_radius then
			this.render.sprites[1].hidden = V.dist(this.pos.x, this.pos.y, b.from.x, b.from.y) < b.hide_radius or V.dist(this.pos.x, this.pos.y, b.to.x, b.to.y) < b.hide_radius
		end
	end

	if b.hit_payload then
		local hp

		if type(b.hit_payload) == "string" then
			hp = E:create_entity(b.hit_payload)
		else
			hp = b.hit_payload
		end

		hp.pos.x, hp.pos.y = b.to.x, b.to.y
		hp.spawn_from_bullet = true

		if hp.aura then
			hp.aura.level = this.bullet.level
		end

		if this.path_to_spawn then
			hp.path_to_spawn = this.path_to_spawn
		end

		simulation:queue_insert_entity(hp)
	end

	simulation:queue_remove_entity(this)
end

scripts.boss_cult_leader = {}

function scripts.boss_cult_leader.update(this, store)
	local path_pi, path_spi, path_ni
	local is_protected = true
	local current_life_threshold_teleport_index = 1
	local next_life_threshold_teleport = this.life_threshold_teleport.life_percentage[1]
	local spawners = LU.list_entities(store.entities, "mega_spawner")
	local megaspawner_boss

	for _, value in pairs(spawners) do
		if value.load_file == "level_015_spawner" then
			megaspawner_boss = value
		end
	end

	local cult_leader = table.filter(store.entities, function(k, v)
		return v.template_name == this.cult_leader_template_name
	end)[1]
	local glare = table.filter(store.entities, function(k, v)
		return v.template_name == this.glare_template_name
	end)[1]

	local function adjust_position(path)
		local nearest = P:nearest_nodes(this.pos.x, this.pos.y, {path}, {1})

		if #nearest > 0 then
			path_pi, path_spi, path_ni = unpack(nearest[1])
		end

		this.nav_path.pi = path_pi
		this.nav_path.spi = path_spi
		this.nav_path.ni = path_ni
	end

	local function aoe_attack(radius, damage_min, damage_max, damage_type, vis, bans, min_targets)
		local targets = table.filter(store.entities, function(_, e)
			return e.health and not e.health.dead and e.vis and band(e.vis.flags, bans) == 0 and band(e.vis.bans, vis) == 0 and U.is_inside_ellipse(e.pos, this.pos, radius)
		end)

		if targets and min_targets <= #targets then
			for i = 1, #targets do
				local target = targets[i]
				local dmin, dmax = damage_min, damage_max
				local d = E.assign_damage(damage_type, math.random(dmin, dmax), this.id, target.id)

				queue_damage(store, d)
			end
		end
	end

	local function update_armor()
		if is_protected then
			this.health.armor = this.close_armor
			this.health.magic_armor = this.close_magic_armor
		else
			this.health.armor = this.open_armor
			this.health.magic_armor = this.open_magic_armor
		end
	end

	local function check_life_threshold_stun()
		if next_life_threshold_teleport and this.health.hp * 100 / this.health.hp_max <= next_life_threshold_teleport then
			return true
		end

		return false
	end

	local function break_fn()
		return check_life_threshold_stun()
	end

	local function y_on_death()
		LU.kill_all_enemies(store, true)
		S:stop_all()

		megaspawner_boss.interrupt = true

		S:queue(this.sound_transform_in)
		S:queue("Stage15MydriasDeath")
		U.y_animation_play(this, "deathstart", nil, store.tick_ts)
		U.animation_start_default(this, "deathloop", nil, store.tick_ts, true)
		U.y_wait_unconditional(store, this.time_death)
		LU.kill_all_enemies(store, true)
		signal.emit("boss-killed", this)

		for _, t in pairs(store.entities) do
			if t.template_name == "controller_stage_15_cult_leader_tower" then
				t.boss_dead = true
				break
			end
		end
	end

	local function y_wait_for_blocker_cult_leader(store, this, blocker)
		local idle_anim = "walk"

		if not is_protected then
			idle_anim = "standingidle"
		end

		local pos = blocker.motion.arrived and blocker.pos or blocker.motion.dest
		local an, af = U.animation_name_facing_point(this, idle_anim, pos)

		U.animation_start_default(this, an, af, store.tick_ts, true)

		while not blocker.motion.arrived do
			coroutine.yield()

			if this.health.dead or this.unit.is_stunned or not table.contains(this.enemy.blockers, blocker.id) or blocker.health.dead or not store.entities[blocker.id] then
				return false
			end

			if blocker.unit.is_stunned then
				U.unblock_target(store, blocker)

				return false
			end
		end

		return true
	end

	local function y_enemy_walk_until_blocked_cult_leader(store, this, ignore_soldiers, func)
		local ranged, blocker
		local terrain_type = band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, bor(TERRAIN_LAND, TERRAIN_ICE)))

		while ignore_soldiers or not blocker and not ranged do
			if this.unit.is_stunned then
				return false
			end

			if func and func(store, this) then
				return false, nil, nil
			end

			if this.health.dead then
				return false
			end

			local node_valid = P:is_node_valid(this.nav_path.pi, this.nav_path.ni)

			if node_valid and not ignore_soldiers and this.ranged then
				for _, a in pairs(this.ranged.attacks) do
					if not a.disabled and (a.requires_magic == false or this.enemy.can_do_magic) and (a.hold_advance or store.tick_ts - a.ts > a.cooldown) then
						ranged = U.find_nearest_soldier(store.soldiers, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

						if ranged ~= nil then
							break
						end
					end
				end
			end

			if node_valid and not ignore_soldiers and #this.enemy.blockers > 0 then
				U.cleanup_blockers(store, this)

				blocker = store.entities[this.enemy.blockers[1]]
			end

			if ignore_soldiers or not blocker and not ranged then
				if not is_protected then
					U.y_animation_play(this, "close", nil, store.tick_ts)

					is_protected = true

					update_armor()
				end

				SU.y_enemy_walk_step_default(store, this)
			else
				U.animation_start_default(this, "standingidle", nil, store.tick_ts, true)
			end

			if terrain_type ~= band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, bor(TERRAIN_LAND, TERRAIN_ICE))) then
				return false, nil, nil
			end
		end

		return true, blocker, ranged
	end

	local function y_enemy_melee_attacks_cult_leader(store, this, target)
		for _, i in ipairs(this.melee.order) do
			do
				local ma = this.melee.attacks[i]
				local cooldown = ma.cooldown

				if ma.shared_cooldown then
					cooldown = this.melee.cooldown
				end

				if not ma.disabled and cooldown <= store.tick_ts - ma.ts and band(ma.vis_flags, target.vis.bans) == 0 and band(ma.vis_bans, target.vis.flags) == 0 and (not ma.fn_can or ma.fn_can(this, store, ma, target)) then
					if ma.type == "area" then
						local hit_pos = V.vclone(this.pos)
						local targets = table.filter(store.entities, function(_, e)
							return e.soldier and e.vis and e.health and not e.health.dead and band(e.vis.flags, ma.vis_bans) == 0 and band(e.vis.bans, ma.vis_flags) == 0 and U.is_inside_ellipse(e.pos, hit_pos, ma.damage_radius) and (not ma.fn_filter or ma.fn_filter(this, store, ma, e))
						end)

						if not targets or #targets < ma.min_count then
							goto label_1288_0
						end
					end

					ma.ts = store.tick_ts

					if math.random() >= ma.chance then
					-- block empty
					else
						log.paranoid("attack %i selected for entity %s", i, this.template_name)

						for _, aa in pairs(this.melee.attacks) do
							if aa ~= ma and aa.shared_cooldown then
								aa.ts = ma.ts
							end
						end

						ma.ts = store.tick_ts

						S:queue(ma.sound, ma.sound_args)

						local an, af = U.animation_name_facing_point(this, ma.animation, target.pos)

						for i = 1, #this.render.sprites do
							if this.render.sprites[i].animated then
								U.animation_start(this, an, af, store.tick_ts, false, i)
							end
						end

						local hit_pos = V.vclone(this.pos)

						if ma.hit_offset then
							hit_pos.x = hit_pos.x + (af and -1 or 1) * ma.hit_offset.x
							hit_pos.y = hit_pos.y + ma.hit_offset.y
						end

						local hit_times = ma.hit_times and ma.hit_times or {ma.hit_time}

						for i = 1, #hit_times do
							local hit_time = hit_times[i]
							local dodged = false

							if ma.dodge_time and target.dodge then
								local dodge_time = ma.dodge_time

								if target.dodge and target.dodge.time_before_hit then
									dodge_time = hit_time - target.dodge.time_before_hit
								end

								while dodge_time > store.tick_ts - ma.ts do
									if this.health.dead or this.unit.is_stunned and not ma.ignore_stun or this.dodge and this.dodge.active and not this.dodge.silent then
										return false
									end

									coroutine.yield()
								end

								dodged = SU.unit_dodges(store, target, false, ma, this)
							end

							while hit_time > store.tick_ts - ma.ts do
								if this.health.dead or this.unit.is_stunned and not ma.ignore_stun or this.dodge and this.dodge.active and not this.dodge.silent then
									return false
								end

								coroutine.yield()
							end

							S:queue(ma.sound_hit, ma.sound_hit_args)

							if ma.type == "melee" and not dodged and table.contains(this.enemy.blockers, target.id) then
								local d = E.assign_damage(DAMAGE_TRUE, 0, this.id, target.id)
								d.track_kills = this.track_kills ~= nil
								d.track_damage = ma.track_damage
								d.pop = ma.pop
								d.pop_chance = ma.pop_chance
								d.pop_conds = ma.pop_conds

								if ma.damage_min then
									d.damage_type = ma.damage_type
									d.value = math.ceil(this.unit.damage_factor * math.random(ma.damage_min, ma.damage_max))

									queue_damage(store, d)
								end

								if ma.mod then
									local mod = E:create_entity(ma.mod)

									mod.modifier.target_id = target.id
									mod.modifier.source_id = this.id

									simulation:queue_insert_entity(mod)
								end
							elseif ma.type == "area" then
								local targets = table.filter(store.entities, function(_, e)
									return e.soldier and e.vis and e.health and not e.health.dead and band(e.vis.flags, ma.vis_bans) == 0 and band(e.vis.bans, ma.vis_flags) == 0 and U.is_inside_ellipse(e.pos, hit_pos, ma.damage_radius) and (not ma.fn_filter or ma.fn_filter(this, store, ma, e))
								end)

								for i, e in ipairs(targets) do
									if e == target and dodged then
									-- block empty
									else
										if ma.count and i > ma.count then
											break
										end

										local d = E.assign_damage(ma.damage_type, math.ceil(this.unit.damage_factor * math.random(ma.damage_min, ma.damage_max)), this.id, e.id)
										d.pop = ma.pop
										d.pop_chance = ma.pop_chance
										d.pop_conds = ma.pop_conds

										if e.template_name == "soldier_reinforcement_stage_15_denas" then
											d.value = d.value * this.denas_ray_resistance
										end

										queue_damage(store, d)

										if ma.mod then
											local mod = E:create_entity(ma.mod)

											mod.modifier.target_id = e.id
											mod.modifier.source_id = this.id

											simulation:queue_insert_entity(mod)
										end
									end
								end
							end

							if ma.hit_fx and (not ma.hit_fx_once or i == 1) then
								local fx = E:create_entity(ma.hit_fx)

								fx.pos = V.vclone(hit_pos)

								if ma.hit_fx_offset then
									fx.pos.x = fx.pos.x + (af and -1 or 1) * ma.hit_fx_offset.x
									fx.pos.y = fx.pos.y + ma.hit_fx_offset.y
								end

								if ma.hit_fx_flip then
									fx.render.sprites[1].flip_x = af
								end

								fx.render.sprites[1].ts = store.tick_ts

								simulation:queue_insert_entity(fx)
							end

							if ma.hit_decal then
								local fx = E:create_entity(ma.hit_decal)

								fx.pos = V.vclone(hit_pos)
								fx.render.sprites[1].ts = store.tick_ts

								if ma.hit_decal_offset then
									fx.pos.x = fx.pos.x + (af and -1 or 1) * ma.hit_decal_offset.x
									fx.pos.y = fx.pos.y + ma.hit_decal_offset.y
								end

								simulation:queue_insert_entity(fx)
							end
						end

						while not U.animation_finished_default(this) do
							if this.health.dead or ma.ignore_stun and this.unit.is_stunned or this.dodge and this.dodge.active and not this.dodge.silent then
								return false
							end

							coroutine.yield()
						end

						U.animation_start_default(this, "standingidle", nil, store.tick_ts, true)

						return true
					end
				end
			end

			::label_1288_0::
		end

		return true
	end

	this.pos = this.teleport_pos[1]

	adjust_position(this.teleport_path[1])

	U.flags_add(this.vis, bor(F_ENEMY, F_BOSS))
	U.bans_add(this.vis, bor(F_RANGED, F_BLOCK))

	S:queue(this.sound_burrow_out)
	U.y_animation_play(this, "teleportout", true, store.tick_ts)
	U.animation_start_default(this, "walk", true, store.tick_ts, true)

	while not cult_leader.boss_fight_started do
		coroutine.yield()
	end

	signal.emit("boss_fight_start", this)
	signal.emit("change_power_button", "power_button_1", "bottom_powers_icons_0002", 25)

	megaspawner_boss.manual_wave = "BOSS1"
	U.flags_remove(this.vis, bor(F_ENEMY, F_BOSS))
	U.bans_remove(this.vis, bor(F_RANGED, F_BLOCK))
	glare.phase = 1

	::label_1276_0::

	while true do
		if this.health.dead then
			y_on_death()

			return
		end

		if this.unit.is_stunned and not this.cage_applied then
			SU.y_enemy_stun(store, this)
		else
			if check_life_threshold_stun() then
				U.flags_add(this.vis, bor(F_ENEMY, F_BOSS))
				U.bans_add(this.vis, bor(F_RANGED, F_BLOCK, F_MOD))
				cult_leader.boss_teleport = true
				this.ui.can_click = false
				this.ui.can_select = false
				this.health_bar.hidden = true
				SU.remove_modifiers(store, this)

				this.unit.marker_hidden = true

				S:queue(this.sound_burrow_in)
				U.y_animation_play(this, "teleportin", true, store.tick_ts)

				current_life_threshold_teleport_index = current_life_threshold_teleport_index + 1

				if current_life_threshold_teleport_index > #this.life_threshold_teleport.life_percentage then
					next_life_threshold_teleport = nil
				else
					next_life_threshold_teleport = this.life_threshold_teleport.life_percentage[current_life_threshold_teleport_index]
					megaspawner_boss.manual_wave = string.format("BOSS%i", current_life_threshold_teleport_index)
				end

				glare.phase = current_life_threshold_teleport_index

				U.y_wait_unconditional(store, this.teleport_away_duration)

				this.pos = this.teleport_pos[current_life_threshold_teleport_index]

				adjust_position(this.teleport_path[current_life_threshold_teleport_index])
				S:queue(this.sound_burrow_out)
				U.y_animation_play(this, "teleportout", true, store.tick_ts)

				is_protected = true

				update_armor()

				this.health_bar.hidden = false
				this.ui.can_click = true
				this.ui.can_select = true
				U.flags_remove(this.vis, bor(F_ENEMY, F_BOSS))
				U.bans_remove(this.vis, bor(F_RANGED, F_BLOCK, F_MOD))
			end

			local cont, blocker, ranged = y_enemy_walk_until_blocked_cult_leader(store, this, nil, break_fn)

			if not cont and not blocker and not is_protected then
				U.y_animation_play(this, "close", true, store.tick_ts)

				is_protected = true

				update_armor()
			end

			if not cont then
			-- block empty
			else
				if blocker then
					if not y_wait_for_blocker_cult_leader(store, this, blocker) then
						goto label_1276_0
					end

					if is_protected then
						S:queue(this.sound_uncloak)
						U.animation_start_default(this, "open", true, store.tick_ts)
						U.y_wait_unconditional(store, this.block_attack.delay)
						aoe_attack(this.block_attack.radius, this.block_attack.damage_min, this.block_attack.damage_max, this.block_attack.damage_type, this.block_attack.vis, this.block_attack.bans, this.block_attack.min_targets)
						U.y_animation_wait_default(this)
						U.animation_start_default(this, "standingidle", true, store.tick_ts, true)

						is_protected = false

						update_armor()
					end

					while SU.can_melee_blocker(store, this, blocker) do
						if not y_enemy_melee_attacks_cult_leader(store, this, blocker) then
							goto label_1276_0
						end

						if break_fn() then
							goto label_1276_0
						end

						coroutine.yield()
					end
				elseif ranged then
					while SU.can_range_soldier(store, this, ranged) and #this.enemy.blockers == 0 do
						if not SU.y_enemy_range_attacks(store, this, ranged) then
							goto label_1276_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

-- 大眼本体
scripts.controller_stage_16_overseer = {}

function scripts.controller_stage_16_overseer.get_info(this)
	return {
		damage_max = 0,
		damage_min = 0,
		lives = 0,
		magic_armor = 0,
		armor = 0,
		type = STATS_TYPE_ENEMY,
		hp = this.health.hp,
		hp_max = this.health.hp_max,
		damage_icon = this.info.damage_icon,
		immune = this.health.immune_to == DAMAGE_ALL_TYPES
	}
end

function scripts.controller_stage_16_overseer.update(this, store)
	local change_phase_ts = store.tick_ts
	local change_tower_ts = store.tick_ts
	local destroy_holder_last_ts = store.tick_ts
	local glare_last_ts = store.tick_ts
	local downgrade_last_ts = store.tick_ts
	local slow_last_ts = store.tick_ts
	local last_heal_ts = store.tick_ts
	local next_holder_to_destroy_i = 1
	local next_idle_anim_cooldown = math.random(this.idle_cooldown_min, this.idle_cooldown_max)
	local last_idle_anim_ts = store.tick_ts
	local change_tower_cooldown
	local change_tower_first_time = true
	local spawners = LU.list_entities(store.entities, "mega_spawner")
	local megaspawner_boss

	for _, value in pairs(spawners) do
		if value.load_file == "level_016_spawner" then
			megaspawner_boss = value
		end
	end

	local function set_phase(new_phase)
		this.phase = new_phase
		change_phase_ts = store.tick_ts
		megaspawner_boss.manual_wave = string.format("BOSS%i", this.phase)

		if this.change_tower_cooldown[this.phase] then
			if change_tower_first_time then
				change_tower_cooldown = this.first_time_cooldown
				change_tower_first_time = false
			else
				change_tower_cooldown = this.change_tower_cooldown[this.phase]
			end
		end
	end

	local function check_change_phase()
		for i, v in ipairs(this.phase_per_hp_threshold) do
			if this.health.hp <= this.health.hp_max * (this.phase_per_hp_threshold[i] / 100) and i > this.phase then
				set_phase(i)

				return
			end
		end

		if this.phase <= #this.phase_per_time and store.tick_ts - change_phase_ts >= this.phase_per_time[this.phase] then
			set_phase(this.phase + 1)

			return
		end
	end

	local function check_change_idle_anim()
		if store.tick_ts - last_idle_anim_ts >= next_idle_anim_cooldown then
			U.y_animation_play(this, this.idle_anims[math.random(1, #this.idle_anims)], nil, store.tick_ts, 1, 1)

			next_idle_anim_cooldown = math.random(this.idle_cooldown_min, this.idle_cooldown_max)
			last_idle_anim_ts = store.tick_ts
		end
	end

	local function spawn_blood()
		S:queue(this.sound_hurt)

		local blood = E:create_entity("decal_stage_16_overseer_blood")

		blood.pos = V.vclone(this.pos)
		blood.pos.y = blood.pos.y + 100

		simulation:queue_insert_entity(blood)
	end

	local function check_change_damaged_state()
		local life_percentage = this.health.hp * 100 / this.health.hp_max

		if life_percentage < this.life_hurt_threshold[1] then
			if table.contains(this.render.sprites[1].exo_hide_prefix, "hurt2") then
				table.remove(this.render.sprites[1].exo_hide_prefix, 1)
				spawn_blood()
			end
		elseif life_percentage < this.life_hurt_threshold[2] and table.contains(this.render.sprites[1].exo_hide_prefix, "hurt1") then
			table.remove(this.render.sprites[1].exo_hide_prefix, 2)
			table.insert(this.render.sprites[1].exo_hide_prefix, "hurt0")
			spawn_blood()
		end
	end

	local function check_last_phase_repeat()
		if this.phase >= #this.phase_per_hp_threshold then
			local time_to_wait = megaspawner_boss.spawner_waves.BOSS6[#megaspawner_boss.spawner_waves.BOSS6][1]

			if time_to_wait <= store.tick_ts - change_phase_ts then
				megaspawner_boss.manual_wave = nil

				coroutine.yield()

				change_phase_ts = store.tick_ts
				megaspawner_boss.manual_wave = string.format("BOSS%i", this.phase)
			end
		end
	end

	local function check_greatly_hurt()
		if this._greatly_hurt then
			this._greatly_hurt = false
			spawn_blood()
			change_tower_ts = change_tower_ts - 1
			destroy_holder_last_ts = destroy_holder_last_ts - 1
			glare_last_ts = glare_last_ts - 1
			downgrade_last_ts = downgrade_last_ts - 1
			last_heal_ts = last_heal_ts - 1
			slow_last_ts = slow_last_ts - 1
		end
	end

	local function check_spawner()
		if megaspawner_boss._spawned_all then
			megaspawner_boss._spawned_all = false
			-- megaspawner_boss.manual_wave = nil
			-- coroutine.yield()
			-- megaspawner_boss.manual_wave = string.format("BOSS%i", this.phase)
			megaspawner_boss.respawn = true
		end
	end

	U.animation_start_specific(this, "startidle1", false, store.tick_ts, false, 1)

	for i = 1, #this.hit_point_pos do
		local h = E:create_entity(this.hit_point_template)

		h.pos = V.vclone(this.hit_point_pos[i])
		h.boss = this

		simulation:queue_insert_entity(h)
	end

	this.idle_anims = this.idle_start_anims

	while store.wave_group_number == 0 do
		check_change_idle_anim()
		coroutine.yield()
	end

	signal.emit("boss_fight_start", this)
	S:queue(this.sound_unchain_center)
	U.animation_start(this, "startend1", nil, store.tick_ts, false, 1)
	U.y_wait_unconditional(store, fts(10))
	S:queue(this.sound_rumble)

	local shake = E:create_entity("aura_screen_shake")

	shake.aura.amplitude = 0.4
	shake.aura.duration = fts(30)
	shake.aura.freq_factor = 2

	simulation:queue_insert_entity(shake)
	U.y_wait_unconditional(store, fts(30))

	local shake = E:create_entity("aura_screen_shake")

	shake.aura.amplitude = 0.7
	shake.aura.duration = fts(20)
	shake.aura.freq_factor = 3

	simulation:queue_insert_entity(shake)
	U.y_animation_wait_default(this)

	this.idle_anims = this.idle_fight_anims
	last_idle_anim_ts = store.tick_ts

	set_phase(1)

	while true do
		if this.health.hp < 0 then
			this.health.dead = true
		end

		if this.health.dead then
			LU.kill_all_enemies(store, true)

			megaspawner_boss.interrupt = true

			signal.emit("boss_fight_end")
			signal.emit("pan-zoom-camera", 2, {
				x = 505,
				y = 520
			}, 1.5)
			signal.emit("show-curtains")
			signal.emit("hide-gui")
			signal.emit("start-cinematic")
			U.y_wait_unconditional(store, 2)
			signal.emit("boss-killed", this)
			S:queue(this.sound_death)
			U.y_animation_play(this, "deathstart", nil, store.tick_ts, 1)
			U.animation_start(this, "deathloop", nil, store.tick_ts, true, 1, true)
			U.y_wait_unconditional(store, 0.5)
			shoutbox.show(store, {
				text_key = "TAUNT_STAGE16_DENAS_AFTER_BOSSFIGHT_0001",
				pos = vec_2(510, 595),
				dialog = {0, 204, 204, 255},
				tail = "bottom-right",
				duration = 2.5
			})
			U.y_wait_unconditional(store, 3.5)
			S:queue(this.sound_rumble)
			U.y_animation_wait_default(this)

			local death_fx = E:create_entity("decal_stage_16_death_bright")

			death_fx.pos = V.vclone(this.pos)

			simulation:queue_insert_entity(death_fx)
			U.animation_start(death_fx, "death", nil, store.tick_ts, false, 1)
			U.animation_start(this, "death", nil, store.tick_ts, false, 1)
			U.y_wait_unconditional(store, 2)

			local shake = E:create_entity("aura_screen_shake")

			shake.aura.amplitude = 0.3
			shake.aura.duration = 8
			shake.aura.freq_factor = 2.5

			simulation:queue_insert_entity(shake)
			U.y_animation_wait_default(this)
			LU.kill_all_enemies(store, true)

			break
		end

		if this.destroy_holder_cooldown[this.phase] ~= nil and store.tick_ts - destroy_holder_last_ts >= this.destroy_holder_cooldown[this.phase] and next_holder_to_destroy_i <= #this.holders_to_destroy then
			local holder_by_id = table.filter(store.towers, function(k, v)
				return v.tower and not v.pending_removal and v.tower.holder_id == this.holders_to_destroy[next_holder_to_destroy_i]
			end)

			if holder_by_id and #holder_by_id > 0 then
				S:queue(this.sound_destroy_charge)
				U.animation_start_specific(this, "swaptowers1", false, store.tick_ts, nil, 1)

				if holder_by_id[1].tower and holder_by_id[1].tower.can_be_sold then
					holder_by_id[1].tower.blocked = true
					holder_by_id[1].ui.can_click = false
				end

				U.y_wait_unconditional(store, fts(70))
				S:queue(this.sound_destroy_ray)

				local bullet = E:create_entity(this.destroy_holders_bullet)

				bullet.pos = V.vclone(this.pos)
				bullet.pos.y = bullet.pos.y + 65
				bullet.bullet.from = V.vclone(bullet.pos)
				bullet.bullet.to = V.vclone(holder_by_id[1].pos)
				bullet.bullet.to.y = bullet.bullet.to.y + 20
				bullet.bullet.target_id = nil
				bullet.bullet.source_id = this.id

				simulation:queue_insert_entity(bullet)
				U.y_wait_unconditional(store, fts(2))

				local overseer_fx = E:create_entity("decal_stage_16_overseer_destroy_holder_bright")

				overseer_fx.pos = V.vclone(holder_by_id[1].pos)
				overseer_fx.render.sprites[1].ts = store.tick_ts
				overseer_fx.tween.ts = store.tick_ts

				simulation:queue_insert_entity(overseer_fx)
				U.y_wait_unconditional(store, fts(12))
				S:queue(this.sound_destroy_explosion)

				local holder_destroy = E:create_entity(this.destroy_holders_template)

				holder_destroy.pos = V.vclone(holder_by_id[1].pos)
				holder_destroy.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(holder_destroy)

				local holder_crater = E:create_entity(this.destroy_holders_crater_template)

				holder_crater.pos = V.vclone(holder_by_id[1].pos)
				holder_crater.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(holder_crater)
				simulation:queue_remove_entity(holder_by_id[1])

				destroy_holder_last_ts = store.tick_ts
				next_holder_to_destroy_i = next_holder_to_destroy_i + 1

				local nav_mesh_patch = this.nav_mesh_patches[holder_by_id[1].ui.nav_mesh_id]

				if nav_mesh_patch then
					log.todo("fixing nav_mesh for mesh_id:%s", holder_by_id[1].ui.nav_mesh_id)

					for k, v in pairs(nav_mesh_patch) do
						store.level.nav_mesh[k] = v
					end
				end

				S:queue(this.sound_rumble)

				local shake = E:create_entity("aura_screen_shake")

				shake.aura.amplitude = 0.7
				shake.aura.duration = fts(20)
				shake.aura.freq_factor = 3

				simulation:queue_insert_entity(shake)
				U.y_animation_wait_default(this)

				last_idle_anim_ts = store.tick_ts
			end
		end

		if this.health.hp < 0 then
			this.health.dead = true
			goto continue
		end

		if this.downgrade_cooldown[this.phase] ~= nil and store.tick_ts - downgrade_last_ts >= this.downgrade_cooldown[this.phase] then
			local can_downgrade_towers = table.filter(store.towers, function(k, t)
				return (not t.tower_holder) and not t.pending_removal and not t.tower.blocked and t.tower.type ~= "build_animation" and t.template_name ~= "tower_barrack_1" and t.template_name ~= "tower_archer_1" and t.template_name ~= "tower_mage_1" and t.template_name ~= "tower_engineer_1"
			end)
			if #can_downgrade_towers > 0 then
				local random_can_downgrade_towers = table.random_order(can_downgrade_towers)
				local downgrade_count = math.min(this.downgrade_count[this.phase], #random_can_downgrade_towers)

				downgrade_last_ts = store.tick_ts
				S:queue(this.sound_destroy_charge)
				U.animation_start_specific(this, "swaptowers1", false, store.tick_ts, nil, 1)
				for i = 1, downgrade_count do
					local target = random_can_downgrade_towers[i]
					target.tower.blocked = true
					target.ui.can_click = false
				end
				U.y_wait_unconditional(store, fts(70))
				S:queue(this.sound_destroy_ray)

				for i = 1, downgrade_count do
					local target = random_can_downgrade_towers[i]
					local bullet = E:create_entity("bullet_stage_16_overseer_downgrade_towers")
					bullet.pos = V.vclone(this.pos)
					bullet.pos.y = bullet.pos.y + 65
					bullet.bullet.from = V.vclone(bullet.pos)
					bullet.bullet.to = V.vclone(target.pos)
					bullet.bullet.to.y = bullet.bullet.to.y + 20
					bullet.bullet.target_id = nil
					bullet.bullet.source_id = this.id

					simulation:queue_insert_entity(bullet)
				end
				U.y_wait_unconditional(store, fts(2))

				for i = 1, downgrade_count do
					local target = random_can_downgrade_towers[i]
					local overseer_fx = E:create_entity("decal_stage_16_overseer_destroy_holder_bright")

					overseer_fx.pos = V.vclone(target.pos)
					overseer_fx.render.sprites[1].ts = store.tick_ts
					overseer_fx.tween.ts = store.tick_ts

					simulation:queue_insert_entity(overseer_fx)
				end

				U.y_wait_unconditional(store, fts(12))
				S:queue(this.sound_destroy_explosion)

				for i = 1, downgrade_count do
					SU.downgrade_tower(store, random_can_downgrade_towers[i])
				end

				S:queue(this.sound_rumble)

				local shake = E:create_entity("aura_screen_shake")

				shake.aura.amplitude = 0.6
				shake.aura.duration = fts(20)
				shake.aura.freq_factor = 3

				simulation:queue_insert_entity(shake)
				U.y_animation_wait_default(this)

				last_idle_anim_ts = store.tick_ts
			else
				downgrade_last_ts = downgrade_last_ts + 1
			end
		end

		if this.health.hp < 0 then
			this.health.dead = true
			goto continue
		end

		if this.glare_cooldown[this.phase] ~= nil and store.tick_ts - glare_last_ts >= this.glare_cooldown[this.phase] then
			local can_affect_paths = {}
			local direction
			for _, enemy in pairs(store.enemies) do
				if enemy.template_name ~= "enemy_overseer_hit_point" then
					can_affect_paths[enemy.nav_path.pi] = true
				end
			end

			local can_affect_path_count = 0
			for _, path in pairs(can_affect_paths) do
				if can_affect_paths[path] then
					can_affect_path_count = can_affect_path_count + 1
				end
			end

			local index = math.random(1, can_affect_path_count)
			for path, _ in pairs(can_affect_paths) do
				index = index - 1
				if index == 0 then
					direction = path + 1
				end
			end

			if not direction then
				glare_last_ts = glare_last_ts + 1
			else
				glare_last_ts = store.tick_ts
				local affect_paths = direction <= 3 and {1, 2} or {3, 4}

				U.y_animation_play(this, "marktower" .. direction, false, store.tick_ts, 1, 1)
				for _, enemy in pairs(store.enemies) do
					if table.contains(affect_paths, enemy.nav_path.pi) and enemy.template_name ~= "enemy_overseer_hit_point" then
						local glare_mod = E:create_entity("mod_glare")
						glare_mod.modifier.source_id = this.id
						glare_mod.modifier.target_id = enemy.id
						glare_mod.modifier.duration = this.glare_duration[this.phase]
						simulation:queue_insert_entity(glare_mod)
					end
				end
				last_idle_anim_ts = store.tick_ts
			end
		end

		if this.health.hp < 0 then
			this.health.dead = true
			goto continue
		end

		if this.heal_cooldown[this.phase] ~= nil and store.tick_ts - last_heal_ts >= this.heal_cooldown[this.phase] then
			last_heal_ts = store.tick_ts
			local heal_duration = this.heal_duration[this.phase]
			local heal_per_second = this.heal_per_second[this.phase]

			U.y_animation_play(this, "swaptowers1", false, store.tick_ts, nil, 1)

			for _, e in pairs(store.enemies) do
				if e.template_name == "enemy_overseer_hit_point" then
					local glare_mod = E:create_entity("mod_glare")
					glare_mod.modifier.source_id = this.id
					glare_mod.modifier.target_id = e.id
					glare_mod.modifier.duration = heal_duration
					simulation:queue_insert_entity(glare_mod)
				end
			end

			local heal_mod = E:create_entity("mod_heal_overseer")
			heal_mod.modifier.source_id = this.id
			heal_mod.modifier.target_id = this.id
			heal_mod.modifier.duration = heal_duration
			heal_mod.hps.heal_min = heal_per_second
			heal_mod.hps.heal_max = heal_per_second
			simulation:queue_insert_entity(heal_mod)

			last_idle_anim_ts = store.tick_ts
		end

		if this.health.hp < 0 then
			this.health.dead = true
			goto continue
		end

		if this.change_tower_cooldown[this.phase] and change_tower_cooldown and change_tower_cooldown <= store.tick_ts - change_tower_ts then
			local towers = table.filter(store.towers, function(k, v)
				return not v.pending_removal and not v.tower_holder and v.tower and not v.tower.blocked and v.tower.type ~= "build_animation" and v.tower.can_be_sold and v.tower.can_be_mod
			end)
			local holders = table.filter(store.towers, function(k, v)
				return not v.pending_removal and v.tower and v.tower.type == "holder"
			end)

			if towers and #towers > 0 then
				towers = table.random_order(towers)

				if holders and #holders > 0 then
					holders = table.random_order(holders)
				end

				S:queue(this.sound_teleport_charge)

				local start_ts = store.tick_ts

				U.animation_start_specific(this, "swaptowers1", false, store.tick_ts, nil, 1)

				local tower_index = 1

				for i = 1, this.change_tower_amount[this.phase] do
					if tower_index <= #towers and holders and tower_index <= #holders then
						local change_tower_fx = E:create_entity(this.change_towers_template)

						change_tower_fx.pos = towers[tower_index].pos
						change_tower_fx.render.sprites[1].ts = store.tick_ts
						change_tower_fx.tween.ts = store.tick_ts

						simulation:queue_insert_entity(change_tower_fx)

						local change_tower_fx = E:create_entity(this.change_towers_template)

						change_tower_fx.pos = holders[tower_index].pos
						change_tower_fx.render.sprites[1].ts = store.tick_ts
						change_tower_fx.tween.ts = store.tick_ts

						simulation:queue_insert_entity(change_tower_fx)
						towers[tower_index].ui.can_click = false
						holders[tower_index].ui.can_click = false
						towers[tower_index].tower.blocked = true
						holders[tower_index].tower.blocked = true
						signal.emit("force-tower-swap", towers[tower_index], holders[tower_index])
					elseif (not holders or tower_index > #holders) and #towers >= tower_index + 1 then
						local change_tower_fx = E:create_entity(this.change_towers_template)

						change_tower_fx.pos = towers[tower_index].pos
						change_tower_fx.render.sprites[1].ts = store.tick_ts
						change_tower_fx.tween.ts = store.tick_ts

						simulation:queue_insert_entity(change_tower_fx)

						local change_tower_fx = E:create_entity(this.change_towers_template)

						change_tower_fx.pos = towers[tower_index + 1].pos
						change_tower_fx.render.sprites[1].ts = store.tick_ts
						change_tower_fx.tween.ts = store.tick_ts

						simulation:queue_insert_entity(change_tower_fx)
						signal.emit("force-tower-swap", towers[tower_index], towers[tower_index + 1])
						towers[tower_index].ui.can_click = false
						towers[tower_index + 1].ui.can_click = false
						towers[tower_index].tower.blocked = true
						towers[tower_index + 1].tower.blocked = true
						tower_index = tower_index + 1
					end

					tower_index = tower_index + 1
				end

				U.y_wait_unconditional(store, this.swap_delay + 1)
				tower_index = 1

				for i = 1, this.change_tower_amount[this.phase] do
					if tower_index <= #towers and holders and tower_index <= #holders then
						local controller = E:create_entity("controller_tower_swap_overseer")

						controller.tower_1 = towers[tower_index]
						controller.tower_2 = holders[tower_index]

						simulation:queue_insert_entity(controller)
					elseif (not holders or tower_index > #holders) and #towers >= tower_index + 1 then
						local controller = E:create_entity("controller_tower_swap_overseer")

						controller.tower_1 = towers[tower_index]
						controller.tower_2 = towers[tower_index + 1]

						simulation:queue_insert_entity(controller)

						tower_index = tower_index + 1
					end

					tower_index = tower_index + 1
				end

				U.y_animation_wait_default(this)

				tower_index = 1
				for i = 1, this.change_tower_amount[this.phase] do
					if tower_index <= #towers and holders and tower_index <= #holders then
						towers[tower_index].ui.can_click = true
						holders[tower_index].ui.can_click = true
						towers[tower_index].tower.blocked = false
						holders[tower_index].tower.blocked = false
					elseif (not holders or tower_index > #holders) and #towers >= tower_index + 1 then
						towers[tower_index].ui.can_click = true
						towers[tower_index + 1].ui.can_click = true
						towers[tower_index].tower.blocked = false
						towers[tower_index + 1].tower.blocked = false
						tower_index = tower_index + 1
					end

					tower_index = tower_index + 1
				end

				last_idle_anim_ts = store.tick_ts
				change_tower_ts = start_ts
				change_tower_cooldown = this.change_tower_cooldown[this.phase]
			else
				change_tower_ts = change_tower_ts + 1
			end
		end

		if this.health.hp < 0 then
			this.health.dead = true
			goto continue
		end

		if this.slow_cooldown[this.phase] ~= nil and store.tick_ts - slow_last_ts >= this.slow_cooldown[this.phase] then
			local towers = table.filter(store.towers, function(k, v)
				return not v.tower_holder
			end)
			local slow_count = math.min(this.slow_count[this.phase], #towers)
			if #towers > 0 then
				towers = table.random_order(towers)
				S:queue(this.sound_teleport_charge)
				slow_last_ts = store.tick_ts

				U.animation_start_specific(this, "swaptowers1", false, store.tick_ts, nil, 1)

				for i = 1, slow_count do
					local change_tower_fx = E:create_entity(this.change_towers_template)
					change_tower_fx.pos = towers[i].pos
					change_tower_fx.render.sprites[1].ts = store.tick_ts
					change_tower_fx.tween.ts = store.tick_ts
					simulation:queue_insert_entity(change_tower_fx)
				end

				U.y_wait_unconditional(store, this.swap_delay + 1)

				for i = 1, slow_count do
					local slow_mod = E:create_entity("mod_slow_overseer")
					slow_mod.modifier.source_id = this.id
					slow_mod.modifier.target_id = towers[i].id
					simulation:queue_insert_entity(slow_mod)
				end

				U.y_animation_wait_default(this)
				last_idle_anim_ts = store.tick_ts
			else
				slow_last_ts = slow_last_ts + 1
			end
		end

		if this.health.hp < 0 then
			this.health.dead = true
			goto continue
		end

		check_change_phase()
		check_last_phase_repeat()
		check_change_damaged_state()
		check_spawner()
		check_change_idle_anim()
		check_greatly_hurt()

		::continue::
		coroutine.yield()
	end
end

scripts.controller_stage_19_navira_ball_rotation = {}

function scripts.controller_stage_19_navira_ball_rotation.update(this, store)
	local rot_phase = 0

	while true do
		rot_phase = rot_phase + this.fire_ball_rot_speed * store.tick_length

		for i, t in ipairs(this.balls) do
			if t then
				local a = (i * 2 * math.pi / this.balls_count + rot_phase) % (2 * math.pi)

				t.pos = U.point_on_ellipse(this.center_pos, this.fire_ball_rot_radius, a)
			end
		end

		coroutine.yield()
	end
end

scripts.bullet_stage_19_navira_fire_ball_ray = {}

function scripts.bullet_stage_19_navira_fire_ball_ray.update(this, store)
	local b = this.bullet
	local s = this.render.sprites[1]
	local target

	if b.target_id then
		target = store.entities[b.target_id]
	end

	local dest = V.vclone(b.to)

	s.scale = s.scale or V.v(1, 1)
	s.ts = store.tick_ts

	local angle = V.angleTo(dest.x - this.pos.x, dest.y - this.pos.y)

	s.r = angle
	s.scale.x = V.dist(dest.x, dest.y, this.pos.x, this.pos.y) / this.image_width

	U.animation_start_default(this, "run", nil, store.tick_ts, false)
	U.y_wait_unconditional(store, b.hit_time)

	local mods_added = {}

	if target and (b.mod or b.mods) then
		local mods = b.mods or {b.mod}

		for _, mod_name in ipairs(mods) do
			local m = E:create_entity(mod_name)

			m.modifier.target_id = b.target_id

			table.insert(mods_added, m)
			simulation:queue_insert_entity(m)
		end
	end

	U.y_animation_wait_default(this)
	simulation:queue_remove_entity(this)
end

scripts.mod_bullet_stage_19_navira_fire_ball_ray_stun = {}

function scripts.mod_bullet_stage_19_navira_fire_ball_ray_stun.update(this, store)
	local m = this.modifier
	local target = store.entities[m.target_id]

	if not target then
		simulation:queue_remove_entity(this)

		return
	end

	m.ts = store.tick_ts

	SU.tower_block_inc(target)

	this.pos = target.pos

	if this.tween and not this.tween.disabled then
		this.tween.ts = store.tick_ts
	end

	U.y_animation_play(this, "start", nil, store.tick_ts)
	U.animation_start_default(this, "loop", nil, store.tick_ts, true)

	local start_ts = store.tick_ts

	while store.tick_ts - start_ts < m.duration do
		if this.remove then
			break
		end

		coroutine.yield()
	end

	U.y_animation_play(this, "end", nil, store.tick_ts)
	SU.tower_block_dec(target)
	simulation:queue_remove_entity(this)
end

scripts.boss_navira = {}

function scripts.boss_navira.update(this, store)
	local spawners = LU.list_entities(store.entities, "mega_spawner")
	local megaspawner_boss

	for _, value in pairs(spawners) do
		if value.load_file == "level_019_spawner" then
			megaspawner_boss = value
		end
	end

	local current_phase = 1
	local is_tornado = false
	local tornado_ts

	this.corruption_ts = store.tick_ts

	local spawn_ts = store.tick_ts

	local function check_tornado_in()
		return not is_tornado and current_phase <= #this.tornado_hp_trigger and this.health.hp < this.tornado_hp_trigger[current_phase] * this.health.hp_max
	end

	local function check_tornado_out()
		return is_tornado and store.tick_ts - tornado_ts > this.tornado_duration
	end

	local function break_fn()
		if not this.corruption_kr5.enabled and not is_tornado and store.tick_ts - this.corruption_ts > this.corruption_kr5.cooldown then
			this.corruption_kr5.enabled = true
		end

		return check_tornado_in() or check_tornado_out()
	end

	local function shoot_fire_ball(target, offset_y, flip_y)
		local b = E:create_entity(this.fire_ball_bullet_t)

		b.pos = V.vclone(this.pos)
		b.pos.y = b.pos.y + offset_y
		b.bullet.from = V.vclone(b.pos)

		if type(target) == "cdata" then
			b.bullet.to = V.vclone(target)
			b.bullet.target_id = nil
		else
			b.bullet.to = V.vclone(target.pos)
			b.bullet.target_id = target.id
		end

		b.bullet.source_id = this.id

		if flip_y then
			b.render.sprites[1].scale = V.v(1, -1)
		end

		simulation:queue_insert_entity(b)
	end

	local function y_on_death()
		LU.kill_all_enemies(store, true)
		S:stop_all()

		megaspawner_boss.interrupt = true

		if is_tornado then
			S:queue(this.sound_transform_out)
			simulation:queue_remove_entity(this.tornado_aura)
			U.y_animation_play(this, "tornadoend", nil, store.tick_ts)
		end

		S:queue(this.sound_death)
		U.animation_start_default(this, "death", nil, store.tick_ts, false)

		local x_mult = this.render.sprites[1].flip_x and -1 or 1

		shoot_fire_ball(V.v(this.pos.x + 100 * x_mult, this.pos.y + 100), 25)
		U.y_wait_unconditional(store, fts(32))
		shoot_fire_ball(V.v(this.pos.x - 70 * x_mult, this.pos.y + 120), 25)
		U.y_wait_unconditional(store, fts(18))
		shoot_fire_ball(V.v(this.pos.x, this.pos.y + 160), 25)
		U.y_wait_unconditional(store, fts(61))
		shoot_fire_ball(V.v(this.pos.x - 20 * x_mult, this.pos.y + 160), 0)

		local delays = {9, 7, 5, 5, 3, 2, 2, 2, 2}

		for i = 1, #delays do
			U.y_wait_unconditional(store, fts(delays[i]))
			shoot_fire_ball(V.v(this.pos.x + math.random(-70, 70), this.pos.y + math.random(120, 160)), 0, math.random(1, 2) > 1)
		end

		U.y_animation_wait_default(this)
		LU.kill_all_enemies(store, true)
		signal.emit("boss-killed", this)

		this.bossfight_ended = true
	end

	local function find_tower(towers_chosen)
		local towers = {}

		for _, v in pairs(store.entities) do
			if v.tower and v.tower.can_be_mod and not v.tower.blocked and not v.tower_holder and not table.contains(towers_chosen, v) then
				table.insert(towers, v)
			end
		end

		return towers[math.random(1, #towers)]
	end

	local function tornado_in()
		S:queue(this.sound_transform_in)

		current_phase = current_phase + 1

		U.y_animation_play(this, "tornadoin", nil, store.tick_ts)
		U.animation_start_default(this, "tornadoloop", nil, store.tick_ts, true)

		this.render.sprites[1].angles.walk = {"tornadoloop", "tornadoloop"}
		tornado_ts = store.tick_ts
		is_tornado = true

		U.unblock_all(store, this)

		U.bans_add(this.vis, bor(F_BLOCK, F_STUN))
		U.speed_mul_self(this, this.tornado_speed_mult)
		this.health_bar._offset_y = this.health_bar.offset.y
		U.change_health_bar_offset_run_time(this.health_bar, 115)
		this.tornado_aura = E:create_entity(this.tornado_aura_t)
		this.tornado_aura.aura.source_id = this.id

		simulation:queue_insert_entity(this.tornado_aura)

		this.corruption_kr5.enabled = false
	end

	local function tornado_out()
		S:queue(this.sound_transform_out)
		U.animation_start_default(this, "tornadoend", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, fts(18))

		local towers_chosen = {}
		local balls = this.tornado_balls_count[current_phase - 1]

		for i = 1, balls do
			local tower = find_tower(towers_chosen)

			if tower then
				shoot_fire_ball(tower, 80)
				table.insert(towers_chosen, tower)
			end

			U.y_wait_unconditional(store, fts(10 / balls))
		end

		U.y_animation_wait_default(this)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)

		is_tornado = false
		this.render.sprites[1].angles.walk = {"idle", "idle"}
		U.bans_remove(this.vis, bor(F_BLOCK, F_STUN))
		U.speed_div_self(this, this.tornado_speed_mult)
		U.change_health_bar_offset_run_time(this.health_bar, this.health_bar._offset_y)

		simulation:queue_remove_entity(this.tornado_aura)

		this.corruption_kr5.enabled = true
	end

	U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	U.y_wait_unconditional(store, 2)

	this.tween.disabled = true

	signal.emit("boss_fight_start", this)

	megaspawner_boss.manual_wave = "BOSS"

	while true do
		if this.health.dead then
			y_on_death()

			return
		end

		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		elseif check_tornado_out() then
			tornado_out()
		elseif check_tornado_in() then
			tornado_in()
		else
			if this.render.sprites[1].z >= Z_OBJECTS_COVERS and store.tick_ts - spawn_ts > 5 then
				this.render.sprites[1].z = Z_OBJECTS
			end

			local cont, blocker = SU.y_enemy_walk_until_blocked(store, this, nil, break_fn)

			if not cont then
			-- block empty
			elseif not blocker or not SU.y_wait_for_blocker(store, this, blocker) then
			-- block empty
			else
				while SU.can_melee_blocker(store, this, blocker) do
					if not SU.y_enemy_melee_attacks(store, this, blocker) then
						break
					end

					coroutine.yield()
				end
			end
		end

		coroutine.yield()
	end
end

function scripts.boss_navira.on_corrupt(this, store)
	if not this.corruption_kr5.enabled then
		return
	end

	U.heal(this, this.corruption_kr5.hp)
	this.corruption_kr5.enabled = false
	this.corruption_ts = store.tick_ts

	local m = E:create_entity(this.mod_heal)

	m.modifier.target_id = this.id

	simulation:queue_insert_entity(m)
end

scripts.mod_boss_crocs_tower_timed_destroy = {}

function scripts.mod_boss_crocs_tower_timed_destroy.insert(this, store)
	local target = store.entities[this.modifier.target_id]

	if not target then
		return false
	end

	target.tower._type = target.tower.type
	target.tower._prevent_timed_destroy_price = this._prevent_timed_destroy_price
	target.tower._prevent_timed_destroy = false
	target.tower.type = "tower_timed_destroy"

	local was_clickeable = target.ui.can_click

	SU.tower_block_inc(target)

	if this.can_prevent_destroy then
		target.ui.can_click = was_clickeable
	end

	return true
end

function scripts.mod_boss_crocs_tower_timed_destroy.update(this, store)
	local target = store.entities[this.modifier.target_id]
	local function find_boss_id()
		local boss_table = table.filter(store.entities, function(k, v)
			return v.boss_crocs_level ~= nil
		end)

		if not boss_table or #boss_table < 1 then
			return nil
		else
			return boss_table[1].id
		end
	end

	local boss_id = find_boss_id()
	local ignore_boss = boss_id == nil

	local function is_boss_alive()
		if not boss_id or not store.entities[boss_id] then
			boss_id = find_boss_id()
		end

		if not boss_id or store.entities[boss_id].health.dead then
			return false
		else
			return true
		end
	end

	this.pos = target.pos

	U.animation_start(this, "spawn", nil, store.tick_ts, false, 1)
	U.animation_start(this, "spawn", nil, store.tick_ts, false, 2)
	U.y_animation_wait_default(this)
	U.animation_start(this, "run", nil, store.tick_ts, true, 1)
	U.animation_start(this, "run", nil, store.tick_ts, true, 2)

	local arborean_mage_towers_ids = {}

	for _, e in pairs(store.entities) do
		if e.template_name == "tower_stage_22_arborean_mages" then
			table.insert(arborean_mage_towers_ids, e.id)
		end
	end

	local start_ts = store.tick_ts

	while true do
		if not this.can_prevent_destroy then
			if target.tower._prevent_timed_destroy then
				break
			end

			if target.ui.can_click and this.needs_arborean_mages_to_clean then
				local found_arborean_tower = false

				for _, v in pairs(arborean_mage_towers_ids) do
					if store.entities[v] and not store.entities[v].health.dead then
						found_arborean_tower = true

						break
					end
				end

				if not found_arborean_tower then
					target.ui.can_click = false
				end
			end
		end

		if not ignore_boss and not is_boss_alive() then
			break
		end

		if store.tick_ts - start_ts >= this.destroy_tower_cooldown then
			target.ui.can_click = false
			target.tower.type = target.tower._type
			target.tower.blocked = true

			U.animation_start(this, "destroytower", nil, store.tick_ts, false, 1)
			U.animation_start(this, "destroytower", nil, store.tick_ts, false, 2)
			U.y_wait_unconditional(store, fts(40))

			TU.destroy_tower(store, target)

			U.y_animation_wait_default(this)
			simulation:queue_remove_entity(this)
		end

		coroutine.yield()
	end

	target.tower.type = target.tower._type

	SU.tower_block_dec(target)
	U.y_animation_wait_default(this)
	U.animation_start(this, "dissipate", nil, store.tick_ts, false, 1)
	U.animation_start(this, "dissipate", nil, store.tick_ts, false, 2)
	U.y_animation_wait_default(this)
	simulation:queue_remove_entity(this)
end

scripts.aura_bullet_boss_crocs_poison_rain_lvl1 = {}

function scripts.aura_bullet_boss_crocs_poison_rain_lvl1.update(this, store)
	local first_hit_ts
	local last_hit_ts = 0
	local cycles_count = 0
	local victims_count = 0

	last_hit_ts = store.tick_ts - this.aura.cycle_time

	U.y_animation_play(this, "in", nil, store.tick_ts)
	U.animation_start_default(this, "idle", nil, store.tick_ts, true)

	while true do
		if this.interrupt then
			last_hit_ts = 1e+99
		end

		if store.tick_ts - this.aura.ts > this.actual_duration then
			break
		end

		if not (store.tick_ts - last_hit_ts >= this.aura.cycle_time) or this.aura.apply_duration and first_hit_ts and store.tick_ts - first_hit_ts > this.aura.apply_duration then
		-- block empty
		else
			if this.render and this.aura.cast_resets_sprite_id then
				this.render.sprites[this.aura.cast_resets_sprite_id].ts = store.tick_ts
			end

			first_hit_ts = first_hit_ts or store.tick_ts
			last_hit_ts = store.tick_ts
			cycles_count = cycles_count + 1

			local targets = table.filter(store.soldiers, function(k, v)
				return v.unit and v.vis and v.health and not v.health.dead and band(v.vis.flags, this.aura.vis_bans) == 0 and band(v.vis.bans, this.aura.vis_flags) == 0 and U.is_inside_ellipse(v.pos, this.pos, this.aura.radius) and (not this.aura.allowed_templates or table.contains(this.aura.allowed_templates, v.template_name)) and (not this.aura.excluded_templates or not table.contains(this.aura.excluded_templates, v.template_name)) and (not this.aura.filter_source or this.aura.source_id ~= v.id)
			end)

			for i, target in ipairs(targets) do
				if this.aura.targets_per_cycle and i > this.aura.targets_per_cycle then
					break
				end

				if this.aura.max_count and victims_count >= this.aura.max_count then
					break
				end

				local mods = this.aura.mods or {this.aura.mod}

				for _, mod_name in ipairs(mods) do
					local new_mod = E:create_entity(mod_name)

					new_mod.modifier.level = this.aura.level
					new_mod.modifier.target_id = target.id
					new_mod.modifier.source_id = this.id

					if this.aura.hide_source_fx and target.id == this.aura.source_id then
						new_mod.render = nil
					end

					simulation:queue_insert_entity(new_mod)

					victims_count = victims_count + 1
				end
			end
		end

		::label_200_0::

		coroutine.yield()
	end

	signal.emit("aura-apply-mod-victims", this, victims_count)
	simulation:queue_remove_entity(this)
end

scripts.boss_crocs = {}

function scripts.boss_crocs.update(this, store)
	if this.boss_crocs_level == 1 and not this._placed_from_tunnel then
		U.bans_add(this.vis, F_RANGED)
		U.bans_add(this.vis, F_BLOCK)

		if this.sound_events and this.sound_events.raise then
			S:queue(this.sound_events.raise)
		end

		this.render.sprites[1].flip_x = true
		this.health_bar.hidden = true
		U.animation_start_default(this, "fall", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, fts(20))

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.7
		shake.aura.duration = 0.5
		shake.aura.freq_factor = 3

		simulation:queue_insert_entity(shake)
		U.y_wait_unconditional(store, fts(46))

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.5
		shake.aura.duration = 1
		shake.aura.freq_factor = 2

		simulation:queue_insert_entity(shake)

		for _, e in pairs(store.entities) do
			if e.template_name == "tower_stage_22_arborean_mages" then
				e.escape = true
			end
		end

		local rocks_fall_ts = store.tick_ts

		for _, v in pairs(this.rocks_fall_fx) do
			local fx = E:create_entity(v)

			fx.pos = V.vclone(this.rocks_fall_fx_pos)
			fx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(fx)
		end

		local rocks_index = 0

		for _, mask_settings in pairs(this.masks_to_spawn) do
			while store.tick_ts < rocks_fall_ts + mask_settings[2] do
				coroutine.yield()
			end

			rocks_index = rocks_index + 1

			local shake = E:create_entity("aura_screen_shake")

			shake.aura.amplitude = 1.4
			shake.aura.duration = 0.5
			shake.aura.freq_factor = 3

			simulation:queue_insert_entity(shake)

			for _, e in pairs(store.entities) do
				if e.template_name == mask_settings[1] then
					e.render.sprites[1].hidden = false
				end

				if e.template_name == "tower_stage_22_arborean_mages" then
					simulation:queue_remove_entity(e)
				end

				if e.template_name == "controller_stage_22_boss_crocs" then
					e.rocks_fall = true
				end

				if rocks_index == 3 and e.template_name == "decal_stage_22_rune_rock" and e.pos.x > 400 and e.pos.x < 600 then
					simulation:queue_remove_entity(e)
				end
			end

			for _, kill_position in pairs(mask_settings[3]) do
				local soldiers = U.find_soldiers_in_range(store.soldiers, kill_position[1], 0, kill_position[2], 0, 0)

				if soldiers and #soldiers > 0 then
					for _, sold in ipairs(soldiers) do
						local d = E.assign_damage(DAMAGE_INSTAKILL, 99, this.id, sold.id)
						d.pop = nil

						queue_damage(store, d)
					end
				end
			end
		end

		for _, e in pairs(store.entities) do
			if e.pos and e.pos.y < 100 and (e.template_name == "decal_defense_flag" or e.template_name == "decal_defend_point" or e.template_name == "decal_upgrade_alliance_flux_altering_coils" or e.template_name == "decal_upgrade_alliance_seal_of_punishment") then
				simulation:queue_remove_entity(e)
			end
		end

		SU.y_enemy_animation_wait(this)
		signal.emit("end-cinematic")

		if not this.health.dead then
			U.bans_remove(this.vis, F_RANGED)
			U.bans_remove(this.vis, F_BLOCK)
			this.health_bar.hidden = nil
		end
	end

	local a
	local ab = this.melee.attacks[1]
	local as = this.timed_attacks.list[1]

	as.ts = store.tick_ts

	local cg = store.count_groups[as.count_group_type]
	local attack_execute = this.timed_attacks.list[2]
	local attack_towers = this.timed_attacks.list[3]
	local attack_rain = this.timed_attacks.list[4]

	attack_towers.ts = store.tick_ts

	if attack_rain then
		attack_rain.ts = store.tick_ts
	end

	if this.evolution_amount == nil then
		this.evolution_amount = 0
	end

	local spawners = LU.list_entities(store.entities, "mega_spawner")
	local megaspawner_boss

	for _, value in pairs(spawners) do
		if value.load_file == "level_022_spawner" then
			megaspawner_boss = value
		end
	end

	local function is_on_valid_node()
		return P:is_node_valid(this.nav_path.pi, this.nav_path.ni)
	end

	local function ready_to_spawn()
		if not is_on_valid_node() then
			return false
		end

		local node_limit = math.floor(as.min_distance_from_end[this.nav_path.pi] / P.average_node_dist)
		local nodes_to_end = P:get_end_node(this.nav_path.pi) - this.nav_path.ni

		return store.tick_ts - as.ts > as.cooldown and node_limit < nodes_to_end and (not cg[as.count_group_name] or cg[as.count_group_name] < as.count_group_max)
	end

	local function attack_is_tower_valid(v, a)
		local is_tower = v.tower and not v.pending_removal and (not a.excluded_templates or not table.contains(a.excluded_templates, v.template_name)) and v.vis and band(v.vis.flags, a.vis_bans) == 0 and band(v.vis.bans, a.vis_flags) == 0 and v.tower.can_be_mod and U.is_inside_ellipse(v.pos, this.pos, a.max_range)

		return is_tower
	end

	local function get_towers_to_eat()
		local targets = table.filter(store.towers, function(k, v)
			return attack_is_tower_valid(v, attack_towers)
		end)

		if targets and #targets > 0 then
			return targets
		end

		return nil
	end

	local function get_executable_blocker()
		local executable_blocker = {}

		for _, blocker_id in pairs(this.enemy.blockers) do
			local blocker = store.entities[blocker_id]

			if not blocker then
			-- block empty
			elseif not blocker.health or blocker.health.dead then
			-- block empty
			elseif blocker.health.hp / blocker.health.hp_max > attack_execute.hp_threshold then
			-- block empty
			elseif not blocker.motion.arrived then
			-- block empty
			else
				table.insert(executable_blocker, blocker)
			end
		end

		return executable_blocker
	end

	local function ready_to_execute()
		if ab.disabled then
			return false
		end

		if store.tick_ts - ab.ts < ab.cooldown then
			return false
		end

		if #get_executable_blocker() < 1 then
			return false
		end

		if not is_on_valid_node() then
			return false
		end

		return true
	end

	local function ready_to_eat_tower()
		if store.tick_ts - attack_towers.ts <= attack_towers.cooldown then
			return false
		end

		if not is_on_valid_node() then
			return false
		end

		local towers_to_eat = get_towers_to_eat()

		if not towers_to_eat or #towers_to_eat < 1 then
			return false
		end

		return true
	end

	local function ready_to_evolve()
		if this.evolution_amount < this.eat_tower_evolution and this.health.hp / this.health.hp_max > this.life_percentage_evolution then
			return false
		end

		if not this.can_evolve then
			return false
		end

		return true
	end

	local function ready_to_rain()
		if not attack_rain then
			return false
		end

		if store.tick_ts - attack_rain.ts <= attack_rain.cooldown then
			return false
		end

		if not is_on_valid_node() then
			return false
		end

		return true
	end

	local function melee_break_fn()
		if ready_to_spawn() then
			return true
		end

		if ready_to_execute() then
			return true
		end

		if ready_to_evolve() then
			return true
		end

		if ready_to_eat_tower() then
			return true
		end

		if ready_to_rain() then
			return true
		end

		return false
	end

	local last_walk_frame
	local function break_fn()
		if this.stomp_passive then
			local a = this.render.sprites[1]

			local frame = a.name == "walk" and a.frame_idx
			local stomp = frame ~= last_walk_frame and (frame == 16 or frame == 36)
			last_walk_frame = frame
			if stomp then
				local step_fx = E:create_entity(this.stomp_passive.step_fx)

				step_fx.pos = V.vclone(this.pos)
				step_fx.render.sprites[1].ts = store.tick_ts

				if a.frame_idx == 36 then
					step_fx.render.sprites[1].flip_x = true
				end

				simulation:queue_insert_entity(step_fx)

				local shake = E:create_entity("aura_screen_shake")

				shake.aura.amplitude = 0.3
				shake.aura.duration = 0.5
				shake.aura.freq_factor = 1

				simulation:queue_insert_entity(shake)

				local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, this.stomp_passive.range, this.stomp_passive.vis_flags_soldiers, this.stomp_passive.vis_bans_soldiers)

				if soldiers then
					for _, soldier in ipairs(soldiers) do
						local d = E.assign_damage(this.stomp_passive.damage_type, U.frandom(this.stomp_passive.damage_min, this.stomp_passive.damage_max), this.id, soldier.id)

						queue_damage(store, d)
					end
				end
			end
		end

		if ready_to_spawn() then
			return true
		end

		if ready_to_evolve() then
			return true
		end

		if ready_to_eat_tower() then
			return true
		end

		if ready_to_rain() then
			return true
		end

		return false
	end

	local function shoot_acid(shot_pos)
		local b = E:create_entity(a.bullet)
		local offset_x = a.bullet_start_offset.x

		if not this.render.sprites[1].flip_x then
			offset_x = -a.bullet_start_offset.x
		end

		b.pos.x, b.pos.y = this.pos.x + offset_x, this.pos.y + a.bullet_start_offset.y
		b.bullet.from = V.vclone(b.pos)
		b.bullet.to = shot_pos
		b.bullet.source_id = this.id

		simulation:queue_insert_entity(b)
	end

	local function y_on_death()
		LU.kill_all_enemies(store, true)
		S:stop_all()

		megaspawner_boss.interrupt = true

		S:queue(this.sound_death)
		U.animation_start_default(this, "death", nil, store.tick_ts, false)
		U.y_animation_wait_default(this)
		LU.kill_all_enemies(store, true)
		signal.emit("boss-killed", this)
		U.y_wait_unconditional(store, 1)

		store.level.bossfight_ended = true
	end

	if this.boss_crocs_level == 1 then
		signal.emit("show-gui")
		signal.emit("boss_fight_start_tweened", this, 0.3)

		megaspawner_boss.manual_wave = "BOSS"

		for _, e in pairs(store.entities) do
			if e.template_name == "decal_stage_22_remolino" then
				e.start_wave_boss = true

				break
			end
		end
	else
		signal.emit("boss_fight_start", this)
	end

	::label_203_0::

	while true do
		if this.health.dead then
			y_on_death()

			return
		end

		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		else
			if ready_to_execute() then
				local start_ts = store.tick_ts
				local blockers = get_executable_blocker()
				local an, af = U.animation_name_facing_point(this, attack_execute.animation, blockers[1].pos)

				for i = 1, #this.render.sprites do
					if this.render.sprites[i].animated then
						U.animation_start(this, an, af, store.tick_ts, false, i)
					end
				end

				while store.tick_ts - start_ts < attack_execute.hit_time do
					if this.health.dead or this.unit.is_stunned and not attack_execute.ignore_stun or this.dodge and this.dodge.active and not this.dodge.silent then
						goto label_203_0
					end

					coroutine.yield()
				end

				S:queue(this.melee.attacks[1].sound_instakill)

				blockers = get_executable_blocker()

				for _, block in pairs(blockers) do
					local d = E.assign_damage(attack_execute.damage_type, 0, this.id, block.id)
					d.track_kills = this.track_kills ~= nil
					d.track_damage = attack_execute.track_damage
					d.pop = attack_execute.pop
					d.pop_chance = attack_execute.pop_chance
					d.pop_conds = attack_execute.pop_conds

					queue_damage(store, d)

					if not attack_execute.instakill_all_blockers then
						break
					end
				end

				SU.y_enemy_wait(store, this, attack_execute.action_time_eat - attack_execute.hit_time)

				local hit_pos = V.vclone(this.pos)

				if attack_execute.hit_offset then
					hit_pos.x = hit_pos.x + (af and -1 or 1) * attack_execute.hit_offset.x
					hit_pos.y = hit_pos.y + attack_execute.hit_offset.y
				end

				if attack_execute.hit_decal then
					local fx = E:create_entity(attack_execute.hit_decal)

					fx.pos = V.vclone(hit_pos)
					fx.render.sprites[1].ts = store.tick_ts

					simulation:queue_insert_entity(fx)
				end

				while not U.animation_finished_default(this) do
					if this.health.dead or attack_execute.ignore_stun and this.unit.is_stunned or this.dodge and this.dodge.active and not this.dodge.silent then
						return false
					end

					coroutine.yield()
				end

				U.animation_start_default(this, "idle", nil, store.tick_ts, true)

				ab.ts = store.tick_ts
			end

			if ready_to_spawn() then
				a = as

				local start_ts = store.tick_ts
				local target_path = this.nav_path.pi

				if target_path == 19 then
					target_path = 12
				end

				this.available_nodes = {}

				local nodes = P:get_all_valid_pos(this.pos.x, this.pos.y, a.min_range, a.max_range, bor(TERRAIN_LAND, TERRAIN_ICE), function(x, y)
					local nearest_node = P:nearest_nodes(x, y, {target_path}, {1, 2, 3}, true)

					if #nearest_node <= 0 then
						return false
					end

					local _, _, ni = unpack(nearest_node[1])

					if ni < this.nav_path.ni then
						return false
					end

					return true
				end, nil, {1, 2, 3})

				nodes = table.random_order(nodes)

				if not nodes then
					SU.delay_attack(store, a, fts(10))

					goto label_203_1
				end

				for j = 1, #nodes do
					local is_far = true

					for k = 1, #this.available_nodes do
						local distance = V.dist(nodes[j].x, nodes[j].y, this.available_nodes[k].pos.x, this.available_nodes[k].pos.y)

						if distance < a.distance_between_entities then
							is_far = false

							break
						end
					end

					if is_far then
						local nearest_node = P:nearest_nodes(nodes[j].x, nodes[j].y, {target_path}, {1, 2, 3}, true)
						local min_distance = 5

						if #nearest_node > 0 and min_distance > nearest_node[1][4] then
							table.insert(this.available_nodes, {
								pos = nodes[j],
								node = nearest_node[1]
							})

							if #this.available_nodes >= a.entities_amount then
								break
							end
						end
					end
				end

				U.y_animation_play(this, a.animation_start, nil, store.tick_ts)

				local total_entities = a.entities_amount
				local total_loops = a.loop_times
				local entities_spawned = 0
				local bullet_start_offset = a.bullet_start_offset[1]

				if this.render.sprites[1].flip_x then
					bullet_start_offset = a.bullet_start_offset[2]
				end

				for current_loop = 1, total_loops do
					local remaining_entities = total_entities - entities_spawned
					local remaining_loops = total_loops - current_loop + 1
					local entities_this_loop = math.ceil(remaining_entities / remaining_loops)

					S:queue(a.sound)
					U.animation_start_default(this, a.animation_loop, nil, store.tick_ts)
					U.y_wait_unconditional(store, fts(12))

					for i = 1, entities_this_loop do
						local b = E:create_entity(a.bullet)

						b.pos.x, b.pos.y = this.pos.x + bullet_start_offset.x, this.pos.y + bullet_start_offset.y
						b.bullet.from = V.vclone(b.pos)
						b.bullet.to = V.vclone(this.available_nodes[i].pos)
						b.bullet.source_id = this.id
						b.nav_path_data = this.available_nodes[i].node

						simulation:queue_insert_entity(b)
						U.y_wait_unconditional(store, fts(1))
					end

					SU.y_enemy_animation_wait(this)

					entities_spawned = entities_spawned + entities_this_loop
				end

				U.y_animation_play(this, a.animation_end, nil, store.tick_ts)

				a.ts = start_ts
			end

			::label_203_1::

			if ready_to_eat_tower() then
				a = attack_towers

				local target_tower = table.random(get_towers_to_eat())

				U.animation_start_default(this, a.animation, nil, store.tick_ts)

				for _, e in pairs(store.entities) do
					if e.template_name == "decal_stage_22_rune_rock" or e.template_name == "decal_stage_22_rune_doors" then
						e.boss_eating = true
					end
				end

				SU.y_enemy_wait(store, this, a.action_time_mod)

				local shake = E:create_entity("aura_screen_shake")

				shake.aura.amplitude = 0.7
				shake.aura.duration = 2
				shake.aura.freq_factor = 2

				simulation:queue_insert_entity(shake)

				local mods_in_tower = table.filter(store.entities, function(_, ee)
					return ee.modifier and ee.modifier.target_id == target_tower.id
				end)

				for _, mod_in_tower in pairs(mods_in_tower) do
					simulation:queue_remove_entity(mod_in_tower)
				end

				local mod = E:create_entity(a.mod)

				mod.modifier.target_id = target_tower.id
				mod.modifier.source_id = this.id

				simulation:queue_insert_entity(mod)
				SU.y_enemy_wait(store, this, a.action_time_eat - a.action_time_mod)
				SU.y_enemy_animation_wait(this)

				for _, e in pairs(store.entities) do
					if e.template_name == "decal_stage_22_rune_rock" or e.template_name == "decal_stage_22_rune_doors" then
						e.boss_eating = false
					end
				end

				a.ts = store.tick_ts
			end

			if ready_to_rain() then
				a = attack_rain

				U.animation_start_default(this, a.animation_start, nil, store.tick_ts)
				S:queue(a.sound)
				SU.y_enemy_wait(store, this, a.action_time_shoot)

				local qty_shoots = 0

				for _, e in pairs(store.entities) do
					if e.hero and not U.flag_has(e.vis.flags, F_FLYING) then
						local nodes = P:nearest_nodes(e.pos.x, e.pos.y, nil, nil, true)

						if #nodes < 1 then
						-- block empty
						else
							local pi, spi, ni = unpack(nodes[1])
							local shot_pos = P:node_pos(pi, spi, ni)

							shoot_acid(shot_pos)

							qty_shoots = qty_shoots + 1

							SU.y_enemy_wait(store, this, a.shots_delay)
						end
					end
				end

				for i = 1, a.shots_amount - qty_shoots do
					local shot_pos
					local tries = 0
					local found = false

					while not found and tries < 5 do
						tries = tries + 1
						shot_pos = P:get_random_position(10, bor(bor(TERRAIN_LAND, TERRAIN_ICE)))

						if shot_pos ~= nil then
							found = true

							shoot_acid(shot_pos)
						end
					end

					SU.y_enemy_wait(store, this, a.shots_delay)
				end

				SU.y_enemy_animation_wait(this)

				a.ts = store.tick_ts
			end

			if ready_to_evolve() then
				U.animation_start_default(this, this.evolution_anim, nil, store.tick_ts, false)
				S:queue(this.evolve_sound)
				U.y_wait_unconditional(store, this.evolution_health_update_tick_time)

				local next_template = E:get_template(this.next_level_template)

				-- this.health_bar.offset = V.vclone(next_template.health_bar.offset)
				U.change_health_bar_offset_run_time(this.health_bar, next_template.health_bar.offset.y)

				local hp_start = this.health.hp

				if this.hp_evolution_method == 0 then
					this.health.hp = this.health.hp_max
				elseif this.hp_evolution_method == 1 then
				-- block empty
				elseif this.hp_evolution_method == 2 then
					local tick_hp = this.hp_restore_fixed_amount * 0.5 / this.hp_ticks
					local tick_time = (this.evolution_health_update_time - this.evolution_health_update_tick_time) / this.hp_ticks

					for i = 1, this.hp_ticks do
						U.heal(this, tick_hp)

						U.y_wait_unconditional(store, tick_time)
					end

					U.heal(this, this.hp_restore_fixed_amount * 0.5)
				end

				local heal_amount = this.health.hp - hp_start

				if heal_amount > 0 then
					signal.emit("entity-healed", this, this, heal_amount)
				end

				U.y_animation_wait_default(this)

				local mod = E:create_entity(this.evolution_mod)

				mod.modifier.target_id = this.id
				mod.modifier.source_id = this.id

				simulation:queue_insert_entity(mod)

				return
			end

			if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, break_fn, melee_break_fn) then
			-- block empty
			else
				coroutine.yield()
			end
		end
	end
end

scripts.mod_croc_boss_melee_hit = {}

function scripts.mod_croc_boss_melee_hit.insert(this, store)
	local m = this.modifier
	local target = store.entities[m.target_id]

	if not target then
		return false
	end

	local hit_pos = V.vclone(target.pos)

	if target.unit and target.unit.hit_offset then
		hit_pos.x, hit_pos.y = hit_pos.x + target.unit.hit_offset.x, hit_pos.y + target.unit.hit_offset.y
	end

	local fx = E:create_entity(this.modifier.hit_fx)

	fx.pos = V.vclone(hit_pos)
	fx.render.sprites[1].ts = store.tick_ts

	simulation:queue_insert_entity(fx)

	return false
end

scripts.mod_boss_crocs_tower_eat = {}

function scripts.mod_boss_crocs_tower_eat.insert(this, store)
	local target = store.entities[this.modifier.target_id]

	if not target then
		return false
	end

	SU.tower_block_inc(target)
	SU.remove_modifiers(store, target, nil, "mod_boss_crocs_tower_eat")
	U.bans_add(target.vis, F_ALL)

	target.tower._type = target.tower.type
	target.tower._prevent_timed_destroy_price = this._prevent_timed_destroy_price
	target.tower._prevent_timed_destroy = false
	target.tower.type = "tower_timed_destroy"
	target.ui.can_click = false

	return true
end

function scripts.mod_boss_crocs_tower_eat.update(this, store)
	local target = store.entities[this.modifier.target_id]

	if not target then
		simulation:queue_remove_entity(this)

		return
	end

	local boss = store.entities[this.modifier.source_id]

	this.pos = target.pos

	local anim = this.use_secondary_anim and "attack2" or "attack1"

	if not this.muted then
		if this.use_secondary_anim then
			S:queue(this.sound_eat, {
				delay = 0.55
			})
		else
			S:queue(this.sound_eat, {
				delay = 0
			})
		end
	end

	U.animation_start(this, anim, nil, store.tick_ts, false, 1)

	target.ui.can_click = false
	target.tower.type = target.tower._type

	local not_finished = U.y_wait_conditional(store, fts(6), function(store, time)
		return boss and boss.health and boss.health.dead
	end)

	if not_finished then
		simulation:queue_remove_entity(this)

		return
	end

	local h_id = target.tower.holder_id

	TU.destroy_tower(store, target)

	coroutine.yield()

	local holder = table.filter(store.towers, function(_, v)
		return v.tower and v.tower.holder_id == h_id
	end)

	if holder and #holder > 0 then
		holder = holder[1]
		holder.ui.can_click = false
		holder.tower.can_hover = false
	else
		holder = nil
	end

	U.y_wait_unconditional(store, this.use_secondary_anim and fts(113) or fts(40))
	S:queue(this.sound_fist_remove)

	while not U.animation_finished_default(this) do
		if boss and boss.health and boss.health.dead then
			break
		end

		coroutine.yield()
	end

	if holder then
		holder.ui.can_click = true
		holder.tower.can_hover = true
	end

	simulation:queue_remove_entity(this)
end

function scripts.mod_boss_crocs_tower_eat.remove(this, store)
	local target = store.entities[this.modifier.target_id]

	if not target then
		return true
	end

	U.bans_remove(target.vis, F_ALL)

	return true
end

scripts.mod_croc_boss_evolution_polymorph = {}

function scripts.mod_croc_boss_evolution_polymorph.insert(this, store)
	local target = store.entities[this.modifier.target_id]

	if target then
		this.target_ref = target

		for _, s in ipairs(target.render.sprites) do
			s.hidden = true
		end

		SU.remove_modifiers(store, target)
		SU.remove_auras(store, target)
		simulation:queue_remove_entity(target)
		U.unblock_all(store, target)

		if target.ui then
			target.ui.can_click = false
		end

		target.main_script.co = nil
		target.main_script.runs = 0

		if target.count_group then
			target.count_group.in_limbo = true
		end

		local polymorph_template

		for k, v in pairs(this.entity_t) do
			log.info()

			if target.template_name == v[1] then
				polymorph_template = v[2]

				break
			end
		end

		local entity_poly = E:create_entity(polymorph_template)

		entity_poly.pos = target.pos
		entity_poly.nav_path = target.nav_path

		simulation:queue_insert_entity(entity_poly)

		local hp_start = target.health.hp
		entity_poly.health.patched = target.health.patched
		entity_poly.health.hp_max = target.health.hp_max

		if this.hp_evolution_method[target.boss_crocs_level] == 0 then
		-- block empty
		elseif this.hp_evolution_method[target.boss_crocs_level] == 1 then
			local current_percentage = target.health.hp / target.health.hp_max

			entity_poly.health.hp = entity_poly.health.hp_max * current_percentage
		elseif this.hp_evolution_method[target.boss_crocs_level] == 2 then
			entity_poly.health.hp = target.health.hp
		end

		local heal_amount = entity_poly.health.hp - hp_start

		if heal_amount > 0 then
			signal.emit("entity-healed", this, entity_poly, heal_amount)
		end

		if entity_poly.health.hp < entity_poly.health.hp_max then
			entity_poly.health_bar.hidden = false
		end

		return true
	end

	return false
end

scripts.boss_pig = {}

function scripts.boss_pig.update(this, store)
	local d_flying = E:create_entity("decal_boss_pig_flying")
	local s_flying = d_flying.render.sprites[1]

	simulation:queue_insert_entity(d_flying)

	local node_id = P:nearest_nodes(698, 467, {2})[1][3]
	local jump_id = 1
	local jump_positions = {V.v(698, 467), V.v(150, 278)}
	local reach_positions = {V.v(418, 435), V.v(868, 242)}
	local reach_path_id = {1, 2}

	this.fly_time_up = 0.5
	this.fly_time_down = 0.4
	this.fly_time_out = 1.5
	this.fly_offset_y = 60

	local spawners = LU.list_entities(store.entities, "mega_spawner")
	local megaspawner_boss

	for _, value in pairs(spawners) do
		if value.load_file == "level_006_spawner" then
			megaspawner_boss = value
		end
	end

	local round_idx = 0

	local function y_arrive(to, dest_pi)
		local start_ts = store.tick_ts
		local phase

		U.bans_add(this.vis, band(this.vis.bans_jumping, bnot(this.vis.bans_normal)))
		s_flying.hidden = false

		local shadow = E:create_entity(this.shadow)

		shadow.pos.x, shadow.pos.y = to.x, to.y
		shadow.render.sprites[1].ts = store.tick_ts
		shadow.render.sprites[1].runs = 0
		shadow.tween.props[1].keys[2][1] = this.fly_time_down
		shadow.tween.reverse = true

		simulation:queue_insert_entity(shadow)
		S:queue(this.sound_falling)

		repeat
			phase = (store.tick_ts - start_ts) / this.fly_time_down
			d_flying.pos.x = U.ease_value(to.x, to.x, phase, "sine-out")
			d_flying.pos.y = U.ease_value(868, to.y + 150, phase, "sine-out") + this.fly_offset_y

			coroutine.yield()
		until phase >= 1

		S:queue(this.sound_land)

		this.phase = "loop"

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.5
		shake.aura.duration = 1
		shake.aura.freq_factor = 2

		simulation:queue_insert_entity(shake)

		round_idx = round_idx + 1
		megaspawner_boss.manual_wave = string.format("BOSS%i", round_idx)

		local damage_on_fall = E:create_entity(this.aura_damage_on_fall)

		damage_on_fall.pos.x, damage_on_fall.pos.y = this.pos.x, this.pos.y
		damage_on_fall.owner = this
		damage_on_fall.aura.source_id = this.id

		simulation:queue_insert_entity(damage_on_fall)

		this.pos.x, this.pos.y = to.x, to.y
		s_flying.hidden = true
		U.bans_remove(this.vis, band(this.vis.bans_jumping, bnot(this.vis.bans_normal)))

		for _, value in pairs(this.render.sprites) do
			value.hidden = false
		end

		local ground_decal = E:create_entity("decal_boss_pig_ground_fall")

		ground_decal.render.sprites[1].ts = store.tick_ts
		ground_decal.pos.x = this.pos.x
		ground_decal.pos.y = this.pos.y

		simulation:queue_insert_entity(ground_decal)
		U.y_animation_play(this, "fall", true, store.tick_ts, 1)

		this.nav_path.pi = dest_pi
		this.nav_path.ni = P:nearest_nodes(this.pos.x, this.pos.y, {dest_pi})[1][3]

		U.y_wait_unconditional(store, 1)
	end

	local function ready_to_jump()
		return this.health.dead or jump_id <= 2 and this.nav_path.ni > node_id
	end

	local function y_fly(to, speed, dest_pi)
		U.bans_add(this.vis, band(this.vis.bans_jumping, bnot(this.vis.bans_normal)))

		local from = this.pos

		SU.remove_modifiers(store, this)

		s_flying.r = V.angleTo(to.x - from.x, to.y - from.y)
		s_flying.flip_y = math.abs(s_flying.r) > math.pi / 2

		S:queue(this.sound_jump)

		local an, af = U.animation_name_facing_point(this, "idle", this.motion.dest)

		U.animation_start_default(this, an, af, store.tick_ts, false)
		U.y_wait_unconditional(store, 1)
		U.y_animation_play(this, "jump", af, store.tick_ts, 1)

		local ground_decal = E:create_entity("decal_boss_pig_ground_fall")

		ground_decal.render.sprites[1].ts = store.tick_ts
		ground_decal.pos.x = this.pos.x
		ground_decal.pos.y = this.pos.y
		ground_decal.tween.ts = store.tick_ts

		simulation:queue_insert_entity(ground_decal)

		local shadow = E:create_entity(this.shadow)

		shadow.pos.x, shadow.pos.y = this.pos.x, this.pos.y
		shadow.render.sprites[1].ts = store.tick_ts
		shadow.render.sprites[1].runs = 0
		shadow.tween.props[1].keys[2][1] = 1.5

		simulation:queue_insert_entity(shadow)

		s_flying.hidden = false

		for _, value in pairs(this.render.sprites) do
			value.hidden = true
		end

		local start_ts = store.tick_ts
		local phase

		repeat
			phase = (store.tick_ts - start_ts) / this.fly_time_up
			d_flying.pos.x = U.ease_value(from.x, from.x, phase, "sine-in")
			d_flying.pos.y = U.ease_value(from.y, 868, phase, "sine-in") + this.fly_offset_y

			coroutine.yield()
		until phase >= 1

		U.y_wait_unconditional(store, this.fly_time_out)

		start_ts = store.tick_ts

		local shadow = E:create_entity(this.shadow)

		shadow.pos.x, shadow.pos.y = to.x, to.y
		shadow.render.sprites[1].ts = store.tick_ts
		shadow.render.sprites[1].runs = 0
		shadow.tween.reverse = true
		shadow.tween.props[1].keys[2][1] = this.fly_time_down

		simulation:queue_insert_entity(shadow)
		S:queue(this.sound_falling)

		repeat
			phase = (store.tick_ts - start_ts) / this.fly_time_down
			d_flying.pos.x = U.ease_value(to.x, to.x, phase, "sine-out")
			d_flying.pos.y = U.ease_value(868, to.y + 150, phase, "sine-out") + this.fly_offset_y

			coroutine.yield()
		until phase >= 1

		S:queue(this.sound_land)

		this.pos.x, this.pos.y = to.x, to.y
		s_flying.hidden = true
		U.bans_remove(this.vis, band(this.vis.bans_jumping, bnot(this.vis.bans_normal)))

		for _, value in pairs(this.render.sprites) do
			value.hidden = false
		end

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.5
		shake.aura.duration = 1
		shake.aura.freq_factor = 2

		simulation:queue_insert_entity(shake)

		round_idx = round_idx + 1
		megaspawner_boss.manual_wave = string.format("BOSS%i", round_idx)

		local damage_on_fall = E:create_entity(this.aura_damage_on_fall)

		damage_on_fall.pos.x, damage_on_fall.pos.y = this.pos.x, this.pos.y
		damage_on_fall.owner = this
		damage_on_fall.aura.source_id = this.id

		simulation:queue_insert_entity(damage_on_fall)

		local ground_decal = E:create_entity("decal_boss_pig_ground_fall")

		ground_decal.render.sprites[1].ts = store.tick_ts
		ground_decal.pos.x = this.pos.x
		ground_decal.pos.y = this.pos.y
		ground_decal.tween.ts = store.tick_ts

		simulation:queue_insert_entity(ground_decal)
		U.y_animation_play(this, "fall", af, store.tick_ts, 1)

		this.nav_path.pi = dest_pi
		this.nav_path.ni = P:nearest_nodes(this.pos.x, this.pos.y, {dest_pi})[1][3]

		U.y_wait_unconditional(store, 1)
	end

	this.phase = "intro"
	this.health_bar.hidden = true
	this.health_bar.hidden = nil
	for _, value in pairs(this.render.sprites) do
		value.hidden = true
	end

	U.y_wait_unconditional(store, this.fly_time_out)
	y_arrive(this.pos, 2)
	signal.emit("boss_fight_start", this)

	::label_20_0::

	while true do
		if this.health.dead then
			this.phase = "dead"

			LU.kill_all_enemies(store, true)

			megaspawner_boss.interrupt = true

			S:stop_all()
			S:queue(this.sound_events.death)
			U.y_animation_play(this, "death", nil, store.tick_ts)

			if store.level_difficulty == DIFFICULTY_IMPOSSIBLE then
				signal.emit("no_jump_boss-stage06", jump_id)
			end

			signal.emit("boss-killed", this)
			LU.kill_all_enemies(store, true)

			this.phase = "death-complete"

			return
		end

		if this.unit.is_stunned then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			coroutine.yield()
		else
			if ready_to_jump() then
				this.ui.can_select = false
				this.health_bar.hidden = true
				y_fly(reach_positions[jump_id], 300, reach_path_id[jump_id])

				jump_id = jump_id + 1

				if jump_id <= 2 then
					local next_jump = jump_positions[jump_id]

					node_id = P:nearest_nodes(next_jump.x, next_jump.y, {this.nav_path.pi})[1][3]
				end

				this.health_bar.hidden = false
				this.ui.can_select = true
			end

			local ok, blocker = SU.y_enemy_walk_until_blocked(store, this, false, ready_to_jump)

			if not ok then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_20_0
					end

					while SU.can_melee_blocker(store, this, blocker) and not ready_to_jump() do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_20_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.boss_machinist = {}

function scripts.boss_machinist.update(this, store)
	local a = this.ranged.attacks[1]
	local spawners = LU.list_entities(store.entities, "mega_spawner")
	local megaspawner_boss

	for _, value in pairs(spawners) do
		if value.load_file == "level_024_spawner" then
			megaspawner_boss = value
		end
	end

	U.animation_start(this, "nopilot", nil, store.tick_ts - fts(10), true, 1, true)
	U.y_wait_unconditional(store, this.descend_duration)

	this.descended = true

	local machinist

	for _, e in pairs(store.entities) do
		if e.template_name == "enemy_machinist" then
			machinist = e

			break
		end
	end

	while not machinist.ready_to_jump do
		coroutine.yield()
	end

	U.y_animation_play(this, "getin", nil, store.tick_ts, 1)
	U.animation_start_default(this, "run", nil, store.tick_ts, true)
	U.y_wait_unconditional(store, 0.5)
	signal.emit("boss_fight_start", this)

	megaspawner_boss.manual_wave = "BOSS"
	if this._bans_added then
		U.bans_remove(this.vis, F_ALL)
		this._bans_added = nil
	end

	this.walk_ts = store.tick_ts
	this.burn_aura = E:create_entity(this.burn_aura_t)
	this.burn_aura.aura.source_id = this.id

	simulation:queue_insert_entity(this.burn_aura)

	local function y_on_death()
		LU.kill_all_enemies(store, true)
		S:stop_all()

		megaspawner_boss.interrupt = true

		S:queue(this.sound_death)
		U.animation_start_default(this, "dyingloop", nil, store.tick_ts, true)

		local death_ts = store.tick_ts

		while store.tick_ts - death_ts < 3 do
			local smoke = E:create_entity(this.death_smoke_fx)

			smoke.pos = V.vclone(this.pos)
			smoke.pos.x = smoke.pos.x + math.random(-20, 20)
			smoke.pos.y = smoke.pos.y + this.flight_height + math.random(-20, 20)
			smoke.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(smoke)
			U.y_wait_unconditional(store, fts(5))

			local particle = E:create_entity(this.death_particle_fx)

			particle.pos = V.vclone(this.pos)
			particle.pos.x = particle.pos.x + math.random(-20, 20)
			particle.pos.y = particle.pos.y + this.flight_height + math.random(-20, 20)
			particle.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(particle)
			U.y_wait_unconditional(store, fts(5))
			LU.kill_all_enemies(store, true)
		end

		this.render.sprites[2].hidden = true

		LU.kill_all_enemies(store, true)
		U.y_animation_play(this, "diefly", nil, store.tick_ts, 1)
		LU.kill_all_enemies(store, true)
		signal.emit("boss-killed", this)

		this.bossfight_ended = true
	end

	local function start_burn()
		this.burn_aura.tween.disabled = false
		this.burn_aura.tween.reverse = false
		this.burn_aura.tween.ts = store.tick_ts
		this.burn_aura.aura.radius = this.burn_aura.aura._radius

		U.animation_start_default(this, "firewalkin", nil, store.tick_ts, false)
	end

	local function end_burn()
		this.burn_aura.tween.reverse = true
		this.burn_aura.tween.ts = store.tick_ts
		this.burn_aura.aura.radius = 0

		U.animation_start_default(this, "firewalkout", nil, store.tick_ts, false)
	end

	local function y_walk_step()
		if this.render.sprites[1].name == "run" then
			local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, this.burn_aura.aura._radius * 1.5, this.burn_aura.aura.vis_flags, this.burn_aura.aura.vis_bans, function(e, o)
				return e.pos.x > this.pos.x
			end)

			if soldiers and #soldiers > 0 then
				start_burn()
			end
		end

		if this.render.sprites[1].name == "firewalkin" and U.animation_finished_default(this) then
			U.animation_start_default(this, "firewalkloop", nil, store.tick_ts, true)
		end

		if this.render.sprites[1].name == "firewalkloop" then
			local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, this.burn_aura.aura._radius * 1.5, this.burn_aura.aura.vis_flags, this.burn_aura.aura.vis_bans)

			if not soldiers or #soldiers == 0 then
				end_burn()
			end
		end

		if this.render.sprites[1].name == "firewalkout" and U.animation_finished_default(this) then
			U.animation_start_default(this, "run", false, store.tick_ts, true)
		end

		local next

		if this.motion.forced_waypoint then
			local w = this.motion.forced_waypoint

			next = w

			local dist_limit = 2 * this.motion.real_speed * store.tick_length

			if V.dist2(w.x, w.y, this.pos.x, this.pos.y) < dist_limit * dist_limit then
				this.pos.x, this.pos.y = w.x, w.y
				this.motion.forced_waypoint = nil

				return
			end
		else
			next = P:next_entity_node(this, store.tick_length)

			if not next then
				log.debug("enemy %s ran out of nodes to walk", this.id)
				coroutine.yield()

				return
			end
		end

		U.set_destination(this, next)
		U.walk_off__accel__unsnapped(this, store.tick_length)
		coroutine.yield()

		this.motion.speed.x, this.motion.speed.y = 0, 0
	end

	local function find_targets()
		local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

		if not soldiers or #soldiers == 0 then
			return nil
		else
			table.sort(soldiers, function(e1, e2)
				return V.dist2(e1.pos.x, e1.pos.y, this.pos.x, this.pos.y) < V.dist2(e2.pos.x, e2.pos.y, this.pos.x, this.pos.y)
			end)
		end

		return soldiers
	end

	local function y_do_attack()
		local attacks = 0

		while attacks < this.attacks_count do
			local soldiers = find_targets()

			if not soldiers or #soldiers == 0 then
				this.walk_ts = store.tick_ts - this.stop_cooldown + 1

				if attacks == 0 then
					return
				else
					break
				end
			end

			if attacks == 0 then
				if this.render.sprites[1].name == "firewalkloop" or this.render.sprites[1].name == "firewalkin" then
					end_burn()
					U.y_animation_play(this, "firewalkout", nil, store.tick_ts, 1)
				end

				U.y_animation_play(this, "attackin", nil, store.tick_ts, 1)

				soldiers = find_targets()

				if not soldiers or #soldiers == 0 then
					break
				end
			end

			local soldier = soldiers[math.random(1, #soldiers)]
			local attack_ts = store.tick_ts

			SU.y_enemy_range_attacks(store, this, soldier)

			local elapsed_time = store.tick_ts - attack_ts

			U.y_wait_unconditional(store, a.cooldown - elapsed_time)

			attacks = attacks + 1
		end

		this.walk_ts = store.tick_ts + fts(55)

		U.y_animation_play(this, "attackout", nil, store.tick_ts, 1)
		U.animation_start(this, "run", false, store.tick_ts, true, nil, true)
	end

	while true do
		if this.health.dead then
			y_on_death()

			return
		end

		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		else
			if store.tick_ts - this.walk_ts > this.stop_cooldown then
				y_do_attack()
			end

			y_walk_step()
		end
	end
end

scripts.boss_deformed_grymbeard = {}

function scripts.boss_deformed_grymbeard.update(this, store)
	local boss_decal

	for i, v in pairs(store.entities) do
		if v.template_name == this.boss_decal_t then
			boss_decal = v
		end
	end

	this.health.hp_max = this.clones_to_die
	this.health.hp = this.clones_to_die

	signal.emit("boss_fight_start", this)
	W:start_manual_wave("BOSS1")

	while this.health.hp > 0 do
		if this.trigger_damage_anim then
			this.trigger_damage_anim = false

			S:queue(this.sound_damage)
			U.y_animation_play(boss_decal, "hit", nil, store.tick_ts, 1)
			U.animation_start_default(boss_decal, "loop", nil, store.tick_ts, true)
		end

		coroutine.yield()
	end

	simulation:queue_remove_entity(this)
end

function scripts.boss_deformed_grymbeard.on_clone_death(this, store)
	this.trigger_damage_anim = true
	this.health.hp = km.clamp(0, this.health.hp_max, this.health.hp - 1)

	if this.health.hp <= 0 then
		LU.kill_all_enemies(store, true, false)
		S:stop_all()
		W:stop_manual_wave("BOSS1")

		this.health.dead = true

		signal.emit("boss-killed", this)
	end
end

scripts.enemy_deformed_grymbeard_clone = {}

function scripts.enemy_deformed_grymbeard_clone.insert(this, store)
	if scripts.enemy_basic.insert(this, store) then
		if this.shield then
			this.shield.render.sprites[1].hidden = this.health.hp / this.health.hp_max < this.shield_hp_threshold
		end

		return true
	end

	return false
end

function scripts.enemy_deformed_grymbeard_clone.update(this, store)
	local boss

	for i, v in pairs(store.entities) do
		if v.template_name == "boss_deformed_grymbeard" then
			boss = v
		end
	end

	if not this.shield then
		this.shield = E:create_entity(this.shield_t)
		this.shield.render.sprites[1].offset = this.render.sprites[1].offset

		simulation:queue_insert_entity(this.shield)
	end

	this.shield.pos = this.pos

	local function break_fn()
		if this.shield.render.sprites[1].name == "idle" and this.health.hp / this.health.hp_max < this.shield_hp_threshold then
			U.animation_start_default(this.shield, "out", nil, store.tick_ts, false)

			this.health.magic_armor = 0
			U.speed_mul(this, this.no_shield_speed_factor)
		end

		if this.shield.render.sprites[1].name == "out" and U.animation_finished_default(this.shield) then
			this.shield.render.sprites[1].hidden = true
		end
	end

	while true do
		if this.health.dead then
			simulation:queue_remove_entity(this.shield)

			this.render.sprites[2].hidden = true

			if boss then
				boss:on_clone_death_f(store)
			end

			SU.y_enemy_death(store, this)

			if this.shield then
				simulation:queue_remove_entity(this.shield)
			end

			return
		end

		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		else
			SU.y_enemy_walk_until_blocked(store, this, true, break_fn)
		end
	end
end

function scripts.enemy_deformed_grymbeard_clone.remove(this, store)
	if this.shield then
		this.shield.render.sprites[1].hidden = true
	end

	return true
end

scripts.boss_grymbeard = {}

function scripts.boss_grymbeard.update(this, store)
	local ra = this.ranged.attacks[1]

	local function shoot_clone(spawn_pos, target_pos)
		local b = E:create_entity(this.death_bullet_clone)

		b.pos = V.vclone(spawn_pos)
		b.bullet.from = V.vclone(b.pos)
		b.bullet.to = V.vclone(target_pos)
		b.bullet.source_id = this.id
		b.bullet.flight_time = b.bullet.flight_time + fts(math.random(-5, 5))
		b.bullet.rotation_speed = b.bullet.rotation_speed * (0.5 + math.random() * 1.5)

		if math.random(1, 2) == 1 then
			b.bullet.rotation_speed = -b.bullet.rotation_speed
		end

		simulation:queue_insert_entity(b)
	end

	local function shoot_himself(spawn_pos, target_pos)
		local b = E:create_entity(this.death_bullet_boss)

		b.pos = V.vclone(spawn_pos)
		b.bullet.from = V.vclone(b.pos)
		b.bullet.to = V.vclone(target_pos)
		b.bullet.source_id = this.id

		simulation:queue_insert_entity(b)
	end

	local function shoot_scrap(spawn_pos, target_pos, type)
		local b = E:create_entity(this.death_bullet_scrap .. type)

		b.pos = V.vclone(spawn_pos)
		b.bullet.from = V.vclone(b.pos)
		b.bullet.to = V.vclone(target_pos)
		b.bullet.source_id = this.id
		b.bullet.flight_time = b.bullet.flight_time + fts(math.random(-7, 7))
		b.bullet.rotation_speed = b.bullet.rotation_speed * (0.5 + math.random() * 1.5)

		if math.random(1, 2) == 1 then
			b.bullet.rotation_speed = -b.bullet.rotation_speed
		end

		simulation:queue_insert_entity(b)
	end

	local function y_on_death()
		local function pick_clone_pos(offset_x, spi)
			if this.render.sprites[1].flip_x then
				offset_x = -offset_x
			end

			local nearest_nodes = P:nearest_nodes(this.pos.x + offset_x, this.pos.y)
			local pi, _, ni = unpack(nearest_nodes[1])
			local ni = ni + math.random(-5, 5)
			local pos = P:node_pos(pi, spi, ni)

			if V.dist2(pos.x, pos.y, this.pos.x, this.pos.y) < 2500 then
				ni = ni - 10

				return P:node_pos(pi, spi, ni)
			else
				return pos
			end
		end

		LU.kill_all_enemies(store, true)
		S:stop_all()
		W:stop_manual_wave("BOSS2")
		S:queue(this.sound_death)
		U.animation_start_default(this, "death", nil, store.tick_ts, false)

		local x_mult = this.render.sprites[1].flip_x and -1 or 1

		U.y_wait_unconditional(store, fts(2))

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.5
		shake.aura.duration = 1
		shake.aura.freq_factor = 1

		simulation:queue_insert_entity(shake)

		local t_pos = pick_clone_pos(-150, 2)

		shoot_clone(V.v(this.pos.x - 30 * x_mult, this.pos.y + 120), t_pos)
		U.y_wait_unconditional(store, fts(64))

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.5
		shake.aura.duration = 1
		shake.aura.freq_factor = 1

		simulation:queue_insert_entity(shake)

		t_pos = pick_clone_pos(150, 3)

		shoot_clone(V.v(this.pos.x + 30 * x_mult, this.pos.y + 120), t_pos)

		t_pos = pick_clone_pos(180, 2)

		shoot_clone(V.v(this.pos.x + 30 * x_mult, this.pos.y + 120), t_pos)
		U.y_wait_unconditional(store, fts(48))

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.5
		shake.aura.duration = 0.5
		shake.aura.freq_factor = 1

		simulation:queue_insert_entity(shake)

		t_pos = pick_clone_pos(-200, 3)

		shoot_clone(V.v(this.pos.x - 60 * x_mult, this.pos.y + 120), t_pos)
		U.y_wait_unconditional(store, fts(26))

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.5
		shake.aura.duration = 0.5
		shake.aura.freq_factor = 1

		simulation:queue_insert_entity(shake)

		t_pos = pick_clone_pos(200, 1)

		shoot_clone(V.v(this.pos.x + 10 * x_mult, this.pos.y + 120), t_pos)

		t_pos = pick_clone_pos(230, 2)

		shoot_clone(V.v(this.pos.x + 10 * x_mult, this.pos.y + 120), t_pos)
		U.y_wait_unconditional(store, fts(52))

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 1.5
		shake.aura.duration = 1
		shake.aura.freq_factor = 1.5

		simulation:queue_insert_entity(shake)

		t_pos = pick_clone_pos(-130, 1)

		shoot_himself(V.v(this.pos.x - 20 * x_mult, this.pos.y + 120), t_pos)

		t_pos = pick_clone_pos(-100, 2)

		shoot_scrap(V.v(this.pos.x - 20 * x_mult, this.pos.y + 120), t_pos, 1)

		t_pos = pick_clone_pos(100, 3)

		shoot_scrap(V.v(this.pos.x - 20 * x_mult, this.pos.y + 120), t_pos, 1)

		t_pos = pick_clone_pos(150, 2)

		shoot_scrap(V.v(this.pos.x - 20 * x_mult, this.pos.y + 120), t_pos, 2)
		U.y_animation_wait_default(this)
		LU.kill_all_enemies(store, true)
		signal.emit("boss-killed", this)

		this.bossfight_ended = true
	end

	U.animation_start_default(this, "walk", nil, store.tick_ts, true)
	signal.emit("boss_fight_start", this)
	W:start_manual_wave("BOSS2")

	while true do
		if this.health.dead then
			y_on_death()

			return
		end

		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		else
			local function check_ranged()
				if not ra.disabled and (ra.requires_magic == false or this.enemy.can_do_magic) and (ra.hold_advance or store.tick_ts - ra.ts > ra.cooldown) then
					local ranged = U.find_nearest_soldier(store.soldiers, this.pos, ra.min_range, ra.max_range, ra.vis_flags, ra.vis_bans)

					return ranged
				end

				return nil
			end

			local cont, blocker, ranged = SU.y_enemy_walk_until_blocked_off__ignore_soldiers__func(store, this)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_1668_0
					end

					while SU.can_melee_blocker(store, this, blocker) do
						ranged = check_ranged()

						if ranged then
							break
						end

						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_1668_0
						end

						coroutine.yield()
					end
				end

				if ranged then
					while SU.can_range_soldier(store, this, ranged) do
						if not SU.y_enemy_range_attacks(store, this, ranged) then
							break
						end

						coroutine.yield()
					end
				end
			end
		end

		::label_1668_0::

		coroutine.yield()
	end
end

scripts.bullet_boss_grymbeard = {}

function scripts.bullet_boss_grymbeard.update(this, store)
	local b = this.bullet
	local fm = this.force_motion
	local target = store.entities[b.target_id]
	local source = store.entities[b.source_id]
	local ps

	if not source then
		simulation:queue_remove_entity(this)
		return
	end

	local function move_step(dest)
		local dx, dy = V.sub(dest.x, dest.y, this.pos.x, this.pos.y)
		local dist = V.len(dx, dy)
		local nx, ny = V.mul(fm.max_v, V.normalize(dx, dy))
		local stx, sty = V.sub(nx, ny, fm.v.x, fm.v.y)

		if dist <= 8 * fm.max_v * store.tick_length then
			stx, sty = V.mul(fm.max_a, V.normalize(stx, sty))
		end

		fm.a.x, fm.a.y = V.add(fm.a.x, fm.a.y, V.trim(fm.max_a, V.mul(fm.a_step, stx, sty)))
		fm.v.x, fm.v.y = V.trim(fm.max_v, V.add(fm.v.x, fm.v.y, V.mul(store.tick_length, fm.a.x, fm.a.y)))
		this.pos.x, this.pos.y = V.add(this.pos.x, this.pos.y, V.mul(store.tick_length, fm.v.x, fm.v.y))
		fm.a.x, fm.a.y = 0, 0

		return dist <= fm.max_v * store.tick_length
	end

	local function fly_to_pos(target_pos)
		local last_pos = V.vclone(this.pos)
		local dx, dy = V.sub(target_pos.x, target_pos.y, this.pos.x, this.pos.y)

		while V.len(dx, dy) > 20 do
			last_pos.x, last_pos.y = this.pos.x, this.pos.y

			move_step(target_pos)

			this.render.sprites[1].r = V.angleTo(this.pos.x - last_pos.x, this.pos.y - last_pos.y)
			ps.particle_system.emit_offset.x, ps.particle_system.emit_offset.y = V.rotate(this.render.sprites[1].r, ps.emit_offset_relative.x, ps.emit_offset_relative.y)
			dx, dy = V.sub(target_pos.x, target_pos.y, this.pos.x, this.pos.y)

			coroutine.yield()
		end
	end

	if b.particles_name then
		ps = E:create_entity(b.particles_name)
		ps.particle_system.emit = true
		ps.particle_system.track_id = this.id

		simulation:queue_insert_entity(ps)
	end

	local spawn_pos = V.vclone(this.pos)
	local source_pos = V.vclone(source.pos)
	local attack = source.ranged.attacks[1]

	fm.a.x, fm.a.y = 0, 180

	local target_pos = v(spawn_pos.x, source_pos.y + 230)

	fly_to_pos(target_pos)

	local side_flip = 1

	if target and target.pos.x < spawn_pos.x then
		side_flip = -1
	end

	fm.a.x, fm.a.y = 100, 0

	local target_pos = v(spawn_pos.x + 70 * side_flip, source_pos.y + 230)

	fly_to_pos(target_pos)

	target_pos = v(spawn_pos.x + 35 * side_flip, source_pos.y + 200)

	fly_to_pos(target_pos)

	target_pos = v(spawn_pos.x, source_pos.y + 230)

	fly_to_pos(target_pos)

	target_pos = v(spawn_pos.x, source_pos.y + 280)

	fly_to_pos(target_pos)

	if target then
		target_pos = v(target.pos.x, source_pos.y + 280)

		fly_to_pos(target_pos)
	end

	fm.a_step = 5
	fm.max_a = 2700
	fm.max_v = 900
	ps.particle_system.emission_rate = 90

	if not target or not target.health or target.health.dead then
		local new_target
		if attack.filter_fn then
			new_target = U.find_foremost_enemy_in_range_filter_on(source_pos, attack.max_range, false, attack.vis_flags, attack.vis_bans, attack.filter_fn)
		else
			new_target = U.find_foremost_enemy_in_range_filter_off(source_pos, attack.max_range, false, attack.vis_flags, attack.vis_bans)
		end

		if new_target then
			b.target_id = new_target.id
		end
	end

	local last_pos = V.vclone(this.pos)

	b.ts = store.tick_ts

	if target and band(target.vis.flags, F_FLYING) ~= 0 then
		b.ignore_hit_offset = false
	end

	while true do
		target = store.entities[b.target_id]

		if target and target.health and not target.health.dead and band(target.vis.bans, F_RANGED) == 0 then
			local hit_offset = V.v(0, 0)

			if not b.ignore_hit_offset then
				hit_offset.x = target.unit.hit_offset.x
				hit_offset.y = target.unit.hit_offset.y
			end

			b.to.x, b.to.y = target.pos.x + hit_offset.x, target.pos.y + hit_offset.y
		end

		last_pos.x, last_pos.y = this.pos.x, this.pos.y

		if move_step(b.to) then
			break
		end

		if b.align_with_trajectory then
			this.render.sprites[1].r = V.angleTo(this.pos.x - last_pos.x, this.pos.y - last_pos.y)
			ps.particle_system.emit_offset.x, ps.particle_system.emit_offset.y = V.rotate(this.render.sprites[1].r, ps.emit_offset_relative.x, ps.emit_offset_relative.y)
		end

		coroutine.yield()
	end

	this.render.sprites[1].hidden = 0

	if b.damage_radius and b.damage_radius > 0 then
		local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, b.damage_radius, b.vis_flags, b.vis_bans)

		if targets then
			for i = 1, #targets do
				local target = targets[i]
				local d = SU.create_bullet_damage(b, target.id, this.id)

				queue_damage(store, d)
			end
		end
	end

	S:queue(this.sound_events.hit)

	if b.hit_decal then
		local decal = E:create_entity(b.hit_decal)

		decal.pos = V.vclone(b.to)
		decal.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(decal)
	end

	if b.hit_fx then
		local fx = E:create_entity(b.hit_fx)

		fx.pos = V.vclone(b.to)
		fx.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(fx)
	end

	if ps and ps.particle_system.emit then
		ps.particle_system.emit = false

		U.y_wait_unconditional(store, ps.particle_system.particle_lifetime[2])
	end

	U.y_animation_wait_default(this)
	simulation:queue_remove_entity(this)
end

scripts.boss_spider_queen = {}

function scripts.boss_spider_queen.update(this, store)
	local a_stun_towers = this.timed_attacks.list[1]
	local a_webspit = this.timed_attacks.list[2]
	local a_drain_life = this.timed_attacks.list[3]
	local a_call_wardens = this.timed_attacks.list[4]
	local a

	this.fly_time_up = 0.5
	this.fly_time_down = 0.4
	this.fly_time_out = 0.5
	this.fly_offset_y = 60

	local drain_decal_fade_start_ts = store.tick_ts
	local jump_id = 1
	local d_flying = E:create_entity("decal_boss_spider_queen_flying")
	local s_flying = d_flying.render.sprites[1]

	simulation:queue_insert_entity(d_flying)

	a_webspit.ts = store.tick_ts - (a_webspit.cooldown - a_webspit.first_cooldown)
	a_call_wardens.ts = store.tick_ts - (a_call_wardens.cooldown - a_call_wardens.first_cooldown)

	if this.render.sprites[1].name == "raise" then
		if this.sound_events and this.sound_events.raise then
			S:queue(this.sound_events.raise, this.sound_events.raise_args)
		end

		this.health_bar.hidden = true
		local an, af = U.animation_name_facing_point(this, "raise", this.motion.dest)

		U.y_animation_play(this, an, af, store.tick_ts, 1)

		if not this.health.dead then
			this.health_bar.hidden = nil
		end
	end

	local function filter_tower_fn(v, origin, attack)
		return v.vis and band(v.vis.flags, a.vis_bans) == 0 and band(v.vis.bans, a.vis_flags) == 0 and v.tower.can_be_mod
	end

	local function is_after_nodes_limit(attack)
		local nodes_to_goal = P:nodes_to_goal(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)

		return nodes_to_goal < attack.nodes_limit
	end

	local function can_stun_towers()
		local aa = a_stun_towers

		if is_after_nodes_limit(aa) then
			return false
		end

		return store.tick_ts - aa.ts > aa.cooldown
	end

	local function can_webspitting()
		local aa = a_webspit

		if is_after_nodes_limit(aa) then
			return false
		end

		return store.tick_ts - aa.ts > aa.cooldown
	end

	local function can_call_wardens()
		local aa = a_call_wardens

		if jump_id <= 1 or is_after_nodes_limit(aa) then
			return false
		end

		return store.tick_ts - aa.ts > aa.cooldown
	end

	local function can_drain_life()
		local aa = a_drain_life

		if is_after_nodes_limit(aa) then
			return false
		end

		return store.tick_ts - aa.ts > aa.cooldown
	end

	local function ready_to_jump()
		return jump_id <= #this.reach_nodes and this.nav_path.ni > this.reach_nodes[jump_id]
	end

	local function break_fn()
		return can_stun_towers() or can_webspitting() or can_call_wardens() or can_drain_life() or ready_to_jump()
	end

	local function melee_break_fn()
		return break_fn()
	end

	local function range_break_fn()
		return break_fn()
	end

	local function filter_same_side(towers)
		return table.filter(towers, function(k, v)
			return v.pos.x >= this.pos.x and not this.render.sprites[1].flip_x or v.pos.x < this.pos.x and this.render.sprites[1].flip_x
		end)
	end

	local function y_on_death()
		--W:stop_manual_wave("BOSS1")
		LU.kill_all_enemies(store, true)
		S:stop_all()
		S:queue(this.sound_death)
		U.animation_start(this, "death", nil, store.tick_ts, false, 1)
		LU.kill_all_enemies(store, true)
		signal.emit("boss-killed", this)

		store.level.bossfight_ended = true
	end

	local function y_fly(to, speed, dest_pi)
		U.flags_add(this.vis, band(this.vis.flags_jumping, bnot(this.vis.flags_normal)))
		U.bans_add(this.vis, band(this.vis.bans_jumping, bnot(this.vis.bans_normal)))

		local from = this.pos

		SU.remove_modifiers(store, this)

		s_flying.r = V.angleTo(to.x - from.x, to.y - from.y)
		s_flying.flip_y = math.abs(s_flying.r) > math.pi / 2

		S:queue(this.sound_jump)

		local an, af = U.animation_name_facing_point(this, "idle", this.motion.dest)

		U.animation_start(this, an, af, store.tick_ts, false, 1)
		U.y_wait_unconditional(store, 1)
		U.y_animation_play(this, "jump_in", nil, store.tick_ts, 1, 1)
		S:queue("Stage30BossfightJump")

		s_flying.hidden = false

		for _, value in pairs(this.render.sprites) do
			value.hidden = true
		end

		local start_ts = store.tick_ts
		local phase

		repeat
			phase = (store.tick_ts - start_ts) / this.fly_time_up
			d_flying.pos.x = U.ease_value(from.x, from.x, phase, "sine-in")
			d_flying.pos.y = U.ease_value(from.y, 868, phase, "sine-in") + this.fly_offset_y

			coroutine.yield()
		until phase >= 1

		U.y_wait_unconditional(store, this.fly_time_out)

		start_ts = store.tick_ts

		repeat
			phase = (store.tick_ts - start_ts) / this.fly_time_down
			d_flying.pos.x = U.ease_value(to.x, to.x, phase, "sine-out")
			d_flying.pos.y = U.ease_value(868, to.y + 20, phase, "sine-out") + this.fly_offset_y

			coroutine.yield()
		until phase >= 1

		S:queue(this.sound_land)

		this.pos.x, this.pos.y = to.x, to.y
		s_flying.hidden = true
		U.flags_remove(this.vis, band(this.vis.flags_jumping, bnot(this.vis.flags_normal)))
		U.bans_remove(this.vis, band(this.vis.bans_jumping, bnot(this.vis.bans_normal)))

		for _, value in pairs(this.render.sprites) do
			value.hidden = false
		end

		S:queue("Stage30BossfightFall")
		U.y_animation_play(this, "jump_out", af, store.tick_ts, 1, 1)

		this.nav_path.pi = dest_pi
		this.nav_path.ni = P:nearest_nodes(this.pos.x, this.pos.y, {dest_pi})[1][3]

		U.y_wait_unconditional(store, 1)
	end

	a_drain_life.ts = store.tick_ts - a_drain_life.cooldown + a_drain_life.cooldown_init

	::label_224_0::

	while true do
		if this.health.dead then
			y_on_death()

			return
		end

		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		else
			if ready_to_jump() then
				this.ui.can_select = false
				this.health_bar.hidden = true
				local dest = P:node_pos(this.jump_paths[jump_id], 1, this.jump_nodes[jump_id])

				y_fly(dest, 300, this.jump_paths[jump_id])

				if jump_id == 1 then
					a_call_wardens.ts = store.tick_ts - (a_call_wardens.cooldown - a_call_wardens.first_cooldown)
				end

				jump_id = jump_id + 1
				this.health_bar.hidden = false
				this.ui.can_select = true
			end

			a = a_stun_towers

			if can_stun_towers() then
				local towers = U.find_towers_in_range(store.towers, this.pos, a, filter_tower_fn)

				if not towers or #towers < a.min_targets then
					SU.delay_attack(store, a, fts(10))
				else
					local towers_to_same_side = filter_same_side(towers)
					local af

					if towers_to_same_side and #towers_to_same_side > 0 then
						towers = towers_to_same_side
					else
						af = not this.render.sprites[1].flip_x
					end

					U.animation_start(this, a.animation_start, af, store.tick_ts, false, 1)

					if SU.y_enemy_wait(store, this, a.shoot_time) then
						SU.delay_attack(store, a, fts(10))
					else
						towers = U.find_towers_in_range(store.towers, this.pos, a, filter_tower_fn)

						if towers then
							if #towers > a.max_targets then
								towers = table.random_order(towers)
								towers = table.slice(towers, 1, a.max_targets)
							end

							for _, t in pairs(towers) do
								local proy_amount = math.random(2, 4)

								for i = 1, proy_amount do
									local bullet = E:create_entity(a.bullet)

									bullet.pos = V.vclone(this.pos)

									local offset = a.bullet_start_offset[1]

									bullet.pos.x, bullet.pos.y = bullet.pos.x + (af and -1 or 1) * offset.x, bullet.pos.y + offset.y
									bullet.pos.x = bullet.pos.x - 8 + 16

									math.random()

									bullet.pos.y = bullet.pos.y - 8 + 16

									math.random()

									bullet.bullet.from = V.vclone(bullet.pos)
									bullet.bullet.to = V.v(t.pos.x - 30 + 15 * i, t.pos.y + 30 - 10 + 20 * math.random())
									bullet.bullet.target_id = t.id
									bullet.bullet.source_id = this.id
									bullet.render.sprites[1].scale = V.vv(bullet.render.sprites[1].scale.x - 0.3 + 0.3 * math.random())
									bullet.bullet.flight_time = bullet.bullet.flight_time + table.random({fts(-1), fts(0), fts(1)})

									simulation:queue_insert_entity(bullet)
								end

								U.y_wait_unconditional(store, fts(4))
							end
						end

						a.ts = store.tick_ts

						U.y_animation_wait_default(this)
						U.animation_start(this, "idle", nil, store.tick_ts, true, 1, true)
						U.y_wait_unconditional(store, 1)
						U.animation_start(this, a.animation_end, nil, store.tick_ts, false, 1, true)
						U.y_wait_unconditional(store, fts(23))

						local shake = E:create_entity("aura_screen_shake")

						shake.aura.amplitude = 0.4
						shake.aura.duration = fts(30)
						shake.aura.freq_factor = 3

						simulation:queue_insert_entity(shake)
						U.y_animation_wait_default(this)

						goto label_224_0
					end
				end
			end

			a = a_webspit

			if can_webspitting() then
				S:queue("Stage30BossfightSpit")
				U.animation_start(this, a.animation, nil, store.tick_ts, false, 1)

				if SU.y_enemy_wait(store, this, a.cast_time) then
					SU.delay_attack(store, a, fts(10))
				else
					local all_decals_pos = {}

					for i = 1, 5 do
						local decal = E:create_entity(a.decal)

						decal.render.sprites[1].name = decal.render.sprites[1].name .. "_000" .. table.random({"1", "2"})
						decal.render.sprites[1].flip_x = table.random({true, false})

						local centerX, centerY = 512, 384
						local offsetX, offsetY = centerX * 1, centerY * 1

						for i = 1, 8 do
							decal.pos = V.v(centerX - offsetX + offsetX * 2 * math.random(), centerY - offsetY + offsetY * 2 * math.random())

							local viable_pos = true

							for _, p in pairs(all_decals_pos) do
								if V.dist(decal.pos.x, decal.pos.y, p.x, p.y) < 170 then
									viable_pos = false

									break
								end
							end

							if viable_pos then
								break
							end
						end

						table.insert(all_decals_pos, V.vclone(decal.pos))

						decal.render.sprites[1].ts = store.tick_ts

						simulation:queue_insert_entity(decal)
					end

					a.ts = store.tick_ts

					if SU.y_enemy_animation_wait(this) then
					-- block empty
					end

					goto label_224_0
				end
			end

			a = a_call_wardens

			if can_call_wardens() then
				U.animation_start(this, a.animation, nil, store.tick_ts, false, 1)

				if SU.y_enemy_wait(store, this, a.cast_time) then
					SU.delay_attack(store, a, fts(10))
				else
					S:queue("Stage30BossfightBuffCharge")

					if a.use_custom_formation then
						local random_formation = table.random(a.custom_formation)

						for _, v in pairs(random_formation) do
							local ni = this.nav_path.ni + v.n

							if P:is_node_valid(this.nav_path.pi, ni) then
								local obj = E:create_entity(a.object)

								obj.pos = P:node_pos(this.nav_path.pi, v.spi, ni)
								obj.render.sprites[1].flip_x = this.render.sprites[1].flip_x
								obj.pi = this.nav_path.pi
								obj.spi = v.spi
								obj.ni = ni

								simulation:queue_insert_entity(obj)
							end
						end
					else
						local sign = 1
						local sign_offset = 1
						local nodes_to_goal = P:nodes_to_goal(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)

						if nodes_to_goal < a.nodes_limit_reverse then
							sign_offset = -1
						end

						local current_offset = a.nodes_spread_start

						log.todo("CALL WARDENS SIGN %s", tostring(sign_offset))

						for i = 1, a.amount do
							local ni = this.nav_path.ni + a.nodes_offset * sign_offset + current_offset * sign

							if P:is_node_valid(this.nav_path.pi, ni) then
								local spi = math.random(1, 3)
								local obj = E:create_entity(a.object)

								obj.pos = P:node_pos(this.nav_path.pi, spi, ni)
								obj.render.sprites[1].flip_x = this.render.sprites[1].flip_x
								obj.pi = this.nav_path.pi
								obj.spi = spi
								obj.ni = ni

								simulation:queue_insert_entity(obj)
							end

							if sign == -1 then
								current_offset = current_offset + a.nodes_spread
							end

							sign = -sign
						end
					end

					a.ts = store.tick_ts

					if SU.y_enemy_animation_wait(this) then
					-- block empty
					end

					goto label_224_0
				end
			end

			a = a_drain_life

			if can_drain_life() then
				local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

				if not soldiers or #soldiers < a.min_targets then
					SU.delay_attack(store, a, fts(10))
				else

					this.render.sprites[2].hidden = false

					U.animation_start(this, "loop", nil, store.tick_ts, true, 2, true)
					U.animation_start(this, a.animation_start, nil, store.tick_ts, false, 1)
					U.y_wait_unconditional(store, fts(25))
					S:queue("Stage30BossfightDrainLoopStart")
					SU.y_enemy_animation_wait(this)
					S:queue("Stage30BossfightDrainLoop")
					U.animation_start(this, a.animation_loop, nil, store.tick_ts, true, 1, true)

					local loop_start_ts = store.tick_ts
					local last_loop_lifesteal_ts = store.tick_ts - a.mod_loop_every

					while store.tick_ts - loop_start_ts < a.loop_duration do
						if SU.enemy_interrupted(this) then
							goto label_224_1
						end

						if store.tick_ts - last_loop_lifesteal_ts > a.mod_loop_every then
							last_loop_lifesteal_ts = store.tick_ts
							soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

							if soldiers then
								if #soldiers > a.max_targets then
									soldiers = table.random_order(soldiers)
									soldiers = table.slice(soldiers, 1, a.max_targets)
								end

								for _, s in ipairs(soldiers) do
									local mod = E:create_entity(a.mod_loop)

									mod.modifier.target_id = s.id
									mod.modifier.source_id = this.id

									simulation:queue_insert_entity(mod)
								end

								local rs = table.random(soldiers)
								local bullet = E:create_entity(a.bullet)

								bullet.pos = V.vclone(rs.pos)

								if rs.unit and rs.unit.mod_offset then
									bullet.pos.x, bullet.pos.y = bullet.pos.x + rs.unit.mod_offset.x, bullet.pos.y + rs.unit.mod_offset.y
								end

								bullet.bullet.from = V.vclone(bullet.pos)
								bullet.bullet.to = V.v(this.pos.x + (this.render.sprites[1].flip_x and -a.drain_center_offset.x or a.drain_center_offset.x), this.pos.y + a.drain_center_offset.y)
								bullet.bullet.target_id = rs.id
								bullet.bullet.source_id = this.id

								simulation:queue_insert_entity(bullet)
							end
						end

						coroutine.yield()
					end

					U.animation_start(this, a.animation_end_success, nil, store.tick_ts, false, 1, true)
					U.y_wait_unconditional(store, fts(14))

					soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

					if soldiers then
						if #soldiers > a.max_targets then
							soldiers = table.random_order(soldiers)
							soldiers = table.slice(soldiers, 1, a.max_targets)
						end

						for _, s in ipairs(soldiers) do
							local bullet = E:create_entity(a.bullet)

							bullet.pos = V.vclone(s.pos)

							if s.unit and s.unit.mod_offset then
								bullet.pos.x, bullet.pos.y = bullet.pos.x + s.unit.mod_offset.x, bullet.pos.y + s.unit.mod_offset.y
							end

							bullet.bullet.from = V.vclone(bullet.pos)
							bullet.bullet.to = V.v(this.pos.x + (this.render.sprites[1].flip_x and -a.drain_center_offset.x or a.drain_center_offset.x), this.pos.y + a.drain_center_offset.y)
							bullet.bullet.target_id = s.id
							bullet.bullet.source_id = this.id
							bullet.bullet.hit_fx = nil

							simulation:queue_insert_entity(bullet)

							local fx_units = E:create_entity(a.fx_end_units)

							fx_units.pos = V.vclone(s.pos)
							fx_units.render.sprites[1].ts = store.tick_ts

							simulation:queue_insert_entity(fx_units)

							local mod = E:create_entity(a.mod_end)

							mod.modifier.target_id = s.id
							mod.modifier.source_id = this.id

							simulation:queue_insert_entity(mod)
						end

						S:stop("Stage30BossfightDrainLoop")
						S:queue("Stage30BossfightDrainExecute")
						U.y_animation_play(this, "out", nil, store.tick_ts, 1, 2)

						this.render.sprites[2].hidden = true

						U.y_animation_wait_default(this)

						goto label_224_2
					end

					::label_224_1::

					S:stop("Stage30BossfightDrainLoop")
					U.animation_start(this, a.animation_end_fail, nil, store.tick_ts, false, 1, true)

					drain_decal_fade_start_ts = store.tick_ts

					while store.tick_ts - drain_decal_fade_start_ts < fts(16) do
						this.render.sprites[2].alpha = this.render.sprites[2].alpha * 0.9

						coroutine.yield()
					end

					this.render.sprites[2].alpha = 255
					this.render.sprites[2].hidden = true

					U.y_animation_wait_default(this)

					::label_224_2::

					a.ts = store.tick_ts

					goto label_224_0
				end
			end

			local cont, blocker, ranged = SU.y_enemy_walk_until_blocked(store, this, false, break_fn)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_224_0
					end

					while SU.can_melee_blocker(store, this, blocker) and (not melee_break_fn or not melee_break_fn(store, this)) do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_224_0
						end

						coroutine.yield()
					end
				elseif ranged then
					while SU.can_range_soldier(store, this, ranged) and #this.enemy.blockers == 0 and (not range_break_fn or not range_break_fn(store, this)) do
						if not SU.y_enemy_range_attacks(store, this, ranged) then
							goto label_224_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end

scripts.decal_boss_spider_queen_spawns = {}

function scripts.decal_boss_spider_queen_spawns.update(this, store)
	U.y_animation_play(this, "in", nil, store.tick_ts, 1, 1)
	U.animation_start(this, "idle", nil, store.tick_ts, true, 1)
	U.y_wait_unconditional(store, fts(14))

	local obj = E:create_entity(this.object)

	obj.pos = V.vclone(this.pos)
	obj.render.sprites[1].flip_x = this.render.sprites[1].flip_x
	obj.nav_path.pi = this.pi
	obj.nav_path.spi = this.spi
	obj.nav_path.ni = this.ni

	simulation:queue_insert_entity(obj)

	this.tween.disabled = false
	this.tween.ts = store.tick_ts

	U.y_animation_play(this, "out", nil, store.tick_ts, 1, 1)
	simulation:queue_remove_entity(this)
end

scripts.mod_boss_spider_queen_area_lifesteal = {}

function scripts.mod_boss_spider_queen_area_lifesteal.insert(this, store)
	local source = store.entities[this.modifier.source_id]
	local target = store.entities[this.modifier.target_id]
	local damage = 0

	if target and target.health then
		local dmg_value = this.damage

		if this.damage_min then
			local damage_min = SU.get_difficulty_field_value(store, this.damage_min)
			local damage_max = SU.get_difficulty_field_value(store, this.damage_max)

			dmg_value = math.random(damage_min, damage_max)
		end

		local d = E.assign_damage(this.damage_type, dmg_value, this.id, target.id)

		queue_damage(store, d)

		damage = U.predict_damage(target, d)
	end

	if source then
		local heal_hp = SU.get_difficulty_field_value(store, this.heal_hp_fixed)

		if this.heal_hp_damage_factor then
			heal_hp = heal_hp + damage * this.heal_hp_damage_factor
		end

		U.heal(source, heal_hp)
	end

	return false
end

scripts.aura_boss_spider_queen_spiderweb = {}

function scripts.aura_boss_spider_queen_spiderweb.update(this, store)
	this.aura.ts = store.tick_ts

	local last_pos_created = V.vclone(this.pos)
	local last_ts = store.tick_ts

	while true do
		if this.aura.track_source and this.aura.source_id then
			local te = store.entities[this.aura.source_id]

			if not te or te.health and te.health.dead then
				simulation:queue_remove_entity(this)

				return
			end

			if te and te.pos then
				this.pos.x, this.pos.y = te.pos.x, te.pos.y

				local nodes = P:nearest_nodes(this.pos.x, this.pos.y, {te.nav_path.pi}, {1}, false)
				local pi, spi, ni = unpack(nodes[1])
				local n_pos = P:node_pos(pi, spi, ni)

				if V.dist(last_pos_created.x, last_pos_created.y, n_pos.x, n_pos.y) >= this.min_decal_distance or store.tick_ts - last_ts > this.decal_duration - 0.5 then
					local decal = E:create_entity(this.decal)
					local offsetX, offsetY = 6, 6

					decal.pos = V.v(n_pos.x - offsetX + offsetX * 2 * math.random(), n_pos.y - offsetY + offsetY * 2 * math.random())
					decal.render.sprites[1].ts = store.tick_ts

					simulation:queue_insert_entity(decal)

					last_pos_created = V.vclone(n_pos)
					last_ts = store.tick_ts
				end
			else
				simulation:queue_remove_entity(this)
			end
		end

		U.y_wait_unconditional(store, this.aura.cycle_time)
	end
end

scripts.mod_boss_spider_queen_tower_debuff = {}

function scripts.mod_boss_spider_queen_tower_debuff.insert(this, store)
	local target = store.entities[this.modifier.target_id]

	if not target or not target.vis or band(this.modifier.vis_flags, target.vis.bans) ~= 0 then
		return false
	end

	return true
end

function scripts.mod_boss_spider_queen_tower_debuff.update(this, store)
	local clicks = 0
	local s_tap = this.render.sprites[this.render.sid_hand]
	local m = this.modifier
	local duration = SU.get_difficulty_field_value(store, m.duration)
	local duration_long = SU.get_difficulty_field_value(store, m.duration_long)
	local target = store.entities[m.target_id]

	if not target then
		simulation:queue_remove_entity(this)

		return
	end

	m.ts = store.tick_ts
	this.pos = V.vclone(target.pos)

	local click_rect_y = this.ui.click_rect.pos.y + this.pos.y

	if this.tween and not this.tween.disabled then
		this.tween.ts = store.tick_ts
	end

	this.render.sprites[this.render.sid_mask].pos = V.vclone(this.pos)
	s_tap.pos = V.vclone(this.pos)
	this.pos.y = target.pos.y + REF_H

	U.y_animation_play(this, "in", nil, store.tick_ts, 1, this.render.sid_mask)
	U.animation_start(this, "idle_lvl_1", nil, store.tick_ts, true, this.render.sid_mask)

	s_tap.hidden = nil

	SU.tower_block_inc(target)

	local start_ts = store.tick_ts
	local long_block_ts = store.tick_ts

	SU.ui_click_proxy_add(target, this)

	local spiders_appear_delay = fts(40)
	local spiders_arrive_duration = 2
	local dist_to_top = REF_H - target.pos.y + 50 * math.random()
	local ref_speed = REF_H / spiders_arrive_duration

	spiders_arrive_duration = dist_to_top / ref_speed

	local animation_release
	local animation_started = false
	local spiders_arrived = false
	local spiders_netting = false
	local spiders_exit = false
	local phase, mod_hide

	while clicks < this.required_clicks and duration > store.tick_ts - start_ts do
		if store.tick_ts - start_ts > duration - fts(26) and not animation_started then
			U.animation_start(this, "in_2", nil, store.tick_ts, false, this.render.sid_mask, false)

			animation_started = true
		end

		phase = (store.tick_ts - (start_ts + spiders_appear_delay)) / spiders_arrive_duration
		this.pos.y = U.ease_value(target.pos.y + dist_to_top, target.pos.y, phase, "sine-in")
		this.ui.click_rect.pos.y = click_rect_y - this.pos.y

		for i = this.render.sid_threads_start, this.render.sid_threads_end do
			this.render.sprites[i].sort_y_offset = target.pos.y - this.pos.y - 5
		end

		for i = this.render.sid_spiders_start, this.render.sid_spiders_end do
			this.render.sprites[i].sort_y_offset = target.pos.y - this.pos.y - 5
		end

		if this.pos.y < target.pos.y + 20 then
			if not spiders_arrived then
				spiders_arrived = true

				U.animation_start_group(this, "arrive", nil, store.tick_ts, false, "spiders")
			elseif not spiders_netting and U.animation_finished_group(this, "spiders") then
				spiders_netting = true

				U.animation_start_group(this, "netting", nil, store.tick_ts, true, "spiders")
			end
		end

		if this.ui.clicked then
			local fx = E:create_entity(this.tap_fx)

			fx.pos = V.v(target.pos.x - 20 + math.random() * 40, target.pos.y - 20 + math.random() * 40 + 30)
			fx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(fx)
			S:queue(this.sound_click)

			this.ui.clicked = nil
			clicks = clicks + 1

			if clicks >= this.required_clicks then
				animation_release = "death_2"

				for i = this.render.sid_spiders_start, this.render.sid_spiders_end do
					this.render.sprites[i].runs = 0
					this.render.sprites[i].hide_after_runs = 1
				end

				U.animation_start_group(this, "explode", nil, store.tick_ts, false, "spiders")

				goto label_243_0
			end
		end

		if this.remove then
			animation_release = "death_2"

			for i = this.render.sid_spiders_start, this.render.sid_spiders_end do
				this.render.sprites[i].runs = 0
				this.render.sprites[i].hide_after_runs = 1
			end

			U.animation_start_group(this, "explode", nil, store.tick_ts, false, "spiders")

			goto label_243_0
		end

		coroutine.yield()
	end

	mod_hide = E:create_entity("mod_hide_tower")
	mod_hide.modifier.target_id = target.id
	mod_hide.modifier.source_id = this.id
	mod_hide.skip_modifiers = {this.template_name}
	mod_hide.handle_stun = false

	simulation:queue_insert_entity(mod_hide)
	U.animation_start(this, "idle_lvl_2", nil, store.tick_ts, true, this.render.sid_mask)

	animation_release = "death_1"
	s_tap.hidden = true
	target.ui.can_click = false
	target.tower.blocked = true

	S:queue(this.sound_blocked)
	U.animation_start_group(this, "climbUpStart", nil, store.tick_ts, false, "spiders")

	long_block_ts = store.tick_ts

	while duration_long > store.tick_ts - start_ts do
		if this.remove then
			SU.remove_modifiers(store, target, "mod_hide_tower")

			goto label_243_0
		end

		phase = (store.tick_ts - long_block_ts) / 2
		this.pos.y = U.ease_value(target.pos.y, target.pos.y + REF_H, phase, "sine-out")

		for i = this.render.sid_threads_start, this.render.sid_threads_end do
			this.render.sprites[i].sort_y_offset = target.pos.y - this.pos.y - 5
		end

		for i = this.render.sid_spiders_start, this.render.sid_spiders_end do
			this.render.sprites[i].sort_y_offset = target.pos.y - this.pos.y - 5
		end

		if not spiders_exit and U.animation_finished_group(this, "spiders") then
			spiders_exit = true

			U.animation_start_group(this, "climbingUpIdle", nil, store.tick_ts, true, "spiders")
		end

		coroutine.yield()
	end

	SU.remove_modifiers(store, target, "mod_hide_tower")

	::label_243_0::

	SU.ui_click_proxy_remove(target, this)

	s_tap.hidden = true

	S:queue(this.sound_released)

	this.render.sprites[this.render.sid_mask].runs = 0
	this.render.sprites[this.render.sid_mask].hide_after_runs = 1

	U.animation_start(this, animation_release, nil, store.tick_ts, false, this.render.sid_mask, true)

	local removed_block = false

	for i2 = 1, this.threads_amount do
		for i1 = 1, 3 do
			local sid_thread = this.render.sid_threads_start + this.threads_amount * (i1 - 1) + i2 - 1

			this.render.sprites[sid_thread].runs = 0
			this.render.sprites[sid_thread].hide_after_runs = 1

			U.animation_start(this, "dissolve", nil, store.tick_ts, false, sid_thread, true)
		end

		if not removed_block and (U.animation_finished(this, this.render.sid_mask) or this.render.sprites[this.render.sid_mask].hidden) then
			removed_block = true

			SU.tower_block_dec(target)
		end

		U.y_wait_unconditional(store, fts(1))
	end

	if not removed_block and (U.animation_finished(this, this.render.sid_mask) or this.render.sprites[this.render.sid_mask].hidden) then
		removed_block = true

		SU.tower_block_dec(target)
	end

	simulation:queue_remove_entity(this)
end

scripts.bullet_boss_spider_queen_tower_stun = {}

function scripts.bullet_boss_spider_queen_tower_stun.update(this, store)
	local b = this.bullet

	if not this.render.sprites[1].scale then
		this.render.sprites[1].scale = V.vv(1)
	end

	local ps

	if b.particles_name then
		ps = E:create_entity(b.particles_name)
		ps.particle_system.track_id = this.id
		ps.particle_system.scales_x[1] = this.render.sprites[1].scale.x
		ps.particle_system.scales_y[1] = this.render.sprites[1].scale.y

		simulation:queue_insert_entity(ps)
	end

	local ps2

	if b.particles_name_2 then
		ps2 = E:create_entity(b.particles_name_2)
		ps2.particle_system.track_id = this.id
		ps.particle_system.scales_x[1] = this.render.sprites[1].scale.x
		ps.particle_system.scales_y[1] = this.render.sprites[1].scale.y

		simulation:queue_insert_entity(ps2)
	end

	while store.tick_ts - b.ts + store.tick_length < b.flight_time do
		coroutine.yield()

		b.last_pos.x, b.last_pos.y = this.pos.x, this.pos.y
		this.pos.x, this.pos.y = SU.position_in_parabola(store.tick_ts - b.ts, b.from, b.speed, b.g)

		if b.align_with_trajectory then
			this.render.sprites[1].r = V.angleTo(this.pos.x - b.last_pos.x, this.pos.y - b.last_pos.y)
		elseif b.rotation_speed then
			this.render.sprites[1].r = this.render.sprites[1].r + b.rotation_speed * store.tick_length
		end

		if b.hide_radius then
			this.render.sprites[1].hidden = V.dist(this.pos.x, this.pos.y, b.from.x, b.from.y) < b.hide_radius or V.dist(this.pos.x, this.pos.y, b.to.x, b.to.y) < b.hide_radius
		end
	end

	if b.target_id then
		local target = store.entities[b.target_id]

		if target and b.hit_mod then
			local mod = E:create_entity(b.hit_mod)

			mod.modifier.target_id = target.id
			mod.modifier.source_id = b.source

			simulation:queue_insert_entity(mod)
		end
	end

	if b.hit_fx then
		local sfx = E:create_entity(b.hit_fx)

		sfx.pos = V.vclone(this.pos)
		sfx.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(sfx)
	end

	simulation:queue_remove_entity(this)
end

scripts.editor_aura_spider_web_sprint = {}

function scripts.editor_aura_spider_web_sprint.update(this, store)
	while true do
		this.render.sprites[1].scale = V.vv(this.aura.radius / 50)

		coroutine.yield()
	end
end

scripts.aura_spider_webs = {}

function scripts.aura_spider_webs.update(this, store)
	local first_hit_ts
	local last_hit_ts = 0
	local cycles_count = 0
	local victims_count = 0

	last_hit_ts = store.tick_ts - this.aura.cycle_time

	while true do
		if this.interrupt then
			last_hit_ts = 1e+99
		end

		if not (store.tick_ts - last_hit_ts >= this.aura.cycle_time) or this.aura.apply_duration and first_hit_ts and store.tick_ts - first_hit_ts > this.aura.apply_duration then
		-- block empty
		else
			if this.render and this.aura.cast_resets_sprite_id then
				this.render.sprites[this.aura.cast_resets_sprite_id].ts = store.tick_ts
			end

			first_hit_ts = first_hit_ts or store.tick_ts
			last_hit_ts = store.tick_ts
			cycles_count = cycles_count + 1

			local targets = table.filter(store.entities, function(k, v)
				return v.unit and v.vis and v.health and not v.health.dead and band(v.vis.flags, this.aura.vis_bans) == 0 and band(v.vis.bans, this.aura.vis_flags) == 0 and U.is_inside_ellipse(v.pos, this.pos, this.aura.radius) and (not this.aura.allowed_templates or table.contains(this.aura.allowed_templates, v.template_name)) and (not this.aura.excluded_templates or not table.contains(this.aura.excluded_templates, v.template_name)) and (not this.aura.filter_source or this.aura.source_id ~= v.id) and (not this.aura.ignore_flywalk or not v.on_flywalk)
			end)

			for i, target in ipairs(targets) do
				local mods = this.aura.mods or {this.aura.mod}

				for _, mod_name in ipairs(mods) do
					local new_mod = E:create_entity(mod_name)

					new_mod.modifier.level = this.aura.level
					new_mod.modifier.target_id = target.id
					new_mod.modifier.source_id = this.id

					if this.aura.hide_source_fx and target.id == this.aura.source_id then
						new_mod.render = nil
					end

					simulation:queue_insert_entity(new_mod)

					victims_count = victims_count + 1
				end
			end
		end

		::label_247_0::

		coroutine.yield()
	end

	signal.emit("aura-apply-mod-victims", this, victims_count)
	simulation:queue_remove_entity(this)
end

scripts.boss_redboy_teen = {}

function scripts.boss_redboy_teen.insert(this, store)
	if this.render then
		for _, s in pairs(this.render.sprites) do
			s.ts = store.tick_ts
		end
	end

	if this.melee then
		this.melee.order = U.attack_order(this.melee.attacks)

		for _, a in pairs(this.melee.attacks) do
			a.ts = store.tick_ts
		end
	end

	if this.ranged then
		this.ranged.order = U.attack_order(this.ranged.attacks)

		for _, a in pairs(this.ranged.attacks) do
			a.ts = store.tick_ts
		end
	end

	if this.auras then
		for _, a in pairs(this.auras.list) do
			a.ts = store.tick_ts

			if a.cooldown == 0 then
				local e = E:create_entity(a.name)

				e.pos = V.vclone(this.pos)
				e.aura.level = this.unit.level
				e.aura.source_id = this.id
				e.aura.ts = store.tick_ts

				simulation:queue_insert_entity(e)
			end
		end
	end

	this.enemy.gold_bag = math.ceil(this.enemy.gold * 0.3)

	if this.water and this.spawn_data and this.spawn_data.water_ignore_pi then
		this.water.ignore_pi = this.spawn_data.water_ignore_pi
	end

	return true
end

function scripts.boss_redboy_teen.update(this, store)
	local a_summon = this.timed_attacks.list[1]
	local a_block_power = this.timed_attacks.list[2]
	local a_meteorite = this.timed_attacks.list[3]
	local a_fireabsorb = this.timed_attacks.list[4]
	local a_stun_towers = this.timed_attacks.list[5]
	local change_path_node_start = P:nearest_nodes(this.change_path_node_start_pos.x, this.change_path_node_start_pos.y, {this.nav_path.pi})[1][3]
	local jumped = false

	a_summon.ts = store.tick_ts - a_summon.cooldown + a_summon.first_cooldown
	a_block_power.ts = store.tick_ts - a_block_power.cooldown + a_block_power.first_cooldown
	a_fireabsorb.ts = store.tick_ts - a_fireabsorb.cooldown + a_fireabsorb.first_cooldown
	a_stun_towers.ts = store.tick_ts - a_stun_towers.cooldown + a_stun_towers.first_cooldown
	a_meteorite.activate_on_nodes = {}

	for path_i, mconfig_array in pairs(a_meteorite.activate_on_positions) do
		a_meteorite.activate_on_nodes[path_i] = {}

		for _, mconfig in pairs(mconfig_array) do
			local npos = P:nearest_nodes(mconfig.pos.x, mconfig.pos.y, {path_i})[1][3]

			table.insert(a_meteorite.activate_on_nodes[path_i], {
				node = npos,
				side = mconfig.side
			})
		end
	end

	if this.render.sprites[1].name == "spawn" then
		if this.sound_events and this.sound_events.raise then
			S:queue(this.sound_events.raise, this.sound_events.raise_args)
		end

		this.health_bar.hidden = true
		local an, af = U.animation_name_facing_point(this, "spawn", this.motion.dest)

		U.y_animation_play(this, an, af, store.tick_ts, 1)

		if not this.health.dead then
			this.health_bar.hidden = nil
		end
	end

	local function set_exo_for_anim(anim)
		this.render.sprites[1].prefix = this.exo_anim_map[anim]
	end

	this.fly_time_up = 0.5
	this.fly_time_down = 0.4
	this.fly_offset_y = 0

	local function y_fly(to, dest_pi, skip_landing)
		U.flags_add(this.vis, band(this.vis.flags_jumping, bnot(this.vis.flags_normal)))
		U.bans_add(this.vis, band(this.vis.bans_jumping, bnot(this.vis.bans_normal)))

		local from = V.vclone(this.pos)

		SU.remove_modifiers(store, this)

		local dragon_controller

		for k, v in pairs(store.entities) do
			if v.template_name == "controller_stage_32_boss" then
				dragon_controller = v
			end
		end

		local use_attach_point

		if type(to) == "string" then
			use_attach_point = to
			to = EXO:get_last_attach_point_xform(dragon_controller, 1, use_attach_point)
		end

		local af = to.x < from.x

		S:queue(this.sound_jump)

		local jump_in_anim = this.is_dead and "jump_in_02" or "jump_in"
		local jump_fly_up_anim = this.is_dead and "jump_fly_up_02" or "jump_fly_up"
		local jump_fly_down_anim = this.is_dead and "jump_fly_down_02" or "jump_fly_down"
		local hide_possessed_delay = 0.1
		local hide_possessed_max_times = 9
		local hide_possessed_times = 0
		local hide_possessed_ts = store.tick_ts + hide_possessed_delay

		local function manage_hide_possessed()
			if store.tick_ts > hide_possessed_ts and hide_possessed_times < hide_possessed_max_times then
				if hide_possessed_times == hide_possessed_max_times - 1 then
					dragon_controller:hide_possessed()

					hide_possessed_times = 1e+99

					return
				end

				local fire_fx = E:create_entity("fx_stage_32_redboy_transform_fire")

				fire_fx.render.sprites[1].ts = store.tick_ts
				fire_fx.render.sprites[1].track_attach_point = "Base"
				fire_fx.render.sprites[1].track_sprite_id = 1
				fire_fx.render.sprites[1].track_id = dragon_controller.id
				fire_fx.render.sprites[1].offset = V.v(28, -65)
				fire_fx.render.sprites[1].scale = V.vv(0.6)

				simulation:queue_insert_entity(fire_fx)

				fire_fx = E:create_entity("fx_stage_32_redboy_transform_fire")
				fire_fx.render.sprites[1].ts = store.tick_ts
				fire_fx.render.sprites[1].track_attach_point = "Base"
				fire_fx.render.sprites[1].track_sprite_id = 1
				fire_fx.render.sprites[1].track_id = dragon_controller.id
				fire_fx.render.sprites[1].offset = V.v(-28, -65)
				fire_fx.render.sprites[1].flip_x = true
				fire_fx.render.sprites[1].scale = V.vv(0.6)

				simulation:queue_insert_entity(fire_fx)

				hide_possessed_times = hide_possessed_max_times - 1
				hide_possessed_ts = store.tick_ts + hide_possessed_delay
			end
		end

		set_exo_for_anim(jump_in_anim)
		U.y_animation_play(this, jump_in_anim, af, store.tick_ts, 1)

		local fx = E:create_entity("fx_redboy_teen_smoke")

		fx.pos = V.vclone(this.pos)
		fx.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(fx)
		set_exo_for_anim(jump_fly_up_anim)
		U.animation_start(this, jump_fly_up_anim, af, store.tick_ts, true, 1, true)

		local start_ts = store.tick_ts
		local phase, xPhase

		repeat
			if use_attach_point then
				to = EXO:get_last_attach_point_xform(dragon_controller, 1, use_attach_point)
			end

			phase = (store.tick_ts - start_ts) / this.fly_time_up
			xPhase = phase / 2
			this.pos.x = U.ease_value(from.x, to.x, xPhase, "sine-in")
			this.pos.y = U.ease_value(from.y, 600, phase, "sine-in") + this.fly_offset_y

			if this.is_dead then
				manage_hide_possessed()
			end

			coroutine.yield()
		until phase >= 1

		start_ts = store.tick_ts

		set_exo_for_anim(jump_fly_down_anim)
		U.animation_start(this, jump_fly_down_anim, af, store.tick_ts, true, 1, true)
		S:queue(this.sound_falling)

		repeat
			if use_attach_point then
				to = EXO:get_last_attach_point_xform(dragon_controller, 1, use_attach_point)
			end

			phase = (store.tick_ts - start_ts) / this.fly_time_down
			xPhase = phase / 2 + 0.5
			this.pos.x = U.ease_value(from.x, to.x, xPhase, "sine-in")
			this.pos.y = U.ease_value(600, to.y, phase, "sine-out") + this.fly_offset_y

			if this.is_dead then
				manage_hide_possessed()
			end

			coroutine.yield()
		until phase >= 1

		if this.is_dead then
			dragon_controller:hide_possessed()
		end

		S:queue(this.sound_land)

		this.pos.x, this.pos.y = to.x, to.y

		if not skip_landing then
			local shake = E:create_entity("aura_screen_shake")

			shake.aura.amplitude = 0.8
			shake.aura.duration = 0.2
			shake.aura.freq_factor = 5

			simulation:queue_insert_entity(shake)
			set_exo_for_anim("jump_end")
			U.y_animation_play(this, "jump_end", af, store.tick_ts, 1)
			set_exo_for_anim("idle")
			U.animation_start(this, "idle", af, store.tick_ts, true, 1, true)
		end

		U.flags_remove(this.vis, band(this.vis.flags_jumping, bnot(this.vis.flags_normal)))
		U.bans_remove(this.vis, band(this.vis.bans_jumping, bnot(this.vis.bans_normal)))
		this.nav_path.pi = dest_pi
		this.nav_path.ni = P:nearest_nodes(this.pos.x, this.pos.y, {dest_pi})[1][3]
	end

	this.spawn_fly_time_down = 0.1

	local function is_after_nodes_limit(attack)
		local nodes_to_goal = P:nodes_to_goal(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)

		return nodes_to_goal < attack.nodes_limit
	end

	local function ready_to_jump()
		return not jumped and this.nav_path.ni > change_path_node_start
	end

	local function ready_to_meteorite()
		local meteorites_in_path = a_meteorite.activate_on_nodes[this.nav_path.pi]

		if meteorites_in_path then
			for k, v in pairs(meteorites_in_path) do
				if this.nav_path.ni >= v.node then
					return true
				end
			end
		end

		return false
	end

	local function ready_to_stun_towers()
		if a_stun_towers.disabled then
			return false
		end

		if store.tick_ts - a_stun_towers.ts < a_stun_towers.cooldown then
			return false
		end

		if is_after_nodes_limit(a_stun_towers) then
			SU.delay_attack(store, a_stun_towers, 1)

			return false
		end

		return true
	end

	local function ready_to_block_power()
		return false
	end

	local function ready_to_fireabsorb()
		if store.tick_ts - a_fireabsorb.ts < a_fireabsorb.cooldown then
			return false
		end

		if is_after_nodes_limit(a_fireabsorb) then
			SU.delay_attack(store, a_fireabsorb, 1)

			return false
		end

		local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, a_fireabsorb.damage_radius, a_fireabsorb.vis_flags, a_fireabsorb.vis_bans)

		if not soldiers or #soldiers == 0 then
			return false
		end

		return true
	end

	local function ready_to_summon()
		return false
	end

	local function break_fn()
		if ready_to_jump() then
			return true
		end

		if ready_to_block_power() then
			return true
		end

		if ready_to_summon() then
			return true
		end

		if ready_to_meteorite() then
			return true
		end

		if ready_to_fireabsorb() then
			return true
		end

		if ready_to_stun_towers() then
			return true
		end

		return false
	end

	local function melee_break_fn()
		return break_fn()
	end

	local function range_break_fn()
		return break_fn()
	end

	local function launch_meteorite(meteor_side)
		S:queue("Stage32RedboySamadhiAsTeen")
		set_exo_for_anim(a_meteorite.animation_start)
		U.animation_start(this, a_meteorite.animation_start, nil, store.tick_ts, false, 1, true)

		if SU.y_enemy_wait(store, this, a_meteorite.cast_time) then
			return false
		end

		local fireball = E:create_entity("fx_stage_32_fireball_" .. meteor_side)

		fireball.pos.x, fireball.pos.y = 512, 382

		simulation:queue_insert_entity(fireball)

		if SU.y_enemy_animation_wait(this) then
			return false
		end

		set_exo_for_anim(a_meteorite.animation_loop)
		U.animation_start(this, a_meteorite.animation_loop, nil, store.tick_ts, true, 1, true)

		if SU.y_enemy_wait(store, this, 5) then
			return false
		end

		U.animation_start(this, a_meteorite.animation_end, nil, store.tick_ts, false, 1, true)
		U.y_animation_play(this, a_meteorite.animation_end, nil, store.tick_ts, 1, 1)
		set_exo_for_anim("idle")
		U.animation_start(this, "idle", nil, store.tick_ts, true, 1, true)
	end

	local function do_taunt(key, offset_override)
		shoutbox.show(store, {
			text_key = key,
			pos = offset_override or vec_2(512, 490),
			dialog = {255, 50, 80, 255}
		})

		local taunt_start = store.tick_ts

		set_exo_for_anim(this.is_dead and "talk_02" or "talk")
		U.animation_start(this, this.is_dead and "talk_02" or "talk", nil, store.tick_ts, true, 1, true)

		while taunt_start + 2.5 > store.tick_ts do
			coroutine.yield()
		end

		U.y_animation_wait(this, 1, this.render.sprites[1].runs + 1)
		set_exo_for_anim(this.is_dead and "death_in" or "idle")
		U.animation_start(this, this.is_dead and "death_in" or "idle", nil, store.tick_ts, true, 1, true)
	end

	set_exo_for_anim("idle")
	U.animation_start(this, "idle", true, store.tick_ts, true, 1, true)
	U.y_wait_unconditional(store, 1)
	do_taunt("TAUNT_LVL32_BOSS_PREFIGHT_02")
	signal.emit("pan-zoom-camera", 2, {
		x = 533,
		y = 430
	}, OVm(1, 1.2))
	launch_meteorite("left")
	U.y_wait_unconditional(store, 1.5)
	signal.emit("hide-curtains")
	signal.emit("show-gui")
	signal.emit("end-cinematic")
	S:queue("Stage32RedboyJumpFromDragon")
	set_exo_for_anim("jump_out")
	U.y_animation_play(this, "jump_out", nil, store.tick_ts, 1, 1)

	this.nav_path.pi = this.spawn_pos.path
	this.nav_path.spi = 1
	this.nav_path.ni = P:nearest_nodes(this.spawn_pos.node_pos.x, this.spawn_pos.node_pos.y, {this.nav_path.pi})[1][3]

	local next = P:next_entity_node(this, store.tick_length)

	if not next then
		log.debug("(%s) %s has no valid next node", this.id, this.template_name)

		return false
	end

	U.set_destination(this, next)
	U.set_heading(this, next)

	this.pos = P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)
	this.render.sprites[1].track_attach_point = nil
	this.render.sprites[1].track_sprite_id = nil
	this.render.sprites[1].track_id = nil

	signal.emit("boss_fight_start", this)

	local current_manual_wave = "BOSSTEEN1"

	W:start_manual_wave(current_manual_wave)

	local function y_on_death()
		S:queue("Stage32RedboyDeathStart")

		for k, v in pairs(store.entities) do
			if v.template_name == "controller_stage_32_boss" then
			end
		end

		W:stop_manual_wave(current_manual_wave)
		LU.kill_all_enemies(store, true)
		S:stop_all()
		S:queue(this.sound_death)

		this.is_dead = true

		signal.emit("boss-killed", this)
		signal.emit("boss_fight_end")
		U.y_wait_unconditional(store, 0.2)
		signal.emit("show-curtains")
		signal.emit("hide-gui")
		signal.emit("start-cinematic")
		signal.emit("pan-zoom-camera", 2, V.v(this.pos.x, this.pos.y), OVm(1, 1.2))

		local af = false

		if this.pos.x > 512 then
			af = true
		end

		set_exo_for_anim("death_hit")
		U.animation_start(this, "death_hit", af, store.tick_ts, false, 1, true)

		while not U.animation_finished_default(this) do
			coroutine.yield()
		end

		set_exo_for_anim("death_in")
		U.animation_start(this, "death_in", nil, store.tick_ts, true, 1, true)

		local wait_until_ts = store.tick_ts + 2.5

		while wait_until_ts > store.tick_ts do
			coroutine.yield()
		end

		U.y_wait_unconditional(store, 1.5)
		do_taunt("TAUNT_LVL32_BOSS_FINAL_01", V.v(this.pos.x, this.pos.y + 100))
		U.y_wait_unconditional(store, 1.5)

		this.render.sprites[1]._z = this.render.sprites[1].z
		this.render.sprites[1].z = Z_OBJECTS_SKY

		signal.emit("pan-zoom-camera", 2, V.v(512, 500), OVm(1, 1))
		S:queue("Stage32RedboyDeathEnd")
		y_fly(V.v(512, 382), this.nav_path.pi, true)
		LU.kill_all_enemies(store, true)

		store.level.bossfight_ended = true

		set_exo_for_anim("baculo")
		U.y_animation_play(this, "baculo", nil, store.tick_ts, 1, 1)
		simulation:queue_remove_entity(this)
	end

	set_exo_for_anim("jump_end_2")
	U.animation_start_specific(this, "jump_end_2", false, store.tick_ts, false, 1)
	U.y_wait_unconditional(store, fts(3))

	local shake = E:create_entity("aura_screen_shake")

	shake.aura.amplitude = 0.8
	shake.aura.duration = 0.2
	shake.aura.freq_factor = 5

	simulation:queue_insert_entity(shake)
	U.y_animation_wait_default(this)
	set_exo_for_anim("idle")
	U.animation_start(this, "idle", false, store.tick_ts, true, 1, true)

	::label_1910_0::

	while true do
		if this.health.dead then
			y_on_death()

			return
		end

		if this.unit.is_stunned then
			set_exo_for_anim("idle")
			SU.y_enemy_stun(store, this)
		else
			if ready_to_jump() then
				this.ui.can_select = false
				this.health_bar.hidden = true
				local dragon_controller

				for k, v in pairs(store.entities) do
					if v.template_name == "controller_stage_32_boss" then
						dragon_controller = v
					end
				end

				this.render.sprites[1]._sort_y_offset = this.render.sprites[1].sort_y_offset
				this.render.sprites[1]._z = this.render.sprites[1].z
				this.render.sprites[1].sort_y_offset = -400

				y_fly("Base", this.nav_path.pi)

				this.render.sprites[1].track_attach_point = "Base"
				this.render.sprites[1].track_sprite_id = 1
				this.render.sprites[1].track_id = dragon_controller.id

				set_exo_for_anim("idle")
				U.animation_start_default(this, "idle", nil, store.tick_ts, true)
				launch_meteorite("right")
				set_exo_for_anim("idle")
				U.animation_start_default(this, "idle", nil, store.tick_ts, true)
				U.y_wait_unconditional(store, 2)
				S:queue("Stage32RedboyJumpFromDragon")
				set_exo_for_anim("jump_out")
				U.y_animation_play(this, "jump_out", nil, store.tick_ts, 1, 1)

				this.render.sprites[1].track_attach_point = nil
				this.render.sprites[1].track_sprite_id = nil
				this.render.sprites[1].track_id = nil
				this.render.sprites[1].z = this.render.sprites[1]._z
				this.render.sprites[1]._z = nil
				this.render.sprites[1].sort_y_offset = this.render.sprites[1]._sort_y_offset
				this.render.sprites[1]._sort_y_offset = nil
				this.pos = V.vclone(this.change_path_target.node_pos)
				this.nav_path.pi = this.change_path_target.path
				this.nav_path.ni = P:nearest_nodes(this.pos.x, this.pos.y, {this.change_path_target.path})[1][3]

				set_exo_for_anim("jump_end_2")
				U.animation_start_specific(this, "jump_end_2", false, store.tick_ts, false, 1)
				U.y_wait_unconditional(store, fts(3))

				local shake = E:create_entity("aura_screen_shake")

				shake.aura.amplitude = 0.8
				shake.aura.duration = 0.2
				shake.aura.freq_factor = 5

				simulation:queue_insert_entity(shake)
				U.y_animation_wait_default(this)

				this.health_bar.hidden = false
				this.ui.can_select = true
				jumped = true

				set_exo_for_anim("idle")
				U.animation_start(this, "idle", true, store.tick_ts, true, 1, true)
				W:stop_manual_wave(current_manual_wave)

				current_manual_wave = "BOSSTEEN2"

				W:start_manual_wave(current_manual_wave)

				a_stun_towers.disabled = false
				a_stun_towers.ts = store.tick_ts - a_stun_towers.cooldown + a_stun_towers.first_cooldown
			end

			if ready_to_summon() then
				set_exo_for_anim(a_summon.animation)
				U.animation_start(this, a_summon.animation, nil, store.tick_ts, false, 1, true)

				if SU.y_enemy_wait(store, this, a_summon.cast_time) then
					goto label_1910_0
				end

				local enemy = E:create_entity(a_summon.entity)

				enemy.pi = this.nav_path.pi
				enemy.spi = math.random(1, 3)
				enemy.ni = this.nav_path.ni + math.random(10, 20)
				enemy.pos = P:node_pos(enemy.pi, enemy.spi, enemy.ni)

				simulation:queue_insert_entity(enemy)

				local shake = E:create_entity("aura_screen_shake")

				shake.aura.amplitude = 0.35
				shake.aura.duration = 0.5
				shake.aura.freq_factor = 2

				simulation:queue_insert_entity(shake)

				local fx = E:create_entity(a_summon.decal)

				fx.pos = V.v(this.pos.x, this.pos.y + a_summon.decal_offset.y)

				if this.render.sprites[1].flip_x then
					fx.pos.x = fx.pos.x - a_summon.decal_offset.x
				else
					fx.pos.x = fx.pos.x + a_summon.decal_offset.x
				end

				fx.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(fx)

				a_summon.ts = store.tick_ts

				if SU.y_enemy_animation_wait(this) then
					goto label_1910_0
				end

				set_exo_for_anim("idle")
				U.animation_start(this, "idle", nil, store.tick_ts, true, 1, true)
			end

			if ready_to_fireabsorb() then
				local s_debug_circle = this.render.sprites[this.render.sid_debug_circle]

				s_debug_circle.scale = V.vv(a_fireabsorb.damage_radius / 30 * s_debug_circle.scale_mult)
				s_debug_circle.hidden = true

				S:queue("Stage32RedboyAbsorbFire")
				set_exo_for_anim(a_fireabsorb.animation)
				U.animation_start(this, a_fireabsorb.animation, nil, store.tick_ts, false, 1, true)

				if SU.y_enemy_wait(store, this, a_fireabsorb.absorb_time) then
					goto label_1910_0
				end

				local targets = table.filter(store.entities, function(k, v)
					return v.pos and v.is_flaming_ground and v.duration ~= 1e+99 and U.is_inside_ellipse(v.pos, this.pos, a_fireabsorb.absorb_radius)
				end)

				for i = 1, #targets do
					targets[i].duration = 0
				end

				if SU.y_enemy_wait(store, this, a_fireabsorb.cast_time - a_fireabsorb.absorb_time) then
					goto label_1910_0
				end

				local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, a_fireabsorb.damage_radius, a_fireabsorb.vis_flags, a_fireabsorb.vis_bans)

				if soldiers then
					for _, s in ipairs(soldiers) do
						local d = E.assign_damage(a_fireabsorb.damage_type, math.random(a_fireabsorb.damage_min, a_fireabsorb.damage_max), this.id, s.id)

						queue_damage(store, d)
					end
				end

				local fx = E:create_entity(a_fireabsorb.decal)

				fx.pos = V.vclone(this.pos)
				fx.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(fx)

				a_fireabsorb.ts = store.tick_ts

				if SU.y_enemy_animation_wait(this) then
					goto label_1910_0
				end

				s_debug_circle.hidden = true

				set_exo_for_anim("idle")
				U.animation_start(this, "idle", nil, store.tick_ts, true, 1, true)
			end

			if ready_to_block_power() then
				set_exo_for_anim(a_block_power.animation)
				U.animation_start(this, a_block_power.animation, nil, store.tick_ts, false, 1, true)

				if SU.y_enemy_wait(store, this, a_block_power.fx_time) then
					goto label_1910_0
				end

				local fx = E:create_entity(a_block_power.hand_fx)

				fx.pos = V.v(this.pos.x, this.pos.y + a_block_power.hand_fx_offset.y)

				if this.render.sprites[1].flip_x then
					fx.pos.x = fx.pos.x - a_block_power.hand_fx_offset.x
				else
					fx.pos.x = fx.pos.x + a_block_power.hand_fx_offset.x
				end

				fx.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(fx)

				if SU.y_enemy_wait(store, this, a_block_power.cast_time - a_block_power.fx_time) then
					goto label_1910_0
				end

				a_block_power.ts = store.tick_ts

				signal.emit("block-random-power", a_block_power.duration, "dragon_boss", true)

				if SU.y_enemy_animation_wait(this) then
					goto label_1910_0
				end

				set_exo_for_anim("idle")
				U.animation_start(this, "idle", nil, store.tick_ts, true, 1, true)
			end

			if ready_to_meteorite() then
				local meteor_side = "right"
				local meteorites_in_path = a_meteorite.activate_on_nodes[this.nav_path.pi]

				if meteorites_in_path then
					for k, v in pairs(meteorites_in_path) do
						if this.nav_path.ni >= v.node then
							meteor_side = v.side
							meteorites_in_path[k] = nil

							break
						end
					end
				end

				if not launch_meteorite(meteor_side) then
					goto label_1910_0
				end
			end

			if ready_to_stun_towers() then
				local dragon_controller

				for k, v in pairs(store.entities) do
					if v.template_name == "controller_stage_32_boss" then
						dragon_controller = v
					end
				end

				set_exo_for_anim(a_stun_towers.animation_start)
				U.animation_start(this, a_stun_towers.animation_start, true, store.tick_ts, false, 1, true)

				if SU.y_enemy_animation_wait(this) then
					goto label_1910_0
				end

				dragon_controller.do_stun_towers = a_stun_towers.side
				a_stun_towers.ts = store.tick_ts

				set_exo_for_anim(a_stun_towers.animation_loop)
				U.animation_start(this, a_stun_towers.animation_loop, true, store.tick_ts, true, 1, true)

				if SU.y_enemy_wait(store, this, 4.8) then
					goto label_1910_0
				end

				set_exo_for_anim(a_stun_towers.animation_end)
				U.animation_start(this, a_stun_towers.animation_end, true, store.tick_ts, false, 1, true)

				if SU.y_enemy_animation_wait(this) then
					goto label_1910_0
				end

				set_exo_for_anim("idle")
				U.animation_start(this, "idle", nil, store.tick_ts, true, 1, true)
			end

			local cont, blocker, ranged = SU.y_enemy_walk_until_blocked(store, this, false, break_fn)

			if not cont then
			-- block empty
			else
				if blocker then
					if not SU.y_wait_for_blocker(store, this, blocker) then
						goto label_1910_0
					end

					while SU.can_melee_blocker(store, this, blocker) and (not melee_break_fn or not melee_break_fn(store, this)) do
						if not SU.y_enemy_melee_attacks(store, this, blocker) then
							goto label_1910_0
						end

						coroutine.yield()
					end
				elseif ranged then
					while SU.can_range_soldier(store, this, ranged) and #this.enemy.blockers == 0 and (not range_break_fn or not range_break_fn(store, this)) do
						if not SU.y_enemy_range_attacks(store, this, ranged) then
							goto label_1910_0
						end

						coroutine.yield()
					end
				end

				coroutine.yield()
			end
		end
	end
end
scripts.enemy_boss_stage_208 = {}

function scripts.enemy_boss_stage_208.update(this, store, script)
	local aa = this.melee.attacks[1]
	local as = this.timed_attacks.list[1]
	local path_controller = E:create_entity("controller_stage_208_boss_path")

	path_controller.boss_ref = this

	simulation:queue_insert_entity(path_controller)

	local sound_controller = E:create_entity(this.sound_steps_t)

	sound_controller.source_id = this.id

	simulation:queue_insert_entity(sound_controller)

	local function walk_cart_break_fn(store, this)
		local nodes_to_end = P:nodes_to_goal(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)

		if this.enraged then
			return nodes_to_end < 75
		else
			return this.health.hp < this.health.hp_max * this.rage_hp or nodes_to_end < this.nodes_to_enrage
		end
	end

	local function walk_break_fn(store, this)
		if as.disabled or store.tick_ts - as.ts < as.cooldown then
			return false
		end

		local targets = U.find_enemies_in_range(store, this.pos, 0, as.range, as.vis_flags, as.vis_bans)

		if targets and #targets >= as.min_targets then
			return true
		else
			as.ts = store.tick_ts - as.cooldown + fts(30)

			return false
		end
	end

	local function kill_all_special_enemies()
		local riders = table.filter(store.entities, function(k, v)
			return v.template_name == "enemy_rider_goblin"
		end)

		for i, v in ipairs(riders) do
			riders[i].forced_death = true
		end

		local clouds = table.filter(store.entities, function(k, v)
			return v.template_name == "enemy_stage_208_cloud_of_crows"
		end)

		for i, v in ipairs(clouds) do
			clouds[i].spawn_count = 0
		end

		local catapults = table.filter(store.entities, function(k, v)
			return v.template_name == "decal_stage_208_goblin_catapult"
		end)

		for i, v in ipairs(catapults) do
			catapults[i].taps_to_explode = 0
			catapults[i].spawn_count = 0
			catapults[i].ui.clicked = true
		end
	end

	local function y_on_death()
		kill_all_special_enemies()
		LU.kill_all_enemies(store, true)
		S:stop_all()
		W:stop_manual_wave("BOSS1")
		S:queue(this.sound_death)
		U.animation_start(this, "death", nil, store.tick_ts, false)
		U.y_wait(store, fts(26))

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.5
		shake.aura.duration = 0.5
		shake.aura.freq_factor = 1

		simulation:queue_insert_entity(shake)
		U.y_animation_wait(this)
		signal.emit("boss-killed", this)

		this.bossfight_ended = true
	end

	-- 推车阶段不可拦截（F_BLOCK）。转阶段卸车时移除，落地后可被士兵拦截。
	U.bans_add(this.vis, F_BLOCK)

	U.animation_start(this, "walk", nil, store.tick_ts, true)

	while true do
		if this.health.dead then
			y_on_death()

			return
		end

		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		elseif this.is_pushing_cart then
			local cont = SU.y_enemy_walk_until_blocked(store, this, true, walk_cart_break_fn)

			if not cont then
				if this.enraged then
					this.triggered_explosion = true
					this.trigger_deselect = true

					if not this._f_all_bans_active then
						U.bans_add(this.vis, F_ALL)
						this._f_all_bans_active = true
					end

					S:queue(this.sound_explosion)

					local explosion = E:create_entity(this.explosion_fx)

					explosion.pos = V.v(512, 384)
					explosion.render.sprites[1].ts = store.tick_ts

					simulation:queue_insert_entity(explosion)

					local shake = E:create_entity("aura_screen_shake")

					shake.aura.amplitude = 1
					shake.aura.duration = 2
					shake.aura.freq_factor = 3

					simulation:queue_insert_entity(shake)

					this.render.sprites[1].hidden = true
					this.health_bar.hidden = true

					local b = E:create_entity(this.fly_bullet)

					b.pos.x, b.pos.y = this.pos.x, this.pos.y + 50
					b.bullet.from = V.vclone(b.pos)
					b.bullet.to = P:node_pos(this.nav_path.pi, 1, this.nav_path.ni - this.nodes_knockback)
					b.bullet.source_id = this.id

					simulation:queue_insert_entity(b)
					U.y_wait(store, b.bullet.flight_time)

					this.pos = V.vclone(b.bullet.to)
					this.nav_path.spi = 1
					this.nav_path.ni = this.nav_path.ni - this.nodes_knockback
					b.render.sprites[1].hidden = true
					this.render.sprites[1].hidden = false
					this.render.sprites[1].prefix = "boss_stage_208Def"
					U.change_health_bar_offset_x_run_time(this.health_bar, 0)
					U.change_health_bar_offset_run_time(this.health_bar, 130)
					this.unit.hit_offset.x = 0
					this.unit.marker_offset.x = 0
					this.unit.mod_offset.x = 0
					U.update_max_speed(this, this.normal_speed)
					this.render.sprites[1].angles.walk = {"walk", "walk", "walk"}
					this.ui.click_rect = r(-60, 0, 120, 100)
					aa.disabled = false
					as.disabled = false
					as.ts = store.tick_ts

					U.y_animation_play(this, "land", nil, store.tick_ts, 1)
					U.animation_start(this, "land_idle", nil, store.tick_ts, true)
					U.y_wait(store, 1)

					local shake = E:create_entity("aura_screen_shake")

					shake.aura.amplitude = 1
					shake.aura.duration = 1
					shake.aura.freq_factor = 3

					simulation:queue_insert_entity(shake)
					U.y_wait(store, 1)
					U.y_animation_play(this, "land_get_up", nil, store.tick_ts, 1)

					this.health.ignore_damage = false

					if this._f_all_bans_active then
						U.bans_remove(this.vis, F_ALL)
						this._f_all_bans_active = false
					end

					-- KR6 卸车时会去掉 F_BLOCK（band old_bans bnot F_BLOCK）；这里用引用计数移除推车期的 F_BLOCK
					if not this._f_block_bans_removed then
						U.bans_remove(this.vis, F_BLOCK)
						this._f_block_bans_removed = true
					end

					this.is_pushing_cart = false
					this.trigger_deselect = nil

					if this.health.hp < this.health.hp_max then
						this.health_bar.hidden = false
					end

					W:start_manual_wave("BOSS1")
					signal.emit("boss_fight_start", this)
				else
					this.enraged = true
					U.update_max_speed(this, this.speed_cart_rage)

					S:queue(this.sound_angry)

					if not this._f_all_bans_active then
						U.bans_add(this.vis, F_ALL)
						this._f_all_bans_active = true
					end

					this.health.ignore_damage = true

					U.y_animation_play(this, "angry", nil, store.tick_ts, 1)

					this.render.sprites[1].angles.walk = {"rush", "rush", "rush"}
				end
			end
		else
			local cont, blocker = SU.y_enemy_walk_until_blocked(store, this, false, walk_break_fn)

			if not cont then
				if store.tick_ts - as.ts > as.cooldown then
					U.animation_start(this, as.animation, nil, store.tick_ts, false)
					U.y_wait(store, as.cast_time)

					as.ts = store.tick_ts

					for k, v in pairs(as.auras) do
						local aura = E:create_entity(v)

						aura.aura.source_id = this.id
						aura.aura.ts = store.tick_ts
						aura.pos = V.vclone(this.pos)

						simulation:queue_insert_entity(aura)
					end

					U.y_animation_wait(this)
				end
			elseif not blocker or not SU.y_wait_for_blocker(store, this, blocker) then
			-- block empty
			else
				while SU.can_melee_blocker(store, this, blocker) do
					if not SU.y_enemy_melee_attacks(store, this, blocker) then
						break
					end

					coroutine.yield()
				end
			end
		end

		coroutine.yield()
	end
end

-- ==================== KR6 stage 10 / 11 / 13 boss 脚本 ====================
-- 移植自 kr6/scripts_game.lua。约定同 game_scripts：queue_insert/remove -> simulation:queue_*_entity；
--   vis.flags/bans 直写 -> U.flags_add/bans_add 引用计数接口。

local function boss_find_all_t(store, template_name)
	local t = {}

	for _, e in pairs(store.entities) do
		if e.template_name == template_name then
			t[#t + 1] = e
		end
	end

	return t
end

scripts.enemy_boss_stage_10 = {}

function scripts.enemy_boss_stage_10.update(this, store, script)
	local af = this.timed_attacks.list[1]
	local controller_icicles = boss_find_all_t(store, af.icicle_controller)[1]
	local freeze_check_ts = store.tick_ts

	af.ts = store.tick_ts

	local trigger_freeze

	local function can_freeze()
		if this.cinematic then
			return true
		end

		if trigger_freeze then
			return true
		end

		if store.tick_ts - freeze_check_ts < 0.25 then
			return false
		end

		if store.tick_ts - af.ts < af.cooldown then
			return false
		end

		freeze_check_ts = store.tick_ts

		local aura_t = E:get_template(af.aura)
		local towers = U.find_towers_in_range(store.towers, this.pos, {
			max_range = aura_t.aura.radius,
			min_range = 0
		}, function(v, o)
			return v.tower.type ~= "holder" and v.tower.type ~= "build_animation" and (not v.tower_holder or not v.tower_holder.blocked) and (not aura_t.aura.allowed_templates or table.contains(aura_t.aura.allowed_templates, v.template_name)) and (not aura_t.aura.excluded_templates or not table.contains(aura_t.aura.excluded_templates, v.template_name))
		end)

		trigger_freeze = towers and #towers > 0

		return trigger_freeze
	end

	local function y_on_death()
		U.animation_start(this, af.animation_tired, nil, store.tick_ts, true, 1)

		if store.level_mode == GAME_MODE_CAMPAIGN then
			signal.emit("show-curtains")
			signal.emit("hide-gui")
			signal.emit("start-cinematic")
		end

		LU.kill_all_enemies(store, true)
		S:stop_all()
		W:stop_manual_wave("BOSS1")

		if store.level_mode == GAME_MODE_CAMPAIGN then
			signal.emit("pan-zoom-camera", 2, {
				x = this.pos.x,
				y = this.pos.y
			}, OVm(1, 1.3))
		end

		U.y_wait(store, store.level_mode == GAME_MODE_CAMPAIGN and 2.5 or 0.5)
		S:queue(this.sound_death)
		S:queue(this.sound_events.defeat_chest_bang)
		U.y_animation_play(this, "death", nil, store.tick_ts, 1)
		S:queue(this.sound_events.defeat_roar)
		U.animation_start(this, "death_loop", nil, store.tick_ts, true, 1)
		S:queue(this.sound_events.defeat_rumble)

		local collapse = E:create_entity(this.death_rumble_fx)

		collapse.pos.x, collapse.pos.y = 512, 384
		collapse.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(collapse)

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 1
		shake.aura.duration = 8
		shake.aura.freq_factor = 3

		simulation:queue_insert_entity(shake)
		LU.kill_all_enemies(store, true)
		U.y_animation_wait(this)
		signal.emit("boss-killed", this)

		this.bossfight_ended = true
	end

	::label_1174_0::

	while true do
		while this.cinematic do
			coroutine.yield()
		end

		if this.health.dead then
			y_on_death()

			return
		end

		if trigger_freeze then
			U.animation_start(this, af.animation, nil, store.tick_ts, false)

			local fl = this.render.sprites[1].flip_x
			local hit_pos = V.vclone(this.pos)

			if af.hit_offset then
				hit_pos.x = hit_pos.x + (fl and -1 or 1) * af.hit_offset.x
				hit_pos.y = hit_pos.y + af.hit_offset.y
			end

			if af.hit_decal then
				local fx = E:create_entity(af.hit_decal)

				fx.pos = V.vclone(hit_pos)
				fx.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(fx)
			end

			if SU.y_enemy_wait(store, this, af.hit_time) then
				goto label_1174_0
			end

			S:queue(this.sound_events.tower_freeze)

			af.ts = store.tick_ts

			controller_icicles.events.list[1].on_event(controller_icicles, store, nil, af.random_icicles, af.allies_icicles, 0)

			local aura = E:create_entity(af.aura)

			aura.aura.source_id = this.id
			aura.aura.ts = store.tick_ts
			aura.pos = V.vclone(this.pos)

			simulation:queue_insert_entity(aura)
			U.y_animation_wait(this)
			U.animation_start(this, af.animation_tired, nil, store.tick_ts, true, 1)

			local ts = store.tick_ts

			while not this.health.dead and store.tick_ts - ts < af.tired_time do
				coroutine.yield()
			end

			U.y_animation_play(this, af.animation_tired_end, nil, store.tick_ts, 1)

			trigger_freeze = false
		end

		if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, can_freeze, can_freeze) then
		-- block empty
		else
			coroutine.yield()
		end
	end
end

scripts.mod_boss_tower_block = {}

function scripts.mod_boss_tower_block.insert(this, store, script)
	local m = this.modifier
	local target = store.entities[m.target_id]

	if not target then
		simulation:queue_remove_entity(this)

		return
	end

	this.pos = target.pos

	return true
end

function scripts.mod_boss_tower_block.update(this, store)
	local tr = this.tap_removable
	local m = this.modifier
	local target = store.entities[m.target_id]
	local tap_tut

	if tr then
		tap_tut = E:create_entity(this.tap_tutorial)
		tap_tut.pos = v(this.pos.x + this.tut_offset.x, this.pos.y + this.tut_offset.y)
		tap_tut.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(tap_tut)
	end

	if this.anim_start then
		U.animation_start(this, this.anim_start, nil, store.tick_ts, nil, 1)
	end

	U.y_wait(store, U.frandom(0, this.spawn_delay_max))
	SU.tower_block_inc(target)
	this._blocked_inc = true

	m.ts = store.tick_ts

	U.y_animation_wait(this)

	if this.anim_loop then
		U.animation_start(this, this.anim_loop, nil, store.tick_ts)
	end

	local taps = 0
	local tap_ts = store.tick_ts

	while store.tick_ts - m.ts < m.duration - this.end_anim_duration and (not tr or taps < this.taps_to_remove) do
		if tr and this.ui then
			if this.ui.clicked and store.tick_ts - tap_ts > 0.11 then
				taps = taps + 1
				tap_ts = store.tick_ts

				local shake = E:create_entity("mod_shake_sprite")

				shake.modifier.target_id = this.id
				shake.modifier.duration = 0.1
				shake.modifier.intensity = 4

				simulation:queue_insert_entity(shake)
			end

			this.ui.clicked = false
		end

		coroutine.yield()
	end

	if this.fx_out then
		local fx = E:create_entity(this.fx_out)

		fx.pos = V.vclone(this.pos)
		fx.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(fx)
	end

	S:queue(this.sound_events.free_tower)

	if tap_tut then
		simulation:queue_remove_entity(tap_tut)
	end

	this.render.sprites[1].hidden = true

	U.y_wait(store, 0.5)

	-- 冰被点掉/到期后必须释放封塔计数，否则 tower.blocked 永远为 true（塔不再攻击）
	if this._blocked_inc then
		this._blocked_inc = nil
		SU.tower_block_dec(target)
	end

	simulation:queue_remove_entity(this)
end

function scripts.mod_boss_tower_block.remove(this, store)
	if this._blocked_inc then
		this._blocked_inc = nil

		local target = store.entities[this.modifier.target_id]

		if target then
			SU.tower_block_dec(target)
		end
	end

	return true
end

scripts.enemy_boss_stage_11 = {}

function scripts.enemy_boss_stage_11.update(this, store, script)
	-- 保持在当前空间索引上界以下，避免 spatial_index.on_update 越界。
	local spatial_bounds = store.enemy_spatial_index.get_bounds()
	local OFF_SCREEN_X, OFF_SCREEN_Y = 512, spatial_bounds.top - 50
	local controller = boss_find_all_t(store, this.controller_t)[1]
	local phase = 1

	this.rose = false
	this.lower_trigger = false

	local reached_end = false
	local defeat_controller = boss_find_all_t(store, "controller_stage_211_loss")[1]

	local function y_land_animation(dest)
		local af = P:node_pos(this.lower_path_id, 1, this.lower_node_id + 1).x - dest.x < 0

		U.animation_start(this, "land", af, store.tick_ts, nil, 1)
		U.y_wait(store, fts(10))

		local sh = E:create_entity(this.shadow_decal)

		sh.pos.x, sh.pos.y = dest.x, dest.y
		sh.render.sprites[1].name = "land"
		sh.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(sh)
		U.y_wait(store, fts(4))
		simulation:queue_remove_entity(sh)

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.5
		shake.aura.duration = 0.5
		shake.aura.freq_factor = 1

		simulation:queue_insert_entity(shake)
		U.y_animation_wait(this, 1)
	end

	local function y_on_death()
		S:stop_all()
		W:stop_manual_wave("BOSS3")
		S:queue(this.sound_events.death)
		U.animation_start(this, "death", nil, store.tick_ts, false)
		LU.kill_all_enemies(store, true)
		U.y_animation_wait(this)
		signal.emit("boss-killed", this)

		this.bossfight_ended = true
	end

	local function y_check_phase_out()
		if phase <= #this.phases_health_thresholds and this.health.hp < this.health.hp_max * this.phases_health_thresholds[phase] then
			W:stop_manual_wave("BOSS" .. phase)

			phase = phase + 1

			W:start_manual_wave("BOSS" .. phase)
			U.animation_start(this, "jump", nil, store.tick_ts, nil, 1)
			U.y_wait(store, this.wait_for_ascend_decal)
			U.unblock_all(store, this)
			SU.remove_modifiers(store, this)

			if not this._rise_bans_added then
				U.bans_add(this.vis, F_ALL)
				this._rise_bans_added = true
			end

			U.flags_add(this.vis, F_BOSS)
			this.ui.can_click = false
			this.ui.can_hover = false
			this.health.ignore_damage = true

			if game.game_gui.selected_entity and game.game_gui.selected_entity.id == this.id then
				signal.emit("hide-bottom-info")
			end

			this.health_bar.hidden = true

			local ascent = E:create_entity(this.ascend_decal)

			ascent.pos.x, ascent.pos.y = this.pos.x, this.pos.y
			ascent.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(ascent)

			this.rose = true
			this.pos.x, this.pos.y = OFF_SCREEN_X, OFF_SCREEN_Y
			this.render.sprites[1].hidden = true

			U.y_wait(store, 2)

			controller._spawn_eggs = true

			while not this.lower_trigger or controller.in_use do
				coroutine.yield()
			end

			this.rose = false
			this.lower_trigger = false
			controller._spawn_eggs = false
			this.motion.forced_waypoint = nil

			local dest = P:node_pos(this.lower_path_id, 1, this.lower_node_id)

			this.nav_path.pi = this.lower_path_id
			this.nav_path.spi = 1
			this.nav_path.ni = this.lower_node_id
			this.pos.x, this.pos.y = dest.x, dest.y

			if this._rise_bans_added then
				U.bans_remove(this.vis, F_ALL)
				this._rise_bans_added = nil
			end

			U.flags_remove(this.vis, F_BOSS)
			this.health_bar.hidden = false
			this.render.sprites[1].hidden = false
			this.ui.can_click = true
			this.ui.can_hover = true
			this.health.ignore_damage = false

			y_land_animation(dest)

			return true
		end

		return false
	end

	local function loss_check()
		local pos_close = this.loss_positions[this.nav_path.pi]
		local n = P:nearest_nodes(pos_close.x, pos_close.y, {this.nav_path.pi}, {1}, true)[1][3]

		if n <= this.nav_path.ni then
			store.game_outcome = {}
			store.ephemeral.defeat_cinematic = true
			defeat_controller.defeat_cinematic = true
			defeat_controller.sarelgaz_defeat = true
			reached_end = true

			return true
		end

		return false
	end

	local function break_fn()
		return loss_check() or y_check_phase_out()
	end

	y_land_animation(this.pos)

	while not reached_end do
		if this.health.dead then
			y_on_death()

			while true do
				U.y_wait(store, fts(10))
				LU.kill_all_enemies(store, true)
			end

			return
		end

		if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, break_fn, break_fn) then
		-- block empty
		else
			coroutine.yield()
		end
	end

	while reached_end do
		coroutine.yield()
	end
end

scripts.enemy_boss_stage_213 = {}

function scripts.enemy_boss_stage_213.insert(this, store, script)
	this.shield = E:create_entity(this.shield_t)
	this.shield.render.sprites[1].ts = store.tick_ts
	this.shield.render.sprites[1].track_attach_point = "shield"
	this.shield.render.sprites[1].track_sprite_id = 1
	this.shield.render.sprites[1].track_id = this.id

	simulation:queue_insert_entity(this.shield)

	return scripts.enemy_basic.insert(this, store, script)
end

function scripts.enemy_boss_stage_213.update(this, store, script)
	local tower_health = boss_find_all_t(store, this.sunray_tower_health_t)[1]
	local sunray_tower = boss_find_all_t(store, this.sunray_tower_t)[1]

	this.on_ground = true

	local original_armor = this.health.armor
	local original_magic_armor = this.health.magic_armor
	local original_hit_offset = this.unit.hit_offset
	local original_blood = this.unit.blood_color

	this.health.armor = this.shielded_armor
	this.health.magic_armor = this.shielded_magic_armor
	this.unit.hit_offset = this.shield_hit_offset
	this.unit.blood_color = BLOOD_NONE

	local boss_waves = 0
	local jumps = 0
	local boss_strike = E:create_entity(this.boss_strike)

	boss_strike.pos = this.pos

	simulation:queue_insert_entity(boss_strike)

	local function on_damage(e, store, damage)
		if not this.shield.render.sprites[1].hidden then
			this.shield.shake = true
			this.shield.damage_received = damage.value
		end

		return true
	end

	local function y_on_death()
		LU.kill_all_enemies(store, true)
		S:stop_all()
		W:stop_manual_wave("BOSS_" .. boss_waves % this.amount_of_manual_waves + 1)
		S:queue(this.sound_death)

		this.shield.render.sprites[1].hidden = true

		U.y_animation_play(this, "death", nil, store.tick_ts, 1)
		LU.kill_all_enemies(store, true)
		U.y_animation_wait(this)
		signal.emit("boss-killed", this)

		this.bossfight_ended = true
	end

	local function y_jump_below_and_return(with_shield)
		jumps = jumps + 1

		local first_jump_destination = v(this.jump_target_pos[this.nav_path.pi].x + U.frandom(-this.jump_x_variation, this.jump_x_variation), this.jump_target_pos[this.nav_path.pi].y)

		U.animation_start(this, "jump", nil, store.tick_ts, false, 1)

		while not U.animation_finished(this, 1) do
			if this.health.dead then
				return true
			end

			coroutine.yield()
		end

		this.on_ground = false

		S:queue(this.sound_events.jump)

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 0.5
		shake.aura.duration = 0.5
		shake.aura.freq_factor = 1

		LU.queue_insert(store, shake)

		local jump_dust = E:create_entity(this.land_dust)

		jump_dust.pos.x, jump_dust.pos.y = this.pos.x, this.pos.y
		jump_dust.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(jump_dust)

		this._jump_bans_added = false
		this._jump_flags_added = false

		U.bans_add(this.vis, F_ALL)
		this._jump_bans_added = true
		U.flags_add(this.vis, F_BOSS)
		this._jump_flags_added = true
		this.health.ignore_damage = true
		this.ui.can_click = false
		this.ui.can_hover = false

		U.unblock_all(store, this)
		SU.remove_modifiers(store, this)

		this.health_bar.hidden = true

		if game.game_gui.selected_entity and game.game_gui.selected_entity.id == this.id then
			signal.emit("hide-bottom-info")
		end

		local jump_out = E:create_entity(with_shield and this.jump_bullet_shield or this.jump_bullet_shieldless)

		jump_out.pos.x, jump_out.pos.y = this.pos.x, this.pos.y
		jump_out.bullet.from = V.vclone(jump_out.pos)
		jump_out.bullet.to = first_jump_destination
		jump_out.render.sprites[1].flip_x = this.pos.x > first_jump_destination.x

		LU.queue_insert(store, jump_out)
		coroutine.yield()
		coroutine.yield()

		this.render.sprites[1].hidden = true

		local random_wait = U.frandom(this.offstage_wait_min, this.offstage_wait_max)
		local return_ts = store.tick_ts
		local wave_stop_ts = store.tick_ts
		local wave_stopped = false

		while random_wait > store.tick_ts - return_ts do
			if store.tick_ts - wave_stop_ts > this.turn_off_wave_wait and not wave_stopped then
				wave_stopped = true

				W:stop_manual_wave("BOSS_" .. boss_waves % this.amount_of_manual_waves + 1)

				boss_waves = boss_waves + 1
			end

			coroutine.yield()
		end

		if not wave_stopped then
			wave_stopped = true

			W:stop_manual_wave("BOSS_" .. boss_waves % this.amount_of_manual_waves + 1)

			boss_waves = boss_waves + 1
		end

		W:start_manual_wave("BOSS_" .. boss_waves % this.amount_of_manual_waves + 1)

		local destination = km.clamp(1, #this.path_jump_destinations, math.ceil((jumps + 1) / 2))
		local target_path = this.path_jump_alternations[this.nav_path.pi]
		local target_pos = P:node_pos(target_path, 1, this.path_jump_destinations[destination][target_path])

		this.pos.x, this.pos.y = target_pos.x, target_pos.y
		this.nav_path.pi = target_path
		this.nav_path.spi = 1
		this.nav_path.ni = this.path_jump_destinations[destination][target_path]

		U.set_heading(this, P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni + 1))

		this.health.armor = this.shielded_armor
		this.health.magic_armor = this.shielded_magic_armor
		this.unit.hit_offset = this.shield_hit_offset
		this.unit.blood_color = BLOOD_NONE

		local jump_in = E:create_entity(this.jump_bullet_shield_return)
		local jump_from_pos = v(this.jump_target_pos[this.nav_path.pi].x, this.jump_target_pos[this.nav_path.pi].y)

		jump_in.pos.x, jump_in.pos.y = jump_from_pos.x, jump_from_pos.y
		jump_in.bullet.from = V.vclone(jump_in.pos)
		jump_in.bullet.to = P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)
		jump_in.render.sprites[1].flip_x = jump_in.pos.x > jump_in.bullet.to.x

		LU.queue_insert(store, jump_in)
		U.y_wait(store, jump_in.bullet.flight_time + fts(1))

		this.render.sprites[1].hidden = false
		this.health.ignore_damage = false
		this.health_bar.hidden = false
		this.ui.can_click = true
		this.ui.can_hover = true

		if this._jump_bans_added then
			U.bans_remove(this.vis, F_ALL)
			this._jump_bans_added = nil
		end

		if this._jump_flags_added then
			U.flags_remove(this.vis, F_BOSS)
			this._jump_flags_added = nil
		end

		local debris_fx = E:create_entity("fx_boss_stage_213_land")

		debris_fx.pos.x, debris_fx.pos.y = 512, 384
		debris_fx.render.sprites[1].ts = store.tick_ts

		LU.queue_insert(store, debris_fx)

		this.on_ground = true

		S:queue(this.sound_events.land)

		this.unit.hit_offset.x = target_path == 12 and -1 * math.abs(this.unit.hit_offset.x) or math.abs(this.unit.hit_offset.x)

		U.animation_start(this, "land", target_path == 12, store.tick_ts, false, 1)

		while not U.animation_finished(this, 1) do
			if this.health.dead or this.tanking_ray then
				return true
			end

			coroutine.yield()
		end

		this.shield.render.sprites[1].hidden = false
		last_jump_ts = store.tick_ts

		return false
	end

	local function y_tower_sunray_shot()
		if this.tanking_ray then
			this.shield.render.sprites[1].hidden = true

			local af = this.pos.x > sunray_tower.pos.x

			U.animation_start(this, "shieldblast", af, store.tick_ts, false, 1)
			U.y_wait(store, fts(59))
			S:queue(this.sound_events.shieldbreak)

			this.tanking_ray = false

			local shield = E:create_entity(this.shield_bullet)

			shield.pos.x, shield.pos.y = this.pos.x + this.shield_bullet_offset.x, this.pos.y + this.shield_bullet_offset.y
			shield.bullet.from = V.vclone(shield.pos)
			shield.bullet.to = v(this.shield_fly_target_pos[this.nav_path.pi].x + U.frandom(-this.shield_fly_x_variation, this.shield_fly_x_variation), this.shield_fly_target_pos[this.nav_path.pi].y)

			LU.queue_insert(store, shield)

			this.health.armor = original_armor
			this.health.magic_armor = original_magic_armor
			this.unit.hit_offset = original_hit_offset
			this.unit.blood_color = original_blood

			U.y_animation_wait(this, 1)
			U.animation_start(this, "stun", nil, store.tick_ts, true, 1)

			local stun_ts = store.tick_ts

			while store.tick_ts - stun_ts < this.sunray_stun do
				if this.health.dead then
					return true
				end

				coroutine.yield()
			end

			y_jump_below_and_return(false)

			return true
		end

		return false
	end

	local function in_front_of_tower()
		return this.nav_path.ni >= P:get_end_node(this.nav_path.pi) - 5
	end

	local function y_strike_tower()
		if in_front_of_tower() and not this.tanking_ray then
			this.shield.render.sprites[1].hidden = true
			this.render.sprites[1].hidden = true
			boss_strike.render.sprites[1].hidden = false
			this.unit.hit_offset.x = this.render.sprites[1].flip_x and -1 * math.abs(this.unit.hit_offset.x) or math.abs(this.unit.hit_offset.x)

			if tower_health.current_health_boss_hits <= 1 then
				U.animation_start(boss_strike, this.anim_destroy_tower, this.render.sprites[1].flip_x, store.tick_ts, false, 1)
			else
				U.animation_start(boss_strike, this.anim_hit_tower, this.render.sprites[1].flip_x, store.tick_ts, false, 1)
			end

			local ts = store.tick_ts

			while store.tick_ts - ts < this.hit_tower_hit_time do
				if this.tanking_ray then
					boss_strike.render.sprites[1].hidden = true
					this.shield.render.sprites[1].hidden = false
					this.render.sprites[1].hidden = false

					return false
				end

				coroutine.yield()
			end

			local tower = boss_find_all_t(store, this.sunray_tower_t)[1]

			S:queue(this.sound_events["tower_hit_" .. 4 - tower_health.current_health_boss_hits])

			tower_health.current_health_boss_hits = tower_health.current_health_boss_hits - 1

			tower.on_lose_health(tower_health.current_health_boss_hits)

			local flipped = this.render.sprites[1].flip_x
			local hit_fx = E:create_entity(this.boss_tower_hit_fx)

			hit_fx.pos = v(this.pos.x + this.boss_tower_hit_offset.x * (flipped and -1 or 1), this.pos.y + this.boss_tower_hit_offset.y)
			hit_fx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(hit_fx)

			while not U.animation_finished(boss_strike, 1) do
				if this.tanking_ray then
					boss_strike.render.sprites[1].hidden = true
					this.shield.render.sprites[1].hidden = false
					this.render.sprites[1].hidden = false

					return false
				end

				coroutine.yield()
			end

			if tower_health.current_health_boss_hits <= 0 then
				U.animation_start(boss_strike, this.anim_loop_scream, this.render.sprites[1].flip_x, store.tick_ts, true, 1)

				while true do
					coroutine.yield()
				end
			end

			boss_strike.render.sprites[1].hidden = true
			this.shield.render.sprites[1].hidden = false
			this.render.sprites[1].hidden = false
			this.render.sprites[1].ts = store.tick_ts

			if this.tanking_ray then
				return false
			end

			return true
		end

		return false
	end

	local function break_fn()
		return y_strike_tower() or y_tower_sunray_shot()
	end

	local function y_enemy_melee_attacks(target, break_fn)
		for _, i in ipairs(this.melee.order) do
			local ma = this.melee.attacks[i]
			local cooldown = ma.cooldown

			if ma.shared_cooldown then
				cooldown = this.melee.cooldown
			end

			if not ma.disabled and cooldown <= store.tick_ts - ma.ts and band(ma.vis_flags, target.vis.bans) == 0 and band(ma.vis_bans, target.vis.flags) == 0 and (not ma.fn_can or ma.fn_can(this, store, ma, target)) then
				ma.ts = store.tick_ts

				if math.random() >= ma.chance then
				-- block empty
				else
					log.paranoid("attack %i selected for entity %s", i, this.template_name)

					for _, aa in pairs(this.melee.attacks) do
						if aa ~= ma and aa.shared_cooldown then
							aa.ts = ma.ts
						end
					end

					ma.ts = store.tick_ts

					S:queue(ma.sound, ma.sound_args)

					local an, af = U.animation_name_facing_point(this, ma.animation, target.pos)

					this.unit.hit_offset.x = af and -1 * math.abs(this.unit.hit_offset.x) or math.abs(this.unit.hit_offset.x)

					for i = 1, #this.render.sprites do
						if this.render.sprites[i].animated then
							U.animation_start(this, an, af, store.tick_ts, false, i)

							this.shield.render.sprites[1].hidden = true
						end
					end

					local hit_pos = V.vclone(this.pos)

					if ma.hit_offset then
						hit_pos.x = hit_pos.x + (af and -1 or 1) * ma.hit_offset.x
						hit_pos.y = hit_pos.y + ma.hit_offset.y
					end

					local hit_times = ma.hit_times and ma.hit_times or {ma.hit_time}

					for i = 1, #hit_times do
						local hit_time = hit_times[i]

						while hit_time > store.tick_ts - ma.ts do
							if this.health.dead or this.unit.is_stunned and not ma.ignore_stun or this.dodge and this.dodge.active and not this.dodge.silent or break_fn and break_fn() then
								return false
							end

							coroutine.yield()
						end

						S:queue(ma.sound_hit, ma.sound_hit_args)

						if ma.type == "melee" and table.contains(this.enemy.blockers, target.id) then
							local d = E:create_entity("damage")

							d.source_id = this.id
							d.target_id = target.id
							d.track_kills = this.track_kills ~= nil
							d.track_damage = ma.track_damage
							d.pop = ma.pop
							d.pop_chance = ma.pop_chance
							d.pop_conds = ma.pop_conds

							if ma.instakill then
								d.damage_type = DAMAGE_INSTAKILL

								queue_damage(store, d)
							elseif ma.damage_min then
								d.damage_type = ma.damage_type

								local hit_factor = ma.hit_damage_factor and ma.hit_damage_factor[i] or 1

								d.value = math.ceil(this.unit.damage_factor * hit_factor * math.random(ma.damage_min, ma.damage_max))

								queue_damage(store, d)
							end

							if ma.mod then
								local mod = E:create_entity(ma.mod)

								mod.modifier.target_id = target.id
								mod.modifier.source_id = this.id

								simulation:queue_insert_entity(mod)
							end
						elseif ma.type == "area" then
							local targets = table.filter(store.entities, function(_, e)
								return e.soldier and e.vis and e.health and not e.health.dead and band(e.vis.flags, ma.vis_bans) == 0 and band(e.vis.bans, ma.vis_flags) == 0 and U.is_inside_ellipse(e.pos, hit_pos, ma.damage_radius) and (not ma.fn_filter or ma.fn_filter(this, store, ma, e))
							end)

							for i, e in ipairs(targets) do
								if e == target and dodged then
								-- block empty
								else
									if ma.count and i > ma.count then
										break
									end

									local d = E:create_entity("damage")

									d.source_id = this.id
									d.target_id = e.id
									d.damage_type = ma.damage_type
									d.value = math.ceil(this.unit.damage_factor * math.random(ma.damage_min, ma.damage_max))
									d.pop = ma.pop
									d.pop_chance = ma.pop_chance
									d.pop_conds = ma.pop_conds

									queue_damage(store, d)

									if ma.mod then
										local mod = E:create_entity(ma.mod)

										mod.modifier.target_id = e.id
										mod.modifier.source_id = this.id

										simulation:queue_insert_entity(mod)
									end
								end
							end
						end

						if ma.hit_fx and (not ma.hit_fx_once or i == 1) then
							local fx = E:create_entity(ma.hit_fx)

							fx.pos = V.vclone(hit_pos)

							if ma.hit_fx_offset then
								fx.pos.x = fx.pos.x + (af and -1 or 1) * ma.hit_fx_offset.x
								fx.pos.y = fx.pos.y + ma.hit_fx_offset.y
							end

							for i = 1, #fx.render.sprites do
								if ma.hit_fx_flip then
									fx.render.sprites[i].flip_x = af
								end

								fx.render.sprites[i].ts = store.tick_ts
							end

							simulation:queue_insert_entity(fx)
						end

						if ma.hit_decal then
							local fx = E:create_entity(ma.hit_decal)

							fx.pos = V.vclone(hit_pos)

							for i = 1, #fx.render.sprites do
								fx.render.sprites[i].ts = store.tick_ts
							end

							simulation:queue_insert_entity(fx)
						end
					end

					while not U.animation_finished(this) do
						if this.health.dead or ma.ignore_stun and this.unit.is_stunned or this.dodge and this.dodge.active and not this.dodge.silent or break_fn and break_fn() then
							return false
						end

						coroutine.yield()
					end

					U.animation_start(this, "idle", nil, store.tick_ts, true)

					this.shield.render.sprites[1].hidden = false

					U.animation_start(this.shield, "idle", nil, store.tick_ts, true, 1)

					return true
				end
			end
		end

		return true
	end

	local function can_melee_blocker(blocker)
		return not this.health.dead and not this.unit.is_stunned and blocker and not blocker.health.dead and table.contains(this.enemy.blockers, blocker.id) and store.entities[blocker.id]
	end

	local function y_wait_for_blocker(blocker)
		local pos = blocker.motion.arrived and blocker.pos or blocker.motion.dest
		local an, af = U.animation_name_facing_point(this, "idle", pos)

		this.unit.hit_offset.x = af and -1 * math.abs(this.unit.hit_offset.x) or math.abs(this.unit.hit_offset.x)

		U.animation_start(this, an, af, store.tick_ts, true)
		U.animation_start(this.shield, "idle", nil, store.tick_ts, true)

		while not blocker.motion.arrived do
			coroutine.yield()

			if this.health.dead or this.unit.is_stunned or not table.contains(this.enemy.blockers, blocker.id) or blocker.health.dead or not store.entities[blocker.id] then
				return false
			end

			if blocker.unit.is_stunned then
				U.unblock_target(store, blocker)

				return false
			end
		end

		return true
	end

	local function y_walk_step(animation_name, sprite_id)
		animation_name = animation_name or "walk"

		local next, new, use_path

		if this.motion.forced_waypoint then
			local w = this.motion.forced_waypoint

			next = w

			if V.dist(w.x, w.y, this.pos.x, this.pos.y) < 2 * this.motion.max_speed * store.tick_length then
				this.pos.x, this.pos.y = w.x, w.y
				this.motion.forced_waypoint = nil

				return false
			end
		else
			use_path = true
			next, new = P:next_entity_node(this, store.tick_length)

			if not next then
				log.debug("enemy %s ran out of nodes to walk", this.id)
				coroutine.yield()

				return false
			end
		end

		U.set_destination(this, next)

		local an, af = U.animation_name_facing_point(this, animation_name, this.motion.dest, sprite_id, nil, use_path)

		if this.sound_events and new then
			S:queue(this.sound_events.new_node, this.sound_events.new_node_args)
		end

		this.unit.hit_offset.x = af and -1 * math.abs(this.unit.hit_offset.x) or math.abs(this.unit.hit_offset.x)

		U.animation_start(this, an, af, store.tick_ts, true, sprite_id)
		U.animation_start(this.shield, "walk", nil, store.tick_ts, true, 1)
		U.walk(this, store.tick_length)
		coroutine.yield()

		this.motion.speed.x, this.motion.speed.y = 0, 0

		return true
	end

	local function y_walk_until_blocked(walk_break_fn)
		local blocker
		local terrain_type = band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, TERRAIN_LAND))

		while not blocker do
			if this.unit.is_stunned then
				return false
			end

			if walk_break_fn and walk_break_fn() then
				return false, nil, nil
			end

			if this.health.dead then
				return false
			end

			local node_valid = P:is_node_valid(this.nav_path.pi, this.nav_path.ni)

			if node_valid and #this.enemy.blockers > 0 then
				U.cleanup_blockers(store, this)

				blocker = store.entities[this.enemy.blockers[1]]
			end

			if not blocker then
				y_walk_step("walk", 1)
			else
				U.animation_start(this, "idle", nil, store.tick_ts, true)
				U.animation_start(this.shield, "idle", nil, store.tick_ts, true)
			end

			if terrain_type ~= band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, TERRAIN_LAND)) then
				return false, nil
			end
		end

		return true, blocker
	end

	local function y_walk_melee(walk_break_fn, melee_break_fn)
		local cont, blocker = y_walk_until_blocked(walk_break_fn)

		if not cont then
			return false
		end

		if blocker then
			if not y_wait_for_blocker(blocker) then
				return false
			end

			while can_melee_blocker(blocker) and (not melee_break_fn or not melee_break_fn()) do
				if not y_enemy_melee_attacks(blocker, melee_break_fn) then
					return false
				end

				coroutine.yield()
			end
		end

		return true
	end

	this.health.on_damage = on_damage

	::label_1321_0::

	while true do
		while this.cinematic do
			coroutine.yield()
		end

		if this.health.dead then
			y_on_death()

			return
		end

		if not in_front_of_tower() then
			if not y_walk_melee(break_fn, break_fn) then
				goto label_1321_0
			end
		else
			y_strike_tower()
			y_tower_sunray_shot()
		end

		coroutine.yield()
	end
end

scripts.enemy_boss_stage_215 = {}

function scripts.enemy_boss_stage_215.update(this, store, script)
	local ab = this.timed_attacks.list[1]
	local block_check_ts = store.tick_ts

	ab.ts = store.tick_ts

	local trigger_block
	local old_bans = this.vis.bans

	U.bans_add(this.vis, F_ALL)

	local function cinematic_entrance()
		U.y_animation_play(this, "fromspawntoidle", nil, store.tick_ts, 1, 1)
		U.animation_start(this, "idle", nil, store.tick_ts, true, 1)

		local np = P:node_pos(this.start_path, 1, this.start_node)
		local shake, death_aura
		local nearest = false

		if V.dist2(this.pos.x, this.pos.y, np.x, np.y) <= math.pow(this.safe_area_to_jump, 2) then
			this.render.sprites[1].flip_x = false
			nearest = true
			this.final_cinematic_skip_jump = true
		else
			U.animation_start(this, "jump", nil, store.tick_ts, false, 1)
			U.y_wait(store, fts(31))

			shake = E:create_entity("aura_screen_shake")
			shake.aura.amplitude = 0.5
			shake.aura.duration = 0.2
			shake.aura.freq_factor = 1

			simulation:queue_insert_entity(shake)
			U.y_animation_wait(this, 1)
			U.y_wait(store, 1)

			this.pos.x, this.pos.y = np.x, np.y
			this.render.sprites[1].flip_x = false

			U.animation_start(this, "jump2", nil, store.tick_ts, false, 1)
			U.y_wait(store, fts(5))

			death_aura = E:create_entity(this.fall_death_aura)
			death_aura.pos.x, death_aura.pos.y = np.x, np.y

			simulation:queue_insert_entity(death_aura)

			shake = E:create_entity("aura_screen_shake")
			shake.aura.amplitude = 2
			shake.aura.duration = 0.2
			shake.aura.freq_factor = 4

			simulation:queue_insert_entity(shake)
		end

		this.nav_path.pi = this.start_path
		this.nav_path.spi = 1
		this.nav_path.ni = not nearest and this.start_node or P:nearest_nodes(this.pos.x, this.pos.y, {this.start_path}, {1}, true)[1][3]

		U.y_wait(store, 0.5)
		shoutbox.show(store, {
			text_key = "TAUNT_STAGE_15_PRE_BOSS_0003",
			pos = V.v(this.pos.x + 6, this.pos.y + 85),
			duration = 2,
			max_width = 150
		})
		U.y_wait(store, 3)
		U.y_animation_wait(this, 1)

		U.bans_remove(this.vis, F_ALL)

		if old_bans ~= 0 then
			U.bans_add(this.vis, old_bans)
		end
	end

	local function can_block()
		if this.cinematic then
			return true
		end

		if trigger_block then
			return true
		end

		if store.tick_ts - block_check_ts < 0.25 then
			return false
		end

		if store.tick_ts - ab.ts < ab.cooldown then
			return false
		end

		block_check_ts = store.tick_ts

		local aura_t = E:get_template(ab.aura)
		local towers = U.find_towers_in_range(store.towers, this.pos, {
			min_range = 0,
			max_range = aura_t.aura.radius
		}, function(v, o)
			return v.tower.type ~= "holder" and v.tower.type ~= "build_animation" and (not v.tower_holder or not v.tower_holder.blocked) and (not aura_t.aura.allowed_templates or table.contains(aura_t.aura.allowed_templates, v.template_name)) and (not aura_t.aura.excluded_templates or not table.contains(aura_t.aura.excluded_templates, v.template_name))
		end)

		trigger_block = towers and #towers > 0

		return trigger_block
	end

	local function stop_wave(name)
		local ws = W:get_wave_status(name)

		if ws and (ws.state == W.WS_PENDING or ws.state == W.WS_RUNNING) then
			W:stop_manual_wave(name)
		end
	end

	local function y_on_death()
		signal.emit("boss_fight_end")
		LU.kill_all_enemies(store, true)
		S:stop_all()
		stop_wave("BOSS1")

		local death_decal = E:create_entity(this.death_decal)

		death_decal.pos.x, death_decal.pos.y = this.pos.x, this.pos.y

		simulation:queue_insert_entity(death_decal)
		S:queue(this.sound_death)

		this.render.sprites[1].hidden = true

		U.animation_start(death_decal, "end", nil, store.tick_ts, false)
		U.y_animation_wait(death_decal, 1)
		U.animation_start(death_decal, "endloop", nil, store.tick_ts, true, 1)
		U.y_wait(store, 2)
		stop_wave("BOSS_BUBBLES")
		signal.emit("boss-killed", this)

		this.bossfight_ended = true
	end

	this.in_cinematic = true

	cinematic_entrance()

	::label_1381_0::

	while true do
		this.in_cinematic = false

		if this.health.dead then
			y_on_death()

			return
		end

		if trigger_block then
			U.animation_start(this, ab.animation, nil, store.tick_ts, false)
			S:queue(ab.sound, {
				delay = fts(6)
			})

			local fl = this.render.sprites[1].flip_x
			local hit_pos = V.vclone(this.pos)

			if ab.hit_offset then
				hit_pos.x = hit_pos.x + (fl and -1 or 1) * ab.hit_offset.x
				hit_pos.y = hit_pos.y + ab.hit_offset.y
			end

			if ab.hit_decal then
				local fx = E:create_entity(ab.hit_decal)

				fx.pos = V.vclone(hit_pos)
				fx.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(fx)
			end

			if SU.y_enemy_wait(store, this, ab.hit_time) then
				goto label_1381_0
			end

			ab.ts = store.tick_ts

			if ab.hit_fx then
				local fx = E:create_entity(ab.hit_fx)

				fx.pos = V.vclone(hit_pos)
				fx.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(fx)
			end

			local dmg_aura = E:create_entity(ab.damage_aura)

			dmg_aura.pos = V.vclone(this.pos)

			simulation:queue_insert_entity(dmg_aura)

			local shake = E:create_entity("aura_screen_shake")

			shake.aura.amplitude = 2
			shake.aura.duration = 0.35
			shake.aura.freq_factor = 2

			simulation:queue_insert_entity(shake)

			local aura = E:create_entity(ab.aura)

			aura.aura.source_id = this.id
			aura.aura.ts = store.tick_ts
			aura.pos = V.vclone(this.pos)

			simulation:queue_insert_entity(aura)
			U.y_animation_wait(this)

			trigger_block = false
		end

		if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, can_block, can_block) then
		-- block empty
		else
			coroutine.yield()
		end
	end
end

-- ============================================================
-- KR6 stage 18（最终关）Veznan boss
-- ============================================================
local A = require("animation_db")

scripts.enemy_stage_218_veznan_illusion = {}

function scripts.enemy_stage_218_veznan_illusion.update(this, store, script)
	local shared = this.shared or {
		illusions_killed = 0
	}

	this.shared = shared

	local function set_block_bans(on)
		if on then
			if not this._f_block_bans_active then
				this._f_block_bans_active = true

				U.bans_add(this.vis, F_BLOCK)
			end
		elseif this._f_block_bans_active then
			this._f_block_bans_active = false

			U.bans_remove(this.vis, F_BLOCK)
		end
	end

	if this.melee_engage then
		this._melee_window = false
		this._melee_engage_ts = store.tick_ts

		set_block_bans(true)
	end

	local stagger = (this.stagger_idx or 0) * (this.skill_stagger or 0)
	local gem_ts = store.tick_ts + stagger - this.gem_blast.cooldown * 0.5
	local disable_ts = store.tick_ts + stagger
	local check_ts = store.tick_ts
	local skill_ts = 0
	local trigger_skill

	function this.health.on_damage(e, st, d)
		if e.health.dead or e._revealing then
			return false
		end

		if U.predict_damage(e, d) < e.health.hp then
			return true
		end

		if shared.illusions_killed < 2 then
			shared.illusions_killed = shared.illusions_killed + 1
			e._revealing = true
			e.health.ignore_damage = true
		end

		return false
	end

	local function gem_target_in_front(t)
		local dir = this.render.sprites[1].flip_x and -1 or 1

		return (t.pos.x - this.pos.x) * dir >= 0
	end

	local function aura_set_alpha(a)
		for i = 2, #this.render.sprites do
			this.render.sprites[i].alpha = a
		end
	end

	local function y_aura_fade_out()
		if not this.render.sprites[2] or not this.aura_fade_time then
			return
		end

		this._aura_fade_in_ts = nil

		local from = this.render.sprites[2].alpha or 255
		local ts = store.tick_ts

		while store.tick_ts - ts < this.aura_fade_time do
			aura_set_alpha(from * (1 - (store.tick_ts - ts) / this.aura_fade_time))
			coroutine.yield()
		end

		aura_set_alpha(0)
	end

	local function aura_fade_in_start()
		if not this.render.sprites[2] or not this.aura_fade_time then
			return
		end

		this._aura_fade_in_ts = store.tick_ts
	end

	local function aura_fade_in_tick()
		if not this._aura_fade_in_ts then
			return
		end

		local t = (store.tick_ts - this._aura_fade_in_ts) / this.aura_fade_time

		if t >= 1 then
			aura_set_alpha(255)

			this._aura_fade_in_ts = nil
		else
			aura_set_alpha(255 * t)
		end
	end

	local function find_jailable_towers()
		return U.find_towers_in_range(store.towers, this.pos, {
			min_range = 0,
			max_range = this.disable.radius
		}, function(v, o)
			return not v.pending_removal and not v.tower.blocked and v.tower.type ~= "holder" and v.tower.type ~= "build_animation" and v.tower.can_be_mod and (not v.tower_holder or not v.tower_holder.blocked) and not U.has_modifier_types(store, v, MOD_TYPE_PROTECTION)
		end)
	end

	local function can_cast()
		aura_fade_in_tick()

		if this.cinematic or this._revealing then
			return true
		end

		if shared.illusions_killed >= 2 then
			return true
		end

		if trigger_skill then
			return true
		end

		local me = this.melee_engage

		if me then
			if not this._melee_window and store.tick_ts - this._melee_engage_ts >= me.cooldown then
				this._melee_window = true
				this._melee_window_ts = store.tick_ts

				set_block_bans(false)
			elseif this._melee_window and store.tick_ts - this._melee_window_ts >= me.duration then
				this._melee_window = false
				this._melee_engage_ts = store.tick_ts

				set_block_bans(true)

				for i = #this.enemy.blockers, 1, -1 do
					local blocker = store.entities[this.enemy.blockers[i]]

					if blocker then
						U.unblock_target(store, blocker)
					end

					table.remove(this.enemy.blockers, i)
				end
			end
		end

		if store.tick_ts - check_ts < 0.25 then
			return false
		end

		check_ts = store.tick_ts

		if store.tick_ts - skill_ts < this.skill_master_delay then
			return false
		end

		if store.tick_ts - gem_ts >= this.gem_blast.cooldown and U.find_soldiers_in_range(store.soldiers, this.pos, this.gem_blast.min_radius or 0, this.gem_blast.radius, this.gem_blast_vis_flags, this.gem_blast_vis_bans, gem_target_in_front) then
			trigger_skill = "gem_blast"

			return true
		end

		if store.tick_ts - disable_ts >= this.disable.cooldown then
			local towers = find_jailable_towers()

			if towers and #towers > 0 then
				trigger_skill = "disable"

				return true
			end
		end

		return false
	end

	local function y_cast_windup(sound, animation, time)
		S:queue(sound)
		U.animation_start(this, animation, nil, store.tick_ts, false)
		y_aura_fade_out()

		local t = (time or this.cast_time) - (this.aura_fade_time or 0)

		if SU.y_enemy_wait(store, this, math.max(0, t)) then
			return false
		end

		return not this._revealing
	end

	local function y_cast_gem_blast()
		gem_ts = store.tick_ts

		local gb = this.gem_blast
		local pre = U.find_soldiers_in_range(store.soldiers, this.pos, gb.min_radius or 0, gb.radius, this.gem_blast_vis_flags, this.gem_blast_vis_bans, gem_target_in_front)
		local last_pos = pre and V.vclone(pre[1].pos)

		if not y_cast_windup(this.gem_blast_sound, this.gem_blast_animation, this.gem_blast_shot_time) then
			return
		end

		if this.gem_blast_release_sound then
			S:queue(this.gem_blast_release_sound)
		end

		local targets = U.find_soldiers_in_range(store.soldiers, this.pos, gb.min_radius or 0, gb.radius, this.gem_blast_vis_flags, this.gem_blast_vis_bans, gem_target_in_front)

		if targets then
			targets = table.random_order(targets)

			for i = 1, math.min(gb.count, #targets) do
				local target = targets[i]
				local bullet = E:create_entity(this.gem_blast_bullet_t)
				local mo = this.gem_blast_muzzle_offset

				bullet.pos = V.v(this.pos.x + mo.x * (this.render.sprites[1].flip_x and -1 or 1), this.pos.y + mo.y)
				bullet.bullet.from = V.vclone(bullet.pos)
				bullet.bullet.to = V.vclone(target.pos)
				bullet.bullet.target_id = target.id
				bullet.bullet.source_id = this.id

				if gb.damage_min then
					bullet.bullet.damage_min = gb.damage_min
				end

				if gb.damage_max then
					bullet.bullet.damage_max = gb.damage_max
				end

				if this.gem_blast_spawn_fx then
					local sfx = E:create_entity(this.gem_blast_spawn_fx)

					sfx.pos = V.vclone(bullet.pos)
					sfx.render.sprites[1].ts = store.tick_ts
					sfx.render.sprites[1].r = V.angleTo(bullet.bullet.to.x - bullet.pos.x, bullet.bullet.to.y - bullet.pos.y)

					simulation:queue_insert_entity(sfx)
				end

				simulation:queue_insert_entity(bullet)

				if SU.y_enemy_wait(store, this, fts(4)) or this._revealing then
					return
				end
			end
		elseif last_pos then
			local bullet = E:create_entity(this.gem_blast_bullet_t)
			local mo = this.gem_blast_muzzle_offset

			bullet.pos = V.v(this.pos.x + mo.x * (this.render.sprites[1].flip_x and -1 or 1), this.pos.y + mo.y)
			bullet.bullet.from = V.vclone(bullet.pos)
			bullet.bullet.to = V.vclone(last_pos)
			bullet.bullet.source_id = this.id

			if this.gem_blast_spawn_fx then
				local sfx = E:create_entity(this.gem_blast_spawn_fx)

				sfx.pos = V.vclone(bullet.pos)
				sfx.render.sprites[1].ts = store.tick_ts
				sfx.render.sprites[1].r = V.angleTo(bullet.bullet.to.x - bullet.pos.x, bullet.bullet.to.y - bullet.pos.y)

				simulation:queue_insert_entity(sfx)
			end

			simulation:queue_insert_entity(bullet)
		end

		while not U.animation_finished(this) and not this._revealing do
			coroutine.yield()
		end

		aura_fade_in_start()

		skill_ts = store.tick_ts
	end

	local function y_cast_disable()
		disable_ts = store.tick_ts

		for i = #this.enemy.blockers, 1, -1 do
			local blocker = store.entities[this.enemy.blockers[i]]

			if blocker then
				U.unblock_target(store, blocker)
			end

			table.remove(this.enemy.blockers, i)
		end

		set_block_bans(true)

		this.health.ignore_damage = true

		if y_cast_windup(this.disable_cast_sound, this.disable_animation) then
			local towers = find_jailable_towers()

			if towers and #towers > 0 then
				towers = table.random_order(towers)

				for i = 1, math.min(this.disable.count, #towers) do
					local m = E:create_entity(this.disable_mod_t)

					m.modifier.target_id = towers[i].id
					m.modifier.source_id = this.id

					simulation:queue_insert_entity(m)
				end
			end

			U.y_animation_wait(this)
		end

		if not this.melee_engage or this._melee_window then
			set_block_bans(false)
		end

		this.health.ignore_damage = false

		aura_fade_in_start()

		skill_ts = store.tick_ts
	end

	local function y_reveal_illusion()
		log.debug("stage_218 veznan: ilusion revelada (%s/2)", shared.illusions_killed)

		local db = this.death_blast

		S:queue(this.illusion_death_sound)

		this.health_bar.hidden = true

		U.animation_start(this, this.illusion_death_animation, nil, store.tick_ts, false)

		local anim_start = store.tick_ts
		local souls_emitted = 0
		local anim_name = this.render.sprites[1].prefix .. "_" .. this.illusion_death_animation
		local anim_duration = A:has_animation(anim_name) and A:animation_duration(anim_name) or 0
		local spawn_time = anim_duration - (this.death_spawns_lead_time or 0)
		local spawn_done = false

		local function spawn_demon_lord()
			if spawn_done or store.tick_ts - anim_start < spawn_time then
				return
			end

			spawn_done = true
			this.render.sprites[1].sort_y_offset = -10

			SU.do_death_spawns(store, this)
		end

		local aura_from = this.render.sprites[2] and this.aura_fade_time and (this.render.sprites[2].alpha or 255) or nil

		local function update_aura_fade()
			if not aura_from then
				return
			end

			local k = math.min(1, (store.tick_ts - anim_start) / this.aura_fade_time)
			local a = aura_from * (1 - k)

			for i = 2, #this.render.sprites do
				this.render.sprites[i].alpha = a
			end

			if k >= 1 then
				aura_from = nil
			end
		end

		local function spawn_release_soul(from, to)
			to = to or V.v(from.x + U.frandom(-db.soul_offset_x, db.soul_offset_x), from.y + U.frandom(db.soul_offset_y[1], db.soul_offset_y[2]))

			local blt = E:create_entity(this.death_blast_bullet_t)

			blt.pos = V.vclone(from)
			blt.bullet.from = V.vclone(from)
			blt.bullet.to = to
			blt.bullet.source_id = this.id

			local speed = V.dist(from.x, from.y, to.x, to.y) / db.soul_time

			blt.bullet.min_speed = speed
			blt.bullet.max_speed = speed
			blt.tween.ts = store.tick_ts

			simulation:queue_insert_entity(blt)
		end

		local shockwave_done = false

		local function emit_pending_death_souls()
			local elapsed = store.tick_ts - anim_start

			if not shockwave_done and elapsed >= this.death_blast_shockwave_action_time then
				shockwave_done = true

				if this.death_blast_shockwave_fx then
					local swfx = E:create_entity(this.death_blast_shockwave_fx)

					swfx.pos = V.vclone(this.pos)
					swfx.render.sprites[1].ts = store.tick_ts

					simulation:queue_insert_entity(swfx)
				end
			end

			while souls_emitted < db.death_soul_count and elapsed >= this.death_souls_action_time + souls_emitted * (this.death_souls_stagger or this.death_blast_stagger) do
				spawn_release_soul(V.v(this.pos.x, this.pos.y + this.unit.hit_offset.y))

				souls_emitted = souls_emitted + 1
			end
		end

		local victims
		local blast_pending = 0

		local function pump_blast()
			local elapsed = store.tick_ts - anim_start

			if not victims then
				if elapsed < this.death_blast_action_time then
					return
				end

				local targets = U.find_enemies_in_range(store, this.pos, 0, db.radius, F_INSTAKILL, 0) or {}
				local allies = U.find_soldiers_in_range(store.soldiers, this.pos, 0, db.radius, F_INSTAKILL, F_ENEMY)

				if allies then
					for _, a in ipairs(allies) do
						table.insert(targets, a)
					end
				end

				targets = table.random_order(targets) or {}
				victims = {}

				for i, v in ipairs(targets) do
					victims[i] = {
						stage = 1,
						e = v,
						start = this.death_blast_action_time + (i - 1) * this.death_blast_stagger
					}
				end

				blast_pending = #victims
			end

			for _, w in ipairs(victims) do
				while w.stage < 5 do
					local v = w.e

					if not store.entities[v.id] or v.health.dead then
						w.stage = 5
						blast_pending = blast_pending - 1

						break
					end

					local due = w.start

					if w.stage >= 2 then
						due = due + (this.death_blast_flash_soul_time or 0)
					end

					if w.stage >= 3 then
						due = due + (this.death_blast_soul_disintegrate_time or 0)
					end

					if w.stage >= 4 then
						due = due + (this.death_blast_disintegrate_kill_time or 0)
					end

					if elapsed < due then
						break
					end

					if w.stage == 1 then
						w.from = V.v(v.pos.x, v.pos.y + (v.unit and v.unit.hit_offset and v.unit.hit_offset.y or 0))
						w.to = V.v(w.from.x + U.frandom(-db.soul_offset_x, db.soul_offset_x), w.from.y + U.frandom(db.soul_offset_y[1], db.soul_offset_y[2]))
						w.doomed = not v.hero and v.unit

						if this.death_blast_flash_fx then
							local sfx = E:create_entity(this.death_blast_flash_fx)

							sfx.pos = V.vclone(w.from)
							sfx.render.sprites[1].ts = store.tick_ts
							sfx.render.sprites[1].r = V.angleTo(w.to.x - w.from.x, w.to.y - w.from.y)

							simulation:queue_insert_entity(sfx)
						end

						w.stage = 2
					elseif w.stage == 2 then
						spawn_release_soul(w.from, w.to)

						if w.doomed then
							w.stage = 3
						else
							local d = E:create_entity("damage")

							d.source_id = this.id
							d.target_id = v.id
							d.damage_type = DAMAGE_INSTAKILL

							queue_damage(store, d)

							w.stage = 5
							blast_pending = blast_pending - 1
						end
					elseif w.stage == 3 then
						v.unit.hide_during_death = true
						v.unit.show_blood_pool = false

						local dis_fx = E:create_entity(this.death_blast_disintegrate_fx)

						dis_fx.pos = V.vclone(v.pos)
						dis_fx.render.sprites[1].ts = store.tick_ts

						simulation:queue_insert_entity(dis_fx)

						w.stage = 4
					elseif w.stage == 4 then
						local d = E:create_entity("damage")

						d.source_id = this.id
						d.target_id = v.id
						d.damage_type = bor(DAMAGE_TRUE, DAMAGE_EAT)

						queue_damage(store, d)

						w.stage = 5
						blast_pending = blast_pending - 1
					end
				end
			end
		end

		while not U.animation_finished(this) or not victims or blast_pending > 0 or souls_emitted < db.death_soul_count or not shockwave_done or not spawn_done do
			update_aura_fade()
			pump_blast()
			emit_pending_death_souls()
			spawn_demon_lord()
			coroutine.yield()
		end

		shared.reveals_done = (shared.reveals_done or 0) + 1

		simulation:queue_remove_entity(this)
	end

	local function y_swap_to_real()
		local real = E:create_entity(this.real_template)

		real.pos = V.vclone(this.pos)
		real.nav_path.pi = this.nav_path.pi
		real.nav_path.spi = this.nav_path.spi
		real.nav_path.ni = this.nav_path.ni

		local rs, is = real.render.sprites[1], this.render.sprites[1]

		rs.name = is.name
		rs.ts = is.ts
		rs.time_offset = is.time_offset
		rs.loop = is.loop
		rs.flip_x = is.flip_x
		real._inherited_hp = this.health.hp
		real.shared = this.shared

		simulation:queue_insert_entity(real)
		simulation:queue_remove_entity(this)
	end

	while true do
		while this.cinematic do
			coroutine.yield()
		end

		if this.health.dead then
			SU.y_enemy_death(store, this)

			return
		end

		if this._revealing then
			y_reveal_illusion()

			return
		end

		if shared.illusions_killed >= 2 then
			y_swap_to_real()

			return
		end

		if trigger_skill then
			local skill = trigger_skill

			trigger_skill = nil

			if skill == "gem_blast" then
				y_cast_gem_blast()
			elseif skill == "disable" then
				y_cast_disable()
			end
		end

		if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, can_cast, can_cast) then
		-- block empty
		else
			coroutine.yield()
		end
	end
end

scripts.enemy_stage_218_veznan = {}

function scripts.enemy_stage_218_veznan.update(this, store, script)
	local gem_ts = store.tick_ts
	local disable_ts = store.tick_ts
	local siphon_ts = store.tick_ts
	local check_ts = store.tick_ts
	local skill_ts = 0
	local trigger_skill

	local function set_block_bans(on)
		if on then
			if not this._f_block_bans_active then
				this._f_block_bans_active = true

				U.bans_add(this.vis, F_BLOCK)
			end
		elseif this._f_block_bans_active then
			this._f_block_bans_active = false

			U.bans_remove(this.vis, F_BLOCK)
		end
	end

	local function gem_target_in_front(t)
		local dir = this.render.sprites[1].flip_x and -1 or 1

		return (t.pos.x - this.pos.x) * dir >= 0
	end

	local function aura_set_alpha(a)
		for i = 2, #this.render.sprites do
			this.render.sprites[i].alpha = a
		end
	end

	local function y_aura_fade_out()
		if not this.render.sprites[2] or not this.aura_fade_time then
			return
		end

		this._aura_fade_in_ts = nil

		local from = this.render.sprites[2].alpha or 255
		local ts = store.tick_ts

		while store.tick_ts - ts < this.aura_fade_time do
			aura_set_alpha(from * (1 - (store.tick_ts - ts) / this.aura_fade_time))
			coroutine.yield()
		end

		aura_set_alpha(0)
	end

	local function aura_fade_in_start()
		if not this.render.sprites[2] or not this.aura_fade_time then
			return
		end

		this._aura_fade_in_ts = store.tick_ts
	end

	local function aura_fade_in_tick()
		if not this._aura_fade_in_ts then
			return
		end

		local t = (store.tick_ts - this._aura_fade_in_ts) / this.aura_fade_time

		if t >= 1 then
			aura_set_alpha(255)

			this._aura_fade_in_ts = nil
		else
			aura_set_alpha(255 * t)
		end
	end

	local function find_jailable_towers()
		return U.find_towers_in_range(store.towers, this.pos, {
			min_range = 0,
			max_range = this.disable.radius
		}, function(v, o)
			return not v.pending_removal and not v.tower.blocked and v.tower.type ~= "holder" and v.tower.type ~= "build_animation" and v.tower.can_be_mod and (not v.tower_holder or not v.tower_holder.blocked) and not U.has_modifier_types(store, v, MOD_TYPE_PROTECTION)
		end)
	end

	local function can_cast()
		aura_fade_in_tick()

		if this.cinematic then
			return true
		end

		if trigger_skill then
			return true
		end

		local rs = this.render.sprites[3]

		if rs then
			if not rs.hidden and rs.runs and rs.runs > 0 then
				rs.hidden = true
				this._ray_next_ts = store.tick_ts + U.frandom(1, 2)
			elseif rs.hidden and store.tick_ts >= (this._ray_next_ts or 0) then
				rs.hidden = false
				rs.ts = store.tick_ts
				rs.runs = 0
			end
		end

		local me = this.melee_engage

		if me then
			if not this._melee_window and store.tick_ts - this._melee_engage_ts >= me.cooldown then
				this._melee_window = true
				this._melee_window_ts = store.tick_ts

				set_block_bans(false)
			elseif this._melee_window and store.tick_ts - this._melee_window_ts >= me.duration then
				this._melee_window = false
				this._melee_engage_ts = store.tick_ts

				set_block_bans(true)

				for i = #this.enemy.blockers, 1, -1 do
					local blocker = store.entities[this.enemy.blockers[i]]

					if blocker then
						U.unblock_target(store, blocker)
					end

					table.remove(this.enemy.blockers, i)
				end
			end
		end

		if store.tick_ts - check_ts < 0.25 then
			return false
		end

		check_ts = store.tick_ts

		if store.tick_ts - skill_ts < this.skill_master_delay then
			return false
		end

		if store.tick_ts - gem_ts >= this.gem_blast.cooldown and U.find_soldiers_in_range(store.soldiers, this.pos, this.gem_blast.min_radius or 0, this.gem_blast.radius, this.gem_blast_vis_flags, this.gem_blast_vis_bans, gem_target_in_front) then
			trigger_skill = "gem_blast"

			return true
		end

		if not this.disable_towers_off and store.tick_ts - disable_ts >= this.disable.cooldown then
			local towers = find_jailable_towers()

			if towers and #towers > 0 then
				trigger_skill = "disable"

				return true
			end
		end

		if store.tick_ts - siphon_ts >= this.siphon.cooldown and U.find_soldiers_in_range(store.soldiers, this.pos, this.siphon.min_radius or 0, this.siphon.radius, this.siphon_vis_flags, this.siphon_vis_bans) then
			trigger_skill = "siphon"

			return true
		end

		return false
	end

	local function y_cast_windup(sound, animation, time)
		S:queue(sound)
		U.animation_start(this, animation, nil, store.tick_ts, false)
		y_aura_fade_out()

		local t = (time or this.cast_time) - (this.aura_fade_time or 0)

		return not SU.y_enemy_wait(store, this, math.max(0, t))
	end

	local function y_cast_gem_blast()
		gem_ts = store.tick_ts

		local gb = this.gem_blast
		local pre = U.find_soldiers_in_range(store.soldiers, this.pos, gb.min_radius or 0, gb.radius, this.gem_blast_vis_flags, this.gem_blast_vis_bans, gem_target_in_front)
		local last_pos = pre and V.vclone(pre[1].pos)

		if not y_cast_windup(this.gem_blast_sound, this.gem_blast_animation, this.gem_blast_shot_time) then
			return
		end

		if this.gem_blast_release_sound then
			S:queue(this.gem_blast_release_sound)
		end

		local targets = U.find_soldiers_in_range(store.soldiers, this.pos, gb.min_radius or 0, gb.radius, this.gem_blast_vis_flags, this.gem_blast_vis_bans, gem_target_in_front)

		if targets then
			targets = table.random_order(targets)

			for i = 1, math.min(gb.count, #targets) do
				local target = targets[i]
				local bullet = E:create_entity(this.gem_blast_bullet_t)
				local mo = this.gem_blast_muzzle_offset

				bullet.pos = V.v(this.pos.x + mo.x * (this.render.sprites[1].flip_x and -1 or 1), this.pos.y + mo.y)
				bullet.bullet.from = V.vclone(bullet.pos)
				bullet.bullet.to = V.vclone(target.pos)
				bullet.bullet.target_id = target.id
				bullet.bullet.source_id = this.id

				if gb.damage_min then
					bullet.bullet.damage_min = gb.damage_min
				end

				if gb.damage_max then
					bullet.bullet.damage_max = gb.damage_max
				end

				if this.gem_blast_spawn_fx then
					local sfx = E:create_entity(this.gem_blast_spawn_fx)

					sfx.pos = V.vclone(bullet.pos)
					sfx.render.sprites[1].ts = store.tick_ts
					sfx.render.sprites[1].r = V.angleTo(bullet.bullet.to.x - bullet.pos.x, bullet.bullet.to.y - bullet.pos.y)

					simulation:queue_insert_entity(sfx)
				end

				simulation:queue_insert_entity(bullet)

				if SU.y_enemy_wait(store, this, fts(4)) then
					return
				end
			end
		elseif last_pos then
			local bullet = E:create_entity(this.gem_blast_bullet_t)
			local mo = this.gem_blast_muzzle_offset

			bullet.pos = V.v(this.pos.x + mo.x * (this.render.sprites[1].flip_x and -1 or 1), this.pos.y + mo.y)
			bullet.bullet.from = V.vclone(bullet.pos)
			bullet.bullet.to = V.vclone(last_pos)
			bullet.bullet.source_id = this.id

			if this.gem_blast_spawn_fx then
				local sfx = E:create_entity(this.gem_blast_spawn_fx)

				sfx.pos = V.vclone(bullet.pos)
				sfx.render.sprites[1].ts = store.tick_ts
				sfx.render.sprites[1].r = V.angleTo(bullet.bullet.to.x - bullet.pos.x, bullet.bullet.to.y - bullet.pos.y)

				simulation:queue_insert_entity(sfx)
			end

			simulation:queue_insert_entity(bullet)
		end

		while not U.animation_finished(this) and not this.health.dead do
			coroutine.yield()
		end

		aura_fade_in_start()

		skill_ts = store.tick_ts
	end

	local function y_cast_disable()
		disable_ts = store.tick_ts

		for i = #this.enemy.blockers, 1, -1 do
			local blocker = store.entities[this.enemy.blockers[i]]

			if blocker then
				U.unblock_target(store, blocker)
			end

			table.remove(this.enemy.blockers, i)
		end

		set_block_bans(true)

		this.health.ignore_damage = true

		if y_cast_windup(this.disable_cast_sound, this.disable_animation) then
			local towers = find_jailable_towers()

			if towers and #towers > 0 then
				towers = table.random_order(towers)

				for i = 1, math.min(this.disable.count, #towers) do
					local m = E:create_entity(this.disable_mod_t)

					m.modifier.target_id = towers[i].id
					m.modifier.source_id = this.id

					simulation:queue_insert_entity(m)
				end
			end

			U.y_animation_wait(this)
		end

		if not this.melee_engage or this._melee_window then
			set_block_bans(false)
		end

		this.health.ignore_damage = false

		aura_fade_in_start()

		skill_ts = store.tick_ts
	end

	local function y_cast_siphon()
		siphon_ts = store.tick_ts

		local sp = this.siphon
		local targets = U.find_soldiers_in_range(store.soldiers, this.pos, sp.min_radius or 0, sp.radius, this.siphon_vis_flags, this.siphon_vis_bans)

		if not targets then
			return
		end

		targets = table.random_order(targets)

		local count = math.min(sp.count, #targets)

		S:queue(this.siphon_sound)

		if this.siphon_cast_decal then
			local cfx = E:create_entity(this.siphon_cast_decal)

			cfx.pos = V.vclone(this.pos)
			cfx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(cfx)
		end

		U.animation_start(this, this.siphon_animations[1], nil, store.tick_ts, false)
		y_aura_fade_out()

		if SU.y_enemy_wait(store, this, math.max(0, this.siphon_shoot_time - (this.aura_fade_time or 0))) then
			return
		end

		U.animation_start(this, this.siphon_animations[2], nil, store.tick_ts, true)

		local bullets = {}

		for i = 1, count do
			do
				local target = targets[i]

				if not store.entities[target.id] or target.health.dead then
				-- block empty
				else
					local co = this.siphon_catch_offset or this.unit.hit_offset
					local to = V.v(this.pos.x + co.x * (this.render.sprites[1].flip_x and -1 or 1), this.pos.y + co.y)
					local d = E:create_entity("damage")

					d.damage_type = DAMAGE_TRUE
					d.value = math.ceil(U.frandom(sp.damage_min, sp.damage_max))
					d.target_id = target.id
					d.source_id = this.id

					local doomed = not target.hero and target.unit and U.predict_damage(target, d) >= target.health.hp
					local from = V.v(target.pos.x, target.pos.y + (target.unit and target.unit.hit_offset and target.unit.hit_offset.y or 0))

					if this.siphon_flash_fx then
						local sfx = E:create_entity(this.siphon_flash_fx)

						sfx.pos = V.vclone(from)
						sfx.render.sprites[1].ts = store.tick_ts
						sfx.render.sprites[1].r = V.angleTo(to.x - from.x, to.y - from.y)

						simulation:queue_insert_entity(sfx)
					end

					if SU.y_enemy_wait(store, this, this.siphon_flash_soul_time or 0) then
						return
					end

					if not store.entities[target.id] or target.health.dead then
					-- block empty
					else
						from = V.v(target.pos.x, target.pos.y + (target.unit and target.unit.hit_offset and target.unit.hit_offset.y or 0))

						local speed = V.dist(from.x, from.y, to.x, to.y) / sp.soul_time
						local bullet = E:create_entity(this.siphon_bullet_t)

						bullet.pos = V.vclone(from)
						bullet.bullet.from = V.vclone(from)
						bullet.bullet.to = to
						bullet.bullet.source_id = this.id
						bullet.bullet.min_speed = speed
						bullet.bullet.max_speed = speed

						simulation:queue_insert_entity(bullet)
						table.insert(bullets, bullet)

						if doomed then
							if SU.y_enemy_wait(store, this, this.siphon_soul_disintegrate_time or 0) then
								return
							end

							if not store.entities[target.id] or target.health.dead then
								goto label_1582_0
							end

							d.damage_type = bor(DAMAGE_TRUE, DAMAGE_EAT)
							target.unit.hide_during_death = true
							target.unit.show_blood_pool = false

							local dis_fx = E:create_entity(this.siphon_disintegrate_fx)

							dis_fx.pos = V.vclone(target.pos)
							dis_fx.render.sprites[1].ts = store.tick_ts

							simulation:queue_insert_entity(dis_fx)

							if SU.y_enemy_wait(store, this, this.siphon_disintegrate_kill_time or 0) then
								return
							end

							if not store.entities[target.id] or target.health.dead then
								goto label_1582_0
							end
						end

						queue_damage(store, d)

						if i < count and sp.stagger and sp.stagger > 0 and SU.y_enemy_wait(store, this, sp.stagger) then
							return
						end
					end
				end
			end

			::label_1582_0::
		end

		SU.y_enemy_wait(store, this, sp.soul_time + fts(3))

		for _, blt in ipairs(bullets) do
			if store.entities[blt.id] then
				if this.siphon_arrive_fx then
					local afx = E:create_entity(this.siphon_arrive_fx)

					afx.pos = V.vclone(blt.pos)
					afx.render.sprites[1].ts = store.tick_ts

					simulation:queue_insert_entity(afx)
				end

				if blt.arrive_pump_fx then
					local pfx = E:create_entity(blt.arrive_pump_fx)

					pfx.pos = V.vclone(this.pos)
					pfx.render.sprites[1].ts = store.tick_ts

					simulation:queue_insert_entity(pfx)
				end

				simulation:queue_remove_entity(blt)
			end
		end

		if this.health.dead then
			return
		end

		if this.siphon_heal_fx then
			local hfx = E:create_entity(this.siphon_heal_fx)

			hfx.pos = V.vclone(this.pos)
			hfx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(hfx)
		end

		this.health.hp = km.clamp(0, this.health.hp_max, this.health.hp + count * sp.heal_per_soul)

		local spr = this.render.sprites[1]
		local loop_runs = spr.runs

		while spr.runs == loop_runs and not this.health.dead do
			coroutine.yield()
		end

		if this.health.dead then
			return
		end

		U.y_animation_play(this, this.siphon_animations[3], nil, store.tick_ts, 1)
		aura_fade_in_start()

		skill_ts = store.tick_ts
	end

	local function y_on_death()
		this._death_started = true

		if this._wave_real_started then
			W:stop_manual_wave(this.wave_real)
		end

		pcall(signal.emit, "boss_fight_end")

		store.kill_tunnel_releases = true

		LU.kill_all_enemies(store, true)

		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = 1
		shake.aura.duration = 2
		shake.aura.freq_factor = 3

		simulation:queue_insert_entity(shake)
		signal.emit("boss-killed", this)

		local function cam_out()
			local c = this.death_cam_out

			if not c then
				return
			end

			signal.emit("pan-zoom-camera", c.time, {
				x = c.pos.x,
				y = c.pos.y
			}, c.zoom)
		end

		signal.emit("hide-gui")

		store.ephemeral.stage_218_final_cinematic = true

		signal.emit("start-cinematic")

		if this.death_cam_in then
			signal.emit("pan-zoom-camera", this.death_cam_in.time, {
				x = this.pos.x,
				y = this.pos.y
			}, this.death_cam_in.zoom)
		end

		U.animation_start(this, "idle", nil, store.tick_ts, true, nil, true)
		y_aura_fade_out()
		U.y_wait(store, math.max(0, this.death_cam_in.time - (this.aura_fade_time or 0)))
		S:queue(this.death_sound)
		U.y_animation_play(this, this.death_animations[1], nil, store.tick_ts, 1)
		U.animation_start(this, this.death_animations[2], nil, store.tick_ts, true, nil, true)

		this._death_loop_ts = store.tick_ts

		if this.death_loop_shockwave_fx then
			local off = this.death_loop_soul_offset
			local swfx = E:create_entity(this.death_loop_shockwave_fx)

			swfx.pos = V.v(this.pos.x + off.x, this.pos.y + off.y)
			swfx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(swfx)
		end

		cam_out()

		if this.death_loop_shake then
			local shake = E:create_entity("aura_screen_shake")

			shake.aura.amplitude = this.death_loop_shake.amplitude
			shake.aura.duration = this.death_loop_shake.duration
			shake.aura.freq_factor = this.death_loop_shake.freq_factor

			simulation:queue_insert_entity(shake)
		end

		local sd = this.death_loop_soul_delay
		local ramp_time = this.death_loop_time * (1 - this.death_loop_soul_delay_tail_ptg)
		local soul_ts = store.tick_ts
		local next_delay = sd[1]
		local end_shake_done = false

		while store.tick_ts - this._death_loop_ts < this.death_loop_time do
			if not end_shake_done and store.tick_ts - this._death_loop_ts >= this.death_loop_time - this.death_end_shake_lead then
				end_shake_done = true

				local shake = E:create_entity("aura_screen_shake")

				shake.aura.amplitude = this.death_end_shake.amplitude
				shake.aura.duration = this.death_end_shake.duration
				shake.aura.freq_factor = this.death_end_shake.freq_factor

				simulation:queue_insert_entity(shake)
			end

			if next_delay <= store.tick_ts - soul_ts then
				soul_ts = store.tick_ts

				local k = ramp_time > 0 and math.min(1, (soul_ts - this._death_loop_ts) / ramp_time) or 1

				next_delay = sd[1] + (sd[2] - sd[1]) * k

				local off = this.death_loop_soul_offset
				local from = V.v(this.pos.x + off.x, this.pos.y + off.y)
				local vc = store.visible_coords
				local to = V.v(vc and U.frandom(vc.left, vc.right) or from.x, (vc and vc.top or REF_H) + 100)
				local blt = E:create_entity(this.death_loop_soul_t)

				blt.pos = V.vclone(from)
				blt.bullet.from = V.vclone(from)
				blt.bullet.to = to
				blt.bullet.source_id = this.id

				local speed = V.dist(from.x, from.y, to.x, to.y) / this.death_loop_soul_time

				blt.bullet.min_speed = speed
				blt.bullet.max_speed = speed

				simulation:queue_insert_entity(blt)
			end

			coroutine.yield()
		end

		if this.death_end_flash_fx then
			local flash = E:create_entity(this.death_end_flash_fx)

			flash.tween.ts = store.tick_ts

			simulation:queue_insert_entity(flash)
		end

		U.y_animation_play(this, this.death_animations[3], nil, store.tick_ts, 1)
		LU.kill_all_enemies(store, true)
		signal.emit("end-cinematic")

		store.ephemeral.stage_218_final_cinematic = nil
		this._death_finished = true
		this.unit.death_animation = nil

		SU.y_enemy_death(store, this)
	end

	local ro = this.real_overrides or {}

	if ro.hp_max then
		this.health.hp_max = SU.get_difficulty_field_value(store, ro.hp_max)
	end

	this.health.hp = km.clamp(0, this.health.hp_max, this._inherited_hp or this.health.hp_max)

	if ro.speed then
		U.update_max_speed(this, ro.speed)
	end

	if ro.basic_attack then
		if ro.basic_attack.cooldown then
			this.melee.cooldown = ro.basic_attack.cooldown
		end

		for _, a in ipairs(this.melee.attacks) do
			a.cooldown = ro.basic_attack.cooldown or a.cooldown
			a.damage_min = ro.basic_attack.damage_min or a.damage_min
			a.damage_max = ro.basic_attack.damage_max or a.damage_max
			a.damage_radius = ro.basic_attack.damage_radius or a.damage_radius
		end
	end

	if ro.gem_blast then
		for k, v in pairs(ro.gem_blast) do
			this.gem_blast[k] = v
		end
	end

	if ro.disable_towers then
		for k, v in pairs(ro.disable_towers) do
			this.disable[k] = v
		end
	end

	if not U.is_seen(store, "enemy_stage_218_veznan") then
		signal.emit("wave-notification", "icon", "enemy_stage_218_veznan")
		U.mark_seen(store, "enemy_stage_218_veznan")
	end

	W:stop_manual_wave(this.wave_illusions)

	if not S:sound_is_playing("MusicBossFight_218") then
		S:stop_group("MUSIC")
		S:queue("MusicBossFight_218")
	end

	function this.health.on_damage(e, st, d)
		if e.health.dead then
			return false
		end

		return U.predict_damage(e, d) < e.health.hp
	end

	local shared = this.shared

	local function reveal_ready()
		return not shared or (shared.reveals_done or 0) >= 2
	end

	while not reveal_ready() do
		if this.health.dead then
			y_on_death()

			return
		end

		if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, reveal_ready, reveal_ready) then
		-- block empty
		else
			coroutine.yield()
		end
	end

	local rv = this.reveal

	for i = #this.enemy.blockers, 1, -1 do
		local blocker = store.entities[this.enemy.blockers[i]]
		if blocker then
			U.unblock_target(store, blocker)
		end
		if this.enemy.blockers[i] then
			this.enemy.blockers[i] = nil
		end
	end

	U.bans_add(this.vis, F_ALL)
	this.health.ignore_damage = true

	if this.center_reveal then
		signal.emit("hide-gui")
		signal.emit("start-cinematic")

		store.ephemeral.disable_live_costs = true

		local tc = this.death_teleport_cam
		local cam_ts = store.tick_ts

		if tc then
			signal.emit("pan-zoom-camera", tc.time, {
				x = this.center_reveal_pos.x,
				y = this.center_reveal_pos.y
			}, tc.zoom)
		end

		U.animation_start(this, "idle", nil, store.tick_ts, true, nil, true)

		if this.health_bar then
			this.health_bar.hidden = true
		end

		local ray_ts = store.tick_ts

		S:queue(this.center_reveal_sound)

		if this.center_reveal_fx then
			local tfx = E:create_entity(this.center_reveal_fx)

			tfx.pos = V.vclone(this.pos)
			tfx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(tfx)
		end

		y_aura_fade_out()
		U.y_wait(store, math.max(0, this.center_reveal_show_time - (store.tick_ts - ray_ts)))
		U.sprites_hide(this)

		this.pos.x, this.pos.y = this.center_reveal_pos.x, this.center_reveal_pos.y

		if tc then
			U.y_wait(store, math.max(0, tc.time - (store.tick_ts - cam_ts)))
		end

		S:queue(this.center_reveal_sound)

		if this.center_reveal_fx then
			local tfx = E:create_entity(this.center_reveal_fx)

			tfx.pos = V.vclone(this.pos)
			tfx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(tfx)
		end

		U.y_wait(store, this.center_reveal_show_time)
		U.sprites_show(this)
	end

	U.animation_start(this, "idle", nil, store.tick_ts, true, nil, true)
	SU.y_enemy_wait(store, this, rv.taunt_pre_delay)

	local bo = this.reveal_taunt_balloon_offset

	shoutbox.show(store, {
		text_key = this.reveal_taunt_balloon,
		pos = V.v(this.pos.x + bo.x, this.pos.y + bo.y),
		style = "purple",
		tail = "bottom"
	})
	U.y_animation_play(this, this.reveal_taunt_animation, nil, store.tick_ts, 1)
	U.animation_start(this, "idle", nil, store.tick_ts, true, nil, true)
	SU.y_enemy_wait(store, this, rv.taunt_post_delay)
	S:queue(this.reveal_in_sound)
	U.y_animation_play(this, this.reveal_animations[1], nil, store.tick_ts, 1)
	U.animation_start(this, this.reveal_animations[2], nil, store.tick_ts, true)

	local loop_start = store.tick_ts

	if this.center_reveal then
		if this.center_reveal_shockwave_fx then
			local swfx = E:create_entity(this.center_reveal_shockwave_fx)

			swfx.pos = V.vclone(this.pos)
			swfx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(swfx)
		end

		LU.kill_all_enemies(store, false)

		for _, e in pairs(store.entities) do
			if e.soldier and e.health and not e.health.dead and e.vis and band(e.vis.flags, F_ENEMY) == 0 and band(e.vis.bans, F_INSTAKILL) == 0 then
				if e.hero then
					local d = E:create_entity("damage")

					d.damage_type = DAMAGE_TRUE
					d.value = math.ceil(U.frandom(rv.hero_damage_min, rv.hero_damage_max))
					d.target_id = e.id
					d.source_id = this.id

					queue_damage(store, d)

					local s = E:create_entity(this.reveal_hero_stun_mod)

					s.modifier.target_id = e.id
					s.modifier.source_id = this.id

					simulation:queue_insert_entity(s)
				else
					local d = E:create_entity("damage")

					d.damage_type = DAMAGE_INSTAKILL
					d.target_id = e.id
					d.source_id = this.id

					queue_damage(store, d)
				end
			end
		end
	end

	local cfx = E:create_entity(this.reveal_cast_decal)

	cfx.pos = V.vclone(this.pos)
	cfx.render.sprites[1].ts = store.tick_ts

	simulation:queue_insert_entity(cfx)

	local ok, err = pcall(signal.emit, "boss_fight_start_tweened", this, 0.3)

	if not ok then
		log.error("enemy_stage_218_veznan: boss_fight_start_tweened fallo (widget destruido tras restart?): %s", err)
	end

	local co = this.reveal_catch_offset or this.unit.hit_offset
	local to = V.v(this.pos.x + co.x * (this.render.sprites[1].flip_x and -1 or 1), this.pos.y + co.y)
	local stagger = (rv.loop_time - rv.soul_time) / math.max(1, rv.soul_count - 1)
	local heal_chunk = this.reveal_full_heal and (this.health.hp_max - this.health.hp) / rv.soul_count or 0

	for i = 1, rv.soul_count do
		local from = V.v(this.pos.x + U.frandom(-rv.soul_offset_x, rv.soul_offset_x), this.pos.y + U.frandom(rv.soul_offset_y[1], rv.soul_offset_y[2]))
		local speed = V.dist(from.x, from.y, to.x, to.y) / rv.soul_time
		local bullet = E:create_entity(this.reveal_bullet_t)

		bullet.pos = V.vclone(from)
		bullet.bullet.from = V.vclone(from)
		bullet.bullet.to = V.vclone(to)
		bullet.bullet.source_id = this.id
		bullet.bullet.min_speed = speed
		bullet.bullet.max_speed = speed
		bullet.tween.ts = store.tick_ts
		bullet.reveal_heal = heal_chunk

		simulation:queue_insert_entity(bullet)

		if i < rv.soul_count then
			SU.y_enemy_wait(store, this, stagger)
		end
	end

	SU.y_enemy_wait(store, this, rv.loop_time - (store.tick_ts - loop_start))

	if this.reveal_full_heal then
		this.health.hp = this.health.hp_max
	end

	U.y_animation_play(this, this.reveal_animations[3], nil, store.tick_ts, 1)

	if this.center_reveal then
		signal.emit("show-gui")
		signal.emit("end-cinematic")

		store.ephemeral.disable_live_costs = nil

		aura_fade_in_start()
	end

	this._wave_real_started = true

	W:start_manual_wave(this.wave_real)

	U.bans_remove(this.vis, F_ALL)
	this.health.ignore_damage = false
	this.health.on_damage = nil
	gem_ts = store.tick_ts
	disable_ts = store.tick_ts

	if this.melee_engage then
		this._melee_window = false
		this._melee_engage_ts = store.tick_ts

		set_block_bans(true)
	end

	this._ray_next_ts = store.tick_ts + U.frandom(1, 2)

	if this.center_reveal then
		local n = P:nearest_nodes(this.pos.x, this.pos.y, {this.center_reveal_path})[1]

		if n then
			this.nav_path.pi, this.nav_path.spi, this.nav_path.ni = n[1], n[2], n[3]
		else
			log.error("enemy_stage_218_veznan: sin nodos del path %s cerca del centro, sigue con el heredado", this.center_reveal_path)
		end
	end

	siphon_ts = store.tick_ts

	while true do
		while this.cinematic do
			coroutine.yield()
		end

		if this.health.dead then
			y_on_death()

			return
		end

		if trigger_skill then
			local skill = trigger_skill

			trigger_skill = nil

			if skill == "gem_blast" then
				y_cast_gem_blast()
			elseif skill == "disable" then
				y_cast_disable()
			elseif skill == "siphon" then
				y_cast_siphon()
			end
		end

		if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, can_cast, can_cast) then
		-- block empty
		else
			coroutine.yield()
		end
	end
end

-- =====================================================================
-- KR6 stage 21 Kingpin scripts
-- =====================================================================
local function stage_221_y_animation_play_sounds(this, store, name, sounds)
	local start_ts = store.tick_ts

	U.animation_start(this, name, nil, start_ts, false, nil, true)

	local i = 1

	repeat
		while sounds[i] and store.tick_ts - start_ts >= sounds[i][1] do
			S:queue(sounds[i][2])
			i = i + 1
		end
		coroutine.yield()
	until U.animation_finished(this)
end

scripts.enemy_boss_bandit = {}

function scripts.enemy_boss_bandit.get_info(this)
	local info = scripts.enemy_basic.get_info(this)

	if not info.damage_min then
		local spawn = E:get_template("enemy_boss_bandit_spawn")
		local si = spawn and scripts.enemy_basic.get_info(spawn)

		if si then
			info.damage_min, info.damage_max, info.damage_type = si.damage_min, si.damage_max, si.damage_type
		end
	end

	return info
end

function scripts.enemy_boss_bandit.update(this, store, script)

	local ab = this.timed_attacks.list[1]
	local buff_check_ts = store.tick_ts
	local trigger_buff = false

	local function can_buff(store, this)
		if trigger_buff then
			return true
		end

		if store.tick_ts - buff_check_ts < 0.25 then
			return false
		end

		if store.tick_ts - ab.ts < ab.cooldown then
			return false
		end

		local nodes_to_end = P:get_end_node(this.nav_path.pi) - this.nav_path.ni

		if nodes_to_end < ab.safe_nodes then
			return false
		end

		buff_check_ts = store.tick_ts

		local targets = U.find_enemies_in_range_filter_on(this.pos, ab.range, 0, F_FRIEND, function(v)
			return v.id ~= this.id
		end)

		trigger_buff = targets and #targets >= ab.min_targets

		return trigger_buff
	end

	local as = this.timed_attacks.list[2]

	as.ts = store.tick_ts

	local trigger_spawn = false

	local function can_spawn(store, this)
		if trigger_spawn then
			return true
		end

		if store.tick_ts - as.ts < as.cooldown then
			return false
		end

		local nodes_to_end = P:get_end_node(this.nav_path.pi) - this.nav_path.ni

		trigger_spawn = nodes_to_end > as.safe_nodes

		return trigger_spawn
	end

	local function bomb_due(this)
		return this.bomb and this.nav_path.ni >= this.bomb.ni
	end

	local function walk_break_fn(store, this)
		return bomb_due(this) or can_buff(store, this) or can_spawn(store, this)
	end

	local function explode_tent(bb)
		S:queue(E:get_template("decal_stage_221_kingpin_bomb").hit_sound)

		local fx = E:create_entity("fx_stage_221_destroy_camp")

		fx.pos = V.vclone(bb.to)
		fx.on_cover = bb.on_hit

		simulation:queue_insert_entity(fx)
	end

	local cart = this.render.sprites[2]

	local function cart_idle()
		cart.animated = true
		cart.name = "idle"
		cart.loop = true
		cart.ts = store.tick_ts
	end

	local function cart_resume()
		cart.animated = true
		cart.name = "walk"
		cart.ts = this.render.sprites[1].ts
	end

	local function y_walk_to(p)
		U.set_destination(this, p)

		local an, af = U.animation_name_facing_point(this, "walk", this.motion.dest)

		U.animation_start(this, an, af, store.tick_ts, true)

		while not U.walk(this, store.tick_length) do
			coroutine.yield()
		end
	end

	local function y_cart_walk_step()
		local next = P:next_entity_node(this, store.tick_length)

		if not next then
			coroutine.yield()

			return false
		end

		U.set_destination(this, next)

		local _, af = U.animation_name_facing_point(this, "walk", this.motion.dest, 1, nil, true)

		this.render.sprites[1].flip_x = af

		U.animation_start(this, "walk", af, store.tick_ts, true, 2)
		U.walk(this, store.tick_length)
		coroutine.yield()

		this.motion.speed.x, this.motion.speed.y = 0, 0

		return true
	end

	local it = this.intro

	if it then
		local kingpin = this.render.sprites[1]
		local speed = this.motion.max_speed

		kingpin.hidden = true
		this.health_bar.hidden = true
		this.ui.can_click = false
		U.bans_add(this.vis, F_ALL)
		U.update_max_speed(this, this.intro_speed)
		kingpin.fps = FPS * this.intro_speed / speed
		cart.fps = kingpin.fps

		S:queue(this.intro_sound)

		for i = 1, it.land_idx do
			y_walk_to(it.points[i])
		end

		if it.throne and not it.throne.delayed_play.finished then
			cart_idle()

			while not it.throne.delayed_play.finished do
				coroutine.yield()
			end

		end

		kingpin.hidden = false
		kingpin.fps, cart.fps = nil, nil
		U.update_max_speed(this, speed)

		stage_221_y_animation_play_sounds(this, store, "in_boss", this.intro_in_boss_sounds)
		cart_resume()

		this.health_bar.hidden = false
		this.ui.can_click = true
		U.bans_remove(this.vis, F_ALL)
		this.bomb = it.bomb
		it.done = true
		this.intro = nil
	end

	local march = E:create_entity("aura_boss_bandit_march")

	march.aura.source_id = this.id
	march.pos = V.vclone(this.pos)

	simulation:queue_insert_entity(march)

	::label_1792_0::

	while true do
		if this.health.dead then
			if this.bomb then
				explode_tent(this.bomb)

				this.bomb = nil
			end

			this.render.sprites[1].hidden = true
			cart.animated = true

			local shake = E:create_entity("aura_screen_shake")

			shake.aura.amplitude = this.death_screenshake_amplitude
			shake.aura.duration = this.death_screenshake_duration
			shake.aura.freq_factor = this.death_screenshake_freq_factor

			simulation:queue_insert_entity(shake)
			S:queue(this.death_sound)
			U.y_animation_play(this, "defeat_in", nil, store.tick_ts, 1, 2)
			U.y_animation_play(this, "defeat_loop", nil, store.tick_ts, 1, 2)
			U.animation_start(this, "defeat_out", nil, store.tick_ts, false, 2)
			U.y_wait(store, this.death_spawn_time)

			local fx = E:create_entity(this.death_spawn_fx)

			fx.pos = V.vclone(this.pos)
			fx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(fx)

			local fx_ts = store.tick_ts

			this.health.last_damage_types = band(this.health.last_damage_types, bnot(bor(DAMAGE_NO_SPAWNS, DAMAGE_EAT)))
			this.unit.hide_during_death = nil

			-- 显式生成二阶段，避免依赖 death_spawns 的通用门控
			if this.death_spawns and this.death_spawns.name then
				local s = E:create_entity(this.death_spawns.name)

				s.pos:copy(this.pos)
				s.nav_path.pi = this.nav_path.pi
				s.nav_path.spi = this.nav_path.spi
				s.nav_path.ni = this.nav_path.ni

				if this.death_spawns.spawn_animation and s.render then
					s.render.sprites[1].name = this.death_spawns.spawn_animation
				end

				if s.render and this.render then
					s.render.sprites[1].flip_x = this.render.sprites[1].flip_x
				end

				simulation:queue_insert_entity(s)
			end

			this.death_spawns = nil

			SU.y_enemy_death(store, this)

			local tw = this.tween and this.tween.props[2]

			if tw then
				local t0 = math.max(0, this.death_cart_hide_time - (this.tween.ts - fx_ts))

				tw.keys = {{0, 255}, {t0, 255}, {t0 + this.death_cart_fade_duration, 0}}
			else
				local left = this.death_cart_hide_time - (store.tick_ts - fx_ts)

				if left > 0 then
					U.y_wait(store, left)
				end

				this.render.sprites[2].hidden = true
			end

			return
		end

		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		else
			if bomb_due(this) then
				local bb = this.bomb

				this.bomb = nil

				local kingpin = this.render.sprites[1]

				cart_idle()
				U.animation_start(this, "bomb", nil, store.tick_ts, false, 1)
				S:queue(this.bomb_throw_sound)

				if SU.y_enemy_wait(store, this, this.intro_bomb_release_time) then
					explode_tent(bb)

					goto label_1792_0
				end

				local sx = kingpin.flip_x and -1 or 1
				local bomb = E:create_entity("decal_stage_221_kingpin_bomb")

				bomb.from = V.v(this.pos.x + sx * this.intro_bomb_offset.x, this.pos.y + this.intro_bomb_offset.y)
				bomb.to = V.vclone(bb.to)
				bomb.on_hit = bb.on_hit
				bomb.pos = V.vclone(bomb.from)

				simulation:queue_insert_entity(bomb)

				if SU.y_enemy_animation_wait(this) then
					goto label_1792_0
				end

				cart_resume()
			end

			if trigger_buff then
				cart_idle()
				U.animation_start(this, ab.animation, nil, store.tick_ts, false, 1)

				if SU.y_enemy_wait(store, this, ab.sound_time) then
					goto label_1792_0
				end

				S:queue(ab.sound)

				if SU.y_enemy_wait(store, this, ab.cast_time - ab.sound_time) then
					goto label_1792_0
				end

				ab.ts = store.tick_ts

				local aura = E:create_entity(ab.aura)

				aura.aura.source_id = this.id
				aura.pos = V.vclone(this.pos)
				aura.aura.ts = store.tick_ts

				simulation:queue_insert_entity(aura)

				trigger_buff = false

				if SU.y_enemy_wait(store, this, ab.kiss_time - ab.cast_time) then
					goto label_1792_0
				end

				S:queue(ab.kiss_sound)

				if SU.y_enemy_animation_wait(this) then
					goto label_1792_0
				end

				cart_resume()
			end

			if trigger_spawn then
				local kingpin = this.render.sprites[1]
				local start_ts = store.tick_ts
				local spawned = false

				U.animation_start(this, "summon_redshadow", nil, start_ts, false, 1)

				while not U.animation_finished(this, 1) do
					if this.health.dead or this.unit.is_stunned then
						goto label_1792_0
					end

					if not spawned and store.tick_ts - start_ts >= as.cast_time then
						spawned = true
						as.ts = store.tick_ts
						trigger_spawn = false

						local pi, ni_spawn = this.nav_path.pi, this.nav_path.ni - as.nodes_back
						local front, back = 2, 3

						if P:node_pos(pi, 3, ni_spawn).y < P:node_pos(pi, 2, ni_spawn).y then
							front, back = 3, 2
						end

						local spawns = as.spawns_qty == 1 and {front} or {front, back}

						for _, spi in ipairs(spawns) do
							local shadow = E:create_entity(as.entity)

							shadow.nav_path.pi = pi
							shadow.nav_path.spi = spi
							shadow.nav_path.ni = ni_spawn
							shadow.pos = P:node_pos(pi, spi, ni_spawn)
							shadow.enemy.gold = 0

							simulation:queue_insert_entity(shadow)

							local fx = E:create_entity(as.spawn_fx)

							fx.pos = V.vclone(shadow.pos)
							fx.render.sprites[1].ts = store.tick_ts

							simulation:queue_insert_entity(fx)
						end

					end

					y_cart_walk_step()
				end

				U.animation_start(this, "walk", kingpin.flip_x, cart.ts, true, 1, true)
			end

			if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, walk_break_fn) then
			-- block empty
			else
				coroutine.yield()
			end
		end
	end
end

scripts.aura_boss_bandit_buff = {}

function scripts.aura_boss_bandit_buff.insert(this, store, script)
	this.pos = V.vclone(store.entities[this.aura.source_id].pos)

	return scripts.aura_apply_mod.insert(this, store, script)
end

scripts.mod_boss_bandit_buff_floor_fx = {}

function scripts.mod_boss_bandit_buff_floor_fx.update(this, store, script)
	local m = this.modifier

	m.ts = store.tick_ts

	local target = store.entities[m.target_id]

	if not target or not target.pos then
		simulation:queue_remove_entity(this)

		return
	end

	this.pos = target.pos

	local sprites = this.render.sprites

	U.animation_start(this, "run", nil, store.tick_ts, true)

	while true do
		target = store.entities[m.target_id]

		local elapsed = store.tick_ts - m.ts

		if not target or target.health and target.health.dead or m.duration >= 0 and elapsed > m.duration or m.last_node and target.nav_path and target.nav_path.ni > m.last_node then
			break
		end

		this.pos = target.pos

		if m.duration >= 0 then
			local remaining = m.duration - elapsed

			if remaining < this.fade_out then
				local alpha = math.floor(255 * km.clamp(0, 1, remaining / this.fade_out))

				for _, s in ipairs(sprites) do
					s.alpha = alpha
				end
			end
		end

		coroutine.yield()
	end

	simulation:queue_remove_entity(this)
end

scripts.aura_boss_bandit_march = {}

function scripts.aura_boss_bandit_march.update(this, store, script)
	local last_hit_ts = store.tick_ts - this.aura.cycle_time

	while true do
		local source = store.entities[this.aura.source_id]

		if not source or source.health and source.health.dead then
			simulation:queue_remove_entity(this)

			return
		end

		this.pos = source.pos

		if store.tick_ts - last_hit_ts >= this.aura.cycle_time then
			last_hit_ts = store.tick_ts

			local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, this.aura.radius, F_AREA, F_FLYING)

			if targets then
				for _, target in ipairs(targets) do
					if target.health and not target.health.dead then
						local d = E:create_entity("damage")

						d.damage_type = bor(DAMAGE_INSTAKILL, DAMAGE_NO_SPAWNS)
						d.source_id = this.aura.source_id
						d.target_id = target.id

						store.damage_queue[#store.damage_queue + 1] = d
					end
				end
			end
		end

		coroutine.yield()
	end
end

scripts.enemy_boss_bandit_spawn = {}

function scripts.enemy_boss_bandit_spawn.update(this, store, script)
	local ja = this.timed_attacks.list[2]

	local function jump_shake()
		local shake = E:create_entity("aura_screen_shake")

		shake.aura.amplitude = ja.shake_amplitude
		shake.aura.duration = ja.shake_duration
		shake.aura.freq_factor = 3

		simulation:queue_insert_entity(shake)
	end

	jump_shake()
	S:queue(this.intro_sound)
	U.y_animation_play(this, "in_out", nil, store.tick_ts, 1)

	local ab = this.timed_attacks.list[1]
	local buff_check_ts = store.tick_ts
	local trigger_buff = false

	local function can_buff(store, this)
		if trigger_buff then
			return true
		end

		if store.tick_ts - buff_check_ts < 0.25 then
			return false
		end

		if store.tick_ts - ab.ts < ab.cooldown then
			return false
		end

		local nodes_to_end = P:get_end_node(this.nav_path.pi) - this.nav_path.ni

		if nodes_to_end < ab.safe_nodes then
			return false
		end

		buff_check_ts = store.tick_ts

		local targets = U.find_enemies_in_range_filter_on(this.pos, ab.range, 0, F_FRIEND, function(v)
			return v.id ~= this.id
		end)

		trigger_buff = targets and #targets >= ab.min_targets

		return trigger_buff
	end

	local jump_check_ts = store.tick_ts
	local trigger_jump = false

	local function can_jump(store, this)
		if trigger_jump then
			return true
		end

		if store.tick_ts - jump_check_ts < 0.25 then
			return false
		end

		if store.tick_ts - ja.ts < ja.cooldown then
			return false
		end

		jump_check_ts = store.tick_ts

		local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, ja.range, ja.vis_flags, ja.vis_bans)

		trigger_jump = targets and #targets >= ja.min_targets

		return trigger_jump
	end

	local function walk_break_fn(store, this)
		return can_buff(store, this) or can_jump(store, this)
	end

	::label_1806_0::

	while true do
		if this.health.dead then
			signal.emit("boss-killed", this)
			S:queue(this.death_sound)
			U.y_animation_play(this, "death_in", nil, store.tick_ts, 1)
			U.y_animation_play(this, "death_loop", nil, store.tick_ts, 1)

			this.unit.death_animation = "death_out"

			SU.y_enemy_death(store, this)

			return
		end

		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		else
			if trigger_buff then
				if this.enemy.blockers and #this.enemy.blockers > 0 then
					U.unblock_all(store, this)
				end

				U.animation_start(this, ab.animation, nil, store.tick_ts, false)

				if SU.y_enemy_wait(store, this, ab.sound_time) then
					goto label_1806_0
				end

				S:queue(ab.sound)

				if SU.y_enemy_wait(store, this, ab.cast_time - ab.sound_time) then
					goto label_1806_0
				end

				ab.ts = store.tick_ts

				local aura = E:create_entity(ab.aura)

				aura.aura.source_id = this.id
				aura.pos = V.vclone(this.pos)
				aura.aura.ts = store.tick_ts

				simulation:queue_insert_entity(aura)

				trigger_buff = false

				if SU.y_enemy_wait(store, this, ab.kiss_time - ab.cast_time) then
					goto label_1806_0
				end

				S:queue(ab.kiss_sound)

				if SU.y_enemy_animation_wait(this) then
					goto label_1806_0
				end
			end

			if trigger_jump then
				if this.enemy.blockers and #this.enemy.blockers > 0 then
					U.unblock_all(store, this)
				end

				U.animation_start(this, ja.animation, nil, store.tick_ts, false)
				U.y_wait(store, ja.hit_time)

				ja.ts = store.tick_ts
				trigger_jump = false

				for _, fx_name in ipairs({ja.hit_fx, ja.hit_decal}) do
					local fx = E:create_entity(fx_name)

					fx.pos = V.vclone(this.pos)
					fx.render.sprites[1].ts = store.tick_ts

					simulation:queue_insert_entity(fx)
				end

				jump_shake()
				S:queue(ja.sound_hit)

				local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, ja.range, ja.vis_flags, ja.vis_bans)

				for _, e in ipairs(targets or {}) do
					local d = E:create_entity("damage")

					d.source_id = this.id
					d.target_id = e.id
					d.damage_type = ja.damage_type
					d.value = math.ceil(this.unit.damage_factor * math.random(ja.damage_min, ja.damage_max))

					store.damage_queue[#store.damage_queue + 1] = d

					local mod = E:create_entity(ja.mod)

					mod.modifier.target_id = e.id
					mod.modifier.source_id = this.id

					simulation:queue_insert_entity(mod)
				end

				U.y_animation_wait(this)
			end

			if not SU.y_enemy_mixed_walk_melee_ranged(store, this, false, walk_break_fn, walk_break_fn) then
			-- block empty
			else
				coroutine.yield()
			end
		end
	end
end

scripts.enemy_boss_stage_224 = {}

function scripts.enemy_boss_stage_224.update(this, store, script)
	local aw = this.timed_attacks.list[1]
	local ap = this.timed_attacks.list[2]
	local ab = this.timed_attacks.list[3]
	local predator_heal = SU.get_difficulty_field_value(store, ap.heal)
	local np = this.nav_path
	local segments = this.path_segments
	local segment_id = 1
	local brood_check_ts = store.tick_ts
	local trigger_brood = false
	U.bans_add(this.vis, F_ALL)
	this.health_bar.hidden = true
	this.ui.can_click = false

	while this.render.sprites[1].hidden do
		coroutine.yield()
	end
	U.y_animation_play(this, this.landing_animation, true, store.tick_ts, 1)
	U.animation_start(this, "idle", true, store.tick_ts, true)

	while this._hold do
		coroutine.yield()
	end
	U.bans_remove(this.vis, F_ALL)
	this.health_bar.hidden = false
	this.ui.can_click = true
	aw.ts, ap.ts, ab.ts = store.tick_ts, store.tick_ts, store.tick_ts

	local function can_jump()
		local end_node = segments[segment_id].end_node

		return end_node and end_node <= np.ni
	end

	local function can_brood()
		if trigger_brood then
			return true
		end

		if store.tick_ts - brood_check_ts < 0.25 then
			return false
		end

		brood_check_ts = store.tick_ts

		if store.tick_ts - ab.ts < ab.cooldown then
			return false
		end

		trigger_brood = P:nodes_to_goal(np.pi, np.spi, np.ni) >= ab.max_nodes_to_exit

		return trigger_brood
	end

	local function attack_blocker(a)
		if store.tick_ts - a.ts < a.cooldown then
			return nil
		end

		local blocker = store.entities[this.enemy.blockers[1]]

		if not blocker or blocker.health.dead or band(a.vis_flags, blocker.vis.bans) ~= 0 or band(a.vis_bans, blocker.vis.flags) ~= 0 then
			return nil
		end

		return blocker
	end

	local function walk_break_fn()
		return can_jump() or can_brood()
	end

	local function melee_break_fn()
		return can_jump() or attack_blocker(ap) ~= nil or attack_blocker(aw) ~= nil or can_brood()
	end

	local function insert_hit_fx(name, target)
		local fx = E:create_entity(name)
		fx.pos = V.v(target.pos.x + target.unit.hit_offset.x, target.pos.y + target.unit.hit_offset.y)
		fx.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(fx)
	end

	local function y_blocker_attack_hit(a, blocker)
		if not SU.y_wait_for_blocker(store, this, blocker) then
			return nil
		end
		a.ts = store.tick_ts

		local an, af = U.animation_name_facing_point(this, a.animation, blocker.pos)
		U.animation_start(this, an, af, store.tick_ts, false)
		S:queue(a.sound, a.sound_args)

		if SU.y_enemy_wait(store, this, a.hit_time) then
			return nil
		end

		return af, true
	end

	::next_action::

	while true do
		if this.health.dead then
			signal.emit("boss-killed", this)
			SU.y_enemy_death(store, this)

			return
		end

		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		elseif can_jump() then
			U.unblock_all(store, this)
			SU.remove_modifiers(store, this)
			U.bans_add(this.vis, F_ALL)
			this.health.ignore_damage = true
			this.health_bar.hidden = true
			this.ui.can_click = false
			this.ui.can_hover = false

			S:queue(this.sound_jump_out)
			U.y_animation_play(this, this.jump_out_animation, true, store.tick_ts, 1)
			this.render.sprites[1].hidden = true
			U.y_wait(store, this.jump_hidden_time)

			segment_id = segment_id + 1

			local seg = segments[segment_id]
			local dest = P:node_pos(seg.path, 1, seg.start_node)
			this.pos.x, this.pos.y = dest.x, dest.y
			np.pi, np.spi, np.ni = seg.path, 1, seg.start_node

			local next_pos = P:node_pos(np.pi, np.spi, np.ni + 1)
			U.set_destination(this, next_pos)
			U.set_heading(this, next_pos)
			this.render.sprites[1].hidden = false

			local an, af = U.animation_name_facing_point(this, this.jump_in_animation, next_pos)

			S:queue(this.sound_jump_in)
			U.y_animation_play(this, an, af, store.tick_ts, 1)
			U.bans_remove(this.vis, F_ALL)
			this.health.ignore_damage = false
			this.health_bar.hidden = false
			this.ui.can_click = true
			this.ui.can_hover = true
		else
			local predator_target = attack_blocker(ap)

			if predator_target then
				local af, hit = y_blocker_attack_hit(ap, predator_target)
				if hit then
					local hit_pos = V.v(this.pos.x + (af and -1 or 1) * ap.hit_offset.x, this.pos.y + ap.hit_offset.y)
					local targets = U.find_soldiers_in_range(store.soldiers, hit_pos, 0, ap.damage_radius, ap.vis_flags, ap.vis_bans)
					local hits = {}
					for i, target in ipairs(targets or {}) do
						local damage = E.assign_damage(ap.damage_type, 0, this.id, target.id)
						store.damage_queue[#store.damage_queue + 1] = damage
						hits[i] = damage
					end
					coroutine.yield()
					for i, damage in ipairs(hits) do
						if band(damage.damage_result, DR_KILL) ~= 0 then
							insert_hit_fx(ap.hit_fx, targets[i])
							local mod = E:create_entity(ap.self_mod)
							mod.modifier.target_id = this.id
							mod.modifier.source_id = this.id
							mod.hps.heal_min, mod.hps.heal_max = predator_heal, predator_heal
							simulation:queue_insert_entity(mod)
						end
					end
					SU.y_enemy_animation_wait(this)
				end
			else
				local whiplash_target = attack_blocker(aw)

				if whiplash_target then
					local _, hit = y_blocker_attack_hit(aw, whiplash_target)
					if hit and not whiplash_target.health.dead and table.contains(this.enemy.blockers, whiplash_target.id) then
						local target = whiplash_target
						store.damage_queue[#store.damage_queue + 1] = SU.create_attack_damage(aw, target.id, this)
						for _, m in ipairs(aw.mods) do
							local mod = E:create_entity(m)
							mod.modifier.target_id = target.id
							mod.modifier.source_id = this.id
							simulation:queue_insert_entity(mod)
						end

						insert_hit_fx(aw.hit_fx, target)
						SU.y_enemy_animation_wait(this)
					end

					goto next_action
				end

				if trigger_brood then
					trigger_brood = false
					ab.ts = store.tick_ts
					U.animation_start(this, ab.animation, nil, store.tick_ts, false)
					S:queue(ab.sound, ab.sound_args)

					if SU.y_enemy_wait(store, this, ab.cast_time) then
						goto next_action
					end

					local af = this.render.sprites[1].flip_x
					local egg = E:create_entity(ab.entity)
					egg.pos.x, egg.pos.y = this.pos.x + ab.spawn_offset.x * (af and -1 or 1), this.pos.y + ab.spawn_offset.y
					egg.path_id = np.pi
					egg.render.sprites[1].ts = store.tick_ts

					simulation:queue_insert_entity(egg)
					SU.y_enemy_animation_wait(this)

					goto next_action
				end

				if SU.y_enemy_mixed_walk_melee_ranged(store, this, false, walk_break_fn, melee_break_fn) then
					coroutine.yield()
				end
			end
		end
	end
end

scripts.enemy_mega_boss_dragon_kr4_012 = {}

local function dragon_target(store, radius, min_count)
	local group
	for _, soldier in pairs(store.soldiers) do
		local targets = U.find_soldiers_in_range(store.soldiers, soldier.pos, 0, radius, 0, F_FLYING)
		if targets and #targets >= min_count then
			group = targets
			min_count = #targets + 1
		end
	end

	if group then
		local x, y = 0, 0
		for _, soldier in ipairs(group) do
			x, y = x + soldier.pos.x, y + soldier.pos.y
		end
		return v(x / #group, y / #group)
	end
end

function scripts.enemy_mega_boss_dragon_kr4_012.y_fly(this, store, destination, duration)
	S:queue("stage_kr4_012_dragonflight_flight")
	U.animation_start_default(this, "walk", nil, store.tick_ts, true)
	U.y_ease_keys(store, {this.pos, this.pos}, {"x", "y"}, {this.pos.x, this.pos.y}, {destination.x, destination.y}, duration)
end

local function y_dragon_taunt(this, store, set, index)
	U.y_animation_play_once_specific_no_flip(this, "toAxe", store.tick_ts, 2)
	U.animation_start_loop_specific(this, "axeLoop", nil, store.tick_ts, 2)
	SU.y_show_taunt_set(store, this.taunts, set, index, this.pos, nil, true)
	U.y_animation_play_once_specific_no_flip(this, "outAxe", store.tick_ts, 2)
	U.animation_start_loop_specific(this, "idle", nil, store.tick_ts, 2)
end

function scripts.enemy_mega_boss_dragon_kr4_012.y_patrol(this, store, home)
	local taunts = this.taunts
	if not store.restarted then
		signal.emit("hide-gui")
		signal.emit("start-cinematic")
		this.pos.x, this.pos.y = -100, 650
		scripts.enemy_mega_boss_dragon_kr4_012.y_fly(this, store, home, 4)
		S:queue("stage_kr4_012_dragonflight_land_takeoff")
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		for i = 1, taunts.sets.intro.end_idx do
			y_dragon_taunt(this, store, "intro", i)
		end
		signal.emit("show-gui")
		signal.emit("end-cinematic")
	end

	taunts.next_ts = store.tick_ts + math.random(taunts.delay_min, taunts.delay_max)
	local next_ts = store.tick_ts + math.random(20, 25)
	while not store.waves_finished or LU.has_alive_enemies(store) do
		if store.tick_ts >= taunts.next_ts then
			taunts.next_ts = store.tick_ts + math.random(taunts.delay_min, taunts.delay_max)
			y_dragon_taunt(this, store, "battle")
		elseif store.wave_group_number >= 2 and store.tick_ts >= next_ts then
			local target = dragon_target(store, 120, 2)
			if target then
				S:queue("stage_kr4_012_dragonflight_land_takeoff")
				U.y_animation_play_default(this, "toFly", nil, store.tick_ts)
				scripts.enemy_mega_boss_dragon_kr4_012.y_fly(this, store, v(target.x - 135, km.clamp(90, 620, target.y + 60)), 1.25)
				S:queue("barbarians_jokull_breath")
				U.y_animation_play_default(this, "breathIn", nil, store.tick_ts)
				U.animation_start_default(this, "breathLoop", nil, store.tick_ts, true)
				for i = -1, 1 do
					local hit = v(target.x + i * 42 + math.random(-18, 18), target.y + math.random(-20, 20))
					SU.insert_sprite(store, "fx_kr4_012_viking_boss_dragon_breath_floor", hit)
					SU.insert_sprite(store, "fx_kr4_012_viking_boss_dragon_breath_hits", v(hit.x, hit.y + 10))
					for _, soldier in ipairs(U.find_soldiers_in_range(store.soldiers, hit, 0, 80, 0, F_FLYING) or {}) do
						queue_damage(store, E.assign_damage(DAMAGE_PHYSICAL, 90, this.id, soldier.id))
						if math.random() < 0.5 and band(soldier.vis.bans, F_STUN) == 0 then
							local m = E:create_entity("mod_kr4_ice_freeze")
							m.modifier.source_id = this.id
							m.modifier.target_id = soldier.id
							m.modifier.duration = 3
							simulation:queue_insert_entity(m)
							SU.insert_sprite(store, "fx_glacial_wolf_ice", soldier.pos)
						end
					end
					U.y_wait_unconditional(store, 0.45)
				end
				U.y_animation_play_default(this, "breathOut", nil, store.tick_ts)
				scripts.enemy_mega_boss_dragon_kr4_012.y_fly(this, store, home, 1.25)
				S:queue("stage_kr4_012_dragonflight_land_takeoff")
				U.animation_start_default(this, "idle", nil, store.tick_ts, true)
				next_ts = store.tick_ts + math.random(20, 25)
			else
				next_ts = store.tick_ts + 2
			end
		end
		coroutine.yield()
	end
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	for i = 1, taunts.sets.out.end_idx do
		y_dragon_taunt(this, store, "out", i)
	end
end

function scripts.enemy_mega_boss_dragon_kr4_012.on_damage(this, store, damage)
	return damage.source_id and (damage.source_id == this.left_cannon_id or damage.source_id == this.right_cannon_id)
end

function scripts.enemy_mega_boss_dragon_kr4_012.update(this, store)
	while not this.left_cannon_id do
		coroutine.yield()
	end
	local king = this.king
	local hits, suffix = 0, ""
	local shot_ts, breath_ts = store.tick_ts + 4, store.tick_ts + 9
	local summon_ts, taunt_ts = store.tick_ts + 6, store.tick_ts + 15

	local function interrupted()
		return this.health.dead or hits ~= this.hits
	end

	local function y_finish(actor)
		while not interrupted() and not U.animation_finished_default(actor) do
			coroutine.yield()
		end
	end

	while not this.health.dead do
		if hits ~= this.hits then
			hits = this.hits
			suffix = hits >= 4 and "Damage2" or hits >= 2 and "Damage1" or ""
			for _, name in ipairs({"toStunned", "stunned", "toIdle"}) do
				U.animation_start_default(this, name .. suffix, nil, store.tick_ts, false)
				y_finish(this)
				if interrupted() then
					break
				end
			end
		elseif store.tick_ts >= summon_ts then
			S:queue("stage_kr4_012_vikings_horn")
			U.animation_start_default(king, "callWyverns", nil, store.tick_ts, false)
			if not U.y_wait_conditional(store, 1, interrupted) then
				local spawner = E:create_entity("controller_kr4_012_spawns")
				spawner.boss_id = this.id
				spawner.group = hits >= 4 and "wyv0" or "wyv" .. math.random(0, 2)
				simulation:queue_insert_entity(spawner)
			end
			y_finish(king)
			summon_ts = store.tick_ts + math.random(15, 25)
		elseif store.tick_ts >= breath_ts then
			local zone = table.random(this.breath_zones)
			local center = zone.center
			U.animation_start_default(this, "fire" .. suffix, nil, store.tick_ts, false)
			if not U.y_wait_conditional(store, fts(24), interrupted) then
				S:queue("barbarians_jokull_breath")
				local mouth = v(this.pos.x, this.pos.y - 10)
				local dx, dy = center.x - mouth.x, center.y - mouth.y
				local mid = v(mouth.x + dx / 2, mouth.y + dy / 2)
				for i, pos in ipairs({mouth, mid, center}) do
					local fx = SU.insert_sprite(store, "fx_kr4_012_breath_" .. i, pos)
					local sprite = fx.render.sprites[1]
					sprite.r = V.angleTo(dx, dy) + math.pi / 2
					if i == 2 then
						local beam = I:s("mega_boss_dragon_breath_2_0001")
						sprite.scale = v(1, math.sqrt(dx * dx + dy * dy) / (beam.size[1] * beam.ref_scale))
					end
				end
				for _, trail in ipairs(zone) do
					local fog = SU.insert_sprite(store, "decal_kr4_012_fog", v(trail[1], trail[2]))
					fog.dx, fog.dy = trail[3], trail[4]
				end
				if not U.y_wait_conditional(store, fts(8), interrupted) then
					local radius = this.breath_radius
					for _, tower in pairs(store.towers) do
						if not tower.pending_removal and tower.tower.can_be_mod and not tower.tower.blocked and tower.tower.type ~= "build_animation" and U.is_inside_ellipse(tower.pos, center, radius) then
							local m = E:create_entity("mod_kr4_blizzard")
							m.modifier.source_id, m.modifier.target_id = this.id, tower.id
							m.modifier.duration = 3
							m.unblock_delay = 0.33
							simulation:queue_insert_entity(m)
						end
					end
					for _, soldier in ipairs(U.find_soldiers_in_range(store.soldiers, center, 0, radius, F_STUN, F_BOSS) or {}) do
						if math.random() < 0.8 then
							local m = E:create_entity("mod_kr4_ice_freeze")
							m.modifier.source_id, m.modifier.target_id = this.id, soldier.id
							m.modifier.duration = 1
							simulation:queue_insert_entity(m)
							SU.insert_sprite(store, "fx_glacial_wolf_ice", soldier.pos)
						end
					end
				end
			end
			y_finish(this)
			breath_ts = store.tick_ts + (hits >= 2 and 12 or 16)
		elseif store.tick_ts >= shot_ts then
			local center = dragon_target(store, 140, 2)
			if center then
				U.animation_start_default(this, "shoot" .. suffix, nil, store.tick_ts, false)
				if not U.y_wait_conditional(store, fts(21), interrupted) then
					local body = this.render.sprites[1]
					local floats = EXO.exos[body.prefix].floats
					local count = hits >= 4 and 3 or 2
					for i = 1, count do
						local offset = i - (count + 1) / 2
						S:queue("barbarians_jokull_peakshot")
						local frame = body.exo_frame
						local o = frame.base + (frame.count - 3 + (i - 1) % 2) * 10
						local origin = v(this.pos.x + floats[o + 3] * body.scale.x, this.pos.y - floats[o + 4] * body.scale.y)
						local spike = SU.insert_sprite(store, "decal_kr4_012_spike", origin)
						spike.source_id = this.id
						spike.hit = v(center.x + offset * 140, center.y + math.random(-32, 32))
						if U.y_wait_conditional(store, fts(4), interrupted) then
							break
						end
					end
				end
				y_finish(this)
			end
			shot_ts = store.tick_ts + (center and (hits >= 2 and 12 or 15) or 2)
		elseif store.tick_ts >= taunt_ts then
			U.animation_start_default(king, "talks", nil, store.tick_ts, false)
			SU.y_show_taunt_set(store, king.taunts, "battle", nil, king.pos)
			y_finish(king)
			taunt_ts = store.tick_ts + math.random(20, 30)
		else
			coroutine.yield()
			goto continue
		end
		U.animation_start_default(this, "idle" .. suffix, nil, store.tick_ts, true)
		U.animation_start_default(king, "stand", nil, store.tick_ts, true)
		::continue::
	end

	if store.game_gui.shoutbox then
		shoutbox.remove(store.game_gui.shoutbox, false)
	end
	S:queue(this.sound_events.death)
	LU.kill_all_enemies(store, true)
	king.render.sprites[1].z = Z_TOWER_BASES - 2
	U.animation_start_default(king, "death", nil, store.tick_ts, false)
	U.y_animation_play_default(this, "death", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end

scripts.mod_kr4_magnus_shield = {}

function scripts.mod_kr4_magnus_shield.insert(this, store)
	local m = this.modifier
	local target = store.entities[m.target_id]
	if not target or target.health.dead or U.has_modifier(store, target, this.template_name) then
		return false
	end
	m.ts = store.tick_ts
	this.pos = target.pos
	this.render.sprites[1].offset = target.unit.mod_offset
	this.damage_hook = U.insert_on_damage(target, function()
		return false
	end)
	U.bans_add(target.vis, this.shield_bans)
	return true
end

function scripts.mod_kr4_magnus_shield.update(this, store)
	local m = this.modifier
	U.y_animation_play_default(this, "in", nil, store.tick_ts)
	U.animation_start_default(this, "loop", nil, store.tick_ts, true)
	while store.entities[m.target_id] and store.tick_ts - m.ts < m.duration do
		coroutine.yield()
	end
	U.y_animation_play_default(this, "out", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end

function scripts.mod_kr4_magnus_shield.remove(this, store)
	local target = store.entities[this.modifier.target_id]
	if target then
		U.remove_on_damage(target, this.damage_hook)
		U.bans_remove(target.vis, this.shield_bans)
	end
	return true
end

scripts.enemy_lightseeker_kr4_016 = {}

function scripts.enemy_lightseeker_kr4_016.update(this, store)
	local spell, heal = this.courage, this.heal
	local wave_index, heal_index = 1, 1
	local buff_ts, heal_ts = 0, 0

	local function ready()
		local wave = this.reinforcements[wave_index]
		local threshold = heal.thresholds[heal_index]
		return wave and this.nav_path.ni >= wave[1] + 26 or threshold and store.tick_ts >= heal_ts and this.health.hp <= this.health.hp_max * threshold[1] or store.tick_ts >= buff_ts
	end

	while not this.health.dead do
		local wave = this.reinforcements[wave_index]
		local threshold = heal.thresholds[heal_index]
		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		elseif wave and this.nav_path.ni >= wave[1] + 26 then
			local controller = E:create_entity("controller_kr4_016_reinforcements")
			controller.group = wave[2]
			controller.boss_id = this.id
			simulation:queue_insert_entity(controller)
			wave_index = wave_index + 1
		elseif threshold and store.tick_ts >= heal_ts and this.health.hp <= this.health.hp_max * threshold[1] then
			heal_index = heal_index + 1
			heal_ts = store.tick_ts + heal.cooldown
			U.animation_start_default(this, "heal", nil, store.tick_ts, false)
			if not SU.y_enemy_wait(store, this, heal.cast_time) then
				U.heal(this, threshold[2])
				SU.y_enemy_animation_wait(this)
			end
		elseif store.tick_ts >= buff_ts then
			local targets = U.find_enemies_in_range(store, this.pos, 0, spell.range, F_MOD, 0, function(e)
				return e.id ~= this.id and not U.has_modifier(store, e, spell.mod)
			end)
			if targets and #targets >= spell.min_targets then
				buff_ts = store.tick_ts + spell.cooldown
				S:queue(spell.sound)
				U.animation_start_default(this, "buff", nil, store.tick_ts, false)
				if not SU.y_enemy_wait(store, this, spell.cast_time) then
					for i = 1, math.min(#targets, spell.max_targets) do
						local mod = E:create_entity(spell.mod)
						mod.modifier.source_id = this.id
						mod.modifier.target_id = targets[i].id
						simulation:queue_insert_entity(mod)
					end
					if not SU.y_enemy_wait(store, this, 1.4 - spell.cast_time) then
						SU.insert_sprite(store, "decal_kr4_016_courage", this.pos)
						SU.y_enemy_animation_wait(this)
					end
				end
			else
				buff_ts = store.tick_ts + 0.25
			end
		elseif SU.y_enemy_mixed_walk_melee_ranged(store, this, false, ready, ready) then
			coroutine.yield()
		end
	end
	this.health_bar.hidden = true
	U.y_animation_play_default(this, "death", nil, store.tick_ts)
	U.animation_start_default(this, "idleDefeat", nil, store.tick_ts, true)
	this.defeated = true
end

scripts.enemy_boss_anurian = {}

function scripts.enemy_boss_anurian.update(this, store)
	local np = this.nav_path
	local step = 1
	local function teleport()
		local move = this.teleports[step]
		if not move or np.ni < move[1] then
			return false
		end
		SU.insert_sprite(store, "fx_kr4_020_teleport", this.pos)
		if SU.y_enemy_wait(store, this, 0.5) then
			return true
		end
		step = step + 1
		U.unblock_all(store, this)
		U.bans_add(this.vis, F_BLOCK)
		U.sprites_hide(this, nil, nil, true)
		this.health_bar.hidden = true
		np.pi, np.ni = move[2], move[3]
		local pos = P:node_pos(np.pi, np.spi, np.ni)
		this.pos.x, this.pos.y = pos.x, pos.y
		U.set_destination(this, pos)
		SU.insert_sprite(store, "fx_kr4_020_teleport_back", this.pos)
		SU.y_enemy_wait(store, this, 0.5)
		U.bans_remove(this.vis, F_BLOCK)
		U.sprites_show(this, nil, nil, true)
		this.health_bar.hidden = false
		return true
	end
	while not this.health.dead do
		SU.y_enemy_mixed_walk_melee_ranged(store, this, false, teleport, teleport)
		coroutine.yield()
	end
	this.health_bar.hidden = true
	this.render.sprites[2].hidden = true
	this.render.sprites[3].hidden = true
	U.y_animation_play_default(this, "death", nil, store.tick_ts)
	this.defeated = true
end

function scripts.raise_apex_shard(store, source, target)
	local np = source.nav_path
	local ni = P:nearest_node_with_nav_path_info(target.pos, np)
	if P:nodes_to_defend_point(np.pi, np.spi, ni) > 50 then
		local shard = E:create_entity("enemy_apex_shard")
		shard.nav_path = table.deepclone(np)
		shard.nav_path.ni = ni
		shard.pos = V.vclone(target.pos)
		simulation:queue_insert_entity(shard)
	end
end

scripts.enemy_boss_great_t = {}

function scripts.enemy_boss_great_t.update(this, store)
	U.y_animation_play_default(this, "spawn", true, store.tick_ts)
	this.health_bar.hidden = false
	this.health.ignore_damage = false
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	signal.emit("boss_fight_start", this)
	local start = store.tick_ts
	local roar, rain, crunch, shot = start + 12, start + 12, start + 8, start + 4
	local check, meal = 0, 1
	local plants = store.level.plants
	local plant_nodes = {45, 79}
	local action, target
	local function ready()
		local ts = store.tick_ts
		if ts < check then
			return false
		end
		check = ts + 0.15
		local np = this.nav_path
		local blocker = store.entities[this.enemy.blockers[1]]
		if not blocker and plants[meal] and np.ni >= plant_nodes[meal] then
			action, target = "instakill", plants[meal]
			return true
		end
		if ts >= roar and this.enemy.can_do_magic then
			action = "rugido"
			return true
		end
		if ts >= rain then
			for _, soldier in pairs(store.soldiers) do
				if not soldier.health.dead then
					local group = U.find_soldiers_in_range(store.soldiers, soldier.pos, 0, 75, 0, F_FLYING)
					if group and #group >= 2 then
						local x, y = 0, 0
						for _, unit in ipairs(group) do
							x, y = x + unit.pos.x, y + unit.pos.y
						end
						action, target = "doomsday", V.v(x / #group, y / #group)
						return true
					end
				end
			end
		end
		if blocker and ts >= crunch and band(blocker.vis.bans, F_INSTAKILL) == 0 and SU.can_melee_blocker(store, this, blocker) then
			action, target = "instakill", blocker
			return true
		elseif not blocker and ts >= shot then
			target = U.find_nearest_soldier(store.soldiers, this.pos, 110, 300, F_RANGED, F_FLYING)
			if target then
				action = "ranged"
				return true
			end
		end
		return false
	end
	while not this.health.dead do
		action = nil
		SU.y_enemy_mixed_walk_melee_ranged(store, this, false, ready, ready)
		if action and not this.health.dead then
			local ts = store.tick_ts
			if action == "rugido" then
				roar = ts + 12
				S:queue("kr4_enemies_boss_great_t_roar", {
					delay = 0.4
				})
				U.animation_start_default(this, action, true, ts, false)
				if not SU.y_enemy_wait(store, this, 0.42) then
					SU.insert_sprite(store, "fx_kr4_great_t_rugido_fx", this.pos, true)
					local shake = E:create_entity("aura_screen_shake")
					shake.aura.amplitude, shake.aura.duration = 0.4, 0.97
					simulation:queue_insert_entity(shake)
				end
				if not SU.y_enemy_wait(store, this, 0.35) then
					for _, tower in pairs(store.towers) do
						if tower.tower.can_be_mod and not tower.tower_holder then
							local block = SU.insert_sprite(store, "decal_kr4_great_t_rugido_decal", v(tower.pos.x, tower.pos.y + 21))
							block.tower_target, block.source = tower, this
						end
					end
				end
			elseif action == "doomsday" then
				rain = ts + 12
				S:queue("kr4_enemies_boss_great_t_doomsday_dance")
				U.animation_start_default(this, action, true, ts, false)
				if not SU.y_enemy_wait(store, this, 0.75) then
					for i = 1, 8 do
						local pos = V.v(target.x + math.random(-50, 50), target.y + math.random(-40, 40))
						local meteor = SU.insert_sprite(store, "decal_kr4_great_t_meteor_shadow", pos)
						meteor.delay = (i - 1) * 0.1
						meteor.source_id = this.id
					end
				end
			elseif action == "ranged" then
				shot = ts + 4
				local flip = target.pos.x < this.pos.x
				U.animation_start_default(this, action, flip, ts, false)
				if not SU.y_enemy_wait(store, this, 0.6) then
					S:queue("kr4_enemies_boss_great_t_hit_ranged")
					local bolt = SU.insert_sprite(store, "bolt_kr4_great_t", v(this.pos.x + (flip and -35 or 35), this.pos.y + 90), true)
					local b = bolt.bullet
					b.from, b.to = V.vclone(bolt.pos), target.pos + target.unit.hit_offset
					b.target_id, b.source_id = target.id, this.id
					b.min_speed = b.from:dist(b.to) * 30 / 13
					b.max_speed = b.min_speed
					bolt.render.sprites[1].r = V.angleTo(b.to.x - b.from.x, b.to.y - b.from.y)
				end
			else
				local flip = target.pos.x < this.pos.x
				U.animation_start_default(this, action, flip, ts, false)
				if not SU.y_enemy_wait(store, this, 0.4) then
					S:queue("kr4_enemies_boss_great_t_crunch")
					local offset = target == plants[meal] and V.v(97, 15) or V.v(75, 19)
					SU.insert_sprite(store, "fx_kr4_great_t_instakill", V.v(this.pos.x + (flip and -offset.x or offset.x), this.pos.y + offset.y), flip)
					if target == plants[meal] then
						meal = meal + 1
						target.eaten = true
						U.sprites_hide(target)
						SU.insert_sprite(store, "decal_kr4_great_t_eaten_decal", target.pos)
						local heal = SU.insert_sprite(store, "decal_kr4_great_t_heal", this.pos)
						heal.target = this
					else
						crunch = ts + 8
						U.queue_damage(store, E.assign_damage(DAMAGE_INSTAKILL, 1, this.id, target.id))
					end
				end
			end
			SU.y_enemy_animation_wait(this)
		end
		coroutine.yield()
	end
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	this.health_bar.hidden = true
	U.unblock_all(store, this)
	S:queue("kr4_enemies_boss_great_t_death", {
		delay = 0.0666
	})
	LU.kill_all_enemies(store, true)
	local death_ts = store.tick_ts
	U.y_animation_play_default(this, "death", nil, death_ts)
	U.animation_start(this, "deathLoop", nil, store.tick_ts, true, 1, true)
	U.y_wait_unconditional(store, death_ts + 6 - store.tick_ts)
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	this.defeated = true
end

scripts.enemy_lord_of_afterlife = {}

function scripts.enemy_lord_of_afterlife.update(this, store)
	this.health.ignore_damage = true
	this.health_bar.hidden = true
	U.y_animation_play_default(this, "spawn", nil, store.tick_ts)
	this.health_bar.hidden = false
	this.health.ignore_damage = false
	while not this.health.dead do
		SU.y_enemy_walk_until_blocked(store, this, true)
		coroutine.yield()
	end
	this.health_bar.hidden = true
	this.render.sprites[2].hidden = true
	U.y_animation_play_default(this, "death", nil, store.tick_ts)
	this.defeated = true
	simulation:queue_remove_entity(this)
end

scripts.enemy_dragon_king = {}

local function dragon_spit(this, store, dead)
	local target = this.targets[this.next_target]
	this.next_target = this.next_target % #this.targets + 1
	this.next_spit = store.tick_ts + 6
	U.animation_start_group(this, "attack", nil, store.tick_ts, false, 1)
	if U.y_wait(store, 0.3, dead) then
		return
	end
	S:queue("stage_kr4_026_dragonking_waterballspit")
	if U.y_wait(store, 0.1, dead) then
		return
	end
	local bolt = SU.insert_sprite(store, "fx_kr4_026_waterball", V.v(this.pos.x - 3, this.pos.y + 120))
	bolt.destination = P:node_pos(target[1], 1, target[2])
	U.y_animation_wait_default(this)
	U.animation_start_group(this, "idle", nil, store.tick_ts, true, 1)
end

function scripts.enemy_dragon_king.intro(this, store)
	local function speak(set, index)
		U.animation_start_group(this, "talkLoop", nil, store.tick_ts, true, 1)
		SU.y_show_taunt_set(store, this.taunts, set, index, V.v(130, 415), set == "BATTLE" and 3 or 2, true)
		U.animation_start_group(this, "idle", nil, store.tick_ts, true, 1)
	end
	if not store.restarted then
		signal.emit("hide-gui")
		signal.emit("start-cinematic")
		speak("INTRO", 1)
		speak("INTRO", 2)
		U.y_wait_unconditional(store, 0.75)
		signal.emit("end-cinematic")
		signal.emit("show-gui")
	end
	while store.wave_group_number == 0 do
		coroutine.yield()
	end
	local taunt = store.tick_ts + math.random(40, 60)
	while store.wave_group_number < 16 do
		if this.water_waves[store.wave_group_number] and store.tick_ts >= this.next_spit then
			dragon_spit(this, store)
		elseif store.tick_ts >= taunt then
			speak("BATTLE")
			taunt = store.tick_ts + math.random(40, 60)
		end
		coroutine.yield()
	end
	speak("BOSSFIGHT", 1)
	local boss = E:create_entity("enemy_dragon_king")
	boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = 6, 3, 5
	boss.pos = V.vclone(this.pos)
	boss.targets = this.targets
	boss.next_target = this.next_target
	boss.next_spit = this.next_spit
	simulation:queue_remove_entity(this)
	simulation:queue_insert_entity(boss)
	S:queue("MusicBossFight_kr4_026")
	signal.emit("boss_fight_start", boss)
end

function scripts.enemy_dragon_king.update(this, store)
	local np = this.nav_path
	local move = store.tick_ts
	local function dead()
		return this.health.dead
	end
	while not this.health.dead do
		if store.tick_ts >= move then
			move = store.tick_ts + 35
			for i = 31, 34 do
				this.render.sprites[i].hidden = false
			end
			S:queue("stage_kr4_026_dragonking_movement_dive")
			U.animation_start_group(this, "out", nil, store.tick_ts, false, 1)
			U.animation_start_group(this, "outTail", nil, store.tick_ts, false, 2)
			if U.y_wait(store, 1.5, dead) then
				break
			end
			if np.ni >= 140 then
				store.lives = 0
				return
			end
			np.ni = math.min(140, np.ni + 25)
			local dest = P:node_pos(np.pi, np.spi, np.ni)
			local start = V.vclone(this.pos)
			local ts = store.tick_ts
			S:queue("stage_kr4_026_dragonking_movement_loop")
			U.animation_start_group(this, "inSlide", nil, ts, true, 2)
			while not this.health.dead and store.tick_ts - ts < 1.5 do
				local t = (store.tick_ts - ts) / 1.5
				this.pos.x = start.x + (dest.x - start.x) * t
				this.pos.y = start.y + (dest.y - start.y) * t
				coroutine.yield()
			end
			S:stop("stage_kr4_026_dragonking_movement_loop")
			if this.health.dead then
				break
			end
			this.pos.x, this.pos.y = dest.x, dest.y
			S:queue("stage_kr4_026_dragonking_movement_emerge")
			U.animation_start_group(this, "in", nil, store.tick_ts, false, 1)
			U.animation_start_group(this, "inHead", nil, store.tick_ts, false, 2)
			U.y_animation_wait(this, 31)
			for i = 31, 34 do
				this.render.sprites[i].hidden = true
			end
			U.animation_start_group(this, "idle", nil, store.tick_ts, true, 1)
		elseif store.tick_ts >= this.next_spit then
			dragon_spit(this, store, dead)
		end
		coroutine.yield()
	end
	signal.emit("boss_fight_end")
	store.force_next_wave = true
	for i = 31, 34 do
		this.render.sprites[i].hidden = false
	end
	U.animation_start_default(this, "death", nil, store.tick_ts, false)
	U.y_wait_unconditional(store, 3.7)
	simulation:queue_remove_entity(this)
	signal.emit("boss-killed", this)
	store.level.dragon_defeated = true
end

scripts.enemy_winter_queen = {}

function scripts.enemy_winter_queen.update(this, store)
	local a = this.freeze
	local next_cast, next_check = 0, 0
	local raised = {}
	local function cast()
		if store.tick_ts < next_check or this.health.dead then
			return false
		end
		next_check = store.tick_ts + 0.2
		for _, soldier in pairs(store.soldiers) do
			if soldier.health.dead and not soldier.hero and not raised[soldier.id] and U.is_inside_ellipse(soldier.pos, this.pos, 125) then
				raised[soldier.id] = true
				scripts.raise_apex_shard(store, this, soldier)
			end
		end
		if store.tick_ts < next_cast or not this.enemy.can_do_magic then
			return false
		end
		local towers = U.find_towers_in_range(store.towers, this.pos, a, function(t)
			return not t.tower_holder and not t.tower.destroy and t.tower.can_be_mod
		end)
		if not towers then
			return false
		end
		next_cast = store.tick_ts + a.cooldown
		U.animation_start_default(this, "freeze", towers[1].pos.x < this.pos.x, store.tick_ts, false)
		S:queue("stage_kr4_023_winterqueen_towerfreeze")
		if not SU.y_enemy_wait(store, this, a.cast_time) and this.enemy.can_do_magic then
			for i = 1, math.min(a.max_targets, #towers) do
				local target = towers[i]
				if store.entities[target.id] and not target.pending_removal then
					local m = E:create_entity("mod_kr4_023_freeze")
					m.modifier.source_id = this.id
					m.modifier.target_id = target.id
					simulation:queue_insert_entity(m)
					SU.insert_sprite(store, "fx_kr4_023_freeze", target.pos)
				end
			end
			SU.y_enemy_animation_wait(this)
		end
		return true
	end
	while not this.health.dead do
		SU.y_enemy_mixed_walk_melee_ranged(store, this, false, cast, cast)
		coroutine.yield()
	end
	this.health_bar.hidden = true
	S:queue("stage_kr4_023_winterqueen_death")
	U.animation_start_default(this, "death", nil, store.tick_ts, false)
	U.y_wait_unconditional(store, 3.7)
	this.defeated = true
end

local function hammerhold_defeat_dialogue(this, store, key, height, color)
	U.animation_start(this, "deathLoop", nil, store.tick_ts, true, nil, true)
	local cinematic = require("kr1.generations.kr4.data.cinematic")
	for i = 1, 2 do
		cinematic.speak(store, key .. "END_TAUNT_" .. i, v(this.pos.x, this.pos.y + height), "bottom", color, 2.5)
		U.y_wait_unconditional(store, 2.5)
	end
end

local function hammerhold_battle(this, store, ready, cast)
	local next_check = 0
	local function check()
		if store.tick_ts < next_check or this.health.dead then
			return false
		end
		next_check = store.tick_ts + 0.2
		return ready(store.tick_ts)
	end
	while not this.health.dead do
		if check() then
			cast(store.tick_ts)
			SU.y_enemy_animation_wait(this)
		else
			SU.y_enemy_mixed_walk_melee_ranged(store, this, false, check, check)
			next_check = 0
		end
		coroutine.yield()
	end
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	store.level.boss_defeated = true
	store.force_next_wave = true
	this.health_bar.hidden = true
	LU.kill_all_enemies(store, true)
end

scripts.enemy_mirage_path = {}

function scripts.enemy_mirage_path.update(this, store)
	local np = this.nav_path
	local dodge_node = 65
	local horns, horn = {78, 113, 153}, 1
	local dodge_ts, copies_ts = store.tick_ts + 8, store.tick_ts + 14
	local action, targets
	local function ready(ts)
		local left = P:nodes_to_defend_point(np.pi, np.spi, np.ni)
		if horn <= #horns and np.ni >= horns[horn] then
			action = "horn"
			return true
		elseif ts >= dodge_ts and np.ni > dodge_node and left > 55 then
			action = "dodgeOut"
			return true
		elseif ts >= copies_ts then
			targets = U.find_enemies_in_range(store, this.pos, 0, 150, 0, F_BOSS, function(e)
				return e.template_name == "enemy_legion_nomad" and not e.copy
			end)
			action = "copies"
			return targets and #targets >= 2
		end
		return false
	end

	local function cast(ts)
		U.animation_start_default(this, action, nil, ts, false)
		if action == "horn" then
			S:queue("mirage_special_nomad_spawn", {
				delay = 0.7
			})
			if not SU.y_enemy_wait(store, this, 0.9) then
				SU.insert_sprite(store, "controller_kr4_034_nomads", this.pos).schedule = this.reinforcements[horns[horn]]
				horn = horn + 1
			end
		elseif action == "copies" then
			copies_ts = ts + 14
			S:queue("mirage_special_clones", {
				delay = 0.86
			})
			SU.insert_sprite(store, "fx_kr4_hh_mirage_back_light", this.pos, nil, 0.7)
			SU.insert_sprite(store, "fx_kr4_hh_mirage_decal", this.pos, nil, 0.7)
			if not SU.y_enemy_wait(store, this, 0.86) then
				for i = 1, math.min(#targets, 4) do
					if i > 1 and SU.y_enemy_wait(store, this, 0.3) then
						break
					end
					local t = targets[i]
					if t.health.dead or not store.entities[t.id] then
						goto skip_copy
					end
					local path = t.nav_path
					local ni = math.max(1, path.ni - math.random(7, 14))
					local e = SU.insert_sprite(store, t.template_name, P:node_pos(path.pi, path.spi, ni))
					e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = path.pi, path.spi, ni
					e.enemy.gold, e.copy = 0, true
					SU.insert_sprite(store, "decal_kr4_034_duplicate", e.pos).pos = e.pos
					SU.insert_sprite(store, "fx_kr4_hh_mirage_skill_decal_smoke", e.pos)
					SU.insert_sprite(store, "fx_kr4_hh_mirage_skill_decal_sand", e.pos)
					::skip_copy::
				end
			end
		elseif action == "dodgeOut" then
			dodge_ts = ts + 8
			S:queue("kr4_enemies_sandstorm_nomad_dodge", {
				delay = 0.2
			})
			if not SU.y_enemy_wait(store, this, 0.16) then
				local clone = SU.insert_sprite(store, "enemy_mirage_clon", this.pos, this.render.sprites[1].flip_x)
				clone.nav_path.pi, clone.nav_path.spi, clone.nav_path.ni = np.pi, np.spi, np.ni
				U.unblock_all(store, this)
				dodge_node = np.ni + 15
				np.ni = np.ni - 15
				local pos = P:node_pos(np.pi, np.spi, np.ni)
				this.pos.x, this.pos.y = pos.x, pos.y
				U.set_destination(this, P:next_entity_node(this, store.tick_length))
				U.animation_start_default(this, "dodgeIn", nil, store.tick_ts, false)
			end
		end
	end

	hammerhold_battle(this, store, ready, cast)
	U.y_animation_play_default(this, "death", nil, store.tick_ts)
	hammerhold_defeat_dialogue(this, store, "ENEMY_MIRAGE_", 50, "red")
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	this.defeated = true
end

scripts.enemy_alric = {}

function scripts.enemy_alric.update(this, store)
	local np = this.nav_path
	local summon_ts, twister_ts = store.tick_ts, store.tick_ts + 40
	local action
	local function ready(ts)
		local left = P:nodes_to_defend_point(np.pi, np.spi, np.ni)
		if ts >= summon_ts and left > 67 then
			action = "summon"
			return true
		elseif ts >= twister_ts and left > 80 and #this.enemy.blockers == 0 then
			action = "twisterInit"
			return true
		end
		return false
	end

	local function cast(ts)
		U.animation_start_default(this, action, nil, ts, false)
		if action == "summon" then
			summon_ts = ts + 16
			if not SU.y_enemy_wait(store, this, 0.6) then
				for i = 1, 3 do
					if i > 1 and SU.y_enemy_wait(store, this, 0.1) then
						break
					end
					local ni = np.ni + 5 + (i - 1) * 7
					local e = SU.insert_sprite(store, "enemy_alric_sandwarrior", P:node_pos(np.pi, i, ni))
					e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = np.pi, i, ni
				end
			end
		else
			twister_ts = ts + 40
			S:queue("alric_twister", {
				delay = 0.8
			})
			if not SU.y_enemy_animation_wait(this) then
				U.unblock_all(store, this)
				U.bans_add(this.vis, F_BLOCK)
				this.health.ignore_damage = true
				U.speed_mul(this, 6)
				this.render.sprites[1].angles.walk = {"twisterWalk", "twisterWalkUp", "twisterWalkDown"}
				U.animation_start(this, "twisterWalk", nil, store.tick_ts, true, nil, true)
				local finish = store.tick_ts + 3
				while store.tick_ts < finish and not this.health.dead do
					SU.y_enemy_walk_step_default(store, this)
				end
				this.render.sprites[1].angles.walk = {"walk", "walkUp", "walkDown"}
				U.speed_div(this, 6)
				this.health.ignore_damage = false
				U.bans_remove(this.vis, F_BLOCK)
				U.animation_start_default(this, "twisterOut", nil, store.tick_ts, false)
			end
		end
	end

	hammerhold_battle(this, store, ready, cast)
	U.y_animation_play_default(this, "deathIn", nil, store.tick_ts)
	hammerhold_defeat_dialogue(this, store, "ENEMY_ALRIC_BOSSFIGHT_", 65, "red")
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	this.defeated = true
end

scripts.enemy_malik = {}

function scripts.enemy_malik.update(this, store)
	local np = this.nav_path
	local jump = 1
	local destroy_ts = store.tick_ts
	local action, targets
	local function ready(ts)
		if this.jumps[jump] and np.ni >= this.jumps[jump].at and #this.enemy.blockers == 0 then
			action = "jumpLaunch"
			return true
		elseif ts >= destroy_ts and this.enemy.can_do_magic then
			targets = U.find_towers_in_range(store.towers, this.pos, {
				min_range = 0,
				max_range = 125
			}, function(e)
				return e.tower.can_be_mod and not e.tower_holder
			end)
			action = "special"
			return targets ~= nil
		end
		return false
	end

	local function cast(ts)
		if action == "jumpLaunch" then
			local dest = this.jumps[jump]
			local pos = P:node_pos(dest.pi, 1, dest.ni)
			local flip = pos.x < this.pos.x
			local sprites = this.render.sprites
			U.animation_start_default(this, action, flip, ts, false)
			S:queue("malik_jump_charge")
			if not SU.y_enemy_wait(store, this, 1.13) then
				local charge = SU.insert_sprite(store, "fx_kr4_hh_malik_jump_decal", this.pos, flip)
				charge.render.sprites[1].z = sprites[1].z
			end
			if not SU.y_enemy_animation_wait(this) then
				U.unblock_all(store, this)
				if jump > 1 then
					U.bans_add(this.vis, F_ALL)
				end
				np.pi, np.spi, np.ni = dest.pi, 1, dest.ni
				jump = jump + 1
				local x, y, start = this.pos.x, this.pos.y, store.tick_ts
				U.animation_start(this, "jumpTravel", flip, start, true, nil, true)
				sprites[1].z, sprites[3].z = Z_OBJECTS_COVERS + 2, Z_OBJECTS_COVERS + 2
				local shadow = sprites[2]
				this.health.ignore_damage = true
				while store.tick_ts - start < 0.7 do
					local t = (store.tick_ts - start) / 0.7
					shadow.offset.y = -320 * t * (1 - t)
					this.pos.x, this.pos.y = x + (pos.x - x) * t, y + (pos.y - y) * t - shadow.offset.y
					coroutine.yield()
				end
				shadow.offset.y, shadow.hidden = 0, false
				sprites[1].z, sprites[3].z = Z_OBJECTS, Z_OBJECTS
				U.bans_remove(this.vis, F_ALL)
				this.health.ignore_damage = false
				this.pos.x, this.pos.y = pos.x, pos.y
				U.set_destination(this, P:next_entity_node(this, store.tick_length))
				S:queue("malik_jump_hit")
				U.animation_start_default(this, "jumpLand", nil, store.tick_ts, false)
				local fx = SU.insert_sprite(store, "fx_kr4_hh_malik_attack_decal", this.pos, flip, 0.16)
				fx.render.sprites[1].anchor.y = 0.45
				fx.render.sprites[1].offset.x = flip and -25 or 25
				local victims = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 80, F_AREA, F_FLYING) or {}
				for i = 1, math.min(8, #victims) do
					local e = victims[i]
					local mod = E:create_entity("mod_kr4_hh_malik_attack_ray")
					mod.modifier.source_id, mod.modifier.target_id = this.id, e.id
					simulation:queue_insert_entity(mod)
					queue_damage(store, E.assign_damage(DAMAGE_PHYSICAL, math.random(274, 328), this.id, e.id))
				end
			end
		else
			U.animation_start_default(this, action, nil, ts, false)
			destroy_ts = ts + 13
			local tower = targets[1]
			S:queue("malik_tower_destroy_oneshot", {
				delay = 0.23
			})
			if not SU.y_enemy_wait(store, this, 1.21) and store.entities[tower.id] then
				SU.insert_sprite(store, "fx_kr4_hh_malik_towerdestroction_ray", tower.pos)
				SU.tower_block_inc(tower)
				U.y_wait_unconditional(store, 0.066)
				SU.insert_sprite(store, "fx_kr4_hh_malik_tower_explotion", tower.pos)
				U.y_wait_unconditional(store, 0.014)
				if store.entities[tower.id] then
					for _, mod in pairs(tower._applied_mods or {}) do
						simulation:queue_remove_entity(mod)
					end
					simulation:queue_remove_entity(tower)
				end
			end
		end
	end

	hammerhold_battle(this, store, ready, cast)
	S:queue("malik_death_hammerfall", {
		delay = 0.3
	})
	S:queue("malik_death_body_fall", {
		delay = 0.5
	})
	U.y_animation_play_default(this, "death", nil, store.tick_ts)
	hammerhold_defeat_dialogue(this, store, "ENEMY_MALIK_", 65, "orange")
	U.y_animation_play_default(this, "deathEnd", nil, store.tick_ts)
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	this.defeated = true
end

return scripts
