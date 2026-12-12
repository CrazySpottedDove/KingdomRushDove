local LU = require("level_utils")
local level = {}

function level:init(store)
	self.manual_hero_insertion = false
end

function level:update(store)
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

function level:destroy()
end

return level
