local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")
local cinematic = require("kr1.generations.kr4.data.cinematic")
local E = require("entity_db")

local tt = E:register_t("decal_kr4_034_aladdin", "decal_kr4_hh_malagar")
tt.render.sprites[1].prefix = "kr4_hh_aladdin_achievement"
tt.moving = true
tt.steps = {"touch", "touch", "special"}
tt.sounds = {{{"special_aladdin_tap", 0}}, {{"special_aladdin_tap", 0}}, {{"special_aladdin_unlock_part1", 0}, {"special_aladdin_unlock_part2", 2.16}}}

tt = E:register_t("decal_kr4_034_mirage", "decal")
tt.render.sprites[1].prefix = "kr4_hh_mirage"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor.y = 0.15
tt.render.sprites[2] = table.deepclone(E:get_template("enemy_mirage_path").render.sprites[2])

for _, name in ipairs({"mirage_smoke_in", "mirage_smoke_out", "mirage_hit", "mirage_back_light", "mirage_decal", "mirage_skill_decal_sand", "mirage_skill_decal_smoke"}) do
	tt = E:register_t("fx_kr4_hh_" .. name, "fx")
	tt.render.sprites[1].name = "kr4_hh_" .. name .. "_run"
end

E:get_template("fx_kr4_hh_mirage_decal").render.sprites[1].z = Z_DECALS
for _, name in ipairs({"in", "out"}) do
	local s = E:get_template("fx_kr4_hh_mirage_smoke_" .. name).render.sprites[1]
	s.anchor.y, s.z, s.sort_y_offset = 0.15, Z_OBJECTS, -2
end
local light = E:get_template("fx_kr4_hh_mirage_back_light").render.sprites[1]
light.anchor.y, light.z, light.sort_y_offset = 0.05, Z_OBJECTS, 2
for i, name in ipairs({"smoke", "sand"}) do
	local s = E:get_template("fx_kr4_hh_mirage_skill_decal_" .. name).render.sprites[1]
	s.anchor.y, s.z, s.sort_y_offset = 0.22, Z_OBJECTS, i == 1 and 2 or -2
end

tt = E:register_t("decal_kr4_034_duplicate", "decal_tween")
tt.render.sprites[1].name = "kr4_hh_mirage_decal_units_duplicate"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_DECALS
tt.render.sprites[1].alpha = 0
tt.tween.props[1].keys = {{0, 0}, {0.16, 255}, {0.84, 255}, {1, 0}}
tt.tween.props[2] = E:clone_c("tween_prop")
tt.tween.props[2].name = "scale"
tt.tween.props[2].keys = {{0, V.v(0.8, 0.8)}, {0.15, V.v(1, 1)}, {0.85, V.v(1, 1)}, {1, V.v(0.8, 0.8)}}

tt = E:register_t("decal_kr4_034_lamp", "decal_scripted")
tt.render.sprites[1].name = "kr4_hh_djini_lamp_spawn_run"
tt.render.sprites[1].loop = false
tt.main_script.update = function(this, store)
	S:queue("kr4_enemies_sandstorm_dijinni_lamp")
	S:queue("kr4_enemies_sandstorm_dijinni_spawn", {
		delay = 1
	})
	U.y_wait_unconditional(store, 1.66)
	if not store.level.boss_defeated then
		local e = SU.insert_sprite(store, "enemy_djini", V.v(this.pos.x + 10, this.pos.y + 10))
		e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = 1, 1, 133
		e.from_lamp = true
	end
	U.y_animation_wait(this)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_034_ambush", "decal_kr4_034_mirage")
E:add_comps(tt, "main_script")
tt.render.sprites[1].hidden = true
tt.render.sprites[2].hidden = true
tt.main_script.update = function(this, store)
	U.y_wait_unconditional(store, this.delay)
	local start = store.tick_ts
	U.sprites_show(this)
	S:queue("mirage_special_teleport")
	SU.insert_sprite(store, "fx_kr4_hh_mirage_smoke_in", this.pos)
	U.y_animation_play_default(this, "goIn", true, store.tick_ts)
	cinematic.speak(store, "ENEMY_MIRAGE_BATTLE_TAUNT_" .. this.line, V.v(this.pos.x - 30, this.pos.y + 40), "bottom-right", "red", 3.5)
	U.animation_start_default(this, "horn", true, store.tick_ts, false)
	S:queue("mirage_special_nomad_spawn", {
		delay = 0.7
	})
	U.y_wait_unconditional(store, 0.9)
	if this.schedule then
		SU.insert_sprite(store, "controller_kr4_034_nomads", this.pos).schedule = this.schedule
	end
	U.y_animation_wait(this)
	U.animation_start(this, "idle", true, store.tick_ts, true, nil, true)
	U.y_wait_unconditional(store, math.random(3, 6))
	local x, y, move = this.pos.x, this.pos.y, store.tick_ts
	local dx, dy = math.random(2) == 1 and 40 or -40, math.random(-10, 10)
	U.animation_start(this, "walk", dx < 0, store.tick_ts, true, nil, true)
	while store.tick_ts - move < 1 do
		local t = store.tick_ts - move
		this.pos.x, this.pos.y = x + dx * t, y + dy * t
		coroutine.yield()
	end
	U.animation_start(this, "idle", nil, store.tick_ts, true, nil, true)
	while store.tick_ts - start < 10 do
		coroutine.yield()
	end
	S:queue("mirage_special_teleport")
	SU.insert_sprite(store, "fx_kr4_hh_mirage_smoke_out", this.pos, nil, 0.23)
	U.y_animation_play_default(this, "goOut", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("controller_kr4_034_nomads")
E:add_comps(tt, "main_script", "pos")
tt.positions = {V.v(610, 358), V.v(549, 390), V.v(568, 455), V.v(527, 471)}
tt.main_script.update = function(this, store)
	local start = store.tick_ts
	local pending = {}
	for i, cfg in ipairs(this.schedule) do
		pending[i] = {
			cfg = cfg,
			ts = start + cfg[1],
			count = cfg[4]
		}
	end
	while #pending > 0 and not store.level.boss_defeated do
		for i = #pending, 1, -1 do
			local group = pending[i]
			if store.tick_ts >= group.ts then
				local cfg = group.cfg
				local pi, ni = cfg[2], cfg[3]
				local pos = pi == 4 and table.random(this.positions) or P:node_pos(pi, 1, ni)
				local e = SU.insert_sprite(store, "enemy_legion_nomad", pos)
				e.nav_path.pi, e.nav_path.spi, e.nav_path.ni = pi, 1, ni
				e.ambush = pi == 4
				group.count = group.count - 1
				if group.count == 0 then
					table.remove(pending, i)
				else
					group.ts = group.ts + cfg[5]
				end
			end
		end
		coroutine.yield()
	end
	simulation:queue_remove_entity(this)
end
