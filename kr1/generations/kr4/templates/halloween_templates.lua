local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local scripts = require("scripts")
local simulation = require("simulation")
local v = V.v

local tt = E:register_t("holder_roots_lands_blocked", "tower_holder_blocked")
E:add_comps(tt, "main_script")
U.set_terrain_style(tt, TERRAIN_STYLE_KR4_WASTELAND)
tt.tower.type = "kr4_roots_holder"
tt.tower_holder.unblock_price = 20
local holder_offset = E:get_template("tower_holder_kr4_wasteland").render.sprites[1].offset
for i, side in ipairs({"front", "back"}) do
	local s = E:clone_c("sprite")
	s.prefix = "roots_holder_" .. side
	s.name = "idle"
	s.offset = V.vclone(holder_offset)
	s.z = Z_OBJECTS
	s.draw_order = side == "front" and 2 or 1
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	if store.wave_group_number > 0 then
		U.y_animation_play_default(this, "in", nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end

tt = E:register_t("decal_kr4_roots", "tower_holder_blocked")
E:add_comps(tt, "main_script", "user_selection", "tween")
tt.tower.type = "kr4_roots"
tt.tower_action = {
	cost = 20
}
tt.ui.z = 1
tt.sound_events.remove = nil
tt.tween.remove = false
tt.tween.run_once = true
for i, prefix in ipairs({"roots_tower_front", "roots_tower_back", "roots_fog_tower", "roots_cloud_tower"}) do
	local s = E:clone_c("sprite")
	s.prefix = prefix
	s.name = i <= 2 and "in" or "run"
	s.anchor.y = i == 4 and 0.05 or 0.4
	s.z = Z_OBJECTS
	s.sort_y_offset = i == 2 and 1 or -1
	s.ignore_start = i > 2
	if i > 2 then
		local p = E:clone_c("tween_prop")
		p.sprite_id = i
		p.keys = {{0, 0}, {0.8, 255}}
		tt.tween.props[i - 2] = p
	end
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	local tower = this.target
	this.ui.click_rect = tower.ui.click_rect
	SU.insert_tower_cooldown_buff(store.tick_ts, tower, 1.5)
	U.y_animation_play_default(this, "in", nil, store.tick_ts)
	U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	while store.entities[tower.id] do
		if this.user_selection.in_progress then
			this.user_selection.in_progress = false
			if store.player_gold >= this.tower_action.cost then
				store.player_gold = store.player_gold - this.tower_action.cost
				S:queue("GUITowerSell")
				SU.remove_tower_cooldown_buff(store.tick_ts, tower, 1.5)
				break
			end
		end
		coroutine.yield()
	end
	tower.rooted = false
	this.ui.can_click = false
	this.tween.ts = store.tick_ts
	this.tween.disabled = false
	for _, p in ipairs(this.tween.props) do
		p.keys = {{0, 255}, {0.7, 0}}
	end
	U.animation_start_default(this, "out", nil, store.tick_ts, false)
	U.y_animation_wait(this, 2)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("mod_kr4_bone_carrier", "modifier")
E:add_comps(tt, "render")
tt.modifier.duration = 1
tt.modifier.use_mod_offset = false
tt.inflicted_damage_factor = 1.5
tt.main_script.insert = scripts.mod_damage_factors.insert
tt.main_script.remove = scripts.mod_damage_factors.remove
tt.main_script.update = scripts.mod_track_target.update
tt.render.sprites[1].name = "kr4_bone_carrier_modifier_loop"
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("mod_kr4_haunted_skeleton", "modifier")
tt.modifier.duration = 30
tt.modifier.allows_duplicates = true
tt.inflicted_damage_factor = 1.02
tt.main_script.insert = scripts.mod_damage_factors.insert
tt.main_script.remove = scripts.mod_damage_factors.remove
tt.main_script.update = scripts.mod_track_target.update

tt = E:register_t("fx_kr4_haunted_skeleton", "fx_fade")
tt.render.sprites[1].name = "kr4_haunted_skeleton_modifier_damage_fx_run"
tt.render.sprites[1].anchor.y = 0
tt.render.sprites[1].loop = true
tt.tween.props[1].keys = {{0, 0}, {0.2, 255}, {0.7, 255}, {1, 0}}

tt = E:register_t("veznan_crystal", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-30, -10, 60, 80)
for i = 1, 11 do
	local s = E:clone_c("sprite")
	s.prefix = "veznan_crystal_layer" .. i
	s.name = "ready"
	s.anchor.y = 0.246
	s.z = Z_OBJECTS
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	while true do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		local targets = U.find_enemies_in_range(store, this.pos, 0, 330, F_RANGED, 0)
		if targets then
			this.ui.can_click = false
			local ts = store.tick_ts
			S:queue("kr4_dark_army_blazing_mage_attack_loopstart")
			U.y_animation_play_default(this, "shoot", nil, ts)
			local origin = v(this.pos.x, this.pos.y + 42)
			SU.insert_sprite(store, "decal_kr4_crystal_start", origin)
			S:queue("kr4_dark_army_blazing_mage_attack_loop")
			for i = 1, math.min(3, #targets) do
				local ray = SU.insert_sprite(store, "ray_kr4_crystal", origin)
				ray.target = targets[i]
				ray.source_id = this.id
			end
			U.animation_start_default(this, "cooldown", nil, store.tick_ts, true)
			U.y_wait_unconditional(store, 1.4)
			S:queue("kr4_dark_army_blazing_mage_attack_loopend")
			U.y_wait_unconditional(store, ts + 15 - store.tick_ts)
			U.animation_start_default(this, "ready", nil, store.tick_ts, true)
			this.ui.can_click = true
		end
	end
end

tt = E:register_t("decal_kr4_crystal_start", "decal_scripted")
tt.render.sprites[1].name = "veznan_crystal_hit_start_run"
tt.render.sprites[1].z = Z_EFFECTS
tt.main_script.update = function(this, store)
	U.y_wait_unconditional(store, 1.4)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("ray_kr4_crystal", "decal_scripted")
tt.render.sprites[1].prefix = "veznan_crystal_ray"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].loop = false
tt.render.sprites[1].anchor = v(0, 0.5)
tt.render.sprites[1].scale = v(1, 1)
tt.render.sprites[1].z = Z_EFFECTS
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "veznan_crystal_hit_end_run"
tt.render.sprites[2].ignore_start = true
tt.render.sprites[2].z = Z_EFFECTS + 1
tt.render.sprites[2].offset = v(0, 0)
tt.main_script.update = function(this, store)
	local target = this.target
	local s = this.render.sprites[1]
	local delta = this.render.sprites[2].offset
	local ts = store.tick_ts
	local hits = 0
	while store.entities[target.id] and not target.health.dead and store.tick_ts - ts < 1.4 do
		delta.x = target.pos.x + target.unit.hit_offset.x - this.pos.x
		delta.y = target.pos.y + target.unit.hit_offset.y - this.pos.y
		s.r = V.angleTo(delta.x, delta.y)
		s.scale.x = V.len(delta.x, delta.y) / (130 * 32 / 45)
		if s.name == "in" and s.runs > 0 then
			U.animation_start_default(this, "travel", nil, store.tick_ts, true)
		end
		if hits < 7 and store.tick_ts - ts >= hits * 0.2 then
			U.queue_damage(store, E.assign_damage(DAMAGE_MAGICAL, 60, this.source_id, target.id))
			hits = hits + 1
		end
		coroutine.yield()
	end
	this.render.sprites[2].hidden = true
	U.y_animation_play_default(this, "out", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end
