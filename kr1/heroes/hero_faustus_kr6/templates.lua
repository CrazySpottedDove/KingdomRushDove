local bit = require("bit")
local E = require("entity_db")
local GR = require("grid_db")
local P = require("path_db")
local scripts = require("scripts")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local km = require("lib.klua.macros")
local HU = require("hero_utils")

require("all.constants")

local band = bit.band
local bor = bit.bor
local fts = U.fts

local function level_up(this)
	local level, stats = HU.level_up_basic(this)
	local attack = this.ranged.attacks[1]
	local bullet = E:get_template(attack.bullet).bullet
	local list = this.timed_attacks.list

	bullet.damage_min = stats.ranged_damage_min[level]
	bullet.damage_max = stats.ranged_damage_max[level]

	HU.upgrade_skill(this, "talent_1", function(this, s)
		this.health.dead_lifetime = s.dead_lifetime
	end)
	HU.upgrade_skill(this, "talent_2", function(this, s)
		attack.mod = s.mod
	end)
	HU.upgrade_skill(this, "skill_a", function(this, s)
		list[1].disabled = false
		list[1].duration = s.duration[s.level]
		list[1].damage_factor = s.damage_factor[s.level]
	end)
	HU.upgrade_skill(this, "skill_b", function(this, s)
		list[2].disabled = false
		list[2].damage_min = s.damage_min[s.level]
		list[2].damage_max = s.damage_max[s.level]
	end)
	HU.upgrade_skill(this, "skill_c", function(this, s)
		list[3].disabled = false
		list[3].damage_min = s.damage_min[s.level]
		list[3].damage_max = s.damage_max[s.level]
		list[3].stun_duration = s.stun_duration[s.level]
	end)
	HU.upgrade_skill(this, "ultimate", function(this, s)
		s.active = true
		list[4].disabled = false
	end)
	HU.update_hp(this)
end

local function insert(this, store)
	this.hero.fn_level_up(this, store, true)
	this.ranged.order = U.attack_order(this.ranged.attacks)
	this.timed_attacks.list[4].disabled = not this.hero.skills.ultimate.active

	return true
end

local function on_damage(this, store, damage)
	local a = this.timed_attacks.list[1]
	local shield = this.shield

	if not shield then
		if not HU.ready_to_use_skill(a, store, this.unit.cooldown_factor) then
			return true
		end

		a.ts = store.tick_ts
		SU.hero_gain_xp_from_skill(this, this.hero.skills.skill_a)
		S:queue(a.sound)
		shield = SU.insert_sprite(store, a.shield, this.pos)
		shield.source_id = this.id
		shield.duration = a.duration
		shield.damage_factor = a.damage_factor
		shield.charges = shield.orbs
		shield.pending = {}
		this.shield = shield
	end

	local src = store.entities[damage.source_id]
	local enemy = src and store.entities[src.bullet and src.bullet.source_id or src.modifier and src.modifier.source_id or src.aura and src.aura.source_id or src.id]

	if shield.charges > 0 and enemy and enemy.enemy and not enemy.health.dead and band(enemy.vis.bans, F_RANGED) == 0 and band(damage.damage_type, bor(DAMAGE_INSTAKILL, DAMAGE_EAT, DAMAGE_DISINTEGRATE)) == 0 then
		shield.charges = shield.charges - 1
		table.insert(shield.pending, {
			target = enemy,
			value = math.ceil(damage.value * shield.damage_factor)
		})
	end

	return false
end

local function shield_update(this, store)
	local hero = store.entities[this.source_id]
	local sprites = this.render.sprites
	local start = store.tick_ts
	local refill = start

	this.pos = hero.pos
	while not hero.health.dead and store.tick_ts - start < this.duration do
		local elapsed = store.tick_ts - start
		local radius = this.radius * math.min(1, elapsed / this.open_time, (this.duration - elapsed) / this.open_time)

		sprites[1].flip_x = hero.render.sprites[1].flip_x
		sprites[1].alpha = 255 * radius / this.radius
		for i = 1, this.orbs do
			local s = sprites[i + 1]
			local angle = elapsed * this.orbit_speed + (i - 1) * 2 * math.pi / this.orbs
			local dx, dy = math.cos(angle), math.sin(angle)

			s.offset.x = dx * radius
			s.offset.y = hero.unit.mod_offset.y + dy * radius * 0.5 + this.bob_amplitude * math.sin(angle + elapsed * this.orbit_speed)
			s.z = dy > 0 and Z_FLYING_HEROES - 1 or Z_FLYING_HEROES + 1
			s.r = V.angleTo(-dy, dx * 0.5)
			s.alpha = sprites[1].alpha

			if s.hidden and store.tick_ts - refill >= this.refill_time then
				s.hidden = false
				this.charges = this.charges + 1
				refill = store.tick_ts
			end

			if not s.hidden and #this.pending > 0 then
				local q = table.remove(this.pending, 1)
				local target = q.target

				if target.health.dead then
					this.charges = this.charges + 1
				else
					local orb = E:create_entity(this.bullet_name)
					local b = orb.bullet

					orb.pos.x, orb.pos.y = this.pos.x + s.offset.x, this.pos.y + s.offset.y
					b.from:copy(orb.pos)
					b.to.x, b.to.y = target.pos.x + target.unit.hit_offset.x, target.pos.y + target.unit.hit_offset.y
					b.source_id, b.target_id = hero.id, target.id
					b.damage_min = q.value + hero.unit.damage_buff
					b.damage_max = b.damage_min
					b.damage_factor = hero.unit.damage_factor
					simulation:queue_insert_entity(orb)
					s.hidden = true
				end
			end
		end
		if this.charges == this.orbs then
			refill = store.tick_ts
		end
		coroutine.yield()
	end

	hero.shield = nil
	simulation:queue_remove_entity(this)
