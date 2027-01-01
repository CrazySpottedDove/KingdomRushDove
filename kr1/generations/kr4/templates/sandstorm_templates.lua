local P = require("path_db")
local signal = require("lib.hump.signal")
local cinematic = require("kr1.generations.kr4.data.cinematic")
local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_hh_malagar", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-21, -15, 42, 50)
tt.render.sprites[1].prefix = "kr4_hh_special_malagar"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].z = Z_OBJECTS_COVERS
tt.steps = {"run"}
tt.sounds = {{{"special_malagar_appear", 0}, {"special_malagar_disappear", 1.2}}}
tt.main_script.update = function(this, store)
	local move = store.tick_ts + math.random(5, 8)
	repeat
		for i, animation in ipairs(this.steps) do
			while not this.ui.clicked do
				if this.moving and store.tick_ts >= move then
					U.y_animation_play_default(this, "moving", nil, store.tick_ts)
					U.animation_start_default(this, "idle", nil, store.tick_ts, true)
					move = store.tick_ts + math.random(5, 8)
				end
				coroutine.yield()
			end
			this.ui.clicked = nil
			local special = this.blacksmith and math.random() < 0.1
			for _, sound in ipairs(this.sounds[special and 2 or i]) do
				S:queue(sound[1], {
					delay = sound[2]
				})
			end
			U.y_animation_play_default(this, special and "special" or animation, nil, store.tick_ts)
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		end
	until not this.blacksmith
	simulation:queue_remove_entity(this)
end

for _, name in ipairs({"sand_mysthic_healing", "sand_mysthic_ray_explosion", "magic_carpet_explosion", "djini_polymorph_unit_effect"}) do
	tt = E:register_t("fx_kr4_hh_" .. name, "fx")
	tt.render.sprites[1].name = "kr4_hh_" .. name .. "_run"
end

tt = E:register_t("decal_kr4_hh_sand_mysthic_healing", "decal_tween")
tt.render.sprites[1].name = "kr4_hh_sand_mysthic_healing_modifier_run"
tt.render.sprites[1].anchor.y = 0.3
tt.render.sprites[1].z = Z_EFFECTS
tt.tween.props[1].keys = {{0, 255}, {2, 255}, {2.266, 0}}

tt = E:register_t("decal_kr4_hh_drummer_ring", "decal_tween")
tt.render.sprites[1].name = "kr4_hh_war_elephant_drummer_decal_run"
tt.render.sprites[1].z = Z_DECALS
tt.tween.props[1].keys = {{0, 0}, {0.5, 255}, {2.5, 255}, {3, 0}}

tt = E:register_t("decal_kr4_hh_drummer_buff", "decal_kr4_hh_drummer_ring")
E:add_comps(tt, "main_script")
tt.render.sprites[1].name = "kr4_hh_war_elephant_drummer_buff_unit_run"
tt.tween.remove = false
tt.tween.props[1].keys = {{0, 0}, {0.5, 255}, {1.5, 255}, {2, 0}}
tt.main_script.update = function(this, store)
	local e = this.target
	this.pos = e.pos
	U.speed_mul(e, 1.5)
	for i = 1, 4 do
		if e.health.dead then
			break
		end
		U.heal(e, 15)
		U.y_wait_unconditional(store, 0.5)
	end
	U.speed_div(e, 1.5)
	e.drummer_buff = nil
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_hh_sand_tower", "decal_scripted")
tt.render.sprites[1].prefix = "kr4_hh_djini_sand_tower"
tt.render.sprites[1].name = "start"
tt.render.sprites[1].anchor.y = 0.34
tt.render.sprites[1].offset.y = 20
tt.render.sprites[1].sort_y_offset = -1
tt.main_script.update = function(this, store)
	local tower = this.target
	SU.tower_block_inc(tower)
	U.sprites_hide(tower, nil, nil, true)
	U.y_animation_play_default(this, "start", nil, store.tick_ts)
	U.animation_start_default(this, "loop", nil, store.tick_ts, true)
	U.y_wait(store, 10, function()
		return not store.entities[tower.id]
	end)
	U.animation_start_default(this, "end", nil, store.tick_ts, false)
	U.y_wait(store, 0.33)
	U.sprites_show(tower, nil, nil, true)
	SU.tower_block_dec(tower)
	U.y_animation_wait_default(this)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_hh_sheep", "decal_scripted")
