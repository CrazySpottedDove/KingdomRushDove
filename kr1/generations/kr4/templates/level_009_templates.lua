local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local v = V.v
local shore = v(242, 466)

local function walk_to(this, store, destination)
	U.set_destination(this, destination)
	while not U.walk(this, store.tick_length) do
		coroutine.yield()
	end
end

local function disembark(this, store)
	local body, shadow = this.render.sprites[1], this.render.sprites[2]
	local bans, body_z, shadow_z = this.vis.bans, body.z, shadow.z
	this.vis.bans = F_ALL
	this.health_bar.hidden = true
	U.animation_start(this, "walk", false, store.tick_ts, true, 1, true)
	walk_to(this, store, v(shore.x + 59, shore.y))
	shadow.z = Z_OBJECTS_COVERS + 3
	body.z = Z_OBJECTS_COVERS + 4
	walk_to(this, store, v(shore.x + 116, shore.y - 36))
	body.z, shadow.z = body_z, shadow_z
	this.health_bar.hidden = false
	this.vis.bans = bans
	this.motion.forced_waypoint = P:node_pos(2, this.nav_path.spi, 75)
	this.main_script.update = E:get_template(this.template_name).main_script.update
	this.main_script.update(this, store)
end

local tt = E:register_t("decal_kr4_009_ship", "decal_scripted")
E:add_comps(tt, "motion")
for i, name in ipairs({"loop", "rowings", "water", "openDoor"}) do
	local sprite = i == 1 and tt.render.sprites[1] or E:clone_c("sprite")
	sprite.prefix = "stage_kr4_009_ship"
	sprite.name = name
	sprite.anchor.y = 0.2
	sprite.z = Z_OBJECTS_COVERS
	tt.render.sprites[i] = sprite
end
tt.render.sprites[2].z = Z_OBJECTS_COVERS + 1
tt.render.sprites[3].z = Z_OBJECTS_COVERS - 1
tt.render.sprites[4].z = Z_OBJECTS_COVERS + 2
tt.render.sprites[4].hidden = true

tt.main_script.remove = function(this, store)
	store.level.pending_ships = store.level.pending_ships - 1
	return true
end

tt.main_script.update = function(this, store)
	local start = V.vclone(this.pos)
	local distance = V.dist(start.x, start.y, shore.x, shore.y)
	U.update_max_speed(this, distance / 5.5)
	U.animation_start(this, nil, nil, store.tick_ts, true, nil, true)
	S:queue("stage_kr4_009_vikingship_oar")
	walk_to(this, store, shore)
	this.render.sprites[2].hidden = true
	S:queue("stage_kr4_009_vikingship_strand")
	U.y_wait_unconditional(store, 1.9)
	U.sprites_show(this, 4, 4)
	S:queue("stage_kr4_009_vikingship_dooropens")
	U.y_animation_play_once_specific_no_flip(this, "openDoor", store.tick_ts, 4)

	for _, passenger in ipairs(this.passengers) do
		local enemy = E:create_entity(passenger[1])
		enemy.pos = v(this.pos.x + 38, this.pos.y + 7)
		enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = 2, passenger[2], 75
		enemy.main_script.update = disembark
		simulation:queue_insert_entity(enemy)
		U.y_wait_unconditional(store, this.interval)
	end

	U.y_wait_unconditional(store, 2)
	U.y_animation_play_once_specific_no_flip(this, "closeDoor", store.tick_ts, 4)
	U.sprites_hide(this, 4, 4)
	S:queue("stage_kr4_009_vikingship_retreat")
	this.render.sprites[2].hidden = false
	U.update_max_speed(this, distance / 4.8)
	walk_to(this, store, start)
	simulation:queue_remove_entity(this)
end

local iceberg_events = {
	[GAME_MODE_CAMPAIGN] = {
		wave = 8,
		delay = 14
	},
	[GAME_MODE_HEROIC] = {
		wave = 3,
		delay = 25
	},
	[GAME_MODE_IRON] = {
		wave = 1,
		delay = 60
	}
}

tt = E:register_t("decal_kr4_009_iceberg", "decal_scripted")
tt.render.sprites[1].name = "stage_kr4_009_Stage8_iceberg"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_DECALS - 10
for i, name in ipairs({"cracks", "splash"}) do
	local sprite = E:clone_c("sprite")
	sprite.name = "stage_kr4_009_iceberg_" .. name
	sprite.offset = v(-35, 88)
	sprite.z = Z_DECALS - 10 + i
	sprite.hidden = true
	tt.render.sprites[i + 1] = sprite
