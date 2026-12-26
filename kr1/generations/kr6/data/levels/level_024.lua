local shoutbox = require("shoutbox")
local signal = require("lib.hump.signal")
local S = require("sound_db")
local E = require("entity_db")
local U = require("utils")
local LU = require("level_utils")
local V = require("lib.klua.vector")
local P = require("path_db")
local W = require("wave_db")

local fts = U.fts
local INTRO_POS = V.v(612, 384)
local INTRO_POS_OVERRIDES = {
	decal_stage_224_intro_ship_1 = V.v(632, 384),
	decal_stage_224_intro_ship_2 = V.v(542, 384)
}
local INTRO_TEMPLATES = {"decal_stage_224_intro_ship_1", "decal_stage_224_intro_ship_2", "decal_stage_224_intro_ship_3", "decal_stage_224_intro_bridge_1", "decal_stage_224_intro_bridge_2"}

local function insert_archers(ship)
	local deck_y = ship.pos.y + ship.render.sprites[1].sort_y_offset
	for _, point in ipairs(ship.archer_attach_points) do
		local archer = E:create_entity("decal_stage_224_ship_archer")
		for _, sprite in ipairs(archer.render.sprites) do
			sprite.sort_y = deck_y
		end
		archer.pos = V.vclone(ship.pos)
		archer.ship_id = ship.id
		archer.attach_point = point
		simulation:queue_insert_entity(archer)
	end
end

local level = {}

function level:init(store)
	self.manual_hero_insertion = false
end

function level:update(store)
	local campaign = store.level_mode == GAME_MODE_CAMPAIGN
	if campaign then
		LU.insert_hero(store, "hero_stage_224_alleria", V.v(522, 350))
	end
	local flagship = E:create_entity("decal_stage_224_flagship")
	flagship.pos = V.vclone(INTRO_POS)
	simulation:queue_insert_entity(flagship)
	for i = 1, 2 do
		local ship = E:create_entity("decal_stage_224_ship_" .. i)
		ship.pos = V.vclone(INTRO_POS)
		ship._start_docked = i == 2 and store.level_mode == GAME_MODE_IRON
		simulation:queue_insert_entity(ship)
		insert_archers(ship)
	end
	for _, name in ipairs(INTRO_TEMPLATES) do
		local e = E:create_entity(name)
		e.pos = V.vclone(INTRO_POS_OVERRIDES[name] or INTRO_POS)
		simulation:queue_insert_entity(e)
		if e.archer_attach_points then
			insert_archers(e)
		end
	end
	while not store.waves_finished or LU.has_alive_enemies(store) do
		coroutine.yield()
	end
	if not campaign then
		return
	end
	local BOSS_SPAWN_FRAME = 95
	local BOSS_SPAWN_POS = V.v(701, 259)
	flagship._boss_requested = true

	while not flagship._in_position do
		coroutine.yield()
	end

	local faro

	for _, e in pairs(store.entities) do
		if e.template_name == "decal_stage_224_faro" then
			faro = e

			break
		end
	end

	local faro_was_charged = faro.ui.can_click
	flagship.render.sprites[1].prefix = "elf3queenshipcinematicDef"

	U.animation_start(flagship, "queen_cinematic_transitioninto", nil, store.tick_ts, false, nil, true)
	U.y_animation_wait(flagship)
	U.animation_start(flagship, "queen_cinematic_talk_loop", nil, store.tick_ts, true, nil, true)
	local cinematic = not main.params.skip_cutscenes
	if cinematic then
		shoutbox.show(store, {
			text_key = "TAUNT_STAGE_224_BOSS_0001",
			pos = V.v(933, 238),
			tail = "bottom-right"
		})
	end
	U.y_wait(store, flagship.cinematic_talk_duration)
	U.y_animation_wait(flagship, 1, flagship.render.sprites[1].runs + 1)
	if cinematic then
		signal.emit("hide-balloon-tutorial")
	end

	U.animation_start(flagship, "queen_cinematic_end", nil, store.tick_ts, false, nil, true)
	S:queue("Stage24BossFightCinematicNerezzaEnter", {
		delay = fts(1)
	})
	U.y_wait(store, fts(BOSS_SPAWN_FRAME - 4))

	local boss = E:create_entity("enemy_boss_stage_224")
	local pi = boss.path_segments[1].path

	boss.pos = V.vclone(BOSS_SPAWN_POS)
	boss.nav_path.pi = pi
	boss.nav_path.spi = 1
	boss.nav_path.ni = P:nearest_nodes(BOSS_SPAWN_POS.x, BOSS_SPAWN_POS.y, {pi}, {1})[1][3]
	boss.render.sprites[1].hidden = true
	boss._hold = true

	simulation:queue_insert_entity(boss)

	local fs = flagship.render.sprites[1]

	while math.ceil((store.tick_ts - fs.ts) * FPS + 1e-09) < BOSS_SPAWN_FRAME do
		coroutine.yield()
	end

	boss.render.sprites[1].hidden = false
	U.mark_seen(store, boss.template_name)

	U.y_animation_wait(flagship)
	U.animation_start(flagship, "noqueenloop", nil, store.tick_ts, true, nil, true)

	if not faro_was_charged then
		faro._charge_ts = store.tick_ts + 2
	end
	S:stop_group("MUSIC")
	S:queue("MusicBossFight_224")

	boss._hold = false

	signal.emit("boss_fight_start", boss)
	W:start_manual_wave("BOSS_1")

	while not boss.health.dead and not boss.pending_removal and store.entities[boss.id] do
		coroutine.yield()
	end

	W:stop_manual_wave("BOSS_1")

	for _, e in pairs(store.entities) do
		if e.template_name == "decal_boss_stage_224_egg" then
			e.burn = true
		end
	end

	LU.kill_all_enemies(store)
	signal.emit("boss_fight_end")
	U.y_wait(store, 3)
end

function level:destroy()
end

return level
