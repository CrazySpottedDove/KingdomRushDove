local E = require("entity_db")
local scripts = require("scripts")
local U = require("utils")
local SU = require("script_utils")
local P = require("path_db")
local S = require("sound_db")
local V = require("lib.klua.vector")
local EXO = require("all.exoskeleton")
local v, vv, r = V.v, V.vv, V.r
local fts = U.fts
local tt

local function decal_stage_224_flagship_event(this, store, name, path_id, min_ni, _, max_ni)
	if name == "flagship_arrive" then
		this.arrive_requested = true
	elseif name == "flagship_leave" then
		this.leave_requested = true
	elseif name == "flagship_airstrike" then
		this.airstrikes_pending = (this.airstrikes_pending or 0) + 1
	elseif name == "flagship_tideshifters" then
		this.spawn_queue = this.spawn_queue or {}
		table.insert(this.spawn_queue, {
			pi = tonumber(path_id),
			min_ni = tonumber(min_ni),
			max_ni = tonumber(max_ni)
		})
	end
end

local function stage_224_flagship_anim(this, store, name, loop)
	this.render.sprites[1].prefix = this.anim_prefixes[name]
	U.animation_start(this, name, nil, store.tick_ts, loop, nil, true)
end

local function decal_stage_224_flagship_update(this, store, script)
	local s = this.render.sprites[1]

	while true do
		s.hidden = true

		while not this.arrive_requested and not this._boss_requested do
			coroutine.yield()
		end
		this.arrive_requested = nil
		this.leave_requested = nil
		s.hidden = false

		stage_224_flagship_anim(this, store, "start", false)
		S:queue(this.sound_arrive)
		U.y_animation_wait(this)
		stage_224_flagship_anim(this, store, "idlespawning", true)

		while not this.leave_requested and not this._boss_requested do
			if this.spawn_queue and #this.spawn_queue > 0 then
				stage_224_flagship_anim(this, store, "calltideshifters", false)
				S:queue(this.sound_whip, {
					delay = this.sound_whip_delay
				})
				U.y_wait(store, this.cast_delay)

				local queue = this.spawn_queue
				this.spawn_queue = nil

				S:queue(this.spawn_sound)

				for _, d in ipairs(queue) do
					local ni

					for i = 1, this.spawn_max_tries do
						ni = math.random(d.min_ni, d.max_ni)

						if not U.find_enemies_in_range(store, P:node_pos(d.pi, 1, ni), 0, this.spawn_clear_range, 0, 0) then
							break
						end
					end

					local e = E:create_entity(this.spawn_t)
					e.nav_path.pi = d.pi
					e.nav_path.spi = math.random(1, 3)
					e.nav_path.ni = ni
					e.pos = P:node_pos(e.nav_path.pi, e.nav_path.spi, e.nav_path.ni)

					simulation:queue_insert_entity(e)
					SU.insert_sprite(store, this.spawn_fx, e.pos)
				end
				U.y_animation_wait(this)
				stage_224_flagship_anim(this, store, "idlespawning", true)
			elseif this.airstrikes_pending and this.airstrikes_pending > 0 then
				local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 1e+99, this.airstrike_vis_flags, this.airstrike_vis_bans)
				local target, target_count

				for _, s in pairs(soldiers or {}) do
					local count = 0

					for _, o in pairs(soldiers) do
						if U.is_inside_ellipse(o.pos, s.pos, this.airstrike_radius) then
							count = count + 1
						end
					end

					if not target or target_count < count then
						target, target_count = s, count
					end
				end

				if target then
					stage_224_flagship_anim(this, store, "airstrike", false)
					U.y_wait(store, this.cast_delay)

					local a = E:create_entity(this.airstrike_t)
					a.pos = V.vclone(target.pos)
					a.source_id = this.id

					simulation:queue_insert_entity(a)
					this.airstrikes_pending = this.airstrikes_pending - 1
					U.y_animation_wait(this)
					stage_224_flagship_anim(this, store, "idlespawning", true)
				end
			end
			coroutine.yield()
		end
		this.spawn_queue = nil
		this.airstrikes_pending = nil

		if this._boss_requested then
			break
		end

		stage_224_flagship_anim(this, store, "leave", false)
		U.y_animation_wait(this)
	end
	this._in_position = true
end

local function decal_stage_224_ship_event(this, store, name, ship_id)
	if tonumber(ship_id) ~= this.ship_id then
		return
	end

	if name == "ship_arrive" then
		this.arrive_requested = true
	elseif name == "ship_leave" then
		this.leave_requested = true
	end
