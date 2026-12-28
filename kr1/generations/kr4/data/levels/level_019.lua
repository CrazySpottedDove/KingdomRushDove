local LU = require("level_utils")

local SU = require("script_utils")
local V = require("lib.klua.vector")

local level = {
	crystals = {}
}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		SU.insert_sprite(store, "decal_kr4_sapos_spawner", V.v(620, 180))
	end
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
