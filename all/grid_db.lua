-- chunkname: @./all/grid_db.lua
local log = require("lib.klua.log"):new("grid_db")
local V = require("lib.klua.vector")
local km = require("lib.klua.macros")

require("lib.klua.table")

local GA = require("grid_a_star")
local bit = require("bit")
local band = bit.band
local bor = bit.bor
local bnot = bit.bnot

require("all.constants")

local grid_db = {}

grid_db.grid = {}
grid_db.ox = 0
grid_db.oy = 0
grid_db.waypoints_cache = {}
grid_db.cell_size = 16
grid_db.grid_colors = {
	[bor(TERRAIN_NONE)] = {0, 0, 0},
	[bor(TERRAIN_LAND)] = {0, 100, 0},
	[bor(TERRAIN_LAND, TERRAIN_NOWALK)] = {80, 255, 80},
	[bor(TERRAIN_LAND, TERRAIN_FAERIE)] = {255, 100, 80},
	[bor(TERRAIN_LAND, TERRAIN_NOWALK, TERRAIN_FAERIE)] = {255, 255, 80},
	[bor(TERRAIN_LAND, TERRAIN_ICE)] = {180, 180, 180},
	[bor(TERRAIN_LAND, TERRAIN_NOWALK, TERRAIN_ICE)] = {255, 255, 255},
	[bor(TERRAIN_WATER)] = {0, 0, 100},
	[bor(TERRAIN_WATER, TERRAIN_SHALLOW)] = {80, 80, 255},
	[bor(TERRAIN_CLIFF)] = {100, 0, 0},
	[bor(TERRAIN_CLIFF, TERRAIN_NOWALK)] = {255, 80, 80},
	[bor(TERRAIN_NONE, TERRAIN_NOWALK)] = {255, 0, 0},
	path = {0, 220, 220}
}
grid_db.cell_type_names = {
	[TERRAIN_NONE] = ".",
	[TERRAIN_LAND] = "L",
	[TERRAIN_WATER] = "W",
	[TERRAIN_CLIFF] = "C",
	[TERRAIN_NOWALK] = "n",
	[TERRAIN_SHALLOW] = "s",
	[TERRAIN_FAERIE] = "f",
	[TERRAIN_ICE] = "i"
}

function grid_db:init_grid(w, h, ox, oy, cell_size)
	self.ox = ox
	self.oy = oy

	if cell_size then
		self.cell_size = cell_size
	end

	local grid = {}

	for i = 1, w do
		grid[i] = {}

		for j = 1, h do
			grid[i][j] = TERRAIN_LAND
		end
	end

	self.grid = grid
	self.grid_w = #grid
	self.grid_h = #grid[1]
end

--- 加载已解析的 grid 文件路径。
---@param filename string
function grid_db:load_file(filename)
	self.waypoints_cache = {}

	local f, err = love.filesystem.load(filename)

	if not f then
		log.error("File %s doesn't exist - error: %s", filename, err)

		return false
	elseif not err then
		local file_data = f()

		self.grid = file_data.grid
		self.ox = file_data.ox or 0
		self.oy = file_data.oy or 0
		self.grid_w = #self.grid
		self.grid_h = #self.grid[1]

		return true
	else
		log.error("Failed to load %s - error: %s", filename, err)

		return false
	end
end

function grid_db:set_cell_type(x, y, type)
	local i = math.ceil((x - self.ox) / self.cell_size)
	local j = math.ceil((y - self.oy) / self.cell_size)

	if i <= 0 or i > self.grid_w or j <= 0 or j > self.grid_h then
		return
	end

	self.grid[i][j] = type
end

function grid_db:cell_type(x, y)
	local i, j = self:get_coords(x, y)

	return self.grid[i][j], i, j
end

function grid_db:cell_is(x, y, is_type)
	local type = self:cell_type(x, y)

	return band(type, is_type) ~= 0
end

function grid_db:cell_is_only(x, y, mask)
	local type = self:cell_type(x, y)

	return band(type, bnot(mask)) == 0
end

function grid_db:get_coords(x, y)
	local i = math.ceil((x - self.ox) / self.cell_size)
	local j = math.ceil((y - self.oy) / self.cell_size)

	i = km.clamp(1, self.grid_w, i)
	j = km.clamp(1, self.grid_h, j)

	return i, j
end

function grid_db:set_cell(i, j, type)
	self.grid[i][j] = type
end

function grid_db:get_cell(i, j)
	return self.grid[i][j]
end

function grid_db:cell_pos(i, j)
	local x = i * self.cell_size + self.ox
	local y = j * self.cell_size + self.oy

	x = x - self.cell_size * 0.5
	y = y - self.cell_size * 0.5

	return x, y
end