end

local function decal_stage_224_ship_update(this, store, script)
	local function set_hidden(hidden)
		for _, s in ipairs(this.render.sprites) do
			s.hidden = hidden
		end
	end

	local docked = this._start_docked

	while true do
		if docked then
			docked = false

			set_hidden(false)
		else
			set_hidden(true)

			while not this.arrive_requested do
				coroutine.yield()
			end
			this.arrive_requested = nil
			this.leave_requested = nil

			set_hidden(false)
			U.animation_start(this, "start", nil, store.tick_ts, false, nil, true)
			S:queue(this.sound_arrive)
			S:queue(this.sound_ramp_drop, {
				delay = this.sound_ramp_drop_delay
			})
			U.y_animation_wait(this)
		end
		U.animation_start(this, "idlespawning", nil, store.tick_ts, true, nil, true)

		while not this.leave_requested do
			coroutine.yield()
		end
		U.animation_start(this, "leave", nil, store.tick_ts, false, nil, true)
		S:queue(this.sound_ramp_up)
		S:queue(this.sound_depart)
		U.y_animation_wait(this)
	end
end

local function decal_stage_224_flagship_airstrike_update(this, store, script)
	S:queue(this.sound_signal)
	U.y_animation_play(this, "in", nil, store.tick_ts, 1)
	U.animation_start(this, "loop", nil, store.tick_ts, true)
	U.y_wait(store, this.strike_delay - (store.tick_ts - this.render.sprites[1].ts) - fts(76))

	local fall_time = E:get_template(this.arrow_fx).fall_time
	local events = {{
		damage = true,
		t = fall_time
	}}

	for i = 1, this.impacts do
		local t = i == 1 and 0 or U.frandom(0, this.strike_duration)
		local a = U.frandom(0, 2 * math.pi)
		local d = math.sqrt(U.frandom(0, 1))
		local p = V.v(this.pos.x + math.cos(a) * d * this.spread.x, this.pos.y + math.sin(a) * d * this.spread.y)
		table.insert(events, {
			t = t,
			fx = this.arrow_fx,
			pos = p
		})
		table.insert(events, {
			t = t + fall_time,
			fx = this.stuck_arrow_fx,
			pos = p
		})
	end
	table.sort(events, function(a, b)
		return a.t < b.t
	end)

	local start_ts = store.tick_ts

	S:queue(this.sound_cast)

	for _, ev in ipairs(events) do
		U.y_wait(store, ev.t - (store.tick_ts - start_ts))

		if ev.damage then
			S:queue(this.sound_impact)

			local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, this.radius, this.vis_flags, this.vis_bans)

			for _, s in pairs(soldiers or {}) do
				local dmg = E:create_entity("damage")
				dmg.value = math.random(this.damage_min, this.damage_max)
				dmg.damage_type = this.damage_type
				dmg.source_id = this.source_id or this.id
				dmg.target_id = s.id
				store.damage_queue[#store.damage_queue + 1] = dmg
			end
		else
			local fx = E:create_entity(ev.fx)
			fx.pos = V.vclone(ev.pos)
			fx.render.sprites[1].ts = store.tick_ts
			fx.tween.ts = store.tick_ts

			simulation:queue_insert_entity(fx)
		end
	end
	U.y_animation_play(this, "out", nil, store.tick_ts, 1)
	simulation:queue_remove_entity(this)
end

local function decal_stage_224_faro_update(this, store, script)
	this.ui.can_click = false

	while store.wave_group_number == 0 do
		coroutine.yield()
	end

	while true do
		U.animation_start(this, "startidle", nil, store.tick_ts, true)

		local ready_ts = store.tick_ts + this.cooldown
		local recover_played

		while true do
			local charge_ts = this._charge_ts and math.min(ready_ts, this._charge_ts) or ready_ts

			if charge_ts <= store.tick_ts then
				break
			end

			if not recover_played and store.tick_ts >= charge_ts - this.sound_recover_lead then
				S:queue(this.sound_recover)

				recover_played = true
			end
			coroutine.yield()
		end
		this._charge_ts = nil

		if not recover_played then
			S:queue(this.sound_recover)
		end
		U.animation_start(this, "chargedstart", nil, store.tick_ts, false)
		this.ui.clicked = nil
		this.ui.can_click = true

		while not this.ui.clicked do
			if this._charge_ts and store.tick_ts >= this._charge_ts then
				this._charge_ts = nil
			end

			if not this.render.sprites[1].loop and U.animation_finished(this) then
				U.animation_start(this, "chargedidle", nil, store.tick_ts, true)
			end
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false

		S:queue(this.sound_activation)

		local light_ts = store.tick_ts - this.hit_delay
		U.animation_start(this, "chargedshoot", nil, light_ts, false)

		local fx = E:create_entity(this.shoot_fx)
		fx.pos = V.vclone(this.shoot_pos)
		fx.render.sprites[1].ts = light_ts

		simulation:queue_insert_entity(fx)

		local targets = table.filter(store.enemies, function(_, e)
			return not e.health.dead and not e.pending_removal and band(e.vis.flags, this.vis_bans) == 0 and band(e.vis.bans, this.vis_flags) == 0
		end)
		local target_ids = {}

		for _, e in pairs(targets) do
			target_ids[e.id] = true
		end

		for _, m in pairs(store.entities) do
			if m.modifier and this.removed_mods[m.template_name] and target_ids[m.modifier.target_id] then
				simulation:queue_remove_entity(m)
			end
		end

		for _, e in pairs(targets) do
			local m = E:create_entity(band(e.vis.flags, F_BOSS) ~= 0 and this.mod_stun_boss or this.mod_stun)
			m.modifier.target_id = e.id
			m.modifier.source_id = this.id

			simulation:queue_insert_entity(m)

			local d = E:create_entity("damage")
			d.value = math.random(this.damage_min, this.damage_max)
			d.damage_type = this.damage_type
			d.source_id = this.id
			d.target_id = e.id
			store.damage_queue[#store.damage_queue + 1] = d
		end
		while store.tick_ts - light_ts <= this.light_start_delay + this.light_expand_duration do
			for _, e in pairs(store.entities) do
				if e.template_name == this.storm_spawner_t then
					simulation:queue_remove_entity(e)
				elseif not e._dissipate_ts and (this.storm_clouds_t[e.template_name] or this.storm_auras_t[e.template_name]) then
					e._dissipate_ts = math.max(store.tick_ts, light_ts + this.light_start_delay + math.min(1, V.dist(e.pos.x, e.pos.y, this.pos.x + this.light_offset.x, this.pos.y + this.light_offset.y) / this.light_radius) * this.light_expand_duration)

					if e.aura then
						e.actual_duration = math.min(e.actual_duration, e._dissipate_ts - e.aura.ts)
					end
				end
			end
			coroutine.yield()
		end
		U.y_animation_wait(this)
	end
end

local function decal_stage_224_intro_update(this, store, script)
	if this.idle_hide_template then
		for _, e in pairs(store.entities) do
			if e.template_name == this.idle_hide_template then
				e.render.sprites[1].hidden = true
			end
		end
	end
	U.animation_start(this, this.idle_animation, nil, store.tick_ts, true)
end

local function decal_stage_224_ship_archer_update(this, store, script)
	local s = this.render.sprites[1]
	local m = this.render.sprites[2]
	local attack_ts, cooldown = 0, 0
	local active, was_active
	local ship = store.entities[this.ship_id]

	local ship_sprite = ship.render.sprites[1]
	local mask = this.attach_point == m.track_attach_point

	local function follow()
		local frame = ship_sprite.exo_frame
		active = false
		s.hidden, m.hidden = true, true
		if ship_sprite.hidden or not frame then
			return
		end
		local exo = EXO:get_exo_by_frame(frame)
		local idx = exo.attach_idx[this.attach_point]
		local buf = exo.floats
		for offset = frame.base, frame.base + frame.count * 10 - 1, 10 do
			if buf[offset] == 8 and buf[offset + 1] == idx then
				this.pos.x = ship.pos.x + ship_sprite.offset.x + buf[offset + 3]
				this.pos.y = ship.pos.y + ship_sprite.offset.y - buf[offset + 4]
				s.hidden, m.hidden = false, not mask
				active = true
				break
			end
		end
	end

	local function y_follow()
		coroutine.yield()
		follow()

		return active
	end

	local function find_target()
		return U.find_nearest_soldier(store.soldiers, this.pos, this.min_range, this.max_range, this.vis_flags, this.vis_bans)
	end
	U.animation_start(this, "idle", true, store.tick_ts, true)
	follow()

	while true do
		if active and not was_active then
			attack_ts, cooldown = store.tick_ts, U.frandom(0, this.attack_cooldown)
		end

		was_active = active

		if active and cooldown <= store.tick_ts - attack_ts then
			local target = find_target()

			if target then
				local delay_ts = store.tick_ts
				local delay = U.frandom(0, this.fire_delay_max)

				while delay > store.tick_ts - delay_ts and y_follow() do
				end

				if not store.entities[target.id] or target.health.dead then
					target = find_target()
				end
			end

			if active and target then
				attack_ts = store.tick_ts
				cooldown = this.attack_cooldown * U.frandom(1 - this.attack_cooldown_variance, 1 + this.attack_cooldown_variance)

				local af = target.pos.x < this.pos.x
				U.animation_start(this, "shootStart", af, store.tick_ts, false)

				while not U.animation_finished(this) and y_follow() do
				end

				for i = 1, this.loops do
					if not active then
						break
					end

					if not store.entities[target.id] or target.health.dead then
						target = find_target()

						if not target then
							break
						end
					end

					af = target.pos.x < this.pos.x
					U.animation_start(this, "shootLoop", af, store.tick_ts, false)

					while store.tick_ts - s.ts < this.shoot_time and y_follow() do
					end

					if not active or band(target.vis.bans, F_RANGED) ~= 0 then
						break
					end

					local b = E:create_entity(this.bullet)
					b.pos.x = this.pos.x + (af and -1 or 1) * this.bullet_start_offset.x
					b.pos.y = this.pos.y + this.bullet_start_offset.y
					b.bullet.from = V.vclone(b.pos)
					b.bullet.to = V.v(target.pos.x + target.unit.hit_offset.x, target.pos.y + target.unit.hit_offset.y)
					b.bullet.target_id = target.id
					b.bullet.source_id = this.id

					simulation:queue_insert_entity(b)

					while not U.animation_finished(this) and y_follow() do
					end
				end
				U.animation_start(this, "shootEnd", af, store.tick_ts, false)

				while not U.animation_finished(this) do
					y_follow()
				end
				U.animation_start(this, "idle", true, store.tick_ts, true)
			end
		end

		y_follow()
	end
end

local function fx_boss_stage_224_whiplash_hit_update(this, store, script)
	U.y_wait(store, this.blood_delay)

	local fx = E:create_entity(this.blood_fx)
	fx.pos = V.vclone(this.pos)
	fx.render.sprites[1].ts = store.tick_ts

	simulation:queue_insert_entity(fx)
end

tt = E:register_t("fx_stage_224_airstrike_arrow", "decal_tween")
tt.render.sprites[1].prefix = "airstrike_laser"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].anchor = v(0.5278154681139756, 0.5)
tt.render.sprites[1].r = -1.318
tt.render.sprites[1].z = Z_BULLETS
tt.fall_time = fts(6)
tt.tween.props[1].keys = {{0, 255}, {fts(6), 255}, {fts(6) + 0.01, 0}}
tt.tween.props[2] = E:clone_c("tween_prop")
tt.tween.props[2].name = "offset"
tt.tween.props[2].keys = {{0, v(-45, 175)}, {fts(6), v(0, 0)}}
tt = E:register_t("fx_stage_224_airstrike_stuck_arrow", "decal_tween")
tt.render.sprites[1].prefix = "airstrike_floor"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].loop = false
tt.render.sprites[1].anchor = v(0.5116279069767442, 0.450261780104712)
tt.render.sprites[1].scale = vv(1.28)
tt.render.sprites[1].z = Z_OBJECTS
tt.tween.props[1].keys = {{0, 255}, {2, 255}, {2.3, 0}}
tt = E:register_t("fx_stage_224_faro_shoot", "fx")
tt.render.sprites[1].prefix = "stage224_faro_shootDef"
tt.render.sprites[1].name = "chargedshoot"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS_SKY + 1
tt = E:register_t("fx_stage_224_ship_archer_hit", "fx")
tt.render.sprites[1].prefix = "stage224_ship_archer_hit"
tt.render.sprites[1].name = "run"
tt = E:register_t("decal_stage_224_ship_archer_arrow_miss", "decal_twilight_harasser_arrow_miss")
tt.render.sprites[1].prefix = "stage224_ship_archer_proyectil_miss"
tt = E:register_t("fx_boss_stage_224_hit", "fx")
tt.render.sprites[1].prefix = "boss_mantis_fx_hit_fx"
tt.render.sprites[1].name = "run"
tt = E:register_t("fx_boss_stage_224_whiplash_hit", "fx")

