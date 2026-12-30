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
		getInfo = function()
			return {
				type = "file"
			}
		end,
		load = function(path)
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
print("image_db OK")
