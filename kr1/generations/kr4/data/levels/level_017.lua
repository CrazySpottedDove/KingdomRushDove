local E = require("entity_db")
local GR = require("grid_db")
local I = require("lib.klove.image_db")
local LU = require("level_utils")
local P = require("path_db")
local RU = require("all.rally_utils")
local S = require("sound_db")
local SH = require("klove.shader_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local configer = require("dove_modules.configer")
local signal = require("lib.hump.signal")
local simulation = require("simulation")

local shoutbox = require("shoutbox")
local v = V.v
local level = {}
local demon_spawn_node = 125

local function say(store, actor, line, duration)
	local king = actor == store.level.denas
	if king then
		U.animation_start_default(actor, "taunt", false, store.tick_ts, true)
	end
	shoutbox.show(store, {
		text_key = (king and "ENEMY_DENAS_" or "HERO_VEZNAN_") .. line,
		duration = duration,
		tail = king and "side-left" or "side-right",
		max_width = 200,
		pos = v(king and actor.pos.x + 28 or actor.pos.x - 36, actor.pos.y + (king and 40 or 25)),
		border_color = king and {69, 112, 175, 255} or {140, 101, 165, 255},
		bg_color = not king and {27, 24, 30, 255} or nil,
		text_color = not king and {233, 189, 255, 255} or nil
	})
	U.y_wait_unconditional(store, duration)
	if king then
		U.animation_start_default(actor, "idle", false, store.tick_ts, true)
	end
end

local city_mage_lines = {"BATTLE_2_TAUNT_1", "BATTLE_2_TAUNT_2", "BATTLE_1_TAUNT_4"}
local boss_mage_lines = {"BOSSFIGHT_TAUNT_2", "BATTLE_1_TAUNT_4", "BATTLE_1_TAUNT_6"}

local function battle_taunts(actor, store)
	local stage = store.level
	local king = actor == stage.denas
	while store.wave_group_number == 0 do
		coroutine.yield()
	end
	while not stage.finished do
		U.y_wait_unconditional(store, math.random(50, 60))
		while stage.transition or stage.speaking do
			coroutine.yield()
		end
		if stage.finished then
			return
		end
		local line
		if stage.demon then
			line = king and "BOSSFIGHT_TAUNT_" .. math.random(4) or table.random(boss_mage_lines)
		elseif store.wave_group_number > 8 then
			line = king and "BATTLE_2_TAUNT_" .. math.random(2, 6) or table.random(city_mage_lines)
		else
			line = "BATTLE_1_TAUNT_" .. math.random(king and 12 or 8)
		end
		stage.speaking = true
		say(store, actor, line, king and 3 or 2.5)
		stage.speaking = false
	end
end

local function teleport(store, mage, entering)
	local portal = SU.insert_sprite(store, "decal_kr4_017_veznan_teleporter", mage.pos)
	S:queue(entering and "stage_kr4_017_veznan_teleport_in" or "stage_kr4_017_veznan_teleport_out")
	U.y_animation_play_default(portal, "spawn", nil, store.tick_ts)
	for _, sprite in ipairs(mage.render.sprites) do
		sprite.hidden = not entering
	end
	U.y_animation_play_default(portal, "loopOut", nil, store.tick_ts)
	simulation:queue_remove_entity(portal)
end

local function start_spell(store, mage)
	local spell = E:create_entity("controller_kr4_017_spell")
	simulation:queue_insert_entity(spell)
	spell.mage = mage
	store.level.spell = spell
end

local function load_castle_paths(store)
	local name = store.level_file or store.level_name

	GR:load_file(LU.resolve_level_file(store, name, "_castle_grid.lua"))
	P:load_file(LU.resolve_level_file(store, name, "_castle_paths.lua"), store.visible_coords)
	if configer.config().enabled and configer.config().reverse_path then
		P:reverse_all_paths()
	end
end

local function place_cannons(store)
	local guns = {}
	for i, pos in ipairs({v(154, 453), v(61, 211)}) do
		local gun = SU.insert_sprite(store, "decal_kr4_017_big_berta", pos)
		gun.chickens = SU.insert_sprite(store, "decal_kr4_017_big_berta_chickens", pos)
		gun.chickens.pos = gun.pos
		guns[i] = gun
	end
	local controller = E:create_entity("controller_kr4_017_cannons")
	controller.upper, controller.lower = guns[1], guns[2]
	simulation:queue_insert_entity(controller)
	return guns
end

function level:init(store)
	if store.level_mode == GAME_MODE_CAMPAIGN then
		store.hud_wave_total = 18
		for _, name in ipairs({"decal_kr4_017_denas", "decal_kr4_017_veznan"}) do
			local actor = E:get_template(name)
			E:add_comps(actor, "main_script")
			actor.main_script.update = battle_taunts
		end
	else
		load_castle_paths(store)
	end
end

function level:on_wave_end(store, wave)
	if wave ~= 8 and wave ~= 18 or store.level_mode ~= GAME_MODE_CAMPAIGN then
		return
	end

	while LU.has_alive_enemies(store) do
		coroutine.yield()
	end

	self.transition = true
	while self.speaking or store.entities[self.spell.id] do
		coroutine.yield()
	end
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	local king, mage = self.denas, self.veznan
	if wave == 18 then
		S:queue("MusicBossFight_kr4_017")
		say(store, mage, "BOSSFIGHT_TAUNT_1", 2.5)
		S:queue("stage_kr4_017_bossfight_demon_spellandsummon")
		U.y_animation_play_default(mage, "charge1InRed", nil, store.tick_ts)
		U.animation_start_default(mage, "readyLoopRed", nil, store.tick_ts, true)
		local pos = P:node_pos(1, 1, demon_spawn_node)
		SU.insert_sprite(store, "decal_kr4_017_summon", pos)
		U.y_wait_unconditional(store, 3)
		local demon = SU.insert_sprite(store, "soldier_kr4_017_demon", pos, true)
		demon.node = demon_spawn_node
		SU.insert_sprite(store, "decal_kr4_017_demon_hit_light", pos)
		U.y_animation_play_default(demon, "spawn", true, store.tick_ts)
		U.animation_start_default(demon, "idle", true, store.tick_ts, true)
		U.y_animation_play_default(mage, "outRed", nil, store.tick_ts)
		U.animation_start_default(mage, "charingRedIdle", nil, store.tick_ts, true)
		say(store, king, "BOSSFIGHT_TAUNT_1", 2)
		say(store, king, "BOSSFIGHT_TAUNT_3", 2)
		self.demon = demon
		demon.ui.can_click = true
		self.transition = false
		signal.emit("end-cinematic")
		signal.emit("show-gui")
		return
	end
	local units = {}
	for _, e in pairs(store.entities) do
		if (e.hero or e.reinforcement) and e.nav_grid and e.nav_rally then
			if e.hero and e.health.dead then
				e.force_respawn = true
			end
			units[#units + 1] = e
		end
	end
	for i = 1, 2 do
		say(store, king, "END_1_TAUNT_" .. i, 2)
		say(store, mage, "END_1_TAUNT_" .. i, 2.5)
	end
	local wall_x = king.pos.x
	U.animation_start_default(king, "walk", true, store.tick_ts, true)
	U.y_ease_key(store, king.pos, "x", wall_x, store.visible_coords.left - 40, 1.1, "linear")
	king.render.sprites[1].hidden = true
	U.y_animation_play_default(mage, "charge1InGreenWall", nil, store.tick_ts)
	U.animation_start_default(mage, "readyLoopGreen", nil, store.tick_ts, true)
	U.y_wait_unconditional(store, 1.4)
	local distance = 1060.5
	RU.apply_group_rally(units, 963 - distance, 537)
	local blast = SU.insert_sprite(store, "controller_kr4_017_breach", v(wall_x, 0))
	while self.wall do
		coroutine.yield()
	end
	U.animation_start_default(mage, "idle", nil, store.tick_ts, true)
	local castle = self.data.castle
	local exterior = {}
	for _, e in pairs(store.entities) do
		if e.exterior or e.tower and e.tower.holder_id then
			exterior[#exterior + 1] = e
		end
	end
	load_castle_paths(store)
	local game = store.game_gui.game
	game.path_meshes = {}
	self.locations = {}
	self.nav_mesh = castle.nav_mesh
	self.custom_spawn_pos = castle.custom_spawn_pos
	local city = place_cannons(store)
	self.door = SU.insert_sprite(store, "decal_kr4_017_door", v(44, 410))
	self.door.render.sprites[1].scale = v(1.28, 1.28)
	city[#city + 1] = self.door
	local first = #store.pending_inserts + 1
	LU.insert_entities(store, castle.entities_list, true)
	for i = first, #store.pending_inserts do
		local e = store.pending_inserts[i]
		if e.template_name ~= "editor_wave_flag" then
			e.pos = V.vclone(e.pos)
			if e.tower_holder then
				e.ui.can_click = false
			elseif e.template_name == "decal_background" then
				e.render.sprites[1].z = Z_BACKGROUND + 1
			end
			city[#city + 1] = e
		end
	end
	for _, e in ipairs(city) do
		e.pos.x = e.pos.x - distance
	end
	coroutine.yield()
	while store.entities[blast.id] do
		coroutine.yield()
	end
	local start = store.tick_ts
	store.world_offset = v(0, 0)
	repeat
		local phase = math.min(1, (store.tick_ts - start) / 4.5)
		store.world_offset.x = distance * game.game_scale * game.camera.zoom * (1 - math.cos(math.pi * phase)) * 0.5
		coroutine.yield()
	until phase == 1
	for _, e in ipairs(units) do
		while e.hero and store.entities[e.id] and not V.veq(e.pos, e.nav_rally.pos) and store.tick_ts - start < 12 do
			coroutine.yield()
		end
	end
	for _, e in ipairs(exterior) do
		if e._applied_mods then
			for _, mod in pairs(e._applied_mods) do
				simulation:queue_remove_entity(mod)
			end
		end
		simulation:queue_remove_entity(e)
	end
	coroutine.yield()
	U.sprites_hide(mage)
	store.world_offset = nil
	for _, e in ipairs(city) do
		e.pos.x = e.pos.x + distance
		if e.tower_holder then
			e.ui.can_click = true
		elseif e.template_name == "decal_background" then
			e.render.sprites[1].z = Z_BACKGROUND
		end
	end
	for i = #units, 1, -1 do
		local e = units[i]
		if store.entities[e.id] then
			e.pos.x = math.min(e.pos.x + distance, distance)
			e.nav_rally.pos = V.vclone(e.pos)
			e.nav_rally.center = e.nav_rally.pos
		else
			table.remove(units, i)
		end
	end
	RU.apply_group_rally(units, 963, 537)
	store.player_gold = 2500
	U.y_wait_unconditional(store, 1)
	king.pos:set(-10, 503)
	king.render.sprites[1].z = Z_OBJECTS_COVERS - 2
	king.render.sprites[1].hidden = false
	U.animation_start_default(king, "walk", false, store.tick_ts, true)
	U.y_ease_key(store, king.pos, "x", king.pos.x, 48, 1, "linear")
	U.animation_start_default(king, "idle", false, store.tick_ts, true)
	U.y_wait_unconditional(store, 0.8)
	mage.pos:set(876, 403)
	teleport(store, mage, true)
	U.y_wait_unconditional(store, 0.6)
	self.transition = false
	start_spell(store, mage)
	signal.emit("end-cinematic")
	signal.emit("show-gui")
end

function level:update(store)
	local shader = SH:get("p_kr4_017_castle")
	for key, name in pairs({
		door = "stage_kr4_017_Stage16_door_over",
		wall = "stage_kr4_017_Stage_16_mask_1"
	}) do
		local quad = I:s(name).quad
		local x, y, w, h = quad:getViewport()
		local tw, th = quad:getTextureDimensions()
		shader:send(key, {x / tw, y / th, (x + w) / tw, (y + h) / th})
	end
	self.transition, self.finished, self.demon, self.guards, self.speaking = false, false, nil, nil, false
	if store.level_mode ~= GAME_MODE_CAMPAIGN then
		place_cannons(store)
		while not store.waves_finished or LU.has_alive_enemies(store) do
			coroutine.yield()
		end
		return
	end
	self.transition = true
	local wall_x = math.max(-73, store.visible_coords.left + 3)
	self.wall = {}
	local width = math.max(138, wall_x + 72 - store.visible_coords.left)
	for y = -60, REF_H, 42 do
		local tile = SU.insert_sprite(store, "decal_static", v(wall_x + 69 - width * 0.5, y))
		tile.render.sprites[1].name = "stage_kr4_017_Stage16_wall_tile"
		tile.render.sprites[1].scale = v(width / 138, 1)
		tile.render.sprites[1].z = Z_OBJECTS_COVERS - 3
		self.wall[#self.wall + 1] = tile
	end
	for _, y in ipairs({709, 638, 144, 73}) do
		local flag = SU.insert_sprite(store, "decal_static", v(wall_x + 67, y))
		flag.render.sprites[1].name = "stage_kr4_017_Stage16_flag"
		flag.render.sprites[1].z = Z_OBJECTS_COVERS - 2
		self.wall[#self.wall + 1] = flag
	end
	local balcony = SU.insert_sprite(store, "decal_static", v(wall_x + 43, 430))
	balcony.render.sprites[1].name = "stage_kr4_017_Stage16_circular_balcony"
	balcony.render.sprites[1].z = Z_OBJECTS_COVERS - 1
	self.wall[#self.wall + 1] = balcony
	for _, pos in ipairs({{16, 660}, {21, 585}, {17, 510}, {16, 353}, {21, 258}, {19, 163}}) do
		local archer = SU.insert_sprite(store, "decal_kr4_017_stage16_archer", v(wall_x + pos[1], pos[2]))
		self.wall[#self.wall + 1] = archer
	end
	for _, cfg in ipairs({{251, 442, 0.8}, {276, 452, 0.5}}) do
		local fire = SU.insert_sprite(store, "decal_kr4_017_fire_deco", v(cfg[1], cfg[2]))
		fire.exterior = true
		fire.render.sprites[1].scale = v(cfg[3], cfg[3])
	end
	local king = SU.insert_sprite(store, "decal_kr4_017_denas", v(wall_x + 45, 435))
	local mage = SU.insert_sprite(store, "decal_kr4_017_veznan", v(839, 436), false)
	self.denas, self.veznan = king, mage
	if not store.restarted then
		coroutine.yield()
		signal.emit("hide-gui")
		signal.emit("start-cinematic")
		for _, actor in ipairs({king, mage}) do
			for i = 1, 2 do
				say(store, actor, "INTRO_1_TAUNT_" .. i, 2)
			end
		end
		U.y_wait_unconditional(store, 1)
		signal.emit("end-cinematic")
		signal.emit("show-gui")
	end
	signal.emit("wave-notification", "view", "TOWER_BLAZING_WATCHER")
	self.transition = false
	start_spell(store, mage)
	while not self.demon do
		coroutine.yield()
	end
	local demon = self.demon
	local attack = demon.melee.attacks[1]
	local guards = {}
	self.guards = guards
	SU.insert_sprite(store, "decal_kr4_017_guard", P:node_pos(1, 1, 26))
	local next_power = store.tick_ts + 23
	local next_aura = 0
	local tap
	mage.user_selection.direct_point = false
	mage.ui.can_select = false
	mage.ui.clicked = false
	local function interrupted()
		return demon.health.hp == 0 or demon.knockback > 0
	end
	local function alive(_, guard)
		return not guard.health.dead
	end
	while demon.health.hp > 0 and demon.node > demon.goal_node and (#guards < 3 or table.find(guards, alive)) do
		if store.tick_ts >= next_power and not tap then
			S:queue("stage_kr4_017_veznan_spell_ready")
			tap = SU.insert_sprite(store, "decal_kr4_017_tap", v(mage.pos.x + 14, mage.pos.y + 23))
			mage.ui.can_click = true
			U.animation_start_default(mage, "readyLoopRed", nil, store.tick_ts, true)
		end
		local index = table.find(guards, function(_, guard)
			return not guard.health.dead and U.is_inside_ellipse(guard.pos, demon.pos, demon.melee.range)
		end)
		if demon.knockback > 0 then
			demon.node = math.min(demon_spawn_node, demon.node + demon.knockback)
			demon.knockback = 0
			local dest = P:node_pos(1, 1, demon.node)
			U.animation_start_default(demon, "retreatIn", true, store.tick_ts, false)
			U.y_ease_keys(store, {demon.pos, demon.pos}, {"x", "y"}, {demon.pos.x, demon.pos.y}, {dest.x, dest.y}, 0.4)
			U.animation_start_default(demon, "retreat", true, store.tick_ts, true)
			U.y_wait_unconditional(store, 0.4)
			U.y_animation_play_default(demon, "retreatOut", true, store.tick_ts)
		elseif tap and mage.ui.clicked then
			mage.ui.clicked, mage.ui.can_click = false, false
			simulation:queue_remove_entity(tap)
			tap = nil
			next_power = store.tick_ts + 23
			U.animation_start_default(mage, "outRed", nil, store.tick_ts, false)
			local flare = SU.insert_sprite(store, "decal_kr4_017_demon_hit_light", v(mage.pos.x - 12, mage.pos.y + 47))
			flare.render.sprites[1].scale = v(0.45, 0.45)
			U.animation_start_default(demon, "special", true, store.tick_ts, false)
			U.y_wait_unconditional(store, U.fts(13))
			U.animation_start_default(mage, "charingRedIdle", nil, store.tick_ts, true)
			S:queue("stage_kr4_017_demon_power")
			local point = v(demon.pos.x - 30, demon.pos.y)
			SU.insert_sprite(store, "decal_kr4_017_hit", point)
			for _, offset in ipairs({{0, -40}, {40, -20}, {-40, -30}, {30, 16}, {-30, 24}}) do
				local pos = v(point.x + offset[1], point.y + offset[2])
				SU.insert_sprite(store, "decal_kr4_017_demon_hit_explotion", pos)
				SU.insert_sprite(store, "decal_kr4_017_demon_hit_light", pos)
			end
			local enemies = U.find_enemies_in_range(store, point, 0, 180, F_AREA, 0) or {}
			for i = 1, math.min(8, #enemies) do
				local enemy = enemies[i]
				U.queue_damage(store, E.assign_damage(DAMAGE_TRUE, 2200, demon.id, enemy.id))
				local stun = E:create_entity("mod_kr4_017_punch")
				stun.modifier.target_id = enemy.id
				stun.modifier.source_id = demon.id
				simulation:queue_insert_entity(stun)
			end
			U.y_animation_wait_default(demon)
		elseif index then
			local target = guards[index]
			S:queue("stage_kr4_017_demon_basicattack")
			U.animation_start_default(demon, "attack", true, store.tick_ts, false)
			local started = store.tick_ts
			for _, hit_time in ipairs(attack.hit_times) do
				while store.tick_ts + store.tick_length * 0.5 < started + hit_time and not interrupted() do
					coroutine.yield()
				end
				if interrupted() then
					break
				end
				if not target.health.dead then
					SU.insert_sprite(store, "decal_kr4_017_demon_hit", v(target.pos.x, target.pos.y + 25))
					U.queue_damage(store, E.assign_damage(attack.damage_type, math.random(attack.damage_min, attack.damage_max), demon.id, target.id))
				end
			end
			while not interrupted() and (store.tick_ts - started < attack.cooldown or not U.animation_finished_default(demon)) do
				coroutine.yield()
			end
		else
			local dest = P:node_pos(1, 1, demon.node - 1)
			U.animation_start_default(demon, "walk", true, store.tick_ts, true)
			local pos = demon.pos
			local duration = V.dist(pos.x, pos.y, dest.x, dest.y) / demon.motion.max_speed
			U.y_ease_keys(store, {pos, pos}, {"x", "y"}, {pos.x, pos.y}, {dest.x, dest.y}, duration, nil, function()
				if store.tick_ts >= next_aura then
					next_aura = store.tick_ts + 0.2
					for _, enemy in ipairs(U.find_enemies_in_range(store, pos, 0, 60, F_AREA, F_FLYING) or {}) do
						U.queue_damage(store, E.assign_damage(DAMAGE_PHYSICAL, 12, demon.id, enemy.id))
					end
				end
			end)
			demon.node = demon.node - 1
		end
	end
	self.finished = true
	mage.ui.can_click = false
	if tap then
		simulation:queue_remove_entity(tap)
	end
	signal.emit("boss_fight_end")
	demon.ui.can_click = false
	demon.health_bar.hidden = true
	if demon.health.hp == 0 then
		S:queue("stage_kr4_017_demon_death")
		U.animation_start_default(demon, "death", true, store.tick_ts, false)
		U.y_wait_unconditional(store, 5)
		store.lives = 0
		return
	end
	store.force_next_wave = true
	for _, guard in ipairs(guards) do
		if not guard.health.dead then
			simulation:queue_remove_entity(guard)
		end
	end
	LU.kill_all_enemies(store, true)
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	U.animation_start_default(mage, "idle", false, store.tick_ts, true)
	while self.speaking do
		coroutine.yield()
	end
	say(store, king, "FINAL_END_TAUNT_1", 3)
	U.animation_start_default(king, "walk", true, store.tick_ts, true)
	U.y_ease_key(store, king.pos, "x", king.pos.x, -10, 1, "linear")
	king.render.sprites[1].hidden = true
	S:queue("stage_kr4_017_castledoor_slam")
	U.y_animation_play_default(self.door, "close", nil, store.tick_ts)
	U.animation_start_default(self.door, "idle_closed", nil, store.tick_ts, true)
	say(store, mage, "FINAL_END_TAUNT_1", 2.5)
	while demon.node > demon.goal_node do
		coroutine.yield()
	end
	local started = store.tick_ts
	U.animation_start_default(demon, "attack", true, started, false)
	for _, hit_time in ipairs(attack.hit_times) do
		U.y_wait_unconditional(store, started + hit_time - store.tick_ts - store.tick_length * 0.5)
		S:queue("stage_kr4_017_demonboss_hitdoor")
		SU.insert_sprite(store, "decal_kr4_017_demon_hit_door", v(demon.pos.x - 35, demon.pos.y + 25))
	end
	S:queue("stage_kr4_017_demonboss_lockbreak")
	U.animation_start_default(self.door, "break_lock", nil, store.tick_ts, false)
	local soldier = SU.insert_sprite(store, "decal", v(54, 363))
	local sprite = soldier.render.sprites[1]
	sprite.prefix = "linirea_soldier"
	sprite.anchor.y = 0.2
	sprite.z = Z_OBJECTS
	U.animation_start_default(soldier, "death", false, store.tick_ts, false)
	U.y_animation_wait_default(demon)
	U.animation_start_default(demon, "idle", true, store.tick_ts, true)
	U.y_animation_wait_default(self.door)
	S:queue("stage_kr4_017_demonboss_teleport")
	U.y_animation_play_default(demon, "out", true, store.tick_ts)
	simulation:queue_remove_entity(demon)
	say(store, mage, "FINAL_END_TAUNT_2", 2.5)
	teleport(store, mage, false)
	mage.pos:set(89, 365)
	teleport(store, mage, true)
	U.y_wait_unconditional(store, 0.8)
	signal.emit("fade-out", 0.6)
	U.y_wait_unconditional(store, 0.7)
	signal.emit("fade-in", 0.4)
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	signal.emit("boss-killed", guards[1])
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