E:add_comps(tt, "main_script")
tt.render.sprites[1].prefix = "boss_mantis_fx_whiplash_hit_fx"
tt.render.sprites[1].name = "run"
tt.main_script.update = fx_boss_stage_224_whiplash_hit_update
tt.blood_fx = "fx_boss_stage_224_whiplash_blood"
tt.blood_delay = fts(2)
tt = E:register_t("fx_boss_stage_224_whiplash_blood", "fx")
tt.render.sprites[1].prefix = "boss_mantis_fx_whiplash_blood_hit_fx"
tt.render.sprites[1].name = "run"
tt = E:register_t("fx_boss_stage_224_predator_instakill", "fx")
tt.render.sprites[1].prefix = "boss_mantis_fx_predator_instakill_fx"
tt.render.sprites[1].name = "run"
for i = 1, 5 do
	tt = E:register_t("decal_stage_224_mask_" .. i, "decal")
	tt.render.sprites[1].name = "stage224_mask_" .. i
	tt.render.sprites[1].animated = false
	tt.render.sprites[1].z = (i == 3 or i == 4) and Z_DECALS + 7 or Z_OBJECTS_COVERS
end

tt = E:get_template("decal_stage_224_mask_1")
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = 147
tt = E:get_template("decal_stage_224_mask_3")
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -197
tt = E:get_template("decal_stage_224_mask_4")
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -206
tt = E:get_template("decal_stage_224_mask_5")
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -47
tt = E:register_t("decal_stage_224_mask_6", "decal")
tt.render.sprites[1].name = "stage224_mask_6"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = 176
tt = E:register_t("decal_stage_224_mask_7_ship", "decal")
tt.render.sprites[1].name = "stage224_mask_7_ship"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = 181
tt = E:register_t("decal_stage_224_overlay", "decal")
tt.render.sprites[1].name = "stage224_overlay_1"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_OBJECTS_SKY

