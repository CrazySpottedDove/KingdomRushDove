local E = require("entity_db")
local LU = require("level_utils")
local winter = {}

function winter:init(store)
	self.trembling = 0
	local challenge = store.level_mode ~= GAME_MODE_CAMPAIGN
	local waves = challenge and self.data.challenge_ice_waves or self.data.ice_waves
	if challenge then
		E:get_template("mercenary_troll_hunter_spear").unit.price = 20
		E:get_template("mercenary_troll_hunter_axe").unit.price = 40
	end
	for _, item in ipairs(self.data.entities_list) do
		local wave = waves[item["tower.holder_id"]]
		if wave then
			item.template = "tower_holder_kr4_winter"
			item.wake_wave = wave
		end
	end
end

function winter:update(store)
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return winter
