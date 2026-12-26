local E = require("entity_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local function interactive_decal(name, anchor, rect, layers)
	local tt = E:register_t("decal_kr4_008_" .. name, "decal_scripted")
	E:add_comps(tt, "ui")
	tt.ui.can_select = false
	tt.ui.click_rect = rect
	local sprites = tt.render.sprites
	for i = 2, layers do
		sprites[i] = E:clone_c("sprite")
	end
	for i, sprite in ipairs(sprites) do
		sprite.prefix = "stage_kr4_008_" .. name .. (layers == 1 and "" or "_layer" .. i)
		sprite.anchor.y = anchor
		sprite.z = Z_OBJECTS
	end
	return tt
end

local function wait_for_click(this)
	this.ui.can_click = true
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.clicked = nil
	this.ui.can_click = false
end

local tt = interactive_decal("olaf", 0.12, V.r(-22, -8, 44, 54), 1)
tt.main_script.update = function(this, store)
	wait_for_click(this)
	U.y_animation_play_once_specific_no_flip(this, "toOlaf", store.tick_ts, 1)
	U.animation_start(this, "dance", nil, store.tick_ts, true, 1, true)
	wait_for_click(this)
	U.y_animation_play_once_specific_no_flip(this, "death", store.tick_ts, 1)
	simulation:queue_remove_entity(this)
end

tt = interactive_decal("horn", 0.33, V.r(-40, -33, 117, 125), 5)
tt.main_script.update = function(this, store)
	while true do
		wait_for_click(this)
		U.y_animation_play_default(this, "in", nil, store.tick_ts)
		U.y_animation_play_default(this, "lookLoop", nil, store.tick_ts)
		S:queue("stage_kr4_008_vikinggirl")
		U.y_animation_play_default(this, "warn", nil, store.tick_ts)
		U.y_animation_play_default(this, "toPlay", nil, store.tick_ts)
		U.animation_start(this, "playLoop", nil, store.tick_ts, true, nil, true)
		S:queue("stage_kr4_008_greathorn")
		this.ui.can_click = true
		local interrupted = U.y_wait_conditional(store, 3, function()
			return this.ui.clicked
		end)
		this.ui.can_click = false
		this.ui.clicked = nil
		if interrupted then
			U.y_animation_play_default(this, "toCurse", nil, store.tick_ts)
			S:queue("stage_kr4_008_vikinggirl")
			U.y_animation_play(this, "curseLoop", nil, store.tick_ts, 3)
			U.y_animation_play_default(this, "outCurse", nil, store.tick_ts)
		else
			U.y_animation_play_default(this, "outPlay", nil, store.tick_ts)
		end
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end

tt = E:register_t("fx_kr4_008_troll_skater", "fx")
tt.render.sprites[1].name = "stage_kr4_008_skater_hit"
tt.render.sprites[1].z = Z_OBJECTS_COVERS

tt = interactive_decal("mast", 0.22, V.r(-40, -10, 80, 130), 3)
tt.main_script.update = function(this, store)
	while true do
		wait_for_click(this)
		local troll = E:create_entity("fx_kr4_008_troll_skater")
		troll.pos = V.v(913, 811)
		troll.render.sprites[1].ts = store.tick_ts
		simulation:queue_insert_entity(troll)
		U.y_wait_unconditional(store, U.fts(33))
		U.y_animation_play_default(this, "hit", nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end
