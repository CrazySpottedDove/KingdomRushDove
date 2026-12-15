local E = require("entity_db")
local U = require("utils")
local LU = require("level_utils")
local P = require("path_db")
local S = require("sound_db")
local signal = require("lib.hump.signal")
local v = require("lib.klua.vector").v
local phases = {{
	wave = 3,
	path = 3,
	side = "top",
	sound = "Stage22PathAboveBurn",
	masks = {3, 6}
}, {
	wave = 8,
	path = 5,
	side = "down",
	sound = "Stage22PathBelowBurn",
	masks = {1, 2}
}}
local level = {}

function level:init(store)
	self.manual_hero_insertion = false
end

local function spawn(store, name)
	local e = E:create_entity(name)
	e.pos = v(512, 384)
	for _, sprite in ipairs(e.render.sprites) do
		sprite.ts = store.tick_ts
	end
	simulation:queue_insert_entity(e)
	return e.id
end

local function enable_holders(holders, enabled)
	for _, holder in ipairs(holders) do
		holder.render.sprites[1].hidden = not enabled
		holder.tower.blocked = not enabled
		holder.ui.can_click = enabled
		holder.tower.can_hover = enabled
	end
end

function level:update(store)
	local elves = E:create_entity("controller_stage_222_elves")
	simulation:queue_insert_entity(elves)
	local campaign = store.level_mode == GAME_MODE_CAMPAIGN
	local masks, holders, archers = {}, {}, {}
	for _, e in pairs(store.entities) do
		local mask = e.template_name:match("^decal_stage_222_mask_(%d+)$")
		if mask then
			masks[tonumber(mask)] = e
		elseif e.tower_holder and (e.tower.holder_id == "12" or e.tower.holder_id == "13") then
			holders[#holders + 1] = e
		elseif e.template_name == "decal_stage_222_elf_archer" then
			archers[#archers + 1] = e
		end
	end
	if campaign then
		LU.insert_hero(store, "hero_stage_222_alleria", v(240, 450))
		signal.emit("wave-notification", "view", "TOWER_ELVEN_BARRACK")
		U.sprites_hide(masks[7])
		enable_holders(holders, false)
		for _, phase in ipairs(phases) do
			P:deactivate_path(phase.path)
		end
	end
	for _, phase in ipairs(phases) do
		local explosion_id
		if campaign then
			while store.wave_group_number < phase.wave or not store._waiting_all_enemies_died do
				coroutine.yield()
			end
			elves._appear_hold = true
			while store._waiting_all_enemies_died do
				coroutine.yield()
			end
			explosion_id = spawn(store, "fx_stage_222_path_explosion_" .. phase.side)
			S:queue("EnemyTwilightStormcallerTeleport")
			U.y_wait(store, U.fts(phase.path == 3 and 76 or 66))
			S:queue(phase.sound)
			if phase.path == 5 then
				U.y_wait(store, U.fts(6))
			end
		end
		for _, idx in ipairs(phase.masks) do
			masks[idx].tween.ts = store.tick_ts
			masks[idx].tween.disabled = false
		end
		for _, archer in ipairs(archers) do
			if archer.hide_at_wave == phase.wave + 1 then
				simulation:queue_remove_entity(archer)
			end
		end
		local fire = "decal_stage_222_path_fire_" .. phase.side
		spawn(store, fire)
		spawn(store, fire .. "_up")
		if phase.path == 5 then
			U.sprites_show(masks[7])
			enable_holders(holders, true)
		end
		if campaign then
			while store.entities[explosion_id] or store.entities[masks[phase.masks[1]].id] or store.entities[masks[phase.masks[2]].id] do
				coroutine.yield()
			end
			P:activate_path(phase.path)
			signal.emit("stage_222_path_open")
		end
		elves._appear_hold = nil
	end
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

function level:destroy()
end

return level