end

local function virulent_update(this, store)
	local m = this.modifier
	local s = this.render.sprites[1]

	while store.tick_ts - m.ts <= m.duration do
		local target = store.entities[m.target_id]

		if not target or target.health.dead then
			break
		end

		local offset = target.unit.mod_offset

		this.pos = target.pos
		s.offset.x = target.render.sprites[1].flip_x and -offset.x or offset.x
		s.offset.y = offset.y

		if s.ts < m.ts then
			U.animation_start_once_specific_no_flip(this, "in", m.ts, 1)
		elseif not s.loop and U.animation_finished_default(this) then
			U.animation_start(this, "loop", nil, store.tick_ts, true, 1, true)
		end
		s.z = s.loop and Z_OBJECTS or Z_EFFECTS + 1
		coroutine.yield()
	end

	simulation:queue_remove_entity(this)
end

local function poison_insert(this, store)
	if not scripts.mod_dps.insert(this, store) then
		return false
	end

	local aura = store.entities[this.modifier.source_id].aura

	this.dps.damage_min = aura.damage_min + aura.damage_buff
	this.dps.damage_max = aura.damage_max + aura.damage_buff
	this.modifier.damage_factor = aura.damage_factor
	return true
end

local function gas_remove(this, store)
	local enemy = store.entities[this.modifier.target_id]

	if enemy and enemy.health.dead and enemy.health.hp <= 0 and not enemy.faustus_raised and band(enemy.vis.flags, bor(F_BOSS, F_FLYING)) == 0 and band(enemy.vis.bans, F_SKELETON) == 0 and band(enemy.health.last_damage_types, bor(DAMAGE_EAT, DAMAGE_NO_SPAWNS)) == 0 then
		enemy.faustus_raised = true

		local spawn = E:create_entity(this.spawn)

		spawn.pos:copy(enemy.pos)
		spawn.corpse_id = enemy.id
		spawn.husk = enemy.unit.size >= UNIT_SIZE_MEDIUM and this.husk_big or this.husk
		simulation:queue_insert_entity(spawn)
	end

	return true
end

local function spawn_update(this, store)
	local start = store.tick_ts

	while store.entities[this.corpse_id] and store.tick_ts - start < this.max_corpse_wait do
		coroutine.yield()
	end

	local count = 0
	for _, entities in ipairs({store.soldiers, store.pending_inserts}) do
		for _, e in pairs(entities) do
			if e.faustus_husk and not e.health.dead then
				count = count + 1
			end
		end
	end

	if count < this.max_husks then
		local husk = E:create_entity(this.husk)

		husk.pos:copy(this.pos)
		husk.nav_rally.pos = V.vclone(this.pos)
		husk.nav_rally.center = V.vclone(this.pos)
		simulation:queue_insert_entity(husk)
	end
	simulation:queue_remove_entity(this)
end

local function insert_cloud(this, a, pos)
	local cloud = E:create_entity(a.aura_t)

	cloud.pos:copy(pos)
	cloud.aura.source_id = this.id
	cloud.aura.damage_min = a.damage_min
	cloud.aura.damage_max = a.damage_max
	cloud.aura.damage_buff = this.unit.damage_buff
	cloud.aura.damage_factor = this.unit.damage_factor
	simulation:queue_insert_entity(cloud)
end

