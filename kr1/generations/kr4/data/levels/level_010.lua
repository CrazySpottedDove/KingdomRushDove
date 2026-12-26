local LU = require("level_utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")

local level = {
	init = require("kr1.generations.kr4.frozen_north")
}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		SU.insert_sprite(store, "decal_kr4_010_viking", V.v(518, 619))
	end

	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
