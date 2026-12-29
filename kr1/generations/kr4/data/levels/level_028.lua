local SU = require("script_utils")
local V = require("lib.klua.vector")
local halloween = require("kr1.generations.kr4.data.halloween")
local level = {}

function level:update(store)
	SU.insert_sprite(store, "decal_kr4_028_gill_man", V.v(212, 622))
	halloween.update(self, store)
end

return level