local function breathe(this, store, a, skill)
	local target, targets, pos = U.find_foremost_enemy(store, this.pos, a.min_range, a.max_range, a.node_prediction, a.vis_flags, a.vis_bans, function(e)
		return GR:cell_is(e.pos.x, e.pos.y, bor(TERRAIN_LAND, TERRAIN_ICE)) and (a.gas_count or V.dist2(this.pos.x, this.pos.y + a.ignore_offset.y, e.pos.x, e.pos.y) > a.radius * a.radius)
	end)

	if not targets or #targets < a.min_targets then
		SU.delay_attack(store, a, fts(10))
		return false
	end

	if a.gas_count then
		for i = 2, #targets do
			if math.abs(pos.x - this.pos.x) >= a.offset.x then
				break
			end
			target = targets[i]
			pos = U.calculate_enemy_ffe_pos(target, a.node_prediction)
		end
		if math.abs(pos.x - this.pos.x) < a.offset.x then
			SU.delay_attack(store, a, fts(10))
			return false
		end
		S:queue(a.sound_in)
		S:queue(a.sound_taunt)
	end

	local flip = pos.x < this.pos.x
	U.animation_start(this, a.animation_in, flip, store.tick_ts, false)
	if a.cast_time then
		if SU.y_hero_wait(store, this, a.cast_time) then
			return true
		end
	elseif SU.y_hero_animation_wait(this) then
		return true
	end

	a.ts = store.tick_ts
	SU.hero_gain_xp_from_skill(this, skill)
	U.animation_start(this, a.animation_loop, flip, store.tick_ts, true)
	S:queue(a.sound_loop)

	local from = V.v(this.pos.x + (flip and -1 or 1) * a.offset.x, this.pos.y + this.flight_height + a.offset.y)
	local fx = SU.insert_sprite(store, a.fx_t, from).render.sprites[1]

	fx.r = V.angleTo(pos.x - from.x, pos.y - from.y)
	fx.scale = V.v(km.clamp(a.min_scale_x, 1.5, V.dist(from.x, from.y, pos.x, pos.y) / a.image_width), 1)

	if a.mouth_fx_t then
		SU.insert_sprite(store, a.mouth_fx_t, from, flip)
	end
	if SU.y_hero_wait(store, this, a.hit_time) then
		return true
	end

	if a.gas_count then
		local nodes = P:nearest_nodes(pos.x, pos.y, {target.nav_path.pi}, nil, true)
		if #nodes > 0 then
			local pi, spi, ni = unpack(nodes[1])

			for i = 1, a.gas_count do
				local node = ni + (i - 1) * a.gas_node_step
				if not P:is_node_valid(pi, node) then
					break
				end
				local p = P:node_pos(pi, km.zmod(spi + i - 1, 3), node)

				p.x = p.x + math.random(-a.gas_pos_spread, a.gas_pos_spread)
				insert_cloud(this, a, p)
				if SU.y_hero_wait(store, this, a.gas_every) then
					return true
				end
			end
		end
	else
		SU.insert_sprite(store, a.hit_fx_t, pos)
		insert_cloud(this, a, pos)
	end

	if not SU.y_hero_wait(store, this, a.loop_time - (store.tick_ts - a.ts)) then
		U.animation_start(this, a.animation_out, flip, store.tick_ts, false)
		SU.y_hero_animation_wait(this)
	end
	return true
end

local function update(this, store)
	local skills = this.hero.skills
	local attacks = this.timed_attacks.list
	local breath, rage, ultimate = attacks[2], attacks[3], attacks[4]

	this.health_bar.hidden = false
	U.animation_start(this, "idle", nil, store.tick_ts, true)

	while true do
		if this.health.dead then
			SU.y_hero_death_and_respawn(store, this)
		end
		while this.nav_rally.new do
			if SU.y_hero_new_rally(store, this) then
				goto continue
			end
		end
		if SU.hero_level_up(store, this) then
			S:queue(this.sound_events.level_up)
			U.y_animation_play(this, "lvlup", nil, store.tick_ts, 1)
		end

		if HU.ready_to_use_skill(ultimate, store, this.unit.cooldown_factor) and breathe(this, store, ultimate, skills.ultimate) then
			goto continue
		end

		if HU.ready_to_use_skill(rage, store, this.unit.cooldown_factor) then
			local enemies = U.find_enemies_in_range(store, this.pos, 0, rage.damage_radius, rage.vis_flags, rage.vis_bans)

			if enemies and #enemies >= rage.min_targets then
				U.animation_start(this, rage.animation, nil, store.tick_ts, false)
				S:queue(rage.sound)
				if SU.y_hero_wait(store, this, rage.cast_time) then
					goto continue
				end
				rage.ts = store.tick_ts
				SU.hero_gain_xp_from_skill(this, skills.skill_c)
				enemies = U.find_enemies_in_range(store, this.pos, 0, rage.damage_radius, rage.vis_flags, rage.vis_bans)
				for _, enemy in ipairs(enemies or {}) do
					local value = (math.random(rage.damage_min, rage.damage_max) + this.unit.damage_buff) * this.unit.damage_factor
					U.queue_damage(store, E.assign_damage(rage.damage_type, value, this.id, enemy.id))

					local stun = E:create_entity(rage.mod_stun)
					stun.modifier.source_id = this.id
					stun.modifier.target_id = enemy.id
					stun.modifier.duration = rage.stun_duration
					simulation:queue_insert_entity(stun)

					local fx = SU.insert_sprite(store, rage.hit_fx_t, enemy.pos)
					if band(enemy.vis.flags, F_FLYING) ~= 0 then
						fx.pos.x = fx.pos.x + enemy.unit.hit_offset.x
						fx.pos.y = fx.pos.y + enemy.unit.hit_offset.y
					end
				end
				SU.y_hero_animation_wait(this)
				goto continue
			end
			SU.delay_attack(store, rage, fts(10))
		end

		if HU.ready_to_use_skill(breath, store, this.unit.cooldown_factor) and breathe(this, store, breath, skills.skill_b) then
			goto continue
		end

		if not SU.y_soldier_ranged_attacks(store, this) then
			SU.soldier_idle(store, this)
			SU.soldier_regen(store, this)
		end

		::continue::
		coroutine.yield()
	end