--- 按四边增量调整网格范围并保持已有单元格的世界坐标不变。
--- @param dl number 左侧增量（正数为向左扩展）
--- @param dr number 右侧增量
--- @param dd number 下侧增量（正数为向下扩展）
--- @param du number 上侧增量
--- @return boolean
function grid_db:resize_grid(dl, dr, dd, du)
	local nw = self.grid_w + dl + dr
	local nh = self.grid_h + dd + du

	if nw < 1 or nh < 1 then
		return false
	end

	local old = self.grid
	local old_w, old_h = self.grid_w, self.grid_h
	local ng = {}

	for i = 1, nw do
		local row = {}
		local oi = i - dl

		for j = 1, nh do
			local oj = j - dd

			if oi >= 1 and oi <= old_w and oj >= 1 and oj <= old_h then
				row[j] = old[oi][oj]
			else
				row[j] = TERRAIN_NONE
			end
		end

		ng[i] = row
	end

	self.grid = ng
	self.grid_w = nw
	self.grid_h = nh
	self.ox = self.ox - dl * self.cell_size
	self.oy = self.oy - dd * self.cell_size
	self.waypoints_cache = {}

	return true
end

--- 调整网格尺寸，保留左下方原点锚定。
--- @param nw number
--- @param nh number
--- @return boolean
function grid_db:set_grid_size(nw, nh)
	nw = math.floor(nw)
	nh = math.floor(nh)

	if nw < 1 or nh < 1 then
		return false
	end

	return self:resize_grid(0, nw - self.grid_w, 0, nh - self.grid_h)
end

function grid_db:set_grid_offset(x, y)
	self.ox = x
	self.oy = y
	self.waypoints_cache = {}
end

function grid_db:print_cell(type)
	local names = self.cell_type_names
	local st = "?"

	for i = 0, 7 do
		local v = 2 ^ i

		if band(type, v) ~= 0 then
			st = names[v]

			break
		end
	end

	local af = {}

	for i = 8, 8 + TERRAIN_PROPS_COUNT - 1 do
		local idx = i - 7
		local v = 2 ^ i

		if band(type, v) ~= 0 then
			af[idx] = names[v]
		else
			af[idx] = "."
		end
	end

	return string.format("%s:%s", st, table.concat(af, ""))
end

function grid_db:find_waypoints(from, from_fallback, to, valid_terrains, force_recalc)
	local function is_cell_valid(i, j, cell)
		return band(cell, bnot(valid_terrains)) == 0
	end

	local fi, fj = self:get_coords(from.x, from.y)
	local ti, tj = self:get_coords(to.x, to.y)
	local path_c

	if from_fallback and not is_cell_valid(fi, fj, self.grid[fi][fj]) then
		fi, fj = self:get_coords(from_fallback.x, from_fallback.y)
	end

	local from_c, to_c = V.v(fi, fj), V.v(ti, tj)

	if not is_cell_valid(fi, fj, self.grid[fi][fj]) then
		from_c = GA.find_nearest_valid(from_c, self.grid, is_cell_valid, 5)

		if not from_c then
			return nil
		end

		fi = from_c.x
		fj = from_c.y
	end

	if not force_recalc and self.waypoints_cache and self.waypoints_cache.path and self.waypoints_cache.from_c.x == fi and self.waypoints_cache.from_c.y == fj and self.waypoints_cache.to_c.x == ti and self.waypoints_cache.to_c.y == tj then
		return self.waypoints_cache.path
	else
		self.waypoints_cache.from_c = nil
		self.waypoints_cache.to_c = nil
		self.waypoints_cache.path_c = nil
		self.waypoints_cache.path = nil
		path_c = GA.get_path(from_c, to_c, self.grid, is_cell_valid)
	end

	if path_c == nil then
		return nil
	end

	local result = {}

	for i, p in ipairs(path_c) do
		if i == 1 then
		-- block empty
		elseif i == #path_c then
			table.insert(result, to)
		else
			local x = p.x * self.cell_size + self.ox
			local y = p.y * self.cell_size + self.oy

			x = x - self.cell_size * 0.5
			y = y - self.cell_size * 0.5

			table.insert(result, {
				x = x,
				y = y
			})
		end
	end

	self.waypoints_cache.from_c = from_c
	self.waypoints_cache.to_c = to_c
	self.waypoints_cache.path_c = path_c
	self.waypoints_cache.path = result

	return result
end

function grid_db:find_line_waypoints(from, to, valid_terrains)
	local function get_line_coords(from, to)
		local coords = {}
		local fi, fj = self:get_coords(from.x, from.y)
		local ti, tj = self:get_coords(to.x, to.y)
		local sx, sy, dx, dy

		if fi < ti then
			dx = ti - fi
			sx = 1
		else
			dx = fi - ti
			sx = -1
		end

		if fj < tj then
			dy = tj - fj
			sy = 1
		else
			dy = fj - tj
			sy = -1
		end

		local e1, e2 = dx - dy
		local x, y = fi, fj

		while x ~= ti or y ~= tj do
			e2 = e1 + e1

			if e2 > -dy then
				e1 = e1 - dy
				x = x + sx
			end

			if e2 < dx then
				e1 = e1 + dx
				y = y + sy
			end

			table.insert(coords, {
				x = x,
				y = y
			})
		end

		return coords
	end

	local points = {}
	local coords = get_line_coords(from, to)

	for _, p in pairs(coords) do
		local cell = self:get_cell(p.x, p.y)

		if band(cell, bnot(valid_terrains)) ~= 0 then
			return nil
		end

		local x, y = self:cell_pos(p.x, p.y)

		table.insert(points, {
			x = x,
			y = y
		})
	end

	return points, coords
end

return grid_db