tt.render.sprites[1].prefix = "kr4_hh_desert_sheep"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor = V.v(0.5, 0.33)
tt.main_script.update = function(this, store)
	local e = this.target
	if math.random() < 0.5 then
		this.render.sprites[1].prefix = "kr4_hh_high_sorcerer_ostrich"
	end
	SU.stun_inc(e)
	U.unblock_target(store, e)
	U.sprites_hide(e, nil, nil, true)
	e.health_bar.hidden = true
	SU.insert_sprite(store, "fx_kr4_hh_djini_polymorph_unit_effect", e.pos)
	local start = store.tick_ts
	U.y_wait(store, 15, function()
		return e.health.dead or not store.entities[e.id] or this.source.health.dead and store.tick_ts - start >= 5
	end)
	SU.stun_dec(e)
	e.polymorphed = nil
	if not e.health.dead then
		U.sprites_show(e, nil, nil, true)
		e.health_bar.hidden = false
		SU.insert_sprite(store, "fx_kr4_hh_djini_polymorph_unit_effect", e.pos)
	end
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_hh_archer", "decal_scripted")
tt.render.sprites[1].prefix = "kr4_hh_hammerhold_archer_tower"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor.y = 0.156
tt.render.sprites[1].offset.y = -9
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].prefix = "kr4_hh_hammerhold_archer_tower_shooter"
tt.render.sprites[2].name = "idle"
tt.render.sprites[2].anchor.y = 0.325
tt.render.sprites[2].offset.y = 27
tt.render.sprites[2].draw_order = 2
tt.main_script.update = function(this, store)
	local roof = this.roof
	local origin = this.pos + this.render.sprites[2].offset
	local start = store.tick_ts
	local range = roof and math.random(175, 225) or 290
	if roof then
		S:queue("roof_archer_spawn")
		U.y_animation_play_default(this, "spawn", nil, start)
		U.animation_start_default(this, "idleRight", nil, store.tick_ts, true)
	end
	while not store.waves_finished and (not roof or store.tick_ts - start < 10) do
		local target = U.find_nearest_soldier(store.soldiers, origin, roof and 25 or 0, range, F_RANGED, 0)
		if target and store.wave_group_number > 0 then
			local flip = target.pos.x < origin.x
			local up = target.pos.y > origin.y
			local shot = up and "shootUp" or "shootDown"
			if roof then
				U.animation_start_default(this, shot .. (flip and "Left" or "Right"), false, store.tick_ts, false)
			else
				U.animation_start(this, shot, flip, store.tick_ts, false, 2)
			end
			U.y_wait_unconditional(store, roof and 0.43 or 0.4)
			local offset = roof and V.v(0, 5) or V.v(flip and -4 or 4, up and 7 or 9)
			local b = SU.insert_sprite(store, "bullet_kr4_hh_arrow", origin + offset, true)
			if roof then
				b.bullet.damage_min, b.bullet.damage_max = 10, 20
			else
				b.bullet.damage_min, b.bullet.damage_max = 14, 18
				b.render.sprites[1].name = "kr4_hh_hammerhold_archer_arrow_travel"
			end
			b.bullet.from, b.bullet.to = V.vclone(b.pos), target.pos + target.unit.hit_offset
			b.bullet.source_id, b.bullet.target_id = this.id, target.id
			U.y_wait_unconditional(store, roof and 0.47 + math.random() * 0.4 or 0.3)
			if roof then
				U.animation_start_default(this, "idleRight", nil, store.tick_ts, true)
			else
				U.animation_start(this, up and "idleUp" or "idle", flip, store.tick_ts, true, 2)
			end
		else
			U.y_wait_unconditional(store, 0.2)
		end
	end
	if roof then
		S:queue("roof_archer_out")
		U.y_animation_play_default(this, "out", nil, store.tick_ts)
		simulation:queue_remove_entity(this)
	end
end

local function fight_ready(store)
	return store.wave_group_number >= 15
end

