local E = require("entity_db")
local LU = require("level_utils")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local simulation = require("simulation")
local v = V.v

for _, name in ipairs({"axe", "belt", "hand", "helmet", "shoulder"}) do
	local part = E:register_t("decal_kr4_029_" .. name, "decal_scripted")
	E:add_comps(part, "ui")
	part.ui.can_select = false
	part.ui.click_rect = V.r(-30, -12, 60, 52)
	part.render.sprites[1].animated = false
	part.render.sprites[1].anchor.y = 0.15
	part.render.sprites[1].name = "stage_28_" .. name .. "_0001"
	part.main_script.update = function(this, store)
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.can_click = false
		S:queue("stage_kr4_029_blackburn_armourpieces")
		store.level.parts = store.level.parts + 1
		SU.fade_out_entity(store, this, 0, 0.5)
		this.tween.remove = true
	end
end

local tt = E:register_t("decal_kr4_029_buff", "decal")
tt.render.sprites[1].name = "stage_28_modifier_tower_loop"
tt.render.sprites[1].anchor.y = 0.4
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = E:register_t("decal_kr4_029_eyes", "decal_scripted")
tt.render.sprites[1].prefix = "stage_28_eyes"
tt.render.sprites[1].name = "init"
tt.render.sprites[1].hidden = true
tt.main_script.update = function(this, store)
	while store.level.parts < 5 do
		coroutine.yield()
	end
	S:queue("stage_kr4_029_blackburn_achievement")
	this.render.sprites[1].hidden = false
	U.y_animation_play_default(this, "init", nil, store.tick_ts)
	U.animation_start_default(this, "loop", nil, store.tick_ts, true)
	local affected = {}
	for _, tower in pairs(store.towers) do
		if not tower.tower_holder and tower.tower.can_be_mod then
			SU.insert_tower_damage_factor_buff(tower, 0.5)
			affected[tower] = SU.insert_sprite(store, "decal_kr4_029_buff", tower.pos)
		end
	end
	U.y_wait_unconditional(store, 5)
	for tower, effect in pairs(affected) do
		SU.remove_tower_damage_factor_buff(tower, 0.5)
		simulation:queue_remove_entity(effect)
	end
	SU.fade_out_entity(store, this, 0, 0.5)
	this.tween.remove = true
end

for i, suffix in ipairs({"", "_2"}) do
	local fx = E:register_t("decal_kr4_029_summon" .. i, "decal")
	fx.render.sprites[1].name = "lord_of_afterlife_effect" .. suffix .. "_run"
	fx.render.sprites[1].z = Z_EFFECTS
end

tt = E:register_t("decal_kr4_029_lords", "decal_scripted")
E:add_comps(tt, "taunts")
tt.taunts.shoutbox = {
	tail = "side-left",
	border_color = {65, 89, 123, 255}
}
for key, count in pairs({
	INTRO = 2,
	BATTLE = 5,
	BOSSFIGHT = 2
}) do
	local set = E:clone_c("taunt_set")
	set.format = key == "BOSSFIGHT" and "ENEMY_ANCIENT_GHOST_BOSSFIGHT_START_%d" or "ENEMY_ANCIENT_GHOST_" .. key .. "_TAUNT_%d"
	set.end_idx = count
	tt.taunts.sets[key] = set
end
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.name = "lord_head_" .. i .. "_run"
	s.offset = v(i == 1 and 55 or -55, 0)
	s.z = Z_OBJECTS + 1
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	local ts = store.tick_ts
	local taunt = ts + math.random(40, 60)
	local speak = function(set, index)
		SU.y_show_taunt_set(store, this.taunts, set, index, v(570, 680), 2, true)
	end
	if not store.restarted then
		speak("INTRO", 1)
		speak("INTRO", 2)
	end
	while store.wave_group_number < 16 do
		local angle = (store.tick_ts - ts) * 0.65
		for i, s in ipairs(this.render.sprites) do
			local sign = i == 1 and 1 or -1
			s.offset.x = sign * 55 * math.cos(angle)
			s.offset.y = sign * 24.75 * math.sin(angle)
		end
		if store.wave_group_number > 0 and store.tick_ts >= taunt then
			speak("BATTLE")
			taunt = store.tick_ts + math.random(40, 60)
		end
		coroutine.yield()
	end
	speak("BOSSFIGHT", 1)
	speak("BOSSFIGHT", 2)
	SU.fade_out_entity(store, this, 0, 0.33)
	local names = {"enemy_lord_of_afterlife", "enemy_lord_of_afterlife_2"}
	local paths = {{1, 30}, {3, 40}}
	local bosses, effects = {}, {}
	local first = math.random(1, 2)
	S:queue("stage_kr4_029_ghostsummon_part1")
	for i, path in ipairs(paths) do
		local idx = i == 1 and first or 3 - first
		local boss = E:create_entity(names[idx])
		boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = path[1], 1, path[2]
		boss.pos = P:node_pos(path[1], 1, path[2])
		bosses[i] = boss
		effects[i] = SU.insert_sprite(store, "decal_kr4_029_summon" .. idx, boss.pos)
	end
	U.y_wait_unconditional(store, 1.6)
	S:queue("stage_kr4_029_ghostsummon_part2")
	U.y_wait_unconditional(store, 2.4)
	for _, boss in ipairs(bosses) do
		simulation:queue_insert_entity(boss)
	end
	signal.emit("boss_fight_start", bosses[1])
	U.y_wait_unconditional(store, 1)
	for _, effect in ipairs(effects) do
		simulation:queue_remove_entity(effect)
	end
	while store.entities[bosses[1].id] or store.entities[bosses[2].id] do
		coroutine.yield()
	end
	signal.emit("boss_fight_end")
	if bosses[1].defeated and bosses[2].defeated then
		signal.emit("boss-killed", bosses[1])
	end
	store.force_next_wave = true
	LU.kill_all_enemies(store, true)
	store.level.awaiting_boss = false
	simulation:queue_remove_entity(this)
end
