local LU = require("level_utils")
local U = require("utils")

local level = {}

function level:update(store)
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end

	U.y_wait(store, 2)
end

return level