for _, d in ipairs({
	{"boat_1", "loop", Z_DECALS},
	{"boat_2", "loop", Z_DECALS},
	{"boat_3", "loop", Z_OBJECTS, -105},
	{"water", "run", Z_DECALS},
	{"planks", "loop", Z_DECALS},
	{"planks_medium", "loop", Z_DECALS},
	{"planks_short", "loop", Z_DECALS},
	{"smoke_1", "loop", Z_OBJECTS_COVERS + 1},
	{"smoke_2", "loop", Z_OBJECTS_COVERS + 1},
	{"fire_1", "loop", Z_OBJECTS_COVERS + 2},
	{"fire_2", "loop", Z_OBJECTS_COVERS + 2}
}) do
	tt = E:register_t("decal_stage_224_" .. d[1], "decal")
	tt.render.sprites[1].prefix = "stage224_" .. d[1] .. "Def"
	tt.render.sprites[1].name = d[2]
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].random_ts = 3
	tt.render.sprites[1].z = d[3]
	tt.render.sprites[1].sort_y_offset = d[4]
end

for _, n in ipairs({"fire_1", "smoke_2"}) do
	tt = E:register_t("decal_stage_224_" .. n .. "_behind_ship", "decal_stage_224_" .. n)
	tt.render.sprites[1].z = Z_DECALS + 1
