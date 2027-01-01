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

tt = E:register_t("mod_kr4_plant_sickness", "mod_slow")
E:add_comps(tt, "render")
tt.modifier.duration = 1.5
tt.slow.factor = 0.7
tt.render.sprites[1].name = "sulfur_alchemist_heal_fx_run"
tt.render.sprites[1].z = Z_EFFECTS

tt = E:register_t("decal_kr4_plant_tongue", "decal")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "kr4_dino_asst_carnivorousplant_spitpart_tongueray"
tt.render.sprites[1].anchor = v(0, 0.5)
tt.render.sprites[1].z = Z_EFFECTS
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "kr4_dino_asst_carnivorousplant_tongueknot"
tt.render.sprites[2].z = Z_EFFECTS
tt.render.sprites[2].draw_order = 2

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
		if kind == "venom" then
			S:queue("carnivorous_plant_venom_impact", {
				delay = 0.1
			})
			local targets = U.find_soldiers_in_range(store.soldiers, this.to, 0, 45, 0, F_FLYING)
			for _, target in ipairs(targets or {}) do
				U.queue_damage(store, E.assign_damage(DAMAGE_MAGICAL, math.random(4, 6), this.source_id, target.id))
			end
		else
			S:queue("carnivorous_plant_impact")
		end
		SU.insert_sprite(store, "fx_kr4_carnivorous_plant_" .. kind .. "_fx", this.to)
		SU.insert_sprite(store, (kind == "venom" and "decal_kr4_" or "fx_kr4_") .. "carnivorous_plant_" .. kind .. "_decal", this.to)
		simulation:queue_remove_entity(this)
	end
end

tt = E:register_t("decal_kr4_carnivorous_plant_def", "decal_scripted")
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "kr4_carnivorous_plant_def"
tt.tongue_range = 80
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "kr4_dino_asst_carnivorousplant_shadow"
tt.render.sprites[2].z = Z_DECALS + 1
tt.main_script.update = function(this, store)
	local shoot, swallow, wave = 0, 0, -1
	local awake = false
	local function eligible(e)
		return not e.tunnel_exit and not e.swallowed and not U.get_modifier(e, "mod_kr4_plant_sickness")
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
				local flip = target.pos.x > this.pos.x
				S:queue("carnivorous_plant_venom_shoot", {
					delay = 0.1666
				})
				U.animation_start_default(this, "venom", flip, store.tick_ts, false)
				U.y_wait_unconditional(store, 0.3)
				local shot = SU.insert_sprite(store, "decal_kr4_carnivorous_plant_venom_proyectile", v(this.pos.x + (flip and -5 or 5), this.pos.y + 5))
				shot.source_id = this.id
				shot.to = V.vclone(target.pos)
				U.y_animation_wait_default(this)
				U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			end
		end
		if awake and store.tick_ts >= swallow then
			swallow = store.tick_ts + 0.15
			for _, c in ipairs(this.centers) do
				local point = v(this.pos.x + c[1], this.pos.y + c[2])
				local target = U.find_nearest_enemy(store, point, 0, this.tongue_range, F_TELEPORT, bit.bor(F_BOSS, F_FLYING), eligible)
				if target then
					local pi, ni = c[5] and math.random(c[3], c[5]) or c[3], c[4]
					local flip = target.pos.x > this.pos.x
					swallow = store.tick_ts + 2
					S:queue("carnivorous_plant_eating", {
						delay = 0.2333
					})
					target.swallowed = true
					U.animation_start_default(this, "teleIn", flip, store.tick_ts, false)
					U.y_wait_unconditional(store, 0.25)
					local tongue = SU.insert_sprite(store, "decal_kr4_plant_tongue", v(this.pos.x + (flip and 19 or -19), this.pos.y + 17))
					local ray, knot = unpack(tongue.render.sprites)
					local start = store.tick_ts
					while store.tick_ts - start < 0.15 and store.entities[target.id] and not target.health.dead do
						local delta = target.pos + target.unit.hit_offset - tongue.pos
						ray.r = math.atan2(delta.y, delta.x)
						ray.scale = v(math.sqrt(delta.x * delta.x + delta.y * delta.y) / 62.199, 1)
						knot.offset = delta
						knot.alpha = 255 * (1 - (store.tick_ts - start) / 0.15)
						coroutine.yield()
					end
					simulation:queue_remove_entity(tongue)
					if store.entities[target.id] and not target.health.dead then
						local bar_hidden = target.health_bar.hidden
						U.bans_add(target.vis, F_ALL)
						U.unblock_all(store, target)
						SU.stun_inc(target)
						U.sprites_hide(target, nil, nil, true)
						target.health_bar.hidden = true
						local to = P:node_pos(pi, target.nav_path.spi, ni)
						U.y_animation_wait_default(this)
						flip = to.x > this.pos.x
						U.animation_start_default(this, "teleOut", flip, store.tick_ts, false)
						S:queue("carnivorous_plant_throw", {
							delay = 0.5333
						})
						U.y_wait_unconditional(store, 0.47)
						local spit = SU.insert_sprite(store, "decal_kr4_carnivorous_plant_spit_proyectile", v(this.pos.x + (flip and 10 or -10), this.pos.y + 45))
						spit.to = to
						U.y_wait_unconditional(store, 0.45)
						if store.entities[target.id] and not target.health.dead then
							U.unblock_all(store, target)
							target.motion.forced_waypoint = nil
							target.nav_path.pi, target.nav_path.ni = pi, ni
							target.pos.x, target.pos.y = to.x, to.y
							U.set_destination(target, P:next_entity_node(target, store.tick_length))
							target.health_bar.hidden = bar_hidden
							local mod = E:create_entity("mod_kr4_plant_sickness")
							mod.modifier.source_id, mod.modifier.target_id = this.id, target.id
							simulation:queue_insert_entity(mod)
						end
						U.sprites_show(target, nil, nil, true)
						SU.stun_dec(target)
						U.bans_remove(target.vis, F_ALL)
					end
					target.swallowed = nil
					U.animation_start_default(this, "idle", nil, store.tick_ts, true)
					break
				end
			end
		end
		coroutine.yield()
	end
	simulation:queue_remove_entity(this)
end
