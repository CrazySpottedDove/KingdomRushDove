local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local function spawn_enemy(name, pos, pi, ni)
	local enemy = E:create_entity(name)
	enemy.pos = V.vclone(pos)
	enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = pi, 1, ni
	enemy.motion.forced_waypoint = P:node_pos(pi, 1, ni)
	simulation:queue_insert_entity(enemy)
end

local tt = E:register_t("controller_kr4_013_farm")
E:add_comps(tt, "main_script", "pos")
tt.main_script.update = function(this, store)
	local ni = P:get_start_node(this.pi)
	for i, name in ipairs(this.units) do
		if i > 1 then
			U.y_wait_unconditional(store, this.interval)
		end
		spawn_enemy(name, this.pos, this.pi, ni)
	end
	store.level.pending_farms = store.level.pending_farms - 1
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_013_windmill", "decal")
tt.render.sprites[1].name = "stage_kr4_013_windmill_layer1_run"
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "stage_kr4_013_windmill_layer2_run"

tt = E:register_t("decal_kr4_013_bridge_waves", "decal_delayed_play")
tt.render.sprites[1].name = "stage_kr4_013_bridge_waves_run"
tt.render.sprites[1].hidden = true
tt.render.sprites[1].z = Z_DECALS
tt.delayed_play.min_delay = 3
tt.delayed_play.max_delay = 10
tt.delayed_play.idle_animation = nil
tt.delayed_play.play_animation = "stage_kr4_013_bridge_waves_run"

tt = E:register_t("decal_kr4_013_lito", "decal_delayed_play")
tt.render.sprites[1].prefix = "stage_kr4_013_lito"
tt.render.sprites[1].z = Z_DECALS
tt.delayed_play.min_delay = 15
tt.delayed_play.max_delay = 45
tt.delayed_play.play_animation = "run"

tt = E:register_t("decal_kr4_013_chicken", "decal_click_play")
tt.render.sprites[1].prefix = "stage_kr4_013_barn_chicken"
tt.render.sprites[1].anchor.y = 0.11
tt.render.sprites[1].z = Z_OBJECTS + 1
tt.ui.can_select = false
tt.ui.click_rect = V.r(-32, 59, 92, 84)
tt.click_play.click_animation = "run"

local function farm_decal_update(this, store)
	local clicks = 0
	local sprite = this.render.sprites[1]
	while clicks < this.required_clicks do
		if this.ui.clicked then
			this.ui.clicked = nil
			clicks = clicks + 1
			if clicks < this.required_clicks then
				U.animation_start_once_specific_no_flip(this, table.random(this.reactions), store.tick_ts, 1)
			end
		elseif not sprite.loop and U.animation_finished_default(this) then
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		end
		coroutine.yield()
	end

	this.ui.can_click = false
	if this.death_sound then
		S:queue(this.death_sound)
	end
	if this.counts_for_joe then
		store.level.sheep_kills = store.level.sheep_kills + 1
	end
	U.y_animation_play_once_specific_no_flip(this, this.death_animation, store.tick_ts, 1)
	if this.tween then
		this.tween.props[1].ts = store.tick_ts
		this.tween.disabled = false
	else
		simulation:queue_remove_entity(this)
	end
end

local function farm_decal(name, anchor, rect)
	local tt = E:register_t("decal_kr4_013_" .. name, "decal_scripted")
	E:add_comps(tt, "ui")
	tt.ui.can_select = false
	tt.ui.click_rect = rect
	tt.render.sprites[1].prefix = "stage_kr4_013_" .. name
	tt.render.sprites[1].anchor.y = anchor
	tt.main_script.update = farm_decal_update
	return tt
end

tt = farm_decal("pumpkin", 0.33, V.r(-14, -6, 28, 24))
E:add_comps(tt, "tween")
tt.tween.disabled = true
tt.tween.props[1].keys = {{0, 255}, {0.5, 0}}
tt.required_clicks = 3
tt.reactions = {"tap"}
tt.death_animation = "explode"

tt = E:register_t("decal_kr4_013_pumpkin_small", "decal_kr4_013_pumpkin")
tt.render.sprites[1].scale = V.v(0.5, 0.5)
tt.ui.click_rect = V.r(-7, -3, 14, 12)

tt = farm_decal("sheep_big", 0.32, V.r(-18, -8, 36, 32))
tt.required_clicks = 5
tt.reactions = {"eatFlower", "eatGrass", "eatShroom"}
tt.death_animation = "death"
tt.death_sound = "linirea_high_sorcerer_sheep_explode"

tt = farm_decal("sheep_small", 0.25, V.r(-13, -5, 26, 22))
tt.required_clicks = 5
tt.reactions = {"eat"}
tt.death_animation = "death"
tt.death_sound = "linirea_high_sorcerer_sheep_explode"

tt = E:register_t("decal_kr4_013_joe", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-18, -6, 36, 40)
tt.render.sprites[1].prefix = "linirea_joe"
tt.render.sprites[1].name = "idleStanding"
tt.render.sprites[1].anchor.y = 0.14
tt.main_script.update = function(this, store)
	local actions = {"watch", "straw"}
	local next_idle = store.tick_ts + math.random(20, 40)
	local sprite = this.render.sprites[1]
	local reacted = 0
	while reacted < 5 do
		if reacted < store.level.sheep_kills then
			reacted = reacted + 1
			U.y_animation_play_once_specific_no_flip(this, "curse", store.tick_ts, 1)
			this.ui.clicked = nil
			next_idle = store.tick_ts + math.random(20, 40)
		elseif sprite.loop and (this.ui.clicked or store.tick_ts >= next_idle) then
			this.ui.clicked = nil
			U.animation_start_once_specific_no_flip(this, table.random(actions), store.tick_ts, 1)
			next_idle = store.tick_ts + math.random(20, 40)
		elseif not sprite.loop and U.animation_finished_default(this) then
			U.animation_start_default(this, "idleStanding", nil, store.tick_ts, true)
		else
			coroutine.yield()
		end
	end

	spawn_enemy("enemy_linirea_joe", this.pos, 1, 75)
	simulation:queue_remove_entity(this)
end
