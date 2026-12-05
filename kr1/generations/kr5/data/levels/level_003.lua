local signal = require("lib.hump.signal")
local E = require("entity_db")
local S = require("sound_db")
local U = require("utils")
local LU = require("level_utils")
local V = require("lib.klua.vector")
local P = require("path_db")
require("all.constants")
local level = {}
function level:load(store)
	P:deactivate_path(4)
end
function level:update(store)
	while store.wave_group_number < 1 do
		coroutine.yield()
	end
	if store.level_mode == GAME_MODE_CAMPAIGN then
		while store.wave_group_number < 3 do
			coroutine.yield()
		end
		P:activate_path(4)
	end
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end
return level
