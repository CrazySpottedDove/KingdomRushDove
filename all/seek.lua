-- 从 utils.lua 中独立开来，专门用于管理各类索敌函数，旨在尽可能减少性能损耗。本模块不需要遵循任何设计原则（接口暴露除外），只希望性能达到最优。
-- friend module: spatial_index.lua
-- 除了 utils 接收 seek 的方法，不允许其它模块直接调用 seek 内提供的方法。
-- 所有索敌具体逻辑均应在本模块中实现。
local seek = {}
local P = require("path_db")
local bit = require("bit")
local band = bit.band

require("all.constants")
local V = require("lib.klua.vector")
local v = V.v
local vclone = V.vclone
local id_arrays
local entities

function seek.set_id_arrays(id_arrays_given)
	id_arrays = id_arrays_given
end

function seek.set_entities(entities_given)
	entities = entities_given
end

local _aspect = ASPECT
local _aspect_inv = 1.0 / _aspect
local _cell_size_factor = 1 / SPATIAL_HASH_CELL_SIZE
local _x_min = 0
local _y_min = 0
local _cols = 0
local _rows = 0

--- 同步 spatial_index 的动态网格参数。
--- spatial_index.rebuild 后必须调用，否则索敌会继续使用旧网格坐标。
---@param params table
function seek.set_grid_params(params)
	_x_min = params.x_min
	_y_min = params.y_min
	_cols = params.cols
	_rows = params.rows
	_cell_size_factor = params.cell_size_factor
end

local floor = math.floor
local max = math.max
local min = math.min

--- 逐格读取当前的 ID 数组，保留过滤回调对后续网格的修改。
local function next_enemy(area)
	local base = area.base
	local col = area.col
	local index = area.index
	while base < area.limit do
		for i = col, area.last_col do
			local cell = id_arrays[base + i]
			local size = index == 0 and cell.size or area.size
			for j = index, size - 1 do
				local e = entities[cell.array[j]]
				local x, y = e.pos.x, e.pos.y
				if area.hit_offset then
					x = x + e.unit.hit_offset.x
					y = y + e.unit.hit_offset.y
				end
				local dx = x - area.x
				local dy = (y - area.y) * _aspect_inv
				local dist2 = dx * dx + dy * dy
				if dist2 <= area.radius2 then
					area.base = base
					area.col = i
					area.index = j + 1
					area.size = size
					return e, dist2
				end
			end
			index = 0
		end
		base = base + _cols
		col = area.first_col
	end
end

local function enemies_in_range(origin, range, hit_offset)
	local x, y = origin.x, origin.y
	local radius2 = range * range
	if hit_offset then
		range = range + 100
	end
	local first_col = max(0, floor((x - range - _x_min) * _cell_size_factor))
	local b = range * _aspect
	return next_enemy, {
		x = x,
		y = y,
		radius2 = radius2,
		hit_offset = hit_offset,
		index = 0,
		base = max(0, floor((y - b - _y_min) * _cell_size_factor)) * _cols,
		limit = min(_rows, floor((y + b - _y_min) * _cell_size_factor) + 1) * _cols,
		col = first_col,
		first_col = first_col,
		last_col = min(_cols - 1, floor((x + range - _x_min) * _cell_size_factor))
	}
end

local function enemy_filter_simple(e, flags, bans)
	return not e.health.dead and band(e.vis.bans, flags) == 0 and band(e.vis.flags, bans) == 0 and P:is_node_valid(e.nav_path.pi, e.nav_path.ni)
end

--- 计算敌人的预测位置
---@param e table
---@param prediction_time number?
---@return table
local function calculate_enemy_ffe_pos(e, prediction_time)
	if prediction_time then
		if e.motion.forced_waypoint then
			local dt = prediction_time == true and 1 or prediction_time

			return v(e.pos.x + dt * e.motion.speed.x, e.pos.y + dt * e.motion.speed.y)
		else
			local node_offset = P:predict_enemy_node_advance(e, prediction_time)
			local e_ni = e.nav_path.ni + node_offset

			return P:node_pos(e.nav_path.pi, e.nav_path.spi, e_ni)
		end
	else
		return vclone(e.pos)
	end
end

seek.calculate_enemy_ffe_pos = calculate_enemy_ffe_pos