local function seated_animation(store, actor, name, interruptible)
	U.animation_start_default(actor, name, nil, store.tick_ts, false)
	while actor.render.sprites[1].runs == 0 do
		if interruptible and fight_ready(store) then
			return true
		end
		coroutine.yield()
	end
end

local function speak(store, actor, key, count, color, x, y, tail)
	for i = 1, count do
		cinematic.speak(store, key .. (count == 1 and math.random(5) or i), V.v(actor.pos.x + x, actor.pos.y + y), tail, color, 2.5)
		if U.y_wait(store, 2.5, count == 1 and fight_ready) then
			require("shoutbox").clear(store.game_gui)
			return true
		end
	end
end

local function seated_taunt(store, actor, key, count)
	local interruptible = count == 1
	if seated_animation(store, actor, "sitTauntIn", interruptible) then
		return
	end
	U.animation_start(actor, "sitTauntLoop", nil, store.tick_ts, true, nil, true)
	if U.y_wait(store, 0.3, interruptible and fight_ready) then
		return
	end
	if speak(store, actor, "ENEMY_MALIK_" .. key, count, "orange", 40, 48, "bottom-left") then
		return
	end
	seated_animation(store, actor, "sitTauntEnd", interruptible)
	U.animation_start(actor, "sitIdle", nil, store.tick_ts, true, nil, true)
end

local function teleport(store, actor, entering)
	S:queue("mirage_special_teleport")
	SU.insert_sprite(store, entering and "fx_kr4_hh_mirage_smoke_in" or "fx_kr4_hh_mirage_smoke_out", actor.pos)
	U.y_animation_play_default(actor, entering and "goIn" or "goOut", true, store.tick_ts)
	if entering then
		U.animation_start(actor, "idle", true, store.tick_ts, true, nil, true)
	else
		simulation:queue_remove_entity(actor)
	end
end

tt = E:register_t("controller_kr4_hh_boss")
E:add_comps(tt, "main_script", "pos")
tt.main_script.update = function(this, store)
	local malik = this.boss == "malik"
	local alric = this.boss == "alric"
	local actor = this.actor
	if actor then
		cinematic.start_intro(store)
		if malik then
			seated_taunt(store, actor, "INTRO_TAUNT_", 2)
		else
			teleport(store, actor, true)
			speak(store, actor, "ENEMY_MIRAGE_INTRO_TAUNT_", 2, "red", -30, 40, "bottom-right")
			teleport(store, actor, false)
		end
		cinematic.end_intro(store, this.wave_thread)
	end
	local taunt, gesture = store.tick_ts + math.random(10, 20), store.tick_ts + math.random(7, 15)
	while store.wave_group_number < 15 do
		if malik and store.tick_ts >= taunt then
			seated_taunt(store, actor, "BATTLE_TAUNT_", 1)
			taunt, gesture = store.tick_ts + math.random(10, 20), gesture + 5
		elseif malik and store.tick_ts >= gesture then
			local angry = math.random(2) == 1
			S:queue(angry and "malik_sitted_taunt_bolt" or "malik_sitted_taunt_laught", {
				delay = angry and 0.1 or 0.16
			})
			seated_animation(store, actor, angry and "sitAngry" or "sitLaugh", true)
			U.animation_start(actor, "sitIdle", nil, store.tick_ts, true, nil, true)
			gesture, taunt = store.tick_ts + math.random(7, 15), taunt + 5
		end
		if not fight_ready(store) then
			coroutine.yield()
		end
	end
	local pi = this.path
	local ni = malik and 45 or alric and 65 or 55
	local pos = P:node_pos(pi, 1, ni)
	signal.emit("hide-gui")
	signal.emit("start-cinematic")
	if malik then
		seated_taunt(store, actor, "PRE_FIGHT_TAUNT_", 2)
		S:queue("malik_pre_fight", {
			delay = 0.866
		})
		U.y_animation_play_default(actor, "sitJump", nil, store.tick_ts)
	elseif alric then
		actor = SU.insert_sprite(store, "decal_kr4_036_alric", P:node_pos(pi, 1, 34))
		S:queue("alric_twister", {
			delay = 2
		})
		U.y_animation_play_default(actor, "twisterInit", nil, store.tick_ts)
		U.animation_start(actor, "twisterWalk", false, store.tick_ts, true, nil, true)
		local start, x, y = store.tick_ts, actor.pos.x, actor.pos.y
		while store.tick_ts - start < 2 do
			local t = (store.tick_ts - start) / 2
			actor.pos.x, actor.pos.y = x + (pos.x - x) * t, y + (pos.y - y) * t
			coroutine.yield()
		end
		actor.pos:copy(pos)
		U.y_animation_play_default(actor, "twisterOut", nil, store.tick_ts)
		U.y_animation_play_default(actor, "tauntIn", nil, store.tick_ts)
		U.animation_start(actor, "tauntLoop", nil, store.tick_ts, true, nil, true)
		speak(store, actor, "ENEMY_ALRIC_BOSSFIGHT_INTRO_TAUNT_", 2, "red", 30, 40, "bottom-left")
		U.y_animation_play_default(actor, "tauntOut", nil, store.tick_ts)
	else
		actor = SU.insert_sprite(store, "decal_kr4_034_mirage", pos)
		teleport(store, actor, true)
		speak(store, actor, "ENEMY_MIRAGE_BOSSFIGHT_INTRO_TAUNT_", 2, "red", -30, 40, "bottom-right")
	end
	simulation:queue_remove_entity(actor)
	local boss = SU.insert_sprite(store, "enemy_" .. this.boss, malik and actor.pos or pos, this.boss == "mirage_path")
	if malik then
		U.bans_add(boss.vis, F_ALL)
		boss.health.ignore_damage = true
	end
	boss.nav_path.pi, boss.nav_path.spi, boss.nav_path.ni = pi, 1, ni
	boss.reinforcements = this.reinforcements
	S:queue("MusicBossFight_kr4_" .. this.stage)
	signal.emit("end-cinematic")
	signal.emit("show-gui")
	signal.emit("boss_fight_start", boss)
	coroutine.yield()
	while store.entities[boss.id] and not boss.health.dead do
		coroutine.yield()
	end
	signal.emit("boss_fight_end")
	while store.entities[boss.id] and not boss.defeated do
		coroutine.yield()
	end
	if boss.defeated then
		signal.emit("boss-killed", boss)
	end
	store.level.awaiting_boss = false
	simulation:queue_remove_entity(this)
