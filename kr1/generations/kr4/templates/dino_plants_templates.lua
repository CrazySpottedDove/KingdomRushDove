local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")
local v = V.v

local tt = E:register_t("mod_kr4_plant_venom", "mod_poison")
tt.modifier.duration = 1
tt.dps.damage_min, tt.dps.damage_max = 4, 4
tt.dps.damage_every = 0.33
tt.dps.kill = true
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_carnivorous_plant_venom_modifier"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].size_names = nil

tt = E:register_t("mod_kr4_plant_slow", "mod_slow")
tt.modifier.duration = 2
tt.slow.factor = 0.3

for _, name in ipairs({"spit_fx", "spit_decal", "venom_fx"}) do
	tt = E:register_t("fx_kr4_carnivorous_plant_" .. name, "fx")
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].prefix = "kr4_carnivorous_plant_" .. name
	tt.render.sprites[1].name = "run"
	tt.render.sprites[1].z = name == "spit_decal" and Z_DECALS + 1 or Z_EFFECTS
end

tt = E:register_t("decal_kr4_carnivorous_plant_venom_decal", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_carnivorous_plant_venom_decal"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].z = Z_DECALS + 1
tt.main_script.update = function(this, store)
	local stop = store.tick_ts + 4.5
	U.y_animation_play_default(this, "in", nil, store.tick_ts)
	U.animation_start_default(this, "run", nil, store.tick_ts, true)
	while store.tick_ts < stop do
		local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 52.5, F_POISON, F_FLYING)
		for _, target in ipairs(targets or {}) do
			for _, name in ipairs({"mod_kr4_plant_venom", "mod_kr4_plant_slow"}) do
				local mod = U.get_modifier(target, name)
				if mod then
					mod.modifier.ts = store.tick_ts
				else
					mod = E:create_entity(name)
					mod.modifier.source_id = this.id
					mod.modifier.target_id = target.id
					simulation:queue_insert_entity(mod)
				end
			end
		end
		U.y_wait_unconditional(store, 0.1)
	end
	U.y_animation_play_default(this, "out", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end

for _, kind in ipairs({"venom", "spit"}) do
	tt = E:register_t("decal_kr4_carnivorous_plant_" .. kind .. "_proyectile", "decal_scripted")
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].prefix = "kr4_carnivorous_plant_" .. kind .. "_proyectile"
	tt.render.sprites[1].name = kind == "venom" and "idle" or "run"
	tt.render.sprites[1].z = Z_EFFECTS
	tt.main_script.update = function(this, store)
		SU.y_fly_to(this, store, this.to, 0.45, 60)
		S:queue(kind == "venom" and "carnivorous_plant_venom_impact" or "carnivorous_plant_impact")
		SU.insert_sprite(store, "fx_kr4_carnivorous_plant_" .. kind .. "_fx", this.to)
		SU.insert_sprite(store, (kind == "venom" and "decal_kr4_" or "fx_kr4_") .. "carnivorous_plant_" .. kind .. "_decal", this.to)
		simulation:queue_remove_entity(this)
	end
end

local function destination(this, target, center)
	if center[3] then
		return center[3], center[4]
	end
	local np = target.nav_path
	local left = P:nodes_to_defend_point(np.pi, np.spi, np.ni)
	local nodes = P:nearest_nodes(2 * this.pos.x - target.pos.x, target.pos.y, nil, nil, true)
	for _, node in ipairs(nodes) do
		local remaining = P:nodes_to_defend_point(node[1], node[2], node[3])
		if remaining > 0 and remaining < left then
			return node[1], node[3]
		end
	end
end

local centers = {{170, 190}, {190, 170}, {170, -190}, {190, -170}}

tt = E:register_t("decal_kr4_carnivorous_plant_def", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_carnivorous_plant_def"
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "kr4_dino_asst_carnivorousplant_shadow"
tt.render.sprites[2].z = Z_DECALS + 1
tt.main_script.update = function(this, store)
	local shoot, swallow, wave = 0, 0, -1
	local awake = false
	local sprite = this.render.sprites[1]
	local function eligible(e)
		return not e.tunnel_exit and not e.swallowed and (not e.spit_ts or store.tick_ts - e.spit_ts >= 8)
	end
	while not this.eaten do
		if store.wave_group_number ~= wave then
			wave = store.wave_group_number
			local active = wave > 0 and (not this.active_waves or table.contains(this.active_waves, wave))
			if awake ~= active then
				U.y_animation_play_default(this, active and "to_idle" or "to_sleep", nil, store.tick_ts)
			end
			awake = active
			U.animation_start_default(this, awake and "idle" or "sleep", nil, store.tick_ts, true)
		end
		if awake and store.tick_ts >= shoot then
			local target = U.find_nearest_soldier(store.soldiers, this.pos, 0, 165, F_POISON, F_FLYING)
			shoot = store.tick_ts + (target and 4 or 0.2)
			if target then
				U.animation_start_default(this, "venom", target.pos.x < this.pos.x, store.tick_ts, false)
				U.y_wait_unconditional(store, 0.3)
				S:queue("carnivorous_plant_venom_shoot")
				local shot = SU.insert_sprite(store, "decal_kr4_carnivorous_plant_venom_proyectile", v(this.pos.x, this.pos.y + 25))
				shot.to = V.vclone(target.pos)
				U.y_animation_wait_default(this)
				U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			end
		end
		if awake and store.tick_ts >= swallow then
			swallow = store.tick_ts + 0.15
			local side = not this.centers and sprite.flip_x and -1 or 1
			for _, c in ipairs(this.centers or centers) do
				local point = v(this.pos.x + c[1] * side, this.pos.y + c[2])
				local target = U.find_nearest_enemy(store, point, 0, this.centers and 80 or 50, F_TELEPORT, bit.bor(F_BOSS, F_FLYING), eligible)
				if target then
					local pi, ni = destination(this, target, c)
					if pi then
						swallow = store.tick_ts + 2.5
						S:queue("carnivorous_plant_eating")
						target.swallowed = true
						U.animation_start_default(this, "teleIn", target.pos.x < this.pos.x, store.tick_ts, false)
						U.y_wait_unconditional(store, 0.25)
						if store.entities[target.id] and not target.health.dead then
							U.unblock_all(store, target)
							SU.stun_inc(target)
							U.sprites_hide(target, nil, nil, true)
							target.health_bar.hidden = true
							local to = P:node_pos(pi, target.nav_path.spi, ni)
							U.y_animation_wait_default(this)
							U.animation_start_default(this, "teleOut", to.x < this.pos.x, store.tick_ts, false)
							S:queue("carnivorous_plant_throw")
							U.y_wait_unconditional(store, 0.4)
							local spit = SU.insert_sprite(store, "decal_kr4_carnivorous_plant_spit_proyectile", v(this.pos.x, this.pos.y + 45))
							spit.to = to
							U.y_wait_unconditional(store, 0.45)
							target.nav_path.pi, target.nav_path.ni = pi, ni
							target.pos.x, target.pos.y = to.x, to.y
							U.set_destination(target, P:next_entity_node(target, store.tick_length))
							target.spit_ts = store.tick_ts
							U.sprites_show(target, nil, nil, true)
							target.health_bar.hidden = false
							SU.stun_dec(target)
						end
						target.swallowed = nil
						U.animation_start_default(this, "idle", nil, store.tick_ts, true)
						break
					end
				end
			end
		end
		coroutine.yield()
	end
	simulation:queue_remove_entity(this)
end
