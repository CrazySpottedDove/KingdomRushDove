local P = require("path_db")
local LU = require("level_utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")

local level = {}

local appearances = {
	[3] = {93, "1"},
	[7] = {118, "2"},
	[8] = {128, "GENIE"},
	[11] = {138, "3"},
	[13] = {153, "4"}
}

local lamps = {
	[8] = {5, 48},
	[11] = {10, 55},
	[14] = {18, 58},
	[15] = {130}
}

local reinforcements = {
	[3] = {{0, 4, 34, 5, 2}, {5, 2, 1, 2, 1.5}, {11, 1, 2, 2, 1.5}, {19, 1, 2, 2, 1.5}, {27, 2, 2, 2, 1.5}, {33, 2, 2, 3, 1.5}, {41, 1, 2, 3, 1.5}},
	[7] = {{0, 4, 34, 5, 2}, {20, 4, 34, 5, 2}, {35, 4, 34, 6, 1.3}},
	[11] = {{0, 5, 1, 4, 2}, {15, 5, 1, 5, 2}, {35, 5, 1, 4, 1.5}, {50, 5, 1, 6, 1.2}},
	[13] = {{0, 4, 34, 4, 1.2}, {5, 5, 1, 4, 1.2}, {15, 4, 34, 4, 1.2}, {20, 5, 1, 4, 1.2}, {30, 4, 34, 4, 1.2}, {35, 5, 1, 4, 1.2}, {50, 4, 34, 4, 1.2}, {55, 5, 1, 4, 1.2}},
	[78] = {{0, 4, 34, 2, 1.5}, {0, 5, 1, 2, 1}, {5, 4, 34, 2, 1.5}, {5, 5, 1, 2, 1}},
	[153] = {{0, 4, 34, 3, 1}, {5, 5, 1, 3, 1}, {15, 4, 34, 3, 1}, {20, 5, 1, 3, 1}}
}

reinforcements[113] = reinforcements[78]

local events = {
	{
		1,
		4,
		935,
		230,
		2,
		3,
		72,
		4,
		0,
		0,
		true,
		2
	},
	{
		1,
		6,
		935,
		230,
		1,
		2,
		74,
		4,
		0,
		0,
		true,
		2
	},
	{
		1,
		14,
		667,
		481,
		2,
		2,
		52,
		2,
		0,
		0,
		true,
		2
	},
	{
		1,
		15,
		568,
		459,
		1,
		3,
		59,
		2,
		0,
		0,
		false,
		2
	},
	{
		1,
		28,
		568,
		459,
		1,
		2,
		59,
		2,
		0,
		0,
		false,
		2
	},
	{
		1,
		30,
		935,
		230,
		2,
		3,
		72,
		2,
		0,
		0,
		true,
		2
	},
	{
		1,
		45,
		519,
		434,
		1,
		3,
		90,
		4,
		0,
		0,
		true,
		2
	},
	{
		1,
		46,
		406,
		417,
		1,
		3,
		92,
		4,
		0,
		0,
		false,
		2
	},
	{
		1,
		47,
		627,
		134,
		2,
		2,
		100,
		2,
		0,
		0,
		true,
		4
	},
	{
		1,
		70,
		402,
		152,
		1,
		1,
		160,
		2,
		0,
		0,
		true,
		7
	},
	{
		1,
		70,
		430,
		463,
		2,
		1,
		160,
		4,
		0,
		0,
		true,
		4
	},
	{
		1,
		72,
		465,
		480,
		2,
		1,
		160,
		4,
		0,
		0,
		true,
		3
	},
	{
		1,
		95,
		749,
		140,
		2,
		3,
		90,
		2,
		0,
		0,
		false,
		3
	},
	{
		1,
		95,
		879,
		178,
		2,
		3,
		90,
		2,
		0,
		0,
		true,
		3
	},
	{
		1,
		96,
		610,
		358,
		1,
		2,
		90,
		1,
		0,
		0,
		false,
		6
	},
	{
		1,
		114,
		667,
		481,
		2,
		2,
		52,
		2,
		0,
		0,
		true,
		2
	},
	{
		1,
		114,
		935,
		230,
		1,
		2,
		74,
		4,
		0,
		0,
		true,
		1
	},
	{
		1,
		114,
		935,
		230,
		2,
		3,
		72,
		4,
		0,
		0,
		true,
		1
	},
	{
		1,
		118,
		568,
		459,
		1,
		2,
		59,
		2,
		0,
		0,
		false,
		2
	},
	{
		1,
		118,
		568,
		459,
		1,
		3,
		59,
		2,
		0,
		0,
		false,
		2
	},
	{
		1,
		120,
		402,
		152,
		1,
		1,
		160,
		2,
		0,
		0,
		true,
		4
	},
	{
		1,
		120,
		430,
		463,
		2,
		1,
		160,
		4,
		0,
		0,
		true,
		2
	},
	{
		1,
		122,
		465,
		480,
		2,
		1,
		160,
		4,
		0,
		0,
		true,
		2
	},
	{
		1,
		122,
		519,
		434,
		1,
		3,
		90,
		4,
		0,
		0,
		true,
		1
	},
	{
		1,
		122,
		935,
		230,
		2,
		3,
		72,
		2,
		0,
		0,
		true,
		2
	}
}

function level:init(store)
	self.boss_defeated = false
	self.awaiting_boss = store.level_mode == GAME_MODE_CAMPAIGN
end

function level:update(store)
	SU.insert_sprite(store, "decal_kr4_hh_malagar", V.v(746, 748))
	SU.insert_sprite(store, "decal_kr4_034_aladdin", V.v(935, 226))
	if store.level_mode == GAME_MODE_IRON then
		local ambush = SU.insert_sprite(store, "controller_kr4_hh_ambush", V.v(0, 0))
		ambush.schedule, ambush.nomads = events, true
	end
	if self.awaiting_boss then
		local fight = SU.insert_sprite(store, "controller_kr4_hh_boss", V.v(0, 0))
		fight.stage, fight.boss, fight.path = "034", "mirage_path", 2
		fight.reinforcements = reinforcements
		fight.wave_thread, store.wave_spawn_thread = store.wave_spawn_thread, nil
		fight.actor = SU.insert_sprite(store, "decal_kr4_034_mirage", V.v(738, 350))
	end
	local wave, start, lamp = 0, store.tick_ts, 1
	while not store.waves_finished or LU.has_alive_enemies(store) or self.awaiting_boss do
		if self.awaiting_boss and not self.boss_defeated then
			if wave ~= store.wave_group_number then
				wave, start, lamp = store.wave_group_number, store.tick_ts, 1
				local cfg = appearances[wave]
				if cfg then
					local actor = SU.insert_sprite(store, "decal_kr4_034_ambush", P:node_pos(2, 1, cfg[1]), true)
					actor.line, actor.schedule, actor.delay = cfg[2], reinforcements[wave], wave == 3 and 5 or 0
				end
			end
			local times = lamps[wave]
			if times and lamp <= #times and store.tick_ts - start >= times[lamp] then
				SU.insert_sprite(store, "decal_kr4_034_lamp", V.v(480, 155))
				lamp = lamp + 1
			end
		end
		coroutine.yield()
	end
end

return level
