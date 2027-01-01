-- lib/klove/atlas_binary.lua
-- 图集元数据紧凑二进制格式，用于替代 .bin/.abin（Lua 逐字节码），降低存储体积。
-- 加载端见 lib/klove/image_db.lua:preload_atlas_binary；
-- 生成端见 scripts/compile_image_atlas.lua 与 dove_modules/atlas_manager/atlas_util.lua。
--
-- 布局（小端；所有整数无符号）：
--   "KRAB"                 magic (4 bytes)
--   u8                     version (=1)
--   u32                    frame_count
--   u16                    atlas_name_count
--     [u16 len + bytes] * atlas_name_count
--   frame_count 条记录：
--     u16 len + bytes       帧名 (key)
--     u16                   atlas 索引 (1-based)
--     u16 fq1,fq2,fq3,fq4   f_quad
--     u16 aw,ah             a_size
--     u16 t1,t2             trim[1],trim[2]
--     f32                   ref_scale
--     u16 s1,s2             size
--     u16 alias_count
--       [u16 len + bytes] * alias_count   别名帧名

local ffi = require("ffi")

local AB = {}
AB.MAGIC = "KRAB"
AB.VERSION = 1

local fu = ffi.new("union { float f; uint32_t u; }")

local function u16(v)
	v = math.floor((v or 0) + 0.5)
	if v < 0 or v > 65535 then
		error("atlas_binary: u16 out of range: " .. tostring(v))
	end
	return string.char(v % 256, math.floor(v / 256) % 256)
end

local function u32(v)
	v = math.floor((v or 0) + 0.5)
	return string.char(v % 256, math.floor(v / 256) % 256, math.floor(v / 65536) % 256, math.floor(v / 16777216) % 256)
end

local function f32(x)
	fu.f = x or 0
	return u32(fu.u)
end

local function wstr(s)
	s = s or ""
	return u16(#s) .. s
end

--- 打包为二进制字符串
---@param frames table name -> {a_name, size, trim, a_size, f_quad, alias, ref_scale}
---@param force_astc boolean 为 true 时把 a_name 扩展名替换为 .astc（安卓）
function AB.pack(frames, force_astc)
	local function aname(v)
		if force_astc then
			return (v.a_name:gsub("%.[^%.]+$", ".astc"))
		end
		return v.a_name
	end

	local keys = {}
	for k in pairs(frames) do
		keys[#keys + 1] = k
	end
	table.sort(keys)

	local atlas_index, atlas_list = {}, {}
	local function aidx(n)
		local i = atlas_index[n]
		if not i then
			i = #atlas_list + 1
			atlas_list[i] = n
			atlas_index[n] = i
		end
		return i
	end
	for _, k in ipairs(keys) do
		aidx(aname(frames[k]))
	end

	local parts = {AB.MAGIC, string.char(AB.VERSION), u32(#keys), u16(#atlas_list)}
	for i = 1, #atlas_list do
		parts[#parts + 1] = wstr(atlas_list[i])
	end
	for _, k in ipairs(keys) do
		local v = frames[k]
		local q = v.f_quad or {}
		local a = v.a_size or {}
		local t = v.trim or {}
		local s = v.size or {}
		parts[#parts + 1] = wstr(k)
		parts[#parts + 1] = u16(atlas_index[aname(v)])
		parts[#parts + 1] = u16(q[1] or 0) .. u16(q[2] or 0) .. u16(q[3] or 0) .. u16(q[4] or 0)
		parts[#parts + 1] = u16(a[1] or 0) .. u16(a[2] or 0)
		parts[#parts + 1] = u16(t[1] or 0) .. u16(t[2] or 0)
		parts[#parts + 1] = f32(v.ref_scale or 1)
		parts[#parts + 1] = u16(s[1] or 0) .. u16(s[2] or 0)
		local al = v.alias
		if type(al) == "table" and #al > 0 then
			parts[#parts + 1] = u16(#al)
			for i = 1, #al do
				parts[#parts + 1] = wstr(al[i])
			end
		else
			parts[#parts + 1] = u16(0)
		end
	end
	return table.concat(parts)
end

local record = ffi.typeof([[
	struct __attribute__((packed)) {
		uint16_t page, x, y, w, h, aw, ah, tx, ty;
		float scale;
		uint16_t sw, sh, aliases;
	}
]])
local record_ptr = ffi.typeof("const $ *", record)
local record_size = ffi.sizeof(record)

--- 按文件顺序解析图集，页与帧的回调分别返回供帧与别名使用的标识。
function AB.read(data, page, frame, alias)
	if type(data) ~= "string" or #data < 11 or data:sub(1, 4) ~= AB.MAGIC then
		return nil, "bad magic"
	end
	if data:byte(5) ~= AB.VERSION then
		return nil, "unsupported version " .. data:byte(5)
	end

	local a, b, c, d, lo, hi = data:byte(6, 11)
	local count = a + b * 256 + c * 65536 + d * 16777216
	local bytes = ffi.cast("const uint8_t *", data)
	local page_count = lo + hi * 256
	local pos = 11
	local function skip_names(n)
		for i = 1, n do
			if pos + 2 > #data then
				return false
			end
			pos = pos + 2 + bytes[pos] + bytes[pos + 1] * 256
		end
		return pos <= #data
	end

	if not skip_names(page_count) then
		return nil, "truncated page name"
	end
	for i = 1, count do
		if not skip_names(1) or pos + record_size > #data then
			return nil, "truncated frame"
		end
		local r = ffi.cast(record_ptr, bytes + pos)
		if r.page == 0 or r.page > page_count then
			return nil, "invalid page index"
		end
		pos = pos + record_size
		if not skip_names(r.aliases) then
			return nil, "truncated alias"
		end
	end

	pos = 11
	local function read_name()
		local size = bytes[pos] + bytes[pos + 1] * 256
		pos = pos + 2 + size
		return data:sub(pos - size + 1, pos)
	end

	local pages = {}
	for i = 1, page_count do
		pages[i] = page(read_name())
	end
	for i = 1, count do
		local key = read_name()
		local r = ffi.cast(record_ptr, bytes + pos)
		pos = pos + record_size
		local aliases = r.aliases
		local id = frame(key, pages[r.page], r.x, r.y, r.w, r.h, r.aw, r.ah, r.tx, r.ty, r.scale, r.sw, r.sh)
		for j = 1, aliases do
			alias(id, read_name())
		end
	end
	return count
end

--- 解析二进制字符串，返回与旧字节码一致的 info 结构 {keys, values, count}
function AB.unpack(data)
	local keys, values = {}, {}
	local count, err = AB.read(data, function(name)
		return name
	end, function(key, atlas, x, y, w, h, aw, ah, tx, ty, ref, sw, sh)
		local v = {atlas, {x, y, w, h, aw, ah}, {tx, ty}, ref, {sw, sh}}
		keys[#keys + 1] = key
		values[#values + 1] = v
		return v
	end, function(v, name)
		local aliases = v[6] or {}
		aliases[#aliases + 1] = name
		v[6] = aliases
	end)
	if not count then
		return nil, err
	end
	return {
		keys = keys,
		values = values,
		count = count
	}
end

--- 判断一段数据是否为图集二进制格式
function AB.is_binary(data)
	return type(data) == "string" and data:sub(1, 4) == AB.MAGIC
end

return AB
