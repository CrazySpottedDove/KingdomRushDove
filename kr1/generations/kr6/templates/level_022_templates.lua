local E = require("entity_db")
local scripts = require("scripts")
local U = require("utils")
local SU = require("script_utils")
local P = require("path_db")
local S = require("sound_db")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local log = require("lib.klua.log"):new("level_022")
local v, r = V.v, V.r
local fts = U.fts
local tt
tt = E:register_t("ps_bullet_stage_222_elf", "particle_system", true)
tt.particle_system.animated = true
tt.particle_system.loop = false
tt.particle_system.name = "elf_stage222_arrow_particle_run"
tt.particle_system.particle_lifetime = {fts(13), fts(13)}
tt.particle_system.emission_rate = 150
tt = E:register_t("fx_stage_222_elf_ranged_hit", "fx", true)
tt.render.sprites[1].prefix = "elf_stage222_ranged_hit"
tt.render.sprites[1].name = "run"
tt = E:register_t("fx_stage_222_elf_melee_hit", "fx", true)
tt.render.sprites[1].prefix = "elf_stage222_melee_hit"
tt.render.sprites[1].name = "run"
tt = E:register_t("decal_stage_222_elf_arrow_miss", "decal_twilight_harasser_arrow_miss", true)
tt.render.sprites[1].prefix = "elf_stage222_arrow_floor_anim"
tt = E:register_t("soldier_alleria_cat_stage_222", "soldier_alleria_cat", true)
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
tt = E:register_t("hero_stage_222_alleria", "hero_stage_205_alleria", true)
tt.info.i18n_key = "HERO_STAGE_222_ALLERIA"
tt.health.armor = 0
tt.health.dead_lifetime = 20
tt.health.hp_max = 300
tt.motion.max_speed = 90
tt.regen.health = 24
tt.melee.attacks[1].damage_min = 18
tt.melee.attacks[1].damage_max = 28
tt.melee.attacks[1].cooldown = 1
tt.ranged.attacks[1].bullet = "bullet_alleria_stage_222"
tt.ranged.attacks[1].cooldown = 1
tt.ranged.attacks[1].min_range = 70
tt.ranged.attacks[1].max_range = 200
tt.timed_attacks.list[1].bullet = "bullet_alleria_multishot_stage_222"
tt.timed_attacks.list[1].shots = 5
tt.timed_attacks.list[1].cooldown = 16
tt.timed_attacks.list[1].min_range = 100
tt.timed_attacks.list[1].max_range = 200
tt.timed_attacks.list[1].min_targets = 3
tt.timed_attacks.list[2].entity = "soldier_alleria_cat_stage_222"
tt.sound_events.change_rally_point = "Stage22AlleriaSwiftwindTaunt"
tt.sound_events.respawn = "Stage22AlleriaSwiftwindTaunt"
tt.timed_attacks.list[2].cooldown = 20
local mask_layers = {
	Z_BACKGROUND_BETWEEN,
	Z_OBJECTS_COVERS + 2,
	Z_BACKGROUND_BETWEEN,
	Z_OBJECTS_COVERS,
	Z_OBJECTS_COVERS + 2,
	Z_OBJECTS_COVERS + 2,
	Z_OBJECTS_COVERS,
	Z_OBJECTS_COVERS,
	Z_OBJECTS,
	Z_OBJECTS_COVERS,
	Z_OBJECTS,
	Z_OBJECTS,
	Z_OBJECTS
}
local mask_offsets = {
	[9] = -39,
	[11] = 263,
	[12] = 237,
	[13] = -289
}
for index, layer in ipairs(mask_layers) do
	local fade = index <= 3 or index == 6
	tt = E:register_t("decal_stage_222_mask_" .. index, fade and "decal_tween" or "decal", true)
	local sprite = tt.render.sprites[1]
	sprite.name = "Stage222_MASK_twilight" .. index
	sprite.animated = false
	sprite.z = layer
	sprite.sort_y_offset = mask_offsets[index] or 0
	if fade then
		tt.tween.disabled = true
		tt.tween.props[1].keys = {{0, 255}, {fts(6), 0}}
	end
end

