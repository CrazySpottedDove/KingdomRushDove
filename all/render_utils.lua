-- chunkname: @./all/render_utils.lua
local ffi = require("ffi")
local I = require("lib.klove.image_db")
local A = require("animation_db")
local EXO = require("all.exoskeleton")
local G = love.graphics
local RU = {}

local Command = ffi.typeof([[
	struct {
		uint32_t frame;
		float x, y, angle, sx, sy, ox, oy, kx, ky;
		float r, g, b, a;
	}
]])
local SpriteState = ffi.typeof([[
	struct {
		double x, y, dx, dy, sort_y, sort_dy;
		int32_t z, draw_order;
		uint32_t previous, index;
		float half_width, half_height;
		uint32_t frame;
		float angle, sx, sy, ox, oy, kx, ky;
		float r, g, b, a;
	}
]])
local STILL = {
	dx = 0,
	dy = 0
}
local StatePtr = ffi.typeof("$ *", SpriteState)
local CAPACITY = 256
local INV_255 = 1 / 255
local batch, buffer, commands, count
local frame_ids, revision
local shader, shader_args
local snapshot, states, capacity, current, visible_count

function RU.new_command_buffer(capacity)
	local data = love.data.newByteData(capacity * ffi.sizeof(Command))
	return data, ffi.cast(ffi.typeof("$ *", Command), data:getFFIPointer())
end

function RU.init()
	batch = G.newMultiSpriteBatch(CAPACITY, "stream")
	buffer, commands = RU.new_command_buffer(CAPACITY)
	capacity, visible_count, current = 0, 0, nil
	count = 0
	frame_ids, revision = {}, I.frame_revision
	local pixel = love.image.newImageData(1, 1)
	pixel:setPixel(0, 0, 1, 1, 1, 1)
	I:add_image(HEALTH_BAR_FRAME_NAME, G.newTexture(pixel), HEALTH_BAR_FRAME_NAME, 1)
end

local function flush()
	if count > 0 then
		batch:drawBuffer(buffer, count)
		count = 0
	end
end

local function finish()
	flush()
	if shader then
		G.setShader()
		shader, shader_args = nil, nil
	end
end

local function register_frame(ss)
	local id = batch:registerFrame(I:i(ss.atlas), ss.quad)
	frame_ids[ss.id] = id

	return id
end

local function set_color(cmd, f, alpha)
	local color = f.color
	if color then
		cmd.r, cmd.g, cmd.b = color[1] * INV_255, color[2] * INV_255, color[3] * INV_255
	else
		cmd.r, cmd.g, cmd.b = 1, 1, 1
	end
	cmd.a = alpha * INV_255
end

local function next_command(f)
	local layers = f._shader and f._shader_layers
	if layers and layers.program.shader ~= f._shader then
		layers = nil
	end
	local args = layers or f._shader and f.shader_args
	if shader ~= f._shader or shader_args ~= args then
		flush()
		shader, shader_args = f._shader, args
		G.setShader(shader)
		if layers then
			for _, uniform in ipairs(layers.program.uniforms) do
				shader:send(uniform.name, layers.args[uniform.layer][uniform.field] or uniform.default)
			end
		elseif shader_args then
			for k, v in pairs(shader_args) do
				shader:send(k, v)
			end
		end
	end

	if count == CAPACITY then
		flush()
	end

	count = count + 1
	return commands[count - 1]
end

local function fill_sprite(cmd, s, ss)
	local sx = s.flip_x and -ss.ref_scale or ss.ref_scale
	local sy = s.flip_y and -ss.ref_scale or ss.ref_scale
	if s.scale then
		sx, sy = sx * s.scale.x, sy * s.scale.y
	end
	cmd.frame = frame_ids[ss.id] or register_frame(ss)
	cmd.angle, cmd.sx, cmd.sy = -s.r, sx, sy
	cmd.ox = s.anchor.x * ss.size[0] - ss.trim[0]
	cmd.oy = (1 - s.anchor.y) * ss.size[1] - ss.trim[1]
	cmd.kx, cmd.ky = s.kx or 0, s.ky or 0
	set_color(cmd, s, s.alpha)
	return sx, sy
end

local function visible(bounds, ss, x, y, sx, sy)
	local hw = ss.size[0] * math.abs(sx) * 0.5
	local hh = ss.size[1] * math.abs(sy) * 0.5
	return x + hw >= bounds.left and x - hw <= bounds.right and y + hh >= bounds.top and y - hh <= bounds.bottom
end