end

local tt = RT("hero_faustus_kr6", "hero")
AC(tt, "ranged", "timed_attacks")
tt.hero.level_stats.armor = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
tt.hero.level_stats.hp_max = {240, 270, 300, 330, 360, 390, 420, 450, 480, 520}
tt.hero.level_stats.ranged_damage_min = {16, 19, 22, 24, 27, 29, 32, 35, 37, 40}
tt.hero.level_stats.ranged_damage_max = {24, 29, 33, 36, 40, 44, 48, 52, 56, 60}
tt.hero.skills.skill_a = CC("hero_skill")
tt.hero.skills.skill_a.xp_level_steps = {
	[2] = 1,
	[5] = 2,
	[8] = 3
}
tt.hero.skills.skill_a.xp_gain = {96, 176, 264}
tt.hero.skills.skill_a.duration = {6, 8, 10}
tt.hero.skills.skill_a.damage_factor = {0.75, 1, 1.5}
tt.hero.skills.skill_b = CC("hero_skill")
tt.hero.skills.skill_b.xp_level_steps = {
	[3] = 1,
	[6] = 2,
	[9] = 3
}
tt.hero.skills.skill_b.xp_gain = {64, 120, 176}
tt.hero.skills.skill_b.damage_min = {2, 3, 5}
tt.hero.skills.skill_b.damage_max = {3, 5, 7}
tt.hero.skills.skill_c = CC("hero_skill")
tt.hero.skills.skill_c.xp_level_steps = {
	[4] = 1,
	[7] = 2,
	[10] = 3
}
tt.hero.skills.skill_c.xp_gain = {80, 152, 224}
tt.hero.skills.skill_c.damage_min = {34, 46, 64}
tt.hero.skills.skill_c.damage_max = {50, 68, 96}
tt.hero.skills.skill_c.stun_duration = {2, 3, 4}
tt.hero.skills.talent_1 = CC("hero_skill")
tt.hero.skills.talent_1.xp_level_steps = {
	[1] = 1
}
tt.hero.skills.talent_1.dead_lifetime = 10
tt.hero.skills.talent_2 = CC("hero_skill")
tt.hero.skills.talent_2.xp_level_steps = {
	[1] = 1
}
tt.hero.skills.talent_2.mod = "mod_faustus_virulent"
tt.hero.skills.ultimate = CC("hero_skill")
tt.hero.skills.ultimate.xp_level_steps = {
	[5] = 1
}
tt.hero.skills.ultimate.active = false
tt.hero.skills.ultimate.xp_gain = {160}
tt.hero.fn_level_up = level_up
tt.hero.tombstone_show_time = 0
tt.hero.tombstone_decal = "decal_faustus_tombstone"
tt.hero.respawn_animation = "respawn"
tt.hero.use_custom_spawn_point = true
tt.info.hero_portrait = "kr6_hero_portraits_0020"
tt.info.portrait = "kr6_info_portraits_heroes_0021"
tt.main_script.insert = insert
tt.main_script.update = update
tt.health.dead_lifetime = 15
tt.health.on_damage = on_damage
tt.flight_height = 80
tt.text_balloon_offset = vec_2(48, 55)
tt.health_bar.offset = vec_2(0, tt.flight_height + 80)
tt.health_bar.draw_order = -1
tt.health_bar.sort_y_offset = -161
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_LARGE
tt.health_bar.z = Z_FLYING_HEROES
tt.idle_flip.cooldown = 10
tt.motion.max_speed = 130
tt.nav_rally.requires_node_nearby = false
tt.nav_grid.ignore_waypoints = true
tt.nav_grid.valid_terrains = bor(TERRAIN_NONE, TERRAIN_LAND, TERRAIN_WATER, TERRAIN_CLIFF, TERRAIN_NOWALK, TERRAIN_SHALLOW, TERRAIN_FAERIE, TERRAIN_ICE)
tt.nav_grid.valid_terrains_dest = tt.nav_grid.valid_terrains
tt.drag_line_origin_offset = vec_2(0, tt.flight_height)
tt.regen.cooldown = 1
tt.render.sprites[1].prefix = "hero_faustusDef"
tt.render.sprites[1].name = "respawn"
tt.render.sprites[1].exo = true
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk"}
tt.render.sprites[1].offset.y = tt.flight_height
tt.render.sprites[1].z = Z_FLYING_HEROES
tt.render.sprites[1].draw_order = DO_HEROES
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "hero_faustus_fx_shadow"
tt.render.sprites[2].z = Z_DECALS + 1
tt.sound_events.change_rally_point = "HeroFaustusTaunt"
tt.sound_events.death = "HeroFaustusTauntDeath"
tt.sound_events.respawn = "HeroFaustusTauntIntro"
tt.sound_events.hero_room_select = "HeroFaustusTauntSelect"
tt.sound_events.level_up = "HeroFaustusTauntLevelUp"
tt.ui.click_rect = r(-37, tt.flight_height - 20, 90, 85)
tt.unit.hit_offset = vec_2(0, tt.flight_height + 10)
tt.unit.mod_offset = vec_2(0, tt.flight_height + 10)
tt.unit.hide_after_death = true
tt.vis.bans = bor(tt.vis.bans, F_EAT, F_NET, F_POISON, F_MOD)
tt.vis.flags = bor(tt.vis.flags, F_FLYING)
tt.ranged.attacks[1] = CC("bullet_attack")
tt.ranged.attacks[1].bullet = "bullet_hero_faustus"
tt.ranged.attacks[1].bullet_start_offset = {vec_2(55, tt.flight_height - 28), vec_2(55, tt.flight_height - 28)}
tt.ranged.attacks[1].cooldown = 2
tt.ranged.attacks[1].min_range = 0
tt.ranged.attacks[1].max_range = 220
tt.ranged.attacks[1].shoot_time = fts(15)
tt.ranged.attacks[1].animation = "attack"
tt.ranged.attacks[1].node_prediction = fts(15)
tt.ranged.attacks[1].sound_shoot = "HeroFaustusBasicAttackCast"
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].disabled = true
tt.timed_attacks.list[1].cooldown = 24
tt.timed_attacks.list[1].shield = "decal_faustus_shield"
tt.timed_attacks.list[1].sound = "HeroFaustusEnnervationCast"
tt.timed_attacks.list[2] = CC("custom_attack")
tt.timed_attacks.list[2].disabled = true
tt.timed_attacks.list[2].animation_in = "breath_in"
tt.timed_attacks.list[2].animation_loop = "breath_loop"
tt.timed_attacks.list[2].animation_out = "breath_out"
tt.timed_attacks.list[2].cooldown = 16
tt.timed_attacks.list[2].ignore_offset = vec_2(0, tt.flight_height + 30)
tt.timed_attacks.list[2].radius = 125
tt.timed_attacks.list[2].min_range = 50
tt.timed_attacks.list[2].max_range = 180
tt.timed_attacks.list[2].min_targets = 2
tt.timed_attacks.list[2].offset = vec_2(50, -23)
tt.timed_attacks.list[2].cast_time = fts(14)
tt.timed_attacks.list[2].hit_time = fts(5)
tt.timed_attacks.list[2].loop_time = fts(22)
tt.timed_attacks.list[2].vis_flags = bor(F_AREA)
tt.timed_attacks.list[2].vis_bans = bor(F_FRIEND, F_FLYING)
tt.timed_attacks.list[2].image_width = 145
tt.timed_attacks.list[2].min_scale_x = 0.7
tt.timed_attacks.list[2].aura_t = "aura_hero_faustus_skill_b"
tt.timed_attacks.list[2].fx_t = "fx_hero_faustus_skill_b"
tt.timed_attacks.list[2].hit_fx_t = "fx_hero_faustus_skill_b_hit"
tt.timed_attacks.list[2].sound_loop = "HeroFaustusUnnaturalBreathCast"
tt.timed_attacks.list[3] = CC("custom_attack")
tt.timed_attacks.list[3].disabled = true
tt.timed_attacks.list[3].animation = "deadly_rage"
tt.timed_attacks.list[3].cooldown = 20
tt.timed_attacks.list[3].cast_time = fts(17)
tt.timed_attacks.list[3].min_targets = 2
tt.timed_attacks.list[3].damage_radius = 140
tt.timed_attacks.list[3].damage_type = DAMAGE_MAGICAL
tt.timed_attacks.list[3].mod_stun = "mod_stun"
tt.timed_attacks.list[3].hit_fx_t = "fx_hero_faustus_skill_c_hit"
tt.timed_attacks.list[3].vis_flags = bor(F_AREA)
tt.timed_attacks.list[3].vis_bans = bor(F_FRIEND)
tt.timed_attacks.list[3].sound = "HeroFaustusDeadlyRageCast"
tt.timed_attacks.list[4] = CC("custom_attack")
tt.timed_attacks.list[4].disabled = true
tt.timed_attacks.list[4].animation_in = "unliving_in"
tt.timed_attacks.list[4].animation_loop = "unliving_loop"
tt.timed_attacks.list[4].animation_out = "unliving_out"
tt.timed_attacks.list[4].cooldown = 40
tt.timed_attacks.list[4].min_targets = 3
tt.timed_attacks.list[4].min_range = 0
tt.timed_attacks.list[4].max_range = 200
tt.timed_attacks.list[4].node_prediction = fts(61)
tt.timed_attacks.list[4].offset = vec_2(35, -15)
tt.timed_attacks.list[4].hit_time = fts(15)
tt.timed_attacks.list[4].loop_time = fts(67)
tt.timed_attacks.list[4].image_width = 190
tt.timed_attacks.list[4].min_scale_x = 0.7
tt.timed_attacks.list[4].fx_t = "fx_hero_faustus_ultimate"
tt.timed_attacks.list[4].mouth_fx_t = "fx_hero_faustus_ultimate_mouth"
tt.timed_attacks.list[4].sound_in = "HeroFaustusPathOfTheUnlivingCastTransform"
tt.timed_attacks.list[4].sound_taunt = "HeroFaustusTauntUltimate"
tt.timed_attacks.list[4].sound_loop = "HeroFaustusPathOfTheUnlivingAttack"
tt.timed_attacks.list[4].vis_flags = bor(F_AREA)
tt.timed_attacks.list[4].vis_bans = bor(F_FRIEND, F_FLYING)
tt.timed_attacks.list[4].aura_t = "aura_hero_faustus_ultimate"
tt.timed_attacks.list[4].damage_min = 3
tt.timed_attacks.list[4].damage_max = 5
tt.timed_attacks.list[4].gas_count = 6
tt.timed_attacks.list[4].gas_node_step = -6
tt.timed_attacks.list[4].gas_pos_spread = 8
tt.timed_attacks.list[4].gas_every = 0.12

