local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_033_blacksmith", "decal_kr4_hh_malagar")
tt.blacksmith = true
tt.steps = {"cast"}
tt.sounds = {{{"special_blacksmith_tap_hammer", 0.5}, {"special_blacksmith_tap_throw", 1.63}}, {{"special_blacksmith_unlock", 0.5}, {"special_blacksmith_tap_throw", 2.7}}}
tt.ui.click_rect = V.r(-42, -28, 84, 65)
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix, s.name, s.draw_order = "kr4_hh_stage32_blacksmith_layer" .. i, "idle", i
	tt.render.sprites[i] = s
end

tt = E:register_t("decal_kr4_033_coyote", "decal_kr4_hh_malagar")
tt.steps = {"special"}
tt.sounds = {{{"special_correcaminos_unlock_bite", 1.366}, {"special_correcaminos_unlock_leaves", 3.06}}}
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix, s.name, s.draw_order = "kr4_hh_coyote_achievement_coyote_layer" .. i, "idle", i
	tt.render.sprites[i] = s
end

tt = E:register_t("decal_kr4_033_barrack", "decal_scripted")
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix, s.name, s.draw_order = "kr4_hh_tower_hammerhold_barrack_layer" .. i, "idle", i
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	while store.wave_group_number < 1 do
		coroutine.yield()
	end
	local path = P:nearest_nodes(this.pos.x, this.pos.y, nil, nil, true)[1]
	while not store.waves_finished do
		U.y_animation_play_default(this, "open", nil, store.tick_ts)
		local e = SU.insert_sprite(store, "enemy_legionnaire", this.pos)
		e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = path[1], path[2], path[3]
		e.enemy.gold = 0
		U.y_animation_play_default(this, "close", nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		U.y_wait_unconditional(store, 6)
	end
end

tt = E:register_t("fx_kr4_033_cannon", "fx")
tt.render.sprites[1].name = "kr4_hh_stage32_canon_explotion_run"

tt = E:register_t("tower_kr4_033_cannon", "tower")
E:add_comps(tt, "user_selection")
tt.tower.type = "kr4_033_cannon"
tt.tower.can_be_mod = false
tt.tower.can_be_sold = false
tt.tower.can_hover = false
tt.tower_action = {
	cost = 200
}
tt.info.fn = function(this)
	return {
		type = STATS_TYPE_TEXT,
		desc = "TOWER_KR4_033_CANNON_DESC"
	}
end
tt.ui.click_rect = V.r(-38, -20, 76, 70)
tt.render.sprites[1].prefix = "kr4_hh_stage32_canon"
tt.render.sprites[1].name = "idle"
tt.main_script.update = function(this, store)
	for i, cost in ipairs({200, 250, 300}) do
		this.ui.can_click = true
		this.tower_action.active = false
		local target = this.targets[i]
		local mark = SU.insert_sprite(store, "decal_kr4_033_target", target.pos)
		this.tower_action.cost = cost
		while not this.user_selection.in_progress or store.player_gold < this.tower_action.cost do
			this.user_selection.in_progress = false
			coroutine.yield()
		end
		this.user_selection.in_progress = false
		this.tower_action.active = true
		this.ui.can_click = false
		store.player_gold = store.player_gold - this.tower_action.cost
		S:queue("special_cannon_shot")
		U.animation_start_default(this, "run", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, 1)
		S:queue("special_cannon_shot_explotion")
		SU.insert_sprite(store, "fx_kr4_033_cannon", target.pos)
		simulation:queue_remove_entity(mark)
		simulation:queue_remove_entity(target)
		simulation:queue_insert_entity(target.holder)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end

tt = E:register_t("decal_kr4_033_target", "decal")
tt.render.sprites[1].name = "kr4_hh_stage32_canon_target_run"
tt.render.sprites[1].z = Z_OBJECTS_COVERS
