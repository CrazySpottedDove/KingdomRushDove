-- chunkname: @./all/utils.lua
local log = require("lib.klua.log"):new("utils")

require("lib.klua.table")

local km = require("lib.klua.macros")
local bit = require("bit")
local bor = bit.bor
local band = bit.band
local bnot = bit.bnot
local E = require("entity_db")
local V = require("lib.klua.vector")
local P = require("path_db")
local GR = require("grid_db")
local SH = require("klove.shader_db")
local GS = require("kr1.game_settings")
local GENS = require("generations.registry")

require("all.constants")

local random = math.random
local min = math.min
local max = math.max
local sqrt = math.sqrt
local sin = math.sin
local cos = math.cos
local abs = math.abs
local atan2 = math.atan2
local PI = math.pi
local U = {}
--- Import Functions From Seek
local seek = require("seek")

--- @param e table
--- @param predition_time number
U.calculate_enemy_ffe_pos = seek.calculate_enemy_ffe_pos
U.find_foremost_enemy_in_range_filter_on = seek.find_foremost_enemy_in_range_filter_on
U.find_foremost_enemy_in_range_filter_off = seek.find_foremost_enemy_in_range_filter_off
U.find_foremost_enemy_between_range_filter_on = seek.find_foremost_enemy_between_range_filter_on
U.find_foremost_enemy_between_range_filter_off = seek.find_foremost_enemy_between_range_filter_off
U.detect_foremost_enemy_in_range_filter_on = seek.detect_foremost_enemy_in_range_filter_on
U.detect_foremost_enemy_in_range_filter_off = seek.detect_foremost_enemy_in_range_filter_off
U.detect_foremost_enemy_between_range_filter_off = seek.detect_foremost_enemy_between_range_filter_off
U.detect_foremost_enemy_between_range_filter_on = seek.detect_foremost_enemy_between_range_filter_on
U.find_enemies_in_range_filter_on = seek.find_enemies_in_range_filter_on
U.find_enemies_in_range_filter_off = seek.find_enemies_in_range_filter_off
U.find_enemies_between_range_filter_on = seek.find_enemies_between_range_filter_on
U.find_enemies_between_range_filter_off = seek.find_enemies_between_range_filter_off
U.find_first_enemy_in_range_filter_off = seek.find_first_enemy_in_range_filter_off
U.find_first_enemy_in_range_filter_on = seek.find_first_enemy_in_range_filter_on
U.find_first_enemy_between_range_filter_off = seek.find_first_enemy_between_range_filter_off
U.find_first_enemy_between_range_filter_on = seek.find_first_enemy_between_range_filter_on
U.find_biggest_enemy_in_range_filter_off = seek.find_biggest_enemy_in_range_filter_off
U.find_biggest_enemy_in_range_filter_on = seek.find_biggest_enemy_in_range_filter_on
U.find_biggest_enemy_between_range_filter_on = seek.find_biggest_enemy_between_range_filter_on
U.find_foremost_enemy_with_max_coverage_in_range_filter_off = seek.find_foremost_enemy_with_max_coverage_in_range_filter_off
U.find_foremost_enemy_with_max_coverage_in_range_filter_on = seek.find_foremost_enemy_with_max_coverage_in_range_filter_on
U.find_foremost_enemy_with_max_coverage_between_range_filter_off = seek.find_foremost_enemy_with_max_coverage_between_range_filter_off
U.find_foremost_enemy_with_max_coverage_between_range_filter_on = seek.find_foremost_enemy_with_max_coverage_between_range_filter_on
U.find_foremost_enemy_with_flying_preference_in_range_filter_off = seek.find_foremost_enemy_with_flying_preference_in_range_filter_off
U.find_foremost_enemy_with_flying_preference_in_range_filter_on = seek.find_foremost_enemy_with_flying_preference_in_range_filter_on
U.find_enemies_in_range_filter_override = seek.find_enemies_in_range_filter_override
U.detect_foremost_enemy_with_flying_preference_between_range_filter_off = seek.detect_foremost_enemy_with_flying_preference_between_range_filter_off
U.detect_foremost_enemy_with_flying_preference_between_range_filter_on = seek.detect_foremost_enemy_with_flying_preference_between_range_filter_on
U.detect_foremost_enemy_with_flying_preference_in_range_filter_off = seek.detect_foremost_enemy_with_flying_preference_in_range_filter_off
U.detect_foremost_enemy_with_flying_preference_in_range_filter_on = seek.detect_foremost_enemy_with_flying_preference_in_range_filter_on
U.find_enemies_around_line = seek.find_enemies_around_line
U.find_enemies_in_range_filter_off_consider_hit_offset = seek.find_enemies_in_range_filter_off_consider_hit_offset
U.find_enemies_in_range_filter_on_consider_hit_offset = seek.find_enemies_in_range_filter_on_consider_hit_offset
U.find_crowdest_enemy_in_range_filter_off = seek.find_crowdest_enemy_in_range_filter_off

---
---返回从 from 到 to 的随机数
---@param from number 起始值
---@param to number 结束值
---@return number 随机数
function U.frandom(from, to)
	return random() * (to - from) + from
end

---随机返回 -1 或 1
---@return number 随机符号（-1 或 1）
function U.random_sign()
	return random() < 0.5 and -1 or 1
end

---对于索引从 1 开始的连续的数组，返回一个随机索引
---@param list table 概率数组（元素值表示权重）
---@return number 随机索引
function U.random_table_idx(list)
	local rn = random()
	local acc = 0

	for i = 1, #list do
		if rn <= list[i] + acc then
			return i
		end

		acc = acc + list[i]
	end

	return #list
end

---协程：渐变多个键值
---@param store table game.store
---@param key_tables table 目标表数组
---@param key_names table 键名数组
---@param froms table 起始值数组
---@param tos table 目标值数组
---@param duration number 持续时间
---@param easings table? 缓动函数数组（可选）
---@param fn function? 每帧回调函数（可选）
function U.y_ease_keys(store, key_tables, key_names, froms, tos, duration, easings, fn)
	local start_ts = store.tick_ts
	local phase

	easings = easings or {}

	repeat
		local dt = store.tick_ts - start_ts

		phase = km.clamp(0, 1, dt / duration)

		for i, t in ipairs(key_tables) do
			local kn = key_names[i]

			t[kn] = U.ease_value(froms[i], tos[i], phase, easings[i])
		end

		if fn then
			fn(dt, phase)
		end

		coroutine.yield()
	until phase >= 1
end

---协程：渐变单个键值
---@param store table game.store
---@param key_table table 目标表
---@param key_name string 键名
---@param from number 起始值
---@param to number 目标值
---@param duration number 持续时间
---@param easing string? 缓动函数（可选）
---@param fn function? 每帧回调函数（可选）
function U.y_ease_key(store, key_table, key_name, from, to, duration, easing, fn)
	local start_ts = store.tick_ts
	local phase

	repeat
		local dt = store.tick_ts - start_ts

		phase = km.clamp(0, 1, dt / duration)
		key_table[key_name] = U.ease_value(from, to, phase, easing)

		if fn then
			fn(dt, phase)
		end

		coroutine.yield()
	until phase >= 1
end

---计算缓动值
---@param from number 起始值
---@param to number 目标值
---@param phase number 进度（0-1）
---@param easing string? 缓动函数（可选）
---@return number 缓动后的值
function U.ease_value(from, to, phase, easing)
	return from + (to - from) * U.ease_phase(phase, easing)
end

local function rotate_fn(f)
	return function(s, ...)
		return 1 - f(1 - s, ...)
	end
end

local easing_functions = {
	linear = function(s)
		return s
	end,
	quad = function(s)
		return s * s
	end,
	cubic = function(s)
		return s * s * s
	end,
	quart = function(s)
		return s * s * s * s
	end,
	quint = function(s)
		return s * s * s * s * s
	end,
	sine = function(s)
		return 1 - cos(s * PI * 0.5)
	end,
	expo = function(s)
		return 2 ^ (10 * (s - 1))
	end,
	circ = function(s)
		return 1 - sqrt(1 - s * s)
	end
}

---计算缓动进度
---@param phase number 原始进度（0-1）
---@param easing string? 缓动函数名（可选）
---@return number 缓动后的进度
function U.ease_phase(phase, easing)
	phase = km.clamp(0, 1, phase)
	easing = easing or ""

	local fn_name, first_ease = string.match(easing, "([^-]+)%-([^-]+)")
	local fn = easing_functions[fn_name]

	fn = fn or easing_functions.linear

	if first_ease == "outin" then
		if phase <= 0.5 then
			return fn(phase * 2) * 0.5
		else
			return 0.5 + rotate_fn(fn)((phase - 0.5) * 2) * 0.5
		end
	elseif first_ease == "inout" then
		if phase <= 0.5 then
			return rotate_fn(fn)(phase * 2) * 0.5
		else
			return 0.5 + fn((phase - 0.5) * 2) * 0.5
		end
	elseif first_ease == "in" then
		return rotate_fn(fn)(phase)
	else
		return fn(phase)
	end
end

---计算悬停脉冲透明度
---@param t number 时间
---@return number 透明度值
function U.hover_pulse_alpha(t)
	local min, max, per = HOVER_PULSE_ALPHA_MIN, HOVER_PULSE_ALPHA_MAX, HOVER_PULSE_PERIOD

	return min + (max - min) * 0.5 * (1 + sin(t * km.twopi / per))
end

---检测点是否在椭圆内（使用默认纵横比 0.7）
---@param p table 点坐标 {x, y}
---@param center table 椭圆中心 {x, y}
---@param radius number 椭圆长轴半径
---@return boolean 是否在椭圆内
function U.is_inside_ellipse(p, center, radius)
	local x = (p.x - center.x)
	local y = (p.y - center.y) * 1.42857142857

	return x * x + y * y <= radius * radius
end

---检测点是否在椭圆内（自定义纵横比）
---@param p table 点坐标 {x, y}
---@param center table 椭圆中心 {x, y}
---@param radius number 椭圆长轴半径
---@param aspect number 椭圆纵横比
---@return boolean 是否在椭圆内
function U.is_inside_ellipse_with_aspect(p, center, radius, aspect)
	local x = (p.x - center.x)
	local y = (p.y - center.y) / aspect

	return x * x + y * y <= radius * radius
end

---返回椭圆上指定角度的点
---@param center table 椭圆中心 {x, y}
---@param a number 椭圆长轴半径
---@param angle number? 角度（弧度，可选，默认0）
---@param aspect number? 椭圆纵横比（可选，默认0.7）
---@return table 椭圆上的点坐标 {x, y}
function U.point_on_ellipse(center, a, angle, aspect)
	aspect = aspect or 0.7
	angle = angle or 0

	return V.v(center.x + a * cos(angle), center.y + a * aspect * sin(angle))
end

--- 返回椭圆上指定角度的点，使用游戏统一的 aspect，性能更优
---@param center ffi.cdata vector
---@param a number 椭圆长轴半径
---@param angle number 仿射变换至圆后的圆心角
function U.point_on_ellipse_default(center, a, angle)
	return V.v(center.x + a * cos(angle), center.y + a * 0.7 * sin(angle))
end

---计算点在椭圆内的距离因子
---@param p table 点坐标 {x, y}
---@param center table 椭圆中心 {x, y}
---@param radius number 椭圆长轴半径
---@param min_radius number? 最小半径（可选）
---@param aspect number? 椭圆纵横比（可选，默认0.7）
---@return number 距离因子（0-1）
function U.dist_factor_inside_ellipse(p, center, radius, min_radius, aspect)
	aspect = aspect or 0.7

	local vx, vy = p.x - center.x, p.y - center.y
	local angle = V.angleTo(vx, vy)
	local a = radius
	local b = radius * aspect
	local v_len = V.len(vx, vy)
	local ab_len = V.len(a * cos(angle), b * sin(angle))

	if min_radius then
		local ma, mb = min_radius, min_radius * aspect
		local mab_len = V.len(ma * cos(angle), mb * sin(angle))

		return km.clamp(0, 1, (v_len - mab_len) / (ab_len - mab_len))
	else
		return km.clamp(0, 1, v_len / ab_len)
	end
end

---协程：等待指定时间，可提前中断
---@param store table game.store
---@param time number 等待时间
---@param break_func function? 中断函数（可选）
---@return boolean 是否被中断
function U.y_wait(store, time, break_func)
	local stop_ts = store.tick_ts + time

	while store.tick_ts < stop_ts do
		if break_func and break_func(store, time) then
			return true
		end

		coroutine.yield()
	end

	return false
end

---协程：等待指定时间，无中断条件
---@param store table game.store
---@param time number 等待时间
function U.y_wait_unconditional(store, time)
	local stop_ts = store.tick_ts + time

	while store.tick_ts < stop_ts do
		coroutine.yield()
	end
end

function U.y_wait_conditional(store, time, break_func)
	local stop_ts = store.tick_ts + time

	while store.tick_ts < stop_ts do
		if break_func(store, time) then
			return true
		end

		coroutine.yield()
	end

	return false
end

---开始实体动画
---@param entity table 实体
---@param name string 动画名称
---@param flip_x boolean? 是否水平翻转（可选）
---@param ts number? 时间戳（可选）
---@param loop boolean? 是否循环（可选）
---@param idx number? 指定精灵索引（可选，默认所有精灵）
---@param force_ts boolean? 是否强制设置时间戳（可选）
function U.animation_start(entity, name, flip_x, ts, loop, idx, force_ts)
	local first, last

	if idx then
		first, last = idx, idx
	else
		first, last = 1, #entity.render.sprites
	end

	for i = first, last do
		local a = entity.render.sprites[i]

		if not a.ignore_start then
			if flip_x ~= nil then
				a.flip_x = flip_x
			end

			if a.animated then
				a.loop = loop or a.loop_forced == true

				if not a.loop or force_ts then
					a.ts = ts
					a.runs = 0
				end

				if name then
					a.name = name
				end
			end
		end
	end
end

---检查动画是否完成指定次数
---@param entity table 实体
---@param idx number? 精灵索引（可选，默认1）
---@param times number? 完成次数（可选，默认1）
---@return boolean 是否完成
function U.animation_finished(entity, idx, times)
	idx = idx or 1
	times = times or 1

	local a = entity.render.sprites[idx]

	if a.loop then
		return times <= a.runs
	else
		return a.runs > 0
	end
end

