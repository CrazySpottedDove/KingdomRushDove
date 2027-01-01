local cinematic = require("kr1.generations.kr4.data.cinematic")
local E = require("entity_db")
local LU = require("level_utils")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local scripts = require("scripts")
local signal = require("lib.hump.signal")
local simulation = require("simulation")
local v = V.v

local tt = E:register_t("decal_kr4_bush_easter_egg", "decal_kr4_dino_click")
tt.render.sprites[1].prefix = "kr4_bush_easter_egg"
tt.render.sprites[1].z = Z_OBJECTS
tt.random_run = true
tt.repeatable = true
tt.ui.click_rect = V.r(-45, -30, 90, 64)
tt.steps = {{"run", "bush_egg_break_var1"}, {"run", "bush_egg_break_var2"}, {"spawn", "bush_egg_break_var3", "bush_egg_spawn"}}

tt = E:register_t("decal_kr4_special_moai", "decal_kr4_dino_click")
tt.render.sprites[1].prefix = "kr4_special_moai"
tt.ui.click_rect = V.r(-32, -42, 64, 84)
tt.steps = {{"run"}}

tt = E:register_t("decal_kr4_cueva_break", "decal")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_cueva_break"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_FLYING_HEROES + 2

tt = E:register_t("decal_kr4_great_t_eaten_decal", "decal_tween")
tt.tween.remove = false
tt.tween.run_once = true
tt.tween.props[1].keys = {{0, 0}, {0.5, 255}}
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_great_t_eaten_decal"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_DECALS + 1

tt = E:register_t("decal_kr4_great_t_meteor", "decal")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_great_t_meteor"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_EFFECTS

tt = E:register_t("mod_kr4_great_t_fire", "modifier")
E:add_comps(tt, "render", "dps")
tt.main_script.insert = scripts.mod_dps.insert
tt.main_script.update = scripts.mod_dps.update
tt.modifier.duration = 0.3
tt.dps.damage_every = 0.1
tt.dps.damage_min, tt.dps.damage_max = 8, 8
tt.dps.damage_type = DAMAGE_PHYSICAL
tt.dps.kill = true
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_great_t_fire"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_DECALS + 1

tt = E:register_t("decal_kr4_great_t_grietas", "decal_tween")
tt.tween.props[1].keys = {{0, 0}, {0.5, 255}, {2.65, 255}, {3, 0}}
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_great_t_grietas"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_DECALS + 1

for _, name in ipairs({"hit1", "hit2", "instakill", "meteor_explosion", "rugido_fx"}) do
	tt = E:register_t("fx_kr4_great_t_" .. name, "fx")
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].prefix = "kr4_great_t_" .. name
	tt.render.sprites[1].name = "run"
end

