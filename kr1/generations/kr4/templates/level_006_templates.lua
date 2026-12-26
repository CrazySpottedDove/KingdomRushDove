local A = require("animation_db")
local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local v = V.v
local line = {
	enemy = "enemy_chomp_bot",
	path = 5,
	pos = v(250, 575)
}
local machine = {
	enemy = "enemy_mechadwarf",
	path = 6,
	pos = v(871, 592)
}
local schedule = {
	[GAME_MODE_CAMPAIGN] = {
		{6, 5, line, 1, 3},
		{6, 20, line, 1, 2, 3},
		{8, 5, machine, 1},
		{8, 65, machine, 1},
		{10, 5, line, 1, 2, 3},
		{10, 20, line, 1, 2, 3},
		{10, 35, line, 1, 2, 3},
		{10, 50, line, 1, 2, 3},
		{12, 3, machine, 1},
		{12, 30, machine, 1},
		{12, 45, machine, 1},
		{15, 3, machine, 1},
		{15, 35, machine, 1},
		{15, 50, machine, 1},
		{15, 55, machine, 2}
	},
	[GAME_MODE_HEROIC] = {
		{1, 0, line, 1, 2},
		{1, 16, line, 1, 2},
		{1, 32, line, 1, 2},
		{1, 48, line, 1, 2},
		{1, 64, line, 1, 3},
		{1, 80, line, 1, 3},
		{1, 96, line, 1, 3},
		{3, 0, line, 1, 2, 3},
		{3, 16, line, 1, 2, 3},
		{3, 32, line, 1, 2, 3},
		{3, 48, line, 1, 2, 3},
		{3, 64, line, 1, 2, 3},
		{3, 80, line, 1, 2, 3},
		{4, 0, line, 1, 2, 3},
		{4, 15, line, 1, 2, 3},
		{4, 25, machine, 1},
		{4, 30, line, 1, 2, 3},
		{4, 45, line, 1, 2, 3},
		{4, 60, line, 1, 2, 3},
		{4, 73, line, 1, 2, 3},
		{4, 86, line, 1, 2, 3},
		{4, 99, line, 1, 2, 3},
		{5, 20, machine, 1},
		{5, 50, machine, 1},
		{5, 80, machine, 1},
		{6, 0, line, 1, 2},
		{6, 12, line, 1, 2},
		{6, 24, line, 1, 2},
		{6, 30, machine, 1},
		{6, 36, line, 1, 2},
		{6, 48, line, 1, 2},
		{6, 55, machine, 1},
		{6, 60, line, 1, 2, 3},
		{6, 72, line, 1, 2, 3},
		{6, 80, machine, 1},
		{6, 84, line, 1, 2, 3},
		{6, 96, line, 1, 2, 3},
		{6, 100, machine, 1},
		{6, 108, line, 1, 2, 3}
	},
	[GAME_MODE_IRON] = {
		{1, 150, machine, 1},
		{1, 185, line, 1, 2},
		{1, 210, line, 1, 2},
		{1, 220, machine, 1},
		{1, 235, line, 1, 2},
		{1, 260, line, 1, 2, 3},
		{1, 285, line, 1, 2, 3},
		{1, 310, line, 1, 2, 3},
		{1, 400, line, 1, 2, 3},
		{1, 420, machine, 1},
		{1, 420, line, 1, 2, 3},
		{1, 440, line, 1, 2, 3},
		{1, 450, machine, 1},
		{1, 460, line, 1, 2, 3},
		{1, 475, line, 1, 2, 3},
		{1, 480, machine, 1},
		{1, 490, line, 1, 2, 3},
		{1, 505, line, 1, 2, 3},
		{1, 520, line, 1, 2, 3},
		{1, 535, line, 1, 2, 3}
	}
}

local function set_layers(template, name, count, animation, anchor_y, z)
	local sprites = template.render.sprites
	for i = 2, count do
		sprites[i] = E:clone_c("sprite")
	end
	for i, sprite in ipairs(sprites) do
		sprite.prefix = "stage_kr4_006_" .. name .. "_layer" .. i
		sprite.name = animation
		sprite.anchor.y = anchor_y
		sprite.z = z
	end
