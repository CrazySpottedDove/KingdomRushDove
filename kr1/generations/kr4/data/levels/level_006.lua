local LU = require("level_utils")
local level = {
	factory_finished = false
}

function level:update(store)
	while not store.waves_finished or not self.factory_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