end

for _, n in ipairs({"fire_1", "smoke_1", "smoke_2"}) do
	tt = E:register_t("decal_stage_224_" .. n .. "_back", "decal_stage_224_" .. n)
	tt.render.sprites[1].z = Z_OBJECTS
end

tt = E:register_t("decal_stage_224_flagship", "decal_scripted")

E:add_comps(tt, "events")
tt.render.sprites[1].prefix = "elf3queenshipDef"
tt.render.sprites[1].name = "idlespawning"
tt.render.sprites[1].exo = true
tt.render.sprites[1].hidden = true
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -284
tt.main_script.update = decal_stage_224_flagship_update
tt.events.list[1].name = "flagship_arrive"
tt.events.list[1].on_event = decal_stage_224_flagship_event
tt.events.list[2] = {}
tt.events.list[2].name = "flagship_leave"
tt.events.list[2].on_event = decal_stage_224_flagship_event
tt.events.list[3] = {}
tt.events.list[3].name = "flagship_tideshifters"
tt.events.list[3].on_event = decal_stage_224_flagship_event
tt.events.list[4] = {}
tt.events.list[4].name = "flagship_airstrike"
tt.events.list[4].on_event = decal_stage_224_flagship_event
tt.cast_delay = fts(28)
tt.spawn_t = "enemy_twilight_tideshifter"
tt.spawn_max_tries = 3
tt.spawn_clear_range = 20
tt.spawn_fx = "fx_twilight_tideshifter_blast_explosion"
tt.spawn_sound = "EnemyTwilightStormcallerTeleport"
tt.sound_whip = "Stage24NerezzaShipWhipCast"
tt.sound_whip_delay = fts(15)
tt.sound_arrive = "Stage24NerezzaShipDockArrive"
tt.airstrike_t = "decal_stage_224_flagship_airstrike"
tt.airstrike_vis_flags = F_AREA
tt.airstrike_vis_bans = 0
tt.airstrike_radius = 80
tt.anim_prefixes = {
	idlespawning = "elf3queenshipDef",
	calltideshifters = "elf3queenshipDef",
	leave = "elf3queenshipInandOutDef",
	start = "elf3queenshipInandOutDef",
	airstrike = "elf3queenshipDef"
}
tt.archer_attach_points = {"ArcherQueen"}
tt.cinematic_talk_duration = 3
tt = E:register_t("decal_stage_224_flagship_airstrike", "decal_scripted")
tt.render.sprites[1].prefix = "elf3queenshiptargetDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_DECALS
tt.main_script.update = decal_stage_224_flagship_airstrike_update
tt.strike_delay = fts(165)
tt.strike_duration = fts(14)
tt.impacts = 11
tt.spread = v(55, 40)
tt.damage_min = 150
tt.damage_max = 207
tt.damage_type = DAMAGE_PHYSICAL
tt.radius = 80
tt.vis_flags = F_AREA
tt.vis_bans = 0
tt.arrow_fx = "fx_stage_224_airstrike_arrow"
tt.stuck_arrow_fx = "fx_stage_224_airstrike_stuck_arrow"
tt.sound_signal = "Stage24NerezzaShipVolleySignal"
tt.sound_cast = "Stage24NerezzaShipVolleyCast"
tt.sound_impact = "Stage24NerezzaShipVolleyImpact"
tt = E:register_t("decal_stage_224_faro", "decal_scripted")