tt = E:register_t("decal_kr4_great_t_melee", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_great_t_decal_instakill"
tt.render.sprites[1].name = "start"
tt.render.sprites[1].z = Z_DECALS + 1
tt.animation_in = "start"
tt.animation_loop = "run"
tt.loop_time = 1.5
tt.animation_end = "end"
tt.main_script.update = scripts.fx_utils.in_loop_out

tt = E:register_t("decal_kr4_great_t_heal", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_great_t_heal"
tt.render.sprites[1].name = "start"
tt.render.sprites[1].z = Z_EFFECTS
tt.main_script.update = function(this, store)
	local boss = this.target
	this.pos = boss.pos
	U.y_animation_play_default(this, "start", nil, store.tick_ts)
	U.animation_start(this, "run", nil, store.tick_ts, true, 1, true)
	local start = store.tick_ts
	for i = 1, 40 do
		if boss.health.dead or not store.entities[boss.id] then
			break
		end
		U.heal(boss, 50)
		U.y_wait_unconditional(store, start + i * 0.1 - store.tick_ts)
	end
	U.y_animation_play_default(this, "end", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_great_t_rugido_decal", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_great_t_rugido_decal"
tt.render.sprites[1].name = "spawn"
tt.render.sprites[1].z = Z_OBJECTS_COVERS
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-35, -10, 70, 90)
tt.main_script.update = function(this, store)
	local tower = this.tower_target
	SU.tower_block_inc(tower)
	local until_ts = store.tick_ts + 10
	U.y_animation_play_default(this, "spawn", nil, store.tick_ts)
	U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	while not this.ui.clicked and not this.source.health.dead and store.entities[tower.id] and store.tick_ts < until_ts do
		coroutine.yield()
	end
	this.ui.can_click = false
	U.animation_start_default(this, "out", nil, store.tick_ts, false)
	U.y_wait_unconditional(store, 0.33)
	SU.tower_block_dec(tower)
	U.y_animation_wait_default(this)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("ps_kr4_great_t_bolt", "particle_system")
tt.particle_system.name = "kr4_great_t_trail_run"
tt.particle_system.animated = true
tt.particle_system.loop = false
tt.particle_system.emission_rate = 30
tt.particle_system.alphas = {160, 0}
tt.particle_system.particle_lifetime = {0.5, 0.5}
tt.particle_system.scales_x = {-1}

tt = E:register_t("bolt_kr4_great_t", "bolt_enemy")
tt.bullet.damage_type = DAMAGE_PHYSICAL
tt.bullet.damage_min, tt.bullet.damage_max = 125, 150
tt.bullet.align_with_trajectory = true
tt.bullet.max_track_distance = nil
tt.bullet.hit_fx = "fx_kr4_great_t_hit2"
tt.bullet.particles_name = "ps_kr4_great_t_bolt"
tt.sound_events.insert = "dwarves_boss_dwarf_missile_release"
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_great_t_proyectile"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].ignore_start = true

tt = E:register_t("decal_kr4_great_t_meteor_shadow", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_great_t_meteor_shadow"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_DECALS + 1
tt.render.sprites[1].alpha = 125
tt.main_script.update = function(this, store)
	U.y_wait_unconditional(store, this.delay + 0.5)
	local dx = math.random(0, 1) == 0 and 200 or -200
	local meteor = SU.insert_sprite(store, "decal_kr4_great_t_meteor", v(this.pos.x + dx, this.pos.y + 900), true)
	meteor.render.sprites[1].r = math.atan2(-900, -dx)
	SU.y_fly_to(meteor, store, this.pos, 0.75, 0)
	simulation:queue_remove_entity(meteor)
	SU.fade_out_entity(store, this, 0, 0.5)
	S:queue("kr4_enemies_boss_great_t_doomsday_explo")
	SU.insert_sprite(store, "fx_kr4_great_t_meteor_explosion", this.pos)
	SU.insert_sprite(store, "decal_kr4_great_t_grietas", this.pos)
	for i = 1, 15 do
		local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 30, 0, F_FLYING)
		for _, target in ipairs(targets or {}) do
			local fire = U.get_modifier(target, "mod_kr4_great_t_fire")
			if fire then
				fire.modifier.ts = store.tick_ts
			else
				fire = E:create_entity("mod_kr4_great_t_fire")
				fire.modifier.source_id, fire.modifier.target_id = this.source_id, target.id
				simulation:queue_insert_entity(fire)
			end
		end
		U.y_wait_unconditional(store, 0.2)
	end
	simulation:queue_remove_entity(this)
end

local reinforcements = {
	{0, 1, 1, "pterodactyl"},
	{3, 1, 1, "pterodactyl"},
	{5, 6, 2, "quarry_worker"},
	{6, 1, 1, "pterodactyl"},
	{8, 6, 2, "quarry_worker"},
	{9, 1, 1, "charly"},
	{11, 6, 2, "quarry_worker"},
	{12, 1, 2, "charly"},
	{12, 1, 3, "charly"},
	{14, 6, 2, "quarry_worker"},
	{15, 2, 2, "sulfur_alchemist"},
	{15, 2, 3, "sulfur_alchemist"},
	{15, 3, 2, "stonebeard_geomancer"},
	{15, 3, 3, "stonebeard_geomancer"},
	{17, 2, 1, "sulfur_alchemist"},
	{17, 6, 2, "quarry_worker"},
	{24, 1, 1, "pterodactyl"},
	{24, 4, 1, "prehistoric_dwarf"},
	{27, 1, 1, "pterodactyl"},
	{30, 1, 1, "pterodactyl"},
	{30, 6, 0, "charly"},
	{33, 6, 0, "charly"},
	{33, 3, 2, "stonebeard_geomancer"},
	{33, 3, 3, "stonebeard_geomancer"},
	{35, 5, 2, "quarry_worker"},
	{36, 6, 0, "charly"},
	{38, 5, 2, "quarry_worker"},
	{39, 6, 0, "charly"},
	{41, 5, 2, "quarry_worker"},
	{42, 4, 1, "prehistoric_dwarf"},
	{42, 6, 0, "charly"},
	{44, 5, 2, "quarry_worker"},
	{47, 5, 2, "quarry_worker"}
}

tt = E:register_t("decal_kr4_great_t_shaman", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_great_t_shaman"
tt.render.sprites[1].z = Z_OBJECTS_COVERS
tt.main_script.update = function(this, store)
	local function speak(key, animation)
		U.y_animation_play_default(this, animation .. "_start", nil, store.tick_ts)
		U.animation_start_default(this, animation .. "_loop", nil, store.tick_ts, true)
		cinematic.speak(store, "ENEMY_GREAT_T_" .. key, v(this.pos.x, this.pos.y + 133), "top", "red", 2.5)
		U.y_wait_unconditional(store, 2.5)
		U.y_animation_play_default(this, animation .. "_end", nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
	if this.wave_thread then
		cinematic.start_intro(store)
		local start = store.tick_ts
		speak("INTRO_TAUNT_1", "speak1")
		U.y_wait_unconditional(store, start + 4 - store.tick_ts)
		speak("INTRO_TAUNT_2", "speak2")
		cinematic.end_intro(store, this.wave_thread)
	end
	local taunt = store.tick_ts + math.random(10, 20)
	while not store.waves_finished or LU.has_alive_enemies(store) do
		if store.wave_group_number > 0 and store.tick_ts >= taunt then
			speak("BATTLE_TAUNT_" .. math.random(5), "speak1")
			taunt = store.tick_ts + math.random(10, 20)
		end
		coroutine.yield()
	end
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	local hits_start = store.tick_ts
	U.animation_start_default(this, "shake1", nil, hits_start, false)
	for i = 1, 3 do
		S:queue("stage_kr4_032_boss_entrance_hit_" .. i)
		U.y_animation_play_default(this.cave, "grieta" .. i, nil, store.tick_ts)
		U.animation_start_default(this.cave, "idle" .. (i + 1), nil, store.tick_ts, true)
		U.y_wait_unconditional(store, hits_start + i * 0.7 - store.tick_ts)
	end
	speak("BOSSFIGHT_START_1", "speak")
	S:queue("stage_kr4_032_boss_entrance_break")
	U.animation_start_default(this, "shake2", nil, store.tick_ts, false)
	U.y_animation_play_default(this.cave, "break", nil, store.tick_ts)
	U.animation_start_default(this.cave, "idle5", nil, store.tick_ts, true)
	U.y_animation_wait_default(this)
	this.render.sprites[1].hidden = true
	local boss = E:create_entity("enemy_boss_great_t")
	boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = 7, 1, 20
	boss.pos = P:node_pos(7, 1, boss.nav_path.ni)
	simulation:queue_insert_entity(boss)
	while boss.health.ignore_damage do
		coroutine.yield()
	end
	local start, index, cycle = store.tick_ts, 1, 0
	while store.entities[boss.id] and not boss.defeated do
		local event = reinforcements[index]
		if cycle < 4 and not boss.health.dead and store.tick_ts - start >= cycle * 60 + event[1] then
			local e = E:create_entity("enemy_" .. event[4])
			e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = event[2], event[3] == 0 and math.random(1, 3) or event[3], 3
			e.pos = P:node_pos(event[2], e.nav_path.spi, 3)
			simulation:queue_insert_entity(e)
			index = index + 1
			if index > #reinforcements then
				index, cycle = 1, cycle + 1
			end
		end
		coroutine.yield()
	end
	signal.emit("boss_fight_end")
	if boss.defeated then
		signal.emit("boss-killed", boss)
	end
	LU.kill_all_enemies(store, true)
	store.level.awaiting_boss = false
	simulation:queue_remove_entity(this)
end
