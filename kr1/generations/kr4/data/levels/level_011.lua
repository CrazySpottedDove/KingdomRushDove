local E = require("entity_db")
local LU = require("level_utils")
local simulation = require("simulation")
local signal = require("lib.hump.signal")
local level = {
	bones_collected = 0,
	init = require("kr1.generations.kr4.frozen_north")
}

local storms = {
	[GAME_MODE_CAMPAIGN] = {{2, 0, 15}, {6, 0, 15}, {9, 0, 40}, {12, 0, 15}, {14, 0, 15}, {15, 0, 30}, {15, 30, 15}},
	[GAME_MODE_HEROIC] = {{3, 0, 40}, {4, 0, 15}, {4, 15, 15}, {5, 0, 15}, {5, 15, 15}, {6, 0, 15}, {6, 15, 15}, {6, 30, 15}, {6, 45, 40}},
	[GAME_MODE_IRON] = {{1, 0, 800}}
}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		signal.emit("wave-notification", "view", "TOWER_GOBLIRANG")
	end
	local wave, started = 0, 0
	for _, event in ipairs(storms[store.level_mode]) do
		while true do
			if store.waves_finished and not LU.has_alive_enemies(store) then
				return
			end
			if store.wave_group_number ~= wave then
				wave = store.wave_group_number
				started = store.tick_ts
			end
			if wave > event[1] or wave == event[1] and store.tick_ts - started >= event[2] then
				break
			end
			coroutine.yield()
		end
		if wave == event[1] then
			local storm = E:create_entity("ps_kr4_011_blizzard")
			storm.duration = event[3]
			if store.level_mode == GAME_MODE_IRON then
				storm.particle_system.emission_rate = 300
				storm.towers_amount = 50
				storm.block_duration = 20
				storm.interval = 400
			end
			simulation:queue_insert_entity(storm)
		end
	end

	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
