local E = require("entity_db")
local LU = require("level_utils")
local P = require("path_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local level = {
	tunnels = {}
}

local incursions = {
	{3, 6, 2, 36},
	{5, 6, 1, 20},
	{5, 26, 2, 36},
	{7, 4, 2, 60},
	{7, 20, 1, 26},
	{10, 4, 1, 26},
	{10, 20, 2, 36},
	{10, 36, 1, 70},
	{12, 4, 2, 60},
	{12, 20, 1, 26},
	{14, 4, 1, 26},
	{14, 20, 2, 36},
	{14, 36, 1, 70},
	{15, 4, 1, 26},
	{15, 20, 2, 36},
	{15, 36, 1, 70}
}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		local wave, started = 0, 0
		for _, event in ipairs(incursions) do
			while true do
				if wave ~= store.wave_group_number then
					wave, started = store.wave_group_number, store.tick_ts
				end
				if wave > event[1] or wave == event[1] and store.tick_ts - started >= event[2] then
					break
				end
				coroutine.yield()
			end

			if wave == event[1] then
				local enemy = E:create_entity("enemy_alleria")
				enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = event[3], 1, event[4]
				enemy.pos = P:node_pos(event[3], 1, event[4])
				simulation:queue_insert_entity(enemy)
			end
		end
	end

	while not store.waves_finished or LU.has_alive_enemies(store) or #self.tunnels[3].picked_enemies > 0 or #self.tunnels[4].picked_enemies > 0 do
		coroutine.yield()
	end

	if store.level_mode == GAME_MODE_CAMPAIGN then
		local pos = V.v(487, 387)
		local ending = SU.insert_sprite(store, "fx_kr4_014_alleria_end", pos)
		SU.insert_sprite(store, "fx_kr4_014_alleria_leaves", pos)
		U.y_animation_wait_default(ending)
	end
end

return level
