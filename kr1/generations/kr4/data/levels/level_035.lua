local HEROES = require("heroes.registry")
local LU = require("level_utils")
local P = require("path_db")
local U = require("utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local level = {}

function level:init(store)
	if store.level_mode == GAME_MODE_HEROIC then
		for _, item in ipairs(self.data.entities_list) do
			if item["tower.holder_id"] == "1" then
				item.pos = V.v(348, 325)
			end
		end
	end
	HEROES:ensure_template("hero_isfet")
	self.awaiting_boss = store.level_mode == GAME_MODE_CAMPAIGN
end

function level:update(store)
	HEROES:ensure_animations("hero_isfet")
	SU.insert_sprite(store, "decal_kr4_hh_malagar", V.v(74, 574))
	if store.level_mode == GAME_MODE_IRON then
		local slots = {
			["1"] = true,
			["3"] = true,
			["10"] = true,
			["11"] = true
		}
		for _, e in pairs(store.entities) do
			if e.tower_holder and slots[e.tower.holder_id] then
				simulation:queue_remove_entity(e)
				local tomb = SU.insert_sprite(store, "tower_kr4_035_sarcophagus", V.v(e.pos.x, e.pos.y - 11))
				tomb.tower_action.cost = 35
				tomb.tower.default_rally_pos = e.tower.default_rally_pos
				tomb.tower.holder_id, tomb.ui.nav_mesh_id = e.tower.holder_id, e.ui.nav_mesh_id
			end
		end
		local holder = SU.insert_sprite(store, "tower_holder_kr4_sandstorm", V.v(596, 350))
		holder.tower.default_rally_pos = V.v(598, 350)
		holder.tower.holder_id, holder.ui.nav_mesh_id = "14", "14"
	else
		local tomb = SU.insert_sprite(store, "tower_kr4_035_sarcophagus", V.v(588, 350))
		tomb.tower.default_rally_pos = V.v(598, 350)
		tomb.tower.holder_id, tomb.ui.nav_mesh_id = "14", "14"
	end
	if self.awaiting_boss then
		SU.insert_sprite(store, "decal_kr4_035_shatra", V.v(511, 620))
	else
		SU.insert_sprite(store, "decal_kr4_035_dafpunk_goblins", V.v(511, 620))
	end
	while not store.waves_finished or LU.has_alive_enemies(store) or self.awaiting_boss do
		local ts = store.tick_ts
		for _, e in pairs(store.enemies) do
			local np = e.nav_path
			if e.tunnel_exit then
				if ts >= e.tunnel_exit then
					e.tunnel_exit = nil
					np.ni = 276
					local pos = P:node_pos(1, np.spi, 276)
					e.pos.x, e.pos.y = pos.x, pos.y
					U.set_destination(e, P:next_entity_node(e, store.tick_length))
					U.sprites_show(e, nil, nil, true)
					SU.stun_dec(e)
					e.health_bar.hidden = false
				end
			elseif np.pi == 1 and np.ni >= 74 and np.ni <= 275 and not e.health.dead and not e.swallowed then
				e.tunnel_exit = ts + 0.5
				SU.stun_inc(e)
				U.sprites_hide(e, nil, nil, true)
				e.health_bar.hidden = true
			end
		end
		coroutine.yield()
	end
end

return level
