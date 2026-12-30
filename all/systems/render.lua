local render = {}
local perf = require("dove_modules.perf.perf")
local A = require("animation_db")
local I = require("lib.klove.image_db")
local SH = require("klove.shader_db")
local V = require("lib.klua.vector")
local EXO = require("all.exoskeleton")
local ffi = require("ffi")

require("all.constants")
local table_clear = require("table.clear")

ffi.cdef[[
typedef struct {
    float sort_y;
    int z;
    int draw_order;
    int lua_index;
} RenderFrameFFI;
void ffi_sort(RenderFrameFFI* arr, RenderFrameFFI* tmp, int n);
]]

local lib_render_sort
local libname

if IS_ANDROID then
	libname = "librender_sort_android.so"
else
	if jit and jit.os == "Windows" then
		libname = "all/librender_sort.dll"
	else
		libname = "all/librender_sort.so"
	end
end

local ok, lib = pcall(ffi.load, libname)

if ok and lib then
	lib_render_sort = lib
else
	local function cmp(a, b)
		if a.z ~= b.z then
			return a.z < b.z
		end

		if a.sort_y ~= b.sort_y then
			return a.sort_y > b.sort_y
		end

		if a.draw_order ~= b.draw_order then
			return a.draw_order < b.draw_order
		end

		return false
	end

	local function merge(arr, tmp, left, mid, right)
		for i = left, right do
			tmp[i] = arr[i]
		end

		local i, j, k = left, mid + 1, left

		while i <= mid and j <= right do
			if not cmp(tmp[j], tmp[i]) then
				arr[k] = tmp[i]
				i = i + 1
			else
				arr[k] = tmp[j]
				j = j + 1
			end

			k = k + 1
		end

		while i <= mid do
			arr[k] = tmp[i]
			i = i + 1
			k = k + 1
		end

		while j <= right do
			arr[k] = tmp[j]
			j = j + 1
			k = k + 1
		end
	end

	local function merge_sort(arr, tmp, left, right)
		if left < right then
			local mid = math.floor((left + right) / 2)

			merge_sort(arr, tmp, left, mid)
			merge_sort(arr, tmp, mid + 1, right)
			merge(arr, tmp, left, mid, right)
		end
	end

	lib_render_sort = {
		ffi_sort = function(arr, tmp, n)
			merge_sort(arr, tmp, 0, n - 1)
		end
	}
end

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
		swapper = {},
		cleanup_at = CLEANUP_INTERVAL,
		capacity = 8192,
		sorted = ffi.new("RenderFrameFFI[8192]"),
		scratch = ffi.new("RenderFrameFFI[8192]")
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

		local render_frames = store.render_frames
		local r = entity.render
		local tracked = r._track_e_pos
		local draw_pos
		if tracked and DRAW_FPS > 60 then
			draw_pos = {
				source = tracked,
				x = tracked.x,
				y = tracked.y,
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

			if s.shader then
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
		state.refresh = false
		local sprites = store.animation_sprites
		for i = 1, store.animation_sprites_count do
			local s = sprites[i]
			if s.exo then
				local frame = s.exo_frame
				local prefixes = s.exo_hide_prefix
				if frame and prefixes then
					local exo = EXO:get_exo_by_frame(frame)
					local buf = exo.floats
					local hidden = s.exo_hidden or {}
					s.exo_hidden = hidden
					for k = 1, frame.count do
						local o = frame.base + (k - 1) * 10
						hidden[k] = false
						if buf[o] == 1 then
							local name = exo.parts[buf[o + 1]][1]
							for p = 1, #prefixes do
								if string.find(name, prefixes[p], 1, true) then
									hidden[k] = true
									break
								end
							end
						end
					end
				else
					s.exo_hidden = nil
				end
			elseif s.animated then
				local a = s._animation
				local link = a.link or A:build_link(a, s._link_name)
				s.ss = link[s.frame_idx]
			elseif not s.ss or s.ss.id ~= I.db_atlas[s.name] then
				s.ss = I:s(s.name)
			end
		end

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

	if store.render_frames_count > state.capacity then
		state.capacity = math.max(store.render_frames_count, state.capacity * 2)
		state.sorted = ffi.new("RenderFrameFFI[" .. state.capacity .. "]")
		state.scratch = ffi.new("RenderFrameFFI[" .. state.capacity .. "]")
	end

	local render_frames = store.render_frames
	local render_frames_ffi = state.sorted
	local new_frames = state.swapper
	-- 必须保留该行！怀疑对象的写入更替引发了一些 GC 问题，导致性能暴跌。在清理后可以恢复正常
	table_clear(new_frames)

	local n = 0
	local start_idx = 1

	for i = 1, store.render_frames_count do
		local s = render_frames[i]

		if not s.marked_to_remove then
			if s.hidden then
				new_frames[start_idx] = s
				start_idx = start_idx + 1
			else
				local pos = s._draw_pos
				if pos then
					pos.x = s.pos.x - pos.dx * store.render_lag
					pos.y = s.pos.y - pos.dy * store.render_lag
				else
					pos = s.pos
				end
				local ffi_f = render_frames_ffi[n]
				ffi_f.z = s.z
				ffi_f.sort_y = s.sort_y or (s.sort_y_offset or 0) + pos.y
				ffi_f.draw_order = s._draw_order
				ffi_f.lua_index = i
				n = n + 1
			end
		end
	end

	lib_render_sort.ffi_sort(render_frames_ffi, state.scratch, n)

	local i = 0
	while i < n do
		local ffi_f = render_frames_ffi[i]
		new_frames[i + start_idx] = render_frames[ffi_f.lua_index]
		i = i + 1
	end

	store.render_frames = new_frames
	state.swapper = render_frames
	store.render_frames_count = n + start_idx - 1
	store.render_frames_start_idx = start_idx
	state.cleanup_at = store.render_frames_count + CLEANUP_INTERVAL

	perf.set_frames(n)
	perf.stop("render")
end

return render