local function foremost_enemy_cmp(e1, e2)
	local e1_mocking = band(e1.vis.flags, F_MOCKING) ~= 0
	local e2_mocking = band(e2.vis.flags, F_MOCKING) ~= 0

	-- 优先处理嘲讽标志，且嘲讽对空中单位无保护效果
	if e1_mocking and not (e2_mocking or band(e2.vis.flags, F_FLYING) ~= 0) then
		return true
	elseif not (e1_mocking or band(e1.vis.flags, F_FLYING) ~= 0) and e2_mocking then
		return false
	end

	local p1 = e1.nav_path
	local p2 = e2.nav_path

	return P:nodes_to_goal(p1.pi, p1.spi, p1.ni) < P:nodes_to_goal(p2.pi, p2.spi, p2.ni)
end

local function foremost_enemy_flying_preference_cmp(e1, e2)
	local e1_mocking = band(e1.vis.flags, F_MOCKING) ~= 0
	local e2_mocking = band(e2.vis.flags, F_MOCKING) ~= 0
	local e1_flying = band(e1.vis.flags, F_FLYING) ~= 0
	local e2_flying = band(e2.vis.flags, F_FLYING) ~= 0

	if e1_flying and not e2_flying then
		return true
	elseif e2_flying and not e1_flying then
		return false
	elseif e1_mocking and not (e2_mocking or e2_flying) then
		return true
	elseif e2_mocking and not (e1_mocking or e1_flying) then
		return false
	end

	local p1 = e1.nav_path
	local p2 = e2.nav_path

	return P:nodes_to_goal(p1.pi, p1.spi, p1.ni) < P:nodes_to_goal(p2.pi, p2.spi, p2.ni)
end

local function find_enemies_in_range_filter_off(origin, range, flags, bans)
	local count = 0
	local result = {}

	for entity in enemies_in_range(origin, range) do
		if enemy_filter_simple(entity, flags, bans) then
			count = count + 1
			result[count] = entity
		end
	end

	return count ~= 0 and result or nil
end

seek.find_enemies_in_range_filter_off = find_enemies_in_range_filter_off

function seek.find_crowdest_enemy_in_range_filter_off(origin, range, flags, bans, radius, level)
	local result = find_enemies_in_range_filter_off(origin, range, flags, bans)

	if not result then
		return nil
	end

	local count = #result
	local check_count = min(count, level)
	local candidate = nil
	local crowded_count = 0
	local check_idx_upper = floor(count / check_count)
	local check_idx_lower = 1
	for i = 1, check_count do
		local e = result[math.random(check_idx_lower, check_idx_upper)]
		check_idx_lower = check_idx_upper + 1
		check_idx_upper = floor(count / check_count * (i + 1))
		local e_count = 0
		for _ in enemies_in_range(e.pos, radius) do
			e_count = e_count + 1
		end
		if e_count > crowded_count then
			crowded_count = e_count
			candidate = e
		end
	end

	return candidate, result
end

function seek.find_enemies_in_range_filter_off_consider_hit_offset(origin, range, flags, bans)
	local count = 0
	local result = {}

	for entity in enemies_in_range(origin, range, true) do
		if enemy_filter_simple(entity, flags, bans) then
			count = count + 1
			result[count] = entity
		end
	end

	return count ~= 0 and result or nil
end

function seek.find_enemies_in_range_filter_on_consider_hit_offset(origin, range, flags, bans, filter_fn)
	local count = 0
	local result = {}

	for entity in enemies_in_range(origin, range, true) do
		if enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) then
			count = count + 1
			result[count] = entity
		end
	end

	return count ~= 0 and result or nil
end

local function find_enemies_in_range_filter_on(origin, range, flags, bans, filter_fn)
	local count = 0
	local result = {}

	for entity in enemies_in_range(origin, range) do
		if enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) then
			count = count + 1
			result[count] = entity
		end
	end

	return count ~= 0 and result or nil
end

seek.find_enemies_in_range_filter_on = find_enemies_in_range_filter_on

function seek.find_enemies_between_range_filter_off(origin, min_range, max_range, flags, bans)
	local count = 0
	local r_inner_sq = min_range * min_range
	local result = {}

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if dist2 >= r_inner_sq and enemy_filter_simple(entity, flags, bans) then
			count = count + 1
			result[count] = entity
		end
	end

	return count ~= 0 and result or nil