tt = RT("decal_faustus_tombstone", "decal")
tt.render.sprites[1].prefix = "hero_faustus_bodyDef"
tt.render.sprites[1].name = "death"
tt.render.sprites[1].exo = true
tt.render.sprites[1].loop = false

tt = RT("decal_faustus_shield", "decal")
AC(tt, "main_script")
tt.main_script.update = shield_update
tt.bullet_name = "bullet_faustus_reflect"
tt.orbs = 4
tt.refill_time = 1
tt.radius = 50
tt.orbit_speed = math.pi
tt.bob_amplitude = 12
tt.open_time = 0.3
tt.render.sprites[1].prefix = "hero_faustus_overlayDef"
tt.render.sprites[1].name = "loop"
tt.render.sprites[1].exo = true
tt.render.sprites[1].loop = true
tt.render.sprites[1].offset.y = E:get_template("hero_faustus_kr6").flight_height
tt.render.sprites[1].z = Z_EFFECTS

for i = 2, tt.orbs + 1 do
	tt.render.sprites[i] = CC("sprite")
	tt.render.sprites[i].animated = false
	tt.render.sprites[i].name = "Anim_All_Faustus_Particle_0001"
	tt.render.sprites[i].z = Z_FLYING_HEROES
end

tt = RT("bullet_faustus_reflect", "bolt")
tt.bullet.damage_type = DAMAGE_TRUE
tt.bullet.mod = "mod_faustus_reflect_stun"
tt.bullet.hit_fx = "fx_faustus_reflect"
tt.bullet.particles_name = "ps_faustus_reflect"
tt.bullet.min_speed = 180
tt.bullet.pop = nil
tt.render.sprites[1].prefix = "faustus_orb"
tt.sound_events.insert = nil