tt = E:register_t("fx_stage_222_path_explosion_top", "fx", true)
tt.render.sprites[1].prefix = "stage222_path_explosion_topDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].prefix = "stage222_path_stormcaller_topDef"
tt.render.sprites[2].name = "run"
tt.render.sprites[2].exo = true
tt.render.sprites[2].loop = false
tt.render.sprites[2].z = Z_OBJECTS
tt.render.sprites[2].sort_y_offset = 146
tt.render.sprites[3] = E:clone_c("sprite")
tt.render.sprites[3].prefix = "stage222_path_stormcaller_ray_topDef"
tt.render.sprites[3].name = "run"
tt.render.sprites[3].exo = true
tt.render.sprites[3].loop = false
tt.render.sprites[3].z = Z_EFFECTS
tt = E:register_t("fx_stage_222_path_explosion_down", "fx", true)
tt.render.sprites[1].prefix = "stage222_path_explosion_downDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt = E:register_t("decal_stage_222_path_fire_top", "decal", true)
tt.render.sprites[1].prefix = "stage222_path_fire_topDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_BACKGROUND_BETWEEN
tt = E:register_t("decal_stage_222_path_fire_down", "decal", true)
tt.render.sprites[1].prefix = "stage222_path_fire_downDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_BACKGROUND_BETWEEN
tt = E:register_t("decal_stage_222_path_fire_top_up", "decal", true)
tt.render.sprites[1].prefix = "stage222_path_fire_top_upDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 1
tt = E:register_t("decal_stage_222_path_fire_down_up", "decal", true)
tt.render.sprites[1].prefix = "stage222_path_fire_down_upDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 1
tt = E:register_t("decal_stage_222_lamp", "decal_scripted", true)
E:add_comps(tt, "ui")
tt.ui.can_click = true
tt.ui.click_rect = r(-20, 25, 30, 40)
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS
tt.main_script.update = function(this, store)
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.can_click = false
	S:queue("Stage05LampBreak")
	U.y_animation_play(this, "tap", nil, store.tick_ts, 1)
	U.animation_start(this, "idlebreak", nil, store.tick_ts, true)