---协程：等待动画完成指定次数
---@param entity table 实体
---@param idx number? 精灵索引（可选，默认1）
---@param times number? 完成次数（可选，默认1）
function U.y_animation_wait(entity, idx, times)
	local a = entity.render.sprites[idx or 1]

	times = a.loop and (times or 1) or 0

	while a.runs <= times do
		coroutine.yield()
	end
end

function U.y_animation_wait_specific(entity, idx)
	local a = entity.render.sprites[idx]
	local times = a.loop and 1 or 0

	while a.runs <= times do
		coroutine.yield()
	end
end

--- U.animation_start 的显式默认实现，性能更优
---@param entity table
---@param name string
---@param flip_x boolean?
---@param ts number
---@param loop boolean?
function U.animation_start_default(entity, name, flip_x, ts, loop)
	for i = 1, #entity.render.sprites do
		local a = entity.render.sprites[i]

		if not a.ignore_start then
			if flip_x ~= nil then
				a.flip_x = flip_x
			end

			if a.animated then
				a.loop = loop or a.loop_forced == true

				if not a.loop then
					a.ts = ts
					a.runs = 0
				end

				if name then
					a.name = name
				end
			end
		end
	end
end

--- U.animation_start 的显式指定精灵索引实现，性能更优。该函数具有强制效用，不做任何检查，因为调用方直接指定了精灵索引，这提供了很强的语义约束。只应该是在确定有动画的时候，才调用该函数。
--- @param entity table
--- @param name string
--- @param flip_x boolean
--- @param ts number
--- @param loop boolean
--- @param idx number
function U.animation_start_specific(entity, name, flip_x, ts, loop, idx)
	local a = entity.render.sprites[idx]

	a.flip_x = flip_x and true or false
	a.loop = loop or a.loop_forced == true

	if not a.loop then
		a.ts = ts
		a.runs = 0
	end

	a.name = name
end

--- 单个纹理开始循环动画，并设置 flip_x
---@param entity any
---@param name any
---@param flip_x any
---@param ts any
---@param idx any
function U.animation_start_loop_specific(entity, name, flip_x, ts, idx)
	local a = entity.render.sprites[idx]

	a.flip_x = flip_x and true or false
	a.loop = true
	a.name = name
end

--- U.animation_start 的显式指定精灵索引、指定次数实现，具有强制效用，不做检查，效果为让某一个索引的 sprite 更新 1 次。
---@param entity any
---@param name any
---@param flip_x any
---@param ts any
---@param idx any
function U.animation_start_once_specific(entity, name, flip_x, ts, idx)
	local a = entity.render.sprites[idx]

	a.flip_x = flip_x and true or false
	a.loop = false
	a.ts = ts
	a.runs = 0
	a.name = name
end

--- 单个非 loop_forced 纹理开始单次动画，不改变 flip
---@param entity any
---@param name any
---@param ts any
---@param idx any
function U.animation_start_once_specific_no_flip(entity, name, ts, idx)
	local a = entity.render.sprites[idx]

	a.loop = false
	a.ts = ts
	a.runs = 0
	a.name = name
end

--- 计算面向点的动画名称（基于 U.animation_name_for_angle 的简化版本）
---@param e table 实体
---@param group string 动画组名
---@param point table 目标点 {x, y}
---@param idx number? 精灵索引（可选）
---@return string 动画名称, boolean 是否水平翻转, number 象限索引
function U.animation_name_facing_point_simple(e, group, point, idx)
	return U.animation_name_with_direction(e.render.sprites[idx or 1], group, point.x - e.pos.x, point.y - e.pos.y)
end

--- 计算面向点的动画名称（使用路径和偏移）
---@param e table 实体
---@param group string 动画组名
---@param point table 目标点 {x, y}
---@param idx number? 精灵索引（可选）
---@param offset table 偏移量 {x, y}
---@return string 动画名称, boolean 是否水平翻转, number 象限索引
function U.animation_name_facing_point_use_path_and_offset(e, group, point, idx, offset)
	local npos = P:node_pos_ref(e.nav_path.pi, e.nav_path.spi, e.nav_path.ni)

	return U.animation_name_with_direction(e.render.sprites[idx or 1], group, point.x - offset.x - npos.x, point.y - offset.y - npos.y)
end

--- 计算面向点的动画名称（使用路径）
---@param e table 实体
---@param group string 动画组名
---@param point table 目标点 {x, y}
---@param idx number? 精灵索引（可选）
---@return string 动画名称, boolean 是否水平翻转, number 象限索引
function U.animation_name_facing_point_use_path(e, group, point, idx)
	local npos = P:node_pos_ref(e.nav_path.pi, e.nav_path.spi, e.nav_path.ni)

	return U.animation_name_with_direction(e.render.sprites[idx or 1], group, point.x - npos.x, point.y - npos.y)
end

--- 计算面向点的动画名称（使用偏移）
---@param e table 实体
---@param group string 动画组名
---@param point table 目标点 {x, y}
---@param idx number? 精灵索引（可选）
---@param offset table 偏移量 {x, y}
---@return string 动画名称, boolean 是否水平翻转, number 象限索引
function U.animation_name_facing_point_use_offset(e, group, point, idx, offset)
	return U.animation_name_with_direction(e.render.sprites[idx or 1], group, point.x - offset.x - e.pos.x, point.y - offset.y - e.pos.y)
end

--- U.animation_finished 的显式默认实现，性能更优
---@param entity table
function U.animation_finished_default(entity)
	return entity.render.sprites[1].runs > 0
end

--- U.y_animation_wait 的显式默认实现，性能更优
function U.y_animation_wait_default(entity)
	local s = entity.render.sprites[1]

	while s.runs <= 0 do
		coroutine.yield()
	end
end

---根据角度获取动画名称和翻转状态
---@param e table 实体
---@param group string 动画组名
---@param angle number 角度（弧度）
---@param idx number? 精灵索引（可选，默认1）
---@return string 动画名称, boolean 是否水平翻转, number 象限索引
function U.animation_name_for_angle(e, group, angle, idx)
	local a = e.render.sprites[idx or 1]
	local angles = a.angles and a.angles[group] or nil

	if not angles then
		return group, angle > PI * 0.5 and angle < 3 * PI * 0.5, 1
	elseif #angles == 1 then
		return angles[1], angle > PI * 0.5 and angle < 3 * PI * 0.5, 1
	elseif #angles == 2 then
		local flip_x = angle > PI * 0.5 and angle < 3 * PI * 0.5

		if angle > 0 and angle < PI then
			if a.angles_flip_horizontal and a.angles_flip_horizontal[1] then
				flip_x = not flip_x
			end

			return angles[1], flip_x, 1
		else
			if a.angles_flip_horizontal and a.angles_flip_horizontal[2] then
				flip_x = not flip_x
			end

			return angles[2], flip_x, 2
		end
	elseif #angles == 3 then
		local o_name, o_flip, o_idx
		local a1, a2, a3, a4 = 45, 135, 225, 315

		if a.angles_custom and a.angles_custom[group] then
			a1, a2, a3, a4 = a.angles_custom[group][1], a.angles_custom[group][2], a.angles_custom[group][3], a.angles_custom[group][4]
		end

		local skew_factor = a._last_skew_factor
		local stickiness = a.angles_stickiness and a.angles_stickiness[group]

		if stickiness and skew_factor then
			local skew = stickiness * skew_factor

			a1, a3 = a1 - skew, a3 - skew
			a2, a4 = a2 + skew, a4 + skew
		end

		local angle_deg = angle * 180 / PI

		if a1 <= angle_deg and angle_deg < a2 then
			o_name, o_flip, o_idx = angles[2], false, 2
			skew_factor = 1
		elseif a2 <= angle_deg and angle_deg < a3 then
			o_name, o_flip, o_idx = angles[1], true, 1
			skew_factor = -1
		elseif a3 <= angle_deg and angle_deg < a4 then
			o_name, o_flip, o_idx = angles[3], false, 3
			skew_factor = 1
		else
			o_name, o_flip, o_idx = angles[1], false, 1
			skew_factor = -1
		end

		if stickiness then
			a._last_skew_factor = skew_factor
		end

		if a.angles_flip_vertical and a.angles_flip_vertical[group] then
			o_flip = angle > PI * 0.5 and angle < 3 * PI * 0.5
		end

		return o_name, o_flip, o_idx
	end
end

---根据面向点获取动画名称
---该函数原本通过尾调用 U.animation_name_for_angle 的方式来实现。由于该函数位于热点路径，且 U.animation_name_for_angle 在其他地方的调用较少，所以这里选择单独进行深度优化。
---@param e table 实体
---@param group string 动画组名
---@param point table 目标点 {x, y}
---@param idx number? 精灵索引（可选）
---@param offset table? 偏移量 {x, y}（可选）
---@param use_path boolean? 是否使用路径点（可选）
---@return string 动画名称, boolean 是否水平翻转, number 象限索引
function U.animation_name_facing_point(e, group, point, idx, offset, use_path)
	local dx, dy = point.x, point.y

	if e.nav_path and use_path then
		local npos = P:node_pos_ref(e.nav_path.pi, e.nav_path.spi, e.nav_path.ni)

		dx, dy = dx - npos.x, dy - npos.y
	else
		dx, dy = dx - e.pos.x, dy - e.pos.y
	end

	if offset then
		dx, dy = dx - offset.x, dy - offset.y
	end

	return U.animation_name_with_direction(e.render.sprites[idx or 1], group, dx, dy)
end

--- 直接给出 dx, dy，确定动画组的名称，是更底层的接口
---@param sprite table
---@param group string
---@param dx number
---@param dy number
function U.animation_name_with_direction(sprite, group, dx, dy)
	local angles = sprite.angles and sprite.angles[group] or nil

	if not angles then
		return group, dx < 0, 1
	end

	local angle_count = #angles

	if angle_count == 1 then
		return angles[1], dx < 0, 1
	elseif angle_count == 2 then
		local coordinate_idx = dy > 0 and 1 or 2
		local flip_x = dx < 0

		if sprite.angles_flip_horizontal and sprite.angles_flip_horizontal[coordinate_idx] then
			flip_x = not flip_x
		end

		return angles[coordinate_idx], flip_x, coordinate_idx
	--else if angle_count == 3 then
	else
		local angle = atan2(dy, dx) % 6.2831853071795862
		local coordinate_idx = 1
		local o_flip = false
		local a1, a2, a3, a4 = 45, 135, 225, 315

		if sprite.angles_custom and sprite.angles_custom[group] then
			a1, a2, a3, a4 = sprite.angles_custom[group][1], sprite.angles_custom[group][2], sprite.angles_custom[group][3], sprite.angles_custom[group][4]
		end

		local stickiness = sprite.angles_stickiness and sprite.angles_stickiness[group]
		local angle_deg = angle * 57.295779513082323

		if stickiness then
			local skew_factor = sprite._last_skew_factor

			if skew_factor then
				local skew = stickiness * skew_factor

				a1, a3 = a1 - skew, a3 - skew
				a2, a4 = a2 + skew, a4 + skew
			end

			if a1 <= angle_deg and angle_deg < a2 then
				coordinate_idx = 2
				sprite._last_skew_factor = 1
			elseif a3 <= angle_deg and angle_deg < a4 then
				coordinate_idx = 3
				sprite._last_skew_factor = 1
			else
				sprite._last_skew_factor = -1

				if dx < 0 then
					o_flip = true
				end
			end
		else
			if a1 <= angle_deg and angle_deg < a2 then
				coordinate_idx = 2
			elseif a3 <= angle_deg and angle_deg < a4 then
				coordinate_idx = 3
			elseif dx < 0 then
				o_flip = true
			end
		end

		if sprite.angles_flip_vertical and sprite.angles_flip_vertical[group] then
			o_flip = dx < 0
		end

		return angles[coordinate_idx], o_flip, coordinate_idx
	end
end

---协程：播放动画并等待完成
---@param entity table 实体
---@param name string 动画名称
---@param flip_x boolean? 是否水平翻转（可选）
---@param ts number? 时间戳（可选）
---@param times number? 播放次数（可选）
---@param idx number? 精灵索引（可选）
function U.y_animation_play(entity, name, flip_x, ts, times, idx)
	U.animation_start(entity, name, flip_x, ts, times and times > 1, idx, true)

	local a = entity.render.sprites[idx or 1]

	times = a.loop and (times or 1) or 0

	while a.runs <= times do
		coroutine.yield()
	end
end

function U.y_animation_play_default(entity, name, flip_x, ts)
	U.animation_start_default(entity, name, flip_x, ts, false)

	local a = entity.render.sprites[1]
	local times = a.loop and 1 or 0

	while a.runs <= times do
		coroutine.yield()
	end
end

function U.y_animation_play_once_specific(entity, name, flip_x, ts, idx)
	U.animation_start_once_specific(entity, name, flip_x, ts, idx)

	local a = entity.render.sprites[idx]

	while a.runs <= 0 do
		coroutine.yield()
	end
end

function U.y_animation_play_once_specific_no_flip(entity, name, ts, idx)
	U.animation_start_once_specific_no_flip(entity, name, ts, idx)

	local a = entity.render.sprites[idx]

	while a.runs <= 0 do
		coroutine.yield()
	end
end

---开始指定组的动画
---@param entity table 实体
---@param name string 动画名称
---@param flip_x boolean? 是否水平翻转（可选）
---@param ts number? 时间戳（可选）
---@param loop boolean? 是否循环（可选）
---@param group string? 组名（可选）
function U.animation_start_group(entity, name, flip_x, ts, loop, group)
	if not group then
		U.animation_start(entity, name, flip_x, ts, loop)

		return
	end

	local sprites = entity.render.sprites

	for i = 1, #sprites do
		local s = sprites[i]

		if s.group == group then
			U.animation_start(entity, name, flip_x, ts, loop, i)
		end
	end
end

---检查指定组的动画是否完成
---@param entity table 实体
---@param group string? 组名（可选）
---@param times number? 完成次数（可选）
---@return boolean 是否完成
function U.animation_finished_group(entity, group, times)
	if not group then
		return U.animation_finished(entity, nil, times)
	end

	local sprites = entity.render.sprites

	for i = 1, #sprites do
		local s = sprites[i]

		if s.group == group and U.animation_finished(entity, i, times) then
			return true
		end
	end
end

