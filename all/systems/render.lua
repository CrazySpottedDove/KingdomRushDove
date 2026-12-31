local render = {}
local perf = require("dove_modules.perf.perf")
local I = require("lib.klove.image_db")
local SH = require("klove.shader_db")
local V = require("lib.klua.vector")
local RU = require("render_utils")

require("all.constants")

render.name = "render"
local F = require("lib.klove.font_db")

local BAR_COLORS = {"bg", "fg", "black"}
local CLEANUP_INTERVAL = 512

function render:init(store)
	store.render_frames = {}
	store.render_frames_count = 0
	store.render_frames_start_idx = 1
	store.render_state = {
		health_bars = {},
		cleanup_at = CLEANUP_INTERVAL,
		refresh = true
	}

	self._hb_ss = I:s(HEALTH_BAR_FRAME_NAME)
	self._hb_sizes = HEALTH_BAR_SIZES[store.texture_size] or HEALTH_BAR_SIZES.default
	self._hb_colors = HEALTH_BAR_COLORS
end

function render:on_insert_unconditional(entity, store)
	if entity.render then
		if entity.texts then
			for i = 1, #entity.texts.list do
				local t = entity.texts.list[i]
				if not I.db_images[t.image_name] then
					local image = F:create_text_image(t.text, t.size, t.alignment, t.font_name, t.font_size, t.color, t.line_height, store.screen_scale, t.fit_height, t.debug_bg)
					I:add_image(t.image_name, image, "temp_game_texts", store.screen_scale, true)
				end
			end
		end

		store.render_state.refresh = true
		local render_frames = store.render_frames
		local r = entity.render
		local tracked = r._track_e_pos
		local draw_pos
		if tracked and DRAW_FPS * store.tick_length > 1 then
			draw_pos = {
				source = tracked,
				dx = 0,
				dy = 0
			}
		end
		for i = 1, #r.sprites do
			local s = r.sprites[i]
			s._draw_order = 100000 * (s.draw_order or i) + entity.id
			if s.pos == tracked then
				s._draw_pos = draw_pos
			end

			if s.shader and not r._runtime_shaders then
				s._shader = SH:get(s.shader)
			end

			store.render_frames_count = store.render_frames_count + 1
			render_frames[store.render_frames_count] = s
		end

		if entity.health_bar then
			store.render_state.health_bars[entity.id] = entity
			local hb = entity.health_bar
			local size = self._hb_sizes[hb.type]
			local order = (hb.draw_order and 100000 * hb.draw_order or 200001) + entity.id
			local pos = V.vv(0)
			for i = #hb.frames, 1, -1 do
				hb.frames[i].marked_to_remove = true
				hb.frames[i] = nil
			end
			for i = 1, hb.black_bar_hp and 3 or 2 do
				local color = BAR_COLORS[i]
				hb.frames[i] = {
					flip_x = false,
					pos = pos,
					_draw_pos = draw_pos,
					r = 0,
					alpha = 255,
					anchor = V.vv(0),
					offset = V.v(hb.offset.x - size.x * 0.5, hb.offset.y),
					_draw_order = order + (i == 3 and 0 or i),
					z = Z_OBJECTS,
					sort_y_offset = hb.sort_y_offset,
					ss = self._hb_ss,
					color = hb.colors and hb.colors[color] or self._hb_colors[color],
					bar_width = size.x,
					scale = V.v(size.x, size.y),
					hidden = true
				}
			end
		end
	end
end

function render:on_remove_unconditional(entity, store)
	if entity.render then
		store.render_state.refresh = true
		if entity.texts then
			for i = 1, #entity.texts.list do
				local t = entity.texts.list[i]
				entity.render.sprites[t.sprite_id].hidden = true
			end
		end
		if entity.health_bar then
			store.render_state.health_bars[entity.id] = nil
			for i = #entity.health_bar.frames, 1, -1 do
				local f = entity.health_bar.frames[i]

				f.marked_to_remove = true
				entity.health_bar.frames[i] = nil
			end
		end
	end
end

--- 回溯或连续追帧时限制失效帧的滞留量，正常显示时由 on_render_update 一并回收。
function render:on_tick_end(dt, ts, store)
	local state = store.render_state
	state.refresh = true
	if store.render_frames_count >= state.cleanup_at then
		local frames = store.render_frames
		local count = 0
		for i = 1, store.render_frames_count do
			local s = frames[i]
			if not s.marked_to_remove then
				count = count + 1
				frames[count] = s
			end
		end
		for i = count + 1, store.render_frames_count do
			frames[i] = nil
		end
		store.render_frames_count = count
		state.cleanup_at = count + CLEANUP_INTERVAL
	end
end

function render:on_render_update(dt, ts, store)
	perf.start("render")

	local state = store.render_state
	if state.refresh then
		for _, e in pairs(state.health_bars) do
			local hb = e.health_bar
			local frames = hb.frames
			local fb = frames[1]
			local hp, max_hp = e.health.hp, e.health.hp_max
			local hidden = hp == max_hp or hb.hidden or false
			if hidden ~= fb.hidden then
				for i = 1, #frames do
					local f = frames[i]
					f.hidden = hidden
					f.marked_to_remove = hidden
					if not hidden then
						store.render_frames_count = store.render_frames_count + 1
						store.render_frames[store.render_frames_count] = f
					end
				end
			end
			if not hidden then
				local ff = frames[2]
				fb.pos.x, fb.pos.y = e.pos.x, e.pos.y
				if hb.black_bar_hp then
					ff.scale.x = hp / hb.black_bar_hp * ff.bar_width
					fb.scale.x = max_hp / hb.black_bar_hp * fb.bar_width
				elseif hp > max_hp then
					ff.scale.x = ff.bar_width
					ff.color = hb.colors and hb.colors.fg2 or self._hb_colors.fg2
				else
					ff.scale.x = hp / max_hp * ff.bar_width
					ff.color = hb.colors and hb.colors.fg or self._hb_colors.fg
				end
			end
		end
	end

	local n = RU.prepare_frames(store)
	state.refresh = false
	state.cleanup_at = store.render_frames_count + CLEANUP_INTERVAL
	perf.set_frames(n)
	perf.stop("render")
end

return render