end
tt.render.sprites[1].prefix = "lampDef"
tt = E:register_t("decal_stage_222_lamp_f", "decal_stage_222_lamp", true)
tt.render.sprites[1].flip_x = true
tt.ui.click_rect = r(-10, 27, 30, 40)
tt = E:register_t("decal_stage_222_elf_archer", "decal_scripted", true)
E:add_comps(tt, "editor", "ui")
tt.render.sprites[1].prefix = "elf_stage222_unit"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 1
tt.vis = nil
tt.ui.can_click = false
tt.ui.can_select = false
tt.ui.click_rect = r(-30, -8, 90, 52)
tt.attack_range = 275
tt.attack_cooldown = 2
tt.walk_path_id = 1
tt.walk_subpath_id = 1
tt.walk_node_id = 1
tt.hide_at_wave = 0
tt.harasser_wave = 0
tt.harasser_start_delay = 5
tt.harasser_start_stagger = 3
tt.harasser_fight_duration = 8
tt.harasser_taps = 5
tt.editor.flip = 1
tt.bullet = "bullet_stage_222_elf"
tt.jump_bullet = "bullet_stage_222_elf_jump"
tt.jump_height = 30
tt.walker_t = "soldier_stage_222_elf_walker"
tt.bullet_start_offset = v(0, 21)
tt.shoot_time = fts(11)
tt.face_reset_time = 3
tt.sound_in = "Stage22ElfReinforcementsEnter"
tt.sound_harasser_in = "EnemyTwilightHarasserTeleportCast"
tt.sound_harasser_death = "EnemyTwilightElfSmallDeath"
tt.sound_harasser_death_time = fts(13)
tt.sound_elf_death = "EnemyTwilightElfSmallDeath"
tt.sound_elf_death_time = fts(10)
tt.sound_harasser_out_time = fts(32)
tt.main_script.update = function(this, store)
	local s = this.render.sprites[1]
	local attack_ts = 0
	local face_x = this.editor.flip > 0
	s.hidden = true
	this._visible = false
	local bt = E:get_template(this.bullet).bullet
	local flight_time = 2 * math.sqrt(2 * bt.fixed_height * -bt.g) / -bt.g
	local function find_target(lead_time)
		return U.find_foremost_enemy(store, this.pos, 0, this.attack_range, lead_time, F_RANGED, 0)
	end
	local function faces_left(target, lead_time)
		return target.pos.x + target.motion.speed.x * lead_time < this.pos.x
	end
	while true do
		if not this._harass_ts and this.harasser_wave > 0 and store.wave_group_number >= this.harasser_wave then
			this._harass_ts = store.tick_ts + this.harasser_start_delay + U.frandom(0, this.harasser_start_stagger)
		end
		if this._want == "show" and (this._visible or this._defeated) then
			this._want = nil
		elseif this._want == "show" then
			this._want = nil
			s.hidden = nil
			s.flip_x = face_x
			S:queue(this.sound_in)
			U.y_animation_play(this, "in", s.flip_x, store.tick_ts, 1)
			U.animation_start(this, "idle", s.flip_x, store.tick_ts, true)
			this._visible = true
			attack_ts = store.tick_ts
		elseif this._want == "jump" then
			this._want = nil
			if this._visible then
				this._visible = false
				local pi, spi, ni = this.walk_path_id, this.walk_subpath_id, this.walk_node_id
				local valid = P:is_node_valid(pi, ni)
				local land_pos = valid and P:node_pos(pi, spi, ni)
				if valid then
					s.flip_x = land_pos.x < this.pos.x
				end
				U.y_animation_play(this, "jump_in", s.flip_x, store.tick_ts, 1)
				if not valid then
					log.error("stage 22 elf walker: invalid path/node %s/%s for archer %s", pi, ni, this.id)
				else
					local w = E:create_entity(this.walker_t)
					w.nav_path.pi, w.nav_path.spi, w.nav_path.ni = pi, spi, ni
					local b = E:create_entity(this.jump_bullet)
					b.bullet.from = V.vclone(this.pos)
					b.bullet.to = V.vclone(land_pos)
					b.bullet.hit_payload = w
					local dx, dy = land_pos.x - this.pos.x, land_pos.y - this.pos.y
					local g = b.bullet.g
					local apex = math.max(dy, 0) + math.max(this.jump_height, math.abs(dx) / 4)
					local vy = math.sqrt(2 * -g * apex)
					b.bullet.flight_time = (vy + math.sqrt(vy * vy + 2 * g * dy)) / -g
					b.pos = V.vclone(this.pos)
					b.render.sprites[1].ts = store.tick_ts
					b.render.sprites[1].flip_x = s.flip_x
					w.render.sprites[1].flip_x = s.flip_x
					simulation:queue_insert_entity(b)
				end
				coroutine.yield()
				s.hidden = true
			end
		elseif this._visible and this._harass_ts and store.tick_ts >= this._harass_ts then
			this._harass_ts = math.huge
			this._harassing = true
			this._visible = false
			S:queue(this.sound_harasser_in)
			U.y_animation_play(this, "harraser_in", face_x, store.tick_ts, 1)
			U.animation_start(this, "harraser_fight", face_x, store.tick_ts, true)
			local cr = this.ui.click_rect
			if face_x then
				cr.pos.x = -cr.pos.x - cr.size.x
			end
			this.ui.clicked = nil
			this.ui.can_click = true
			local taps, end_ts = 0, store.tick_ts + this.harasser_fight_duration
			while taps < this.harasser_taps and end_ts > store.tick_ts do
				if this.ui.clicked then
					this.ui.clicked = nil
					taps = taps + 1
				end
				coroutine.yield()
			end
			this.ui.can_click = false
			this._harassing = nil
			if taps >= this.harasser_taps then
				this._saved = true
				this._visible = true
				U.animation_start(this, "elf_win", face_x, store.tick_ts, false)
				U.y_wait(store, this.sound_harasser_death_time)
				S:queue(this.sound_harasser_death)
				while not U.animation_finished(this) do
					coroutine.yield()
				end
				U.animation_start(this, "idle", face_x, store.tick_ts, true)
				attack_ts = store.tick_ts
			else
				this._defeated = true
				U.animation_start(this, "harraser_win", face_x, store.tick_ts, false)
				U.y_wait(store, this.sound_elf_death_time)
				S:queue(this.sound_elf_death)
				U.y_wait(store, this.sound_harasser_out_time - this.sound_elf_death_time)
				S:queue(this.sound_harasser_in)
				while not U.animation_finished(this) do
					coroutine.yield()
				end
				s.hidden = true
			end
		elseif this._visible and store.tick_ts - attack_ts >= this.attack_cooldown then
			local target = find_target(this.shoot_time + flight_time)
			if target then
				attack_ts = store.tick_ts
				local af = faces_left(target, this.shoot_time + flight_time)
				U.animation_start(this, "attack", af, store.tick_ts, false)
				U.y_wait(store, this.shoot_time)
				if not store.entities[target.id] or target.health.dead then
					target = find_target(flight_time)
					if target then
						af = faces_left(target, flight_time)
						s.flip_x = af
					end
				end
				if target then
					local b = E:create_entity(this.bullet)
					b.pos.x = this.pos.x + (af and -1 or 1) * this.bullet_start_offset.x
					b.pos.y = this.pos.y + this.bullet_start_offset.y
					b.bullet.from = V.vclone(b.pos)
					b.bullet.to = V.v(target.pos.x + target.unit.hit_offset.x, target.pos.y + target.unit.hit_offset.y)
					b.bullet.target_id = target.id
					b.bullet.source_id = this.id
					simulation:queue_insert_entity(b)
				end
				while not U.animation_finished(this) do
					coroutine.yield()
				end
				U.animation_start(this, "idle", af, store.tick_ts, true)
			end
		end
		if this._visible and s.flip_x ~= face_x and store.tick_ts - attack_ts >= this.face_reset_time then
			U.animation_start(this, "idle", face_x, store.tick_ts, true)
		end
		coroutine.yield()
	end