tt = RT("ps_faustus_reflect")
AC(tt, "pos", "particle_system")
tt.particle_system.name = "Anim_All_faustus_particletrail"
tt.particle_system.animated = false
tt.particle_system.particle_lifetime = {fts(10), fts(10)}
tt.particle_system.emission_rate = 30
tt.particle_system.alphas = {255, 0}

tt = RT("fx_faustus_reflect", "fx")
tt.render.sprites[1].prefix = "faustus_orb"
tt.render.sprites[1].name = "hit"

tt = RT("mod_faustus_reflect_stun", "mod_stun")
tt.modifier.duration = 1

tt = RT("mod_faustus_virulent", "modifier")
AC(tt, "render", "tween")
tt.modifier.vis_bans = 0
tt.modifier.duration = 2
tt.received_damage_factor = 1.15
tt.main_script.insert = scripts.mod_damage_factors.insert
tt.main_script.remove = scripts.mod_damage_factors.remove
tt.main_script.update = virulent_update
tt.render.sprites[1].prefix = "hero_faustus_fx_enervation_hit_fx"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].loop = false
tt.render.sprites[1].anchor = vec_2(0.5, 0.5991735537190083)
tt.tween.remove = false
tt.tween.run_once = true
tt.tween.props[1].keys = {{0, 0}, {0.25, 255}}