end

function seek.find_enemies_between_range_filter_on(origin, min_range, max_range, flags, bans, filter_fn)
	local count = 0
	local r_inner_sq = min_range * min_range
	local result = {}

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if dist2 >= r_inner_sq and enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) then
			count = count + 1
			result[count] = entity
		end
	end

	return count ~= 0 and result or nil
end

function seek.find_foremost_enemy_in_range_filter_off(origin, range, prediction_time, flags, bans)
	local result = find_enemies_in_range_filter_off(origin, range, flags, bans)

	if not result then
		return nil, nil, nil
	end

	table.sort(result, foremost_enemy_cmp)

	return result[1], result, calculate_enemy_ffe_pos(result[1], prediction_time)
end

function seek.find_foremost_enemy_in_range_filter_on(origin, range, prediction_time, flags, bans, filter_fn)
	local result = find_enemies_in_range_filter_on(origin, range, flags, bans, filter_fn)

	if not result then
		return nil, nil, nil
	end

	table.sort(result, foremost_enemy_cmp)

	return result[1], result, calculate_enemy_ffe_pos(result[1], prediction_time)
end

local function find_enemies_between_range_allow_flying_filter_off(origin, min_range, max_range, flags, bans)
	local count = 0
	local r_inner_sq = min_range * min_range
	local result = {}

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if (band(entity.vis.flags, F_FLYING) ~= 0 or dist2 >= r_inner_sq) and enemy_filter_simple(entity, flags, bans) then
			count = count + 1
			result[count] = entity
		end
	end

	return count ~= 0 and result or nil
end

function seek.find_foremost_enemy_between_range_filter_off(origin, min_range, max_range, prediction_time, flags, bans)
	local result = find_enemies_between_range_allow_flying_filter_off(origin, min_range, max_range, flags, bans)

	if not result then
		return nil, nil, nil
	end

	table.sort(result, foremost_enemy_cmp)

	return result[1], result, calculate_enemy_ffe_pos(result[1], prediction_time)
end

local function find_enemies_between_range_allow_flying_filter_on(origin, min_range, max_range, flags, bans, filter_fn)
	local count = 0
	local r_inner_sq = min_range * min_range
	local result = {}

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if (band(entity.vis.flags, F_FLYING) ~= 0 or dist2 >= r_inner_sq) and enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) then
			count = count + 1
			result[count] = entity
		end
	end

	return count ~= 0 and result or nil
end

function seek.find_foremost_enemy_between_range_filter_on(origin, min_range, max_range, prediction_time, flags, bans, filter_fn)
	local result = find_enemies_between_range_allow_flying_filter_on(origin, min_range, max_range, flags, bans, filter_fn)

	if not result then
		return nil, nil, nil
	end

	table.sort(result, foremost_enemy_cmp)

	return result[1], result, calculate_enemy_ffe_pos(result[1], prediction_time)
end

--- 返回范围内符合条件、离家最近的敌人
---@param origin any
---@param range any
---@param flags any
---@param bans any
---@param filter_fn function(e, origin)
function seek.detect_foremost_enemy_in_range_filter_on(origin, range, flags, bans, filter_fn)
	local e_mocking = false
	local e_flying = false
	local e_nodes_to_goal = 1000000
	local e = nil

	for entity in enemies_in_range(origin, range) do
		if enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) then
			local e_next_mocking = band(entity.vis.flags, F_MOCKING) ~= 0
			local e_next_flying = band(entity.vis.flags, F_FLYING) ~= 0
			local p = entity.nav_path
			local e_next_nodes_to_goal = P:nodes_to_goal(p.pi, p.spi, p.ni)

			if (not (e_mocking and not (e_next_mocking or e_next_flying))) and ((not (e_mocking or e_flying) and e_next_mocking) or e_nodes_to_goal > e_next_nodes_to_goal) then
				e_mocking = e_next_mocking
				e_flying = e_next_flying
				e_nodes_to_goal = e_next_nodes_to_goal
				e = entity
			end
		end
	end

	return e
end

