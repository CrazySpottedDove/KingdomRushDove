local shoutbox = require("shoutbox")
local signal = require("lib.hump.signal")
local E = require("entity_db")
local S = require("sound_db")
local U = require("utils")
local LU = require("level_utils")
local V = require("lib.klua.vector")
local v = V.v
local P = require("path_db")
local W = require("wave_db")
local storage = require("all.storage")
local GR = require("grid_db")
require("all.constants")
local level = {}
function level:preprocess(store)
	return
end
function level:load(store)
	return
end
function level:update(store)
	if not store.main_hero and not store.level.locked_hero and not store.level.manual_hero_insertion then
		LU.insert_hero(store)
	end
	for i = 1, 7 do
		P:add_invalid_range(i, 0, 7, nil)
	end
	for i = 8, 15 do
		P:add_invalid_range(i, 0, 7)
	end
	P:add_invalid_range(17, 0, 7)
	for i = 18, 22 do
		P:add_invalid_range(i, 0, 7, nil)
	end
	if store.level_mode == GAME_MODE_CAMPAIGN then
		self.bossfight_ended = false
		local boss_controller
		for _, e in pairs(store.entities) do
			if e.template_name == "controller_stage_39_boss" then
				boss_controller = e
				break
			end
		end
		U.mark_seen(store, "controller_stage_39_boss")
		if not store.restarted and not main.params.skip_cutscenes and store.main_hero then
			local fly_hero = U.flag_has(store.main_hero.vis.flags, F_FLYING)
			store.main_hero.render.sprites[1].flip_x = true
			signal.emit("show-curtains")
			signal.emit("hide-gui")
			signal.emit("start-cinematic")
			signal.emit("pan-zoom-camera", 1, v(530, 1000), 1.18)
			U.y_wait_unconditional(store, 1.5)
			if fly_hero then
				shoutbox.show(store, {
					text_key = "TAUNT_LVL39_INTRO_01",
					pos = vec_2(809, 435),
					dialog = {255, 190, 20, 255}
				})
			else
				shoutbox.show(store, {
					text_key = "TAUNT_LVL39_INTRO_01",
					pos = vec_2(809, 365),
					dialog = {255, 190, 20, 255}
				})
			end
			U.y_wait_unconditional(store, 4.5)
			boss_controller.do_taunt = "TAUNT_LVL39_BOSS_INTRO_01"
			U.y_wait_unconditional(store, 3)
			signal.emit("hide-curtains")
			signal.emit("show-gui")
			signal.emit("end-cinematic", true)
		end
		while not store.waves_finished or LU.has_alive_enemies(store) do
			coroutine.yield()
		end
		boss_controller.start = true
		while not self.bossfight_ended do
			coroutine.yield()
		end
		signal.emit("boss_fight_end")
		U.y_wait_unconditional(store, 1)
		signal.emit("fade-out", 1)
		store.waves_finished = true
		store.level.run_complete = true
	end
end
return level
