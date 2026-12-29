local SU = require("script_utils")
local V = require("lib.klua.vector")
local chino = require("kr1.generations.kr4.data.chino")
local level = {}

function level:init(store)
	chino.init(self, store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		store.hud_wave_total = 15
	end
end

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		SU.insert_sprite(store, "decal_kr4_026_dragon", V.v(102, 330))
	end
	chino.update(self, store)
	while store.level_mode == GAME_MODE_CAMPAIGN and not self.dragon_defeated do
		coroutine.yield()
	end
end

return level