--- 返回范围内符合条件、离家最近的敌人，在不需要 enemies 时调用，性能更优
---@param origin any
---@param range any
---@param flags any
---@param bans any
function seek.detect_foremost_enemy_in_range_filter_off(origin, range, flags, bans)
	local e_mocking = false
	local e_flying = false
	local e_nodes_to_goal = 1000000
	local e = nil

	for entity in enemies_in_range(origin, range) do
		if enemy_filter_simple(entity, flags, bans) then
			local e_next_mocking = band(entity.vis.flags, F_MOCKING) ~= 0
			local e_next_flying = band(entity.vis.flags, F_FLYING) ~= 0
			local p = entity.nav_path
			local e_next_nodes_to_goal = P:nodes_to_goal(p.pi, p.spi, p.ni)

			if (not (e_mocking and not (e_next_mocking or e_next_flying))) and ((not (e_mocking or e_flying) and e_next_mocking) or e_nodes_to_goal > e_next_nodes_to_goal) then
				e_mocking = e_next_mocking
				e_flying = e_next_flying
				e_nodes_to_goal = e_next_nodes_to_goal
				e = entity
			end
		end
	end

	return e
end

--- 返回范围内符合条件、离家最近的敌人
---@param origin any
---@param min_range number
---@param max_range number
---@param flags any
---@param bans any
---@param filter_fn function(e, origin)
function seek.detect_foremost_enemy_between_range_filter_on(origin, min_range, max_range, flags, bans, filter_fn)
	local r_inner_sq = min_range * min_range
	local e_mocking = false
	local e_flying = false
	local e_nodes_to_goal = 1000000
	local e = nil

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if dist2 >= r_inner_sq and enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) then
			local e_next_mocking = band(entity.vis.flags, F_MOCKING) ~= 0
			local e_next_flying = band(entity.vis.flags, F_FLYING) ~= 0
			local p = entity.nav_path
			local e_next_nodes_to_goal = P:nodes_to_goal(p.pi, p.spi, p.ni)

			if (not (e_mocking and not (e_next_mocking or e_next_flying))) and ((not (e_mocking or e_flying) and e_next_mocking) or e_nodes_to_goal > e_next_nodes_to_goal) then
				e_mocking = e_next_mocking
				e_flying = e_next_flying
				e_nodes_to_goal = e_next_nodes_to_goal
				e = entity
			end
		end
	end

	return e
end

--- 返回范围内符合条件、离家最近的敌人，在不需要 enemies 时调用，性能更优
---@param origin any
---@param min_range number
---@param max_range number
---@param flags any
---@param bans any
function seek.detect_foremost_enemy_between_range_filter_off(origin, min_range, max_range, flags, bans)
	local r_inner_sq = min_range * min_range
	local e_mocking = false
	local e_flying = false
	local e_nodes_to_goal = 1000000
	local e = nil

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if dist2 >= r_inner_sq and enemy_filter_simple(entity, flags, bans) then
			local e_next_mocking = band(entity.vis.flags, F_MOCKING) ~= 0
			local e_next_flying = band(entity.vis.flags, F_FLYING) ~= 0
			local p = entity.nav_path
			local e_next_nodes_to_goal = P:nodes_to_goal(p.pi, p.spi, p.ni)

			if (not (e_mocking and not (e_next_mocking or e_next_flying))) and ((not (e_mocking or e_flying) and e_next_mocking) or e_nodes_to_goal > e_next_nodes_to_goal) then
				e_mocking = e_next_mocking
				e_flying = e_next_flying
				e_nodes_to_goal = e_next_nodes_to_goal
				e = entity
			end
		end
	end

	return e
end

--- 返回范围内符合条件、离家最近的敌人
---@param origin any
---@param range any
---@param flags any
---@param bans any
---@param filter_fn function(e, origin)
function seek.detect_foremost_enemy_with_flying_preference_in_range_filter_on(origin, range, flags, bans, filter_fn)
	local e_mocking = false
	local e_flying = false
	local e_nodes_to_goal = 1000000
	local e = nil

	for entity in enemies_in_range(origin, range) do
		if enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) then
			local e_next_flying = band(entity.vis.flags, F_FLYING) ~= 0

			if e_flying and not e_next_flying then
				goto not_accept
			end

			local e_next_mocking = band(entity.vis.flags, F_MOCKING) ~= 0

			if e_mocking and not (e_next_mocking or e_next_flying) then
				goto not_accept
			end

			local p = entity.nav_path
			local e_next_nodes_to_goal = P:nodes_to_goal(p.pi, p.spi, p.ni)

			if e_next_flying and not e_flying then
				goto accept
			end

			if e_next_mocking and not (e_mocking or e_flying) then
				goto accept
			end

			if e_nodes_to_goal < e_next_nodes_to_goal then
				goto not_accept
			end

			::accept::

			e_mocking = e_next_mocking
			e_flying = e_next_flying
			e_nodes_to_goal = e_next_nodes_to_goal
			e = entity

			::not_accept::
		end
	end

	return e