end
tt = E:register_t("decal_stage_222_elf_trigger", "decal_scripted", true)
E:add_comps(tt, "editor", "ui")
tt.render.sprites[1].prefix = "elfosstage222hornDef"
tt.render.sprites[1].name = "closed"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 3
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].prefix = "elfosstage222horn_bubbleDef"
tt.render.sprites[2].name = "in"
tt.render.sprites[2].exo = true
tt.render.sprites[2].hidden = true
tt.render.sprites[2].z = Z_OBJECTS_COVERS + 3
tt.ui.can_click = false
tt.ui.can_select = false
tt.ui.click_rect = r(348, 156, 116, 80)
tt.idle_anim_cooldown = 6
tt.idle_anim_in_duration = fts(8)
tt.idle_anim_loop_duration = fts(72)
tt.idle_anim_out_duration = fts(16)
tt.sound_door_open = "Stage22ElfReinforcementsDoorOpen"
tt.sound_horn = "Stage22ElfReinforcementsHornCast"
tt.sound_horn_delay = fts(18)
tt.main_script.update = function(this, store)
	local sb = this.render.sprites[2]
	this.ui.can_click = false
	local function y_wait_clicked(duration)
		local ts = store.tick_ts
		while duration > store.tick_ts - ts do
			if this.ui.clicked then
				return true
			end
			coroutine.yield()
		end
		return false
	end
	local function start_both(name_elf, name_bubble, loop)
		U.animation_start(this, name_elf, nil, store.tick_ts, loop, 1, true)
		U.animation_start(this, name_bubble, nil, store.tick_ts, loop, 2, true)
	end
	while true do
		while this._want ~= "show" do
			coroutine.yield()
		end
		this._want = nil
		S:queue(this.sound_door_open)
		U.y_animation_play(this, "enteropen", nil, store.tick_ts, 1, 1)
		this.ui.clicked = nil
		this.ui.can_click = true
		while true do
			U.animation_start(this, "openidle", nil, store.tick_ts, true, 1)
			if y_wait_clicked(this.idle_anim_cooldown) then
				break
			end
			sb.hidden = false
			start_both("in_loop", "in", false)
			if y_wait_clicked(this.idle_anim_in_duration) then
				break
			end
			start_both("loop", "loop", true)
			if y_wait_clicked(this.idle_anim_loop_duration) then
				break
			end
			start_both("out_loop", "out", false)
			if y_wait_clicked(this.idle_anim_out_duration) then
				break
			end
			sb.hidden = true
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		sb.hidden = true
		local controller = store.entities[this.controller_id]
		if controller then
			controller._tapped = true
		end
		S:queue(this.sound_horn, {
			delay = this.sound_horn_delay
		})
		U.y_animation_play(this, "activate", nil, store.tick_ts, 1, 1)
		U.animation_start(this, "closed", nil, store.tick_ts, false, 1)
	end
