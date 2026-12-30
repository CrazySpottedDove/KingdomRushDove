local animation = {
	name = "animation"
}
local log = require("lib.klua.log"):new("animation")
local perf = require("dove_modules.perf.perf")
local A = require("animation_db")
local EXO = require("all.exoskeleton")
local V = require("lib.klua.vector")
local MAX_INTERPOLATED_STEP_SQ = 64 * 64
local missing = {
	0,
	link = A.EMPTY_LINK
}

--- 骨骼挂点使用逻辑坐标，供下个逻辑步的脚本读取。
local function apply_exo(s, frame, store)
	s.exo_frame = frame
	if frame then
		local exo = EXO:get_exo_by_frame(frame)
		if next(exo.attach_idx) then
			local e = store.entities[s._render_e_id]
			local pos = s.pos == e.render._track_e_pos and e.pos or s.pos
			EXO:update_attach_points(s, exo, pos)
		end
	end
end

function animation:init(store)
	store.animation_sprites = {}
	store.animation_sprites_count = 0
end

function animation:on_insert_unconditional(entity, store)
	local r = entity.render
	if r then
		if entity.texts then
			for i = 1, #entity.texts.list do
				local t = entity.texts.list[i]
				local s = r.sprites[t.sprite_id]
				t.image_name = "_tmp_text_" .. t.text
				t.image_group = "texts"
				s.name = t.image_name
				s.animated = false
			end
		end

		local sprites = store.animation_sprites
		local tracked = r._track_e_pos
		for i = 1, #r.sprites do
			local s = r.sprites[i]
			s.marked_to_remove = false
			s._render_e_id = entity.id
			sprites[#sprites + 1] = s
			if s.random_ts then
				s.ts = (love.math.random() - 1) * s.random_ts
			end
			if not s.pos then
				if not tracked then
					tracked = V.v(entity.pos.x, entity.pos.y)
					r._track_e_pos = tracked
					s._track_e = true
				end
				s.pos = tracked
			end
		end
	end
end

function animation:on_remove_unconditional(entity, store)
	local r = entity.render
	if r then
		for i = #r.sprites, 1, -1 do
			r.sprites[i].marked_to_remove = true
		end
	end
end

--- 在本步所有脚本与补间完成后推进动画，即使本步不绘制也要更新 runs。
function animation:on_tick_end(dt, ts, store)
	perf.start("animation")
	local sprites = store.animation_sprites
	local count = 0
	for i = 1, #sprites do
		local s = sprites[i]
		if not s.marked_to_remove then
			count = count + 1
			if count ~= i then
				sprites[count] = s
			end
			local pos = s._draw_pos
			if pos and s.pos ~= pos.source then
				s._draw_pos = nil
				pos = nil
			end
			if s._track_e then
				local e = store.entities[s._render_e_id]
				if pos then
					local dx, dy = e.pos.x - s.pos.x, e.pos.y - s.pos.y
					if dx * dx + dy * dy > MAX_INTERPOLATED_STEP_SQ or e.teleport and e.teleport.pending then
						dx, dy = 0, 0
					end
					pos.dx, pos.dy = dx, dy
				end
				s.pos.x, s.pos.y = e.pos.x, e.pos.y
			end

			if s.ts > ts then
				s.hidden = true
				s._hidden_for_ts = true
			elseif s._hidden_for_ts then
				s.hidden = false
				s._hidden_for_ts = false
			end

			local last_runs = s.runs
			if s.animated then
				local a = s._animation
				if not a or s._link_name ~= s.name or s._link_prefix ~= s.prefix then
					local key = s.prefix and (s.prefix .. "_" .. s.name) or s.name
					a = A.db[key]
					if not a then
						if not A.missing_animations[key] then
							log.error("animation %s not found", key)
							A.missing_animations[key] = true
						end
						a = missing
					end
					s._animation = a
					s._link_name = s.name
					s._link_prefix = s.prefix
				end

				if a[1] > 0 then
					s.frame_idx, s.runs = A.frame_index(a[1], ts - s.ts + s.time_offset, s.loop, s.fps or A.fps, dt)
				else
					s.frame_idx, s.runs = 1, 0
				end
				if s.exo then
					local frame = a.link and a.link[s.frame_idx]
					apply_exo(s, frame and frame.exo_name and frame or nil, store)
				else
					s.sync_flag = last_runs ~= s.runs
				end
			else
				s.runs = 0
				s.frame_idx = 1
				if s.exo then
					apply_exo(s, EXO:f(s.name), store)
				else
					s.sync_flag = last_runs ~= 0
				end
			end

			if s.hide_after_runs and s.runs >= s.hide_after_runs then
				s.hidden = true
			end
		end
	end
	for i = count + 1, #sprites do
		sprites[i] = nil
	end
	store.animation_sprites_count = count
	perf.stop("animation")
end

return animation
