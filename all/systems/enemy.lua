local enemy = {}

enemy.name = "enemy"
local signal = require("lib.hump.signal")
local km = require("lib.klua.macros")
local P = require("path_db")
local U = require("utils")
local LU = require("level_utils")
local perf = require("dove_modules.perf.perf")
local GENS = require("generations.registry")

function enemy:init(store)
	local storage = require("all.storage")
	require("lib.klua.table")
	-- enemy index
	store.enemies = {}
	store.enemy_count = 0

	-- seen_tracker
	local slot = storage:load_slot()
	store.seen = slot.seen and slot.seen or {}
	store.seen_dirty = nil
	self.encyclopedia_map = table.deepclone(GENS.encyclopedia_map)

	-- spatial index
	package.loaded["spatial_index"] = nil
	store.enemy_spatial_index = require("spatial_index")

	-- 每个关卡可能有不同的地图尺寸；实体插入前按世界边界重建空间索引
	-- 没有声明 map_size 的关卡会使用默认 1024x768
	store.enemy_spatial_index.rebuild(LU.get_spatial_bounds(store))

	store.enemy_spatial_index.set_entities(store.enemies)
	store.enemy_spatial_index.gc_locked(store)

	local seek = require("seek")

	seek.set_id_arrays(store.enemy_spatial_index.get_id_arrays())
	seek.set_grid_params(store.enemy_spatial_index.get_grid_params())
	seek.set_entities(store.enemies)
end

function enemy:on_insert_unconditional(entity, store)
	if entity.enemy then
		-- enemy insert chores
		store.enemies[entity.id] = entity
		if not entity.health.patched then
			if store.level_difficulty == DIFFICULTY_IMPOSSIBLE and store.wave_group_number > 6 then
				if store.wave_group_number <= 15 then
					entity.health.hp_max = entity.health.hp_max * (1 + (store.wave_group_number - 6) * 0.0167)
				else
					entity.health.hp_max = entity.health.hp_max * 1.15
				end
			end

			entity.health.hp = entity.health.hp_max
			entity.health.patched = true
		end

		if entity.enemy.lives_cost == 20 and store.game_gui then
			store.game_gui:set_boss(entity)
		end

		store.enemy_count = store.enemy_count + 1

		-- seen_tracker
		if self.encyclopedia_map[entity.template_name] and not entity.ignore_seen_tracker then
			signal.emit("wave-notification", "icon", entity.template_name)
			U.mark_seen(store, entity.template_name)
		end

		-- spatial index
		store.enemy_spatial_index.insert_entity(entity)
	end
end

--- 移除带 enemy 组件的实体时，调用方须保证它仍在 store.enemies 和敌方空间索引中。
--- 策反会保留 enemy 组件，且策反标记先于移出索引生效。延迟替换单位的技能须在结算时排除已进入策反流程的目标。
function enemy:on_remove_unconditional(entity, store)
	if entity.enemy then
		-- spatial index
		store.enemy_spatial_index.remove_entity(entity)

		-- enemy index
		store.enemies[entity.id] = nil
		store.enemy_count = store.enemy_count - 1
	end
end

function enemy:on_update(dt, ts, store)
	perf.start("enemy")
	for _, e in pairs(store.enemies) do
		-- delete after death
		local h = e.health

		if h.hp <= 0 and not h.dead and not h.ignore_damage then
			h.hp = 0
			h.dead = true
			h.death_ts = ts

			if e.render then
				h.fading_after = ts + h.dead_lifetime - 0.4
			else
				h.delete_after = ts + h.dead_lifetime
			end

			if e.health_bar then
				e.health_bar.hidden = true
			end

			store.player_gold = store.player_gold + e.enemy.gold
		end

		if not h.dead then
			h.last_damage_types = 0
		elseif not h.ignore_delete_after then
			if h.fading_after and ts > h.fading_after then
				local progress = (ts - h.fading_after) / 0.4

				if progress >= 1.0 then
					simulation:queue_remove_entity(e)
				else
					local sprites = e.render.sprites
					if not h._fade_init_alphas then
						h._fade_init_alphas = {}
						for i = 1, #sprites do
							h._fade_init_alphas[i] = sprites[i].alpha
						end
					end
					for i = 1, #sprites do
						sprites[i].alpha = h._fade_init_alphas[i] * (1 - progress)
					end
				end
			elseif h.delete_after and ts > h.delete_after then
				simulation:queue_remove_entity(e)
			end
		end

		-- goal_line
		local node_index = e.nav_path.ni
		local pi = e.nav_path.pi
		local end_node = P.path_end_node[pi] or #P.paths[pi]

		if end_node <= node_index and not P.path_connections[pi] and e.enemy.remove_at_goal_line then
			local handlers = store.event_handlers and store.event_handlers[SYSTEM_EVENT_ENEMY_REACHED_GOAL]

			if handlers then
				for _, ev in pairs(handlers) do
					ev.on_event(store.entities[ev.entity_id], store, ev.name, e)
				end
			end

			signal.emit("enemy-reached-goal", e)
			store.lives = km.clamp(-1000000, 1000000, store.lives - e.enemy.lives_cost)
			store.player_gold = store.player_gold + e.enemy.gold
			simulation:queue_remove_entity(e)
		end
	end

	store.enemy_spatial_index.on_update(dt)
	perf.stop("enemy")
end

return enemy