end

--- 返回范围内符合条件、离家最近的敌人，在不需要 enemies 时调用，性能更优
---@param origin any
---@param range any
---@param flags any
---@param bans any
function seek.detect_foremost_enemy_with_flying_preference_in_range_filter_off(origin, range, flags, bans)
	local e_mocking = false
	local e_flying = false
	local e_nodes_to_goal = 1000000
	local e = nil

	for entity in enemies_in_range(origin, range) do
		if enemy_filter_simple(entity, flags, bans) then
			local e_next_flying = band(entity.vis.flags, F_FLYING) ~= 0

			if e_flying and not e_next_flying then
				goto not_accept
			end

			local e_next_mocking = band(entity.vis.flags, F_MOCKING) ~= 0

			if e_mocking and not (e_next_mocking or e_next_flying) then
				goto not_accept
			end

			local p = entity.nav_path
			local e_next_nodes_to_goal = P:nodes_to_goal(p.pi, p.spi, p.ni)

			if e_next_flying and not e_flying then
				goto accept
			end

			if e_next_mocking and not (e_mocking or e_flying) then
				goto accept
			end

			if e_nodes_to_goal < e_next_nodes_to_goal then
				goto not_accept
			end

			::accept::

			e_mocking = e_next_mocking
			e_flying = e_next_flying
			e_nodes_to_goal = e_next_nodes_to_goal
			e = entity

			::not_accept::
		end
	end

	return e
end

--- 返回范围内符合条件、离家最近的敌人
---@param origin any
---@param min_range number
---@param max_range number
---@param flags any
---@param bans any
---@param filter_fn function(e, origin)
function seek.detect_foremost_enemy_with_flying_preference_between_range_filter_on(origin, min_range, max_range, flags, bans, filter_fn)
	local r_inner_sq = min_range * min_range
	local e_mocking = false
	local e_flying = false
	local e_nodes_to_goal = 1000000
	local e = nil

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if dist2 >= r_inner_sq and enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) then
			local e_next_flying = band(entity.vis.flags, F_FLYING) ~= 0

			if e_flying and not e_next_flying then
				goto not_accept
			end

			local e_next_mocking = band(entity.vis.flags, F_MOCKING) ~= 0

			if e_mocking and not (e_next_mocking or e_next_flying) then
				goto not_accept
			end

			local p = entity.nav_path
			local e_next_nodes_to_goal = P:nodes_to_goal(p.pi, p.spi, p.ni)

			if e_next_flying and not e_flying then
				goto accept
			end

			if e_next_mocking and not (e_mocking or e_flying) then
				goto accept
			end

			if e_nodes_to_goal < e_next_nodes_to_goal then
				goto not_accept
			end

			::accept::

			e_mocking = e_next_mocking
			e_flying = e_next_flying
			e_nodes_to_goal = e_next_nodes_to_goal
			e = entity

			::not_accept::
		end
	end

	return e
end

--- 返回范围内符合条件、离家最近的敌人，在不需要 enemies 时调用，性能更优
---@param origin any
---@param min_range number
---@param max_range number
---@param flags any
---@param bans any
function seek.detect_foremost_enemy_with_flying_preference_between_range_filter_off(origin, min_range, max_range, flags, bans)
	local r_inner_sq = min_range * min_range
	local e_mocking = false
	local e_flying = false
	local e_nodes_to_goal = 1000000
	local e = nil

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if dist2 >= r_inner_sq and enemy_filter_simple(entity, flags, bans) then
			local e_next_flying = band(entity.vis.flags, F_FLYING) ~= 0

			if e_flying and not e_next_flying then
				goto not_accept
			end

			local e_next_mocking = band(entity.vis.flags, F_MOCKING) ~= 0

			if e_mocking and not (e_next_mocking or e_next_flying) then
				goto not_accept
			end

			local p = entity.nav_path
			local e_next_nodes_to_goal = P:nodes_to_goal(p.pi, p.spi, p.ni)

			if e_next_flying and not e_flying then
				goto accept
			end

			if e_next_mocking and not (e_mocking or e_flying) then
				goto accept
			end

			if e_nodes_to_goal < e_next_nodes_to_goal then
				goto not_accept
			end

			::accept::

			e_mocking = e_next_mocking
			e_flying = e_next_flying
			e_nodes_to_goal = e_next_nodes_to_goal
			e = entity

			::not_accept::
		end
	end

	return e
