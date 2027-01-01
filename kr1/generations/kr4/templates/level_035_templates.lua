local E = require("entity_db")
local LU = require("level_utils")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local TU = require("all.tower_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local cinematic = require("kr1.generations.kr4.data.cinematic")
local simulation = require("simulation")

local tt = E:register_t("tower_kr4_035_sarcophagus", "tower")
E:add_comps(tt, "user_selection")
tt.tower.type = "kr4_035_sarcophagus"
tt.tower.can_be_mod = false
tt.tower.can_be_sold = false
tt.tower.can_hover = false
tt.tower_action = {
	cost = 120
}
tt.info.fn = function(this)
	return {
		type = STATS_TYPE_TEXT,
		desc = "TOWER_KR4_035_SARCOPHAGUS_DESC"
	}
end
tt.ui.click_rect = V.r(-36, -2, 72, 58)
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix = "kr4_hh_stage34_sarcophagus_layer" .. i
	s.anchor = V.v(0.5, 0.18)
	s.name, s.draw_order = "idle", i
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	local rally = this.tower.default_rally_pos
	local node = P:nearest_nodes(rally.x, rally.y, nil, nil, true)[1]
	while true do
		while not this.user_selection.in_progress or store.player_gold < this.tower_action.cost do
			this.user_selection.in_progress = false
			coroutine.yield()
		end
		this.user_selection.in_progress = false
		this.tower_action.active = true
		this.ui.can_click = false
		store.player_gold = store.player_gold - this.tower_action.cost
		S:queue("level_34_sarcophagus_open" .. math.random(2))
		U.y_animation_play_default(this, "open", nil, store.tick_ts)
		U.animation_start_default(this, "loop", nil, store.tick_ts, true)
		for i = 1, store.level_mode == GAME_MODE_IRON and 4 or 5 do
			U.y_wait_unconditional(store, 2)
			local spi = (i - 1) % 3 + 1
			local pos = P:node_pos(node[1], spi, node[3])
			local e = SU.insert_sprite(store, "hero_isfet_mummy", pos)
			e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = node[1], spi, node[3]
			e.nav_rally.center:copy(pos)
			e.nav_rally.pos:copy(pos)
			e.default_rally_pos = V.vclone(pos)
			e.owner_id = this.id
			e.health.hp_max, e.health.hp = 180, 180
			e.spawn_sound_delay = 0.1
		end
		S:queue("level_34_sarcophagus_close", {
			delay = 0.1
		})
		U.y_animation_play_default(this, "close", nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		this.tower_action.active = false
		this.ui.can_click = true
	end
end

for _, action in ipairs({"ab_run", "dr_run"}) do
	tt = E:register_t("fx_kr4_035_" .. action, "fx")
	for i = 1, 4 do
		local s = E:clone_c("sprite")
		s.prefix, s.name = "kr4_hh_shatra_ship_layer" .. i, action
		s.draw_order, s.z, s.loop = i, Z_OBJECTS_COVERS + 4, false
		s.anchor = V.v(0.5, action == "ab_run" and 0.22 or 0.18)
		s.sort_y_offset = -100
		tt.render.sprites[i] = s
	end
	if action == "ab_run" then
		local shadow = E:clone_c("sprite")
		shadow.name, shadow.animated, shadow.is_shadow = "kr4_hh_shatra_ship_shadow", false, true
		shadow.z, shadow.alpha = Z_DECALS, 0
		tt.render.sprites[5] = shadow
		E:add_comps(tt, "tween")
		tt.tween.remove = false
		tt.tween.props[1].sprite_id = 5
		tt.tween.props[1].keys = {{0, 0}, {0.8, 255}, {4, 255}, {4.7, 0}}
	end
end

local function taunt(store, actor, key, dying)
	U.animation_start(actor, dying and "tauntDeath" or "taunt", nil, store.tick_ts, true, nil, true)
	U.y_wait_unconditional(store, 0.3)
	cinematic.speak(store, "ENEMY_SHATRA_" .. key, V.v(actor.pos.x, actor.pos.y - 25), "top", "violet", 2.5)
	U.y_wait_unconditional(store, 2.5)
	U.animation_start(actor, dying and "idleDeath" or "idleFight", nil, store.tick_ts, true, nil, true)
end

local function ship(store, pos, ray)
	S:queue("shatra_ship_in")
	S:queue("shatra_ship_out", {
		delay = 4
	})
	S:queue(ray and "shatra_deathray" or "shatra_abduction", {
		delay = ray and 1.36 or 1.63
	})
	return SU.insert_sprite(store, ray and "fx_kr4_035_dr_run" or "fx_kr4_035_ab_run", pos)
end

tt = E:register_t("decal_kr4_035_dafpunk_goblins", "decal")
for i = 1, 3 do
	local s = E:clone_c("sprite")
	s.name = "kr4_hh_dafpunk_goblins_layer" .. i .. "_run"
	s.z, s.draw_order = Z_OBJECTS_COVERS, i
	tt.render.sprites[i] = s
end

tt = E:register_t("decal_kr4_035_shatra", "decal_scripted")
tt.ray_priority = {
	["3"] = 1,
	["7"] = 1,
	["8"] = 1,
	["12"] = 2,
	["1"] = 2,
	["9"] = 3,
	["4"] = 3,
	["6"] = 3,
	["5"] = 4,
	["11"] = 5,
	["2"] = 5
}
for i = 1, 7 do
	local s = E:clone_c("sprite")
	s.prefix = "kr4_hh_shatra_layer" .. i
	s.name, s.draw_order = "idle", i
	s.z = Z_OBJECTS_COVERS
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	while store.wave_group_number < 15 do
		coroutine.yield()
	end
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	signal.emit("wave-notification", "icon", "enemy_shatra")
	U.mark_seen(store, "enemy_shatra")
	S:queue("shatra_intro")
	U.y_animation_play_default(this, "spawn", nil, store.tick_ts)
	S:queue("MusicBossFight_kr4_035")
	U.animation_start(this, "idleFight", nil, store.tick_ts, true, nil, true)
	U.y_wait_unconditional(store, 0.5)
	taunt(store, this, "INTRO_TAUNT_1")
	taunt(store, this, "INTRO_TAUNT_2")
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	local speech = store.tick_ts + math.random(10, 20)
	local ray, beam = store.tick_ts + 5, store.tick_ts + 15
	while not store.waves_finished or LU.has_alive_enemies(store) do
		if store.tick_ts >= ray then
			ray = store.tick_ts + 20
			local towers, best = {}, math.huge
			for _, tower in pairs(store.towers) do
				local priority = this.ray_priority[tower.tower.holder_id]
				if priority and priority <= best and tower.tower.can_be_mod and not tower.tower_holder and not tower.tower.blocked and not tower.pending_removal then
					if priority < best then
						towers, best = {}, priority
					end
					towers[#towers + 1] = tower
				end
			end
			if #towers > 0 then
				local t = table.random(towers)
				ship(store, t.pos, true)
				U.animation_start(this, "action", nil, store.tick_ts, true, nil, true)
				U.y_wait_unconditional(store, 2.6)
				if store.entities[t.id] then
					TU.destroy_tower(store, t)
				end
				U.y_wait_unconditional(store, 2.4)
				U.animation_start(this, "idleFight", nil, store.tick_ts, true, nil, true)
			end
		elseif store.tick_ts >= beam then
			beam = store.tick_ts + 15
			local bans = bit.bor(F_HERO, F_FLYING)
			local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 1000, F_INSTAKILL, bans)
			if soldiers then
				for _, soldier in ipairs(table.random_order(soldiers)) do
					local group = U.find_soldiers_in_range(store.soldiers, soldier.pos, 0, 70, F_INSTAKILL, bans)
					if group and #group >= 2 then
						local saucer = ship(store, soldier.pos, false)
						U.animation_start(this, "action", nil, store.tick_ts, true, nil, true)
						U.y_wait_unconditional(store, 1.8)
						local targets = U.find_soldiers_in_range(store.soldiers, saucer.pos, 0, 70, F_INSTAKILL, bans) or {}
						for i = 1, math.min(3, #targets) do
							U.queue_damage(store, E.assign_damage(DAMAGE_EAT, 0, this.id, targets[i].id))
						end
						U.y_wait_unconditional(store, 3.2)
						U.animation_start(this, "idleFight", nil, store.tick_ts, true, nil, true)
						break
					end
				end
			end
		elseif store.tick_ts >= speech then
			taunt(store, this, "BATTLE_TAUNT_" .. math.random(5))
			speech = store.tick_ts + math.random(10, 20)
		end
		coroutine.yield()
	end
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	S:queue("shatra_death")
	U.y_animation_play_default(this, "death", nil, store.tick_ts)
	U.animation_start(this, "idleDeath", nil, store.tick_ts, true, nil, true)
	U.y_wait_unconditional(store, 0.5)
	taunt(store, this, "END_TAUNT_1", true)
	local rescue = SU.insert_sprite(store, "fx_kr4_035_ab_run", this.pos)
	rescue.render.sprites[5].hidden = true
	U.y_wait_unconditional(store, 1.63)
	S:queue("shatra_abduction_death")
	U.y_animation_play_default(this, "actionDeath", nil, store.tick_ts)
	U.sprites_hide(this)
	while store.entities[rescue.id] do
		coroutine.yield()
	end
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	store.level.awaiting_boss = false
	simulation:queue_remove_entity(this)
end
