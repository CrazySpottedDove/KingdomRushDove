local LU = require("level_utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")

local level = {}

local function add_nest(store, x, y, pi, ni, waves)
	local nest = SU.insert_sprite(store, "decal_kr4_dino_nest_bottom", V.v(x, y))
	nest.spawn_pos = V.v(x, y - 4)
	nest.pi, nest.ni = pi, ni
	nest.waves = waves
	table.insert(store.level.nests, nest)
end

function level:update(store)
	self.nests = {}
	self.pending_hatches = 0
	SU.insert_sprite(store, "decal_kr4_dino_egg", V.v(752, 558))
	if store.level_mode == GAME_MODE_CAMPAIGN then
		SU.insert_sprite(store, "decal_kr4_incredibles", V.v(90, 525))
		add_nest(store, 580, 356, 6, 1, {
			[9] = {{12, 2, 2, 1}, {22, 3, 2, 1}, {30, 4, 2, 1}},
			[13] = {{8, 5, 2, 1}},
			[15] = {{40, 5, 2.5, 3}, {60, 5, 2.5, 3}}
		})
		add_nest(store, 814, 234, 1, 101, {
			[7] = {{15, 2, 2.5, 3}, {28, 3, 2.5, 2}, {45, 5, 2.5, 3}},
			[13] = {{18, 5, 2, 1}},
			[15] = {{40, 5, 2.5, 3}, {60, 5, 2.5, 3}}
		})
	elseif store.level_mode == GAME_MODE_HEROIC then
		add_nest(store, 580, 356, 6, 1, {
			[3] = {{13, 5, 3, 3}, {32, 5, 3, 3}}
		})
		add_nest(store, 814, 234, 1, 101, {
			[5] = {{40, 5, 2.5, 3}}
		})
	else
		add_nest(store, 580, 356, 6, 1, {
			[1] = {{58, 5, 2.5, 1}, {238, 5, 2.5, 1}, {325, 5, 2.5, 3}}
		})
		add_nest(store, 814, 234, 1, 101, {
			[1] = {{135, 5, 2.5, 1}, {238, 5, 2.5, 1}}
		})
		add_nest(store, 248, 490, 3, 57, {
			[1] = {{325, 5, 2.5, 0}}
		})
	end
	while not store.waves_finished or self.pending_hatches > 0 or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
