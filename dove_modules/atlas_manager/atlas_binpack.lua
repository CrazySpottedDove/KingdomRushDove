local binpack = {}

local function align4(n)
	return math.ceil(n / 4) * 4
end

local function ordered(frames, mode)
	local list = {}
	for i, f in ipairs(frames) do
		list[i] = f
	end
	table.sort(list, function(a, b)
		if mode == 2 and a.h ~= b.h then
			return a.h > b.h
		elseif mode == 3 and a.w ~= b.w then
			return a.w > b.w
		elseif a.w * a.h ~= b.w * b.h then
			return a.w * a.h > b.w * b.h
		elseif a.h ~= b.h then
			return a.h > b.h
		end
		return a.frame_name < b.frame_name
	end)
	return list
end

local function add(free, x, y, right, bottom)
	for i = #free, 1, -1 do
		local r = free[i]
		if r.x <= x and r.y <= y and r.right >= right and r.bottom >= bottom then
			return
		elseif r.x >= x and r.y >= y and r.right <= right and r.bottom <= bottom then
			free[i] = free[#free]
			free[#free] = nil
		end
	end
	free[#free + 1] = {
		x = x,
		y = y,
		right = right,
		bottom = bottom
	}
end

local function place(list, width, height, gap, padding, health, mode)
	local free, split, placed = {}, {}, {}
	local right, bottom = width + gap - 2 * padding, height + gap - 2 * padding
	local cx = health and math.ceil(width / 1024) + 1 or 0
	local cy = health and math.ceil(height / 1024) + 1 or 0
	add(free, cx, 0, right, bottom)
	if health then
		add(free, 0, cy, right, bottom)
	end
	local used_w, used_h = cx, cy
	for index, f in ipairs(list) do
		local w, h = f.w + gap, f.h + gap
		local best, score, tie = nil, math.huge, math.huge
		for i = 1, #free do
			local r = free[i]
			local dx, dy = r.right - r.x - w, r.bottom - r.y - h
			if dx >= 0 and dy >= 0 then
				local a, b = math.min(dx, dy), math.max(dx, dy)
				if mode == 2 then
					a, b = r.y, r.x
				elseif mode == 3 then
					a, b = r.x, r.y
				end
				if a < score or a == score and b < tie then
					best, score, tie = r, a, b
				end
			end
		end
		if not best then
			return nil, f
		end
		local x, y = best.x, best.y
		local x2, y2 = x + w, y + h
		for i = #free, 1, -1 do
			local r = free[i]
			if x < r.right and y < r.bottom and x2 > r.x and y2 > r.y then
				split[#split + 1] = r
				free[i] = free[#free]
				free[#free] = nil
			end
		end
		for i = #split, 1, -1 do
			local r = split[i]
			split[i] = nil
			if r.x < x then
				add(free, r.x, r.y, x, r.bottom)
			end
			if r.y < y then
				add(free, r.x, r.y, r.right, y)
			end
			if r.right > x2 then
				add(free, x2, r.y, r.right, r.bottom)
			end
			if r.bottom > y2 then
				add(free, r.x, y2, r.right, r.bottom)
			end
		end
		used_w = math.max(used_w, x + f.w + padding * 2)
		used_h = math.max(used_h, y + f.h + padding * 2)
		placed[index] = {
			x = x + padding,
			y = y + padding,
			w = f.w,
			h = f.h,
			frame_name = f.frame_name,
			data = f
		}
	end
	return placed, align4(used_w), align4(used_h)
end

function binpack.pack(frames, width, height)
	local placements, failed
	for mode = 1, 3 do
		placements, failed = place(ordered(frames, mode), width, height, 4, 0, true, mode)
		if placements then
			return placements
		end
	end
	return nil, string.format("Cannot fit '%s' (%dx%d) into %dx%d", failed.frame_name, failed.w, failed.h, width, height)
end

---在四像素对齐的候选页中选择面积最小的无旋转布局
---@param frames table 带有 w、h 和唯一 frame_name 的帧数组
---@param limit number 页面最大边长
---@param padding number 每帧单侧预留像素
---@param health boolean 保留左上角血条采样区
---@return number, number, table 宽、高、帧布局
function binpack.optimize(frames, limit, padding, health)
	limit = limit - limit % 4
	local area, min_w, min_h = 0, 0, 0
	local gap = padding * 2
	for _, f in ipairs(frames) do
		area = area + (f.w + gap) * (f.h + gap)
		min_w = math.max(min_w, align4(f.w + gap))
		min_h = math.max(min_h, align4(f.h + gap))
	end
	local best_w, best_h, best, best_area = 0, 0, nil, math.huge
	local root = math.sqrt(area)
	local steps = #frames > 600 and 6 or #frames > 200 and 10 or 20
	for mode = 1, 3 do
		local list = ordered(frames, mode)
		local tried = {}
		local function trial(w, h)
			local key = w * (limit + 1) + h
			if tried[key] or w < min_w or h < min_h or w > limit or h > limit or w * h < area then
				return
			end
			tried[key] = true
			local layout, bw, bh = place(list, w, h, gap, padding, health, mode)
			if layout then
				local size = bw * bh
				if size < best_area or size == best_area and math.max(bw, bh) < math.max(best_w, best_h) then
					best_w, best_h, best, best_area = bw, bh, layout, size
				end
			end
		end
		trial(limit, limit)
		for i = 0, steps do
			local side = align4(root * 2 ^ (i * 1.6 / steps - 0.8))
			local w, h = math.max(min_w, side), math.max(min_h, side)
			if mode == 1 then
				trial(w, math.max(min_h, align4(area * 1.08 / w)))
			elseif mode == 2 then
				trial(w, limit)
			else
				trial(limit, h)
			end
		end
		if best then
			local w, h = best_w, best_h
			for i = -3, 3 do
				local delta = i * align4(root / (steps * 5))
				if mode == 1 then
					trial(w + delta, h)
					trial(w, h + delta)
				elseif mode == 2 then
					trial(w + delta, limit)
				else
					trial(limit, h + delta)
				end
			end
		end
		if best and #frames < 600 then
			for _, step in ipairs({16, 4}) do
				local w, h = best_w, best_h
				for i = -3, 3 do
					local side = (mode == 3 and h or w) + step * i
					if mode == 1 and side > 0 then
						trial(side, align4(best_area / side))
					elseif mode == 2 then
						trial(side, limit)
					else
						trial(limit, side)
					end
				end
			end
		end
	end
	return best_w, best_h, best
end

return binpack
