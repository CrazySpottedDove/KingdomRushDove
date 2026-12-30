-- chunkname: @./all/render_utils.lua
local ffi = require("ffi")
local I = require("lib.klove.image_db")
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
local CAPACITY = 1024
local INV_255 = 1 / 255
local batch, buffer, commands, count
local frame_ids, revision
local shader, shader_args

function RU.init()
	batch = G.newMultiSpriteBatch(256, "stream")
	buffer = love.data.newByteData(CAPACITY * ffi.sizeof(Command))
	commands = ffi.cast(ffi.typeof("$ *", Command), buffer:getFFIPointer())
	count = 0
	frame_ids, revision = {}, I.frame_revision
	local pixel = love.image.newImageData(1, 1)
	pixel:setPixel(0, 0, 1, 1, 1, 1)
	I:add_image(HEALTH_BAR_FRAME_NAME, G.newTexture(pixel), HEALTH_BAR_FRAME_NAME, 1)
end

local function flush()
	if count > 0 then
		batch:addBuffer(buffer, count)
		count = 0
		G.draw(batch)
		batch:clear()
	end
end

local function add(f, ss, alpha, x, y, angle, sx, sy, ox, oy, kx, ky)
	if shader ~= f._shader or (shader and shader_args ~= f.shader_args) then
		flush()
		shader, shader_args = f._shader, f.shader_args
		G.setShader(shader)
		if shader and shader_args then
			for k, v in pairs(shader_args) do
				shader:send(k, v)
			end
		end
	end

	if count == CAPACITY then
		batch:addBuffer(buffer, count)
		count = 0
	end

	local key = ss.id
	local id = frame_ids[key]
	if not id then
		id = batch:registerFrame(I:i(ss.atlas), ss.quad)
		frame_ids[key] = id
	end

	local cmd = commands[count]
	cmd.frame = id
	cmd.x, cmd.y, cmd.angle = x, y, angle
	cmd.sx, cmd.sy, cmd.ox, cmd.oy = sx, sy, ox, oy
	cmd.kx, cmd.ky = kx or 0, ky or 0
	local color = f.color
	if color then
		cmd.r, cmd.g, cmd.b = color[1] * INV_255, color[2] * INV_255, color[3] * INV_255
	else
		cmd.r, cmd.g, cmd.b = 1, 1, 1
	end
	cmd.a = alpha * INV_255
	count = count + 1
end

local function visible(bounds, ss, x, y, sx, sy)
	local hw = ss.size[0] * math.abs(sx) * 0.5
	local hh = ss.size[1] * math.abs(sy) * 0.5
	return x + hw >= bounds.left and x - hw <= bounds.right and y + hh >= bounds.top and y - hh <= bounds.bottom
end

function RU.draw_frames_range(frames, start_idx, max_z, cull_bounds)
	local last_idx = start_idx - 1
	if revision ~= I.frame_revision then
		batch:clearFrames()
		frame_ids, revision = {}, I.frame_revision
	end
	G.setColor(1, 1, 1, 1)

	for i = start_idx, #frames do
		local f = frames[i]
		if max_z <= f.z then
			break
		end
		last_idx = i

		if not f.hidden and (f.exo_frame or f.ss) then
			local pos = f._draw_pos or f.pos
			local base_x = pos.x + f.offset.x
			local base_y = pos.y + f.offset.y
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
							add(f, ss, f.alpha * buf[o + 2], x, y, angle, sx, sy, ox, oy, buf[o + 8], buf[o + 9])
						end
					end
				end
			else
				local ss = f.ss
				local x, y = base_x, REF_H - base_y
				local sx, sy = scale_x * ss.ref_scale, scale_y * ss.ref_scale
				if not cull_bounds or visible(cull_bounds, ss, x, y, sx, sy) then
					local ox = f.anchor.x * ss.size[0] - ss.trim[0]
					local oy = (1 - f.anchor.y) * ss.size[1] - ss.trim[1]
					add(f, ss, f.alpha, x, y, -f.r, sx, sy, ox, oy, f.kx, f.ky)
				end
			end
		end
	end

	flush()
	if shader then
		G.setShader()
	end
	shader, shader_args = nil, nil
	return last_idx
end

function RU.destroy()
	batch, buffer, commands, frame_ids = nil, nil, nil, nil
	I:remove_image(HEALTH_BAR_FRAME_NAME)
end

return RU
