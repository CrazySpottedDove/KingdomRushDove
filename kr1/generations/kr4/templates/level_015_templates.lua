local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local scripts = require("game_scripts")
local simulation = require("simulation")
local bit = require("bit")
local bor = bit.bor

local function layers(tt, prefix, count, animation, anchor)
	for i = 1, count do
		local sprite = E:clone_c("sprite")
		sprite.name = animation
		sprite.prefix = "stage_kr4_015_" .. prefix .. i
		sprite.anchor.y = anchor
		sprite.z = Z_OBJECTS
		tt.render.sprites[i] = sprite
	end
end

local tt = E:register_t("decal_kr4_015_house", "decal")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "golem_house_0001"
tt.render.sprites[1].anchor.y = 0.28
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "golem_house_shadow"
tt.render.sprites[2].anchor.y = 0.28
tt.render.sprites[2].z = Z_DECALS + 1

tt = E:register_t("decal_kr4_015_house_magic", "decal_tween")
tt.render.sprites[1].name = "golem_house_fx_run"
tt.render.sprites[1].offset.y = 47
tt.render.sprites[1].z = Z_EFFECTS
tt.tween.props[1].keys = {{0, 0}, {0.33, 255}, {1.67, 255}, {2, 0}}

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
		local node = P:nearest_nodes(this.pos.x, this.pos.y, nil, nil, true)[1]
		local enemy = SU.insert_sprite(store, event[2], this.pos)
		enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = node[1], node[2], node[3]
		enemy.motion.forced_waypoint = P:node_pos(node[1], node[2], node[3])
	end
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_015_light", "decal_scripted")
E:add_comps(tt, "ui")
layers(tt, "light_", 3, "run", 0.14)
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.click_rect = V.r(-20, 0, 40, 62)
tt.main_script.update = function(this, store)
	local shift = math.random(0, 27) / FPS
	for _, sprite in ipairs(this.render.sprites) do
		sprite.ts = store.tick_ts - shift
		sprite.anchor.y = this.render.sprites[1].anchor.y
	end
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.can_click = false
	S:queue("stage_kr4_015_lantern_break")
	U.y_animation_play_default(this, "action", nil, store.tick_ts)
end

tt = E:register_t("decal_kr4_015_ladle", "decal")
layers(tt, "ladle_", 2, "walk", 0)
for _, sprite in ipairs(tt.render.sprites) do
	sprite.z = Z_OBJECTS_COVERS + 1
end
tt.render.sprites[3] = E:clone_c("sprite")
tt.render.sprites[3].animated = false
tt.render.sprites[3].name = "stage_kr4_015_ladle_shadow"
tt.render.sprites[3].scale = V.v(1, 1)
tt.render.sprites[3].z = Z_DECALS + 1

local function y_fly_ladle(store, ladle, dest)
	local pos = ladle.pos
	local duration = V.dist(pos.x, pos.y, dest.x, dest.y) / 65
	local sprites = ladle.render.sprites
	U.y_ease_keys(store, {pos, pos}, {"x", "y"}, {pos.x, pos.y}, {dest.x, dest.y}, duration, nil, function()
		local phase = (1 - math.cos(store.tick_ts * math.pi / 0.45)) * 0.5
		sprites[1].offset.y = -7 * phase
		sprites[2].offset.y = -7 * phase
		sprites[3].scale.x = 0.9 + 0.1 * phase
		sprites[3].scale.y = sprites[3].scale.x
	end)
end

tt = E:register_t("decal_kr4_015_cauldron", "decal_scripted")
layers(tt, "cauldron_", 3, "idle", 0)
tt.main_script.update = function(this, store)
	while not store.waves_finished do
		if this.destination then
			U.y_animation_play_default(this, "out", nil, store.tick_ts)
			U.animation_start_default(this, "idleEmpty", nil, store.tick_ts, true)
			local ladle = SU.insert_sprite(store, "decal_kr4_015_ladle", this.pos)
			y_fly_ladle(store, ladle, this.destination)
			U.y_animation_play_default(ladle, "action", nil, store.tick_ts)
			local aura = SU.insert_sprite(store, "aura_kr4_015_poison", this.destination)
			aura.aura.source_id = this.source_id
			local pool = E:create_entity("decal_kr4_015_poison")
			pool.pos = this.destination
			simulation:queue_insert_entity(pool)
			U.animation_start_default(ladle, "emptyWalk", nil, store.tick_ts, true)
			y_fly_ladle(store, ladle, this.pos)
			simulation:queue_remove_entity(ladle)
			U.y_animation_play_default(this, "in", nil, store.tick_ts)
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			this.destination = nil
		end
		coroutine.yield()
	end
