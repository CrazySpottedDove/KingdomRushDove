local E = require("entity_db")
local LU = require("level_utils")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local shoutbox = require("shoutbox")
local signal = require("lib.hump.signal")
local simulation = require("simulation")
local v = V.v

for _, name in ipairs({"axe", "belt", "hand", "helmet", "shoulder"}) do
	local part = E:register_t("decal_kr4_029_" .. name, "decal_scripted")
	E:add_comps(part, "ui", "tween")
	part.ui.can_select = false
	part.ui.click_rect = V.r(-30, -40, 60, 52)
	part.render.sprites[1].animated = false
	part.render.sprites[1].name = "stage_28_" .. name .. "_0001"
	local shadow = E:clone_c("sprite")
	shadow.animated = false
	shadow.name = "stage_28_" .. name .. "_0003"
	shadow.z = Z_DECALS + 1
	shadow.hidden = true
	part.render.sprites[2] = shadow
	part.tween.disabled = true
	part.tween.props[1].name = "offset"
	part.tween.props[1].keys = {{0, v(0, 0)}, {0.4, v(0, 14)}, {0.8, v(0, 10)}, {1.2, v(0, 14)}, {2.2, v(0, 814)}}
	part.tween.props[2] = E:clone_c("tween_prop")
	part.tween.props[2].sprite_id = 2
	part.tween.props[2].keys = {{2, 255}, {2.5, 0}}
	part.main_script.update = function(this, store)
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.can_click = false
		S:queue("stage_kr4_029_blackburn_armourpieces")
		store.level.parts = store.level.parts + 1
		local sprite = this.render.sprites[1]
		sprite.name = "stage_28_" .. name .. "_0002"
		sprite.z = Z_OBJECTS_SKY
		this.render.sprites[2].hidden = false
		this.tween.ts = store.tick_ts
		this.tween.disabled = false
	end
end

local tt = E:register_t("decal_kr4_029_buff", "decal_tween")
tt.render.sprites[1].name = "stage_28_modifier_tower_loop"
tt.render.sprites[1].anchor.y = 0.4
tt.render.sprites[1].z = Z_OBJECTS + 1
tt.tween.props[1].keys = {{0, 0}, {0.2, 255}, {4.8, 255}, {5, 0}}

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
			affected[tower] = true
			SU.insert_sprite(store, "decal_kr4_029_buff", tower.pos)
		end
	end
	U.y_wait_unconditional(store, 5)
	for tower in pairs(affected) do
		SU.remove_tower_damage_factor_buff(tower, 0.5)
	end
	SU.fade_out_entity(store, this, 0, 0.5)
	this.tween.remove = true
end

for i, suffix in ipairs({"_2", ""}) do
	local fx = E:register_t("decal_kr4_029_summon" .. i, "decal_tween")
	fx.render.sprites[1].name = "lord_of_afterlife_effect" .. suffix .. "_run"
	fx.render.sprites[1].z = Z_EFFECTS
	fx.render.sprites[1].anchor.y = 0.133
	fx.tween.props[1].keys = {{0, 0}, {0.33, 255}, {4.67, 255}, {5, 0}}
end

tt = E:register_t("decal_kr4_029_statue", "decal_static")
tt.render.sprites[1].name = "statue_mask"
tt.render.sprites[1].z = Z_BACKGROUND_COVERS

tt = E:register_t("decal_kr4_029_lords", "decal_scripted")
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.name = "lord_head_" .. i .. "_run"
	s.offset = v(i == 1 and -78 or 78, 0)
	tt.render.sprites[i] = s
end

local colors = {{0, 204, 204, 255}, {154, 110, 255, 255}}
local points = {v(404, 664), v(616, 664)}

tt.main_script.update = function(this, store)
	local sprites = this.render.sprites
	local angle = 0
	local function move_heads()
		local x = 78 * math.cos(angle)
		local y = 40 * math.sin(angle)
		local bob = 4 * math.sin(store.tick_ts * 3)
		for i = 1, 2 do
			local sign = i == 1 and -1 or 1
			local s = sprites[i]
			s.offset.x = sign * x
			s.offset.y = sign * (y + bob)
			s.z = sign * y > 0 and Z_BACKGROUND_BETWEEN or Z_OBJECTS
		end
	end
	local function speak(key, side, width)
		local speaker = sprites[1].offset.x < 0 and side or 3 - side
		shoutbox.show(store, {
			text_key = "ENEMY_ANCIENT_GHOST_" .. key,
			pos = points[side],
			duration = 2,
			dialog = colors[speaker],
			bg_color = {32, 39, 42, 255},
			font = "taunts",
			font_size = 13,
			line_height = 1,
			max_width = width or 160,
			padding = 14,
			tail = side == 1 and "side-right" or "side-left"
		})
		local stop = store.tick_ts + 2
		while store.tick_ts < stop do
			move_heads()
			coroutine.yield()
		end
	end
	if not store.restarted then
		speak("INTRO_TAUNT_1", 1)
		speak("INTRO_TAUNT_2", 2)
		signal.emit("show-gui")
		store.wave_spawn_thread = this.wave_thread
	end
	local taunt = store.tick_ts + 20
	while not store.level.summoning do
		local start = store.tick_ts
		local from = angle
		while store.tick_ts - start < 5 and not store.level.summoning do
			angle = from + (store.tick_ts - start) * math.pi / 5
			move_heads()
			coroutine.yield()
		end
		if not store.level.summoning then
			angle = (from + math.pi) % (2 * math.pi)
			if store.wave_group_number > 0 and store.tick_ts >= taunt then
				local side = math.random(1, 2)
				speak("BATTLE_TAUNT_" .. math.random(1, 5), side, 174)
				taunt = store.tick_ts + 20
			end
		end
	end
	signal.emit("hide-gui")
	local start = store.tick_ts
	local from = angle
	local target = math.floor(angle / math.pi + 0.5) * math.pi
	while store.tick_ts - start < 0.6 do
		angle = from + (target - from) * (store.tick_ts - start) / 0.6
		move_heads()
		coroutine.yield()
	end
	angle = target
	speak("BOSSFIGHT_START_1", 1)
	speak("BOSSFIGHT_START_2", 2)
	SU.fade_out_entity(store, this, 0, 0.33)
	local names = {"enemy_lord_of_afterlife", "enemy_lord_of_afterlife_2"}
	local paths = {{1, 30}, {3, 40}}
	local bosses = {}
	local first = math.random(1, 2)
	S:queue("stage_kr4_029_ghostsummon_part1")
	for i, path in ipairs(paths) do
		local idx = i == 1 and first or 3 - first
		local boss = E:create_entity(names[idx])
		boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = path[1], 1, path[2]
		boss.pos = P:node_pos(path[1], 1, path[2])
		bosses[i] = boss
		SU.insert_sprite(store, "decal_kr4_029_summon" .. idx, boss.pos)
	end
	U.y_wait_unconditional(store, 1.6)
	S:queue("stage_kr4_029_ghostsummon_part2")
	U.y_wait_unconditional(store, 2.4)
	for _, boss in ipairs(bosses) do
		simulation:queue_insert_entity(boss)
	end
	signal.emit("show-gui")
	signal.emit("boss_fight_start", bosses[1])
	store.level.summoning = false
	coroutine.yield()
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