E:add_comps(tt, "ui")
tt.render.sprites[1].prefix = "stage224_faroDef"
tt.render.sprites[1].name = "startidle"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].scale = vv(0.9)
tt.main_script.update = decal_stage_224_faro_update
tt.ui.can_click = false
tt.ui.click_rect = r(-75, -40, 150, 290)
tt.cooldown = 80
tt.damage_min = 75
tt.damage_max = 75
tt.damage_type = DAMAGE_TRUE
tt.mod_stun = "mod_stage_224_lighthouse_stun"
tt.mod_stun_boss = "mod_stage_224_lighthouse_stun_boss"
tt.removed_mods = {
	mod_twilight_avenger_last_service_kr6 = true,
	mod_twilight_scourger_lash_kr6 = true
}
tt.vis_flags = F_AREA
tt.vis_bans = 0
tt.hit_delay = fts(24)
tt.shoot_fx = "fx_stage_224_faro_shoot"
tt.shoot_pos = v(531.6, 503.6)
tt.light_start_delay = fts(20)
tt.light_expand_duration = fts(37)
tt.light_offset = v(-6.7, 207.8)
tt.light_radius = 960
tt.storm_spawner_t = "aura_twilight_tideshifter_storm"
tt.storm_clouds_t = {
	decal_twilight_tideshifter_storm = true,
	decal_twilight_tideshifter_storm_transparent = true
}
tt.storm_auras_t = {
	aura_twilight_tideshifter_storm_damage = true,
	aura_twilight_tideshifter_storm_heal = true
}
tt.sound_activation = "Stage24LighthouseBlastCast"
tt.sound_recover = "Stage24LighthouseRechargeCast"
tt.sound_recover_lead = 0.5

for _, d in ipairs({{"ship_1", "elf3intro", "loop", Z_OBJECTS, 130}, {"ship_2", "elf3intro2", "loop", Z_OBJECTS, 470, {"Archer1"}}, {"bridge_1", "elf3intro3", "idle", Z_OBJECTS, 560}, {"ship_3", "elf3intro4", "loop", Z_OBJECTS, 570, {"Archer1"}, "decal_stage_224_mask_7_ship"}, {"bridge_2", "elf3intro5", "idle", Z_DECALS + 1}}) do
	tt = E:register_t("decal_stage_224_intro_" .. d[1], "decal_scripted")
	tt.render.sprites[1].prefix = d[2] .. "Def"
	tt.render.sprites[1].name = d[3]
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].z = d[4]
	tt.render.sprites[1].sort_y_offset = d[5] and d[5] - 384
	tt.main_script.update = decal_stage_224_intro_update
	tt.idle_animation = d[3]
	tt.play_intro = false
	tt.intro_skip = 0
	tt.archer_attach_points = d[6]
	tt.idle_hide_template = d[7]
end

