local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local scripts = require("game_scripts")
local simulation = require("simulation")
local bit = require("bit")
local band = bit.band
local bor = bit.bor

local function layers(tt, prefix, count, animation, anchor, offset)
	for i = 1, count do
		local sprite = E:clone_c("sprite")
		sprite.name = animation
		sprite.prefix = "stage_kr4_015_" .. prefix .. "_" .. i
		sprite.group = prefix
		sprite.anchor.y = anchor
		sprite.z = Z_OBJECTS
		tt.render.sprites[i + offset] = sprite
	end
end

local function spawn_near_path(store, template, pos, flip_x)
	local node = P:nearest_nodes(pos.x, pos.y, nil, nil, true)[1]
	local enemy = SU.insert_sprite(store, template, pos, flip_x)
	enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = node[1], node[2], node[3]
	enemy.motion.forced_waypoint = P:node_pos(node[1], node[2], node[3])
end

local tt = E:register_t("decal_kr4_015_house", "decal_scripted")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "golem_house_0001"
tt.render.sprites[1].anchor.y = 0.28
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "golem_house_shadow"
tt.render.sprites[2].anchor.y = 0.28
tt.render.sprites[2].z = Z_DECALS + 1
tt.main_script.update = function(this, store)
	while store.wave_group_number < this.wave do
		coroutine.yield()
	end
	spawn_near_path(store, "enemy_golem_house", this.pos, this.render.sprites[1].flip_x)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("fx_kr4_015_portal", "fx")
tt.render.sprites[1].name = "stage_kr4_015_teleporter_decal_run"
tt.render.sprites[1].anchor.y = 0.16
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("controller_kr4_015_portal")
E:add_comps(tt, "pos", "main_script")
tt.main_script.update = function(this, store)
	local ts = store.tick_ts
	for _, event in ipairs(this.spawns) do
		U.y_wait_unconditional(store, ts + event[1] - store.tick_ts)
		S:queue("linirea_arcane_magus_teleport")
		SU.insert_sprite(store, "fx_kr4_015_portal", V.v(this.pos.x, this.pos.y + 20))
		spawn_near_path(store, event[2], this.pos)
	end
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_015_light", "decal_scripted")
E:add_comps(tt, "ui")
layers(tt, "light", 3, "run", 0.14, 0)
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.click_rect = V.r(-20, 0, 40, 62)
tt.main_script.update = function(this, store)
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.can_click = false
	S:queue("stage_kr4_015_lantern_break")
	U.y_animation_play_default(this, "action", nil, store.tick_ts)
end

tt = E:register_t("decal_kr4_015_ladle", "decal_scripted")
E:add_comps(tt, "ui")
layers(tt, "ladle", 2, "walk", 0, 0)
layers(tt, "cauldron", 3, "idle", 0, 2)
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.click_rect = V.r(-55, 0, 110, 100)
tt.main_script.update = function(this, store)
	while true do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		U.animation_start_group(this, "action", nil, store.tick_ts, false, "ladle")
		U.y_animation_play_group(this, "out", nil, store.tick_ts, 1, "cauldron")
		U.y_animation_play_group(this, "idleEmpty", nil, store.tick_ts, 1, "cauldron")
		U.y_animation_play_group(this, "in", nil, store.tick_ts, 1, "cauldron")
		U.animation_start_group(this, "walk", nil, store.tick_ts, true, "ladle")
		U.animation_start_group(this, "idle", nil, store.tick_ts, true, "cauldron")
		this.ui.can_click = true
	end
end