end
tt = E:register_t("soldier_stage_222_elf_walker", "soldier_militia", true)
E:add_comps(tt, "nav_path", "ranged", "tween")
tt.health.hp_max = 130
tt.health.hp = 130
tt.health.armor = 0.2
tt.health_bar.offset = v(0, 34)
tt.info.portrait = "kr6_info_portraits_soldiers_0076"
tt.info.random_name_format = "SOLDIER_STAGE_222_ELF_WALKER_%i_NAME"
tt.info.random_name_count = 8
tt.info.fn = scripts.soldier_barrack.get_info
tt.main_script.insert = scripts.soldier_reinforcement.insert
tt.main_script.update = function(this, store)
	local brk, sta
	local np = this.nav_path
	this.nav_rally.pos:copy(this.pos)
	this.nav_rally.center:copy(this.pos)
	local next_pos = P:next_entity_node(this, store.tick_length) or V.vclone(this.pos)
	if this._spawn_idle then
		U.animation_start(this, "idle", nil, store.tick_ts, true)
	else
		this.health.invulnerable = true
		U.y_animation_play(this, "jump_out", nil, store.tick_ts, 1)
		this.health.invulnerable = false
	end
	::label_2013_0::
	while true do
		if this.health.dead then
			this.health.hp = 0
			SU.remove_modifiers(store, this)
			SU.y_soldier_death(store, this)
			U.y_wait(store, this.health.dead_lifetime - this.tween.props[1].keys[2][1])
			this.tween.reverse = true
			this.tween.ts = store.tick_ts
			this.tween.disabled = false
			return
		end
		if this.unit.is_stunned then
			U.animation_start(this, "idle", nil, store.tick_ts, true)
		else
			brk, sta = SU.y_soldier_melee_block_and_attacks(store, this)
			if not brk and sta == A_NO_TARGET then
				brk, sta = SU.y_soldier_ranged_attacks(store, this)
				if not brk and sta ~= A_DONE then
					U.set_destination(this, next_pos)
					do
						local an, af = U.animation_name_facing_point(this, "walk", this.motion.dest)
						U.animation_start(this, an, af, store.tick_ts, true)
					end
					U.walk(this, store.tick_length)
					this.nav_rally.pos:copy(this.pos)
					this.nav_rally.center:copy(this.pos)
					coroutine.yield()
					next_pos = P:next_entity_node(this, store.tick_length)
					do
						local cpi = np.dir > 0 and np.ni == #P:path(np.pi) and P:get_next_pi(np.pi)
						if cpi then
							local _, _, ni = unpack(P:nearest_nodes(this.pos.x, this.pos.y, {cpi})[1])
							np.pi, np.ni, np.dir = cpi, ni, -1
							next_pos = P:node_pos(np.pi, np.spi, np.ni)
						elseif not next_pos or np.dir < 0 and not P:is_node_valid(np.pi, np.ni + np.dir) then
							this.health.hp = 0
							SU.remove_modifiers(store, this)
							SU.y_reinforcement_fade_out(store, this)
							simulation:queue_remove_entity(this)
							return
						end
					end
					goto label_2013_0
				end
			end
		end
		coroutine.yield()
	end
end
tt.motion.max_speed = 50
tt.nav_path.dir = -1
tt.nav_grid = nil
tt.melee.attacks[1].animation = "attack_melee"
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_min = 12
tt.melee.attacks[1].damage_max = 20
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].hit_time = fts(14)
tt.melee.attacks[1].hit_fx = "fx_stage_222_elf_melee_hit"
tt.ranged.attacks[1].animation = "attack"
tt.ranged.attacks[1].bullet = "bullet_stage_222_elf"
tt.ranged.attacks[1].bullet_start_offset = {v(0, 27)}
tt.ranged.attacks[1].cooldown = 1.5
tt.ranged.attacks[1].min_range = 60
tt.ranged.attacks[1].max_range = 160
tt.ranged.attacks[1].shoot_time = fts(11)
tt.ranged.attacks[1].filter_fn = function(entity, origin)
	local np = entity.nav_path
	return np.dir > 0 or P:is_node_valid(np.pi, np.ni, NF_RANGE)
