local P = require("path_db")
local LU = require("level_utils")
local U = require("utils")
local chino = {}

function chino:init(store)
	self.water = {}
	for pi in ipairs(P.paths) do
		self.water[pi] = {}
	end
	for _, segment in ipairs(self.data.water_segments) do
		local nodes = self.water[segment[1]]
		for ni = segment[2], segment[3] do
			nodes[ni] = segment
		end
	end
end

function chino:update(store)
	local next_tick = store.tick_ts
	while not store.waves_finished or LU.has_alive_enemies(store) do
		for _, enemy in pairs(store.enemies) do
			if enemy.wet_until and not enemy.health.dead then
				local np = enemy.nav_path
				enemy.water_zone = self.water[np.pi][np.ni] or (enemy.wet_until >= store.tick_ts and enemy.pool_id)
				if enemy.template_name == "enemy_nian" then
					local wet = enemy.water_zone
					if wet then
						U.heal(enemy, 5)
					end
					for i = 3, 4 do
						enemy.render.sprites[i].hidden = not wet
					end
				end
			end
		end
		next_tick = next_tick + 0.05
		U.y_wait_unconditional(store, next_tick - store.tick_ts)
	end
end

return chino
