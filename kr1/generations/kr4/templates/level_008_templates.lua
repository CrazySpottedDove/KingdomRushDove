local E = require("entity_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local simulation = require("simulation")

local function wait_for_click(this)
	this.ui.can_click = true
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.clicked = nil
	this.ui.can_click = false
end

local tt = E:register_t("decal_kr4_008_olaf", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-22, -8, 44, 54)
tt.render.sprites[1].prefix = "stage_kr4_008_olaf"
tt.render.sprites[1].anchor.y = 0.12
tt.render.sprites[1].z = Z_OBJECTS
tt.main_script.update = function(this, store)
	wait_for_click(this)
	U.y_animation_play_once_specific_no_flip(this, "toOlaf", store.tick_ts, 1)
	U.animation_start(this, "dance", nil, store.tick_ts, true, 1, true)
	wait_for_click(this)
	U.y_animation_play_once_specific_no_flip(this, "death", store.tick_ts, 1)
end

local function play_horn(this, store, sound, duration)
	U.y_animation_play_default(this, "in", nil, store.tick_ts)
	U.y_animation_play_default(this, "lookLoop", nil, store.tick_ts)
	U.y_animation_play_default(this, "toPlay", nil, store.tick_ts)
	U.animation_start(this, "playLoop", nil, store.tick_ts, true, nil, true)
	S:queue(sound)
	U.y_wait_unconditional(store, duration)
	U.y_animation_play_default(this, "outPlay", nil, store.tick_ts)
	U.animation_start_default(this, "idle", nil, store.tick_ts, true)
end

tt = E:register_t("decal_kr4_008_horn", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.can_click = false
tt.ui.click_rect = V.r(-36, -33, 126, 137)
for i = 2, 5 do
	tt.render.sprites[i] = E:clone_c("sprite")
end
for i, sprite in ipairs(tt.render.sprites) do
	sprite.prefix = "stage_kr4_008_horn_layer" .. i
	sprite.anchor.y = 0.33
	sprite.z = Z_OBJECTS
end
tt.render.sprites[5].hidden = true
tt.main_script.update = function(this, store)
	signal.emit("hide-gui")
	play_horn(this, store, "stage_kr4_008_greathorn", 3)
	signal.emit("show-gui")
	for i = 1, 3 do
		wait_for_click(this)
		S:queue("stage_kr4_008_vikinggirl")
		U.y_animation_play_default(this, "toCurse", nil, store.tick_ts)
		U.y_animation_play(this, "curseLoop", nil, store.tick_ts, 3)
		U.y_animation_play_default(this, "outCurse", nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
	wait_for_click(this)
	this.render.sprites[5].hidden = false
	play_horn(this, store, "stage_kr4_008_carelesswhisper", 3)
end

tt = E:register_t("fx_kr4_008_troll_skater", "fx")
tt.render.sprites[1].name = "stage_kr4_008_skater_hit"
tt.render.sprites[1].z = Z_BACKGROUND_COVERS

tt = E:register_t("decal_kr4_008_mast", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-40, -10, 80, 130)
for i = 2, 3 do
	tt.render.sprites[i] = E:clone_c("sprite")
end
for i, sprite in ipairs(tt.render.sprites) do
	sprite.prefix = "stage_kr4_008_mast_layer" .. i
	sprite.anchor.y = 0.22
	sprite.z = Z_BACKGROUND_BETWEEN
end
tt.main_script.update = function(this, store)
	while true do
		wait_for_click(this)
		local troll = E:create_entity("fx_kr4_008_troll_skater")
		troll.pos = V.v(this.pos.x - 155, this.pos.y + 178)
		troll.render.sprites[1].ts = store.tick_ts
		simulation:queue_insert_entity(troll)
		U.y_wait_unconditional(store, U.fts(33))
		U.y_animation_play_default(this, "hit", nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end
