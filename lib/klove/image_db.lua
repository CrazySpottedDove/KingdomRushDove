-- chunkname: @./lib/klove/image_db.lua
local log = require("lib.klua.log"):new("image_db")
local gc = require("gc")
local G = love.graphics
local FS = love.filesystem
local perf = require("dove_modules.perf.perf")
local function is_file(path)
	local info = love.filesystem.getInfo(path)

	return info and info.type == "file"
end

require("lib.klua.table")
require("lib.klua.dump")
local atlas_binary = require("lib.klove.atlas_binary")
local ffi = require("ffi")
local bit = require("bit")

local extension_name = IS_ANDROID and ".abin" or ".bin"

local image_db = {}
-- 缓存纹理，这些纹理只要进局内肯定会需要加载，就不重复加载卸载了
image_db.persistent_textures = table.to_map({
	-- game
	"go_decals",
	"go_enemies_common",
	"go_editor",
	"go_towers_ray",
	"go_towers_elven_stargazers",
	"go_towers_group1",
	"go_towers_group2",
	"go_towers_group3",
	"go_towers_group4",
	"go_towers_group5",
	"go_towers_group6",
	"go_towers_group7",
	"go_towers_group8",
	"go_towers_group9",
	"go_towers_group10",
	"go_towers_group11",
	"go_towers_group12",
	"go_towers_group13",
	"go_towers_group14",
	"go_towers_group15",
	"go_towers_group16",
	"go_towers_group17",
	"go_towers_group18",
	"go_towers_group19",
	"go_towers_group20",
	"go_towers_group21",
	"go_towers_group22",
	"go_towers_group23",
	"go_towers_group24",
	"go_towers_group25",
	"go_towers_alchemist",
	"go_towers_catapult",
	"go_towers_archers",
	"go_towers_wizard",
	"go_towers_knights",
	"go_towers_wildcat",
	"go_towers_culverine",
	"go_towers_ranger",
	"go_towers_crossbows",
	"go_towers_sunray_master",
	"go_towers_light_priestess",
	"go_towers_miners",
	"go_towers_tree",
	"go_towers_forger",
	"go_towers_sentry",
	"go_towers_owl",
	"go_stage128",
	"tower_holders",
	"gui_notifications",
	"gui_notifications_bg"
})
-- 已加载的图片名称（无拓展名），为 map<string, {userdata(Image), number(width), number(height)}>
image_db.db_images = {}
image_db.frame_revision = 0
-- 已加载的图集帧信息，map<frame_name, frame_id>。
-- 插件不要直接写这个表，请使用 add_frame / add_frame_table / add_image / queue_load_image。
image_db.db_atlas = {}
-- 图像组引用计数，map<group_id, number>
image_db.atlas_uses = {}
-- 原始图像文件引用计数，map<atlas_id, number>。不同图集可能引用同一张图片，释放时需确保没有其他图集在使用。
image_db.image_uses = {}
image_db.load_queue = {}
image_db.unload_queue = {}
image_db.progress = 0
image_db.missing_images = {}
image_db.missing_sprites = {}
image_db._queue_image_info = {}

-- by dove
image_db.supportedformats = love.graphics.getTextureFormats({
	canvas = false,
	readable = true
})

-- 帧数据使用紧凑 FFI 数组存储；atlas/group 使用数字 id，需要字符串时通过注册表还原。
-- 结构体字段读取在 LuaJIT 中会直接转成 Lua number；trim/size 为 0-based C 数组。
ffi.cdef[[
typedef struct {
	float ref_scale;
	uint32_t atlas_id;
	uint32_t group_id;
	uint32_t id;
	uint32_t generation;
	uint16_t trim[2];
	uint16_t size[2];
} FrameData;
]]

