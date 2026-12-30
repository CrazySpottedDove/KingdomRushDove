-- chunkname: @./lib/klua/table.lua
local new_table = package.preload["table.new"] and require("table.new") or function()
	return {}
end

local nkeys = table.nkeys or function(t)
	local count = 0

	for _ in pairs(t) do
		count = count + 1
	end

	return count
end

if not table.keys then
	function table.keys(t)
		local kk = {}
		local count = 0

		for k in pairs(t) do
			count = count + 1
			kk[count] = k
		end

		return kk
	end
end

function table.keyforobject(t, o)
	local key

	for k, v in pairs(t) do
		if o == v then
			key = k

			break
		end
	end

	return key
end

function table.contains(t, o)
	return table.keyforobject(t, o) ~= nil
end

function table.isarray(t)
	return nkeys(t) == #t
end

--- 检查数组中是否存在某个元素
---@param t table
---@param o any
function table.arraycontains(t, o)
	for i = 1, #t do
		if t[i] == o then
			return true
		end
	end
	return false
end

--- 保证数组中存在某个元素。若不存在，追加到最后
---@param t table
---@param o any
function table.arrayensure(t, o)
	for i = 1, #t do
		if t[i] == o then
			return
		end
	end
	t[#t + 1] = o
end

--- 确保数组中某个元素的前面一位为某个元素。若不存在，则插入
---@param t table
---@param o any
---@param v any
function table.arrayensure_before(t, o, v)
	for i = 1, #t do
		if t[i] == o then
			return
		end
	end
	for i = 1, #t do
		if t[i] == v then
			table.insert(t, i, o)
			return
		end
	end
end

--- 确保数组中某个元素的后面一位为某个元素。若不存在，则插入
---@param t table
---@param o any
---@param v any
function table.arrayensure_after(t, o, v)
	for i = 1, #t do
		if t[i] == o then
			return
		end
	end
	for i = 1, #t do
		if t[i] == v then
			table.insert(t, i + 1, o)
			return
		end
	end
end

function table.indexforobject(t, o)
	local index
	for i = 1, #t do
		if o == t[i] then
			index = i
			break
		end
	end
	return index
end

if not table.clone then
	function table.clone(t)
		local t2 = {}

		for k, v in pairs(t) do
			t2[k] = v
		end

		return t2
	end
end

if not table.deepclone then
	function table.deepclone(t)
		if type(t) == "table" then
			local out = {}

			for k, v in pairs(t) do
				out[k] = table.deepclone(v)
			end

			return out
		elseif type(t) == "cdata" and t.clone then
			return t:clone()
		else
			return t
		end
	end
end

---比较两个无环表中的键和值。
---@param a table
---@param b table
---@return boolean
function table.deepequal(a, b)
	for k, v in pairs(a) do
		local other = b[k]

		if type(v) == "table" and type(other) == "table" then
			if not table.deepequal(v, other) then
				return false
			end
		elseif v ~= other then
			return false
		end
	end

	for k in pairs(b) do
		if a[k] == nil then
			return false
		end
	end

	return true
end

function table.merge(t1, t2, new)
	local m = new and table.clone(t1) or t1

	for k, v in pairs(t2) do
		m[k] = v
	end

	return m
end

function table.deepmerge(t1, t2, new)
	local m = new and table.deepclone(t1) or t1

	for k, v in pairs(t2) do
		v = new and table.deepclone(v) or v

		if type(v) == "table" and m[k] and type(m[k]) == "table" then
			table.deepmerge(m[k], v)
		else
			m[k] = v
		end
	end

	return m
end

function table.append(t1, t2, new)
	local m = new and table.clone(t1) or t1

	for i, v in ipairs(t2) do
		table.insert(m, v)
	end

	return m
end

function table.reverse(t1, deep)
	local l_t1 = #t1
	local t2 = new_table(l_t1, 0)

	for i = 1, l_t1 do
		local e_t1 = t1[l_t1 - i + 1]

		t2[i] = deep and table.deepclone(e_t1) or e_t1
	end

	return t2
end

function table.count(t, filter)
	if not filter then
		return nkeys(t)
	end

	local ct = 0
	for k, v in pairs(t) do
		if filter(k, v) then
			ct = ct + 1
		end
	end

	return ct
end

function table.find(t, filter)
	if type(filter) == "function" then
		for k, v in pairs(t) do
			if filter(k, v) then
				return k
			end
		end
	else
		for k, v in pairs(t) do
			if filter == v then
				return k
			end
		end
	end

	return nil
end

function table.filter(t, filter)
	local t2 = {}

	for k, v in pairs(t) do
		if filter(k, v) then
			t2[#t2 + 1] = v
		end
	end

	return t2
end

function table.map(t, m)
	local t2 = {}

	for k, v in pairs(t) do
		local ra, rb = m(k, v)

		if rb ~= nil then
			t2[ra] = rb
		else
			t2[#t2 + 1] = ra
		end
	end

	return t2
end

function table.reduce(t, fn)
	local s = 0

	for _, v in pairs(t) do
		s = fn(v, s)
	end

	return s
end

function table.maxv(t)
	local max, max_k

	for k, v in pairs(t) do
		if max == nil or max < v then
			max = v
			max_k = k
		end
	end

	return max_k, max
end

function table.minv(t)
	local min, min_k

	for k, v in pairs(t) do
		if min == nil or v < min then
			min = v
			min_k = k
		end
	end

	return min_k, min
end

--- 返回 t 在 i1 到 i2 范围的子表（新建立）
---@param t any
---@param i1 any
---@param i2 any
function table.slice(t, i1, i2)
	local n = #t

	i1 = i1 or 1
	i2 = i2 or n

	if i2 < 0 then
		i2 = n + i2 + 1
	elseif n < i2 then
		i2 = n
	end

	if i1 < 1 or n < i1 or i2 < i1 then
		return {}
	end

	local out = new_table(i2 - i1 + 1, 0)
	local k = 1

	for i = i1, i2 do
		out[k] = t[i]
		k = k + 1
	end

	return out
end

function table.removeobject(t, o)
	local k = table.keyforobject(t, o)

	if k ~= nil then
		table.remove(t, k)
	end
end

function table.random(t)
	if not t or #t < 1 then
		return nil
	else
		local idx = math.random(1, #t)

		return t[idx], idx
	end
end

function table.random_order(t)
	if not t then
		return nil
	end

	local tt = table.clone(t)
	local o = {}

	for i = 1, #t do
		local ri = math.random(1, #tt)

		table.insert(o, table.remove(tt, ri))
	end

	return o
end

function table.safe_index(t, index)
	local size = #t

	if not t or size < 1 then
		return nil
	else
		local idx = math.min(index, size)

		return t[idx], idx
	end
end

function table.tail(t)
	return t[#t]
end

--- 把表收集成新数组
if not table.collect then
	function table.collect(t)
		local out = {}
		for _, v in pairs(t) do
			out[#out + 1] = v
		end
		return out
	end
end

--- 把数组收集成哈希表
function table.to_map(t)
	local m = {}

	for _, v in pairs(t) do
		m[v] = true
	end

	return m
end

--- 在数组中找到满足条件的最佳元素。
--- @param t table 数组。保证长度 > 0。
--- @param rule function(v) 返回一个数值，数值越大表示越好。
function table.find_best(t, rule)
	local best_candidate = t[1]
	local best_score = rule(best_candidate)
	for i = 2, #t do
		local candidate = t[i]

		local score = rule(candidate)
		if score > best_score then
			best_candidate = candidate
			best_score = score
		end
	end

	return best_candidate
end
