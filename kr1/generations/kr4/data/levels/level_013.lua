local E = require("entity_db")
local LU = require("level_utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local simulation = require("simulation")

local level = {
	pending_farms = 0,
	sheep_kills = 0
}

local barn = {
	pos = V.v(140, 309),
	pi = 5
}
local left = {
	pos = V.v(464, 580),
	pi = 4
}
local right = {
	pos = V.v(572, 577),
	pi = 4
}
local bucket = "enemy_farmer_bucket"
local rake = "enemy_farmer_rake"
local rooster = "enemy_farmer_rooster"
local scythe = "enemy_farmer_scythe"
local mile = "enemy_farmer_mile"
local farms = {
	[GAME_MODE_CAMPAIGN] = {
		{4, 16, barn, 1.5, {bucket, bucket, rake, scythe}},
		{6, 14, barn, 1.5, {bucket, rooster, rake, rooster, rooster}},
		{6, 32, barn, 1.5, {bucket, rake, rake, rake, bucket, rooster, rooster}},
		{8, 24, left, 1, {bucket, rake}},
		{8, 26, right, 1, {scythe, mile}},
		{11, 14, barn, 1.5, {bucket, rooster, rake, rooster, mile}},
		{11, 30, right, 1, {scythe, mile}},
		{11, 34, left, 1, {bucket, rooster}},
		{14, 2, right, 1, {scythe, mile}},
		{14, 14, barn, 1.5, {bucket, rooster, rake, rooster, mile}},
		{14, 15, left, 1, {bucket, rooster}}
	},
	[GAME_MODE_HEROIC] = {{2, 10, left, 1.5, {bucket, bucket, rake, scythe}}, {3, 10, left, 1.5, {bucket, rake, rake, rake, mile}}, {4, 10, barn, 1.5, {bucket, rake, bucket, rake, scythe}}},
	[GAME_MODE_IRON] = {}
}

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		signal.emit("wave-notification", "view", "TOWER_GRIM_CEMETERY")
	end
	local wave, started = 0, 0
	for _, event in ipairs(farms[store.level_mode]) do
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
			local farm = E:create_entity("controller_kr4_013_farm")
			farm.pos = event[3].pos
			farm.pi = event[3].pi
			farm.interval = event[4]
			farm.units = event[5]
			self.pending_farms = self.pending_farms + 1
			simulation:queue_insert_entity(farm)
		end
	end

	while not store.waves_finished or self.pending_farms > 0 or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
