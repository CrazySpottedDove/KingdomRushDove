local FS = love.filesystem
local bit = require("bit")
local bxor, band, rshift = bit.bxor, bit.band, bit.rshift

local zip = {}

local function le_u16(s, i)
	local b1, b2 = s:byte(i, i + 1)
	if not b1 or not b2 then
		return nil
	end
	return b1 + b2 * 256
end

local function le_u32(s, i)
	local b1, b2, b3, b4 = s:byte(i, i + 3)
	if not b1 or not b2 or not b3 or not b4 then
		return nil
	end
	return b1 + b2 * 256 + b3 * 65536 + b4 * 16777216
end

local function encode_u16(n)
	n = n % 65536
	return string.char(band(n, 0xFF), band(rshift(n, 8), 0xFF))
end

local function encode_u32(n)
	n = n % 4294967296
	return string.char(band(n, 0xFF), band(rshift(n, 8), 0xFF), band(rshift(n, 16), 0xFF), band(rshift(n, 24), 0xFF))
end

local function sanitize_zip_path(path)
	local name = path:gsub("\\", "/"):gsub("^%./", "")
	if name:find("^/") or name:find("[:%c]") or name:find("//", 1, true) then
		return nil
	end
	local depth = 0
	for part in name:gmatch("[^/]+") do
		depth = depth + 1
		if depth > 128 or part:find("[. ]$") then
			return nil
		end
	end
	return name
end

