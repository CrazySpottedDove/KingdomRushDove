local SU = require("script_utils")
local V = require("lib.klua.vector")
local halloween = require("kr1.generations.kr4.data.halloween")
local level = {}

function level:init(store)
	self.awaiting_boss = store.level_mode == GAME_MODE_CAMPAIGN
	if self.awaiting_boss then
		store.hud_wave_total = 15
	end
	self.parts = 0
end

function level:update(store)
	for _, part in ipairs({{"axe", 79, 352}, {"belt", 795, 157}, {"hand", 913, 480}, {"helmet", 405, 553}, {"shoulder", 270, 130}}) do
		SU.insert_sprite(store, "decal_kr4_029_" .. part[1], V.v(part[2], part[3]))
	end
	SU.insert_sprite(store, "decal_kr4_029_eyes", V.v(510, 703))
	if self.awaiting_boss then
		SU.insert_sprite(store, "decal_kr4_029_lords", V.v(530, 664))
	end
	halloween.update(self, store)
end

return level