end
tt.render.sprites[1].prefix = "elf_stage222_unit"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].anchor = v(0.5, 0.5)
tt.tween.disabled = true
tt.tween.remove = true
tt.tween.props[1].keys = {{0, 0}, {0.5, 255}}
tt.tween.props[1].loop = false
tt.tween.props[1].name = "alpha"
tt.unit.hit_offset = v(0, 16)
tt.unit.mod_offset = v(0, 15)
tt = E:register_t("controller_stage_222_elves", nil, true)
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	local archers, trigger = {}
	local walker_spawn_ts = {}
	local harassed_count, saved_count = 0, 0
	for _, e in pairs(store.entities) do
		if e.template_name == this.archer_t then
			table.insert(archers, e)
			if e.harasser_wave > 0 then
				harassed_count = harassed_count + 1
			end
		elseif e.template_name == this.trigger_t then
			trigger = e
		end
	end
	local function schedule_archers()
		local appear_ts = store.tick_ts + U.frandom(this.archer_appear_cooldown_min, this.archer_appear_cooldown_max)
		for _, a in pairs(archers) do
			a._appear_ts = appear_ts + U.frandom(0, this.archer_appear_stagger)
		end
	end
	while store.wave_group_number < 1 do
		coroutine.yield()
	end
	schedule_archers()
	if trigger then
		trigger.controller_id = this.id
		trigger._appear_ts = store.tick_ts + this.trigger_cooldown
	end
	while true do
		for i, a in pairs(archers) do
			if not store.entities[a.id] then
				archers[i] = nil
			else
				if a._saved then
					a._saved = nil
					saved_count = saved_count + 1
					if saved_count == harassed_count then
						signal.emit(this.signal_all_saved)
					end
				end
				if this._appear_hold then
					if a._appear_ts and store.tick_ts >= a._appear_ts then
						a._appear_ts = nil
						a._appear_held = true
					end
				elseif a._appear_held then
					a._appear_held = nil
					a._appear_ts = store.tick_ts + this.archer_appear_hold_delay + U.frandom(0, this.archer_appear_stagger)
				end
				if a._appear_ts and store.tick_ts >= a._appear_ts then
					a._appear_ts = nil
					a._want = "show"
				end
				if a._jump_ts and store.tick_ts >= a._jump_ts then
					a._jump_ts = nil
					if a._visible then
						a._want = "jump"
					end
				end
			end
		end
		if trigger and trigger._appear_ts and store.tick_ts >= trigger._appear_ts then
			trigger._appear_ts = nil
			trigger._want = "show"
		end
		for i, ts in pairs(walker_spawn_ts) do
			if ts <= store.tick_ts then
				walker_spawn_ts[i] = nil
				local sp = this.walker_spawns[i]
				local w = E:create_entity(this.walker_t)
				w.pos = V.vclone(sp.pos)
				w.nav_path.pi, w.nav_path.spi, w.nav_path.ni = sp.pi, sp.spi, 1
				w.nav_path.dir = 1
				w._spawn_idle = true
				simulation:queue_insert_entity(w)
			end
		end
		if this._tapped then
			this._tapped = nil
			local first_jump_ts = math.huge
			local jumpers = {}
			for _, a in pairs(archers) do
				if not a._harassing and not a._defeated then
					table.insert(jumpers, a)
				end
			end
			local slot = 0
			for _, a in ipairs(table.random_order(jumpers) or jumpers) do
				a._jump_ts = store.tick_ts + this.jump_delay + slot * this.jump_interval + U.frandom(0, this.jump_stagger)
				if a._visible then
					first_jump_ts = math.min(first_jump_ts, a._jump_ts)
					slot = slot + 1
				end
			end
			local window = math.max(slot, 1) * this.jump_interval
			for i = 1, this.walker_spawns_enabled and #this.walker_spawns or 0 do
				walker_spawn_ts[i] = store.tick_ts + this.jump_delay + U.frandom(0, window)
				first_jump_ts = math.min(first_jump_ts, walker_spawn_ts[i])
			end
			if first_jump_ts < math.huge then
				S:queue(this.sound_warcry, {
					delay = first_jump_ts - store.tick_ts + this.sound_warcry_delay
				})
			end
			schedule_archers()
			if trigger then
				trigger._appear_ts = store.tick_ts + this.trigger_cooldown
			end
		end
		coroutine.yield()
	end
