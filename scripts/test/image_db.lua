local frame = {
	a_name = "page.png",
	a_size = {16, 16},
	f_quad = {0, 0, 16, 16},
	size = {16, 16},
	trim = {0, 0}
}
local aliased = setmetatable({
	alias = {"alias1", "alias2"}
}, {
	__index = frame
})
local groups = {
	["atlas/first.lua"] = {
		overlap = frame,
		original = aliased
	},
	["atlas/second.lua"] = {
		overlap = frame
	}
}
local image = {
	getDimensions = function()
		return 16, 16
	end
}

love = {
	graphics = {
		getTextureFormats = function()
			return {}
		end,
		newQuad = function()
			return {}
		end,
		newImage = function()
			return image
		end
	},
	filesystem = {
		getInfo = function(path)
			if path:match("%.astc$") then
				return nil
			end
			return {
				type = "file"
			}
		end,
		load = function(path)
			if not groups[path] then
				return nil, "file not found"
			end
			return function()
				return groups[path]
			end
		end
	},
	system = {
		getProcessorCount = function()
			return 1
		end
	}
}

package.preload.gc = package.preload.gc or function()
	return {
		unpin = function()
		end
	}
end

local db = require("lib.klove.image_db")
for i = 1, 10 do
	db:load_atlas_new(1, "atlas", "first", true)
	db:load_atlas_new(1, "atlas", "first", true)
	local old = db.db_atlas.overlap
	db:load_atlas_new(1, "atlas", "second", true)
	local current = db.db_atlas.overlap
	local page = db.atlas_ids.page
	assert(old ~= current and db.image_uses[page] == 3)
	assert(db.db_atlas.original == db.db_atlas.alias1 and db.db_atlas.alias1 == db.db_atlas.alias2)
	db:unload_atlas("first", 1)
	assert(db:get_frame_stats().used == 3)
	db:queue_unload("first", 1)
	db:queue_unload_done()
	assert(not db.db_atlas.original and not db.db_atlas.alias1 and not db.db_atlas.alias2)
	assert(not db.quads[old] and db.db_atlas.overlap == current and db.quads[current])
	assert(db.image_uses[page] == 1 and db:i("page") == image)
	db:unload_atlas("second", 1)
	assert(not db.db_images.page and not db.image_uses[page])
	assert(db:get_frame_stats().used == 0 and db:get_frame_stats().next_id == 3)
end
local bytes = require("lib.klove.atlas_binary").pack({
	info_portraits_0000 = frame
}, IS_ANDROID)
local path = IS_ANDROID and "atlas/gui_portraits.abin" or "atlas/gui_portraits.bin"
local reads = 0
local prefetched
function love.filesystem.read(file)
	assert(file == path)
	reads = reads + 1
	if reads == 1 then
		return bytes
	end
	return nil, "disk error"
end

local batch = {}
function batch:start()
end
function batch:addFile(index, file)
	assert(file == path)
	self.index = tostring(index)
end
function batch:addImage(key)
	self.key = key
end
function batch:poll(receive)
	if self.index then
		receive(self.index, prefetched, not prefetched and "worker error" or nil)
	else
		receive(self.key, image)
	end
	return true, 1
end
function image:release()
end
love.loader = {
	newBatch = function()
		return setmetatable({}, {
			__index = batch
		})
	end
}

for i = 1, 2 do
	db:queue_load_atlas(1, "atlas", "gui_portraits")
	assert(db:queue_load_done() and reads == 1)
	assert(db:s("info_portraits_0000").quad and db:i("page") == image)
	db:unload_atlas("gui_portraits", 1)
	prefetched = bytes
end

prefetched = nil
db:queue_load_atlas(1, "atlas", "first", true)
db:queue_load_atlas(1, "atlas", "gui_portraits")
assert(db:queue_load_done() and reads == 2)
local logs = require("lib.klua.log").last_log_msgs
assert(logs[1]:find(path, 1, true) and logs[1]:find("disk error", 1, true))
assert(not db.db_atlas.info_portraits_0000 and #db.load_queue == 0)
assert(db.db_atlas.original and db:i("page") == image)
db:unload_atlas("first", 1)

db:queue_load_atlas(1, "atlas", "missing", true)
assert(db:queue_load_done() and #db.load_queue == 0)
assert(logs[1]:find("atlas/missing.lua", 1, true) and logs[1]:find("file not found", 1, true))

prefetched = bytes
db:queue_load_atlas(1, "atlas", "gui_portraits")
assert(db:queue_load_done() and reads == 2)
assert(db.db_atlas.info_portraits_0000 and db:i("page") == image)
db:unload_atlas("gui_portraits", 1)
assert(db:get_frame_stats().used == 0)
print("image_db OK")
