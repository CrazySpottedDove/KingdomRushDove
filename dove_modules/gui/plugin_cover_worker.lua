require("love.image")
require("love.filesystem")
require("love.data")

local FS = love.filesystem
local job, results = ...

local COVER_CACHE_DIR = "cache/plugin-covers-v1"
local COVER_CACHE_LIMIT = 64 * 1024 * 1024
local COVER_MAX_BODY = 1024 * 1024
local COVER_MAX_HEADER = 1024

local function decode_cover(data, max_size)
	local ok, image = pcall(love.image.newImageData, love.data.newByteData(data))

	if ok and image:getWidth() <= max_size and image:getHeight() <= max_size then
		local w, h = image:getDimensions()
		local scale = math.min(1, 320 / w, 180 / h)

		if scale < 1 then
			local tw, th = math.max(1, math.floor(w * scale)), math.max(1, math.floor(h * scale))
			local thumbnail = love.image.newImageData(tw, th)

			thumbnail:mapPixel(function(x, y)
				local sx = math.max(0, (x + 0.5) * w / tw - 0.5)
				local sy = math.max(0, (y + 0.5) * h / th - 0.5)
				local x0, y0 = math.floor(sx), math.floor(sy)
				local x1, y1 = math.min(w - 1, x0 + 1), math.min(h - 1, y0 + 1)
				local fx, fy = sx - x0, sy - y0
				local a, b, c, d = (1 - fx) * (1 - fy), fx * (1 - fy), (1 - fx) * fy, fx * fy
				local r0, g0, b0, a0 = image:getPixel(x0, y0)
				local r1, g1, b1, a1 = image:getPixel(x1, y0)
				local r2, g2, b2, a2 = image:getPixel(x0, y1)
				local r3, g3, b3, a3 = image:getPixel(x1, y1)

				return r0 * a + r1 * b + r2 * c + r3 * d, g0 * a + g1 * b + g2 * c + g3 * d, b0 * a + b1 * b + b2 * c + b3 * d, a0 * a + a1 * b + a2 * c + a3 * d
			end)
			image:release()

			return thumbnail
		end
		return image
	end
end

local function read_cover_record(filename)
	local path = COVER_CACHE_DIR .. "/" .. filename
	local info = FS.getInfo(path, "file")

	if info and info.size <= COVER_MAX_BODY + 2 * COVER_MAX_HEADER + 80 then
		local record = FS.read(path)

		if record then
			local revision, size, etag, modified, body = record:match("^([0-9a-f]+)\n(%d+)\n([^\r\n]*)\n([^\r\n]*)\n(.+)$")

			if size and #body == tonumber(size) and #body <= COVER_MAX_BODY and #etag <= COVER_MAX_HEADER and #modified <= COVER_MAX_HEADER then
				local image = decode_cover(body, 320)

				if image then
					FS.write(path .. ".use", "1")

					return {
						image = image,
						body = body,
						revision = revision,
						validated_at = info.modtime,
						etag = etag,
						last_modified = modified
					}
				end
			end
		end
	end
end

local function write_cover_record(filename, revision, body, headers)
	local etag = tostring(headers["etag"] or ""):sub(1, COVER_MAX_HEADER):match("^[^\r\n]*$") or ""
	local modified = tostring(headers["last-modified"] or ""):sub(1, COVER_MAX_HEADER):match("^[^\r\n]*$") or ""
	local path = COVER_CACHE_DIR .. "/" .. filename

	if not FS.createDirectory(COVER_CACHE_DIR) or not FS.write(path, table.concat({revision, tostring(#body), etag, modified, body}, "\n")) then
		return
	end

	FS.write(path .. ".use", "1")

	local bytes = 0
	local files = {}

	for _, name in ipairs(FS.getDirectoryItems(COVER_CACHE_DIR)) do
		if #name == #filename and name:match("^[0-9a-f]+%.cover$") then
			local entry_path = COVER_CACHE_DIR .. "/" .. name
			local info = FS.getInfo(entry_path, "file")

			if info then
				bytes = bytes + info.size + 1

				if name ~= filename then
					files[#files + 1] = {
						path = entry_path,
						size = info.size + 1,
						written = info.modtime
					}
				end
			end
		end
	end

	if bytes <= COVER_CACHE_LIMIT then
		return
	end

	for _, file in ipairs(files) do
		local access = FS.getInfo(file.path .. ".use", "file")

		file.used = access and access.modtime or file.written
	end

	table.sort(files, function(a, b)
		return a.used < b.used or a.used == b.used and a.path < b.path
	end)

	for _, file in ipairs(files) do
		if FS.remove(file.path) then
			FS.remove(file.path .. ".use")

			bytes = bytes - file.size

			if bytes <= COVER_CACHE_LIMIT then
				break
			end
		end
	end
end

local result = {}

if job.directory then
	local directory = job.directory
	local image_data

	for _, name in ipairs(FS.getDirectoryItems(directory)) do
		if name:lower():match("^cover%.") then
			local path = directory .. "/" .. name
			local info = FS.getInfo(path, "file")

			if info and info.size <= 8 * 1024 * 1024 then
				local data = FS.read(path)

				if data then
					image_data = decode_cover(data, 4096)
				end

				if image_data then
					break
				end
			end
		end
	end

	result.image = image_data
elseif job.filenames then
	for _, filename in ipairs(job.filenames) do
		local record = read_cover_record(filename)

		if record then
			result = record

			break
		end
	end
elseif job.validated then
	write_cover_record(job.filename, job.revision, job.body, job.headers)
else
	result.image = decode_cover(job.body, 320)

	if result.image then
		write_cover_record(job.filename, job.revision, job.body, job.headers)
	end
end

results:push(result)