tt = RT("bullet_hero_faustus", "bolt")
tt.bullet.damage_type = DAMAGE_TRUE
tt.bullet.damage_radius = 60
tt.bullet.damage_min = 16
tt.bullet.damage_max = 24
tt.bullet.hit_fx = "fx_bullet_hero_faustus"
tt.bullet.hit_fx_air = "fx_bullet_hero_faustus_air"
tt.bullet.particles_name = "ps_bullet_hero_faustus"
tt.bullet.max_speed = 600
tt.bullet.min_speed = 600
tt.bullet.xp_gain_factor = 2.4
tt.bullet.vis_flags = F_AREA
tt.bullet.vis_bans = 0
tt.bullet.pop = nil
tt.render.sprites[1].prefix = "hero_faustus_fx_projectile"
tt.render.sprites[1].name = "flying"
tt.render.sprites[1].loop = true
tt.main_script.update = scripts.fireball_dragon.update
tt.sound_events.insert = nil

tt = RT("ps_bullet_hero_faustus")
AC(tt, "pos", "particle_system")
tt.particle_system.animated = true
tt.particle_system.loop = false
tt.particle_system.z = Z_BULLET_PARTICLES
tt.particle_system.name = "hero_faustus_fx_projectile_trail_run"
tt.particle_system.particle_lifetime = {fts(8), fts(8)}
tt.particle_system.emission_rate = 30
tt.particle_system.emit_area_spread = vec_2(3, 3)
tt.particle_system.track_rotation = true

tt = RT("fx_bullet_hero_faustus", "fx")
tt.render.sprites[1].prefix = "hero_faustus_fx_hit"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -15

tt = RT("fx_bullet_hero_faustus_air", "fx")
tt.render.sprites[1].prefix = "hero_faustus_fx_hit_air"
tt.render.sprites[1].name = "run"

tt = RT("fx_hero_faustus_skill_b", "fx")
AC(tt, "main_script")
tt.timed.runs = INT_32_MAX
tt.render.sprites[1].prefix = "hero_faustus_fx_breath_fx"
tt.render.sprites[1].name = "in"
tt.animation_in = "in"
tt.animation_loop = "loop"
tt.animation_end = "out"
tt.loop_time = fts(17)
tt.main_script.update = scripts.fx_utils.in_loop_out

tt = RT("fx_hero_faustus_skill_b_hit", "fx")
tt.render.sprites[1].prefix = "hero_faustus_fx_breath_hit_fx"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_OBJECTS

tt = RT("fx_hero_faustus_skill_c_hit", "fx")
tt.render.sprites[1].prefix = "hero_faustus_fx_deadly_rage_hit_fx"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_OBJECTS

tt = RT("fx_hero_faustus_ultimate", "fx")
tt.render.sprites[1].prefix = "hero_faustus_fx_unliving_breath"
tt.render.sprites[1].name = "run"

tt = RT("fx_hero_faustus_ultimate_mouth", "fx")
tt.render.sprites[1].prefix = "hero_faustus_fx_unliving_breath_mouth_fx"
tt.render.sprites[1].name = "run"

tt = RT("aura_hero_faustus_skill_b", "aura")
AC(tt, "render", "tween")
tt.aura.mod = "mod_hero_faustus_skill_b"
tt.aura.use_mod_offset = false
tt.aura.radius = 70
tt.aura.duration = 6
tt.aura.cycle_time = 0.25
tt.aura.vis_flags = F_AREA
tt.aura.vis_bans = bor(F_FLYING, F_FRIEND)
tt.render.sprites[1].prefix = "hero_faustus_fx_breath_decal"
tt.render.sprites[1].name = "loop"
tt.render.sprites[1].loop = true
tt.render.sprites[1].z = Z_DECALS
tt.tween.remove = false
tt.tween.run_once = true
tt.tween.props[1].keys = {{0, 0}, {1, 255}}
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod.update
tt.main_script.remove = scripts.tween_utils.reverse_remove