---协程：播放指定组的动画并等待完成
---@param entity table 实体
---@param name string 动画名称
---@param flip_x boolean? 是否水平翻转（可选）
---@param ts number? 时间戳（可选）
---@param times number? 播放次数（可选）
---@param group string? 组名（可选）
function U.y_animation_play_group(entity, name, flip_x, ts, times, group)
	if not group then
		U.y_animation_play(entity, name, flip_x, ts, times)

		return
	end

	-- local loop = times and times > 1
	U.animation_start_group(entity, name, flip_x, ts, times and times > 1, group)

	local idx
	local sprites = entity.render.sprites

	for i = 1, #sprites do
		if sprites[i].group == group then
			idx = i

			break
		end
	end

	if idx then
		while not U.animation_finished(entity, idx, times) do
			coroutine.yield()
		end
	end
end

---协程：等待指定组的动画完成
---@param entity table 实体
---@param group string? 组名（可选）
---@param times number? 完成次数（可选）
function U.y_animation_wait_group(entity, group, times)
	if not group then
		U.y_animation_wait(entity, nil, times)

		return
	end

	for i = 1, #entity.render.sprites do
		local s = entity.render.sprites[i]

		if s.group == group then
			U.y_animation_wait(entity, i, times)

			break
		end
	end
end

---获取实体的动画时间戳
---@param entity table 实体
---@param group string? 组名（可选）
---@return number 时间戳
function U.get_animation_ts(entity, group)
	if not group then
		return entity.render.sprites[1].ts
	else
		local sprites = entity.render.sprites

		for i = 1, #sprites do
			local s = sprites[i]

			if s.group == group then
				return s.ts
			end
		end
	end
end

---隐藏指定范围的精灵
---@param entity table 实体
---@param from number? 起始索引（可选，默认1）
---@param to number? 结束索引（可选）
---@param keep boolean? 是否保持隐藏计数（可选）
function U.sprites_hide(entity, from, to, keep)
	if not entity or not entity.render then
		return
	end

	from = from or 1

	local sprites = entity.render.sprites

	to = to or #sprites

	for i = from, to do
		local s = sprites[i]

		if keep then
			if s.hidden and s.hidden_count == 0 then
				s.hidden_count = 1
			end

			if not s.hidden and s.hidden_count > 0 then
				s.hidden_count = 0
			end

			s.hidden_count = s.hidden_count + 1
		end

		s.hidden = true
	end
end

---显示指定范围的精灵
---@param entity table 实体
---@param from number? 起始索引（可选，默认1）
---@param to number? 结束索引（可选）
---@param restore boolean? 是否恢复隐藏状态（可选）
function U.sprites_show(entity, from, to, restore)
	if not entity or not entity.render then
		return
	end

	from = from or 1
	to = to or #entity.render.sprites

	for i = from, to do
		local s = entity.render.sprites[i]

		if restore then
			s.hidden_count = max(0, s.hidden_count - 1)
			s.hidden = s.hidden_count > 0
		else
			s.hidden_count = 0
			s.hidden = nil
		end
	end
end

---设置移动目标
---@param e table 实体
---@param pos table 目标位置 {x, y}
function U.set_destination(e, pos)
	e.motion.dest.x = pos.x
	e.motion.dest.y = pos.y
	e.motion.arrived = false
end

---设置实体朝向
---@param e table 实体，必须有.heading 属性
---@param dest table 目标位置 {x, y}
function U.set_heading(e, dest)
	e.heading.angle = atan2(dest.y - e.pos.y, dest.x - e.pos.x)
end

---移动实体到目标位置
---@param e table 实体
---@param dt number 时间增量
---@param accel number? 加速度（可选）
---@param unsnapped boolean? 是否不强制停在目标点（可选）
---@return boolean 是否到达目标
function U.walk(e, dt, accel, unsnapped)
	if e.motion.arrived then
		return true
	end

	local m = e.motion
	local pos = e.pos
	local vx, vy = m.dest.x - pos.x, m.dest.y - pos.y
	local v_angle = atan2(vy, vx)
	local v_len = V.len(vx, vy)

	if accel then
		if not (m.speed_limit and m.max_speed >= m.speed_limit) then
			U.speed_inc_self(e, accel * dt)
		end
	end

	local step = e.motion.real_speed * dt
	local nx, ny = cos(v_angle), sin(v_angle)

	if v_len <= step and not (e.teleport and e.teleport.pending) then
		if unsnapped then
			pos.x, pos.y = pos.x + step * nx, pos.y + step * ny
		else
			pos.x, pos.y = m.dest.x, m.dest.y
		end

		m.speed.x, m.speed.y = 0, 0
		m.arrived = true

		return true
	end

	if e.heading then
		e.heading.angle = v_angle
	end

	local sx, sy = step * nx, step * ny

	pos.x, pos.y = pos.x + sx, pos.y + sy
	m.speed.x, m.speed.y = sx / dt, sy / dt
	m.arrived = false

	return false
end

function U.walk_off__accel__unsnapped(e, dt)
	if e.motion.arrived then
		return true
	end

	local m = e.motion
	local pos = e.pos
	local vx, vy = m.dest.x - pos.x, m.dest.y - pos.y
	local step = e.motion.real_speed * dt

	if vx * vx + vy * vy <= step * step and not (e.teleport and e.teleport.pending) then
		pos.x, pos.y = m.dest.x, m.dest.y
		m.speed.x, m.speed.y = 0, 0
		m.arrived = true

		return true
	end

	local v_angle = atan2(vy, vx)

	if e.heading then
		e.heading.angle = v_angle
	end

	local sx, sy = step * cos(v_angle), step * sin(v_angle)

	pos.x, pos.y = pos.x + sx, pos.y + sy
	m.speed.x, m.speed.y = sx / dt, sy / dt
	m.arrived = false

	return false
end

---强制移动一步
---@param this table 实体
---@param dt number 时间增量
---@param dest table 目标位置 {x, y}
function U.force_motion_step(this, dt, dest)
	local fm = this.force_motion
	local dx, dy = V.sub(dest.x, dest.y, this.pos.x, this.pos.y)
	local dist = V.len(dx, dy)
	local ramp_radius = fm.ramp_radius
	local df

	if not ramp_radius then
		df = 1
	elseif ramp_radius < dist then
		df = fm.ramp_max_factor
	else
		df = max(dist / ramp_radius, fm.ramp_min_factor)
	end

	fm.a.x, fm.a.y = V.add(fm.a.x, fm.a.y, V.trim(fm.max_a, V.mul(fm.a_step * df, dx, dy)))
	fm.v.x, fm.v.y = V.add(fm.v.x, fm.v.y, V.mul(dt, fm.a.x, fm.a.y))
	fm.v.x, fm.v.y = V.trim(fm.max_v, fm.v.x, fm.v.y)
	this.pos.x, this.pos.y = V.add(this.pos.x, this.pos.y, V.mul(dt, fm.v.x, fm.v.y))
	fm.a.x, fm.a.y = V.mul(-1 * fm.fr / dt, fm.v.x, fm.v.y)
end

---搜索最近的士兵
---@param entities table 实体列表
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 最近的士兵
function U.find_nearest_soldier(entities, origin, min_range, max_range, flags, bans, filter_func)
	local soldiers = table.filter(entities, function(k, v)
		return not v.pending_removal and v.vis and v.health and not v.health.dead and band(v.vis.flags, bans) == 0 and band(v.vis.bans, flags) == 0 and U.is_inside_ellipse(v.pos, origin, max_range) and (min_range == 0 or not U.is_inside_ellipse(v.pos, origin, min_range)) and (not filter_func or filter_func(v, origin))
	end)

	if #soldiers == 0 then
		return nil
	else
		-- 不要 sort，只找一个最优的，线性扫描即可
		local best = soldiers[1]

		for i = 2, #soldiers do
			local s = soldiers[i]
			local s_mock = band(s.vis.flags, F_MOCKING) ~= 0
			local best_mock = band(best.vis.flags, F_MOCKING) ~= 0

			if s_mock and not best_mock then
				best = s
			elseif not s_mock and best_mock then
			-- do nothing
			elseif V.dist2(s.pos.x, s.pos.y, origin.x, origin.y) < V.dist2(best.pos.x, best.pos.y, origin.x, origin.y) then
				best = s
			end
		end

		return best
	end
end

---搜索范围内的士兵
---@param entities table 实体列表
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 范围内的士兵列表
function U.find_soldiers_in_range(entities, origin, min_range, max_range, flags, bans, filter_func)
	local soldiers = table.filter(entities, function(k, v)
		return not v.pending_removal and v.vis and v.health and not v.health.dead and band(v.vis.flags, bans) == 0 and band(v.vis.bans, flags) == 0 and U.is_inside_ellipse(v.pos, origin, max_range) and (min_range == 0 or not U.is_inside_ellipse(v.pos, origin, min_range)) and (not filter_func or filter_func(v, origin))
	end)

	if #soldiers == 0 then
		return nil
	else
		return soldiers
	end
end

function U.has_soldier_in_range(entities, origin, min_range, max_range, flags, bans, filter_func)
	for _, v in pairs(entities) do
		if not v.pending_removal and v.vis and v.health and not v.health.dead and band(v.vis.flags, bans) == 0 and band(v.vis.bans, flags) == 0 and U.is_inside_ellipse(v.pos, origin, max_range) and (min_range == 0 or not U.is_inside_ellipse(v.pos, origin, min_range)) and (not filter_func or filter_func(v, origin)) then
			return true
		end
	end

	return false
end

---搜索最近的敌人
---@param store table game.store
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 最近的敌人, table? 所有范围内的敌人
function U.find_nearest_enemy(store, origin, min_range, max_range, flags, bans, filter_func)
	local targets = U.find_enemies_in_range(store, origin, min_range, max_range, flags, bans, filter_func)

	if not targets or #targets == 0 then
		return nil
	else
		table.sort(targets, function(e1, e2)
			return V.dist2(e1.pos.x, e1.pos.y, origin.x, origin.y) < V.dist2(e2.pos.x, e2.pos.y, origin.x, origin.y)
		end)

		return targets[1], targets
	end
end

---搜索最近的目标
---@param entities table 实体列表
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 最近的目标, table? 所有范围内的目标
function U.find_nearest_target(entities, origin, min_range, max_range, flags, bans, filter_func)
	local targets = U.find_targets_in_range(entities, origin, min_range, max_range, flags, bans, filter_func)

	if not targets or #targets == 0 then
		return nil
	else
		table.sort(targets, function(e1, e2)
			return V.dist2(e1.pos.x, e1.pos.y, origin.x, origin.y) < V.dist2(e2.pos.x, e2.pos.y, origin.x, origin.y)
		end)

		return targets[1], targets
	end
end

---搜索范围内的目标
---@param entities table 实体列表
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 范围内的目标列表
function U.find_targets_in_range(entities, origin, min_range, max_range, flags, bans, filter_func)
	local targets = table.filter(entities, function(k, v)
		return not v.pending_removal and v.vis and (v.enemy or v.soldier) and v.health and not v.health.dead and band(v.vis.flags, bans) == 0 and band(v.vis.bans, flags) == 0 and U.is_inside_ellipse(v.pos, origin, max_range) and (not v.nav_path or P:is_node_valid(v.nav_path.pi, v.nav_path.ni)) and (min_range == 0 or not U.is_inside_ellipse(v.pos, origin, min_range)) and (not filter_func or filter_func(v, origin))
	end)

	if not targets or #targets == 0 then
		return nil
	else
		return targets
	end
end

---搜索第一个敌人
---@param store table game.store
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 第一个敌人
function U.find_first_enemy(store, origin, min_range, max_range, flags, bans, filter_func)
	if max_range == math.huge then
		for _, e in pairs(store.enemies) do
			if not e.pending_removal and not e.health.dead and band(e.vis.flags, bans) == 0 and band(e.vis.bans, flags) == 0 and (not filter_func or filter_func(e, origin)) then
				return e
			end
		end

		return nil
	end

	if min_range == 0 then
		if filter_func then
			return seek.find_first_enemy_in_range_filter_on(origin, max_range, flags, bans, filter_func)
		else
			return seek.find_first_enemy_in_range_filter_off(origin, max_range, flags, bans)
		end
	else
		if filter_func then
			return seek.find_first_enemy_between_range_filter_on(origin, min_range, max_range, flags, bans, filter_func)
		else
			return seek.find_first_enemy_between_range_filter_off(origin, min_range, max_range, flags, bans)
		end
	end
end

