local E = require("entity_db")
local LU = require("level_utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local level = {}

function level:update(store)
	SU.insert_sprite(store, "decal_kr4_hh_malagar", V.v(732, 685))
	SU.insert_sprite(store, "decal_kr4_033_blacksmith", V.v(551, 90))
	if store.level_mode == GAME_MODE_CAMPAIGN then
		SU.insert_sprite(store, "decal_kr4_033_coyote", V.v(905, 384))
	end
	local slots = {}
	for _, e in pairs(store.entities) do
		if e.tower_holder then
			slots[tonumber(e.tower.holder_id)] = e
		end
	end
	local iron = store.level_mode == GAME_MODE_IRON
	if iron then
		simulation:queue_remove_entity(slots[1])
	end
	for i, p in ipairs({{564, 523, 543, 469}, {398, 494, 439, 437}, {684, 563, 710, 490}}) do
		local holder = E:create_entity("tower_holder_kr4_sandstorm")
		holder.pos = V.v(p[1], p[2])
		holder.tower.default_rally_pos = V.v(p[3], p[4])
		holder.ui.nav_mesh_id, holder.tower.holder_id = tostring(i + 10), tostring(i + 10)
		if store.level_mode == GAME_MODE_HEROIC then
			simulation:queue_insert_entity(holder)
		else
			slots[i + 10] = holder
		end
	end
	if store.level_mode ~= GAME_MODE_HEROIC then
		local cannon = SU.insert_sprite(store, "tower_kr4_033_cannon", V.v(165, 525))
		cannon.targets = {}
		for i, id in ipairs(iron and {5, 8, 11, 3, 6, 7, 9, 10, 12, 13} or {11, 12, 13}) do
			local holder = slots[id]
			if id <= 10 then
				simulation:queue_remove_entity(holder)
			end
			local unit = SU.insert_sprite(store, i <= (iron and 3 or 2) and "decal_kr4_hh_archer" or "decal_kr4_033_barrack", holder.pos)
			unit.holder = holder
			cannon.targets[i] = unit
		end
	end
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
