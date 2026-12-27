local LU = require("level_utils")
local SU = require("script_utils")
local U = require("utils")
local S = require("sound_db")
local signal = require("lib.hump.signal")
local simulation = require("simulation")
local V = require("lib.klua.vector")

local level = {}

local portals = {
	[3] = {{3, "enemy_footman"}, {5, "enemy_footman"}, {7, "enemy_footman"}},
	[6] = {{3, "enemy_elite_footman"}, {5, "enemy_elite_footman"}, {7, "enemy_elite_footman"}},
	[12] = {{8, "enemy_elven_warrior"}, {10, "enemy_elven_warrior"}, {12, "enemy_elven_warrior"}, {22, "enemy_arcane_magus"}, {24, "enemy_arcane_magus"}}
}

local explosions = {
	{1.1, 532, 412},
	{1.3, 443, 409},
	{1.57, 498, 435},
	{1.8, 449, 502},
	{2.03, 509, 501},
	{2.17, 532, 412},
	{2.27, 443, 409},
	{2.37, 499, 435},
	{2.47, 453, 502},
	{2.57, 510, 501},
	{2.63, 532, 412},
	{2.67, 476, 394},
	{2.67, 424, 411},
	{2.67, 509, 501},
	{2.7, 498, 435},
	{2.7, 463, 452},
	{2.7, 459, 502}
}

local smoke = {V.v(409, 379), V.v(475, 376), V.v(527, 372), V.v(417, 439), V.v(465, 454), V.v(528, 451), V.v(563, 409)}

local function y_dialog(store, magnus, name, pos)
	for i = 1, magnus.taunts.sets[name].end_idx do
		SU.y_show_taunt_set(store, magnus.taunts, name, i, pos, nil, true)
	end
end

function level:update(store)
	local magnus
	if store.level_mode == GAME_MODE_CAMPAIGN then
		magnus = SU.insert_sprite(store, "decal_kr4_015_magnus", V.v(487, 372))
		magnus.cauldron = SU.insert_sprite(store, "decal_kr4_015_cauldron", V.v(120, 331))
		SU.insert_sprite(store, "decal_kr4_015_toad", V.v(794, 602))
		magnus.houses = {}
		for i, cfg in ipairs({{
			wave = 6,
			delay = 14,
			pos = V.v(589, 642),
			path = 1,
			node = 111 + 10 + 1
		}, {
			wave = 10,
			delay = 14,
			pos = V.v(303, 138),
			path = 2,
			node = 89 + 25 + 1
		}, {
			wave = 14,
			delay = 25,
			pos = V.v(689, 138),
			path = 2,
			node = 139 + 15 + 1,
			flip = true
		}}) do
			cfg.decal = SU.insert_sprite(store, "decal_kr4_015_house", cfg.pos, cfg.flip)
			magnus.houses[i] = cfg
		end
		if not store.restarted then
			coroutine.yield()
			signal.emit("hide-gui")
			signal.emit("start-cinematic")
			U.y_wait_unconditional(store, 0.6)
			U.y_animation_play_default(magnus, "open", nil, store.tick_ts)
			U.animation_start_default(magnus, "idle", nil, store.tick_ts, true)
			U.y_wait_unconditional(store, 0.4)
			y_dialog(store, magnus, "intro")
			U.y_wait_unconditional(store, 0.75)
			signal.emit("end-cinematic")
			signal.emit("show-gui")
		else
			U.animation_start_default(magnus, "idle", nil, store.tick_ts, true)
		end
		signal.emit("wave-notification", "view", "TOWER_ROTTEN_FOREST_TOWER_WICKED_SISTERS")
		for _, wave in ipairs({3, 6, 12}) do
			while store.wave_group_number < wave do
				coroutine.yield()
			end
			local portal = SU.insert_sprite(store, "controller_kr4_015_portal", V.v(553, 105))
			portal.spawns = portals[wave]
		end
	end

	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end

	if magnus then
		while not magnus.finished do
			coroutine.yield()
		end
		signal.emit("hide-gui")
		signal.emit("start-cinematic")
		local ts = store.tick_ts
		local last_sound = ts
		for _, event in ipairs(explosions) do
			U.y_wait_unconditional(store, ts + event[1] - store.tick_ts)
			SU.insert_sprite(store, "fx_kr4_015_explosion", V.v(event[2], event[3]))
			if store.tick_ts - last_sound > 0.2 then
				S:queue("BombExplosionSound")
				last_sound = store.tick_ts
			end
		end
		simulation:queue_remove_entity(magnus)
		SU.insert_sprite(store, "decal_kr4_015_ruins", magnus.pos)
		for _, pos in ipairs(smoke) do
			SU.insert_sprite(store, "decal_kr4_015_smoke", pos, false, -math.random())
		end
		U.y_wait_unconditional(store, 0.8)
		y_dialog(store, magnus, "ending", V.v(496, 470))
		local cage = SU.insert_sprite(store, "decal_kr4_015_cage", V.v(496, 424))
		U.y_animation_play_default(cage, "in", nil, store.tick_ts)
		U.y_animation_play_default(cage, "loop", nil, store.tick_ts)
		signal.emit("end-cinematic")
	end
end

return level