-- 帧数据按固定大小块分配，避免一次性预分配固定容量后溢出。
-- 块一旦创建就不会移动，因此 s.ss / animation link 持有的 cdata 引用始终有效。
-- 约定：所有 frame id 必须由调用方保证有效；接口本身不做运行期校验。
local BLOCK_SHIFT = 12
local BLOCK_SIZE = bit.lshift(1, BLOCK_SHIFT)
local BLOCK_MASK = BLOCK_SIZE - 1
-- local MAX_FRAME_ID = 0x7FFFFFFF
local atlas_ids = {}
local atlas_names = {}
local group_ids = {}
local group_names = {}
local next_atlas_id = 0
local next_group_id = 0

local function intern_atlas(name)
	local id = atlas_ids[name]
	if id then
		return id
	end
	next_atlas_id = next_atlas_id + 1
	id = next_atlas_id
	atlas_ids[name] = id
	atlas_names[id] = name
	return id
end

local function intern_group(name)
	local id = group_ids[name]
	if id then
		return id
	end
	next_group_id = next_group_id + 1
	id = next_group_id
	group_ids[name] = id
	group_names[id] = name
	return id
end

local quads = {}
local free_frame_ids = {}
local frame_blocks = {}
local next_frame_slot = 0

local function get_frame(id)
	local slot = id - 1
	return frame_blocks[bit.rshift(slot, BLOCK_SHIFT) + 1][bit.band(slot, BLOCK_MASK)]
end

local function alloc_frame_id()
	local n = #free_frame_ids
	if n > 0 then
		local id = free_frame_ids[n]
		free_frame_ids[n] = nil
		return id
	end
	-- if next_frame_slot >= MAX_FRAME_ID then
	-- 	local msg = string.format("image_db frame id exhausted (max=%d). This usually means a plugin is leaking frames.\n%s", MAX_FRAME_ID, debug.traceback())
	-- 	log.error(msg)
	-- 	error(msg)
	-- end
	local block_index = bit.rshift(next_frame_slot, BLOCK_SHIFT) + 1
	if not frame_blocks[block_index] then
		frame_blocks[block_index] = ffi.new("FrameData[?]", BLOCK_SIZE)
	end
	next_frame_slot = next_frame_slot + 1
	return next_frame_slot
end

ffi.metatype("FrameData", {
	__index = function(self, k)
		if k == "atlas" then
			return atlas_names[self.atlas_id]
		elseif k == "group" then
			return group_names[self.group_id]
		elseif k == "quad" then
			return quads[self.id]
		end
	end
})

local function fill_frame(id, atlas_id, group_id, ref_scale, tx, ty, w, h, quad)
	local f = get_frame(id)
	f.ref_scale = ref_scale or 1
	f.atlas_id = atlas_id
	f.group_id = group_id
	f.id = id
	f.generation = f.generation + 1
	f.trim[0] = tx or 0
	f.trim[1] = ty or 0
	f.size[0] = w or 0
	f.size[1] = h or 0
	quads[id] = quad
end

local function store_image(self, name, image, w, h)
	local previous = self.db_images[name]
	if previous and previous[1] and previous[1] ~= image then
		self.frame_revision = self.frame_revision + 1
	end
	self.db_images[name] = {image, w, h}
end