local function find_eocd(zip_data)
	local sig = string.char(0x50, 0x4b, 0x05, 0x06)
	local start = math.max(1, #zip_data - 65557)
	for i = #zip_data - 21, start, -1 do
		if zip_data:sub(i, i + 3) == sig and i + 21 + le_u16(zip_data, i + 20) == #zip_data then
			return i
		end
	end
	return nil
end

local crc32_table
local function ensure_crc32_table()
	if crc32_table then
		return
	end
	crc32_table = {}
	for i = 0, 255 do
		local crc = i
		for _ = 1, 8 do
			if band(crc, 1) == 1 then
				crc = bxor(0xEDB88320, rshift(crc, 1))
			else
				crc = rshift(crc, 1)
			end
		end
		crc32_table[i + 1] = crc
	end
end

local CRC_PROGRESS_STEP = 1024 * 1024

local function crc32(data, on_progress)
	ensure_crc32_table()
	local crc = 0xFFFFFFFF
	local len = #data
	local next_progress = CRC_PROGRESS_STEP
	for i = 1, len do
		local byte = data:byte(i)
		crc = bxor(rshift(crc, 8), crc32_table[band(bxor(crc, byte), 0xFF) + 1])
		if on_progress and i >= next_progress then
			if on_progress(i, len) == false then
				return nil
			end
			next_progress = i + CRC_PROGRESS_STEP
		end
	end
	return bxor(crc, 0xFFFFFFFF)
end

---从可随机读取的 ZIP 解压，每次只加载一个文件。
---@param size number
---@param read_at function
---@param output_dir string
---@param opts table
---@return boolean, string|nil, string|nil
function zip.unzip_reader(size, read_at, output_dir, opts)
	if size < 22 then
		return false, "zip 缺少 EOCD 结构"
	end
	local tail_size = math.min(65557, size)
	local tail = read_at(size - tail_size, tail_size)
	local eocd_pos = tail and find_eocd(tail)
	if not eocd_pos then
		return false, "zip 缺少 EOCD 结构"
	end
	local cd_count = le_u16(tail, eocd_pos + 10)
	local cd_size = le_u32(tail, eocd_pos + 12)
	local cd_offset = le_u32(tail, eocd_pos + 16)
	if le_u32(tail, eocd_pos + 4) ~= 0 or le_u16(tail, eocd_pos + 8) ~= cd_count or cd_offset + cd_size ~= size - tail_size + eocd_pos - 1 then
		return false, "zip EOCD 字段非法"
	end
	local cd = read_at(cd_offset, cd_size)
	if not cd or #cd ~= cd_size then
		return false, "zip 中央目录读取失败"
	end
	local pos = 1
	local seen = {}
	for index = 1, cd_count do
		if opts.on_progress and opts.on_progress(index - 1, cd_count) == false then
			return false, "cancelled"
		end
		if pos + 45 > cd_size or cd:sub(pos, pos + 3) ~= "PK\1\2" then
			return false, "zip 中央目录头非法"
		end
		if band(le_u16(cd, pos + 8), 1) ~= 0 then
			return false, "zip 不支持加密文件"
		end
		local method = le_u16(cd, pos + 10)
		local checksum = le_u32(cd, pos + 16)
		local comp_size = le_u32(cd, pos + 20)
		local uncomp_size = le_u32(cd, pos + 24)
		local name_len = le_u16(cd, pos + 28)
		local extra_len = le_u16(cd, pos + 30)
		local comment_len = le_u16(cd, pos + 32)
		local local_offset = le_u32(cd, pos + 42)
		local name_start = pos + 46
		local name = cd:sub(name_start, name_start + name_len - 1)
		local safe_name = sanitize_zip_path(name)
		pos = name_start + name_len + extra_len + comment_len
		if pos > cd_size + 1 or name_len == 0 or not safe_name then
			return false, "zip 文件路径非法"
		end
		if safe_name ~= "" and not safe_name:match("/$") then
			local key = opts.ignore_case and safe_name:lower() or safe_name
			if seen[key] then
				return false, "zip 文件重复: " .. safe_name
			end
			seen[key] = true
			local header = read_at(local_offset, 30)
			if not header or #header ~= 30 or header:sub(1, 4) ~= "PK\3\4" or band(le_u16(header, 7), 1) ~= 0 or le_u16(header, 9) ~= method then
				return false, "zip 本地头非法"
			end
			local local_name_len = le_u16(header, 27)
			local data_start = local_offset + 30 + local_name_len + le_u16(header, 29)
			if data_start + comp_size > cd_offset or local_name_len ~= name_len or read_at(local_offset + 30, name_len) ~= name then
				return false, "zip 本地头字段非法"
			end
			local comp_data = comp_size == 0 and "" or read_at(data_start, comp_size)
			if not comp_data or #comp_data ~= comp_size then
				return false, "zip 文件读取失败: " .. safe_name
			end
			local out_data
			if method == 0 then
				out_data = comp_data
			elseif method == 8 then
				local ok, decompressed = pcall(love.data.decompress, "string", "deflate", comp_data)
				if not ok then
					return false, "zip 解压失败: " .. tostring(decompressed)
				end
				out_data = decompressed
			else
				return false, "zip 不支持的压缩方式: " .. tostring(method)
			end
			if #out_data ~= uncomp_size then
				return false, "zip 文件大小校验失败: " .. safe_name
			end
			local crc = crc32(out_data, opts.on_progress and function(done, total)
				return opts.on_progress(index - 1 + done / total, cd_count)
			end)
			if not crc then
				return false, "cancelled"
			end
			if crc ~= bit.tobit(checksum) then
				return false, "zip 文件校验失败: " .. safe_name
			end

			local out_path = output_dir .. "/" .. safe_name
			local dir = out_path:match("^(.*)/")
			if not (FS.getInfo(dir, "directory") or FS.createDirectory(dir)) or not FS.write(out_path, out_data) then
				return false, "写入失败: " .. out_path, "write"
			end
		end
	end
	if pos ~= cd_size + 1 then
		return false, "zip 中央目录长度非法"
	end
	return true, nil
end

function zip.unzip_to_dir(zip_data, output_dir, opts)
	return zip.unzip_reader(#zip_data, function(offset, length)
		return zip_data:sub(offset + 1, offset + length)
	end, output_dir, opts or {})
end

function zip.create_from_dir(source_dir, opts)
	opts = opts or {}
	local exclude = opts.exclude or {}
	local on_progress = opts.on_progress

	local function step(done, total, phase, name)
		if not on_progress then
			return true
		end
		return on_progress(done, total, phase, name)
	end

	local file_names = {}
	local function collect(dir, prefix)
		prefix = prefix or ""
		local items = FS.getDirectoryItems(dir) or {}
		for _, name in ipairs(items) do
			local full_path = dir .. "/" .. name
			local info = FS.getInfo(full_path)
			if info then
				if info.type == "directory" then
					collect(full_path, prefix .. name .. "/")
				elseif info.type == "file" then
					local excluded = false
					for _, pat in ipairs(exclude) do
						if name:match(pat) then
							excluded = true
							break
						end
					end
					if not excluded and (not opts.include or opts.include(prefix .. name)) then
						file_names[#file_names + 1] = prefix .. name
					end
				end
			end
		end
	end
	collect(source_dir, "")

	local total_files = #file_names
	if total_files == 0 then
		return nil, "没有找到可打包的文件"
	end

	local local_headers = {}
	local central_entries = {}
	local offset = 0
	local num_files = 0

	for idx, name in ipairs(file_names) do
		if step(idx, total_files, "read", name) == false then
			return nil, "cancelled"
		end
		local data = FS.read(source_dir .. "/" .. name)
		if data then
			local file_crc = crc32(data, function(done, total)
				return step(idx, total_files, "crc", name)
			end)
			if not file_crc then
				return nil, "cancelled"
			end

			local name_bytes = name
			local name_len = #name_bytes
			local uncomp_size = #data

			if step(idx, total_files, "compress", name) == false then
				return nil, "cancelled"
			end
			local ok, comp_data = pcall(love.data.compress, "string", "deflate", data, 9)
			if not ok then
				return nil, "文件压缩失败: " .. name
			end
			local comp_size = #comp_data

			local lh = string.char(0x50, 0x4b, 0x03, 0x04)
			lh = lh .. string.char(20, 0)
			lh = lh .. string.char(0, 0)
			lh = lh .. string.char(8, 0)
			lh = lh .. string.char(0, 0)
			lh = lh .. string.char(0, 0)
			lh = lh .. encode_u32(file_crc)
			lh = lh .. encode_u32(comp_size)
			lh = lh .. encode_u32(uncomp_size)
			lh = lh .. encode_u16(name_len)
			lh = lh .. encode_u16(0)
			lh = lh .. name_bytes
			local_headers[#local_headers + 1] = lh
			local_headers[#local_headers + 1] = comp_data

			local ce = string.char(0x50, 0x4b, 0x01, 0x02)
			ce = ce .. string.char(20, 0)
			ce = ce .. string.char(20, 0)
			ce = ce .. string.char(0, 0)
			ce = ce .. string.char(8, 0)
			ce = ce .. string.char(0, 0)
			ce = ce .. string.char(0, 0)
			ce = ce .. encode_u32(file_crc)
			ce = ce .. encode_u32(comp_size)
			ce = ce .. encode_u32(uncomp_size)
			ce = ce .. encode_u16(name_len)
			ce = ce .. encode_u16(0)
			ce = ce .. encode_u16(0)
			ce = ce .. encode_u16(0)
			ce = ce .. encode_u16(0)
			ce = ce .. encode_u32(0)
			ce = ce .. encode_u32(offset)
			ce = ce .. name_bytes
			central_entries[#central_entries + 1] = ce

			offset = offset + #lh + comp_size
			num_files = num_files + 1
			data = nil
		end
	end

	local zip_data = table.concat(local_headers)

	local cd = table.concat(central_entries)
	local cd_offset = #zip_data
	local cd_size = #cd
	zip_data = zip_data .. cd

	local eocd = string.char(0x50, 0x4b, 0x05, 0x06)
	eocd = eocd .. encode_u16(0)
	eocd = eocd .. encode_u16(0)
	eocd = eocd .. encode_u16(num_files)
	eocd = eocd .. encode_u16(num_files)
	eocd = eocd .. encode_u32(cd_size)
	eocd = eocd .. encode_u32(cd_offset)
	eocd = eocd .. encode_u16(0)
	zip_data = zip_data .. eocd

	return zip_data
end

return zip
