-- chunkname: @./all/render_utils.lua
local I = require("lib.klove.image_db")
local EXO = require("all.exoskeleton")
local G = love.graphics
local RU = {}

local batch, white
local atlas, texture, shader, shader_args
local lr, lg, lb, la
local INV_255 = 1 / 255

function RU.init()
	batch = G.newMultiSpriteBatch(256, "stream")
	lr, lg, lb, la = nil, nil, nil, nil
	local pixel = love.image.newImageData(1, 1)
	pixel:setPixel(0, 0, 1, 1, 1, 1)
	white = G.newTexture(pixel)
end

local function flush()
	if batch:getCount() > 0 then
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

	local name = ss.atlas
	if name ~= atlas then
		atlas = name
		if name then
			texture = I:i(name)
		else
			texture = white
		end
	end

	local r, g, b = 255, 255, 255
	local color = f.color
	if color then
		r, g, b = color[1], color[2], color[3]
	end
	if alpha ~= la or r ~= lr or g ~= lg or b ~= lb then
		batch:setColor(r * INV_255, g * INV_255, b * INV_255, alpha * INV_255)
		lr, lg, lb, la = r, g, b, alpha
	end
	batch:add(texture, ss.quad, x, y, angle, sx, sy, ox, oy, kx, ky)
end

local function visible(bounds, ss, x, y, sx, sy)
	local hw = ss.size[0] * math.abs(sx) * 0.5
	local hh = ss.size[1] * math.abs(sy) * 0.5
	return x + hw >= bounds.left and x - hw <= bounds.right and y + hh >= bounds.top and y - hh <= bounds.bottom
end

function RU.draw_frames_range(frames, start_idx, max_z, cull_bounds)
	local last_idx = start_idx - 1
	atlas, texture = nil, white
	G.setColor(1, 1, 1, 1)

	for i = start_idx, #frames do
		local f = frames[i]
		if max_z <= f.z then
			break
		end
		last_idx = i

		if not f.hidden and (f.exo_frame or f.ss) then
			local base_x = f.pos.x + f.offset.x
			local base_y = f.pos.y + f.offset.y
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
					if not (f.exo_hidden and f.exo_hidden[index + 1]) then
						local o = frame.base + index * 10
						local id = buf[o + 1]
						local dx, dy = buf[o + 3] * scale_x, buf[o + 4] * scale_y
						if cr then
							dx, dy = dx * cr - dy * sr, dx * sr + dy * cr
						end
						local angle = -f.r + buf[o + 7] * flip
						if buf[o] == 8 then
							local points = f.last_attach_point_xform
							if not points then
								points = {}
								f.last_attach_point_xform = points
							end
							local point = points[id]
							if not point then
								point = {}
								points[id] = point
							end
							point.x, point.y = base_x + dx, base_y - dy
							point.r = angle
							point.sx, point.sy = buf[o + 5] * scale_x, buf[o + 6] * scale_y
						else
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
	atlas, texture, shader, shader_args = nil, nil, nil, nil
	return last_idx
end

function RU.destroy()
	batch, white = nil, nil
end

return RU
