local LU = require("level_utils")
local P = require("path_db")
local U = require("utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")

local level = {}

function level:init(store)
	if store.level_mode == GAME_MODE_IRON then
		for _, item in ipairs(self.data.entities_list) do
			if item["tower.holder_id"] == "3" then
				item.pos = V.v(440, 316)
			elseif item["tower.holder_id"] == "5" then
				item.pos = V.v(468, 592)
				item["tower.default_rally_pos"] = V.v(352, 593)
			end
		end
	end
end

function level:update(store)
	SU.insert_sprite(store, "decal_kr4_ambar_dino", V.v(-15, 140))
	SU.insert_sprite(store, "decal_kr4_stage30_miner_1", V.v(768, 628))
	SU.insert_sprite(store, "decal_kr4_stage30_miner_2", V.v(668, 589))
	for _, p in ipairs({{59, 629, 90}, {466, 714, 180}, {779, 724, 90}, {926, 606, 0}, {687, 135, 45}}) do
		local e = SU.insert_sprite(store, "decal_kr4_demogorgon", V.v(p[1], p[2]))
		e.render.sprites[1].r = math.rad(-p[3])
	end
	for _, p in ipairs({{182, 660, 0.4}, {143, 742, 0.35, true}, {429, 717, 0.3, true}, {582, 718, 0.3, true}, {749, 674, 0.45}, {885, 707, 0.45, true}, {27, 98, 0.45}}) do
		local e = SU.insert_sprite(store, "decal_kr4_stage30_special_shine", V.v(p[1], p[2]), p[4])
		e.render.sprites[1].scale = V.v(p[3], p[3])
	end
	self.nests = {}
	self.pending_hatches = 0
	if store.level_mode == GAME_MODE_IRON then
		local plant = SU.insert_sprite(store, "decal_kr4_carnivorous_plant_def", V.v(310, 339))
		plant.centers = {{127, 85, 2, 138}, {134, -108, 3, 131}}
		plant = SU.insert_sprite(store, "decal_kr4_carnivorous_plant_def", V.v(535, 372))
		plant.centers = {{110, 107, 2, 101}, {125, -73, 3, 106}}
		plant.active_waves = {}
		plant = SU.insert_sprite(store, "decal_kr4_carnivorous_plant_def", V.v(763, 375))
		plant.centers = {{100, 78, 2, 63}, {134, -99, 3, 64}}
		plant = SU.insert_sprite(store, "decal_kr4_carnivorous_plant_def", V.v(436, 551))
		plant.centers = {{118, -43, 4, 22}}
	else
		local plant = SU.insert_sprite(store, "decal_kr4_carnivorous_plant_def", V.v(475, 345))
		plant.centers = {{68, 160, 2, 106}, {151, -41, 3, 116}}
		plant.active_waves = {5, 8, 15}
		plant = SU.insert_sprite(store, "decal_kr4_carnivorous_plant_def", V.v(763, 375))
		plant.centers = {{100, 78, 2, 66}, {134, -99, 3, 76}}
		plant.active_waves = {4, 7, 8, 10, 13, 14, 15}
		local nest = SU.insert_sprite(store, "decal_kr4_dino_nest_bottom", V.v(517, 605))
		nest.spawn_pos = nest.pos
		nest.pi, nest.ni = 4, 33
		nest.waves = store.level_mode == GAME_MODE_CAMPAIGN and {
			[2] = {{20, 3, 5, 1}},
			[11] = {{2, 5, 2.5, 1}, {40, 5, 2.5, 1}}
		} or {
			[1] = {{10, 3, 5, 1}, {25, 3, 5, 1}, {40, 3, 5, 1}}
		}
		self.nests[1] = nest
	end
	while not store.waves_finished or self.pending_hatches > 0 or LU.has_alive_enemies(store) do
		local ts = store.tick_ts
		for _, e in pairs(store.enemies) do
			local np = e.nav_path
			if e.tunnel_exit then
				if ts >= e.tunnel_exit then
					e.tunnel_exit = nil
					np.pi, np.ni = 4, 8
					local pos = P:node_pos(4, np.spi, 8)
					e.pos.x, e.pos.y = pos.x, pos.y
					U.set_destination(e, P:next_entity_node(e, store.tick_length))
					U.sprites_show(e, nil, nil, true)
					SU.stun_dec(e)
					e.health_bar.hidden = false
				end
			elseif np.pi == 1 and np.ni >= 95 and np.ni <= 110 and not e.health.dead and not e.swallowed then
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
