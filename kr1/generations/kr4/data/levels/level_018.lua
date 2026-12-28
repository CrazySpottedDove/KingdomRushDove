local E = require("entity_db")
local LU = require("level_utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local simulation = require("simulation")

local level = {
	crystals = {}
}
local ambushes = {{{3, 25, 1, "enemy_chaser", 7, 4}, {5, 0, 2, "enemy_chaser", 10, 2}, {7, 5, 1, "enemy_chaser", 10, 4}, {7, 5, 2, "enemy_chaser", 10, 4}, {8, 0, 1, "enemy_amphiptere", 10, 4}, {8, 0, 2, "enemy_amphiptere", 10, 4}, {14, 15, 2, "enemy_infuser", 3, 4}, {15, 0, 1, "enemy_amphiptere", 20, 3}, {15, 0, 2, "enemy_amphiptere", 20, 3}}, {{2, 5, 1, "enemy_chaser", 10, 6}, {2, 5, 2, "enemy_chaser", 10, 6}, {3, 5, 1, "enemy_amphiptere", 10, 3.5}}, {{1, 100, 1, "enemy_infuser", 5, 6}}}

function level:update(store)
	local pools = {SU.insert_sprite(store, "decal_kr4_sapos_spawner", V.v(260, 147)), SU.insert_sprite(store, "decal_kr4_sapos_spawner", V.v(700, 455))}
	pools[1].pi, pools[1].ni = 3, 116
	pools[2].pi, pools[2].ni = 1, 61
	if store.level_mode == GAME_MODE_CAMPAIGN then
		signal.emit("wave-notification", "view", "TOWER_DEEP_DEVILS")
	end
	local events = ambushes[store.level_mode]
	self.ambushes = #events
	for _, event in ipairs(events) do
		while store.wave_group_number < event[1] do
			coroutine.yield()
		end
		local controller = E:create_entity("controller_kr4_018_ambush")
		controller.ts = store.tick_ts
		controller.event = event
		controller.pool = pools[event[3]]
		simulation:queue_insert_entity(controller)
	end
	while not store.waves_finished or self.ambushes > 0 or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