end
tt.archer_t = "decal_stage_222_elf_archer"
tt.trigger_t = "decal_stage_222_elf_trigger"
tt.walker_t = "soldier_stage_222_elf_walker"
tt.walker_spawns_enabled = true
tt.walker_spawns = {{
	spi = 1,
	pi = 6,
	pos = v(619, 639)
}, {
	spi = 1,
	pi = 7,
	pos = v(215, 664)
}, {
	spi = 1,
	pi = 8,
	pos = v(781, 115)
}}
tt.jump_delay = 1
tt.jump_interval = 0.35
tt.jump_stagger = 0.15
tt.archer_appear_cooldown_min = 15
tt.archer_appear_cooldown_max = 30
tt.archer_appear_stagger = 3
tt.archer_appear_hold_delay = 2
tt.trigger_cooldown = 55
tt.sound_warcry = "Stage22ElfReinforcementsWarcry"
tt.sound_warcry_delay = 0.5
tt.signal_all_saved = "tower-defense-stage222"
tt = E:register_t("bullet_alleria_stage_222", "bullet_alleria", true)
tt.bullet.damage_min = 18
tt.bullet.damage_max = 28
tt.bullet.damage_type = DAMAGE_PHYSICAL
tt = E:register_t("bullet_alleria_multishot_stage_222", "bullet_alleria_multishot", true)
tt.bullet.damage_min = 18
tt.bullet.damage_max = 28
tt.bullet.damage_type = DAMAGE_PHYSICAL
tt = E:register_t("bullet_stage_222_elf", "arrow5_fixed_height", true)
tt.render.sprites[1].name = "elf_stage222_arrow"
tt.bullet.fixed_height = 30
tt.bullet.g = -1000
tt.bullet.pop = {"pop_archer"}
tt.bullet.hide_radius = 1
tt.bullet.prediction_error = false
tt.bullet.predict_target_pos = true
tt.bullet.miss_decal = nil
tt.bullet.miss_fx = "decal_stage_222_elf_arrow_miss"
tt.bullet.hit_fx = "fx_stage_222_elf_ranged_hit"
tt.bullet.particles_name = "ps_bullet_stage_222_elf"
tt.bullet.damage_min = 17
tt.bullet.damage_max = 25
tt.bullet.damage_type = DAMAGE_PHYSICAL
tt = E:register_t("bullet_stage_222_elf_jump", "bomb", true)
tt.bullet.g = -1500
tt.bullet.rotation_speed = nil
tt.bullet.hide_radius = nil
tt.main_script.insert = scripts.bomb.insert
tt.main_script.update = function(this, store)
	local b = this.bullet
	local apex_time = -b.speed.y / b.g
	local sprite = this.render.sprites[1]
	while store.tick_ts - b.ts < b.flight_time do
		local t = store.tick_ts - b.ts
		this.pos.x, this.pos.y = SU.position_in_parabola(t, b.from, b.speed, b.g)
		if t >= apex_time and sprite.name == "air_up" then
			U.animation_start(this, "air_down", sprite.flip_x, store.tick_ts, false)
		end
		coroutine.yield()
	end
	local walker = b.hit_payload
	walker.pos = b.to
	simulation:queue_insert_entity(walker)
	simulation:queue_remove_entity(this)
end
tt.render.sprites[1].prefix = "elf_stage222_unit"
tt.render.sprites[1].name = "air_up"
tt.render.sprites[1].animated = true
tt.render.sprites[1].loop = false
tt.render.sprites[1].anchor = v(0.5, 0.5)
