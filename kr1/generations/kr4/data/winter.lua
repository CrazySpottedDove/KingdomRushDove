local E = require("entity_db")
local LU = require("level_utils")
local winter = {}

function winter:init(store)
	self.trembling = 0
	local challenge = store.level_mode ~= GAME_MODE_CAMPAIGN
	if challenge then
		E:get_template("mercenary_troll_hunter_spear").unit.price = 20
		E:get_template("mercenary_troll_hunter_axe").unit.price = 40
	end
	local items = self.data.entities_list
	for i = #items, 1, -1 do
		local item = items[i]
		local block = self.data.ice_blocks[item["tower.holder_id"]]
		if block then
			if store.level_mode == GAME_MODE_IRON then
				table.remove(items, i)
			else
				item.template = "tower_holder_kr4_winter"
				item.wake_wave = challenge and block.heroic_wave or block.wave
				item["tower_action.cost"] = challenge and 100 or 200
				item.pi = challenge and block.heroic_pi or block.pi
				item.ni = block.ni
			end
		end
	end
end

function winter:update(store)
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return winter