end

--- 在不需要区别敌人时使用，以最快的速度找到范围内的一个敌人，性能最佳
---@param origin any
---@param range any
---@param flags any
---@param bans any
---@param filter_fn any
function seek.find_first_enemy_in_range_filter_on(origin, range, flags, bans, filter_fn)
	for entity in enemies_in_range(origin, range) do
		if enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) then
			return entity
		end
	end

	return nil
end

--- 在不需要区别敌人时使用，以最快的速度找到范围内的一个敌人，性能最佳
---@param origin any
---@param range any
---@param flags any
---@param bans any
function seek.find_first_enemy_in_range_filter_off(origin, range, flags, bans)
	for entity in enemies_in_range(origin, range) do
		if enemy_filter_simple(entity, flags, bans) then
			return entity
		end
	end

	return nil
end

--- 在不需要区别敌人时使用，以最快的速度找到范围内的一个敌人，性能最佳
---@param origin any
---@param min_range number
---@param max_range number
---@param flags any
---@param bans any
---@param filter_fn any
function seek.find_first_enemy_between_range_filter_on(origin, min_range, max_range, flags, bans, filter_fn)
	local r_inner_sq = min_range * min_range

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if dist2 >= r_inner_sq and enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) then
			return entity
		end
	end

	return nil
end

--- 在不需要区别敌人时使用，以最快的速度找到范围内的一个敌人，性能最佳
---@param origin any
---@param min_range number
---@param max_range number
---@param flags any
---@param bans any
function seek.find_first_enemy_between_range_filter_off(origin, min_range, max_range, flags, bans)
	local r_inner_sq = min_range * min_range

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if dist2 >= r_inner_sq and enemy_filter_simple(entity, flags, bans) then
			return entity
		end
	end

	return nil
end

local function select_max_coverage(result, prediction_time, cover_range)
	if not result then
		return nil, nil, nil
	end

	table.sort(result, foremost_enemy_cmp)

	local foremost_enemy = result[1]
	local cover_range_sq = cover_range * cover_range
	local ffe_pos = calculate_enemy_ffe_pos(foremost_enemy, prediction_time)
	local best_ffe_pos = ffe_pos

	for i = 2, #result do
		local enemy = result[i]
		local enemy_ffe_pos = calculate_enemy_ffe_pos(enemy, prediction_time)
		local dx = enemy_ffe_pos.x - ffe_pos.x
		local dy = enemy_ffe_pos.y - ffe_pos.y

		if (dx * dx + dy * dy) <= cover_range_sq then
			foremost_enemy = enemy
			best_ffe_pos = enemy_ffe_pos
		else
			break
		end
	end

	return foremost_enemy, result, best_ffe_pos
end

--- 找到范围内符合条件的、离家最近的、同时使得能够覆盖更多敌人的敌人及其预测位置
---@param origin any
---@param range any
---@param prediction_time number?
---@param flags any
---@param bans any
---@param cover_range number
---@return table?, table?, table?
function seek.find_foremost_enemy_with_max_coverage_in_range_filter_off(origin, range, prediction_time, flags, bans, cover_range)
	return select_max_coverage(find_enemies_in_range_filter_off(origin, range, flags, bans), prediction_time, cover_range)
end

function seek.find_foremost_enemy_with_max_coverage_in_range_filter_on(origin, range, prediction_time, flags, bans, cover_range, filter_fn)
	return select_max_coverage(find_enemies_in_range_filter_on(origin, range, flags, bans, filter_fn), prediction_time, cover_range)
end

function seek.find_foremost_enemy_with_max_coverage_between_range_filter_off(origin, min_range, max_range, prediction_time, flags, bans, cover_range)
	return select_max_coverage(find_enemies_between_range_allow_flying_filter_off(origin, min_range, max_range, flags, bans), prediction_time, cover_range)
