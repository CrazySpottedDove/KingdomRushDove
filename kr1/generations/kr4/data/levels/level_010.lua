local LU = require("level_utils")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local simulation = require("simulation")

local level = {
	init = require("kr1.generations.kr4.frozen_north")
}

function level:update(store)
	local viking
	if store.level_mode == GAME_MODE_CAMPAIGN then
		viking = SU.insert_sprite(store, "decal_kr4_010_viking", V.v(518, 619))
		viking.taunts.next_ts = store.tick_ts + math.random(viking.taunts.delay_min, viking.taunts.delay_max)
		signal.emit("wave-notification", "view", "TOWER_SPIRIT_MAUSOLEUM")
	end

	while not store.waves_finished or self.releasing_draugr or LU.has_alive_enemies(store) do
		if viking and not store.waves_finished and store.tick_ts >= viking.taunts.next_ts then
			local taunts = viking.taunts
			SU.y_show_taunt_set(store, taunts, "battle", nil, viking.pos)
			taunts.next_ts = store.tick_ts + math.random(taunts.delay_min, taunts.delay_max)
		end
		coroutine.yield()
	end

	if viking then
		signal.emit("hide-gui")
		signal.emit("start-cinematic")
		local top = store.world_bounds.top
		local platform = V.v(402, 676)
		local game = store.game_gui.game
		local camera = game.camera
		local view = store.visible_coords
		if view.top < top - 1 or platform.x - 45 < view.left or viking.pos.x + 45 > view.right then
			local center_x = (viking.pos.x + platform.x) * 0.5
			U.y_ease_keys(store, {camera, camera}, {"x", "y"}, {camera.x, camera.y}, {center_x * game.game_scale, camera.wt + camera.wh / (2 * camera.zoom)}, 0.5, {"quad-out", "quad-out"}, function()
				camera:clamp()
				game:sync_visible_coords()
			end)
		end
		while viking.render.sprites[1].name == "attack" do
			coroutine.yield()
		end
		viking.render.sprites[1].z = Z_OBJECTS_COVERS + 1
		local pos = viking.pos
		local move_speed_factor = 0.75
		U.animation_start(viking, "walk", false, store.tick_ts, true, 1, true)
		U.y_ease_keys(store, {pos, pos}, {"x", "y"}, {pos.x, pos.y}, {467, 636}, 0.67 / move_speed_factor)
		U.y_ease_keys(store, {pos, pos}, {"x", "y"}, {pos.x, pos.y}, {platform.x, platform.y}, 0.95 / move_speed_factor)
		U.animation_start_default(viking, "idle", nil, store.tick_ts, true)
		local stairs = SU.insert_sprite(store, "decal_kr4_010_stairs", V.v(viking.pos.x, top))
		U.y_ease_key(store, stairs.pos, "y", top, viking.pos.y + 18, 0.4, "quad-in")
		U.animation_start_default(stairs, "idle", nil, store.tick_ts, true)
		U.animation_start(viking, "climb", false, store.tick_ts, true, 1, true)
		U.y_ease_key(store, viking.pos, "y", viking.pos.y, top + 24, 2 / move_speed_factor)
		simulation:queue_remove_entity(viking)
		U.y_ease_key(store, stairs.pos, "y", stairs.pos.y, top, 0.4, "quad-out")
		simulation:queue_remove_entity(stairs)
		signal.emit("end-cinematic")
	end
end

return level
