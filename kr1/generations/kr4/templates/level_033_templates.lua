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

tt = E:register_t("decal_kr4_033_coyote", "decal")
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix, s.name, s.draw_order = "kr4_hh_coyote_achievement_coyote_layer" .. i, "idle", i
	s.anchor = V.v(0.18, 0.64)
	tt.render.sprites[i] = s
end

tt = E:register_t("decal_kr4_033_barrack", "decal_scripted")
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix, s.name, s.draw_order = "kr4_hh_tower_hammerhold_barrack_layer" .. i, "idle", i
	s.anchor.y = 0.122
	s.offset.y = -13
	tt.render.sprites[i] = s
end
local campaign_spawns = {
	[2] = {3, 6, 6},
	[3] = {1, 2, 4},
	[4] = {10, 1, 6},
	[5] = {5, 2, 4},
	[6] = {15, 4, 6},
	[7] = {0, 1, 5},
	[8] = {12, 4, 6},
	[10] = {50, 2, 8},
	[11] = {25, 2, 5},
	[13] = {2, 2, 30},
	[14] = {2, 2, 30},
	[15] = {2, 2, 30}
}
local iron_spawns = {
	["3"] = {120, 1, 7},
	["6"] = {500, 1, 1},
	["7"] = {39, 0.8, 5},
	["9"] = {65, 1, 5},
	["10"] = {80, 1, 6},
	["12"] = {235, 1, 10},
	["13"] = {16, 0.8, 5}
}

tt.main_script.update = function(this, store)
	local path = P:nearest_nodes(this.holder.pos.x, this.holder.pos.y, nil, nil, true)[1]
	local wave = 0
	while not store.waves_finished do
		while store.wave_group_number == wave and not store.waves_finished do
			coroutine.yield()
		end
		wave = store.wave_group_number
		local schedule = store.level_mode == GAME_MODE_IRON and iron_spawns[this.holder.tower.holder_id] or campaign_spawns[wave]
		if schedule then
			local next_spawn = store.tick_ts + schedule[1]
			for i = 1, schedule[3] do
				while store.tick_ts < next_spawn and store.wave_group_number == wave and not store.waves_finished do
					coroutine.yield()
				end
				if store.wave_group_number ~= wave or store.waves_finished then
					break
				end
				S:queue("group_sandstorm_barrack_door")
				U.animation_start_default(this, "openclose", nil, store.tick_ts, false)
				U.y_wait_unconditional(store, 0.7)
				local e = SU.insert_sprite(store, "enemy_legionnaire", this.holder.pos)
				e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = path[1], path[2], path[3]
				e.motion.forced_waypoint = P:node_pos(path[1], path[2], path[3])
				next_spawn = next_spawn + schedule[2]
			end
		end
	end
end

tt = E:register_t("fx_kr4_033_cannon", "fx")
tt.render.sprites[1].name = "kr4_hh_stage32_canon_explotion_run"
tt.render.sprites[1].anchor.y = 0.25

tt = E:register_t("fx_kr4_033_sign", "fx")
tt.render.sprites[1].name = "kr4_hh_stage32_canon_sign_run"

tt = E:register_t("tower_kr4_033_cannon", "tower")
E:add_comps(tt, "user_selection")
tt.tower.type = "kr4_033_cannon"
tt.tower.can_be_mod = false
tt.tower.can_be_sold = false
tt.tower.can_hover = false
tt.tower_action = {
	active = true,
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
tt.render.sprites[1].anchor.y = 0.2
tt.render.sprites[1].offset.y = -9
tt.ui.can_click = false
tt.main_script.update = function(this, store)
	local iron = store.level_mode == GAME_MODE_IRON
	local costs = {200, 250, 300}
	while store.wave_group_number < (iron and 1 or 2) do
		coroutine.yield()
	end
	local shots = iron and #this.targets or #costs
	for i = 1, shots do
		this.tower_action.cost = iron and 0 or costs[i]
		this.ui.can_click = true
		this.tower_action.active = false
		local target
		repeat
			while not this.user_selection.in_progress do
				coroutine.yield()
			end
			this.user_selection.in_progress = false
			for _, unit in ipairs(this.targets) do
				unit.mark = SU.insert_sprite(store, "decal_kr4_033_target", unit.pos)
				if not unit.holder then
					unit.mark.render.sprites[1].hidden = true
					unit.mark.ui.click_rect = V.r(-34, -70, 88, 110)
				end
			end
			repeat
				coroutine.yield()
				for j, unit in ipairs(this.targets) do
					if unit.mark.ui.clicked and store.player_gold >= this.tower_action.cost then
						target = table.remove(this.targets, j)
						simulation:queue_remove_entity(unit.mark)
						break
					end
				end
			until target or this.user_selection.in_progress or store.player_gold < this.tower_action.cost
			this.user_selection.in_progress = false
			for _, unit in ipairs(this.targets) do
				simulation:queue_remove_entity(unit.mark)
			end
		until target
		this.tower_action.active = true
		this.ui.can_click = false
		store.player_gold = store.player_gold - this.tower_action.cost
		local ready = store.tick_ts + (iron and U.frandom(10, 15) or 7)
		SU.insert_sprite(store, "fx_kr4_033_sign", target.pos)
		S:queue("special_cannon_shot")
		U.animation_start_default(this, "run", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, 0.8 + 0.5)
		S:queue("special_cannon_shot_explotion")
		SU.insert_sprite(store, "fx_kr4_033_cannon", target.pos)
		if target.holder then
			simulation:queue_remove_entity(target)
			simulation:queue_insert_entity(target.holder)
		else
			U.animation_start_default(target, "special", nil, store.tick_ts, false)
			local duration = require("animation_db"):animation_duration(target.render.sprites[1].prefix .. "_special")
			SU.fade_out_entity(store, target, duration, 0.5)
			target.tween.remove = true
			S:queue("special_correcaminos_unlock_bite", {
				delay = 1.366
			})
			S:queue("special_correcaminos_unlock_leaves", {
				delay = 3.06
			})
		end
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		U.y_wait_unconditional(store, ready - store.tick_ts)
	end
end

tt = E:register_t("decal_kr4_033_target", "decal")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.z = 1
tt.ui.click_rect = V.r(-36, -14, 72, 80)
tt.render.sprites[1].name = "kr4_hh_stage32_canon_target_run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_DECALS
