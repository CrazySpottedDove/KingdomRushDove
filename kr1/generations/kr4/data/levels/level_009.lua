local E = require("entity_db")
local LU = require("level_utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local level = {
	init = require("kr1.generations.kr4.frozen_north"),
	pending_ships = 0
}

local wildling = {"enemy_northern_wildling", 1}
local wildling_left = {"enemy_northern_wildling", 2}
local wildling_right = {"enemy_northern_wildling", 3}
local huntress = {"enemy_northern_huntress", 1}
local huntress_left = {"enemy_northern_huntress", 2}
local berserker = {"enemy_northern_berserker", 1}
local ships = {
	[GAME_MODE_CAMPAIGN] = {{2, 1, 1, {berserker}}, {2, 33, 1, {berserker}}, {5, 5, 1, {wildling, wildling_left, wildling_right, huntress_left, huntress}}, {6, 1, 3.5, {
		wildling_left,
		wildling_right,
		wildling,
		wildling_right,
		wildling_left,
		wildling_left,
		wildling_right,
		wildling,
		wildling,
		wildling_right,
		wildling_left,
		wildling_right,
		wildling,
		wildling_right,
		wildling_right,
		wildling_right,
		wildling_right,
		wildling_right,
		wildling_right,
		wildling_right,
		wildling_right,
		wildling_right,
		wildling_right,
		wildling_right,
		wildling_right
	}}},
	[GAME_MODE_HEROIC] = {
		{2, 40, 1, {wildling, wildling, wildling}},
		{2, 80, 1, {wildling, wildling, wildling}},
		{3, 10, 1, {wildling, wildling, wildling, wildling}},
		{3, 35, 1, {wildling, wildling, wildling, wildling}},
		{3, 60, 1, {wildling, wildling, wildling, wildling}},
		{4, 30, 1, {wildling, wildling, wildling, berserker}},
		{4, 60, 1, {wildling, wildling, wildling, berserker}},
		{5, 10, 1, {berserker, wildling}},
		{5, 35, 1, {berserker, wildling}},
		{5, 70, 1, {berserker, wildling, berserker}},
		{5, 100, 1, {wildling, wildling, wildling, wildling, wildling}},
		{6, 30, 1, {wildling, wildling, wildling, berserker}},
		{6, 70, 1, {wildling, wildling, wildling, berserker}},
		{6, 110, 1, {wildling, wildling, wildling, berserker}}
	},
	[GAME_MODE_IRON] = {{1, 20, 1, {wildling, wildling}}, {1, 45, 1, {wildling, wildling, wildling, wildling}}, {1, 70, 1, {wildling, wildling, wildling, wildling}}, {1, 120, 1, {wildling, wildling, wildling, wildling}}, {1, 150, 1, {wildling, wildling, wildling, wildling, wildling}}, {1, 180, 1, {wildling, wildling, wildling, wildling, wildling, wildling}}, {1, 220, 1, {wildling, wildling, wildling, wildling, wildling}}, {1, 240, 1, {wildling, wildling, wildling, wildling, wildling}}, {1, 260, 1, {berserker, berserker}}, {1, 280, 1, {berserker, berserker}}}
}

function level:update(store)
	local wave, started = 0, 0
	for _, event in ipairs(ships[store.level_mode]) do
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
			local ship = E:create_entity("decal_kr4_009_ship")
			ship.pos = V.v(-265, 577)
			ship.interval = event[3]
			ship.passengers = event[4]
			self.pending_ships = self.pending_ships + 1
			simulation:queue_insert_entity(ship)
		end
	end

	while not store.waves_finished or self.pending_ships > 0 or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