tt = E:register_t("decal_kr4_015_toad", "decal_scripted")
E:add_comps(tt, "ui")
layers(tt, "toad", 4, "inactive", 0.35, 0)
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.click_rect = V.r(-55, -12, 110, 110)
tt.main_script.update = function(this, store)
	local action = "wakeUp"
	while true do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		U.y_animation_play_default(this, action, nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		action = "eat"
		this.ui.can_click = true
	end
end

tt = E:register_t("mod_kr4_015_shield", "mod_kr4_magnus_shield")
tt.render.sprites[1].prefix = "stage_kr4_015_shield"

tt = E:register_t("mod_kr4_015_block", "mod_crystal_serpent")
tt.modifier.duration = 6
tt.render.sprites[1].anchor.y = 0.5
tt.render.sprites[1].prefix = "stage_kr4_015_block"

tt = E:register_t("mod_kr4_015_poison", "mod_poison")
tt.modifier.duration = 1
tt.dps.damage_every = 0.33
tt.dps.damage_min = 4
tt.dps.damage_max = 4
tt.dps.damage_type = DAMAGE_TRUE
tt.dps.kill = true

tt = E:register_t("aura_kr4_015_poison", "aura")
E:add_comps(tt, "render")
tt.aura.mod = "mod_kr4_015_poison"
tt.aura.duration = 15
tt.aura.radius = 90
tt.aura.cycle_time = 0.33
tt.aura.vis_flags = F_POISON
tt.aura.vis_bans = bor(F_ENEMY, F_FLYING)
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = function(this, store)
	U.animation_start_once_specific_no_flip(this, "stage_kr4_015_ladle_poison_steam_intro", store.tick_ts, 3)
	U.y_animation_play_once_specific_no_flip(this, "stage_kr4_015_ladle_poison_intro", store.tick_ts, 1)
	U.animation_start_loop_specific(this, "stage_kr4_015_ladle_poison_run", false, store.tick_ts, 1)
	U.animation_start_loop_specific(this, "stage_kr4_015_ladle_poison_steam_run", false, store.tick_ts, 3)
	scripts.aura_apply_mod.update(this, store)
end
for i, suffix in ipairs({"intro", "bubble_run", "steam_intro"}) do
	local sprite = E:clone_c("sprite")
	sprite.name = "stage_kr4_015_ladle_poison_" .. suffix
	sprite.z = Z_DECALS + i
	tt.render.sprites[i] = sprite
end

local function can_block(tower, pos)
	return not tower.pending_removal and not tower.barrack and tower.tower.can_be_mod and not tower.tower.blocked and tower.tower.type ~= "build_animation" and not tower.template_name:find("^tower_wicked_sisters") and not tower.template_name:find("^tower_balloon") and not tower.template_name:find("^zeppelin") and U.is_inside_ellipse(tower.pos, pos, 420)
end

tt = E:register_t("decal_kr4_015_magnus", "decal_scripted")
layers(tt, "magnus", 30, "idle", 0.136, 0)
tt.excluded = {
	enemy_griffin_bombardier = true,
	enemy_falconeer = true,
	enemy_desert_eagle = true,
	enemy_hunting_dog = true,
	enemy_golem_house = true
}
tt.schedule = {
	[2] = {"shield", 25},
	[3] = {"shield", 25},
	[4] = {"block", 20},
	[5] = {"spoon", 20},
	[6] = {"shield", 25},
	[7] = {"spoon", 20},
	[8] = {"block", 20},
	[9] = {"block", 15},
	[10] = {"shield", 22},
	[11] = {"spoon", 15},
	[12] = {"spoon", 15},
	[13] = {"block", 15},
	[14] = {"shield", 15},
	[15] = {"block", 15}
}
tt.main_script.update = function(this, store)
	local wave, next_ts = 0, 0
	while not store.waves_finished do
		if wave ~= store.wave_group_number then
			wave, next_ts = store.wave_group_number, store.tick_ts
		end
		local event = this.schedule[wave]
		if event and store.tick_ts >= next_ts then
			local skill = event[1]
			local targets, count, mod_name, center
			if skill == "shield" then
				mod_name = "mod_kr4_015_shield"
				targets = U.find_enemies_in_range(store, this.pos, 0, 9999, F_MOD, 0, function(e)
					return not this.excluded[e.template_name] and not e.template_name:find("^enemy_high_sorcerer") and not U.has_modifier(store, e, mod_name)
				end)
				if targets and #targets >= 2 then
					count = math.min(#targets, math.random(2, 5))
				end
			elseif skill == "block" then
				mod_name = "mod_kr4_015_block"
				targets = table.filter(store.towers, function(_, tower)
					return can_block(tower, this.pos)
				end)
				if #targets > 0 then
					count = math.min(#targets, 3)
				end
			else
				local centers = table.filter(store.soldiers, function(_, soldier)
					if soldier.health.dead or soldier.pending_removal or band(soldier.vis.flags, F_FLYING) ~= 0 or band(soldier.vis.bans, F_POISON) ~= 0 then
						return false
					end
					local nearby = U.find_soldiers_in_range(store.soldiers, soldier.pos, 0, 120, F_POISON, F_FLYING)
					return nearby and #nearby >= 2
				end)
				if #centers > 0 then
					center = V.vclone(table.random(centers).pos)
				end
			end
			if count or center then
				U.y_animation_play_default(this, skill, nil, store.tick_ts)
				if center then
					local aura = SU.insert_sprite(store, "aura_kr4_015_poison", center)
					aura.aura.source_id = this.id
				else
					targets = table.random_order(targets)
					for i = 1, count do
						local target = targets[i]
						if store.entities[target.id] and (skill == "shield" and not target.health.dead or skill == "block" and can_block(target, this.pos)) then
							local mod = E:create_entity(mod_name)
							mod.modifier.source_id = this.id
							mod.modifier.target_id = target.id
							mod.pos = target.pos
							simulation:queue_insert_entity(mod)
						end
					end
				end
				U.animation_start_default(this, skill .. "Loop", nil, store.tick_ts, true)
				U.y_wait_unconditional(store, 0.25)
				U.y_animation_play_default(this, skill .. "End", nil, store.tick_ts)
				U.animation_start_default(this, "idle", nil, store.tick_ts, true)
				next_ts = store.tick_ts + event[2]
			else
				next_ts = store.tick_ts + 1
			end
		end
		coroutine.yield()
	end
end
