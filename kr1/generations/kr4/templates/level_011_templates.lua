local A = require("animation_db")
local E = require("entity_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_011_bone", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.click_rect = V.r(-17, -3, 34, 35)
tt.render.sprites[1].prefix = "stage_kr4_011_bone_1"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor.y = 0

tt.main_script.update = function(this, store)
	if this.is_skull then
		while store.level.bones_collected < 5 do
			coroutine.yield()
		end
		U.animation_start_loop_specific(this, "glow", nil, store.tick_ts, 1)
		this.ui.can_click = true
	end

	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.can_click = false
	U.y_animation_play_once_specific_no_flip(this, "run", store.tick_ts, 1)
	simulation:queue_remove_entity(this)

	if this.is_skull then
		SU.insert_sprite(store, "decal_kr4_011_boneheart", V.v(REF_W * 0.5, REF_H * 0.5))
	else
		store.level.bones_collected = store.level.bones_collected + 1
	end
end

tt = E:register_t("decal_kr4_011_skull", "decal_kr4_011_bone")
tt.is_skull = true
tt.ui.can_click = false
tt.ui.click_rect = V.r(-16, -3, 55, 56)
tt.render.sprites[1].prefix = "stage_kr4_011_bone_2"

tt = E:register_t("decal_kr4_011_boneheart", "decal_timed")
tt.render.sprites[1].exo = true
tt.render.sprites[1].name = "stage_kr4_011_boneheart_run"
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("mod_kr4_011_blizzard", "mod_svell_druid_tower_frost")
tt.required_clicks = 3
tt.sound_events.remove = "ice_break"

tt = E:register_t("ps_kr4_011_blizzard", "ps_stage_snow")
E:add_comps(tt, "main_script", "sound_events")
tt.particle_system.name = "stage_kr4_011_Copo"
tt.particle_system.emission_rate = 150
tt.particle_system.emit_direction = -3 * math.pi / 4
tt.particle_system.emit_speed = {900, 1100}
tt.particle_system.scale_var = {0.25, 0.45}
tt.sound_events.insert = "stage_kr4_011_icestorm"
tt.towers_amount = 3
tt.block_duration = 4
tt.interval = 15

tt.main_script.insert = function(this, store)
	local bounds = store.world_bounds
	local ps = this.particle_system
	local height = bounds.top - bounds.bottom
	local angle = ps.emit_direction - ps.emit_spread * 0.5
	local width = bounds.right - bounds.left + height / math.tan(angle)
	local travel = height / (-math.sin(angle) * ps.emit_speed[1])
	this.pos.x = bounds.left + width * 0.5
	this.pos.y = bounds.top
	ps.emit_area_spread = V.v(width, 0)
	ps.emission_rate = ps.emission_rate * width / 900
	ps.ts_offset = -travel
	ps.particle_lifetime = {travel * 1.5, travel * 1.5}
	return true
end

tt.main_script.update = function(this, store)
	local next_ts = store.tick_ts
	local end_ts = next_ts + this.duration
	while next_ts < end_ts do
		local targets = table.filter(store.towers, function(_, tower)
			return not tower.pending_removal and tower.tower.can_be_mod and not tower.tower.blocked and tower.tower.type ~= "build_animation"
		end)
		for i = 1, math.min(this.towers_amount, #targets) do
			local tower = table.remove(targets, math.random(#targets))
			local ice = E:create_entity("mod_kr4_011_blizzard")
			ice.modifier.source_id = this.id
			ice.modifier.target_id = tower.id
			ice.modifier.duration = this.block_duration
			ice.unblock_delay = A:animation_duration(ice.render.sprites[1].prefix .. "_start")
			simulation:queue_insert_entity(ice)
		end
		next_ts = next_ts + this.interval
		while store.tick_ts < math.min(end_ts, next_ts) do
			coroutine.yield()
		end
	end
	simulation:queue_remove_entity(this)
end
