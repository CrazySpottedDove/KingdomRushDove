local E = require("entity_db")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_011_bone", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.click_rect = V.r(-25, -8, 50, 50)
tt.render.sprites[1].name = "stage_kr4_011_bone_1_idle"
tt.render.sprites[1].anchor.y = 0.18
tt.click_animations = {"stage_kr4_011_bone_1_run", "stage_kr4_011_bone_2_run", "stage_kr4_011_bone_2_glow"}

tt.main_script.update = function(this, store)
	while true do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		U.y_animation_play_once_specific_no_flip(this, table.random(this.click_animations), store.tick_ts, 1)
		U.animation_start_once_specific_no_flip(this, "stage_kr4_011_bone_1_idle", store.tick_ts, 1)
		this.ui.can_click = true
	end
end

tt = E:register_t("mod_kr4_011_blizzard", "mod_svell_druid_tower_frost")
tt.required_clicks = 3
tt.unblock_delay = 0.33
tt.sound_events.remove = "ice_break"

tt = E:register_t("ps_kr4_011_blizzard", "ps_stage_snow")
E:add_comps(tt, "main_script", "sound_events")
tt.pos = V.v(337, 706)
tt.particle_system.name = "stage_kr4_011_Copo"
tt.particle_system.emission_rate = 150
tt.particle_system.emit_area_spread = V.v(900, 0)
tt.particle_system.emit_direction = -3 * math.pi / 4
tt.particle_system.emit_speed = {900, 1100}
tt.particle_system.particle_lifetime = {4, 6}
tt.particle_system.scale_var = {0.25, 0.45}
tt.particle_system.ts_offset = 0
tt.sound_events.insert = "stage_kr4_011_icestorm"
tt.towers_amount = 3
tt.block_duration = 4
tt.interval = 15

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
			simulation:queue_insert_entity(ice)
		end
		next_ts = next_ts + this.interval
		while store.tick_ts < math.min(end_ts, next_ts) do
			coroutine.yield()
		end
	end
	simulation:queue_remove_entity(this)
end