tt = RT("aura_hero_faustus_ultimate", "aura_hero_faustus_skill_b")
tt.aura.mod = nil
tt.aura.mods = {"mod_hero_faustus_ultimate", "mod_faustus_ultimate_slow"}
tt.aura.radius = 45
tt.aura.duration = 8
tt.render.sprites[1].prefix = "hero_faustus_fx_unliving_gas"
tt.render.sprites[1].z = Z_DECALS + 1
tt.tween.props[1].keys = {{0, 0}, {0.5, 255}}

tt = RT("mod_hero_faustus_ultimate", "modifier")
AC(tt, "dps")
tt.modifier.vis_bans = 0
tt.modifier.duration = 1
tt.dps.damage_every = 0.25
tt.dps.damage_type = DAMAGE_TRUE
tt.dps.kill = true
tt.main_script.insert = poison_insert
tt.main_script.update = scripts.mod_dps.update
tt.main_script.remove = gas_remove
tt.husk = "soldier_faustus_husk"
tt.husk_big = "soldier_faustus_husk_big"
tt.spawn = "controller_faustus_husk_spawn"

tt = RT("mod_hero_faustus_skill_b", "modifier")
AC(tt, "dps", "render")
tt.modifier.vis_bans = 0
tt.modifier.duration = 1
tt.dps.damage_every = 0.25
tt.dps.damage_type = DAMAGE_TRUE
tt.dps.kill = true
tt.main_script.insert = poison_insert
tt.main_script.update = scripts.mod_dps.update
tt.render.sprites[1].size_names = {"small", "medium", "large"}
tt.render.sprites[1].prefix = "fire"
tt.render.sprites[1].name = "small"
tt.render.sprites[1].draw_order = 2
tt.render.sprites[1].loop = true
tt.render.sprites[1].color = {110, 255, 70, 255}

tt = RT("mod_faustus_ultimate_slow", "mod_slow")
tt.modifier.duration = 0.5
tt.slow.factor = 0.8

tt = RT("controller_faustus_husk_spawn")
AC(tt, "pos", "main_script")
tt.main_script.update = spawn_update
tt.max_husks = 5
tt.max_corpse_wait = 4.5

tt = RT("soldier_faustus_husk", "soldier_militia")
AC(tt, "reinforcement")
tt.health.armor = 0
tt.health.hp_max = 80
tt.health_bar.offset = vec_2(0, 32)
tt.info.fn = scripts.soldier_reinforcement.get_info
tt.info.i18n_key = "SOLDIER_HERO_FAUSTUS_KR6_HUSK"
tt.info.portrait = "kr6_info_portraits_soldiers_0082"
tt.info.random_name_format = nil
tt.main_script.insert = scripts.soldier_reinforcement.insert
tt.main_script.update = scripts.soldier_reinforcement.update
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_min = 3
tt.melee.attacks[1].damage_max = 6
tt.melee.attacks[1].hit_time = fts(18)
tt.melee.attacks[1].sound = nil
tt.motion.max_speed = 50
tt.regen.health = 0
tt.reinforcement.duration = 12
tt.reinforcement.fade = false
tt.faustus_husk = true
tt.render.sprites[1].anchor = vec_2(0.5, 0.5)
tt.render.sprites[1].prefix = "faustus_husk"
tt.render.sprites[1].name = "raise"
tt.render.sprites[1].angles.walk = {"walk", "walk_up", "walk_down"}
tt.soldier.melee_slot_offset = vec_2(10, 0)
tt.sound_events.insert = "HeroFaustusPathOfTheUnlivingSpawn"
tt.ui.click_rect = r(-13, 0, 26, 25)
tt.unit.blood_color = BLOOD_NONE
tt.unit.hit_offset = vec_2(0, 14)
tt.unit.marker_offset = vec_2(0, 0)
tt.unit.mod_offset = vec_2(0, 10)
tt.unit.fade_time_after_death = tt.health.dead_lifetime
tt.vis.bans = bor(F_SKELETON, F_CANNIBALIZE, F_LYCAN)

tt = RT("soldier_faustus_husk_big", "soldier_faustus_husk")
tt.health.armor = 0
tt.health.hp_max = 200
tt.health_bar.offset = vec_2(0, 50)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.info.i18n_key = "SOLDIER_HERO_FAUSTUS_KR6_HUSK_BIG"
tt.info.portrait = "kr6_info_portraits_soldiers_0083"
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_min = 12
tt.melee.attacks[1].damage_max = 18
tt.motion.max_speed = 40
tt.regen.health = 0
tt.render.sprites[1].prefix = "faustus_husk_big"
tt.soldier.melee_slot_offset = vec_2(18, 0)
tt.ui.click_rect = r(-25, 0, 50, 45)
tt.unit.mod_offset = vec_2(0, 16)
tt.unit.size = UNIT_SIZE_MEDIUM