for i, d in ipairs({{
	bridge_offset = v(0, 0)
}, {
	bridge_offset = v(0, -5.2)
}}) do
	tt = E:register_t("decal_stage_224_ship_" .. i, "decal_scripted")

	E:add_comps(tt, "events")
	tt.render.sprites[1].prefix = "elf3enemyship" .. i .. "Def"
	tt.render.sprites[1].name = "idlespawning"
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].hidden = true
	tt.render.sprites[1].z = Z_OBJECTS
	tt.render.sprites[1].sort_y_offset = -284
	tt.render.sprites[2] = E:clone_c("sprite")
	tt.render.sprites[2].prefix = "elf3enemyship" .. i .. "bridgeDef"
	tt.render.sprites[2].name = "idlespawning"
	tt.render.sprites[2].exo = true
	tt.render.sprites[2].hidden = true
	tt.render.sprites[2].offset = d.bridge_offset
	tt.render.sprites[2].z = Z_DECALS + 8
	tt.main_script.update = decal_stage_224_ship_update
	tt.events.list[1].name = "ship_arrive"
	tt.events.list[1].on_event = decal_stage_224_ship_event
	tt.events.list[2] = {}
	tt.events.list[2].name = "ship_leave"
	tt.events.list[2].on_event = decal_stage_224_ship_event
	tt.ship_id = i
	tt.sound_arrive = "Stage24TwilightShipDockArrive"
	tt.sound_ramp_drop = "Stage24IntroCinematicShipDoorSlam"
	tt.sound_ramp_drop_delay = fts(302)
	tt.sound_ramp_up = "Stage24TwilightShipSetSailRampUp"
	tt.sound_depart = "Stage24TwilightShipSetSailDepart"
	tt.archer_attach_points = {"Archer1", "Archer2", "Archer3"}
end

tt = E:register_t("decal_stage_224_ship_archer", "decal_scripted")
tt.render.sprites[1].prefix = "stage224_ship_archer_creep"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].hidden = true
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "stage224_ship_archer_shipmask"
tt.render.sprites[2].animated = false
tt.render.sprites[2].ignore_start = true
tt.render.sprites[2].hidden = true
tt.render.sprites[2].z = Z_OBJECTS
tt.render.sprites[2].track_attach_point = "Archer2"
tt.render.sprites[2].anchor = v(0.7099107142857143, 0.2725925925925926)
tt.main_script.update = decal_stage_224_ship_archer_update
tt.bullet = "bullet_stage_224_ship_archer"
tt.bullet_start_offset = v(17, 26)
tt.shoot_time = fts(4)
tt.attack_cooldown = 4
tt.attack_cooldown_variance = 0.25
tt.fire_delay_max = 1
tt.loops = 4
tt.min_range = 0
tt.max_range = 290
tt.vis_flags = F_RANGED
tt.vis_bans = 0
tt = E:register_t("decal_boss_stage_224_egg", "decal_spider_egg")
tt.render.sprites[1].prefix = "boss_mantis_fx_mantis_egg"
tt.main_script.update = function(this, store)
	U.y_animation_wait(this)
	U.animation_start(this, this.anim_idle, nil, store.tick_ts, true)
	U.y_wait(store, SU.get_difficulty_field_value(store, this.time_to_spawn), function()
		return this.burn
	end)
	U.animation_start(this, this.anim_hatch, nil, store.tick_ts, false)
	U.y_wait(store, this.hatch_spawn_delay)
	if not this.burn then
		S:queue(this.sound_events.hatch)
	end
	local pi = this.path_id
	local ni = P:nearest_nodes(this.pos.x, this.pos.y, {pi}, nil, true)[1][3]
	for i = 1, SU.get_difficulty_field_value(store, this.hatch_amount) do
		if this.burn then
			break
		end
		local e = E:create_entity(this.spawn_e)
		local spi = math.random(2, 3)
		local across = math.random()
		local mid, side = P:node_pos(pi, 1, ni), P:node_pos(pi, spi, ni)
		e.pos.x = mid.x + (side.x - mid.x) * across
		e.pos.y = mid.y + (side.y - mid.y) * across
		e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = pi, across < 0.5 and 1 or spi, ni
		e.spawned_from_egg = true
		e.enemy.gold = 0
		simulation:queue_insert_entity(e)
		ni = math.max(P:get_start_node(pi), ni - 1)
		U.y_wait(store, this.delay_between_spawns)
	end
	U.y_animation_wait(this)
	simulation:queue_remove_entity(this)
