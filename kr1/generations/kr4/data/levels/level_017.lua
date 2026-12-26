local E = require("entity_db")
local GR = require("grid_db")
local LU = require("level_utils")
local P = require("path_db")
local RU = require("all.rally_utils")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local configer = require("dove_modules.configer")
local signal = require("lib.hump.signal")
local simulation = require("simulation")

local level = {}

local function load_castle_paths(store)
	local name = store.level_file or store.level_name

	GR:load_file(LU.resolve_level_file(store, name, "_castle_grid.lua"))
	P:load_file(LU.resolve_level_file(store, name, "_castle_paths.lua"), store.visible_coords)
	if configer.config().enabled and configer.config().reverse_path then
		P:reverse_all_paths()
	end
end

function level:init(store)
	if store.level_mode ~= GAME_MODE_CAMPAIGN then
		load_castle_paths(store)
	end
end

function level:on_wave_end(store, wave)
	if wave ~= 8 or store.level_mode ~= GAME_MODE_CAMPAIGN then
		return
	end

	while LU.has_alive_enemies(store) do
		coroutine.yield()
	end

	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	S:queue("stage_kr4_017_walldestruction")
	for _, y in ipairs({213, 347, 508, 630}) do
		SU.insert_sprite(store, "fx_kr4_017_wall_smoke", V.v(988, y))
	end
	U.y_wait_unconditional(store, 0.6)
	signal.emit("fade-out", 0.5)
	U.y_wait_unconditional(store, 0.6)

	local castle = self.data.castle
	local towers, units = {}, {}
	load_castle_paths(store)
	self.locations = {}
	self.nav_mesh = castle.nav_mesh
	self.custom_spawn_pos = castle.custom_spawn_pos

	for _, e in pairs(store.entities) do
		if e.exterior then
			simulation:queue_remove_entity(e)
		elseif e.tower and e.tower.holder_id then
			if e.tower_holder then
				simulation:queue_remove_entity(e)
			else
				towers[e.tower.holder_id] = e
			end
		elseif (e.hero or e.reinforcement) and e.nav_grid and e.nav_rally then
			e.pos:set(963, 537)
			units[#units + 1] = e
		end
	end
	RU.apply_group_rally(units, 963, 537)
	LU.insert_entities(store, castle.entities_list, true)
	coroutine.yield()

	local swaps = {}
	for _, item in ipairs(castle.entities_list) do
		local tower = towers[item.exterior_holder]
		if tower then
			local swap = E:create_entity("controller_kr4_017_tower_swap")
			swap.tower_1 = tower
			swap.tower_2 = store.entities[item._id]
			simulation:queue_insert_entity(swap)
			swaps[#swaps + 1] = swap
		end
	end
	coroutine.yield()
	for _, swap in ipairs(swaps) do
		while store.entities[swap.id] do
			coroutine.yield()
		end
		simulation:queue_remove_entity(swap.tower_2)
	end

	signal.emit("fade-in", 0.5)
	U.y_wait_unconditional(store, 0.5)
	signal.emit("end-cinematic")
	signal.emit("show-gui")
end

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		while store.wave_group_number < store.wave_group_total do
			coroutine.yield()
		end
		local boss
		repeat
			coroutine.yield()
			for _, enemy in pairs(store.enemies) do
				if enemy.template_name == "enemy_mega_knight" then
					boss = enemy
					break
				end
			end
		until boss or store.waves_finished

		if boss then
			S:queue("MusicBossFight_kr4_017")
			signal.emit("boss_fight_start", boss)
			while store.entities[boss.id] and not boss.health.dead do
				coroutine.yield()
			end
			signal.emit("boss_fight_end")
			if boss.health.dead then
				store.force_next_wave = true
				U.y_wait_unconditional(store, 2)
				signal.emit("boss-killed", boss)
			end
		end
	end

	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
