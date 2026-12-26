local shoutbox = require("shoutbox")
local E = require("entity_db")
local scripts = require("scripts")
local U = require("utils")
local SU = require("script_utils")
local P = require("path_db")
local GR = require("grid_db")
local S = require("sound_db")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local v, vv, r = V.v, V.vv, V.r
local fts = U.fts

local function update_plants(this, store)
	while true do
		U.y_animation_play(this, "in", nil, store.tick_ts, 1)
		U.y_wait(store, U.frandom(this.loop_wait_min, this.loop_wait_max))
	end
end

local tt = E:register_t("decal_stage_223_light", "decal")
tt.render.sprites[1].prefix = "stage223_lightDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].animated = true
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS_SKY + 1

tt = E:register_t("decal_stage_223_plants_01", "decal_scripted")
tt.render.sprites[1].prefix = "stage223_plants_01Def"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS_SKY + 1
tt.main_script.update = update_plants
tt.loop_wait_min = 2
tt.loop_wait_max = 4

tt = E:register_t("decal_stage_223_plants_02", "decal_scripted")
tt.render.sprites[1].prefix = "stage223_plants_02Def"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS_SKY - 1
tt.main_script.update = update_plants
tt.loop_wait_min = 2
tt.loop_wait_max = 4

tt = E:register_t("decal_stage_223_wisps", "decal")
tt.render.sprites[1].prefix = "stage223_wispsDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].animated = true
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("decal_stage_223_druid_heal_fx", "decal_tween")
tt.render.sprites[1].loop = true
tt.render.sprites[1].z = Z_DECALS
tt.tween.props[1].name = "alpha"
tt.tween.props[1].keys = {{0, 0}, {0.5, 255}, {2.5, 255}, {3, 0}}

tt = E:register_t("fx_stage_223_druid_heal_decal", "decal_stage_223_druid_heal_fx")
tt.render.sprites[1].prefix = "stage223_decalDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_DECALS - 2

tt = E:register_t("decal_stage_223_druid_heal_rune", "decal_stage_223_druid_heal_fx")
tt.render.sprites[1].prefix = "mecanica_druida_decal_healing"
tt.render.sprites[1].name = "loop"

tt = E:register_t("fx_stage_223_druid_heal_aura", "decal_stage_223_druid_heal_fx")
tt.render.sprites[1].prefix = "mecanica_druida_fx_healing"
tt.render.sprites[1].name = "loop"
tt.render.sprites[1].z = Z_DECALS + 1

tt = E:register_t("fx_stage_223_druida_piedra1", "decal_stage_223_druid_heal_fx")
tt.render.sprites[1].name = "fx_stage_223_druida_piedra1"

tt = E:register_t("fx_stage_223_druida_piedra2", "decal_stage_223_druid_heal_fx")
tt.render.sprites[1].name = "fx_stage_223_druida_piedra2"

tt = E:register_t("fx_stage_223_druida_piedra3", "decal_stage_223_druid_heal_fx")
tt.render.sprites[1].name = "fx_stage_223_druida_piedra3"

tt = E:register_t("decal_stage_223_druid_bear_spawn", "decal_tween")
tt.render.sprites[1].name = "mecanica_druida_bear_decal"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_DECALS
tt.tween.props[1].name = "alpha"
tt.tween.props[1].keys = {{0, 0}, {fts(15), 255}, {fts(35), 255}, {fts(50), 0}}

tt = E:register_t("decal_stage_223_druid_path", "decal_tween")
tt.render.sprites[1].prefix = "mecanica_druida_decal_path"
tt.render.sprites[1].name = "loop"
tt.render.sprites[1].z = Z_OBJECTS
tt.tween.props[1].name = "alpha"
tt.tween.props[1].keys = {{0, 0}, {fts(10), 255}, {fts(44), 255}, {fts(54), 0}}

tt = E:register_t("fx_stage_223_druid_menhir_unlock", "fx")
tt.render.sprites[1].name = "fx_stage_223_druid_menhir_unlock"

tt = E:register_t("fx_stage_223_druid_rock_explosion", "fx")
tt.render.sprites[1].prefix = "mecanica_druida_projectil_explosion"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].anchor = v(0.5646108663729809, 0.29142011834319526)
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -15
tt.render.sprites[1].scale = vv(1.15)

tt = E:register_t("decal_stage_223_druid_rock_crater", "decal_tween")
tt.tween.props[1].keys = {{0, 255}, {fts(30) + 1, 255}, {fts(30) + 2.5, 0}}
tt.render.sprites[1].prefix = "mecanica_druida_projectil_decal"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].anchor = v(0.6134020618556701, 0.31829896907216493)
tt.render.sprites[1].animated = true
tt.render.sprites[1].loop = false
tt.render.sprites[1].z = Z_DECALS
tt.render.sprites[1].scale = vv(1.15)

tt = E:register_t("decal_stage_223_druid_rock_shadow", "decal_tween")
tt.tween.remove = false
tt.tween.props[1].keys = {{0, 0}, {fts(6), 0}, {fts(12), 255}}
tt.render.sprites[1].name = "decal_flying_shadow"
tt.render.sprites[1].animated = false

