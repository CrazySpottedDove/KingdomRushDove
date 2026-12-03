local E = require("entity_db")
local S = require("sound_db")
local signal = require("lib.hump.signal")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")

local tt = E:register_t("decal_stage_kr4_002_bilbo", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.click_rect = V.r(14, -12, 46, 70)
tt.render.sprites[2] = E:clone_c("sprite")
for i, sprite in ipairs(tt.render.sprites) do
	sprite.prefix = "stage_kr4_002_bilbo_layer" .. i
	sprite.name = "idle"
	sprite.anchor = V.v(0.5, 0.16)
	sprite.z = Z_DECALS
	sprite.draw_order = i
end

tt.main_script.update = function(this, store)
	local start_ts = store.tick_ts
	while not this.ui.clicked do
		if store.tick_ts - start_ts > 5 then
			U.animation_start_once_specific_no_flip(this, "active", store.tick_ts, 1)
			U.animation_start_once_specific_no_flip(this, "active", store.tick_ts, 2)
			U.y_animation_wait_specific(this, 1)
			start_ts = store.tick_ts
			U.animation_start_loop_specific(this, "idle", nil, store.tick_ts, 1)
			U.animation_start_loop_specific(this, "idle", nil, store.tick_ts, 2)
		end
		coroutine.yield()
	end
	this.ui.clicked = nil
	this.ui.can_click = false
	U.animation_start(this, "appear", nil, store.tick_ts, false)
	U.y_wait(store, 0.5)
	S:queue("level1_hobbit_footsteps")
	U.y_wait(store, 1.8)
	S:queue("level1_hobbit_keyreveal")
	U.y_wait(store, 0.9)
	S:queue("level1_hobbit_opendoor")
	U.y_wait(store, 3.8)
	S:queue("level1_hobbit_fireburst")
	U.y_animation_wait(this, 1)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_stage_kr4_002_cloud", "decal_scripted")
for i = 1, 5 do
	local sprite = E:clone_c("sprite")
	sprite.name = "stage_1_clouds"
	sprite.animated = false
	sprite.z = Z_BACKGROUND - 1
	sprite.offset.y = (i % 2) * 38
	sprite.alpha = 220
	tt.render.sprites[i] = sprite
end
tt.main_script.update = function(this, store)
	local margin = 340
	local left = store.world_bounds.left - margin
	local width = store.world_bounds.right + margin - left
	local sprites = this.render.sprites
	local spacing = width / #sprites
	local start = store.tick_ts

	while true do
		local distance = (store.tick_ts - start) * 24
		for i, sprite in ipairs(sprites) do
			sprite.offset.x = left + ((i - 0.5) * spacing + distance) % width - this.pos.x
		end
		coroutine.yield()
	end
end

local door_id, bridge_id, left_chain_id, right_chain_id = 1, 2, 3, 4
local left_fire_id, right_fire_id, dust_id, smoke_id = 5, 6, 7, 8

tt = E:register_t("decal_stage_kr4_002_gate", "decal_scripted")
local gate_sprites = {{
	name = "Stage1_door",
	offset = V.v(114, 147),
	z = Z_OBJECTS + 1,
	animated = false
}, {
	name = "Stage1_doorOpen",
	z = Z_DECALS,
	animated = false,
	hidden = true
}, {
	name = "stage_kr4_002_chain_left",
	offset = V.v(-62, 60),
	anchor = V.v(0.5, 0.171),
	z = Z_DECALS,
	hidden = true
}, {
	name = "stage_kr4_002_chain_right",
	offset = V.v(136, -33),
	anchor = V.v(0.5, 0.156),
	z = Z_OBJECTS,
	hidden = true
}, {
	name = "stage_kr4_002_brazier_fire",
	offset = V.v(-157, 23),
	z = Z_EFFECTS,
	loop = true
}, {
	name = "stage_kr4_002_brazier_fire",
	offset = V.v(40, -66),
	z = Z_EFFECTS,
	loop = true
}, {
	name = "stage_kr4_002_bridge_dirt",
	offset = V.v(-24, 13),
	z = Z_EFFECTS,
	hidden = true
}, {
	name = "stage_kr4_002_bridge_smoke",
	offset = V.v(70, -11),
	z = Z_EFFECTS,
	hidden = true
}}
for i, data in ipairs(gate_sprites) do
	local sprite = E:clone_c("sprite")
	for key, value in pairs(data) do
		sprite[key] = value
	end
	tt.render.sprites[i] = sprite
end

tt.main_script.update = function(this, store)
	local sprites = this.render.sprites
	local door = sprites[door_id]
	local left_chain, right_chain = sprites[left_chain_id], sprites[right_chain_id]

	if store.level_mode == GAME_MODE_CAMPAIGN then
		U.y_wait_unconditional(store, 1)
		S:queue("level1_great_dwarf_door")
		U.y_wait_unconditional(store, 0.35)
		local start = store.tick_ts
		while store.tick_ts < start + 0.9 do
			local t = (store.tick_ts - start) / 0.9
			door.offset.x = 114 + 2 * math.sin(t * 6 * math.pi)
			door.offset.y = 147 - 12 * t
			coroutine.yield()
		end

		start = store.tick_ts
		while store.tick_ts < start + 0.16 do
			local t = (store.tick_ts - start) / 0.16
			door.offset.x = 114 - 12 * t * t
			door.offset.y = 135 - 62 * t * t
			door.r = 0.12 * t * t
			coroutine.yield()
		end
	end

	door.hidden = true
	sprites[bridge_id].hidden = false
	left_chain.hidden = false
	right_chain.hidden = false

	if store.level_mode == GAME_MODE_CAMPAIGN then
		U.animation_start(this, left_chain.name, nil, store.tick_ts, false, left_chain_id)
		U.animation_start(this, right_chain.name, nil, store.tick_ts, false, right_chain_id)
		sprites[dust_id].hidden = false
		sprites[smoke_id].hidden = false
		U.animation_start(this, sprites[dust_id].name, nil, store.tick_ts, false, dust_id)
		U.animation_start(this, sprites[smoke_id].name, nil, store.tick_ts, false, smoke_id)
		for i = left_fire_id, right_fire_id do
			sprites[i].offset.x = sprites[i].offset.x + 55
			sprites[i].offset.y = sprites[i].offset.y + 18
			U.animation_start(this, "stage_kr4_002_brazier_out", nil, store.tick_ts, false, i)
		end

		U.y_animation_wait(this, smoke_id)
	end

	left_chain.name = "Stage1_chainEngineLeft_0015"
	right_chain.name = "Stage1_chainEngineRight_0015"
	left_chain.animated = false
	right_chain.animated = false
	store.level.gate_ready = true
	sprites[dust_id].hidden = true
	sprites[smoke_id].hidden = true

	if store.level_mode == GAME_MODE_CAMPAIGN then
		U.y_animation_wait(this, right_fire_id)
	end

	sprites[left_fire_id].hidden = true
	sprites[right_fire_id].hidden = true
end