end

tt = E:register_t("decal_kr4_015_toad", "decal_scripted")
layers(tt, "toad_", 4, "inactive", 0.35)
tt.main_script.update = function(this, store)
	while store.wave_group_number < 1 do
		coroutine.yield()
	end
	U.y_animation_play_default(this, "wakeUp", nil, store.tick_ts)
	U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	local center = V.v(this.pos.x - 44, this.pos.y - 62)
	local function edible(enemy)
		return enemy.template_name ~= "enemy_golem_house"
	end
	while not store.waves_finished do
		local targets = U.find_enemies_in_range(store, center, 0, 70, F_EAT, F_FLYING, edible)
		if targets and #targets >= 2 then
			local ts = store.tick_ts
			U.animation_start_default(this, "eat", nil, ts, false)
			U.y_wait_unconditional(store, 0.02)
			for i = 1, 2 do
				U.queue_damage(store, E.assign_damage(DAMAGE_EAT, 0, this.id, targets[i].id))
			end
			U.y_animation_wait_default(this)
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			U.y_wait_unconditional(store, ts + 5 - store.tick_ts)
		else
			U.y_wait_unconditional(store, 0.1)
		end
	end
end

tt = E:register_t("mod_kr4_015_shield", "mod_kr4_magnus_shield")
tt.render.sprites[1].prefix = "stage_kr4_015_shield"