local function free_frame_id(id)
	image_db.frame_revision = image_db.frame_revision + 1
	local f = get_frame(id)
	f.ref_scale = 1
	f.atlas_id = 0
	f.group_id = 0
	f.id = 0
	f.trim[0] = 0
	f.trim[1] = 0
	f.size[0] = 0
	f.size[1] = 0
	quads[id] = nil
	free_frame_ids[#free_frame_ids + 1] = id
end

image_db.frame_blocks = frame_blocks
image_db.quads = quads
image_db.atlas_ids = atlas_ids
image_db.atlas_names = atlas_names
image_db.group_ids = group_ids
image_db.group_names = group_names

local function name_scale(name, scale)
	return string.format("%s-%.6f", name, scale)
end

local function remove_extension_fast(filename)
	return filename:match("(.+)%.[^.]*$") or filename
end

---只加载 .lua 源码图集的帧信息，不加载纹理
---@param ref_scale number 渲染缩放比例
---@param path string 图集所在目录
---@param name string 图集名称
---@return table|nil 待加载图片名集合；已加载或其他错误时返回 nil
local function preload_atlas_lua(self, ref_scale, path, name)
	ref_scale = ref_scale or 1
	local name_scale = string.format("%s-%.6f", name, ref_scale)
	local group_id = intern_group(name_scale)

	if self.atlas_uses[group_id] then
		self.atlas_uses[group_id] = self.atlas_uses[group_id] + 1

		return
	end

	local group_file = path .. "/" .. name .. ".lua"
	local chunk, err = FS.load(group_file)
	if not chunk then
		log.error("Failed to load atlas data: %s (%s)", group_file, err)
		return
	end

	local frames = chunk()
	self.atlas_uses[group_id] = 1
	self.progress = 0
	local image_names = {}
	local pages = {}

	for k, v in pairs(frames) do
		local filename = v.a_name
		local atlas_id = pages[filename]
		if not atlas_id then
			local atlas_name = remove_extension_fast(filename)
			local resolved = filename
			if IS_ANDROID and (filename:match("%.dds$") or filename:match("%.png$")) then
				if is_file(path .. "/" .. atlas_name .. ".astc") then
					resolved = atlas_name .. ".astc"
				elseif filename:match("%.dds$") and is_file(path .. "/" .. atlas_name .. ".png") then
					resolved = atlas_name .. ".png"
				end
			end
			image_names[resolved] = true
			atlas_id = intern_atlas(atlas_name)
			pages[filename] = atlas_id
		end
		self.image_uses[atlas_id] = (self.image_uses[atlas_id] or 0) + 1

		local id = alloc_frame_id()
		fill_frame(id, atlas_id, group_id, ref_scale * (v.ref_scale or 1), v.trim[1], v.trim[2], v.size[1], v.size[2], G.newQuad(v.f_quad[1], v.f_quad[2], v.f_quad[3], v.f_quad[4], v.a_size[1], v.a_size[2]))
		self.db_atlas[k] = id

		-- alias 只有指针
		if v.alias then
			for i = 1, #v.alias do
				self.db_atlas[v.alias[i]] = id
			end
		end
	end

	return image_names
end

---只加载 .bin/.abin 图集的帧信息，不加载纹理
---@param ref_scale number 渲染缩放比例
---@param path string 图集所在目录
---@param name string 图集名称
---@param prefetched string|nil 异步预读的图集内容，缺失时同步读取
---@return table|nil 待加载图片名集合；已加载或其他错误时返回 nil
---@return string|nil 解析失败的原因
local function preload_atlas_binary(self, ref_scale, path, name, prefetched)
	ref_scale = ref_scale or 1
	local name_scale = string.format("%s-%.6f", name, ref_scale)
	local group_id = intern_group(name_scale)

	if self.atlas_uses[group_id] then
		self.atlas_uses[group_id] = self.atlas_uses[group_id] + 1

		return
	end

	self.progress = 0

	local group_file = path .. "/" .. name .. extension_name

	local data = prefetched
	if not data then
		local err
		data, err = FS.read(group_file)
		if not data then
			log.error("Failed to load atlas data: %s (%s)", group_file, err)
			return
		end
	end
	local image_names = {}
	local count, err = atlas_binary.read(data, function(filename)
		image_names[filename] = true
		return intern_atlas(remove_extension_fast(filename))
	end, function(key, atlas_id, x, y, w, h, aw, ah, tx, ty, scale, sw, sh)
		self.image_uses[atlas_id] = (self.image_uses[atlas_id] or 0) + 1
		local id = alloc_frame_id()
		fill_frame(id, atlas_id, group_id, ref_scale * scale, tx, ty, sw, sh, G.newQuad(x, y, w, h, aw, ah))
		self.db_atlas[key] = id
		return id
	end, function(id, key)
		self.db_atlas[key] = id
	end)
	if not count then
		return nil, string.format("Invalid atlas data: %s (%s)", group_file, err)
	end

	self.atlas_uses[group_id] = 1
	return image_names
end

---加载单个纹理文件（内部接口）
---@param fn string 图片文件名
---@param path string 图片所在目录
---@return string|nil 图集页名称
---@return userdata|nil LÖVE Image
---@return number|nil 宽度
---@return number|nil 高度
local function load_image_file(self, fn, path)
	local f = path .. "/" .. fn

	if not is_file(f) then
		log.error("not a valid file: %s", f)

		return
	end

	if string.match(f, ".png$") or string.match(f, ".jpg$") or string.match(f, ".pkm$") or string.match(f, ".astc$") or string.match(f, ".dds$") then
		log.paranoid("  loading image file %s", f)

		local compressed = false

		if string.match(f, ".dds$") then
			compressed = true

			-- Android 端应该已在 preload_atlas 中转换为 .astc 或 .png，此处为容错
			if IS_ANDROID then
				local astc_fn = fn:gsub("%.dds$", ".astc")
				if is_file(path .. "/" .. astc_fn) then
					return load_image_file(self, astc_fn, path)
				end

				local png_fn = fn:gsub("%.dds$", ".png")
				if is_file(path .. "/" .. png_fn) then
					return load_image_file(self, png_fn, path)
				end

				log.error("No Android-compatible format found for %s (tried .astc, .png)", f)
				return nil
			end

			-- 检查 DXT3 和 BC7 是否都不支持
			if not self.supportedformats.DXT3 then
				log.error("DDS not supported (DXT3). Fallback to PNG for %s", f)

				return nil
			end
		elseif string.match(f, ".astc$") then
			compressed = true

			if not self.supportedformats.ASTC4x4 then
				log.error("ASTC not supported. Could not load %s", f)

				return nil
			end
		elseif string.match(f, ".pkm$") then
			compressed = true

			if not self.supportedformats.ETC1 then
				log.error("ETC1 not supported. Could not load %s", f)

				return nil
			end
		end

		local im

		if compressed then
			local imd = love.image.newCompressedData(f)

			if not imd then
				log.error("Compressed image %s could not be loaded", f)

				return
			end

			im = G.newImage(imd)
		else
			im = G.newImage(f)
		end

		if not im then
			log.error("Image %s could not be created", f)
		else
			local w, h = im:getDimensions()
			local key = string.gsub(fn, ".png$", "")

			key = string.gsub(key, ".jpg$", "")
			key = string.gsub(key, ".pkm$", "")
			key = string.gsub(key, ".astc$", "")
			key = string.gsub(key, ".dds$", "")

			return key, im, w, h
		end
	end
end

---返回简短图集统计文本
---@param self table image_db
---@return string 帧数量和纹理内存
local function get_short_stats(self)
	local count_frames = 0
	local o = "Atlas frames count: "

	for _ in pairs(self.db_atlas) do
		count_frames = count_frames + 1
	end

	o = o .. count_frames .. "\n"
	o = o .. "\nTexture memory (MB): " .. love.graphics.getStats().texturememory / 1048576

	return o
end

--==加载与卸载==

---将单张图片加入异步加载队列
---@param sprite_name string 注册后的帧名称
---@param a_name string 图片文件名（含扩展名）
---@param path string 图片所在目录
---@param group string 图集组名称
---@param scale number 渲染缩放比例
---@return nil
function image_db:queue_load_image(sprite_name, a_name, path, group, scale)
	local key = remove_extension_fast(a_name)
	if self._queue_image_info[key] or self.db_atlas[sprite_name] then
		return
	end
	self._queue_image_info[key] = {
		group = group,
		scale = scale,
		sprite_name = sprite_name
	}
	self.load_batch = self.load_batch or love.loader.newBatch()
	self.load_batch:addImage(key, path .. "/" .. a_name)
	self.progress = 0
end

---将图集加入异步加载队列
---@param ref_scale number 渲染缩放比例
---@param path string 图集所在目录
---@param name string 图集名称
---@param not_binary boolean? true 加载 .lua 源码，false/nil 加载 .bin/.abin
---@return nil
function image_db:queue_load_atlas(ref_scale, path, name, not_binary)
	local loaded_group_id = group_ids[name_scale(name, ref_scale)]
	if self.persistent_textures[name] and loaded_group_id and self.atlas_uses[loaded_group_id] then
		return
	end

	table.insert(self.load_queue, {ref_scale, path, name, not_binary})
	if not not_binary and not self.atlas_uses[loaded_group_id] then
		self.atlas_batch = self.atlas_batch or love.loader.newBatch()
		self.atlas_batch:addFile(#self.load_queue, path .. "/" .. name .. extension_name)
		self.atlas_batch:start()
	end

	if #self.load_queue == 1 and not self.load_batch then
		self.progress = 0
	end
end

local function upload_image(key, data, err)
	local info = image_db._queue_image_info[key]
	image_db._queue_image_info[key] = nil
	if err then
		log.error("Failed to load image file: %s. Error: %s", key, err)
		return
	elseif not info and not image_db.image_uses[atlas_ids[key]] then
		data:release()
		return
	end

	local w, h = data:getDimensions()
	local image = G.newImage(data)
	data:release()
	if info then
		image_db:add_image(info.sprite_name, image, info.group, info.scale)
	else
		store_image(image_db, key, image, w, h)
	end
end

---推进异步图集/图片加载队列
---@return boolean 是否全部加载完成
function image_db:queue_load_done()
	local batch = self.load_batch
	if batch and next(self._queue_image_info) then
		batch:start()
	end
	if self.atlas_batch then
		local function receive(index, data, err)
			local item = self.load_queue[tonumber(index)]
			if err then
				log.warning("Atlas prefetch failed: %s/%s%s (%s)", item[2], item[3], extension_name, err)
			end
			item[5] = data
		end
		repeat
		until self.atlas_batch:poll(receive, true)
		self.atlas_batch = nil
	end

	for i = #self.load_queue, 1, -1 do
		local item = self.load_queue[i]
		local preload = item[4] and preload_atlas_lua or preload_atlas_binary
		local image_names, err = preload(self, item[1], item[2], item[3], item[5])
		if err then
			error(err)
		end
		self.load_queue[i] = nil
		if image_names then
			batch = batch or love.loader.newBatch()
			for filename in pairs(image_names) do
				batch:addImage(remove_extension_fast(filename), item[2] .. "/" .. filename)
			end
			batch:start()
		end
	end
	if not batch then
		self.progress = 1
		return true
	end

	local done, progress = batch:poll(upload_image)
	self.progress = progress
	self.load_batch = not done and batch or nil
	return done
end

---按归属组释放帧槽，包括名称被覆盖的帧。同一帧的多个别名只扣一次纹理引用。
---@param self table
---@param group_ids integer[]
local function unload_group_batch(self, group_ids)
	gc.unpin(self.db_atlas)
	local groups = {}
	local images = {}

	for i = 1, #group_ids do
		groups[group_ids[i]] = true
	end

	for name, id in pairs(self.db_atlas) do
		if groups[get_frame(id).group_id] then
			self.db_atlas[name] = nil
		end
	end

	for id = 1, next_frame_slot do
		local f = get_frame(id)
		if groups[f.group_id] then
			local atlas_id = f.atlas_id
			images[atlas_id] = (images[atlas_id] or 0) + 1
			free_frame_id(id)
		end
	end

	for atlas_id, count in pairs(images) do
		local uses = (self.image_uses[atlas_id] or 0) - count
		if uses <= 0 then
			self.image_uses[atlas_id] = nil
			self.db_images[atlas_names[atlas_id]] = nil
		else
			self.image_uses[atlas_id] = uses
		end
	end
end

local function unload_atlas_uses_reference(self, name, ref_scale)
	-- 不卸载持久化纹理
	if self.persistent_textures[name] then
		return
	end

	ref_scale = ref_scale or 1

	local name_scale = string.format("%s-%.6f", name, ref_scale)
	local group_id = group_ids[name_scale]

	if not group_id or not self.atlas_uses[group_id] then
		return
	end

	self.atlas_uses[group_id] = self.atlas_uses[group_id] - 1

	if self.atlas_uses[group_id] > 0 then
		return
	end

	self.atlas_uses[group_id] = nil
	return group_id
end

---减少图集组引用计数，归零时卸载帧和纹理
---@param name string 图集名称
---@param ref_scale number? 渲染缩放比例，默认 1
---@return nil
function image_db:unload_atlas(name, ref_scale)
	local group_id = unload_atlas_uses_reference(self, name, ref_scale)
	if group_id then
		unload_group_batch(self, {group_id})
	end
end

---将图集组卸载请求加入队列，由 queue_unload_done 统一处理
---@param name string 图集名称
---@param ref_scale number? 渲染缩放比例，默认 1
---@return nil
function image_db:queue_unload(name, ref_scale)
	self.unload_queue[#self.unload_queue + 1] = {name, ref_scale}
end

---结算队列中的全部图集组卸载请求，归零的组共用一次 db_atlas 遍历
---@return nil
function image_db:queue_unload_done()
	local queue = self.unload_queue
	local pending_unload_groups = {}

	for i = 1, #queue do
		local item = queue[i]
		pending_unload_groups[#pending_unload_groups + 1] = unload_atlas_uses_reference(self, item[1], item[2])
	end

	if #pending_unload_groups > 0 then
		unload_group_batch(self, pending_unload_groups)
	end

	self.unload_queue = {}
end

---同步加载图集帧信息和纹理
---@param ref_scale number 渲染缩放比例
---@param path string 图集所在目录
---@param name string 图集名称
---@param not_binary boolean? true 加载 .lua 源码，false/nil 加载 .bin/.abin
---@return nil
function image_db:load_atlas_new(ref_scale, path, name, not_binary)
	local loaded_group_id = group_ids[name_scale(name, ref_scale)]
	if self.persistent_textures[name] and loaded_group_id and self.atlas_uses[loaded_group_id] then
		return
	end

	local image_names
	if not_binary then
		image_names = preload_atlas_lua(self, ref_scale, path, name)
	else
		local err
		image_names, err = preload_atlas_binary(self, ref_scale, path, name)
		if err then
			log.error("%s", err)
		end
	end

	if not image_names then
		return
	end

	local i = 0

	for fn in pairs(image_names) do
		i = i + 1

		local key, im, w, h = load_image_file(self, fn, path)

		store_image(self, key, im, w, h)
	end

	self.progress = 1
end

---把单张图片注册为一个图集帧（临时/UI 图片使用）
---@param name string 帧名称
---@param image userdata LÖVE Image
---@param group string 图集组名称
---@param scale number 渲染缩放比例
---@param single_use boolean? true 时把该组引用计数固定为 1（临时文本图集使用）
---@return nil
function image_db:add_image(name, image, group, scale, single_use)
	scale = scale or 1

	local name_scale = string.format("%s-%.6f", group, scale)
	local w, h = image:getDimensions()
	local atlas_id = intern_atlas(name)
	local group_id = intern_group(name_scale)
	local id = alloc_frame_id()
	fill_frame(id, atlas_id, group_id, scale, 0, 0, w, h, G.newQuad(0, 0, w, h, w, h))
	self.db_atlas[name] = id
	store_image(self, name, image, w, h)
	self.atlas_uses[group_id] = (self.atlas_uses[group_id] or 0) + 1
	if single_use then
		self.atlas_uses[group_id] = 1
	end
	self.image_uses[atlas_id] = (self.image_uses[atlas_id] or 0) + 1
end

---移除由 add_image / queue_load_image 注册的单图帧
---@param name string 帧名称，必须存在于 db_atlas
---@return nil
function image_db:remove_image(name)
	local id = self.db_atlas[name]
	local f = get_frame(id)
	local atlas_id = f.atlas_id
	local group_id = f.group_id

	if self.image_uses[atlas_id] then
		self.image_uses[atlas_id] = self.image_uses[atlas_id] - 1
		if self.image_uses[atlas_id] <= 0 then
			self.image_uses[atlas_id] = nil
			self.db_images[atlas_names[atlas_id]] = nil
		end
	end

	if self.atlas_uses[group_id] then
		self.atlas_uses[group_id] = self.atlas_uses[group_id] - 1
		if self.atlas_uses[group_id] <= 0 then
			self.atlas_uses[group_id] = nil
			self.db_atlas[name] = nil
			free_frame_id(id)
		end
	end
end

--==查询==

---查询图集页对应的纹理
---@param name string 图集页名称
---@return userdata|nil LÖVE Image
---@return number|nil 宽度
---@return number|nil 高度
function image_db:i(name)
	local i = self.db_images[name]

	if self.db_images[name] then
		if i[1] == nil and i[4] and i[5] then
			local _, im, w, h = load_image_file(self, i[4], i[5])

			store_image(self, name, im, w, h)

			return im, w, h
		else
			return i[1], i[2], i[3]
		end
	else
		if not name and self.missing_images["nil"] or self.missing_images[name] then
			return nil
		end

		-- if not optional then
		log.error("Image %s not found in the images db\n%s", name, get_short_stats(self))
		-- end

		self.missing_images[name or "nil"] = true

		return nil
	end
end

---查询图集帧
---@param name string 帧名称
---@return any|nil FrameData cdata；未找到返回 nil
function image_db:s(name)
	local id = self.db_atlas[name]

	if not id then
		if not name and self.missing_sprites["nil"] or self.missing_sprites[name] then
			return nil
		end

		log.error("Sprite %s was not found in the atlas db.\n%s", name, get_short_stats(self))
		self.missing_sprites[name or "nil"] = true

		return nil
	end

	return get_frame(id)
end

---按 id 获取图集帧
---@param id integer 帧 id，必须由调用方保证有效
---@return any FrameData cdata
function image_db:frame(id)
	return get_frame(id)
end

---按旧式 frame table 注入帧，trim/size 同时兼容 0-based 和 1-based
---@param name string 帧名称
---@param f table 含 atlas、group、quad、ref_scale、trim、size 的帧数据
---@return integer 帧 id
function image_db:add_frame_table(name, f)
	local trim = f.trim
	local size = f.size
	local tx, ty, w, h
	if trim then
		if trim[0] ~= nil then
			tx, ty = trim[0], trim[1]
		else
			tx, ty = trim[1] or 0, trim[2] or 0
		end
	end
	if size then
		if size[0] ~= nil then
			w, h = size[0], size[1]
		else
			w, h = size[1] or 0, size[2] or 0
		end
	end
	return self:add_frame(name, f.atlas, f.group, f.quad, f.ref_scale, tx, ty, w, h)
end

---注入一个图集帧
---@param name string 帧名称
---@param atlas string 图集页名称
---@param group string 图集组名称（含缩放）
---@param quad userdata LÖVE Quad
---@param ref_scale number 渲染缩放比例
---@param tx number 横向 trim
---@param ty number 纵向 trim
---@param w number 帧宽
---@param h number 帧高
---@return integer 帧 id
---@return integer atlas_id 图集页 id
---@return integer group_id 图集组 id
function image_db:add_frame(name, atlas, group, quad, ref_scale, tx, ty, w, h)
	local atlas_id = intern_atlas(atlas)
	local group_id = intern_group(group)
	local id = alloc_frame_id()
	fill_frame(id, atlas_id, group_id, ref_scale or 1, tx, ty, w, h, quad)
	self.db_atlas[name] = id

	return id, atlas_id, group_id
end

--==统计==

---获取帧存储统计
---@return table { blocks: integer, block_size: integer, next_id: integer, free: integer, used: integer }
function image_db:get_frame_stats()
	return {
		blocks = #frame_blocks,
		block_size = BLOCK_SIZE,
		next_id = next_frame_slot,
		free = #free_frame_ids,
		used = next_frame_slot - #free_frame_ids
	}
end

return image_db
