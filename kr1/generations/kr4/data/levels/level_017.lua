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

local shoutbox = require("shoutbox")
local v = V.v
local level = {}

local function say(store, actor, line, duration)
	local king = actor == store.level.denas
	if king then
		U.animation_start_default(actor, "taunt", false, store.tick_ts, true)
	end
	shoutbox.show(store, {
		text_key = (king and "ENEMY_DENAS_" or "HERO_VEZNAN_") .. line,
		duration = duration,
		tail = "bottom",
		pos = v(king and 138 or actor.pos.x - 36, actor.pos.y + 70),
		border_color = king and {69, 112, 175, 255} or {140, 101, 165, 255},
		bg_color = not king and {27, 24, 30, 255} or nil,
		text_color = not king and {233, 189, 255, 255} or nil
	})
	U.y_wait_unconditional(store, duration)
	if king then
		U.animation_start_default(actor, "idle", false, store.tick_ts, true)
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

function level:init(store)
	if store.level_mode ~= GAME_MODE_CAMPAIGN then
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
		U.y_wait_unconditional(store, 3)
		local demon = SU.insert_sprite(store, "decal_kr4_017_demon", P:node_pos(1, 1, 82), true)
		U.y_animation_play_default(demon, "spawn", true, store.tick_ts)
		U.animation_start_default(demon, "idle", true, store.tick_ts, true)
		U.y_animation_play_default(mage, "outRed", nil, store.tick_ts)
		U.animation_start_default(mage, "charingRedIdle", nil, store.tick_ts, true)
		say(store, king, "BOSSFIGHT_TAUNT_1", 2)
		say(store, king, "BOSSFIGHT_TAUNT_3", 2)
		self.demon = demon
		self.transition = false
		signal.emit("end-cinematic")
		signal.emit("show-gui")
		return
	end
	for i = 1, 2 do
		say(store, king, "END_1_TAUNT_" .. i, 2)
		say(store, mage, "END_1_TAUNT_" .. i, 2.5)
	end
	U.y_animation_play_default(mage, "charge1InGreenWall", nil, store.tick_ts)
	U.animation_start_default(mage, "readyLoopGreen", nil, store.tick_ts, true)
	U.y_wait_unconditional(store, 0.8)
	U.animation_start_default(mage, "shot", nil, store.tick_ts, false)
	S:queue("stage_kr4_017_veznan_spell_shot")
	local ray = SU.insert_sprite(store, "decal_kr4_017_veznan_projectile", v(mage.pos.x - 24, mage.pos.y + 46), true)
	U.y_ease_keys(store, {ray.pos}, {"x"}, {ray.pos.x}, {king.pos.x}, 0.6)
	simulation:queue_remove_entity(ray)
	SU.insert_sprite(store, "decal_kr4_017_veznan_projectile_hit", king.pos)
	S:queue("stage_kr4_017_walldestruction")
	for _, y in ipairs({213, 347, 508, 630}) do
		SU.insert_sprite(store, "fx_kr4_017_wall_smoke", v(42, y))
	end
	U.y_wait_unconditional(store, 0.6)
	teleport(store, mage, false)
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

	store.player_gold = 2500
	king.pos:set(47, 503)
	mage.pos:set(868, 397)
	self.door = SU.insert_sprite(store, "decal_kr4_017_door", v(44, 410))
	self.door.render.sprites[1].scale = v(1.28, 1.28)
	SU.insert_sprite(store, "decal_kr4_017_big_berta", v(154, 453))
	signal.emit("fade-in", 0.5)
	U.y_wait_unconditional(store, 0.5)
	U.animation_start_default(mage, "idle", nil, store.tick_ts, true)
	teleport(store, mage, true)
	self.transition = false
	start_spell(store, mage)
	signal.emit("end-cinematic")
	signal.emit("show-gui")
end

