local U = require("utils")
local signal = require("lib.hump.signal")
local shoutbox = require("shoutbox")

local cinematic = {}

local colors = {
	red = {233, 74, 30, 255},
	orange = {233, 124, 30, 255},
	violet = {169, 60, 255, 255}
}

function cinematic.speak(store, key, pos, tail, color, duration)
	shoutbox.show(store, {
		text_key = key,
		pos = pos,
		tail = tail,
		duration = duration,
		dialog = colors[color],
		bg_color = {32, 39, 42, 255},
		font = "taunts",
		font_size = 13,
		line_height = 1,
		max_width = 160,
		padding = 14,
		padding_y = 10
	})
end

function cinematic.start_intro(store)
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	for _, e in pairs(store.entities) do
		if e.template_name == "decal_defend_point" then
			U.sprites_hide(e)
			e.tween.disabled = true
		elseif e.template_name == "decal_defense_flag" then
			U.sprites_hide(e)
		end
	end
end

function cinematic.end_intro(store, wave_thread)
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	U.y_wait_unconditional(store, 0.75)
	for _, e in pairs(store.entities) do
		if e.template_name == "decal_defend_point" then
			U.sprites_show(e)
			e.tween.ts = store.tick_ts
			e.tween.disabled = false
		elseif e.template_name == "decal_defense_flag" then
			U.sprites_show(e)
		end
	end
	store.wave_spawn_thread = wave_thread
end

return cinematic