end
tt.main_script.update = function(this, store)
	local event = iceberg_events[store.level_mode]
	while store.wave_group_number < event.wave do
		coroutine.yield()
	end
	U.y_wait_unconditional(store, event.delay)
	U.y_ease_keys(store, {this.pos, this.pos}, {"x", "y"}, {this.pos.x, this.pos.y}, {760, 37}, 4)
	U.sprites_show(this, 2, 3)
	U.animation_start(this, nil, nil, store.tick_ts, false)
	U.y_animation_wait(this, 3)
	this.render.sprites[3].hidden = true
end

tt = E:register_t("decal_kr4_009_water", "decal")
tt.render.sprites[1].name = "stage_kr4_009_water_run"
tt.render.sprites[1].z = Z_BACKGROUND_BETWEEN

tt = E:register_t("decal_kr4_009_fish", "decal_delayed_play")
tt.render.sprites[1].name = "stage_kr4_009_fish_run"
tt.render.sprites[1].hidden = true
tt.render.sprites[1].z = Z_DECALS
tt.delayed_play.min_delay = 5
tt.delayed_play.max_delay = 15
tt.delayed_play.idle_animation = nil
tt.delayed_play.play_animation = "stage_kr4_009_fish_run"

tt = E:register_t("decal_kr4_009_penguin", "decal_scripted")
tt.idle_animations = {"walk", "flutter", "dance", "look"}
tt.render.sprites[1].prefix = "stage_kr4_009_penguin"
tt.render.sprites[1].anchor.y = 0.04
tt.render.sprites[1].z = Z_DECALS
tt.main_script.update = function(this, store)
	local target = this.walk_x
	while true do
		U.y_wait_unconditional(store, math.random(5, 10))
		local name = this.idle_animations[math.random(1, #this.idle_animations)]
		if name == "walk" then
			local start = this.pos.x
			U.animation_start(this, name, target < start, store.tick_ts, true, 1, true)
			U.y_ease_key(store, this.pos, "x", start, target, 3)
			target = start
		else
			U.y_animation_play_once_specific_no_flip(this, name, store.tick_ts, 1)
		end
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end

tt = E:register_t("decal_kr4_009_tiny_penguin", "decal_kr4_009_penguin")
tt.idle_animations = {"walk", "flutter", "dance"}
tt.render.sprites[1].prefix = "stage_kr4_009_tiny_penguin"
tt.render.sprites[1].anchor.y = 0.1

tt = E:register_t("decal_kr4_009_boxing_penguin", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-9, -3, 18, 20)
tt.render.sprites[1].prefix = "stage_kr4_009_boxing_penguin"
tt.render.sprites[1].anchor.y = 0.2
tt.render.sprites[1].z = Z_DECALS
tt.main_script.update = function(this, store)
	while true do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		S:queue("stage_kr4_009_penguin")
		U.y_animation_play_once_specific_no_flip(this, "punch", store.tick_ts, 1)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		this.ui.can_click = true
	end
end

tt = E:register_t("decal_kr4_009_seal", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-25, -5, 46, 34)
tt.render.sprites[1].prefix = "stage_kr4_009_seal"
tt.render.sprites[1].anchor.y = 0.48
tt.render.sprites[1].z = Z_DECALS
tt.main_script.update = function(this, store)
	local sprite = this.render.sprites[1]
	while true do
		local clap_ts = store.tick_ts + math.random(10, 15)
		while not this.ui.clicked and store.tick_ts < clap_ts do
			coroutine.yield()
		end
		if not this.ui.clicked then
			U.animation_start_once_specific_no_flip(this, "clap", store.tick_ts, 1)
			while not this.ui.clicked and sprite.runs == 0 do
				coroutine.yield()
			end
		end
		if this.ui.clicked then
			this.ui.clicked = nil
			this.ui.can_click = false
			S:queue("stage_kr4_009_seal")
			U.y_animation_play_once_specific_no_flip(this, "in", store.tick_ts, 1)
			U.y_wait_unconditional(store, math.random(3, 5))
			U.y_animation_play_once_specific_no_flip(this, "out", store.tick_ts, 1)
			this.ui.can_click = true
		end
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end