function level:update(store)
	self.transition, self.finished, self.demon, self.guards, self.speaking = false, false, nil, nil, false
	if store.level_mode ~= GAME_MODE_CAMPAIGN then
		SU.insert_sprite(store, "decal_kr4_017_big_berta", v(154, 453))
		while not store.waves_finished or LU.has_alive_enemies(store) do
			coroutine.yield()
		end
		return
	end
	self.transition = true
	for y = 0, 768, 153 do
		local tile = SU.insert_sprite(store, "decal_static", v(-31, y))
		tile.exterior = true
		tile.render.sprites[1].name = "stage_kr4_017_Stage16_wall_tile"
		tile.render.sprites[1].z = Z_OBJECTS
	end
	local balcony = SU.insert_sprite(store, "decal_static", v(16, 410))
	balcony.exterior = true
	balcony.render.sprites[1].name = "stage_kr4_017_Stage16_circular_balcony"
	balcony.render.sprites[1].z = Z_OBJECTS + 1
	for _, y in ipairs({660, 585, 510, 353, 258, 163}) do
		SU.insert_sprite(store, "decal_kr4_017_stage16_archer", v(26, y))
	end
	for _, cfg in ipairs({{243, 446, 0.8}, {271, 456, 0.5}}) do
		local fire = SU.insert_sprite(store, "decal_kr4_017_fire_deco", v(cfg[1], cfg[2]))
		fire.exterior = true
		fire.render.sprites[1].scale = v(cfg[3], cfg[3])
	end
	local king = SU.insert_sprite(store, "decal_kr4_017_denas", v(47, 440))
	local mage = SU.insert_sprite(store, "decal_kr4_017_veznan", v(839, 436), true)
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
	self.transition = false
	start_spell(store, mage)
	local next_line = store.tick_ts + math.random(50, 60)
	while not self.demon do
		if not self.transition and store.wave_group_number > 0 and store.tick_ts >= next_line then
			self.speaking = true
			local actor = math.random(2) == 1 and king or mage
			say(store, actor, "BATTLE_1_TAUNT_" .. math.random(actor == king and 12 or 8), 2.4)
			self.speaking = false
			next_line = store.tick_ts + math.random(50, 60)
		end
		coroutine.yield()
	end
	local demon = self.demon
	local guards = {}
	self.guards = guards
	SU.insert_sprite(store, "decal_kr4_017_guard", P:node_pos(1, 1, 26))
	local next_power = store.tick_ts + 23
	local next_aura, next_armor = 0, 0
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
	while demon.health.hp > 0 and (demon.node > 33 or #guards < 3 or table.find(guards, alive)) do
		if store.tick_ts >= next_armor then
			next_armor = store.tick_ts + 0.15
			for _, guard in ipairs(guards) do
				if not guard.health.dead then
					local nearby = table.find(guards, function(_, other)
						return guard ~= other and not other.health.dead and U.is_inside_ellipse(other.pos, guard.pos, 150)
					end)
					if nearby and not guard.protected then
						SU.magic_armor_inc(guard, 0.4)
						guard.protected = true
					elseif not nearby and guard.protected then
						SU.magic_armor_dec(guard, 0.4)
						guard.protected = false
					end
				end
			end
		end
		if store.tick_ts >= next_power and not tap then
			tap = SU.insert_sprite(store, "decal_kr4_017_tap", v(mage.pos.x, mage.pos.y + 78))
			mage.ui.can_click = true
			U.animation_start_default(mage, "readyLoopRed", nil, store.tick_ts, true)
		end
		local index = table.find(guards, function(_, guard)
			return not guard.health.dead and U.is_inside_ellipse(guard.pos, demon.pos, 70)
		end)
		if demon.knockback > 0 then
			demon.node = math.min(110, demon.node + demon.knockback)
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
			U.animation_start_default(mage, "charingRedIdle", nil, store.tick_ts, true)
			U.animation_start_default(demon, "special", true, store.tick_ts, false)
			U.y_wait_unconditional(store, 0.4333)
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
			for _, delay in ipairs({0.7, 0.4}) do
				if U.y_wait(store, delay, interrupted) then
					break
				end
				if not target.health.dead then
					SU.insert_sprite(store, "decal_kr4_017_demon_hit", v(target.pos.x, target.pos.y + 25))
					U.queue_damage(store, E.assign_damage(DAMAGE_MAGICAL, math.random(100, 160), demon.id, target.id))
				end
			end
			U.y_wait(store, 0.4, interrupted)
		elseif demon.node <= 33 then
			U.animation_start_default(demon, "idle", true, store.tick_ts, true)
			coroutine.yield()
		else
			local dest = P:node_pos(1, 1, demon.node - 1)
			U.animation_start_default(demon, "walk", true, store.tick_ts, true)
			local pos = demon.pos
			local duration = V.dist(pos.x, pos.y, dest.x, dest.y) / 12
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
	demon.health_bar.hidden = true
	if demon.health.hp == 0 then
		S:queue("stage_kr4_017_demon_death")
		U.animation_start_default(demon, "death", true, store.tick_ts, false)
		U.y_wait_unconditional(store, 5)
		store.lives = 0
		return
	end
	store.force_next_wave = true
	LU.kill_all_enemies(store, true)
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	U.animation_start_default(demon, "idle", true, store.tick_ts, true)
	U.animation_start_default(mage, "idle", true, store.tick_ts, true)
	U.y_animation_play_default(king, "drink", false, store.tick_ts)
	say(store, mage, "FINAL_END_TAUNT_1", 2.5)
	S:queue("stage_kr4_017_castledoor_slam")
	U.y_animation_play_default(self.door, "close", nil, store.tick_ts)
	U.animation_start_default(self.door, "idle_closed", nil, store.tick_ts, true)
	say(store, king, "FINAL_END_TAUNT_1", 2)
	say(store, mage, "FINAL_END_TAUNT_2", 2.5)
	U.animation_start_default(demon, "attack", true, store.tick_ts, false)
	U.y_wait_unconditional(store, 0.7)
	S:queue("stage_kr4_017_demonboss_hitdoor")
	SU.insert_sprite(store, "decal_kr4_017_demon_hit_door", v(demon.pos.x - 35, demon.pos.y + 25))
	U.y_wait_unconditional(store, 0.4)
	S:queue("stage_kr4_017_demonboss_lockbreak")
	U.y_animation_play_default(self.door, "break_lock", nil, store.tick_ts)
	S:queue("stage_kr4_017_demonboss_teleport")
	U.y_animation_play_default(demon, "out", true, store.tick_ts)
	simulation:queue_remove_entity(demon)
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	signal.emit("boss-killed", guards[1])
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
end

return level