local function draw_sprite(f, base_x, base_y, cull_bounds)
	local flip_x = f.flip_x and -1 or 1
	local flip_y = f.flip_y and -1 or 1
	local scale_x, scale_y = flip_x, flip_y
	if f.scale then
		scale_x = scale_x * f.scale.x
		scale_y = scale_y * f.scale.y
	end

	local frame = f.exo_frame
	if frame then
		local exo = EXO:get_exo_by_frame(frame)
		local buf = exo.floats
		local flip = flip_x * flip_y
		local cr, sr
		if f.r ~= 0 then
			cr, sr = math.cos(-f.r), math.sin(-f.r)
		end

		for index = 0, frame.count - 1 do
			local o = frame.base + index * 10
			if buf[o] ~= 8 and not (f.exo_hidden and f.exo_hidden[index + 1]) then
				local id = buf[o + 1]
				local dx, dy = buf[o + 3] * scale_x, buf[o + 4] * scale_y
				if cr then
					dx, dy = dx * cr - dy * sr, dx * sr + dy * cr
				end
				local angle = -f.r + buf[o + 7] * flip
				local part = exo.parts[id]
				local ss = I:s(part[1])
				local ref = ss.ref_scale
				local sx, sy = buf[o + 5] * ref * scale_x, buf[o + 6] * ref * scale_y
				local x, y = base_x + dx, REF_H - base_y + dy
				if not cull_bounds or visible(cull_bounds, ss, x, y, sx, sy) then
					local ox = 0.5 * ss.size[0] - ss.trim[0] - part[2] / ref
					local oy = 0.5 * ss.size[1] - ss.trim[1] - part[3] / ref
					local cmd = next_command(f)
					cmd.frame = frame_ids[ss.id] or register_frame(ss)
					cmd.x, cmd.y, cmd.angle = x, y, angle
					cmd.sx, cmd.sy, cmd.ox, cmd.oy = sx, sy, ox, oy
					cmd.kx, cmd.ky = buf[o + 8] or 0, buf[o + 9] or 0
					set_color(cmd, f, f.alpha * buf[o + 2])
				end
			end
		end
	else
		local ss = f.ss
		local x, y = base_x, REF_H - base_y
		local sx, sy = scale_x * ss.ref_scale, scale_y * ss.ref_scale
		if not cull_bounds or visible(cull_bounds, ss, x, y, sx, sy) then
			local cmd = next_command(f)
			cmd.x, cmd.y = x, y
			fill_sprite(cmd, f, ss)
		end
	end
end

local function write_motion(cmd, s, n, kept)
	local pos, move = s.pos, s._draw_pos or STILL
	cmd.x, cmd.y = pos.x + s.offset.x, REF_H - (pos.y + s.offset.y)
	cmd.dx, cmd.dy = move.dx, -move.dy
	cmd.sort_y = s.sort_y or pos.y + (s.sort_y_offset or 0)
	cmd.sort_dy = s.sort_y and 0 or move.dy
	cmd.z, cmd.draw_order = s.z, s._draw_order
	cmd.index, cmd.previous = kept, s._render_index or 0
	s._render_index = n
end

--- 逻辑步更新时一次遍历清理引用、解析动画并生成绘制和排序数据。
function RU.prepare_frames(store)
	local frames = store.render_frames
	if current == store and not store.render_state.refresh and revision == I.frame_revision then
		batch:prepareSprites(store.render_lag)
		return visible_count
	end

	if revision ~= I.frame_revision then
		batch:clearFrames()
		frame_ids, revision = {}, I.frame_revision
	end
	if store.render_frames_count > capacity or not snapshot then
		capacity = math.max(store.render_frames_count, capacity * 2, 1024)
		snapshot = love.data.newByteData(capacity * ffi.sizeof(SpriteState))
		states = ffi.cast(StatePtr, snapshot:getFFIPointer())
	end

	local n, kept = 0, 0
	local output = states
	for i = 1, store.render_frames_count do
		local s = frames[i]
		if not s.marked_to_remove then
			kept = kept + 1
			if kept ~= i then
				frames[kept] = s
			end
			if s._render_e_id then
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
					if a then
						local link = a.link or A:build_link(a, s._link_name)
						s.ss = link[s.frame_idx]
					end
				elseif not s.ss or s.ss.id ~= I.db_atlas[s.name] then
					s.ss = I:s(s.name)
				end
			end

			if not s.hidden and (s.ss or s.exo_frame) then
				local cmd = output[n]
				n = n + 1
				write_motion(cmd, s, n, kept)
				if s.exo_frame or s._shader then
					cmd.frame = 0
				else
					local ss = s.ss
					local sx, sy = fill_sprite(cmd, s, ss)
					if IS_ANDROID then
						cmd.half_width = 0.5 * ss.size[0] * math.abs(sx)
						cmd.half_height = 0.5 * ss.size[1] * math.abs(sy)
					end
				end
			elseif s._render_index then
				s._render_index = nil
			end
		end
	end
	for i = kept + 1, store.render_frames_count do
		frames[i] = nil
	end
	store.render_frames_count = kept
	batch:prepareSprites(store.render_lag, snapshot, n, true)
	current, visible_count = store, n
	return n
end

--- 返回精灵的插值逻辑坐标和本帧绘制次序。
function RU.get_draw_position(sprite)
	local x, y, rank = batch:getSpritePosition(sprite._render_index)
	return x - sprite.offset.x, REF_H - y - sprite.offset.y, rank
end

function RU.draw_frames_range(frames, start_idx, max_z, cull_bounds)
	G.setColor(1, 1, 1, 1)
	local last = start_idx - 1
	if current and frames == current.render_frames then
		if revision ~= I.frame_revision then
			RU.prepare_frames(current)
		end
		while last < visible_count do
			local index, adjacent
			if cull_bounds then
				last, index, adjacent = batch:drawInterpolated(last + 1, max_z, cull_bounds.left, cull_bounds.right, cull_bounds.top, cull_bounds.bottom)
			else
				last, index, adjacent = batch:drawInterpolated(last + 1, max_z)
			end
			if not index then
				break
			end
			local f = frames[index]
			local x, y = batch:getSpritePosition(f._render_index)
			draw_sprite(f, x, REF_H - y, cull_bounds)
			if not adjacent then
				finish()
			end
		end
	else
		for i = start_idx, #frames do
			local f = frames[i]
			if f.z >= max_z then
				break
			end
			last = i
			if not f.hidden and (f.exo_frame or f.ss) then
				draw_sprite(f, f.pos.x + f.offset.x, f.pos.y + f.offset.y, cull_bounds)
			end
		end
		finish()
	end
	return last
end

function RU.destroy()
	batch, buffer, commands, frame_ids = nil, nil, nil, nil
	snapshot, states, current = nil, nil, nil
	I:remove_image(HEALTH_BAR_FRAME_NAME)
end

return RU