end
tt.spawn_e = "enemy_twilight_shredder"
tt.time_to_spawn = {4, 3.5, 3, 2.5}
tt.hatch_amount = {3, 4, 5, 6}
tt.sound_events.hatch = "Stage24BossNerezzaEggLayHatchCast"
tt.sound_events.death = nil
tt = E:register_t("soldier_alleria_cat_stage_224", "soldier_alleria_cat")
tt.info.fn = scripts.soldier_barrack.get_info
tt.health.hp_max = 140
tt.health.armor = 0
tt.health.dead_lifetime = 12
tt.regen.health = 10
tt.motion.max_speed = 80
tt.melee.range = 150
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_min = 10
tt.melee.attacks[1].damage_max = 16
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.reinforcement.duration = 15
tt = E:register_t("hero_stage_224_alleria", "hero_stage_205_alleria")
tt.info.i18n_key = "HERO_STAGE_222_ALLERIA"
tt.health.armor = 0
tt.health.dead_lifetime = 20
tt.health.hp_max = 300
tt.motion.max_speed = 90
tt.regen.health = 24
tt.melee.attacks[1].damage_min = 18
tt.melee.attacks[1].damage_max = 28
tt.melee.attacks[1].cooldown = 1
tt.ranged.attacks[1].bullet = "bullet_alleria_stage_224"
tt.ranged.attacks[1].cooldown = 1
tt.ranged.attacks[1].min_range = 70
tt.ranged.attacks[1].max_range = 200
tt.timed_attacks.list[1].bullet = "bullet_alleria_multishot_stage_224"
tt.timed_attacks.list[1].shots = 5
tt.timed_attacks.list[1].cooldown = 16
tt.timed_attacks.list[1].min_range = 100
tt.timed_attacks.list[1].max_range = 200
tt.timed_attacks.list[1].min_targets = 3
tt.timed_attacks.list[2].entity = "soldier_alleria_cat_stage_224"
tt.sound_events.change_rally_point = "Stage22AlleriaSwiftwindTaunt"
tt.sound_events.respawn = "Stage22AlleriaSwiftwindTaunt"
tt.timed_attacks.list[2].cooldown = 20
tt.timed_attacks.list[2].min_targets = 2
tt = E:register_t("bullet_alleria_stage_224", "bullet_alleria")
tt.bullet.damage_min = 18
tt.bullet.damage_max = 28
tt.bullet.damage_type = DAMAGE_PHYSICAL
tt = E:register_t("bullet_alleria_multishot_stage_224", "bullet_alleria_multishot")
tt.bullet.damage_min = 18
tt.bullet.damage_max = 28
tt.bullet.damage_type = DAMAGE_PHYSICAL
tt = E:register_t("mod_stage_224_lighthouse_stun", "mod_stun")
tt.modifier.duration = 6.5
tt.modifier.vis_flags = bor(F_MOD, F_STUN)
tt.modifier.vis_bans = bor(F_BOSS)
tt = E:register_t("mod_stage_224_lighthouse_stun_boss", "mod_stage_224_lighthouse_stun")
tt.modifier.vis_flags = F_MOD
tt.modifier.vis_bans = 0
tt = E:register_t("bullet_stage_224_ship_archer", "bullet_twilight_harasser")
tt.render.sprites[1].name = "stage224_ship_archer_proyectil"
tt.bullet.hit_fx = "fx_stage_224_ship_archer_hit"
tt.bullet.miss_fx = "decal_stage_224_ship_archer_arrow_miss"
tt.bullet.damage_min = 17
tt.bullet.damage_max = 25
tt.bullet.damage_type = DAMAGE_PHYSICAL
tt = E:register_t("mod_boss_stage_224_whiplash_stun", "mod_stun")
tt.modifier.duration = 4
tt.modifier.vis_flags = bor(F_MOD, F_STUN)
tt.modifier.vis_bans = bor(F_ENEMY)
tt = E:register_t("mod_boss_stage_224_whiplash_bleed", "mod_blood")
tt.dps.damage_every = 0.25
tt.dps.damage_min = 12
tt.dps.damage_max = 12
tt.dps.damage_inc = 0
tt.dps.kill = true
tt.modifier.duration = 5
tt.modifier.vis_flags = bor(F_MOD, F_BLOOD)
tt = E:register_t("mod_boss_stage_224_predator_heal", "modifier")

E:add_comps(tt, "hps")
tt.modifier.duration = fts(1)
tt.modifier.allows_duplicates = true
tt.hps.heal_every = 1
tt.main_script.insert = scripts.mod_hps.insert
tt.main_script.update = scripts.mod_hps.update
