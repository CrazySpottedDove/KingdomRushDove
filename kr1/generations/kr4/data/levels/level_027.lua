local SU = require("script_utils")
local V = require("lib.klua.vector")
local halloween = require("kr1.generations.kr4.data.halloween")
local level = {}

function level:init(store)
	self.tunnel = true
	self.papers = 0
end

function level:update(store)
	for _, pos in ipairs({V.v(122, 530), V.v(516, 643), V.v(856, 576)}) do
		SU.insert_sprite(store, "decal_kr4_027_paper", pos)
	end
	SU.insert_sprite(store, "decal_kr4_027_slender", V.v(665, 665))
	halloween.update(self, store)
end

return level
