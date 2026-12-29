local LU = require("level_utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")

local level = {}

local function add_nest(store, x, y, waves)
	local nest = SU.insert_sprite(store, "decal_kr4_dino_nest_bottom", V.v(x, y))
	nest.waves = waves
	table.insert(store.level.nests, nest)
end

function level:update(store)
	self.nests = {}
	SU.insert_sprite(store, "decal_kr4_dino_egg", V.v(752, 558))
	if store.level_mode == GAME_MODE_CAMPAIGN then
		SU.insert_sprite(store, "decal_kr4_incredibles", V.v(90, 525))
		add_nest(store, 580, 356, {
			[9] = {{12, 2, 2}, {22, 3, 2}, {30, 4, 2}},
			[13] = {{8, 5, 2}},
			[15] = {{40, 5, 2.5}, {60, 5, 2.5}}
		})
		add_nest(store, 814, 234, {
			[7] = {{15, 2, 2.5}, {28, 3, 2.5}, {45, 5, 2.5}},
			[13] = {{18, 5, 2}},
			[15] = {{40, 5, 2.5}, {60, 5, 2.5}}
		})
	elseif store.level_mode == GAME_MODE_HEROIC then
		add_nest(store, 580, 356, {
			[3] = {{13, 5, 3}, {32, 5, 3}}
		})
		add_nest(store, 814, 234, {
			[5] = {{40, 5, 2.5}}
		})
	else
		add_nest(store, 580, 356, {
			[1] = {{58, 5, 2.5}, {238, 5, 2.5}, {325, 5, 2.5}}
		})
		add_nest(store, 814, 234, {
			[1] = {{135, 5, 2.5}, {238, 5, 2.5}}
		})
		add_nest(store, 248, 490, {
			[1] = {{325, 5, 2.5}}
		})
	end
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