end

local tt = E:register_t("decal_kr4_006_line", "decal_scripted")
set_layers(tt, "line", 7, "move", 0.5, Z_DECALS)
tt.render.sprites[4].z = Z_DECALS + 2
tt.render.sprites[5].z = Z_DECALS + 3
tt.render.sprites[6].z = Z_OBJECTS_COVERS + 1
tt.render.sprites[7].z = Z_DECALS + 2

local belt_frames = 19
local belt_pitch = 28.25
local belt_steps = {-4.5, 2, 8, 17, 20.5, 20.5, 18.75, 17.5, 20.5, 23.75}

local function robot_sprite()
	local roll = math.random(20)
	return "stage_kr4_006_Stage5_robot_variety_000" .. (roll <= 16 and 1 or roll - 15)
end

for i = 1, 4 do
	local sprite = E:clone_c("sprite")
	sprite.animated = false
	local x = (i - 3) * belt_pitch + belt_steps[1]
	sprite.anchor = v(17.5 / 40, 1 - 42.5 / 49)
	sprite.offset = v(x, -19 - x * 0.035)
	sprite.z = Z_DECALS + 1
	tt.render.sprites[7 + i] = sprite
end

tt.main_script.insert = function(this, store)
	for i = 1, 3, 2 do
		local sprite = this.render.sprites[i]
		sprite.animated = false
		sprite.name = A:frame_name(sprite.prefix .. "_move", 1)
	end
	for i = 8, 11 do
		this.render.sprites[i].name = robot_sprite()
	end
	return true
end

tt.main_script.update = function(this, store)
	local sprites = this.render.sprites
	local belt = sprites[3]
	local next_press = store.tick_ts + 1
	local last = 1
	while true do
		while store.tick_ts < next_press do
			coroutine.yield()
		end
		next_press = next_press + 2.75
		U.animation_start_once_specific_no_flip(this, "hammer", store.tick_ts, 7)
		U.y_animation_play_once_specific_no_flip(this, "hammer", store.tick_ts, 2)
		for i = 1, 3, 2 do
			sprites[i].animated = true
			U.animation_start_once_specific_no_flip(this, "move", store.tick_ts, i)
		end
		repeat
			local step = math.ceil(A.frame_index(belt_frames, store.tick_ts - belt.ts, false, A.fps) / 2)
			if step ~= last then
				if step < last then
					for i = 11, 9, -1 do
						sprites[i].name = sprites[i - 1].name
					end
					sprites[8].name = robot_sprite()
				end
				for i = 8, 11 do
					local x = (i - 10) * belt_pitch + belt_steps[step]
					local offset = sprites[i].offset
					offset.x = x
					offset.y = -19 - x * 0.035
				end
				last = step
			end
			coroutine.yield()
		until last == #belt_steps
	end
end

local bridge_events = {
	[GAME_MODE_CAMPAIGN] = {6, 5},
	[GAME_MODE_HEROIC] = {2, 0},
	[GAME_MODE_IRON] = {1, 65}
}

tt = E:register_t("decal_kr4_006_ramp", "decal_scripted")
tt.render.sprites[1].name = "stage_kr4_006_Stage5_ramp_pc_0001"
tt.render.sprites[1].animated = false
tt.render.sprites[1].anchor.y = 1
tt.render.sprites[1].z = Z_DECALS

tt.main_script.update = function(this, store)
	local event = bridge_events[store.level_mode]
	while store.wave_group_number < event[1] do
		coroutine.yield()
	end
	U.y_wait_unconditional(store, event[2])
	S:queue("stage_kr4_006_rightbridge")
	local sprite = this.render.sprites[1]
	sprite.animated = true
	U.y_animation_play_once_specific_no_flip(this, "stage_kr4_006_ramp_run", store.tick_ts, 1)
	sprite.name = "stage_kr4_006_Stage5_ramp_pc_0025"
	sprite.animated = false
end

tt = E:register_t("decal_kr4_006_machine", "decal_scripted")
set_layers(tt, "machine", 14, "idle", 0.1, Z_OBJECTS)

