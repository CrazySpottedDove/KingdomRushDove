local E = require("entity_db")
local LU = require("level_utils")
local P = require("path_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local simulation = require("simulation")

local level = {
	tunnels = {}
}

local incursions = {
	{3, 6, 2, 36},
	{5, 6, 1, 20},
	{5, 26, 2, 36},
	{7, 4, 2, 60},
	{7, 20, 1, 26},
	{10, 4, 1, 26},
	{10, 20, 2, 36},
	{10, 36, 1, 70},
	{12, 4, 2, 60},
	{12, 20, 1, 26},
	{14, 4, 1, 26},
	{14, 20, 2, 36},
	{14, 36, 1, 70},
	{15, 4, 1, 26},
	{15, 20, 2, 36},
	{15, 36, 1, 70}
}

local function y_alleria_arrive(store, circle_delay)
	local pos = V.v(487, 387)
	SU.insert_sprite(store, "decal_kr4_014_alleria_circle", pos)
	if circle_delay > 0 then
		U.y_wait_unconditional(store, circle_delay)
	end
	SU.insert_sprite(store, "fx_kr4_014_alleria_leaves", pos)
	local alleria = SU.insert_sprite(store, "decal_kr4_014_alleria", pos)
	U.y_animation_play_default(alleria, "in", true, store.tick_ts)
	U.animation_start_default(alleria, "idle", nil, store.tick_ts, true)
	return alleria
end

function level.y_alleria_depart(store, alleria)
	U.animation_start_default(alleria, "death", nil, store.tick_ts, false)
	U.y_wait_unconditional(store, 13 / FPS)
	alleria.render.sprites[2].hidden = true
	SU.insert_sprite(store, "fx_kr4_014_alleria_leaves", alleria.pos)
	U.y_animation_wait_default(alleria)
	simulation:queue_remove_entity(alleria)
end

function level:update(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		if not store.restarted then
			signal.emit("hide-gui")
			signal.emit("start-cinematic")
			coroutine.yield()
			for _, tower in pairs(store.towers) do
				if tower.template_name == "spider_nest" then
					while tower.laid == 0 or tower.laying do
						coroutine.yield()
					end
				end
			end
			U.y_wait_unconditional(store, 0.8)
			local alleria = y_alleria_arrive(store, 0.4)
			U.y_wait_unconditional(store, 0.5)
			alleria.taunts.shoutbox.duration = 2.5
			for i = 1, alleria.taunts.sets.intro.end_idx do
				SU.y_show_taunt_set(store, alleria.taunts, "intro", i, alleria.pos, alleria.taunts.shoutbox.duration, true)
			end
			U.y_wait_unconditional(store, 0.5)
			level.y_alleria_depart(store, alleria)
			signal.emit("end-cinematic")
			signal.emit("show-gui")
		end

		signal.emit("wave-notification", "view", "TOWER_TWILIGHT_ELVES_BARRACK")
		local wave, started = 0, 0
		for _, event in ipairs(incursions) do
			while true do
				if wave ~= store.wave_group_number then
					wave, started = store.wave_group_number, store.tick_ts
				end
				if wave > event[1] or wave == event[1] and store.tick_ts - started >= event[2] then
					break
				end
				coroutine.yield()
			end

			if wave == event[1] then
				local enemy = E:create_entity("enemy_alleria")
				enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = event[3], 1, event[4]
				enemy.pos = P:node_pos(event[3], 1, event[4])
				simulation:queue_insert_entity(enemy)
			end
		end
	end

	while not store.waves_finished or LU.has_alive_enemies(store) or #self.tunnels[3].picked_enemies > 0 or #self.tunnels[4].picked_enemies > 0 do
		coroutine.yield()
	end

	if store.level_mode == GAME_MODE_CAMPAIGN then
		signal.emit("hide-gui")
		signal.emit("start-cinematic")
		local alleria = y_alleria_arrive(store, 0)
		U.y_animation_play_default(alleria, "cutscene", nil, store.tick_ts)
		SU.y_show_taunt_set(store, alleria.taunts, "ending", 1, alleria.pos, nil, true)
		local cage = SU.insert_sprite(store, "decal_kr4_014_cage", alleria.pos)
		U.y_animation_play_default(cage, "in", nil, store.tick_ts)
		U.y_animation_play_default(cage, "loop", nil, store.tick_ts)
		signal.emit("end-cinematic")
	end
end

return level
