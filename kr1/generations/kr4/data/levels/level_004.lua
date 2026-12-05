local LU = require("level_utils")
local level = {}
function level:init(store)
	self.pending_trolleys = 0
	self.trolley_schedule_finished = false
end
function level:update(store)
	while not store.waves_finished or not self.trolley_schedule_finished or self.pending_trolleys > 0 or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end
return level