end

tt = E:register_t("controller_kr4_hh_ambush")
E:add_comps(tt, "main_script", "pos")
tt.main_script.update = function(this, store)
	local wave, start, index = 0, store.tick_ts, 1
	local spawns = {}
	while not store.level.boss_defeated and (index <= #this.schedule or #spawns > 0) do
		local ts = store.tick_ts
		if wave ~= store.wave_group_number then
			wave, start = store.wave_group_number, ts
		end
		local event = this.schedule[index]
		while event and event[1] <= wave and (event[1] < wave or event[2] <= ts - start) do
			if event[5] then
				spawns[#spawns + 1] = {
					event = event,
					ts = ts,
					index = 1
				}
			else
				SU.insert_sprite(store, "decal_kr4_036_roof", V.v(event[3], event[4]))
			end
			index = index + 1
			event = this.schedule[index]
		end
		for i = #spawns, 1, -1 do
			local batch = spawns[i]
			if ts >= batch.ts then
				local cfg, n = batch.event, batch.index
				local name = this.nomads and "legion_nomad" or n <= cfg[9] and "hammerhold_citizen_rugmerchant" or n <= cfg[9] + cfg[10] and "hammerhold_citizen_snakecharmer" or "hammerhold_citizen"
				local pos = this.nomads and V.v(cfg[3] + math.random(-4, 4), cfg[4] + math.random(-4, 4)) or cfg[3]
				local e = SU.insert_sprite(store, "enemy_" .. name, pos, cfg[11])
				e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = cfg[5], cfg[6], cfg[7]
				e.ambush = this.nomads
				if not this.nomads then
					e.motion.forced_waypoint = V.vclone(cfg[4])
				end
				if n == cfg[12] then
					table.remove(spawns, i)
				else
					batch.ts, batch.index = ts + cfg[8], n + 1
				end
			end
		end
		coroutine.yield()
	end
	simulation:queue_remove_entity(this)
end