tt.main_script.update = function(this, store)
	local ramp = E:create_entity("decal_kr4_006_ramp")
	ramp.pos = v(1076, 415)
	simulation:queue_insert_entity(ramp)
	local assembly = E:create_entity("decal_kr4_006_line")
	assembly.pos = v(142, 620)
	simulation:queue_insert_entity(assembly)

	local wave, started = 0, 0
	for _, event in ipairs(schedule[store.level_mode]) do
		while true do
			if wave ~= store.wave_group_number then
				wave, started = store.wave_group_number, store.tick_ts
			end
			if wave > event[1] or wave == event[1] and store.tick_ts - started >= event[2] then
				break
			end
			coroutine.yield()
		end

		if wave == event[1] then
			local source = event[3]
			if source == machine then
				U.animation_start_default(this, "run", nil, store.tick_ts, false)
				S:queue("stage_kr4_006_mechafactory_elevator")
				S:queue("stage_kr4_006_mechafactory_construction")
				U.y_wait_unconditional(store, 3)
			else
				S:queue("stage_kr4_006_robotfactoryalarm")
				U.y_animation_play_once_specific_no_flip(assembly, "light", store.tick_ts, 5)
				S:queue("stage_kr4_006_pneumaticpress")
				U.y_animation_play_once_specific_no_flip(assembly, "open", store.tick_ts, 6)
				S:queue("stage_kr4_006_conveyorbelt")
			end

			local pi = source.path
			local ni = P:get_start_node(pi)
			for i = 4, #event do
				local enemy = E:create_entity(source.enemy)
				enemy.pos = V.vclone(source.pos)
				enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = pi, event[i], ni
				enemy.motion.forced_waypoint = P:node_pos(pi, event[i], ni)
				simulation:queue_insert_entity(enemy)
				if source == line then
					U.y_wait_unconditional(store, 0.4)
				end
			end
			if source == line then
				U.y_wait_unconditional(store, 0.6)
				U.animation_start_once_specific_no_flip(assembly, "close", store.tick_ts, 6)
			end
		end
	end
	coroutine.yield()
	store.level.factory_finished = true
end

tt = E:register_t("decal_kr4_006_bubble", "decal_delayed_play")
tt.render.sprites[1].name = "stage_kr4_006_bubble_run"
tt.render.sprites[1].hidden = true
tt.render.sprites[1].z = Z_DECALS
tt.delayed_play.min_delay = 0
tt.delayed_play.max_delay = 10
tt.delayed_play.idle_animation = nil
tt.delayed_play.play_animation = "stage_kr4_006_bubble_run"

tt = E:register_t("decal_kr4_006_hand", "decal_click_play")
tt.render.sprites[1].prefix = "stage_kr4_006_hand"
tt.render.sprites[1].z = Z_DECALS
tt.ui.can_select = false
tt.ui.click_rect = V.r(-18, -14, 36, 28)
tt.click_play.clicked_sound = "stage_kr4_006_terminator"
tt.click_play.play_once = true

tt = E:register_t("decal_kr4_006_gollum", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-10, -56, 56, 60)
tt.render.sprites[1].prefix = "stage_kr4_006_gollum"
tt.render.sprites[1].name = "ring"
tt.render.sprites[1].z = Z_DECALS

tt.main_script.update = function(this, store)
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.clicked = nil
	this.ui.can_click = false
	S:queue("stage_kr4_006_gollum_grumble")
	U.y_animation_play_once_specific_no_flip(this, "out", store.tick_ts, 1)
	U.y_animation_play_once_specific_no_flip(this, "take", store.tick_ts, 1)
	U.animation_start(this, "mine", nil, store.tick_ts, false, 1, true)
	this.ui.can_click = true

	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.can_click = false
	S:queue("stage_kr4_006_gollum_myprecious")
	U.y_animation_play_once_specific_no_flip(this, "laugh", store.tick_ts, 1)
	S:queue("stage_kr4_006_gollum_lavasplash", {
		delay = U.fts(14)
	})
	U.y_animation_play_once_specific_no_flip(this, "death", store.tick_ts, 1)
	simulation:queue_remove_entity(this)
end
