local E = require("entity_db")
local LU = require("level_utils")
local P = require("path_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")
local halloween = {}

function halloween:update(store)
	local roots_ts = {}
	for _, tower in pairs(store.towers) do
		if tower.template_name == "holder_roots_lands_blocked" then
			roots_ts[tower.tower.holder_id] = 0
		end
	end
	local aura_ts = 0
	while not store.waves_finished or LU.has_alive_enemies(store) or self.awaiting_boss do
		local ts = store.tick_ts
		if ts >= aura_ts and store.wave_group_number > 0 then
			for _, tower in pairs(store.towers) do
				local id = tower.tower.holder_id
				local due = roots_ts[id]
				if due and not tower.pending_removal and not tower.rooted and (tower.tower.type == "holder" or tower.tower.can_be_mod) then
					if due == 0 then
						roots_ts[id] = ts + math.random(15, 25)
					elseif ts >= due then
						roots_ts[id] = 0
						if tower.tower_holder then
							LU.insert_tower(store, "holder_roots_lands_blocked", "kr4_wasteland", tower.pos, tower.tower.default_rally_pos, 0, id)
							simulation:queue_remove_entity(tower)
						else
							tower.rooted = true
							local roots = SU.insert_sprite(store, "decal_kr4_roots", tower.pos)
							roots.target = tower
						end
					end
				end
			end
		end
		for _, enemy in pairs(store.enemies) do
			if enemy.health.dead then
				if not enemy.death_heal_applied then
					enemy.death_heal_applied = true
					for _, ally in pairs(store.enemies) do
						if ally.death_heal and not ally.health.dead and V.dist(enemy.pos.x, enemy.pos.y, ally.pos.x, ally.pos.y) <= 250 then
							U.heal(ally, ally.death_heal)
							if ally.template_name == "enemy_haunted_skeleton" then
								local mod = E:create_entity("mod_kr4_haunted_skeleton")
								mod.modifier.target_id = ally.id
								mod.modifier.source_id = enemy.id
								simulation:queue_insert_entity(mod)
								SU.insert_sprite(store, "fx_kr4_haunted_skeleton", ally.pos).pos = ally.pos
							end
						end
					end
				end
			elseif enemy.template_name == "enemy_bone_carrier" and ts >= aura_ts and enemy.enemy.can_do_magic then
				local targets = U.find_enemies_in_range(store, enemy.pos, 0, 150, F_MOD, 0, function(e)
					return e.template_name == "enemy_haunted_skeleton"
				end)
				if targets then
					for i = 1, math.min(6, #targets) do
						local target = targets[i]
						if target.bone_buff and store.entities[target.bone_buff.id] then
							target.bone_buff.modifier.ts = ts
						else
							local mod = E:create_entity("mod_kr4_bone_carrier")
							mod.modifier.target_id = target.id
							mod.modifier.source_id = enemy.id
							target.bone_buff = mod
							simulation:queue_insert_entity(mod)
						end
					end
				end
			end
			local np = enemy.nav_path
			if self.tunnel and np.pi == 3 and np.ni >= 97 and np.ni < 114 and not enemy.health.dead then
				if not enemy.tunnel_exit then
					enemy.tunnel_exit = ts + 0.5
					SU.stun_inc(enemy)
					U.sprites_hide(enemy, nil, nil, true)
					enemy.health_bar.hidden = true
				elseif ts >= enemy.tunnel_exit then
					enemy.tunnel_exit = nil
					np.ni = 114
					local pos = P:node_pos(np.pi, np.spi, np.ni)
					enemy.pos.x, enemy.pos.y = pos.x, pos.y
					U.set_destination(enemy, P:next_entity_node(enemy, store.tick_length))
					SU.stun_dec(enemy)
					U.sprites_show(enemy, nil, nil, true)
					enemy.health_bar.hidden = false
				end
			end
		end
		if ts >= aura_ts then
			aura_ts = ts + 0.15
		end
		coroutine.yield()
	end
end

return halloween