tt = E:register_t("decal_stage_223_panoramix", "decal_scripted")
E:add_comps(tt, "editor")
tt.render.sprites[1].prefix = "panoramix_panoramix"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -40
tt.main_script.update = function(this, store)
	local cut_delay = fts(this.cut_frame - 1)
	local cauldron_delay = fts(this.cauldron_frame - this.cut_frame)
	local result_delay = fts(this.result_frame - 1)
	local queue_delay = fts(this.queue_frame - 1)
	local potion_delay = fts(this.potion_frame - 1)
	local fail_delay = fts(this.fail_sync_frames[1] - this.fail_sync_frames[2])
	local success_delay = fts(this.success_sync_frames[1] - this.success_sync_frames[2])
	this._queue = {}
	this._accepting = true
	local cauldron, druid
	local mushrooms = {}
	for _, e in pairs(store.entities) do
		if e.template_name == this.druid_t then
			druid = e
		elseif e.template_name == this.cauldron_t then
			cauldron = e
		elseif table.contains(this.mushroom_ts, e.template_name) then
			mushrooms[#mushrooms + 1] = e
			e._druid = this
		end
	end
	local solution = table.random_order(mushrooms)
	local picks = {}
	local cauldron_next
	local function update_cauldron()
		if cauldron_next and U.animation_finished(cauldron) then
			U.animation_start(cauldron, cauldron_next, nil, store.tick_ts, true, 1, true)
			cauldron_next = nil
		end
	end
	local function play_cauldron(name, next_name)
		U.animation_start(cauldron, name, nil, store.tick_ts, false)
		cauldron_next = next_name
	end
	local function y_wait(time)
		U.y_wait(store, time, update_cauldron)
	end
	local function y_wait_druid()
		while not U.animation_finished(this) do
			update_cauldron()
			coroutine.yield()
		end
	end
	local function y_wait_anims()
		while not U.animation_finished(this) or cauldron_next do
			update_cauldron()
			coroutine.yield()
		end
	end
	while true do
		local m = table.remove(this._queue, 1)
		if m then
			this._accepting = false
			picks[#picks + 1] = m
			local anim_ts = store.tick_ts
			U.animation_start(this, m.druid_anim, nil, store.tick_ts, false)
			y_wait(cut_delay)
			m._cut = true
			S:queue(this.sound_pickup)
			y_wait(cauldron_delay)
			local step = this.cauldron_steps[#picks]
			play_cauldron(step[1], step[2])
			if #picks == #mushrooms then
				S:queue(step[3])
			end
			if #picks < #mushrooms then
				y_wait(queue_delay - (store.tick_ts - anim_ts))
				this._accepting = true
				y_wait_druid()
				U.animation_start(this, "back_to_idle", nil, store.tick_ts, false)
				y_wait_druid()
				U.animation_start(this, "idle", nil, store.tick_ts, false)
			else
				y_wait(result_delay - (store.tick_ts - anim_ts))
				local right = true
				for i, p in ipairs(picks) do
					if p ~= solution[i] then
						right = false
					end
				end
				picks = {}
				local regrow_delay
				if right then
					U.animation_start(this, "sale_bien", nil, store.tick_ts, false)
					y_wait(success_delay)
					play_cauldron("dorado_bien", "idle_normal")
					y_wait(potion_delay)
					S:queue(this.sound_potion_fling)
					local p = E:create_entity(this.potion)
					p.pos = v(cauldron.pos.x + this.potion_offset.x, cauldron.pos.y + this.potion_offset.y)
					p._target_id = druid.id
					simulation:queue_insert_entity(p)
					y_wait_anims()
					regrow_delay = this.solved_regrow_delay
					local old_solution = solution
					local same
					repeat
						solution = table.random_order(mushrooms)
						same = true
						for i, mm in ipairs(solution) do
							if mm ~= old_solution[i] then
								same = false
							end
						end
					until not same
				else
					U.animation_start(this, "sale_mal", nil, store.tick_ts, false)
					y_wait(fail_delay)
					play_cauldron("dorado_explota", "idle_normal")
					S:queue(this.sound_cauldron_explode, this.sound_cauldron_explode_args)
					y_wait_anims()
					regrow_delay = this.regrow_delay
				end
				U.animation_start(this, "idle", nil, store.tick_ts, false)
				for _, mm in ipairs(mushrooms) do
					mm._regrow_delay = regrow_delay + U.frandom(0, this.regrow_delay_random)
				end
				this._accepting = true
			end
		end
		update_cauldron()
		coroutine.yield()
	end
end
tt.cauldron_t = "decal_stage_223_panoramix_cauldron"
tt.mushroom_ts = {"decal_stage_223_panoramix_mushroom_yellow", "decal_stage_223_panoramix_mushroom_red", "decal_stage_223_panoramix_mushroom_blue"}
tt.cauldron_steps = {{"to_purple", "purple_loop"}, {"purple_splash", "purple_loop"}, {"to_dorado", nil, "Stage23EasterEggGetYourFixCauldronBoil"}}
tt.cut_frame = 8
tt.sound_pickup = "Stage23EasterEggGetYourFixShroomPickup"
tt.sound_potion_fling = "Stage23EasterEggGetYourFixPotionFling"
tt.sound_cauldron_explode = "Stage23EasterEggGetYourFixCauldronExplosionFail"
tt.sound_cauldron_explode_args = {
	delay = fts(35)
}
tt.cauldron_frame = 34
tt.queue_frame = 36
tt.result_frame = 40
tt.potion = "decal_stage_223_panoramix_potion"
tt.druid_t = "tower_stage_223_druid"
tt.potion_frame = 52
tt.fail_sync_frames = {48, 36}
tt.success_sync_frames = {13, 1}
tt.potion_offset = v(0, 21)
tt.regrow_delay = 20
tt.regrow_delay_random = 0.5
tt.solved_regrow_delay = 40

tt = E:register_t("decal_stage_223_panoramix_cauldron", "decal")
E:add_comps(tt, "editor")
tt.render.sprites[1].prefix = "panoramix_caldera"
tt.render.sprites[1].name = "idle_normal"
tt.render.sprites[1].z = Z_OBJECTS

tt = E:register_t("decal_stage_223_panoramix_mushroom", "decal_scripted")
E:add_comps(tt, "ui", "editor")
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].loop = false
tt.render.sprites[1].z = Z_OBJECTS
tt.main_script.update = function(this, store)
	local s = this.render.sprites[1]
	s.hidden = true
	this.ui.can_click = false
	while store.wave_group_number == 0 do
		coroutine.yield()
	end
	U.y_wait(store, this.reveal_delay + U.frandom(0, this.reveal_delay_random))
	s.hidden = false
	U.y_animation_play(this, "grow", nil, store.tick_ts)
	U.animation_start(this, "idle", nil, store.tick_ts, false)
	this.ui.clicked = nil
	this.ui.can_click = true
	local idle_2_ts = store.tick_ts
	local idle_2_cd = U.frandom(this.idle_2_cooldown_min, this.idle_2_cooldown_max)
	while true do
		local tapped = this.ui.clicked
		this.ui.clicked = nil
		if tapped and this._druid._accepting then
			this.ui.can_click = false
			table.insert(this._druid._queue, this)
			while not this._cut do
				coroutine.yield()
			end
			this._cut = nil
			U.animation_start(this, "cut", nil, store.tick_ts, false)
			while not this._regrow_delay do
				coroutine.yield()
			end
			U.y_wait(store, this._regrow_delay)
			this._regrow_delay = nil
			U.y_animation_play(this, "grow", nil, store.tick_ts)
			U.animation_start(this, "idle", nil, store.tick_ts, false)
			this.ui.clicked = nil
			this.ui.can_click = true
			idle_2_ts = store.tick_ts
		elseif s.name == "idle_2" then
			if U.animation_finished(this) then
				U.animation_start(this, "idle", nil, store.tick_ts, false)
				idle_2_ts = store.tick_ts
				idle_2_cd = U.frandom(this.idle_2_cooldown_min, this.idle_2_cooldown_max)
			end
		elseif idle_2_cd < store.tick_ts - idle_2_ts then
			U.animation_start(this, "idle_2", nil, store.tick_ts, false)
		end
		coroutine.yield()
	end
end
tt.ui.click_rect = r(-20, -10, 40, 40)
tt.idle_2_cooldown_min = 3
tt.idle_2_cooldown_max = 8
tt.reveal_delay = 5
tt.reveal_delay_random = 0.5

tt = E:register_t("decal_stage_223_panoramix_mushroom_yellow", "decal_stage_223_panoramix_mushroom")
tt.render.sprites[1].prefix = "panoramix_hongo_amarillo"
tt.druid_anim = "hongo_amarillo"

tt = E:register_t("decal_stage_223_panoramix_mushroom_red", "decal_stage_223_panoramix_mushroom")
tt.render.sprites[1].prefix = "panoramix_hongo_rojo"
tt.druid_anim = "hongo_rojo"

tt = E:register_t("decal_stage_223_panoramix_mushroom_blue", "decal_stage_223_panoramix_mushroom")
tt.render.sprites[1].prefix = "panoramix_hongo_azul"
tt.druid_anim = "hongo_azul"

tt = E:register_t("decal_stage_223_panoramix_potion", "decal_scripted")
tt.render.sprites[1].prefix = "panoramix_potion"
tt.render.sprites[1].name = "projectil"
tt.render.sprites[1].z = Z_BULLETS
tt.main_script.update = function(this, store)
	local druid = store.entities[this._target_id]
	local ps = E:create_entity(this.trail)
	ps.particle_system.track_id = this.id
	simulation:queue_insert_entity(ps)
	local fx, fy = this.pos.x, this.pos.y
	local tx, ty = druid.pos.x + this.target_offset.x, druid.pos.y + this.target_offset.y
	local duration = V.dist(fx, fy, tx, ty) / this.speed
	local h = this.arc_height
	U.y_ease_key(store, this.pos, "x", fx, tx, duration, nil, function(_, phase)
		this.pos.y = fy + (ty - fy) * phase + 4 * h * phase * (1 - phase)
	end)
	ps.particle_system.emit = false
	S:queue(this.sound_hit)
	U.animation_start(this, "explota", nil, store.tick_ts, false)
	local buff = E:create_entity(this.buff_fx)
	buff.pos = V.v(tx, ty)
	buff.render.sprites[1].ts = store.tick_ts
	simulation:queue_insert_entity(buff)
	local hit_ts = store.tick_ts
	druid.attack_cooldown = druid.attack_cooldown * this.attack_cooldown_factor
	SU.insert_tower_damage_factor_buff(druid, this.damage_bonus)
	druid.potion_bonus = this.damage_bonus
	local scale = druid.render.sprites[1].scale
	local base_scale = scale.x
	U.y_ease_keys(store, {scale, scale}, {"x", "y"}, {scale.x, scale.y}, {this.scale, this.scale}, this.scale_duration, {this.scale_easing, this.scale_easing})
	U.y_animation_wait(this)
	this.render.sprites[1].hidden = true
	U.y_wait(store, this.duration - (store.tick_ts - hit_ts))
	druid.attack_cooldown = druid.attack_cooldown / this.attack_cooldown_factor
	SU.remove_tower_damage_factor_buff(druid, this.damage_bonus)
	druid.potion_bonus = nil
	U.y_ease_keys(store, {scale, scale}, {"x", "y"}, {scale.x, scale.y}, {base_scale, base_scale}, this.scale_duration, {this.scale_easing, this.scale_easing})
	simulation:queue_remove_entity(this)
end
tt.speed = 450
tt.arc_height = 120
tt.sound_hit = "Stage23EasterEggGetYourFixPotionDruidBuff"
tt.target_offset = v(0, 25)
tt.trail = "ps_stage_223_panoramix_potion_trail"
tt.buff_fx = "fx_stage_223_panoramix_buff"
tt.attack_cooldown_factor = 0.95
tt.damage_bonus = 0.15
tt.duration = 16
tt.scale = 1.2
tt.scale_duration = 0.4
tt.scale_easing = "quad-in"

tt = E:register_t("ps_stage_223_panoramix_potion_trail", "particle_system")
tt.particle_system.animated = true
tt.particle_system.loop = false
tt.particle_system.name = "panoramix_trail_run"
tt.particle_system.particle_lifetime = {fts(19), fts(19)}
tt.particle_system.emission_rate = 30

tt = E:register_t("fx_stage_223_panoramix_buff", "fx")
tt.render.sprites[1].prefix = "panoramix_buff"
tt.render.sprites[1].name = "run"

tt = E:register_t("controller_stage_223_druid_heal_fx")
E:add_comps(tt, "pos", "main_script")
tt.main_script.update = function(this, store)
	local start_ts = store.tick_ts
	local spawn_ts = store.tick_ts
	local spawn_delay = 0
	local alive = {}
	local keys = E:get_template(this.path_fx).tween.props[1].keys
	local lifetime = keys[#keys][1]
	local co, rmin, rmax = this.path_fx_center_offset, this.path_fx_radius_min, this.path_fx_radius_max
	local cx, cy = this.pos.x + co.x, this.pos.y + co.y
	local ia, ib = rmin, rmin * this.path_fx_aspect_min
	local oa, ob = rmax, rmax * this.path_fx_aspect_max
	for _, hf in ipairs(this.heal_fxs) do
		local fx = E:create_entity(hf.t)
		fx.pos = hf.pos and V.vclone(hf.pos) or V.v(this.pos.x + hf.offset.x, this.pos.y + hf.offset.y)
		fx.render.sprites[1].ts = store.tick_ts
		simulation:queue_insert_entity(fx)
	end
	while store.tick_ts - start_ts < this.duration do
		for i = #alive, 1, -1 do
			if lifetime <= store.tick_ts - alive[i].ts then
				table.remove(alive, i)
			end
		end
		if spawn_delay <= store.tick_ts - spawn_ts then
			spawn_ts = store.tick_ts
			spawn_delay = U.frandom(this.path_fx_delay_min, this.path_fx_delay_max)
			local x, y, best = 0, 0, -1
			for _ = 1, this.path_fx_candidates do
				local dx, dy
				repeat
					local angle, radius = 2 * math.pi * math.random(), math.sqrt(math.random())
					dx, dy = radius * math.cos(angle) * oa, radius * math.sin(angle) * ob
				until (dx / ia) ^ 2 + (dy / ib) ^ 2 > 1
				local d2 = math.huge
				for _, p in ipairs(alive) do
					d2 = math.min(d2, V.dist2(cx + dx, cy + dy, p.x, p.y))
				end
				if d2 > best then
					x, y, best = cx + dx, cy + dy, d2
				end
			end
			table.insert(alive, {
				x = x,
				y = y,
				ts = store.tick_ts
			})
			local fx = E:create_entity(this.path_fx)
			fx.pos = V.v(x, y)
			fx.render.sprites[1].ts = store.tick_ts
			simulation:queue_insert_entity(fx)
		end
		coroutine.yield()
	end
	simulation:queue_remove_entity(this)
end
tt.duration = 3
tt.heal_fxs = {{
	t = "decal_stage_223_druid_heal_rune",
	offset = v(0, 0)
}, {
	t = "fx_stage_223_druid_heal_aura",
	offset = v(0, 0)
}, {
	t = "fx_stage_223_druid_heal_decal",
	pos = v(512, 384)
}, {
	t = "fx_stage_223_druida_piedra1",
	pos = v(369, 446)
}, {
	t = "fx_stage_223_druida_piedra2",
	pos = v(506, 543)
}, {
	t = "fx_stage_223_druida_piedra3",
	pos = v(633, 441)
}}
tt.path_fx = "decal_stage_223_druid_path"
tt.path_fx_delay_min = 0.05
tt.path_fx_delay_max = 0.1
tt.path_fx_candidates = 10
tt.path_fx_center_offset = v(0, -60)
tt.path_fx_radius_min = 280
tt.path_fx_radius_max = 380
tt.path_fx_aspect_min = 0.6
tt.path_fx_aspect_max = 0.7

tt = E:register_t("tower_stage_223_druid", "tower")
tt.tower.can_hover = false
E:add_comps(tt, "vis", "powers", "attacks", "barrack")
tt.tower.kind = nil
tt.tower.type = "stage_223_druid"
tt.tower.range_offset = v(0, -50)
tt.tower.menu_offset = v(0, 70)
tt.tower.can_be_sold = false
tt.tower.can_be_mod = false
tt.info.fn = function(this)
	local pow_a = this.powers.skill_a
	local b = E:get_template(this.bullet).bullet
	local min, max = b.damage_min, b.damage_max
	if pow_a.level > 0 then
		min, max = pow_a.damage_min[pow_a.level], pow_a.damage_max[pow_a.level]
	end
	local df = this.tower.damage_factor
	return {
		type = STATS_TYPE_TOWER,
		damage_min = math.ceil(min * df),
		damage_max = math.ceil(max * df),
		damage_type = b.damage_type,
		range = this.attacks.range,
		cooldown = this.attack_cooldown
	}
end
tt.info.portrait = "kr6_info_portraits_towers_0040"
tt.powers.skill_a = E:clone_c("power")
tt.powers.skill_a.price_base = 200
tt.powers.skill_a.price_inc = 200
tt.powers.skill_a.max_level = 2
tt.powers.skill_a.damage_min = {70, 90}
tt.powers.skill_a.damage_max = {96, 126}
tt.powers.skill_a.heal_cooldown_factor = {0.9, 0.8}
tt.powers.skill_b = E:clone_c("power")
tt.powers.skill_b.price_base = 200
tt.powers.skill_b.price_inc = 200
tt.powers.skill_b.max_level = 2
tt.barrack.rally_range = 2000
tt.barrack.has_door = false
tt.barrack.max_soldiers = 1
tt.barrack.rally_fn = function(this)
	local ba = this.barrack
	local bear = ba.soldiers[1]
	if bear then
		bear.nav_rally.pos:copy(ba.rally_pos)
		bear.nav_rally.center:copy(ba.rally_pos)
		bear.nav_rally.new = true
		bear.nav_grid.waypoints = GR:find_waypoints(bear.pos, nil, ba.rally_pos, bear.nav_grid.valid_terrains, true) or {}
	end
	signal.emit("rally-point-changed", this)
end
tt.render.sprites[1].prefix = "mecanica_druida_druida"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].animated = true
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.attack = {"attack_up", "attack_down"}
tt.render.sprites[1].anchor = v(0.34991119005328597, 0.36492890995260663)
tt.render.sprites[1].scale = vv(1)
tt.render.sprites[1].z = Z_OBJECTS
tt.main_script.update = function(this, store)
	local pow_a = this.powers.skill_a
	local pow_b = this.powers.skill_b
	local ba = this.barrack
	local bears = ba.soldiers
	local bear_type
	local damage_min, damage_max
	local heal_cd_factor = 1
	local attack_ts = store.tick_ts
	local heal_ts = store.tick_ts
	local heal_cd = this.heal_cooldown
	local idle_taunt_ts = store.tick_ts
	local idle_taunt_cd = U.frandom(this.idle_taunt_cooldown_min, this.idle_taunt_cooldown_max)
	local idle_taunt_deck = {}
	local last_idle_taunt
	local intro_taunt_ts = store.tick_ts
	local intro_taunt_done = false
	local range_pos = U.tpos(this)
	local look_pos = V.v(this.pos.x, this.pos.y - 1)
	local target, pred_pos, idle_ts
	local rock_flight_time = E:get_template(this.bullet).bullet.flight_time
	local function find_target(lead)
		return U.find_foremost_enemy(store, range_pos, 0, this.attacks.range, lead, this.vis_flags, this.vis_bans)
	end
	local function landing_pos(target, t)
		local pi = target.nav_path.pi
		local ni = target.nav_path.ni + P:predict_enemy_node_advance(target, t)
		for d = 0, #P:path(pi, 1) do
			if P:is_node_valid(pi, ni - d) then
				return P:node_pos(pi, 1, ni - d)
			elseif P:is_node_valid(pi, ni + d) then
				return P:node_pos(pi, 1, ni + d)
			end
		end
		return V.vclone(target.pos)
	end
	local function face(group, pos, loop)
		local an, af = U.animation_name_facing_point(this, group, pos)
		U.animation_start(this, an, af, store.tick_ts, loop)
		return an
	end
	local function is_injured_ally(e)
		return not table.contains(this.heal_excluded_templates, e.template_name) and not e.health.dead and not e.pending_removal and e.health.hp < e.health.hp_max and band(e.vis.bans, F_MOD) == 0
	end
	local function unlock_layer(power_name, level)
		local ul = this.unlock_layers[power_name][level]
		for _, e in pairs(store.entities) do
			if e.template_name == "decal_background" and e.render.sprites[1].name == ul.name then
				e.render.sprites[1].hidden = false
				break
			end
		end
		S:queue(this.sound_unlock)
		local fx = E:create_entity(this.unlock_fx)
		fx.pos = V.vclone(ul.fx_pos)
		fx.render.sprites[1].ts = store.tick_ts
		simulation:queue_insert_entity(fx)
	end
	local function summon_bear(old)
		local bear = E:create_entity(bear_type)
		bear.soldier.tower_id = this.id
		bears[1] = bear
		if this.potion_bonus then
			SU.insert_unit_damage_factor_by_factor(bear, 1 + this.potion_bonus)
		end
		if old and not old.health.dead then
			bear.pos:copy(old.pos)
			bear.motion.dest:copy(old.motion.dest)
			bear.motion.arrived = old.motion.arrived
			bear.nav_rally.pos:copy(old.nav_rally.pos)
			bear.nav_rally.center:copy(old.nav_rally.center)
			bear.nav_rally.new = old.nav_rally.new
			bear.nav_grid.waypoints = old.nav_grid.waypoints
			bear.render.sprites[1].flip_x = old.render.sprites[1].flip_x
			bear._lvl_up = true
			bear.melee.attacks[1].ts = old.melee.attacks[1].ts
			U.replace_blocker(store, old, bear)
			old._replaced = true
			old.health.dead = true
			simulation:queue_remove_entity(old)
		else
			bear.pos:copy(ba.rally_pos)
			bear.nav_rally.pos:copy(ba.rally_pos)
			bear.nav_rally.center:copy(ba.rally_pos)
			bear._summon = true
		end
		simulation:queue_insert_entity(bear)
	end
	local heal_start_ts, heal_check_ts, heal_healed
	local function check_powers()
		if pow_a.changed then
			pow_a.changed = nil
			unlock_layer("skill_a", pow_a.level)
			damage_min = pow_a.damage_min[pow_a.level]
			damage_max = pow_a.damage_max[pow_a.level]
			heal_cd_factor = pow_a.heal_cooldown_factor[pow_a.level]
		end
		local bear = bears[1]
		if pow_b.changed then
			pow_b.changed = nil
			unlock_layer("skill_b", pow_b.level)
			bear_type = this.bears[pow_b.level]
			if bear and bear.health.dead and store.entities[bear.id] then
				simulation:queue_remove_entity(bear)
			end
			summon_bear(bear)
		elseif bear and bear.health.dead and not store.entities[bear.id] then
			summon_bear()
		end
		if not heal_start_ts then
			return
		end
		local remaining = this.heal_duration - (store.tick_ts - heal_start_ts)
		if remaining <= 0 then
			heal_start_ts = nil
			return
		end
		if store.tick_ts - heal_check_ts < this.heal_check_every then
			return
		end
		heal_check_ts = store.tick_ts
		for _, e in pairs(store.soldiers) do
			if not heal_healed[e.id] and is_injured_ally(e) then
				heal_healed[e.id] = true
				local m = E:create_entity(this.heal_mod)
				m.modifier.target_id = e.id
				m.modifier.source_id = this.id
				m.modifier.duration = remaining
				simulation:queue_insert_entity(m)
			end
		end
	end
	local function y_wait(time)
		U.y_wait(store, time, check_powers)
	end
	local function y_animation_wait()
		while not U.animation_finished(this) do
			check_powers()
			coroutine.yield()
		end
	end
	while true do
		check_powers()
		if heal_cd < store.tick_ts - heal_ts then
			local injured = false
			for _, e in pairs(store.soldiers) do
				if is_injured_ally(e) then
					injured = true
					break
				end
			end
			if injured then
				face("healing_in", look_pos, false)
				S:queue(this.sound_heal, {
					delay = this.sound_heal_delay
				})
				y_animation_wait()
				local hc = E:create_entity(this.heal_fx_controller)
				hc.pos = V.vclone(this.pos)
				simulation:queue_insert_entity(hc)
				heal_start_ts = store.tick_ts
				heal_check_ts = store.tick_ts - this.heal_check_every
				heal_healed = {}
				face("healing_loop", look_pos, true)
				y_wait(this.heal_loop_time)
				face("healing_out", look_pos, false)
				y_animation_wait()
				face("idle", look_pos, false)
				idle_ts = nil
				heal_ts = store.tick_ts
				heal_cd = this.heal_cooldown * heal_cd_factor
			else
				heal_ts = store.tick_ts - heal_cd + 1
			end
		end
		if store.tick_ts - attack_ts > this.attack_cooldown then
			target = find_target(this.shoot_time)
			if target then
				attack_ts = store.tick_ts
				look_pos = P:predict_enemy_pos(target, this.shoot_time + rock_flight_time)
				local attack_an = face("attack", look_pos, false)
				S:queue(this.sound_attack)
				y_wait(this.shoot_time)
				local aimed_target = target
				target = (not store.entities[target.id] or target.health.dead) and find_target(rock_flight_time) or target
				pred_pos = landing_pos(target, rock_flight_time)
				if target ~= aimed_target or pred_pos.x < this.pos.x ~= this.render.sprites[1].flip_x then
					local s = this.render.sprites[1]
					local anim_time = store.tick_ts - s.ts
					local hold_ts = store.tick_ts
					s.flip_x = pred_pos.x < this.pos.x
					while store.tick_ts - hold_ts < this.retarget_delay do
						check_powers()
						coroutine.yield()
						s.ts = store.tick_ts - anim_time
					end
					pred_pos = landing_pos(target, rock_flight_time)
				end
				look_pos = pred_pos
				local bo = this.bullet_start_offset
				local from = v(this.pos.x + (this.render.sprites[1].flip_x and -bo.x or bo.x), this.pos.y + bo.y)
				local b = E:create_entity(this.bullet)
				b.pos = from
				b.bullet.from = V.vclone(from)
				b.bullet.to = pred_pos
				b.bullet.source_id = this.id
				if damage_min then
					b.bullet.damage_min = damage_min
					b.bullet.damage_max = damage_max
				end
				b.bullet.damage_factor = this.tower.damage_factor
				b.render.sprites[1].scale = V.vclone(this.render.sprites[1].scale)
				simulation:queue_insert_entity(b)
				y_animation_wait()
				face(attack_an == "attack_up" and "idle_up" or "idle", look_pos, false)
				idle_ts = store.tick_ts
			end
		end
		if idle_ts and store.tick_ts - idle_ts > this.idle_reset_time then
			idle_ts = nil
			face("idle", look_pos, false)
		end
		if store.wave_group_number == 0 then
			if not intro_taunt_done and store.tick_ts - intro_taunt_ts > this.intro_taunt_delay then
				intro_taunt_done = true
				local o = this.taunt_balloon_offset
				for _, taunt in ipairs(this.intro_taunts) do
					shoutbox.show(store, {
						text_key = taunt,
						pos = V.v(this.pos.x + o.x, this.pos.y + o.y),
						tail = "bottom",
						duration = 2
					})
					y_wait(this.intro_taunt_duration)
				end
			end
			idle_taunt_ts = store.tick_ts
		elseif store.level.tower_menu_hiding == false then
			idle_taunt_ts = math.max(idle_taunt_ts, store.tick_ts - idle_taunt_cd + this.idle_taunt_menu_delay)
		elseif idle_taunt_cd < store.tick_ts - idle_taunt_ts then
			if #idle_taunt_deck == 0 then
				idle_taunt_deck = table.random_order(this.idle_taunts)
				if idle_taunt_deck[#idle_taunt_deck] == last_idle_taunt then
					idle_taunt_deck[1], idle_taunt_deck[#idle_taunt_deck] = idle_taunt_deck[#idle_taunt_deck], idle_taunt_deck[1]
				end
			end
			last_idle_taunt = table.remove(idle_taunt_deck)
			local o = this.taunt_balloon_offset
			shoutbox.show(store, {
				text_key = last_idle_taunt,
				pos = V.v(this.pos.x + o.x, this.pos.y + o.y),
				tail = "bottom",
				duration = 2
			})
			y_wait(this.idle_taunt_duration)
			idle_taunt_ts = store.tick_ts
			idle_taunt_cd = U.frandom(this.idle_taunt_cooldown_min, this.idle_taunt_cooldown_max)
		end
		coroutine.yield()
	end
end
tt.attacks.range = 500
tt.attack_cooldown = 4
tt.bullet = "bullet_stage_223_druid"
tt.shoot_time = fts(55.5)
tt.retarget_delay = fts(10)
tt.idle_reset_time = 3
tt.bullet_start_offset = v(10, 63)
tt.vis_flags = F_RANGED
tt.vis_bans = F_FLYING
tt.sound_attack = "Stage23ArchdruidStoneThrowBuildUp"
tt.sound_heal = "Stage23ArchdruidHealingCast"
tt.sound_heal_delay = fts(23)
tt.sound_unlock = "Stage23RuneGlow"
tt.heal_cooldown = 40
tt.heal_loop_time = E:get_template("controller_stage_223_druid_heal_fx").duration
tt.heal_fx_controller = "controller_stage_223_druid_heal_fx"
tt.heal_mod = "mod_stage_223_druid_heal"
tt.heal_duration = 2
tt.heal_check_every = 0.25
tt.heal_excluded_templates = {"soldier_power_sheepmorph_ninja"}
tt.taunt_balloon_offset = v(0, 65)
tt.idle_taunt_cooldown_min = 60
tt.idle_taunt_cooldown_max = 90
tt.idle_taunt_menu_delay = 2
tt.intro_taunt_delay = 1.5
tt.intro_taunts = {"TAUNT_STAGE_223_ARCHDRUID_INTRO_0001"}
tt.idle_taunt_duration = 2.4
tt.intro_taunt_duration = tt.idle_taunt_duration + 0.5
tt.idle_taunts = {"TAUNT_STAGE_223_ARCHDRUID_0001", "TAUNT_STAGE_223_ARCHDRUID_0002", "TAUNT_STAGE_223_ARCHDRUID_0003"}
tt.bears = {"soldier_stage_223_druid_bear", "soldier_stage_223_druid_bear_lvl2"}
tt.unlock_layers = {
	skill_a = {{
		name = "stage_223_export0015",
		fx_pos = v(394, 394)
	}, {
		name = "stage_223_export0011",
		fx_pos = v(393, 544)
	}},
	skill_b = {{
		name = "stage_223_export0014",
		fx_pos = v(593, 392)
	}, {
		name = "stage_223_export0010",
		fx_pos = v(594, 542)
	}}
}
tt.unlock_fx = "fx_stage_223_druid_menhir_unlock"
tt.ui.click_rect = r(-40, -30, 80, 100)
tt.ui.hover_sprite_scale = vv(1.2)
tt.ui.hover_sprite_offset = v(0, -5)
tt.vis.bans = F_ALL

tt = E:register_t("soldier_stage_223_druid_bear", "soldier_militia")
E:add_comps(tt, "nav_grid", "reinforcement")
tt.reinforcement.duration = nil
tt.reinforcement.fade = false
tt.health.armor = 0
tt.health.hp_max = 400
tt.health.dead_lifetime = 16
tt.health_bar.offset = v(0, 50)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.info.fn = function(this)
	local stats = scripts.soldier_barrack.get_info(this)
	local hits = #this.melee.attacks[1].hit_times
	stats.damage_min = stats.damage_min * hits
	stats.damage_max = stats.damage_max * hits
	return stats
end
tt.info.i18n_key = "SOLDIER_STAGE_223_DRUID_BEAR"
tt.info.random_name_format = nil
tt.info.portrait = "kr6_info_portraits_soldiers_0077"
tt.main_script.insert = scripts.soldier_reinforcement.insert
tt.main_script.remove = nil
tt.main_script.update = function(this, store)
	this.health_bar.hidden = true
	if this._summon then
		local d = E:create_entity(this.summon_decal)
		d.pos = V.vclone(this.pos)
		d.render.sprites[1].ts = store.tick_ts
		d.render.sprites[1].scale = V.vclone(this.render.sprites[1].scale)
		simulation:queue_insert_entity(d)
		S:queue(this.sound_summon, {
			delay = this.spawn_delay
		})
		this.render.sprites[1].hidden = true
		U.y_wait(store, this.spawn_delay)
		this.render.sprites[1].hidden = nil
	end
	U.y_animation_play(this, this._lvl_up and "lvl_up" or "in", this.render.sprites[1].flip_x, store.tick_ts, 1)
	if not this.health.dead then
		this.health_bar.hidden = nil
	end
	while true do
		if this.health.dead then
			if not this._replaced then
				SU.y_soldier_death(store, this)
			end
			return
		end
		if this.unit.is_stunned then
			SU.soldier_idle(store, this)
		else
			while this.nav_rally.new do
				if SU.y_hero_new_rally(store, this) then
					goto continue
				end
			end
			do
				local brk, sta = SU.y_soldier_melee_block_and_attacks(store, this)
				if brk or sta ~= A_NO_TARGET then
					goto continue
				end
			end
			if not SU.soldier_go_back_step(store, this) then
				SU.soldier_idle(store, this)
				SU.soldier_regen(store, this)
			end
		end
		::continue::
		coroutine.yield()
	end
end
tt.melee.attacks[1].loops = 1
tt.melee.attacks[1].animations = {nil, "attack"}
tt.melee.attacks[1].hit_times = {fts(9), fts(15)}
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_min = 6
tt.melee.attacks[1].damage_max = 8
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].sound = "Stage23ArchdruidRuneBearBasicAttackCast"
tt.melee.attacks[1].sound_args = {
	delay = fts(5)
}
tt.melee.range = 60
tt.motion.max_speed = 100
tt.regen.cooldown = 1
tt.regen.health = 32
tt.render.sprites[1].anchor = v(0.5, 0.5)
tt.render.sprites[1].angles.walk = {"run_side"}
tt.render.sprites[1].prefix = "mecanica_druida_bear"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].scale = vv(1.1)
tt.spawn_delay = fts(5)
tt.summon_decal = "decal_stage_223_druid_bear_spawn"
tt.sound_summon = "Stage23ArchdruidRuneBearSummonCast"
tt.sound_events.change_rally_point = "Stage23ArchdruidRuneBearSummonCast"
tt.ui.click_rect = r(-20, -5, 40, 35)
tt.unit.hide_after_death = true
tt.unit.hit_offset = v(0, 21)
tt.unit.marker_offset = v(0, 0)
tt.unit.mod_offset = v(0, 17)
tt.unit.size = UNIT_SIZE_MEDIUM
tt.vis.flags = bor(F_BLOCK, F_FRIEND)
tt.soldier.melee_slot_offset = v(10, 0)

tt = E:register_t("soldier_stage_223_druid_bear_lvl2", "soldier_stage_223_druid_bear")
tt.health.armor = 0.25
tt.health.hp_max = 600
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_min = 12
tt.melee.attacks[1].damage_max = 14
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.range = 60
tt.regen.health = 48
tt.render.sprites[1].scale = vv(1.21)

tt = E:register_t("bullet_stage_223_druid", "bomb")
tt.bullet.flight_time = fts(22)
tt.bullet.g = -2 / (fts(1) * fts(1))
tt.bullet.rotation_speed = 12 * FPS * math.pi / 180
tt.bullet.hide_radius = nil
tt.bullet.shadow_scale_min = 0.4
tt.bullet.shadow_scale_max = 0.75
tt.bullet.damage_min = 60
tt.bullet.damage_max = 76
tt.bullet.damage_radius = 60
tt.bullet.hit_fx = "fx_stage_223_druid_rock_explosion"
tt.bullet.hit_decal = "decal_stage_223_druid_rock_crater"
tt.bullet.pop = nil
tt.render.sprites[1].name = "mecanica_druida_projectil"
tt.render.sprites[1].animated = false
tt.sound_events.hit = "Stage23ArchdruidStoneThrowImpact"
tt.decal_shadow = "decal_stage_223_druid_rock_shadow"

tt = E:register_t("mod_stage_223_druid_heal", "modifier")
E:add_comps(tt, "hps", "render", "tween")
tt.hps.heal_every = 0.25
tt.hps.heal_min = 70 * tt.hps.heal_every
tt.hps.heal_max = 70 * tt.hps.heal_every
tt.main_script.insert = scripts.mod_hps.insert
tt.main_script.update = scripts.mod_hps.update
tt.modifier.duration = 2
tt.modifier.resets_same = true
tt.modifier.use_mod_offset = false
tt.render.sprites[1].prefix = "mecanica_druida_modifier_healing"
tt.render.sprites[1].name = "loop"
tt.render.sprites[1].animated = true
tt.render.sprites[1].loop = true
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -5
tt.tween.remove = false
tt.tween.props[1].keys = {{0, 0}, {0.5, 255}, {1.5, 255}, {2, 0}}
