local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local v = V.v
local shore = v(242, 466)

local function sail(this, store, destination)
	U.set_destination(this, destination)
	while not U.walk(this, store.tick_length) do
		coroutine.yield()
	end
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
	U.update_max_speed(this, V.dist(start.x, start.y, shore.x, shore.y) / 5)
	U.animation_start(this, nil, nil, store.tick_ts, true, nil, true)
	S:queue("stage_kr4_009_vikingship_oar")
	sail(this, store, shore)
	S:queue("stage_kr4_009_vikingship_strand")
	U.y_wait_unconditional(store, 1)
	U.sprites_show(this, 4, 4)
	S:queue("stage_kr4_009_vikingship_dooropens")
	U.y_animation_play_once_specific_no_flip(this, "openDoor", store.tick_ts, 4)

	for _, passenger in ipairs(this.passengers) do
		local enemy = E:create_entity(passenger[1])
		enemy.pos = v(255, 485)
		enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = 2, passenger[2], 75
		enemy.motion.forced_waypoint = P:node_pos(2, passenger[2], 75)
		simulation:queue_insert_entity(enemy)
		U.y_wait_unconditional(store, this.interval)
	end

	U.y_wait_unconditional(store, 2)
	U.y_animation_play_once_specific_no_flip(this, "closeDoor", store.tick_ts, 4)
	U.sprites_hide(this, 4, 4)
	S:queue("stage_kr4_009_vikingship_retreat")
	sail(this, store, start)
	simulation:queue_remove_entity(this)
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

local penguin_animations = {"dance", "flutter", "look"}
tt = E:register_t("decal_kr4_009_penguin", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-11, -5, 22, 25)
tt.render.sprites[1].prefix = "stage_kr4_009_penguin"
tt.render.sprites[1].anchor.y = 0.15
tt.render.sprites[1].z = Z_DECALS
tt.main_script.update = function(this, store)
	while true do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		S:queue("stage_kr4_009_penguin")
		local name = penguin_animations[math.random(1, #penguin_animations)]
		U.y_animation_play_once_specific_no_flip(this, name, store.tick_ts, 1)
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
	local dive = false
	while true do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		S:queue("stage_kr4_009_seal")
		if dive then
			U.y_animation_play_once_specific_no_flip(this, "in", store.tick_ts, 1)
			U.y_wait_unconditional(store, 1)
			U.y_animation_play_once_specific_no_flip(this, "out", store.tick_ts, 1)
		else
			U.y_animation_play_once_specific_no_flip(this, "clap", store.tick_ts, 1)
		end
		dive = not dive
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		this.ui.can_click = true
	end
end
