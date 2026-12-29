local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("tower_holder_kr4_winter", "tower_holder_blocked_kr4_ice")
E:add_comps(tt, "main_script")
tt.tower_holder.unblock_price = 200
tt.tower.can_hover = true
tt.tower.menu_offset = V.v(0, 18)
tt.render.sprites[1].animated = true
tt.render.sprites[1].prefix = "snow_golem"
tt.render.sprites[1].name = "idleGolem"
tt.render.sprites[1].anchor.y = 0.25
tt.render.sprites[1].offset.y = 12
tt.ui.click_rect = V.r(-32, 2, 64, 48)
tt.sound_events.remove = nil

local strike = E:register_t("tower_holder_kr4_winter_strike", "tower_holder_kr4_winter")
tt.tower_holder.unblock_to = strike.template_name
tt.main_script.remove = function(this, store)
	if this.trembling then
		store.level.trembling = store.level.trembling - 1
		if store.level.trembling == 0 then
			S:stop("ice_snow_golem_tremble_loop")
		end
	end
	return true
end
tt.main_script.update = function(this, store)
	while store.wave_group_number < this.wake_wave do
		coroutine.yield()
	end
	U.y_wait_unconditional(store, 8.8)
	this.trembling = true
	store.level.trembling = store.level.trembling + 1
	if store.level.trembling == 1 then
		S:queue("ice_snow_golem_tremble_loop")
	end
	this.render.sprites[1]._orig_name = nil
	U.animation_start_default(this, "preSpawn", nil, store.tick_ts, false)
	U.y_wait_unconditional(store, 1.2)
	if not this.pending_removal then
		this.ui.can_click = false
		local golem = E:create_entity("enemy_snow_golem")
		golem.pos = V.v(this.pos.x, this.pos.y + this.render.sprites[1].offset.y)
		local node = P:nearest_nodes(golem.pos.x, golem.pos.y, nil, nil, true)[1]
		local path = golem.nav_path
		path.pi, path.spi, path.ni = node[1], node[2], node[3]
		golem.motion.forced_waypoint = P:node_pos(path.pi, path.spi, path.ni)
		simulation:queue_insert_entity(golem)
		simulation:queue_remove_entity(this)
	end
end

local fly_time = 1.3
local fall_time = 0.65
strike.tower_holder.unblock_price = 0
strike.tower.hide_dust = true
strike.tower.can_hover = false
strike.ui.can_click = false
strike.ui.can_select = false
strike.main_script.update = function(this, store)
	S:queue("ice_snow_golem_plane")
	SU.insert_sprite(store, "decal_kr4_winter_plane", this.pos, true)
	U.y_wait_unconditional(store, fly_time)
	SU.insert_sprite(store, "decal_kr4_winter_bomb", this.pos)
	U.y_wait_unconditional(store, fall_time)
	S:queue("BombExplosionSound")
	S:queue("ice_break")
	SU.insert_sprite(store, "fx_kr4_winter_bomb", this.pos)
	U.y_animation_play_once_specific_no_flip(this, "death", store.tick_ts, 1)
	SU.fade_out_entity(store, this, 0, 0.5)
	this.tween.remove = true
end

tt = E:register_t("decal_kr4_winter_plane", "decal_tween")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "snow_golem_plane"
tt.render.sprites[1].z = Z_DECALS + 1
tt.tween.props[1].name = "offset"
local distance = REF_W + 2 * REF_OX
tt.tween.props[1].keys = {{0, V.v(-distance, 0)}, {2 * fly_time, V.v(distance, 0)}}

tt = E:register_t("decal_kr4_winter_bomb", "decal_tween")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "snow_golem_bomb"
tt.render.sprites[1].anchor.y = 0
tt.render.sprites[1].z = Z_OBJECTS_SKY
tt.tween.props[1].name = "offset"
tt.tween.props[1].keys = {{0, V.v(0, REF_H)}, {fall_time, V.v(0, 0)}}

tt = E:register_t("fx_kr4_winter_bomb", "fx")
tt.render.sprites[1].name = "snow_golem_bomb_explotion_run"
tt.render.sprites[1].anchor.y = 0.2