tt = E:register_t("mod_kr4_015_block", "mod_crystal_serpent")
tt.modifier.duration = 3
tt.render.sprites[1].anchor.y = 0.48
tt.render.sprites[1].offset.y = 19
tt.render.sprites[1].prefix = "stage_kr4_015_block"
tt.main_script.update = function(this, store)
	local m = this.modifier
	local tower = store.entities[m.target_id]
	SU.tower_block_inc(tower)
	U.y_animation_play_default(this, "start", nil, store.tick_ts)
	U.animation_start_default(this, "loop", nil, store.tick_ts, true)
	U.y_wait_unconditional(store, m.ts + m.duration - store.tick_ts)
	SU.tower_block_dec(tower)
	U.y_animation_play_default(this, "end", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("mod_kr4_015_poison", "mod_poison")
tt.modifier.duration = 1
tt.dps.damage_every = 0.33
tt.dps.damage_min = 4
tt.dps.damage_max = 4
tt.dps.damage_type = DAMAGE_TRUE
tt.dps.kill = true

tt = E:register_t("aura_kr4_015_poison", "aura")
tt.aura.mod = "mod_kr4_015_poison"
tt.aura.duration = 10
tt.aura.radius = 90
tt.aura.cycle_time = 0.1
tt.aura.vis_flags = F_POISON
tt.aura.vis_bans = bor(F_ENEMY, F_FLYING)
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod.update

tt = E:register_t("decal_kr4_015_poison", "decal_tween")
E:add_comps(tt, "main_script")
tt.render.sprites[1].name = "stage_kr4_015_ladle_poison_intro"
tt.render.sprites[1].z = Z_DECALS
tt.tween.props[1].keys = {{0, 255}, {9.5, 255}, {10, 0}}
for _, cfg in ipairs({
	{"steam", -30, 0, 0, 0},
	{"steam", -10, 7, 0.2, 0, true},
	{"steam", 10, 7, 0.5, 0.8},
	{"steam", 30, 0, 0, 0},
	{"steam", 0, -20, 0.4, 0},
	{"bubble", 0, -28, 0, 0.25},
	{"bubble", -10, -13, 0.1, 0.35, true},
	{"bubble", -31, -8, 0.1, 0.35},
	{"bubble", 10, -17, 0.25, 0.5},
	{"bubble", 35, -12, 0.2, 0.45, true},
	{"bubble", 0, 7, 0.2, 0.45, true},
	{"steam", 0, -15, 0.4, 0.8}
}) do
	local i = #tt.render.sprites + 1
	local sprite = E:clone_c("sprite")
	sprite.name = "stage_kr4_015_ladle_poison_" .. cfg[1] .. "_run"
	sprite.anchor.y = 0
	sprite.offset = V.v(cfg[2], cfg[3])
	sprite.flip_x = cfg[6]
	sprite.z = Z_OBJECTS
	tt.render.sprites[i] = sprite
	local prop = E:clone_c("tween_prop")
	prop.sprite_id = i
	prop.keys = {{cfg[4], 0}, {cfg[4] + math.max(cfg[5], 1 / FPS), 255}, {9.5, 255}, {10, 0}}
	tt.tween.props[i] = prop
end
tt.main_script.update = function(this, store)
	this.tween.ts = store.tick_ts
	for i = 2, #this.render.sprites do
		local sprite = this.render.sprites[i]
		sprite.ts = store.tick_ts + this.tween.props[i].keys[1][1]
	end
	U.y_animation_play_once_specific_no_flip(this, "stage_kr4_015_ladle_poison_intro", store.tick_ts, 1)
	U.animation_start_loop_specific(this, "stage_kr4_015_ladle_poison_run", false, store.tick_ts, 1)
end

local function can_block(tower)
	return not tower.pending_removal and not tower.tower_holder and tower.tower.can_be_mod and not tower.tower.blocked and tower.tower.type ~= "build_animation"
end

tt = E:register_t("decal_kr4_015_magnus", "decal_scripted")
E:add_comps(tt, "taunts")
layers(tt, "magnus_layer", 30, "idleClosed", 0.136)
tt.taunts.duration = 2.5
tt.taunts.shoutbox = {
	tail = "bottom",
	border_color = {140, 101, 165, 255},
	bg_color = {27, 24, 30, 255},
	dialog = {233, 189, 255, 255},
	duration = tt.taunts.duration
}
for name, key in pairs({
	intro = "INTRO",
	ending = "END",
	battle = "BATTLE"
}) do
	local set = E:clone_c("taunt_set")
	set.format = "ENEMY_MAGNUS_" .. key .. "_TAUNT_%d"
	set.end_idx = name == "battle" and 6 or 2
	tt.taunts.sets[name] = set
end
tt.taunts.pos = V.v(496, 534)
tt.colors = {
	block = "blue",
	shield = "orange",
	spoon = "violet"
}
tt.excluded = {
	enemy_griffin_bombardier = true,
	enemy_high_sorcerer = true,
	enemy_guardian_eagle = true,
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
	local wave, next_ts, event = 0, 0, nil
	local house = this.houses[1]
	local color = "idle"
	while store.wave_group_number == 0 do
		coroutine.yield()
	end
	local taunt_ts = store.tick_ts + math.random(30, 50)
	while not store.waves_finished do
		if wave ~= store.wave_group_number then
			wave, next_ts = store.wave_group_number, store.tick_ts
			event = this.schedule[wave]
			if house and wave >= house.wave and not house.ts then
				house.ts = store.tick_ts + house.delay
			end
			local next_color = event and this.colors[event[1]]
			if next_color and next_color ~= color then
				U.y_animation_play_default(this, color .. "Out", nil, store.tick_ts)
				U.y_animation_play_default(this, next_color .. "In", nil, store.tick_ts)
				color = next_color
				U.animation_start_default(this, color .. "Idle", nil, store.tick_ts, true)
			end
		end
		if store.tick_ts >= taunt_ts then
			SU.y_show_taunt_set(store, this.taunts, "battle")
			taunt_ts = store.tick_ts + math.random(30, 50)
		end
		local awaken = house and house.ts and store.tick_ts >= house.ts
		if awaken or event and store.tick_ts >= next_ts then
			local skill = awaken and "shield" or event[1]
			local targets, count, mod_name, center
			if not awaken and skill == "shield" then
				mod_name = "mod_kr4_015_shield"
				targets = U.find_enemies_in_range(store, this.pos, 0, 9999, F_MOD, 0, function(e)
					return not this.excluded[e.template_name] and not U.has_modifier(store, e, mod_name)
				end)
				if targets and #targets >= 2 then
					count = math.min(#targets, 3)
				end
			elseif skill == "block" then
				mod_name = "mod_kr4_015_block"
				targets = table.filter(store.towers, function(_, tower)
					return can_block(tower)
				end)
				if #targets > 0 then
					count = math.min(#targets, 3)
				end
			elseif skill == "spoon" and not this.cauldron.destination then
				local best = 1
				local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 9999, F_POISON, F_FLYING)
				for _, soldier in ipairs(soldiers or {}) do
					local nearby = 0
					for _, other in ipairs(soldiers) do
						if U.is_inside_ellipse(other.pos, soldier.pos, 120) then
							nearby = nearby + 1
						end
					end
					if nearby > best then
						best = nearby
						center = soldier.pos
					end
				end
			end
			if awaken or count or center then
				U.animation_start_default(this, skill, nil, store.tick_ts, false)
				if awaken then
					U.y_wait_unconditional(store, 0.1)
					SU.insert_sprite(store, "decal_kr4_015_house_magic", house.pos)
					simulation:queue_remove_entity(house.decal)
					local enemy = SU.insert_sprite(store, "enemy_golem_house", house.pos, house.flip)
					enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = house.path, 1, house.node
					enemy.motion.forced_waypoint = P:node_pos(house.path, 1, house.node)
					table.remove(this.houses, 1)
					house = this.houses[1]
				elseif center then
					this.cauldron.destination = V.vclone(center)
					this.cauldron.source_id = this.id
				else
					U.y_wait_unconditional(store, 0.3)
					targets = table.random_order(targets)
					for i = 1, count do
						local target = targets[i]
						if store.entities[target.id] and (skill == "shield" and not target.health.dead or skill == "block" and can_block(target)) then
							local mod = E:create_entity(mod_name)
							mod.modifier.source_id = this.id
							mod.modifier.target_id = target.id
							mod.pos = target.pos
							simulation:queue_insert_entity(mod)
						end
					end
				end
				U.y_animation_wait_default(this)
				U.animation_start_default(this, skill .. "Loop", nil, store.tick_ts, true)
				U.y_wait_unconditional(store, (awaken or skill == "block") and 2 or 3)
				U.y_animation_play_default(this, skill .. "End", nil, store.tick_ts)
				U.animation_start_default(this, color .. "Idle", nil, store.tick_ts, true)
				if not awaken then
					next_ts = store.tick_ts + event[2]
				end
			else
				next_ts = store.tick_ts + 1
			end
		end
		coroutine.yield()
	end
	this.finished = true
end

tt = E:register_t("fx_kr4_015_explosion", "fx")
tt.render.sprites[1].name = "stage_kr4_015_magnus_tower_destroyed_explosion_run"
tt.render.sprites[1].z = Z_EFFECTS

tt = E:register_t("decal_kr4_015_smoke", "decal")
tt.render.sprites[1].name = "stage_kr4_015_magnus_tower_destroyed_smog_run"
tt.render.sprites[1].z = Z_OBJECTS_COVERS
tt.render.sprites[1].anchor.y = 0

tt = E:register_t("decal_kr4_015_ruins", "decal")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "magnus_tower_destroyed"
tt.render.sprites[1].anchor.y = 0.23
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "magnus_tower_destroyed_fallen"
tt.render.sprites[2].offset = V.v(9, 72)
tt.render.sprites[2].z = Z_OBJECTS_COVERS + 1

tt = E:register_t("decal_kr4_015_cage", "decal")
tt.render.sprites[1].prefix = "stage_kr4_015_veznan_cage"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].anchor.y = 0.18
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 2
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "stage_kr4_015_veznan_cage_decal"
tt.render.sprites[2].animated = false
tt.render.sprites[2].z = Z_OBJECTS_COVERS
