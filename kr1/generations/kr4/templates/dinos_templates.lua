local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:get_template("enemy_warhammer_guard")
tt.motion.max_speed = 33
tt.melee.attacks[1].hit_time = 0.33

tt = E:get_template("bullet_tinbeard_gunman")
tt.bullet.damage_min = 10
tt.bullet.damage_max = 16

tt = E:register_t("controller_kr4_dinos_ambience")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	while true do
		U.y_wait_unconditional(store, math.random(10, 15))
		S:queue("ambiental_sound_prehistoric_birds_var" .. math.random(1, 4))
	end
end

tt = E:register_t("decal_kr4_dino_click", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS_COVERS
tt.main_script.update = function(this, store)
	local idle = this.render.sprites[1].name
	repeat
		for _, step in ipairs(this.steps) do
			local ts = store.tick_ts + math.random(5, 10)
			while not this.ui.clicked do
				if this.random_run and store.tick_ts >= ts then
					U.y_animation_play_default(this, "run", nil, store.tick_ts)
					ts = store.tick_ts + math.random(5, 10)
				end
				coroutine.yield()
			end
			this.ui.clicked = false
			this.ui.can_click = false
			if step[2] then
				S:queue(step[2], {
					delay = step.delay or 0
				})
			end
			if step[3] then
				S:queue(step[3], {
					delay = step.second_delay or 1
				})
			end
			U.y_animation_play_default(this, step[1], nil, store.tick_ts)
			this.ui.can_click = true
		end
		if this.repeatable then
			U.animation_start_default(this, idle, nil, store.tick_ts, true)
		end
	until not this.repeatable
	this.ui.can_click = false
end

for _, name in ipairs({"velociraptor_eat_small", "velociraptor_eat_big", "prehistoric_dwarf_hit", "dino_nest_egg_explosion"}) do
	tt = E:register_t("fx_kr4_" .. name, "fx")
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].prefix = "kr4_" .. name
	tt.render.sprites[1].name = "run"
end

tt = E:register_t("decal_kr4_prehistoric_dwarf_warcry", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_prehistoric_dwarf_warcry"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_DECALS + 1
tt.main_script.update = function(this, store)
	local target = this.target
	S:queue("velociraptor_speed_buff")
	local extra = target.health.hp_max * 0.5
	target.health.hp_max = target.health.hp_max + extra
	U.heal(target, extra)
	SU.insert_unit_damage_factor_by_factor(target, 1.5)
	U.speed_mul(target, 1.3)
	target.render.sprites[1].angles.walk = {"fastWalk", "fastWalkUp", "fastWalkDown"}
	this.pos = target.pos
	U.y_wait(store, 5, function()
		return target.health.dead or not store.entities[target.id]
	end)
	target.health.hp_max = target.health.hp_max - extra
	target.health.hp = math.min(target.health.hp, target.health.hp_max)
	SU.remove_unit_damage_factor_by_factor(target, 1.5)
	U.speed_div(target, 1.3)
	target.render.sprites[1].angles.walk = {"walk", "walkUp", "walkDown"}
	target.warcry = nil
	simulation:queue_remove_entity(this)
end

local function hatch(pos, pi, spi, ni)
	local raptor = E:create_entity("enemy_velociraptor")
	raptor.nav_path.pi, raptor.nav_path.spi, raptor.nav_path.ni = pi, spi, ni
	raptor.pos = V.vclone(pos)
	raptor.render.sprites[1].name = "spawn"
	raptor.enemy.gold = 0
	simulation:queue_insert_entity(raptor)
end

tt = E:register_t("decal_kr4_velociraptor_egg", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_velociraptor_egg"
tt.render.sprites[1].name = "spawn"
tt.main_script.update = function(this, store)
	local ts = store.tick_ts
	U.y_animation_play_default(this, "spawn", nil, ts)
	U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	U.y_wait_unconditional(store, ts + 2 - store.tick_ts)
	U.y_animation_play_default(this, "shake", nil, store.tick_ts)
	U.y_wait_unconditional(store, ts + 4 - store.tick_ts)
	local node = P:nearest_nodes(this.pos.x, this.pos.y, nil, nil, true)[1]
	hatch(this.pos, node[1], node[2], node[3])
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_dino_nest_top", "decal")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_dino_nest_top"

tt = E:register_t("decal_kr4_dino_nest_bottom", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_dino_nest_bottom"
tt.render.sprites[1].z = Z_DECALS + 1
tt.main_script.update = function(this, store)
	local top = SU.insert_sprite(store, "decal_kr4_dino_nest_top", V.v(this.pos.x, this.pos.y - 16))
	local pending = {}
	local level = store.level
	local wave = 0
	while not store.waves_finished or #pending > 0 do
		if wave ~= store.wave_group_number then
			wave = store.wave_group_number
			for _, batch in ipairs(this.waves[wave] or {}) do
				pending[#pending + 1] = {
					ts = store.tick_ts + batch[1],
					count = batch[2],
					interval = batch[3],
					spi = batch[4]
				}
				level.pending_hatches = level.pending_hatches + batch[2]
			end
		end
		for i, batch in ipairs(pending) do
			if store.tick_ts >= batch.ts then
				batch.ts = batch.ts + batch.interval
				batch.count = batch.count - 1
				if batch.count == 0 then
					table.remove(pending, i)
				end
				local pos = V.v(this.spawn_pos.x + math.random(-10, 10), this.spawn_pos.y + math.random(-5, 5))
				S:queue("bush_egg_break_var" .. math.random(1, 3))
				U.animation_start_default(top, "run", nil, store.tick_ts, false)
				U.animation_start_default(this, "run", nil, store.tick_ts, false)
				SU.insert_sprite(store, "fx_kr4_dino_nest_egg_explosion", V.v(pos.x, pos.y + 20))
				hatch(pos, this.pi, batch.spi == 0 and math.random(1, 3) or batch.spi, this.ni)
				U.y_animation_wait_default(top)
				level.pending_hatches = level.pending_hatches - 1
				U.animation_start_default(this, "idle", nil, store.tick_ts, true)
				U.animation_start_default(top, "idle", nil, store.tick_ts, true)
				break
			end
		end
		coroutine.yield()
	end
end