---随机选择一个目标
---@param entities table 实体列表
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 随机目标
function U.find_random_target(entities, origin, min_range, max_range, flags, bans, filter_func)
	flags = flags or 0
	bans = bans or 0

	local targets = table.filter(entities, function(k, v)
		return not v.pending_removal and v.health and not v.health.dead and v.vis and band(v.vis.flags, bans) == 0 and band(v.vis.bans, flags) == 0 and U.is_inside_ellipse(v.pos, origin, max_range) and (min_range == 0 or not U.is_inside_ellipse(v.pos, origin, min_range)) and (not filter_func or filter_func(v, origin))
	end)

	if not targets or #targets == 0 then
		return nil
	else
		local idx = random(1, #targets)

		return targets[idx]
	end
end

---随机选择一个敌人
---@param store table game.store
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 随机敌人
function U.find_random_enemy(store, origin, min_range, max_range, flags, bans, filter_func)
	local enemies = U.find_enemies_in_range(store, origin, min_range, max_range, flags, bans, filter_func)

	return enemies and enemies[random(1, #enemies)] or nil
end

---搜索随机敌人及其预测位置
---@param store table game.store
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param prediction_time number|boolean 预测时间
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 随机敌人, table? 敌人预测位置
function U.find_random_enemy_with_pos(store, origin, min_range, max_range, prediction_time, flags, bans, filter_func)
	local random_enemy = U.find_random_enemy(store, origin, min_range, max_range, flags, bans, filter_func)

	if not random_enemy then
		return nil, nil
	end

	return random_enemy, U.calculate_enemy_ffe_pos(random_enemy, prediction_time)
end

---搜索范围内的敌人
---@param store table game.store
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 范围内的敌人列表
function U.find_enemies_in_range(store, origin, min_range, max_range, flags, bans, filter_func)
	if min_range == 0 then
		if filter_func then
			return seek.find_enemies_in_range_filter_on(origin, max_range, flags, bans, filter_func)
		else
			return seek.find_enemies_in_range_filter_off(origin, max_range, flags, bans)
		end
	else
		if filter_func then
			return seek.find_enemies_between_range_filter_on(origin, min_range, max_range, flags, bans, filter_func)
		else
			return seek.find_enemies_between_range_filter_off(origin, min_range, max_range, flags, bans)
		end
	end
end

---检查范围内是否有敌人（开销更小）
---@param store table game.store
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return boolean 是否有敌人
function U.has_enemy_in_range(store, origin, min_range, max_range, flags, bans, filter_func)
	return U.find_first_enemy(store, origin, min_range, max_range, flags, bans, filter_func) ~= nil
end

---检查范围内是否有足够数量的敌人（开销更小）
---@param store table game.store
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@param count number 需要的敌人数量
function U.has_enough_enemies_in_range(store, origin, min_range, max_range, flags, bans, filter_func, count)
	local enemies = U.find_enemies_in_range(store, origin, min_range, max_range, flags, bans, filter_func)

	return enemies and #enemies >= count
end

local function nearest_to_goal_cmp(e1, e2)
	local p1 = e1.enemy.nav_path
	local p2 = e2.enemy.nav_path

	return P:nodes_to_goal(p1.pi, p1.spi, p1.ni) < P:nodes_to_goal(p2.pi, p2.spi, p2.ni)
end

---搜索路径上的敌人
---@param entities table 实体列表
---@param origin table 原点 {x, y}
---@param min_node_range number 最小节点范围
---@param max_node_range number 最大节点范围
---@param max_path_dist number? 最大路径距离（可选，默认30）
---@param flags number 标志位
---@param bans number 禁止标志位
---@param only_upstream boolean? 是否只搜索上游（可选）
---@param filter_func function? 过滤函数（可选）
---@return table? 路径上的敌人列表
function U.find_enemies_in_paths(entities, origin, min_node_range, max_node_range, max_path_dist, flags, bans, only_upstream, filter_func)
	max_path_dist = max_path_dist or 30
	flags = flags or 0
	bans = bans or 0

	local result = {}
	local nearest_nodes = P:nearest_nodes(origin.x, origin.y)

	for _, n in pairs(nearest_nodes) do
		local opi, _, oni, odist = unpack(n, 1, 4)

		if max_path_dist < odist or not P:is_node_valid(opi, oni) then
		-- block empty
		else
			for _, e in pairs(entities) do
				if not e.pending_removal and not e.health.dead and e.nav_path.pi == opi and (only_upstream == true and oni > e.nav_path.ni or only_upstream == false and oni < e.nav_path.ni or only_upstream == nil) and e.vis and band(e.vis.flags, bans) == 0 and band(e.vis.bans, flags) == 0 and min_node_range <= abs(e.nav_path.ni - oni) and max_node_range >= abs(e.nav_path.ni - oni) and (not filter_func or filter_func(e, origin)) then
					table.insert(result, {
						enemy = e,
						origin = n
					})
				end
			end
		end
	end

	if not result or #result == 0 then
		return nil
	else
		table.sort(result, nearest_to_goal_cmp)

		return result
	end
end

---重新搜索最前面的敌人
---@param last_enemy table 上一个敌人
---@param store table game.store
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@param min_override_flags number? 最小覆盖标志（可选）
---@return table 最前面的敌人
function U.refind_foremost_enemy(last_enemy, flags, bans)
	local new_enemy = U.detect_foremost_enemy_in_range_filter_off(last_enemy.pos, 50, flags, bans)

	if new_enemy then
		return new_enemy
	else
		return last_enemy
	end
end

---搜索具有最大覆盖范围的最前面敌人
---@param store table game.store
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param prediction_time number|boolean 预测时间
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@param min_override_flags number? 最小覆盖标志（可选）
---@param cover_range number 覆盖范围
---@return table? 最前面的敌人, table? 所有范围内的敌人, table? 最前面敌人的预测位置
function U.find_foremost_enemy_with_max_coverage(store, origin, min_range, max_range, prediction_time, flags, bans, filter_func, min_override_flags, cover_range)
	if min_range == 0 then
		if filter_func then
			return seek.find_foremost_enemy_with_max_coverage_in_range_filter_on(origin, max_range, prediction_time, flags, bans, cover_range, filter_func)
		else
			return seek.find_foremost_enemy_with_max_coverage_in_range_filter_off(origin, max_range, prediction_time, flags, bans, cover_range)
		end
	else
		if filter_func then
			return seek.find_foremost_enemy_with_max_coverage_between_range_filter_on(origin, min_range, max_range, prediction_time, flags, bans, cover_range, filter_func)
		else
			return seek.find_foremost_enemy_with_max_coverage_between_range_filter_off(origin, min_range, max_range, prediction_time, flags, bans, cover_range)
		end
	end
end

---搜索优先飞行单位的最前面敌人
---@param store table game.store
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param prediction_time number|boolean 预测时间
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@param min_override_flags number? 最小覆盖标志（可选）
---@return table? 最前面的敌人, table? 所有范围内的敌人, table? 最前面敌人的预测位置
function U.find_foremost_enemy_with_flying_preference(store, origin, min_range, max_range, prediction_time, flags, bans, filter_func, min_override_flags)
	local enemy, enemies

	if filter_func then
		enemy, enemies = seek.find_foremost_enemy_with_flying_preference_in_range_filter_on(origin, max_range, flags, bans, filter_func)
	else
		enemy, enemies = seek.find_foremost_enemy_with_flying_preference_in_range_filter_off(origin, max_range, flags, bans)
	end

	if not enemy then
		return nil, nil, nil
	end

	return enemy, enemies, U.calculate_enemy_ffe_pos(enemy, prediction_time)
end

---搜索最前面的敌人
---@param store table game.store
---@param origin table 原点 {x, y}
---@param min_range number 最小范围
---@param max_range number 最大范围
---@param prediction_time number|boolean 预测时间
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@param min_override_flags number? 最小覆盖标志（可选）
---@return table? 最前面的敌人, table? 所有范围内的敌人 , table? 最前面敌人的预测位置
function U.find_foremost_enemy(store, origin, min_range, max_range, prediction_time, flags, bans, filter_func, min_override_flags)
	if min_range == 0 then
		if filter_func then
			return seek.find_foremost_enemy_in_range_filter_on(origin, max_range, prediction_time, flags, bans, filter_func)
		else
			return seek.find_foremost_enemy_in_range_filter_off(origin, max_range, prediction_time, flags, bans)
		end
	else
		if filter_func then
			return seek.find_foremost_enemy_between_range_filter_on(origin, min_range, max_range, prediction_time, flags, bans, filter_func)
		else
			return seek.find_foremost_enemy_between_range_filter_off(origin, min_range, max_range, prediction_time, flags, bans)
		end
	end
end

---搜索范围内的塔
---@param entities table 实体列表
---@param origin table 原点 {x, y}
---@param attack table {min_range, max_range, (excluded_templates)}
---@param filter_func function? 过滤函数（可选）
---@return table? 范围内的塔列表
function U.find_towers_in_range(entities, origin, attack, filter_func)
	local towers = table.filter(entities, function(k, v)
		return not v.pending_removal and not v.tower.blocked and (not attack.excluded_templates or not table.contains(attack.excluded_templates, v.template_name)) and U.is_inside_ellipse(v.pos, origin, attack.max_range) and (attack.min_range == 0 or not U.is_inside_ellipse(v.pos, origin, attack.min_range)) and (not filter_func or filter_func(v, origin, attack))
	end)

	if not towers or #towers == 0 then
		return nil
	else
		return towers
	end
end

---搜索指定位置的实体
---@param entities table 实体列表
---@param x number X坐标
---@param y number Y坐标
---@param filter_func function? 过滤函数（可选）
---@return table? 找到的实体
function U.find_entity_at_pos(entities, x, y)
	local found = nil

	for _, e in pairs(entities) do
		-- if e.pos and e.ui and e.ui.can_click then
		if e.ui.can_click then
			local r = e.ui.click_rect

			if x > e.pos.x + r.pos.x and x < e.pos.x + r.pos.x + r.size.x and y > e.pos.y + r.pos.y and y < e.pos.y + r.pos.y + r.size.y then
				-- table.insert(found, e)
				if not found then
					found = e
				else
					if e.ui.z > found.ui.z then
						found = e
					elseif e.ui.z == found.ui.z and e.pos.y < found.pos.y then
						found = e
					end
				end
			end
		end
	end

	return found
end

---搜索指定位置的所有实体
---@param entities table 实体列表
---@param x number X坐标
---@param y number Y坐标
---@param filter_func function? 过滤函数（可选）
---@return table? 找到的实体列表
function U.find_entities_at_pos(entities, x, y, filter_func)
	local found = {}

	for _, e in pairs(entities) do
		-- if e.pos and e.ui and e.ui.can_click then
		if e.ui.can_click then
			local r = e.ui.click_rect

			if x > e.pos.x + r.pos.x and x < e.pos.x + r.pos.x + r.size.x and y > e.pos.y + r.pos.y and y < e.pos.y + r.pos.y + r.size.y and (not filter_func or filter_func(e)) then
				table.insert(found, e)
			end
		end
	end

	if #found == 0 then
		return nil
	end

	return found
end

---搜索有敌人的路径
---@param entities table 实体列表
---@param flags number 标志位
---@param bans number 禁止标志位
---@param filter_func function? 过滤函数（可选）
---@return table? 有敌人的路径列表
function U.find_paths_with_enemies(entities, flags, bans, filter_func)
	local pis = {}

	for _, e in pairs(entities) do
		if not e.pending_removal and e.nav_path and e.health and not e.health.dead and e.vis and band(e.vis.flags, bans) == 0 and band(e.vis.bans, flags) == 0 and (not filter_func or filter_func(e)) then
			pis[e.nav_path.pi] = true
		end
	end

	local out = {}

	for pi, _ in pairs(pis) do
		table.insert(out, pi)
	end

	if #out < 1 then
		return nil
	else
		return out
	end
end

---获取攻击顺序
---@param attacks table 攻击列表
---@return table 攻击顺序索引数组
function U.attack_order(attacks)
	local order = {}

	for i = 1, #attacks do
		local a = attacks[i]
		local chance = type(a.chance) == "table" and a.chance[#a.chance] or a.chance or 1
		local cooldown = type(a.cooldown) == "table" and a.cooldown[#a.cooldown] or a.cooldown

		table.insert(order, {i, chance, cooldown})
	-- id = i,
	-- chance = a.chance or 1,
	-- cooldown = a.cooldown
	end

	table.sort(order, function(o1, o2)
		if o1[2] ~= o2[2] then
			return o1[2] < o2[2]
		elseif o1[3] and o2[3] and o1[3] ~= o2[3] then
			return o1[3] > o2[3]
		else
			return o1[1] < o2[1]
		end
	end)

	local out = {}

	for i = 1, #order do
		out[i] = order[i][1]
	end

	return out
end

---获取近战位置
---@param soldier table 士兵实体
---@param enemy table 敌人实体
---@param rank number? 排名（可选）
---@param back boolean? 是否在后面（可选）
---@return table? 士兵位置, boolean? 士兵是否在右侧
function U.melee_slot_position(soldier, enemy, rank, back)
	if not rank then
		rank = table.indexforobject(enemy.enemy.blockers, soldier.id)

		if not rank then
			return nil
		end
	end

	local idx = km.zmod(rank, 3)
	local x_off, y_off = 0, 0

	if idx == 2 then
		x_off = -3
		y_off = -6
	elseif idx == 3 then
		x_off = -3
		y_off = 6
	end

	local soldier_on_the_right = abs(km.signed_unroll(enemy.heading.angle)) < PI * 0.5

	if back then
		soldier_on_the_right = not soldier_on_the_right
	end

	local soldier_pos = V.v(enemy.pos.x + (enemy.enemy.melee_slot.x + x_off + soldier.soldier.melee_slot_offset.x) * (soldier_on_the_right and 1 or -1), enemy.pos.y + enemy.enemy.melee_slot.y + y_off + soldier.soldier.melee_slot_offset.y)

	return soldier_pos, soldier_on_the_right
end

---获取近战位置
---@param enemy table 敌人实体
---@param soldier table 士兵实体
---@param rank number|nil 排名（可选）
---@param back boolean|nil 是否在后面（可选）
---@return table|nil 敌人位置, boolean|nil 敌人是否在右侧
function U.melee_slot_enemy_position(enemy, soldier, rank, back)
	if not rank then
		rank = table.indexforobject(enemy.enemy.blockers, soldier.id)

		if not rank then
			return nil
		end
	end

	local idx = km.zmod(rank, 3)
	local x_off, y_off = 0, 0

	if idx == 2 then
		x_off = -3
		y_off = -6
	elseif idx == 3 then
		x_off = -3
		y_off = 6
	end

	local enemy_on_the_right = not soldier.render.sprites[1].flip_x

	-- local enemy_on_the_right = abs(km.signed_unroll(enemy.heading.angle)) > PI * 0.5
	if back then
		enemy_on_the_right = not enemy_on_the_right
	end

	local enemy_pos = V.v(soldier.pos.x + (soldier.soldier.melee_slot_offset.x + x_off + enemy.enemy.melee_slot.x) * (enemy_on_the_right and 1 or -1), soldier.pos.y + soldier.soldier.melee_slot_offset.y + y_off + enemy.enemy.melee_slot.y)

	return enemy_pos, enemy_on_the_right
end

---获取集结队形位置
---@param idx number 索引
---@param barrack table 兵营实体
---@param count number? 总数（可选）
---@param angle_offset number? 角度偏移（可选）
---@return table 位置坐标, table 中心点坐标
function U.rally_formation_position(idx, barrack, count, angle_offset)
	local pos

	count = count or #barrack.soldiers
	angle_offset = angle_offset or 0

	if count == 1 then
		pos = V.vclone(barrack.rally_pos)
	else
		local a = 2 * PI / count

		pos = U.point_on_ellipse_default(barrack.rally_pos, barrack.rally_radius, (idx - 1) * a - PI * 0.5 + angle_offset)
	end

	local center = V.vclone(barrack.rally_pos)

	return pos, center
end

---获取拦截者
---@param store table game.store
---@param blocked table 被拦截实体
---@return table? 拦截者实体
function U.get_blocker(store, blocked)
	if blocked.enemy and #blocked.enemy.blockers > 0 then
		local blocker_id = blocked.enemy.blockers[1]
		local blocker = store.entities[blocker_id]

		return blocker
	end

	return nil
end

---获取被拦截者
---@param store table game.store
---@param blocker table 拦截者实体
---@return table? 被拦截者实体
function U.get_blocked(store, blocker)
	local blocked_id = blocker.soldier.target_id
	local blocked = store.entities[blocked_id]

	return blocked
end

---获取拦截者排名
---@param store table game.store
---@param blocker table 拦截者实体
---@return number? 排名
function U.blocker_rank(store, blocker)
	local blocked_id = blocker.soldier.target_id
	local blocked = store.entities[blocked_id]

	if blocked then
		return table.indexforobject(blocked.enemy.blockers, blocker.id)
	end

	return nil
end

---检查被拦截者是否有效
---@param store table game.store
---@param blocker table 拦截者实体
---@return boolean 是否有效
function U.is_blocked_valid(store, blocker)
	local blocked_id = blocker.soldier.target_id
	local blocked = store.entities[blocked_id]

	return blocked and not blocked.health.dead and (not blocked.vis or bit.band(blocked.vis.bans, F_BLOCK) == 0)
end

---解除所有拦截
---@param store table game.store
---@param blocked table 被拦截实体
function U.unblock_all(store, blocked)
	for _, blocker_id in pairs(blocked.enemy.blockers) do
		local blocker = store.entities[blocker_id]

		if blocker then
			blocker.soldier.target_id = nil
		end
	end

	blocked.enemy.blockers = {}
end

---安全移除拦截者
---@param store table game.store
---@param blocked table 被拦截实体
---@param blocker_id number 拦截者ID
function U.dec_blocker(store, blocked, blocker_id)
	table.removeobject(blocked.enemy.blockers, blocker_id)

	if #blocked.enemy.blockers > 1 then
		local last = table.remove(blocked.enemy.blockers)

		table.insert(blocked.enemy.blockers, 1, last)
	end
end

---解除目标拦截
---@param store table game.store
---@param blocker table 拦截者实体
function U.unblock_target(store, blocker)
	local blocked_id = blocker.soldier.target_id
	local blocked = store.entities[blocked_id]

	if blocked then
		U.dec_blocker(store, blocked, blocker.id)
	end

	blocker.soldier.target_id = nil
end

---拦截敌人
---@param store table game.store
---@param blocker table 拦截者实体
---@param blocked table 被拦截实体
function U.block_enemy(store, blocker, blocked)
	if blocker.soldier.target_id ~= blocked.id then
		U.unblock_target(store, blocker)
	end

	if not table.indexforobject(blocked.enemy.blockers, blocker.id) then
		table.insert(blocked.enemy.blockers, blocker.id)

		blocker.soldier.target_id = blocked.id
	end
end

---替换拦截者
---@param store table game.store
---@param old table 旧拦截者
---@param new table 新拦截者
function U.replace_blocker(store, old, new)
	local blocked_id = old.soldier.target_id
	local blocked = store.entities[blocked_id]

	if blocked then
		local idx = table.indexforobject(blocked.enemy.blockers, old.id)

		if idx then
			blocked.enemy.blockers[idx] = new.id
			new.soldier.target_id = blocked.id
			old.soldier.target_id = nil
		end
	end
end

---清理无效拦截者
---@param store table game.store
---@param blocked table 被拦截实体
function U.cleanup_blockers(store, blocked)
	local blockers = blocked.enemy.blockers

	for i = #blockers, 1, -1 do
		if not store.entities[blockers[i]] then
			table.remove(blockers, i)
		end
	end
end

function U.calc_protection(health, d)
	local protection = 0

	if band(d.damage_type, DAMAGE_POISON) ~= 0 then
		protection = health.poison_armor
	elseif band(d.damage_type, DAMAGE_TRUE) ~= 0 then
		protection = 0
	elseif band(d.damage_type, DAMAGE_PHYSICAL) ~= 0 or band(d.damage_type, DAMAGE_AGAINST_ARMOR) ~= 0 then
		protection = health.armor - d.reduce_armor
	elseif band(d.damage_type, DAMAGE_MAGICAL) ~= 0 or band(d.damage_type, DAMAGE_AGAINST_MAGIC_ARMOR) ~= 0 then
		protection = health.magic_armor - d.reduce_magic_armor
	elseif band(d.damage_type, DAMAGE_MAGICAL_EXPLOSION) ~= 0 then
		protection = health.magic_armor - d.reduce_magic_armor
		protection = protection * (0.2 * protection + 0.4)
	elseif band(d.damage_type, DAMAGE_DISINTEGRATE) ~= 0 then
		protection = 0
	elseif band(d.damage_type, bor(DAMAGE_EXPLOSION, DAMAGE_RUDE)) ~= 0 then
		protection = health.armor - d.reduce_armor
		protection = protection * (0.2 * protection + 0.4)
	elseif band(d.damage_type, DAMAGE_ELECTRICAL) ~= 0 then
		protection = (health.armor - d.reduce_armor) * 0.5
	elseif band(d.damage_type, DAMAGE_SHOT) ~= 0 then
		protection = (health.armor - d.reduce_armor) * 0.7
	elseif band(d.damage_type, DAMAGE_STAB) ~= 0 then
		protection = health.armor - d.reduce_armor
		protection = protection * (2 - protection)
	elseif band(d.damage_type, DAMAGE_MIXED) ~= 0 then
		protection = (health.armor - d.reduce_armor + health.magic_armor - d.reduce_magic_armor) * 0.5
	elseif d.damage_type == DAMAGE_NONE then
		protection = 1
	end

	return km.clamp(0, 1, protection)
end

---预测伤害
---@param entity table 实体
---@param damage table 伤害属性
---@return number 实际伤害值
function U.predict_damage(entity, damage)
	if band(damage.damage_type, bor(DAMAGE_INSTAKILL, DAMAGE_EAT)) ~= 0 then
		if entity.health.damage_factor > 1 then
			return entity.health.hp_max * (1 - entity.health.instakill_resistance) * entity.health.damage_factor
		else
			return entity.health.hp_max * (1 - entity.health.instakill_resistance)
		end
	end

	local protection = U.calc_protection(entity.health, damage)

	if #damage.hooks > 0 then
		if not damage.applied_hooks then
			damage.applied_hooks = {}
		end
		for i = 1, #damage.hooks do
			if not damage.applied_hooks[i] then
				damage.hooks[i](entity, damage, protection)
				damage.applied_hooks[i] = true
			end
		end
	end

	local dvalue = damage.value

	if band(damage.damage_type, DAMAGE_STAB) ~= 0 then
		dvalue = dvalue * 2
	end

	if band(damage.damage_type, bor(DAMAGE_MAGICAL, DAMAGE_MAGICAL_EXPLOSION)) ~= 0 then
		dvalue = dvalue * entity.health.damage_factor_magical
	end

	if band(damage.damage_type, DAMAGE_ELECTRICAL) ~= 0 and entity.health.damage_factor_electrical then
		dvalue = dvalue * entity.health.damage_factor_electrical
	end

	-- 该类攻击对护甲高的敌人伤害更高
	local against_extra = 0

	if band(damage.damage_type, DAMAGE_AGAINST_ARMOR) ~= 0 or band(damage.damage_type, DAMAGE_AGAINST_MAGIC_ARMOR) ~= 0 then
		against_extra = dvalue * protection * protection * 2 * entity.health.damage_factor
	end

	dvalue = dvalue * entity.health.damage_factor * (1 - protection) + against_extra

	if band(damage.damage_type, DAMAGE_NO_KILL) ~= 0 and entity.health and dvalue >= entity.health.hp then
		dvalue = entity.health.hp - 1
	end

	return dvalue
end

---检查是否已见过
---@param store table game.store
---@param id string 实体名称
---@return boolean 是否已见过
function U.is_seen(store, id)
	return store.seen[id]
end

---标记为已见过
---@param store table game.store
---@param id string 实体名称
function U.mark_seen(store, id)
	if not store.seen[id] then
		store.seen[id] = true
		store.seen_dirty = true
	end
end

---计算单个世代的星星数量
---@param slot table 存档槽位
---@param gen_id string 世代 id
---@return number 总星星数, number 英雄模式星星数, number 钢铁模式星星数
function U.count_stars_for_gen(slot, gen_id)
	local campaign = 0
	local heroic = 0
	local iron = 0
	local levels = slot.levels[gen_id]
	local meta = GENS:get(gen_id).levels
	local modes = meta.challenge_modes

	if levels then
		for idx = 1, meta.count do
			local v = levels[idx]

			if v then
				heroic = heroic + (modes[GAME_MODE_HEROIC][idx] and v[GAME_MODE_HEROIC] and 1 or 0)
				iron = iron + (modes[GAME_MODE_IRON][idx] and v[GAME_MODE_IRON] and 1 or 0)
				campaign = campaign + (v.stars or 0)
			end
		end
	end

	return campaign + heroic + iron, heroic, iron
end

---计算所有世代的星星数量
---@param slot table 存档槽位
---@return number 总星星数, number 英雄模式星星数, number 钢铁模式星星数
function U.count_stars(slot)
	local total = 0
	local heroic = 0
	local iron = 0

	for _, gen in ipairs(GENS:all()) do
		if gen.kind == "standard" then
			local gen_total, gen_heroic, gen_iron = U.count_stars_for_gen(slot, gen.name)

			total = total + gen_total
			heroic = heroic + gen_heroic
			iron = iron + gen_iron
		end
	end

	return total, heroic, iron
end

---搜索范围内的下一个关卡
---@param ranges table 关卡范围数组
---@param cur number 当前关卡
---@return number 下一个关卡
function U.find_next_level_in_ranges(ranges, cur)
	local last_range = ranges[#ranges]
	local nex = last_range[#last_range]

	for ri, r in ipairs(ranges) do
		if r.list then
			local idx = table.keyforobject(r, cur)

			if idx then
				if idx < #r then
					nex = r[idx + 1]

					break
				elseif ri < #ranges then
					nex = ranges[ri + 1][1]

					break
				end
			end
		else
			local r1, r2 = unpack(r)

			if r1 == cur or r2 and r1 <= cur and cur < r2 then
				nex = cur + 1

				break
			elseif r2 and cur == r2 and ri < #ranges then
				nex = ranges[ri + 1][1]

				break
			end
		end
	end

	return nex
end

---解锁范围内的下一个关卡
---@param unlock_data table 解锁数据
---@param levels table 单个世代的关卡数据
---@param level_ranges table 单个世代的 local 关卡范围
---@param last_campaign_level number 主线最后一关 local 编号
---@return boolean 是否有变化
function U.unlock_next_levels_in_ranges(unlock_data, levels, level_ranges, last_campaign_level)
	local dirty = false

	local function sanitize_unlock(idx)
		levels[idx] = {}

		if not unlock_data.new_level then
			unlock_data.new_level = idx
		end

		table.insert(unlock_data.unlocked_levels, idx)

		dirty = true

		log.debug(">>> sanitizing : added level %s", idx)
	end

	if levels[last_campaign_level] and levels[last_campaign_level][GAME_MODE_CAMPAIGN] then
		for i = 2, #level_ranges do
			local range = level_ranges[i]

			if not levels[range[1]] then
				levels[range[1]] = {}

				table.insert(unlock_data.unlocked_levels, range[1])

				dirty = true
			end
		end
	end

	for _, range in pairs(level_ranges) do
		if range[2] then
			for i = range[1], range[2] - 1 do
				if levels[i] and levels[i][GAME_MODE_CAMPAIGN] and not levels[i + 1] then
					sanitize_unlock(i + 1)

					break
				end
			end
		end
	end

	return dirty
end

---检查标志是否通过
---@param vis table 视觉属性
---@param vis_x table 目标视觉属性
---@return boolean 是否通过
function U.flags_pass(vis, vis_x)
	return band(vis.flags, vis_x.vis_bans) == 0 and band(vis.bans, vis_x.vis_flags) == 0
end

---设置标志位
---@param value number 原始值
---@param flag number 要设置的标志位
---@return number 设置后的值
function U.flag_set(value, flag)
	return bor(value, flag)
end

---清除标志位
---@param value number 原始值
---@param flag number 要清除的标志位
---@return number 清除后的值
function U.flag_clear(value, flag)
	return band(value, bnot(flag))
end

---检查是否包含标志位
---@param value number 原始值
---@param flag number 要检查的标志位
---@return boolean 是否包含
function U.flag_has(value, flag)
	return band(value, flag) ~= 0
end

---获取英雄等级
---@param xp number 经验值
---@param thresholds table 等级阈值数组
---@return number 等级, number 下一级进度（0-1）
function U.get_hero_level(xp, thresholds)
	local level = 1

	while level < 10 and xp >= thresholds[level] do
		level = level + 1
	end

	local phase

	if level > #thresholds then
		phase = 1
	elseif xp == thresholds[level] then
		phase = 0
	else
		local this_xp = thresholds[level - 1] or 0
		local next_xp = thresholds[level]

		phase = (xp - this_xp) / (next_xp - this_xp)
	end

	return level, phase
end

---获取所有作用于实体的mod
---@param store table game.store
---@param entity table 实体
---@param list table? 排除列表（可选）
---@return table mod列表
function U.get_modifiers(store, entity, list)
	local result = {}
	local mods = entity._applied_mods

	if not mods then
		return result
	end

	for i = 1, #mods do
		local mod = mods[i]

		if not list or table.contains(list, mod.template_name) then
			result[#result + 1] = mod
		end
	end

	return result
end

--- 获取作用于该实体的特定模板名的单个 modifier
---@param entity table
---@param template_name string
---@return table? modifier entity
function U.get_modifier(entity, template_name)
	if not entity._applied_mods then
		return nil
	end
	for i = 1, #entity._applied_mods do
		local mod = entity._applied_mods[i]
		if mod.template_name == template_name then
			return mod
		end
	end
	return nil
end

---检查实体是否有指定mod
---@param store table game.store
---@param entity table 实体
---@param mod_name string? mod名称（可选）
---@return boolean 是否有mod
---@return table mod列表
function U.has_modifiers(store, entity, mod_name)
	local mods = entity._applied_mods

	if not mods then
		return false, {}
	end

	local result = {}

	for i = 1, #mods do
		local mod = mods[i]

		if not mod_name or mod_name == mod.template_name then
			result[#result + 1] = mod
		end
	end

	return #result > 0, result
end

---检查实体是否有指定mod
---@param store table game.store
---@param entity table 实体
---@param mod_name string mod名称
---@return boolean 是否有指定mod
function U.has_modifier(store, entity, mod_name)
	local mods = entity._applied_mods

	if not mods then
		return false
	end

	for i = 1, #mods do
		local mod = mods[i]

		if mod_name == mod.template_name then
			return true
		end
	end

	return false
end

---检查实体是否有列表中的mod
---@param store table game.store
---@param entity table 实体
---@param list table mod名称列表
---@return boolean 是否有列表中的mod
function U.has_modifier_in_list(store, entity, list)
	local mods = entity._applied_mods

	if not mods then
		return false
	end

	for i = 1, #mods do
		local mod = mods[i]

		if table.contains(list, mod.template_name) then
			return true
		end
	end

	return false
end

---检查实体是否有指定类型的mod
---@param store table game.store
---@param entity table 实体
---@param ... string mod类型
---@return boolean 是否有指定类型的mod, table mod列表
function U.has_modifier_types(store, entity, ...)
	local mods = entity._applied_mods

	if not mods then
		return false, {}
	end

	local result = {}
	local types = {...}

	for i = 1, #mods do
		local mod = mods[i]

		if table.contains(types, mod.modifier.type) then
			result[#result + 1] = mod
		end
	end

	return #result > 0, result
end

---计算实体的真实最大速度
---@param entity table 实体
---@return number 真实最大速度
function U.real_max_speed(entity)
	local factor = entity.motion.factor

	-- 对极低速度倍率做补偿，避免减速效果叠加时的收益曲线过于陡峭
	if factor < 0.25 then
		factor = factor * (1 + 40 * (0.25 - factor) * (0.25 - factor))
	end

	return km.clamp(1, 10000, (entity.motion.max_speed + entity.motion.buff) * entity.motion.factor)
end

---乘以速度因子
---@param entity table 实体
---@param factor number 因子
function U.speed_mul(entity, factor)
	entity.motion.factor = entity.motion.factor * factor
	entity.motion.real_speed = U.real_max_speed(entity)
end

---除以速度因子
---@param entity table 实体
---@param factor number 因子
function U.speed_div(entity, factor)
	entity.motion.factor = entity.motion.factor / factor
	entity.motion.real_speed = U.real_max_speed(entity)
end

---增加速度增益
---@param entity table 实体
---@param amount number 增量
function U.speed_inc(entity, amount)
	entity.motion.buff = entity.motion.buff + amount
	entity.motion.real_speed = U.real_max_speed(entity)
end

---减少速度增益
---@param entity table 实体
---@param amount number 减量
function U.speed_dec(entity, amount)
	entity.motion.buff = entity.motion.buff - amount
	entity.motion.real_speed = U.real_max_speed(entity)
end

---乘以自身速度
---@param entity table 实体
---@param factor number 因子
function U.speed_mul_self(entity, factor)
	entity.motion.max_speed = entity.motion.max_speed * factor
	entity.motion.real_speed = U.real_max_speed(entity)
end

---除以自身速度
---@param entity table 实体
---@param factor number 因子
function U.speed_div_self(entity, factor)
	entity.motion.max_speed = entity.motion.max_speed / factor
	entity.motion.real_speed = U.real_max_speed(entity)
end

---增加自身速度
---@param entity table 实体
---@param amount number 增量
function U.speed_inc_self(entity, amount)
	entity.motion.max_speed = entity.motion.max_speed + amount
	entity.motion.real_speed = U.real_max_speed(entity)
end

---减少自身速度
---@param entity table 实体
---@param amount number 减量
function U.speed_dec_self(entity, amount)
	entity.motion.max_speed = entity.motion.max_speed - amount
	entity.motion.real_speed = U.real_max_speed(entity)
end

---更新最大速度
---@param entity table 实体
---@param max_speed number 最大速度
function U.update_max_speed(entity, max_speed)
	entity.motion.max_speed = max_speed
	entity.motion.real_speed = U.real_max_speed(entity)
end

---搜索传送时机
---@param store table game.store
---@param center table 中心点 {x, y}
---@param range number 范围
---@param trigger_count number 触发数量
---@return table? 传送目标
function U.find_teleport_moment(store, center, range, trigger_count)
	local enemies = U.find_enemies_in_range_filter_off(center, range, F_NONE, F_NONE)

	if not enemies then
		return nil
	end

	local enemy_hp_max = 0
	local target = nil
	local soldier_count = 0

	for _, e in ipairs(enemies) do
		target = e

		if e.health.hp > enemy_hp_max then
			enemy_hp_max = e.health.hp
		end
	end

	local enemy_count = #enemies

	for _, s in pairs(store.soldiers) do
		if not s.pending_removal and not s.health.dead and U.is_inside_ellipse(s.pos, center, range) then
			soldier_count = soldier_count + 1
		end
	end

	if ((enemy_count >= trigger_count) or (enemy_hp_max >= BIG_ENEMY_HP)) and enemy_count > soldier_count then
		return target
	end

	return nil
end

---函数追加
---@param f1 function? 第一个函数
---@param f2 function? 第二个函数
---@return function 组合后的函数
function U.function_append(f1, f2)
	return function(...)
		if not f1 or f1(...) then
			return not f2 or f2(...)
		else
			return false
		end
	end
end

---在域上追加mod
---@param entity table 域
---@param mod_name string mod名称
function U.append_mod(field, mod_name)
	if field.mods then
		field.mods[#field.mods + 1] = mod_name
	elseif field.mod then
		field.mods = {field.mod, mod_name}
		field.mod = nil
	else
		field.mods = {mod_name}
	end
end

-- ── 文案内嵌表达式 ──────────────────────────────────────────────
-- 数值一律从模板/公式上取（数值本身已经不再有 balance 这一份数据了）。
--
-- 两种写法，都在 %$ ... %$ 之间：
--   1. 单个表达式：  %$ a.damage_min + a.damage_inc * level %$
--   2. 语句块（自带 return，可用 local）：%$ local a = aura_x.aura\nreturn a.damage_min * tdmg %$
-- 编译时先按写法 1 试，语法不通过才按写法 2 试，因此写法 2 是纯增量，
-- 既有文案零迁移。
--
-- 环境里有：
--        T("模板名") -> entity_db 的模板（等价 E:get_template）
--        裸模板名    -> 同上，写 aura_x 等价于写 T("aura_x")
--        E          -> entity_db 本身
--        level      -> 当前技能等级（调用处通过 ctx 传入）
--        this       -> 当前被描述对象（ctx.ent 优先，其次 ctx.tpl）
--        tdmg/tcd   -> this 的有效伤害/冷却倍率（含局内加成；无对象时为 nil）
--        grow(t, k) -> t[k] + t[k .. "_inc"] * level
--                      （只用于同名字段成对；共享 inc 的 damage_inc 用语句块 + local）
--        math / FPS / floor / ceil / min / max ...
-- 表达式只在首次出现时编译一次，之后走缓存（描述每帧都在画）。
-- 代入的数字统一走 U.format_text_number。
-- 注意 1：这里不做"entity_db 是否已加载"的守卫 —— 调用方必须保证在所有使用
-- 模板的文案被展开之前 E:Load() 已经跑过（目前只有游戏内升级菜单与图鉴
-- 技能页两处调用：前者必然有对局，后者 EncyclopediaView:show() 自己先 E:Load()）。
-- 注意 2：用了 tdmg/tcd 的文案，调用方必须传 ctx.ent（或 ctx.tpl），否则
-- 求值拿到 nil 会让整段渲染成空串；make check-text 会挡住这类漏传。
local expr_cache = {}

-- 有效倍率短名：前缀 -> 组件名。用 t 前缀而不是裸 dmg，是为了给其他实体类别
-- 留位置（例：将来加 u = "unit"，就自动多出 udmg / ucd）。
local FACTOR_COMPONENTS = {
	t = "tower"
}
local factor_aliases = {}

for short, comp in pairs(FACTOR_COMPONENTS) do
	factor_aliases[#factor_aliases + 1] = {
		comp = comp,
		dmg = short .. "dmg",
		cd = short .. "cd"
	}
end

local expr_env = {
	math = math,
	string = string,
	table = table,
	tostring = tostring,
	tonumber = tonumber,
	type = type,
	ipairs = ipairs,
	pairs = pairs,
	select = select,
	floor = math.floor,
	ceil = math.ceil,
	min = math.min,
	max = math.max,
	abs = math.abs,
	FPS = FPS,
	BIG_ENEMY_HP = BIG_ENEMY_HP,
	level = 0,
	E = E,
	T = function(name)
		return E:get_template(name)
	end
}

-- 英雄殿堂技能描述用到的格式化助手（与旧 hero_room_special 的语义一致）
local function text_str(...)
	local t = {}

	for i = 1, select("#", ...) do
		local v = select(i, ...)

		if type(v) == "number" then
			t[#t + 1] = U.format_text_number(v)
		else
			t[#t + 1] = tostring(v)
		end
	end

	return table.concat(t)
end

local DAMAGE_NAME_KEYS = {
	[DAMAGE_TRUE] = "HERO_ROOM_DMG_TRUE",
	[DAMAGE_PHYSICAL] = "HERO_ROOM_DMG_PHYSICAL",
	[DAMAGE_MAGICAL] = "HERO_ROOM_DMG_MAGICAL",
	[DAMAGE_EXPLOSION] = "HERO_ROOM_DMG_EXPLOSION",
	[DAMAGE_RUDE] = "HERO_ROOM_DMG_RUDE",
	[DAMAGE_STAB] = "HERO_ROOM_DMG_STAB",
	[DAMAGE_MAGICAL_EXPLOSION] = "HERO_ROOM_DMG_MAGICAL_EXPLOSION",
	[DAMAGE_ELECTRICAL] = "HERO_ROOM_DMG_ELECTRICAL",
	[DAMAGE_MIXED] = "HERO_ROOM_DMG_MIXED",
	[DAMAGE_SHOT] = "HERO_ROOM_DMG_SHOT",
	[DAMAGE_POISON] = "HERO_ROOM_DMG_POISON",
	[DAMAGE_AGAINST_ARMOR] = "HERO_ROOM_DMG_AGAINST_ARMOR",
	[DAMAGE_AGAINST_MAGIC_ARMOR] = "HERO_ROOM_DMG_AGAINST_MAGIC_ARMOR"
}

local function text_damage_name(dtype)
	if DAMAGE_NAME_KEYS[dtype] then
		return _(DAMAGE_NAME_KEYS[dtype])
	end

	for t, key in pairs(DAMAGE_NAME_KEYS) do
		if band(dtype, t) ~= 0 then
			return _(key)
		end
	end
end

local function text_damage_str(damage_min, damage_max, dtype)
	if damage_min == damage_max then
		return string.format(_("HERO_ROOM_FMT_DAMAGE"), text_str(damage_min), text_damage_name(dtype))
	end

	return string.format(_("HERO_ROOM_FMT_DAMAGE_RANGE"), text_str(damage_min), text_str(damage_max), text_damage_name(dtype))
end

local function text_health_str(hp_max, armor, magic_armor)
	local out = string.format(_("HERO_ROOM_FMT_HP"), text_str(hp_max))

	if armor and armor > 0 then
		out = text_str(out, _("HERO_ROOM_FMT_SEP"), string.format(_("HERO_ROOM_FMT_ARMOR"), text_str(armor * 100)))
	end

	if magic_armor and magic_armor > 0 then
		out = text_str(out, _("HERO_ROOM_FMT_SEP"), string.format(_("HERO_ROOM_FMT_MAGIC_ARMOR"), text_str(magic_armor * 100)))
	end

	return out
end

expr_env._ = function(key)
	return _(key)
end
expr_env.tail = table.tail
expr_env.levels = function(skill)
	local n = 0

	for _ in pairs(skill.xp_level_steps) do
		n = n + 1
	end

	return n
end
expr_env.sum = function(t)
	local total = 0

	for _, v in pairs(t) do
		total = total + v
	end

	return total
end
expr_env.damage_name = text_damage_name
expr_env.damage_type_str = text_damage_name
expr_env.fts = function(v)
	return v / FPS
end
expr_env.damage_str = text_damage_str
expr_env.cooldown_str = function(cooldown)
	return string.format(_("HERO_ROOM_FMT_COOLDOWN"), text_str(cooldown))
end
expr_env.rate_str = function(rate)
	return string.format(_("HERO_ROOM_FMT_CHANCE"), text_str(rate * 100))
end
expr_env.hp_str = function(hp_max)
	return string.format(_("HERO_ROOM_FMT_HP"), text_str(hp_max))
end
expr_env.health_str = text_health_str
expr_env.armor_str = function(armor)
	return string.format(_("HERO_ROOM_FMT_ARMOR"), text_str(armor * 100))
end
expr_env.magic_armor_str = function(magic_armor)
	return string.format(_("HERO_ROOM_FMT_MAGIC_ARMOR"), text_str(magic_armor * 100))
end

--- 属性在当前等级的线性取值：t[k] + t[k.."_inc"] * level。
--- 只支持「同名字段成对」这一种约定（slow.factor / slow.factor_inc）。
--- 共享 inc 的写法（aura.damage_min / aura.damage_inc）请用语句块 + local 展开，
--- 不要在这里传 'damage_min'：它没有 damage_min_inc，会直接报错。
function expr_env.grow(t, k)
	local base, inc = t[k], t[k .. "_inc"]

	if base == nil or inc == nil then
		error(string.format("grow 需要 %s 与 %s_inc 同时存在（共享 inc 请改用 local 展开）", k, k), 2)
	end

	return base + inc * expr_env.level
end

expr_env._G = expr_env

-- 裸模板名：表达式里没绑定的标识符一律当模板名查。
-- 模板名与运行期短名（T/E/this/tdmg/tcd/grow/level/math 等）不冲突。
setmetatable(expr_env, {
	__index = function(_, k)
		return E:get_template(k)
	end
})

--- 按 ctx 刷新表达式的上下文（this / level / tdmg / tcd）。
--- 必须在每次 pcall 之前调用：短名是按调用点变化的，不能编译期固化。
local function refresh_text_env(ctx)
	local this = ctx and (ctx.ent or ctx.tpl)

	expr_env.this = this
	expr_env.level = (ctx and ctx.level) or 0

	for i = 1, #factor_aliases do
		local a = factor_aliases[i]
		local c = this and this[a.comp]

		expr_env[a.dmg] = c and c.damage_factor
		expr_env[a.cd] = c and c.cooldown_factor
	end
end

--- 用相对误差不超过 1% 的最少小数位显示文案数值。
function U.format_text_number(v)
	if type(v) ~= "number" then
		return v
	end

	if v == math.floor(v) then
		return tostring(v)
	end

	local scaled = math.abs(v)
	local rounded = math.floor(scaled + 0.5)
	local places = 0

	while rounded < scaled * 0.99 or rounded > scaled * 1.01 do
		scaled = scaled * 10
		rounded = math.floor(scaled + 0.5)
		places = places + 1
	end

	local sign = v < 0 and "-" or ""
	local digits = tostring(rounded)

	if places == 0 then
		return sign .. digits
	end

	if places >= #digits then
		return sign .. "0." .. string.rep("0", places - #digits) .. digits
	end

	return sign .. digits:sub(1, -places - 1) .. "." .. digits:sub(-places)
end

--- 求值一个内嵌表达式（或语句块）；失败时返回 nil 并记日志
function U.eval_text_expr(expr, ctx)
	local fn = expr_cache[expr]

	if fn == nil then
		-- 先按单个表达式编译；语法不通过再按语句块编译（语句块自带 return）。
		-- 表达式形式永远优先，两种写法不会互相干扰。
		local chunk, err = loadstring("return (" .. expr .. ")")

		if not chunk then
			chunk, err = loadstring(expr)
		end

		if chunk then
			setfenv(chunk, expr_env)

			fn = chunk
		else
			log.error("文案表达式语法错误: [%s] %s", expr, tostring(err))

			fn = false
		end

		expr_cache[expr] = fn
	end

	if not fn then
		return nil
	end

	refresh_text_env(ctx)

	local ok, v = pcall(fn)

	if not ok then
		log.error("文案表达式求值失败: [%s] %s", expr, tostring(v))

		return nil
	end

	return v
end

function U.format_text_expr(s, ctx)
	local i, f

	if not s then
		return s
	end

	repeat
		i = string.find(s, "%$")

		if i then
			f = string.find(s, "%$", i + 1)

			if f then
				local p = string.sub(s, i + 1, f - 2)
				local v = U.eval_text_expr(p, ctx)

				if not v then
					v = ""
				else
					-- %$ 后面紧跟 % 表示按百分比显示（值 ×100）
					if string.sub(s, f + 1, f + 1) == "%" and type(v) == "number" then
						v = v * 100
					end

					v = U.format_text_number(v)
				end

				s = string.sub(s, 1, i - 2) .. v .. string.sub(s, f + 1)
			end
		end
	until not i or not f

	return s
end

---根据来自哪代拼接字符串
---@param from_kr integer? 代
---@param str string 字符串
---@return string 处理后的字符串
function U.splicing_from_kr(from_kr, str)
	if from_kr and from_kr ~= 1 then
		return string.format("kr%d_%s", from_kr, str)
	end

	return str
end

--- 为游戏全局的实体添加一个插入钩子，只在实体成功插入时调用
---@param store table
---@param id number
---@param func function 回调函数(this, store)
function U.insert_insert_hook(store, id, func)
	store.last_hooks.on_insert[id] = func
end

function U.remove_insert_hook(store, id)
	store.last_hooks.on_insert[id] = nil
end

--- 为游戏全局的实体添加一个删除钩子，只在实体成功删除时调用
---@param store any
---@param id any
---@param func function 回调函数(this, store)
function U.insert_remove_hook(store, id, func)
	store.last_hooks.on_remove[id] = func
end

function U.remove_remove_hook(store, id)
	store.last_hooks.on_remove[id] = nil
end

--- 添加处理塔升级时buff继承的回调函数
---@param entity table 防御塔
---@param func function 回调函数(this, store)
---@param func_key string 函数键值，防止重复添加
function U.insert_tower_upgrade_function(entity, func, func_key)
	if not entity.tower_upgrade_persistent_data.upgrade_functions[func_key] then
		entity.tower_upgrade_persistent_data.upgrade_functions[func_key] = func
	end
end

--- 移除处理塔升级时buff继承的回调函数
---@param entity table 防御塔
---@param func_key string 函数键值
function U.remove_tower_upgrade_function(entity, func_key)
	entity.tower_upgrade_persistent_data.upgrade_functions[func_key] = nil
end

function U.safe_int_string(value)
	return value and string.format("%i", value) or "-"
end

function U.safe_float_string(value)
	return value and string.format("%.2f", value) or "-"
end

--- 是否在矩形区域内
--- @param o table 矩形中心
--- @param half_x number 矩形半宽
--- @param half_y number 矩形半高
--- @param r number 矩形旋转角度（弧度）
--- @param p table 待判断点
--- @return is_inside boolean 是否在矩形区域内
function U.is_inside_square(o, half_x, half_y, r, p)
	local cos_r = cos(r)
	local sin_r = sin(r)
	local dx = p.x - o.x
	local dy = p.y - o.y
	local local_x = dx * cos_r + dy * sin_r
	local local_y = -dx * sin_r + dy * cos_r

	if abs(local_x) <= half_x and abs(local_y) <= half_y then
		return true
	end

	return false
end

-- 每一位（bit）对应的值，F_BITS[i] = 2^(i-1)
local F_BITS = {}

for i = 1, 32 do
	F_BITS[i] = 2 ^ (i - 1)
end

-- 根据每一位的引用计数（净引用数 > 0 则置位）计算最终标志位
local function gain_f(f_counts)
	local new_f = F_NONE

	for i = 1, 32 do
		if f_counts[i] > 0 then
			new_f = bor(new_f, F_BITS[i])
		end
	end

	return new_f
end

--- 对 vis 的 flag_refs/ban_refs 逐位引用计数做增减，并回写最终值
---@param vis table
---@param ref_key string 逐位引用计数数组键名（"flag_refs" / "ban_refs"）
---@param value_key string 目标值键名（"flags" / "bans"）
---@param mask number
---@param delta number 引用数增量（+1 添加 / -1 移除）
local function ref_adjust(vis, ref_key, value_key, mask, delta)
	if mask == 0 then
		return
	end

	local f_counts = vis[ref_key]

	if not f_counts then
		f_counts = {}

		local v = vis[value_key]

		for i = 1, 32 do
			f_counts[i] = band(v, F_BITS[i]) ~= 0 and 1 or 0
		end

		vis[ref_key] = f_counts
	end

	for i = 1, 32 do
		if band(mask, F_BITS[i]) ~= 0 then
			f_counts[i] = f_counts[i] + delta
		end
	end

	vis[value_key] = gain_f(f_counts)
end

--- 为 vis.flags 添加引用计数标志位，并更新 vis.flags
---@param vis table
---@param mask number
function U.flags_add(vis, mask)
	ref_adjust(vis, "flag_refs", "flags", mask, 1)
end

--- 为 vis.flags 移除引用计数标志位，并更新 vis.flags
---@param vis table
---@param mask number
function U.flags_remove(vis, mask)
	ref_adjust(vis, "flag_refs", "flags", mask, -1)
end

--- 为 vis.bans 添加引用计数标志位，并更新 vis.bans
---@param vis table
---@param mask number
function U.bans_add(vis, mask)
	ref_adjust(vis, "ban_refs", "bans", mask, 1)
end

--- 为 vis.bans 移除引用计数标志位，并更新 vis.bans
---@param vis table
---@param mask number
function U.bans_remove(vis, mask)
	ref_adjust(vis, "ban_refs", "bans", mask, -1)
end

function U.find_first_target(entities, origin, min_range, max_range, flags, bans, filter_func)
	flags = flags or 0
	bans = bans or 0

	for _, v in pairs(entities) do
		if not v.pending_removal and v.health and not v.health.dead and v.vis and band(v.vis.flags, bans) == 0 and band(v.vis.bans, flags) == 0 and U.is_inside_ellipse(v.pos, origin, max_range) and (min_range == 0 or not U.is_inside_ellipse(v.pos, origin, min_range)) and (not filter_func or filter_func(v, origin)) then
			return v
		end
	end

	return nil
end

--- 找到实体身上带有 bans 中任意标签的 mod
---@param this table
---@param bans number
---@return table mod列表
function U.find_modifiers_with_flags(this, bans)
	local mods = this._applied_mods
	local result = {}

	if not mods then
		return result
	end

	for i = 1, #mods do
		local m = mods[i]

		if band(m.modifier.vis_flags, bans) ~= 0 then
			result[#result + 1] = m
		end
	end

	return result
end

function U.has_valid_rally_node_nearby(pos)
	return GR:cell_is_only(pos.x, pos.y, bor(TERRAIN_LAND, TERRAIN_ICE)) and P:valid_node_nearby(pos.x, pos.y, nil, NF_RALLY)
end

function U.is_wraith(template_name)
	return GS.wraith[template_name] == true
end

---获取所有塔位模板名
---@return table
function U.get_all_holder()
	return {
		"tower_holder",
		"tower_holder_grass",
		"tower_holder_snow",
		"tower_holder_wasteland",
		"tower_holder_blackburn",
		"tower_holder_desert",
		"tower_holder_jungle",
		"tower_holder_elven_woods",
		"tower_holder_faerie_grove",
		"tower_holder_ancient_metropolis",
		"tower_holder_hulking_rage",
		"tower_holder_bittering_rancor",
		"tower_holder_forgotten_treasures",
		"tower_holder_blocked",
		"tower_holder_blocked_jungle",
		"tower_holder_blocked_underground"
	}
end

function U.find_entity_most_surrounded(entities)
	local sorted_entities = {}

	for _, e1 in ipairs(entities) do
		local distance_between_entities = 0

		for _, e2 in ipairs(entities) do
			if e1.id ~= e2.id and e1.health and not e1.health.dead and e2.health and not e2.health.dead and e1.pos and e2.pos then
				local distance = V.dist2(e1.pos.x, e1.pos.y, e2.pos.x, e2.pos.y)

				distance_between_entities = distance_between_entities + distance
			end
		end

		table.insert(sorted_entities, {
			entity = e1,
			distance = distance_between_entities
		})
	end

	table.sort(sorted_entities, function(e1, e2)
		return e1.distance < e2.distance
	end)

	local out = {}

	for _, e in ipairs(sorted_entities) do
		table.insert(out, e.entity)
	end

	return out[1], out
end

--- 让 modifier 继承 bullet 的伤害钩子和伤害因子
--- @param modifier table modifier 组件
--- @param bullet table bullet 组件
function U.modifier_inherit_bullet(modifier, bullet)
	modifier.damage_hooks = bullet.damage_hooks
	modifier.damage_factor = bullet.damage_factor
end

--- 用于接管对已经在游戏队列中的实体某个 sprite 的 draw_order 修改，遮蔽内部细节
---@param entity table
---@param sprite_id number
---@param draw_order number|nil，为 nil 时重置 draw_order 为原顺序
function U.change_sprite_draw_order(entity, sprite_id, draw_order)
	local sprite = entity.render.sprites[sprite_id]

	sprite.draw_order = draw_order

	if draw_order then
		sprite._draw_order = 100000 * draw_order + entity.id
	else
		sprite._draw_order = 100000 * sprite_id + entity.id
	end
end

--- 对目标施加沉默效果
---@param target table
---@param ts number store.tick_ts
function U.cast_silence(target, ts)
	if not target.silence_cast_count then
		target.silence_cast_count = 1
	else
		target.silence_cast_count = target.silence_cast_count + 1
	end

	if target.silence_cast_count == 1 then
		target.silence_ts = ts
	end

	if target.silence_cast_count > 0 then
		target.enemy.can_do_magic = false
		target.enemy.can_accept_magic = false
	end
end

--- 移除目标的沉默效果
---@param target table
---@param ts number store.tick_ts
function U.remove_silence(target, ts)
	if target then
		target.silence_cast_count = target.silence_cast_count - 1

		if target.enemy then
			if target.health.dead then
				target.enemy.can_do_magic = false
				target.enemy.can_accept_magic = false
			elseif target.silence_cast_count < 1 and not target.enemy.can_do_magic then
				target.enemy.can_do_magic = true
				target.enemy.can_accept_magic = true

				-- 暂不明白为什么这里要保护。。。
				if target.silence_ts then
					local duration = ts - target.silence_ts

					if target.ranged then
						for _, a in ipairs(target.ranged.attacks) do
							a.ts = a.ts + duration
						end
					end

					if target.timed_attacks then
						for _, a in ipairs(target.timed_attacks.list) do
							a.ts = a.ts + duration
						end
					end
				end
			end
		end
	end
end

function U.tower_is_silence_target(target)
	local tw = target.tower

	return tw.can_do_magic and tw.can_be_mod and target.attacks and #target.attacks.list > 1
end

function U.cast_silence_on_tower(target, ts)
	local tw = target.tower

	tw.silence_cast_count = tw.silence_cast_count + 1

	if tw.silence_cast_count == 1 then
		tw.silence_ts = ts
		tw.can_do_magic = false
	end
end

function U.remove_silence_on_tower(target, ts)
	local tw = target.tower

	tw.silence_cast_count = tw.silence_cast_count - 1

	if tw.silence_cast_count < 1 and not tw.can_do_magic then
		tw.can_do_magic = true

		if tw.attacks and tw.silence_ts then
			local duration = ts - tw.silence_ts

			for i = 2, #tw.attacks.list do
				local a = tw.attacks.list[i]

				if a.requires_magic ~= false then
					a.ts = a.ts + duration
				end
			end
		end
	end
end

--- 治疗数字回调（health.lua 初始化时注入具体实现，默认空函数防御）
U.hnum_on_applied_impl = function()
end

--- 治疗目标。负数治疗会被 clamp 到 0.
---@param target table
---@param amount number
---@return number 实际治疗量
function U.heal(target, amount)
	local h = target.health
	local current_hp = h.hp

	if current_hp >= h.hp_max or amount <= 0 then
		return 0
	end

	h.hp = current_hp + amount

	if h.hp > h.hp_max then
		h.hp = h.hp_max
	end

	local healed = h.hp - current_hp

	U.hnum_on_applied_impl(target, healed)

	return healed
end

--- 带有溢出效果的治疗
---@param target any
---@param amount any
---@param overflow_factor number 最多溢出到生命值为最大生命值的多少倍
---@return number 实际治疗量
function U.heal_with_overflow(target, amount, overflow_factor)
	local h = target.health
	local upper_bound = h.hp_max * overflow_factor
	local current_hp = h.hp

	if current_hp >= upper_bound or amount <= 0 then
		return 0
	end

	h.hp = current_hp + amount

	if h.hp > upper_bound then
		h.hp = upper_bound
	end

	local healed = h.hp - current_hp

	U.hnum_on_applied_impl(target, healed)

	return healed
end

---更新实体受伤回调
---@param entity table 实体
local function update_on_damage(entity)
	entity.health.on_damage = function(this, store, damage)
		if #entity.health.on_damages == 0 then
			return true
		end

		local pass = false

		for _, on_damage in pairs(entity.health.on_damages) do
			pass = on_damage(this, store, damage)

			if not pass then
				return false
			end
		end

		return pass
	end
end

--- 插入实体受伤回调
---@param entity table
---@param func function(this, store, damage)
---@return number 回调索引
function U.insert_on_damage(entity, func)
	if not entity.health.on_damages then
		entity.health.on_damages = {}

		if entity.health.on_damage then
			entity.health.on_damages[1] = entity.health.on_damage
		end
	end

	local index = #entity.health.on_damages + 1

	entity.health.on_damages[index] = func

	update_on_damage(entity)

	return index
end

--- 移除实体受伤回调
---@param entity table
---@param index number 回调索引
function U.remove_on_damage(entity, index)
	entity.health.on_damages[index] = nil

	update_on_damage(entity)
end

function U.tower_block_inc(tower_entity)
	local tw = tower_entity.tower

	tw.block_count = tw.block_count + 1

	if tw.block_count > 0 then
		tw.blocked = true
	end
end

function U.tower_block_dec(tower_entity)
	local tw = tower_entity.tower

	tw.block_count = tw.block_count - 1

	if tw.block_count <= 0 then
		tw.blocked = false
	end
end

local function remove_layer(layers, id)
	for i = 1, #layers do
		if layers[i].id == id then
			table.remove(layers, i)
			return true
		end
	end
end

local function apply_shaders(render)
	local layers = render._runtime_shaders
	local shared, scoped = {}, {}
	for _, layer in ipairs(layers) do
		if layer.sid then
			local list = scoped[layer.sid] or {}
			list[#list + 1] = layer
			scoped[layer.sid] = list
		else
			shared[#shared + 1] = layer
		end
	end

	local top = shared[#shared]
	local shader, bindings
	for sid, sprite in ipairs(render.sprites) do
		local base = layers.base[sprite]
		local list = scoped[sid]
		local combined, args
		if list then
			local count = #list
			for _, layer in ipairs(shared) do
				list[#list + 1] = layer
			end
			for i = count, 1, -1 do
				combined, args = SH:compose(list, base, true)
				if combined then
					break
				end
				table.remove(list, i)
			end
		end

		if combined then
			sprite._shader, sprite._shader_layers = combined, args
			sprite.shader_args = args and base and base.args or list[#list].args
		elseif not top then
			sprite._shader = base and base.shader
			sprite.shader_args = base and base.args
			sprite._shader_layers = nil
		elseif base then
			sprite._shader, sprite._shader_layers = SH:compose(shared, base)
			sprite.shader_args = sprite._shader_layers and base.args or top.args
		else
			if not shader then
				shader, bindings = SH:compose(shared)
			end
			sprite._shader, sprite._shader_layers = shader, bindings
			sprite.shader_args = top.args
		end
	end
	if #layers == 0 then
		render._runtime_shaders = nil
	end
end

--- 指定 sid 时只为该精灵叠加效果，无法组合时保留原有效果。
---@param sid integer|nil
function U.entity_insert_shader(entity, shader, shader_args, id, sid)
	local render = entity.render
	local layers = render._runtime_shaders
	if not layers then
		layers = {
			base = {}
		}
		render._runtime_shaders = layers
		for _, sprite in ipairs(render.sprites) do
			local original = sprite._shader or sprite.shader and SH:get(sprite.shader)
			if original then
				layers.base[sprite] = {
					shader = original,
					args = sprite.shader_args
				}
			end
		end
	else
		remove_layer(layers, id)
	end
	layers[#layers + 1] = {
		id = id,
		sid = sid,
		shader = shader,
		args = shader_args
	}
	apply_shaders(render)
end

function U.entity_remove_shader(entity, id)
	local render = entity.render
	local layers = render._runtime_shaders
	if layers and remove_layer(layers, id) then
		apply_shaders(render)
	end
end

--- 只为临时渲染目的的运行时克隆 render，不考虑 render 除 sprites 外的任何属性。
---@param render table
function U.render_clone(render)
	local new_render = {
		sprites = {}
	}

	for i = 1, #render.sprites do
		local sprite = render.sprites[i]

		new_render.sprites[#new_render.sprites + 1] = table.deepclone(sprite)
	end

	return new_render
end

--- 复活士兵
---@param soldier table 士兵实体
function U.soldier_revive(soldier)
	soldier.health.dead = false
	soldier.health.hp = soldier.health.hp_max
	soldier.health_bar.hidden = nil

	if soldier.ui then
		soldier.ui.can_select = true
	end

	if soldier.unit.hide_during_death then
		soldier.unit.hide_during_death = nil
	end

	U.sprites_show(soldier)

	for _, s in ipairs(soldier.render.sprites) do
		if s.alpha then
			s.alpha = 255
		end
	end

	soldier.main_script.runs = 1
	soldier.force_respawn = true
end

--- 判断敌人是否是可沉默的对象
function U.enemy_is_silent_target(e)
	return (e.ranged or e.timed_attacks or e.auras or e.death_spawns) and e.enemy.can_do_magic
end

--- 判断是否有友军需要治疗
---@param soldiers table
---@param center ffi.cdata vector
---@param trigger_hp_factor number
---@param range number
---@return table? 需要治疗的单个士兵实体
function U.is_soldiers_around_need_heal(soldiers, center, trigger_hp_factor, range)
	for _, s in pairs(soldiers) do
		if not s.reinforcement and (not s.health.dead and s.health.hp < trigger_hp_factor * s.health.hp_max) and U.is_inside_ellipse(s.pos, center, range) then
			return s
		end
	end

	return nil
end

-- 我真没招了，写个黑名单算了
local exclude_holder_sprites = table.to_map({"sasquash_frozen_0001"})

--- 设置塔位地形样式
--- @param e table 实体
--- @param terrain_style string 塔位地形样式
function U.set_terrain_style(e, terrain_style)
	e.tower.terrain_style = terrain_style

	local sprite_name = TERRAIN_STYLE_SPRITE_DICT[terrain_style]

	if not sprite_name then
		log.error("not found terrain style's sprite: %s", terrain_style)

		return
	end

	-- 含替换符，说明需要替换原有 sprite name 中的地形样式部分
	if e.render.sprites[1].name and string.find(e.render.sprites[1].name, "%%") then
		e.render.sprites[1].name = TERRAIN_STYLE_SPRITE_DICT[terrain_style]

		return
	end

	-- 对于坏塔位，不修改 sprite
	if e.tower_holder and e.tower_holder.blocked then
		return
	end

	-- 动画纹理不修改 sprite name
	if e.render.sprites[1].animated then
		return
	end

	if e.render.sprites[1].name and exclude_holder_sprites[e.render.sprites[1].name] then
		return
	end

	e.render.sprites[1].name = TERRAIN_STYLE_SPRITE_DICT[terrain_style]
-- DEBUG USE: GUARANTEE THAT terrain_style is not a number!
-- print("set terrain style to " .. terrain_style)
-- print("sprite name is " .. e.render.sprites[1].name)
end

--- 为需要路径特效的实体获取路径特效点列表，依赖于实体的 .attacks.range 属性，且会缓存结果以优化性能
function U.get_path_fx_points(this, fx_radius, void_radius)
	if this.attacks.range == this._fx_point_range and this._fx_point_path_sum == P:active_path_id_sum() and this._fx_points_cache then
		return this._fx_points_cache
	end

	if not fx_radius then
		fx_radius = 70
	end

	if not void_radius then
		void_radius = 30
	end

	this._fx_point_range = this.attacks.range
	this._fx_point_path_sum = P:active_path_id_sum()

	local points = {}
	-- 特效总长
	local scope = this.attacks.range - void_radius
	-- 特效直径
	local fx_d = 2 * fx_radius
	-- 半径方向上 k 个特效
	local k = math.ceil(scope / fx_d * 1.5)
	-- 特效中心步长
	local fx_d_step = fx_d

	if k > 1 then
		fx_d_step = (scope - fx_d) / (k - 1)
	end

	local r_start = void_radius + fx_radius

	-- 起始 fx_point 中心的 x 坐标
	for i = 1, k do
		local r = r_start + (i - 1) * fx_d_step
		-- local theta = fx_d / r
		local theta = fx_radius / r
		-- 总共取这么多点，分内圈外圈
		local n_points = math.ceil(2 * math.pi / theta)

		theta = 2 * math.pi / n_points

		for j = 1, n_points do
			local pos = U.point_on_ellipse_default(this.pos, r, theta * j)

			if GR:cell_is(pos.x, pos.y, TERRAIN_WATER) or P:valid_node_nearby(pos.x, pos.y, 1) and not GR:cell_is(pos.x, pos.y, TERRAIN_CLIFF) then
				local p = {}

				p.pos = pos
				p.terrain = GR:cell_type(pos.x, pos.y)

				table.insert(points, p)
			end
		end
	end

	this._fx_points_cache = points

	return points
end

--- 获取全图范围内，离某个位置最近的可用集结点位置
---@param pos table
---@return table? 可用集结点位置
function U.get_nearest_valid_rally_pos(pos)
	local nodes = P:nearest_nodes(pos.x, pos.y, nil, {1, 2, 3}, NF_RALLY)

	for i = 1, #nodes do
		local node_pos = P:node_pos_ref(nodes[i][1], nodes[i][2], nodes[i][3])

		if U.has_valid_rally_node_nearby(node_pos) then
			return node_pos:clone()
		end
	end
end

--- 运行时切换一个单位的执行脚本
---@param entity table 实体
---@param new_script function 新的执行脚本，函数签名为 function(this, store
---@param on_new_script_return function? 可选参数，在 new_script 结束时调用，函数签名同 new_script
--- @return boolean 是否成功切换
function U.overwrite_main_script(entity, new_script, on_new_script_return)
	-- 只允许出现一个强制执行逻辑
	if entity._main_script_overwritten then
		return false
	end

	entity._main_script_overwritten = true

	local script_wrapper = function(this, store)
		-- 在原协程头插入新的逻辑。当新的逻辑结束时，自然退出，协程继续执行原有逻辑
		new_script(this, store)

		if on_new_script_return then
			on_new_script_return(this, store)
		end

		entity._main_script_overwritten = nil

		entity.main_script.update(this, store)
	end

	entity.main_script.co = coroutine.create(script_wrapper)

	return true
end

--- 运行时修改 health_bar 时请调用本函数，避免修改不生效
---@param health_bar table
---@param y number
function U.change_health_bar_offset_run_time(health_bar, y)
	health_bar.offset.y = y

	for i = 1, #health_bar.frames do
		health_bar.frames[i].offset.y = y
	end
end

--- 运行时修改 health_bar 横向偏移时请调用本函数，避免修改不生效
---@param health_bar table
---@param x number
function U.change_health_bar_offset_x_run_time(health_bar, x)
	health_bar.offset.x = x
	local new_x = health_bar.offset.x
	if health_bar.frames[1] then
		if health_bar.frames[1].bar_width then
			new_x = new_x - health_bar.frames[1].bar_width * 0.5
		end
	end

	for i = 1, #health_bar.frames do
		health_bar.frames[i].offset.x = new_x
	end
end

function U.change_health_bar_z_run_time(health_bar, z)
	health_bar.z = z

	for i = 1, #health_bar.frames do
		health_bar.frames[i].z = z
	end
end

function U.change_health_bar_sort_y_offset_run_time(health_bar, sort_y_offset)
	health_bar.sort_y_offset = sort_y_offset

	for i = 1, #health_bar.frames do
		health_bar.frames[i].sort_y_offset = sort_y_offset
	end
end

--- 用于寻找本路径（spi 为 1 的子路径）上离 pos 最近的两个节点，
--- 并返回 pos 在这两个节点连线上的投影点
---@param pos ffi.cdata
---@param pi number
---@note 当找不到合适的点的时候，返回点本身
---@return ffi.cdata
function U.find_best_road_center_pos(pos, pi)
	local path = P:path(pi, 1)

	if not path or #path == 0 then
		return pos
	end

	-- 先找到离 pos 最近的节点
	local first_ni = 1
	local first_dist2 = math.huge
	for ni = 1, #path do
		local dist2 = path[ni]:dist2(pos)
		if dist2 < first_dist2 then
			first_dist2 = dist2
			first_ni = ni
		end
	end

	-- 第二近的节点必在最近节点的相邻节点中，取其中更近的一个
	local second_ni = first_ni - 1
	local second_dist2 = math.huge
	if second_ni >= 1 and second_ni <= #path then
		second_dist2 = path[second_ni]:dist2(pos)
	end
	local candidate_second_ni = first_ni + 1
	if candidate_second_ni <= #path then
		if path[candidate_second_ni]:dist2(pos) < second_dist2 then
			second_ni = candidate_second_ni
		end
	end

	-- 子路径只有一个节点时，直接返回该节点
	if not path[second_ni] then
		return P:node_pos(pi, 1, first_ni)
	end

	local a = path[first_ni]
	local b = path[second_ni]

	local abx = b.x - a.x
	local aby = b.y - a.y
	local len2 = abx * abx + aby * aby

	-- 两个节点重合，无法确定连线，返回节点本身
	if len2 == 0 then
		return V.v(a.x, a.y)
	end

	-- pos 在这两个节点连线上的投影参数
	local t = ((pos.x - a.x) * abx + (pos.y - a.y) * aby) / len2

	return V.v(a.x + abx * t, a.y + aby * t)
end

function U.tower_ready_to_use_power(power, power_attack, store, tw)
	return (tw.can_do_magic or power_attack.requires_magic == false) and power.level > 0 and (store.tick_ts - power_attack.ts > power_attack.cooldown * tw.cooldown_factor)
end

function U.fts(v)
	return v / FPS
end

function U.tpos(e)
	return e.tower and e.tower.range_offset and V.v(e.pos.x + e.tower.range_offset.x, e.pos.y + e.tower.range_offset.y) or e.pos
end

function U.ready_to_attack(attack, store, factor)
	return store.tick_ts - attack.ts > attack.cooldown * (factor or 1)
end

function U.enemy_ready_to_magic_attack(this, store, attack)
	return this.enemy.can_do_magic and store.tick_ts - attack.ts > attack.cooldown
end

function U.queue_damage(store, damage)
	store.damage_queue[#store.damage_queue + 1] = damage
end

return U