end

function seek.find_foremost_enemy_with_max_coverage_between_range_filter_on(origin, min_range, max_range, prediction_time, flags, bans, cover_range, filter_fn)
	return select_max_coverage(find_enemies_between_range_allow_flying_filter_on(origin, min_range, max_range, flags, bans, filter_fn), prediction_time, cover_range)
end

function seek.find_biggest_enemy_in_range_filter_off(origin, range, flags, bans)
	local max_hp = -1
	local biggest_enemy = nil

	for entity in enemies_in_range(origin, range) do
		if enemy_filter_simple(entity, flags, bans) and entity.health.hp > max_hp then
			max_hp = entity.health.hp
			biggest_enemy = entity
		end
	end

	return biggest_enemy
end

function seek.find_biggest_enemy_in_range_filter_on(origin, range, flags, bans, filter_fn)
	local max_hp = -1
	local biggest_enemy = nil

	for entity in enemies_in_range(origin, range) do
		if enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) and entity.health.hp > max_hp then
			max_hp = entity.health.hp
			biggest_enemy = entity
		end
	end

	return biggest_enemy
end

function seek.find_biggest_enemy_between_range_filter_on(origin, min_range, max_range, flags, bans, filter_fn)
	local r_inner_sq = min_range * min_range
	local max_hp = -1
	local biggest_enemy = nil

	for entity, dist2 in enemies_in_range(origin, max_range) do
		if dist2 >= r_inner_sq and enemy_filter_simple(entity, flags, bans) and filter_fn(entity, origin) and entity.health.hp > max_hp then
			max_hp = entity.health.hp
			biggest_enemy = entity
		end
	end

	return biggest_enemy
end

function seek.find_foremost_enemy_with_flying_preference_in_range_filter_on(origin, range, flags, bans, filter_fn)
	local result = find_enemies_in_range_filter_on(origin, range, flags, bans, filter_fn)

	if not result then
		return nil, nil, nil
	end

	table.sort(result, foremost_enemy_flying_preference_cmp)

	return result[1], result
end

function seek.find_foremost_enemy_with_flying_preference_in_range_filter_off(origin, range, flags, bans)
	local result = find_enemies_in_range_filter_off(origin, range, flags, bans)

	if not result then
		return nil, nil, nil
	end

	table.sort(result, foremost_enemy_flying_preference_cmp)

	return result[1], result
end

function seek.find_enemies_in_range_filter_override(origin, range, override_fn)
	local count = 0
	local result = {}

	for entity in enemies_in_range(origin, range) do
		if override_fn(entity) then
			count = count + 1
			result[count] = entity
		end
	end

	return result
end

--- 找到线段周围的所有敌人
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param d number 范围
---@param flags number
---@param bans number
---@return table?
function seek.find_enemies_around_line(x1, y1, x2, y2, d, flags, bans)
	local result = {}
	local dx = x2 - x1
	local dy = y2 - y1
	local theta = math.atan2(dy, dx)
	local cos_theta = math.cos(theta)
	local sin_theta = math.sin(theta)

	local x1_ = sin_theta * x1 - cos_theta * y1
	local y1_ = cos_theta * x1 + sin_theta * y1
	local y2_ = cos_theta * x2 + sin_theta * y2

	-- 确保 y1_ <= y2_
	if y1_ > y2_ then
		local tmp = y1_
		y1_ = y2_
		y2_ = tmp
	end
	local count = 0

	for _, e in pairs(entities) do
		if enemy_filter_simple(e, flags, bans) then
			local hit_pos_x = e.pos.x + e.unit.hit_offset.x
			local hit_pos_y = e.pos.y + e.unit.hit_offset.y
			local hit_pos_x_ = sin_theta * hit_pos_x - cos_theta * hit_pos_y
			local hit_pos_y_ = cos_theta * hit_pos_x + sin_theta * hit_pos_y

			if hit_pos_y_ >= y1_ - d and hit_pos_y_ <= y2_ + d and hit_pos_x_ >= x1_ - d and hit_pos_x_ <= x1_ + d then
				count = count + 1
				result[count] = e
			end
		end
	end

	if count == 0 then
		return nil
	end

	return result
end

return seek
