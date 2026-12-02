local E = require("entity_db")
local A = require("animation_db")
local GR = require("grid_db")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local scripts = require("scripts")
local V = require("lib.klua.vector")
local bit = require("bit")
local HU = require("hero_utils")
local km = require("lib.klua.macros")
local bor = bit.bor
local find_target_at_critical_moment = HU.find_target_at_critical_moment
local fts = U.fts
local level_up_basic = HU.level_up_basic
local ready_to_attack = U.ready_to_attack
local ready_to_use_skill = HU.ready_to_use_skill
local upgrade_skill = HU.upgrade_skill
local v = V.v
local tt

---海盗劫掠：普通攻击命中时按技能等级概率获得金币
---@param this table 修饰器实体
---@param store table game.store
local function mod_lucerna_pillage_insert(this, store)
	local target = store.entities[this.modifier.target_id]

	if not target then
		return false
	end

	if math.random() < this.chance then
		SU.get_gold(store, this.gold, target.pos.x, target.pos.y)
	end

	return false
end

---策反幽灵弹：飞到目标受击点后，才施加策反效果
---@param this table 弹道实体
---@param store table game.store
local function bolt_possession_lucerna_update(this, store)
	local b = this.bullet
	local target = store.entities[b.target_id]
	local mspeed = b.min_speed
	local tl = store.tick_length

	if target and target.unit.hit_offset then
		b.to.x = target.pos.x + target.unit.hit_offset.x
		b.to.y = target.pos.y + target.unit.hit_offset.y
	end

	this.render.sprites[1].ts = store.tick_ts
	this.render.sprites[1].r = V.angleTo(b.to.x - this.pos.x, b.to.y - this.pos.y)

	U.animation_start_default(this, "travel", nil, store.tick_ts, true)
	S:queue(this.sound_events.insert)

	while V.dist(this.pos.x, this.pos.y, b.to.x, b.to.y) > mspeed * tl do
		target = store.entities[b.target_id]

		if target and not target.health.dead and target.unit.hit_offset then
			b.to.x = target.pos.x + target.unit.hit_offset.x
			b.to.y = target.pos.y + target.unit.hit_offset.y
		end

		mspeed = mspeed + FPS * math.ceil(mspeed * (1 / FPS) * b.acceleration_factor)
		mspeed = km.clamp(b.min_speed, b.max_speed, mspeed)
		b.speed.x, b.speed.y = V.mul(mspeed, V.normalize(b.to.x - this.pos.x, b.to.y - this.pos.y))
		this.pos.x, this.pos.y = this.pos.x + b.speed.x * tl, this.pos.y + b.speed.y * tl
		this.render.sprites[1].r = V.angleTo(b.speed.x, b.speed.y)

		coroutine.yield()
	end

	target = store.entities[b.target_id]

	if target and not target.health.dead then
		local mod = E:create_entity(b.mod)

		mod.modifier.target_id = target.id
		mod.modifier.source_id = b.source_id or this.id
		mod.modifier.level = b.level
		mod.modifier.damage_factor = b.damage_factor

		simulation:queue_insert_entity(mod)
		S:queue(this.sound_events.hit)
	end

	local fx = E:create_entity(b.hit_fx)

	fx.pos.x, fx.pos.y = b.to.x, b.to.y
	fx.render.sprites[1].ts = store.tick_ts

	simulation:queue_insert_entity(fx)
	simulation:queue_remove_entity(this)
end

---战旗：在目标位置生成图腾控制器
---@param this table 控制器实体
---@param store table game.store
local function hero_lucerna_ultimate_update(this, store)
	local totem = E:create_entity(this.entity)

	totem.pos.x, totem.pos.y = this.pos.x, this.pos.y
	totem.damage_factor = this.damage_factor
	totem.level = this.level

	simulation:queue_insert_entity(totem)
	simulation:queue_remove_entity(this)
end

---图腾：持续对范围内敌人发射策反幽灵
---@param this table 图腾实体
---@param store table game.store
local function totem_lucerna_update(this, store)
	local a = this.attacks.list[1]
	local duration = this.duration
	local start_ts = store.tick_ts
	local selected_id_table = {}

	a.ts = store.tick_ts

	U.animation_start(this, "spawn", nil, store.tick_ts, false, 2)
	S:queue(this.sound_events.sound_in)
	U.y_wait(store, fts(15))
	this.render.sprites[1].hidden = false

	U.animation_start(this, "run", nil, store.tick_ts, true, 1)
	U.animation_start(this, "idle", nil, store.tick_ts, true, 2)

	while true do
		if store.tick_ts - start_ts > duration then
			break
		end

		if ready_to_use_skill(a, store) then
			local target = U.detect_foremost_enemy_in_range_filter_on(this.pos, a.range, a.vis_flags, a.vis_bans, function(e)
				return not table.contains(selected_id_table, e.id) and SU.is_valid_betray_target(e)
			end)

			if not target then
				a.ts = a.ts + 0.1
			else
				local start = store.tick_ts
				local target_pos = V.vclone(target.pos)
				local start_offset = a.bullet_start_offset[1]

				U.animation_start(this, a.animation, nil, store.tick_ts, false, 2)

				local fx = E:create_entity(a.bullet[1])

				fx.pos.x, fx.pos.y = this.pos.x + start_offset.x, this.pos.y + start_offset.y
				fx.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(fx)
				U.y_wait(store, a.shoot_time)

				if target.health.dead then
					target = U.detect_foremost_enemy_in_range_filter_on(this.pos, a.range, a.vis_flags, a.vis_bans, function(e)
						return not table.contains(selected_id_table, e.id) and SU.is_valid_betray_target(e)
					end)

					if target then
						target_pos = V.vclone(target.pos)
					end
				end

				start_offset = a.bullet_start_offset[2]

				local b = E:create_entity(a.bullet[2])

				b.pos.x, b.pos.y = this.pos.x + start_offset.x, this.pos.y + start_offset.y
				b.bullet.from = V.v(this.pos.x + start_offset.x, this.pos.y + start_offset.y)
				b.bullet.to = V.v(target_pos.x, target_pos.y)
				b.bullet.level = this.level
				b.bullet.damage_factor = this.damage_factor

				if target then
					b.bullet.target_id = target.id

					table.insert(selected_id_table, target.id)
				end

				simulation:queue_insert_entity(b)

				a.ts = start

				U.y_animation_wait(this, 2)
				U.animation_start(this, "idle", nil, store.tick_ts, true, 2)
			end
		end

		coroutine.yield()
	end

	U.animation_start(this, "death", nil, store.tick_ts, false, 2)
	this.render.sprites[1].hidden = true
	S:queue(this.sound_events.sound_out)
	U.y_wait(store, fts(18))
	this.render.sprites[2].hidden = true
end

---技能与等级数值
---@param this table 英雄实体
---@param store table game.store
local function hero_lucerna_level_up(this, store)
	local hl, ls = level_up_basic(this)
	local bullet_t = E:get_template(this.ranged.attacks[1].bullet)

	bullet_t.bullet.damage_min = ls.ranged_damage_min[hl]
	bullet_t.bullet.damage_max = ls.ranged_damage_max[hl]

	upgrade_skill(this, "scurvy_vissage", function(this, s)
		this.timed_attacks.list[3].disabled = nil

		E:get_template("mod_fear_lucerna").modifier.duration = s.duration[s.level]
		E:get_template("mod_fear_damage_lucerna").modifier.duration = s.damage_duration[s.level]
	end)

	upgrade_skill(this, "fire_at_will", function(this, s)
		this.timed_attacks.list[2].disabled = nil

		local e = E:get_template(this.timed_attacks.list[2].entity)

		e.bullet.damage_min = s.damage_config[s.level]
		e.bullet.damage_max = s.damage_config[s.level]
	end)

	upgrade_skill(this, "damned_crew", function(this, s)
		this.timed_attacks.list[1].disabled = nil
		this.timed_attacks.list[1].cooldown = s.cooldown[s.level]
	end)

	upgrade_skill(this, "pirates_pillage", function(this, s)
		E:get_template("mod_lucerna_pillage").chance = s.rate[s.level]
	end)

	upgrade_skill(this, "ultimate", function(this, s)
		this.ultimate.disabled = nil
		this.ultimate.cooldown = s.cooldown[s.level]

		local u = E:get_template("hero_lucerna_ultimate")

		u.cooldown = s.cooldown[s.level]

		local mod = E:get_template("mod_possession_lucerna")

		mod.betray_duration = s.betray_duration
	end)
end

---幽灵船员：出场特效、近战与在召唤点附近巡逻
---@param this table 召唤物实体
---@param store table game.store
local function hero_lucerna_golem_update(this, store)
	local brk, stam

	this.reinforcement.ts = store.tick_ts
	this.render.sprites[1].ts = store.tick_ts
	this.nav_rally.pos = V.vclone(this.pos)

	if this.sound_events and this.sound_events.raise then
		S:queue(this.sound_events.raise)
	end

	this.health_bar.hidden = true
	U.y_animation_play(this, "idle", nil, store.tick_ts, 1)

	if not this.health.dead then
		this.health_bar.hidden = nil
	end

	local starting_pos = V.vclone(this.pos)
	local patrol_pos = V.vclone(this.pos)

	patrol_pos.x, patrol_pos.y = patrol_pos.x + this.patrol_pos_offset.x, patrol_pos.y + this.patrol_pos_offset.y

	local nn = P:nearest_nodes(patrol_pos.x, patrol_pos.y, nil, nil, false)

	if #nn > 0 then
		local pi, spi, ni = unpack(nn[1])
		local npos = P:node_pos(pi, spi, ni)
		local patrol_pos_2 = V.vclone(this.pos)

		patrol_pos_2.x, patrol_pos_2.y = patrol_pos_2.x - this.patrol_pos_offset.x, patrol_pos_2.y - this.patrol_pos_offset.y

		local nn2 = P:nearest_nodes(patrol_pos_2.x, patrol_pos_2.y, nil, nil, false)

		if #nn2 > 0 then
			local pi2, spi2, ni2 = unpack(nn2[1])
			local npos_2 = P:node_pos(pi2, spi2, ni2)

			if V.dist2(patrol_pos.x, patrol_pos.y, npos.x, npos.y) > V.dist2(patrol_pos_2.x, patrol_pos_2.y, npos_2.x, npos_2.y) then
				patrol_pos = V.vclone(patrol_pos_2)
			end
		end
	end

	local idle_ts = store.tick_ts
	local patrol_cd = math.random(this.patrol_min_cd, this.patrol_max_cd)

	while true do
		if this.health.dead or this.reinforcement.duration and store.tick_ts - this.reinforcement.ts > this.reinforcement.duration then
			if this.health.hp > 0 then
				this.reinforcement.hp_before_timeout = this.health.hp
			end

			this.health.hp = 0
			U.y_animation_play(this, "death", nil, store.tick_ts, 1)
			U.y_wait(store, fts(21))
			simulation:queue_remove_entity(this)

			return
		end

		if this.unit.is_stunned then
			SU.soldier_idle(store, this)

			idle_ts = store.tick_ts
			patrol_cd = math.random(this.patrol_min_cd, this.patrol_max_cd)
		else
			if this.melee then
				brk, stam = SU.y_soldier_melee_block_and_attacks(store, this)

				if brk or stam == A_DONE or stam == A_IN_COOLDOWN and not this.melee.continue_in_cooldown then
					idle_ts = store.tick_ts
					patrol_cd = math.random(this.patrol_min_cd, this.patrol_max_cd)

					goto next_tick
				end
			end

			if SU.soldier_go_back_step(store, this) then
			-- block empty
			else
				SU.soldier_idle(store, this)
				SU.soldier_regen(store, this)

				if patrol_cd < store.tick_ts - idle_ts then
					if this.nav_rally.pos == starting_pos then
						this.nav_rally.pos = patrol_pos
					else
						this.nav_rally.pos = starting_pos
					end

					idle_ts = store.tick_ts
					patrol_cd = math.random(this.patrol_min_cd, this.patrol_max_cd)
				end
			end
		end

		::next_tick::

		coroutine.yield()
	end
end

---幽船部件可见性：跟随船体传送/死亡/复活动画的实际隐藏节点
---@param this table 控制器实体
---@param store table game.store
local function controller_lucerna_ambient_update(this, store)
	local owner_id = this.owner_id

	this.hidden_state = false

	while true do
		local owner = store.entities[owner_id]

		if not owner then
			simulation:queue_remove_entity(this)

			return
		end

		local main = owner.render.sprites[1]
		local name = main.name
		local frame_idx = math.ceil((store.tick_ts - main.ts) * (main.fps or A.fps))
		local hidden = false

		for i = 8, 10 do
			owner.render.sprites[i].flip_x = main.flip_x
		end

		if name == "teleportOut" then
			hidden = frame_idx >= 15
		elseif name == "teleportIn" then
			hidden = frame_idx < 15
		elseif name == "death" then
			hidden = true
		elseif name == "respawn" then
			hidden = frame_idx < 23
		end

		if hidden ~= this.hidden_state then
			for i = 8, 10 do
				local s = owner.render.sprites[i]

				if hidden then
					s.animated = false
					s.name = "Lucerna_Ship_layer1_0001"
				else
					s.animated = true
					s.name = "run"
					s.ts = store.tick_ts
				end
			end

			this.hidden_state = hidden
		end

		coroutine.yield()
	end
end

---幽船浮动：轻微旋转和上下浮动，不改动实体坐标
---@param this table 控制器实体
---@param store table game.store
local function controller_lucerna_bob_update(this, store)
	local owner_id = this.owner_id

	while true do
		local owner = store.entities[owner_id]

		if not owner then
			simulation:queue_remove_entity(this)

			return
		end

		local name = owner.render.sprites[1].name
		local active = not owner.health.dead and name ~= "death"
		local angle = active and math.sin(store.tick_ts * 0.9) * math.rad(3) or 0
		local dy = active and math.sin(store.tick_ts * 1.3 + 0.7) * 4 or 0

		for i = 1, 10 do
			if i ~= 7 then
				local s = owner.render.sprites[i]

				s.r = angle
				s.offset.y = dy
			end
		end

		coroutine.yield()
	end
end

---英雄主循环
---@param this table 英雄实体
---@param store table game.store
local function hero_lucerna_update(this, store)
	local h = this.health
	local he = this.hero
	local ranged_attack = this.ranged.attacks[1]
	local golem_attack = this.timed_attacks.list[1]
	local barrage_attack = this.timed_attacks.list[2]
	local fear_attack = this.timed_attacks.list[3]
	local force_idle_ts

	U.animation_start_group(this, "idle", nil, store.tick_ts, true, "layers")

	local ambient_controller = E:create_entity("controller_lucerna_ambient")

	ambient_controller.owner_id = this.id

	simulation:queue_insert_entity(ambient_controller)

	local bob_controller = E:create_entity("controller_lucerna_bob")

	bob_controller.owner_id = this.id

	simulation:queue_insert_entity(bob_controller)

	U.y_animation_play(this, "respawn", nil, store.tick_ts, 1)
	this.health_bar.hidden = false
	force_idle_ts = true

	while true do
		if h.dead then
			SU.y_hero_death_and_respawn(store, this)
			U.animation_start_group(this, "idle", nil, store.tick_ts, true, "layers")

			force_idle_ts = true
		end

		if this.unit.is_stunned then
			force_idle_ts = true

			goto next_tick
		end

		while this.nav_rally.new do
			SU.y_hero_new_rally(store, this)
		end

		if SU.hero_level_up(store, this) then
			U.animation_start_group(this, "lvlup", nil, store.tick_ts, false, "layers")

			local fx = E:create_entity("fx_lucerna_levelup")

			fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
			fx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(fx)

			U.y_animation_wait_group(this, "layers")
			U.animation_start_group(this, "idle", nil, store.tick_ts, true, "layers")
		end

		if ready_to_use_skill(fear_attack, store, this.unit.cooldown_factor) then
			local skill = he.skills.scurvy_vissage

			local target = U.detect_foremost_enemy_in_range_filter_on(this.pos, fear_attack.max_range, fear_attack.vis_flags, fear_attack.vis_bans, SU.is_valid_scare_target)

			if not target then
				fear_attack.ts = fear_attack.ts + 0.2
			else
				local flip = target.pos.x < this.pos.x

				U.animation_start_group(this, "fear", flip, store.tick_ts, false, "layers")

				local fx = E:create_entity(fear_attack.lucerna_animation)

				fx.pos.x, fx.pos.y = target.pos.x, target.pos.y
				fx.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(fx)
				S:queue(fear_attack.sound)

				if SU.y_hero_wait(store, this, fear_attack.cast_time) then
					force_idle_ts = true

					goto next_tick
				end

				fear_attack.ts = store.tick_ts
				SU.hero_gain_xp_from_skill(this, skill)

				local targets = U.find_enemies_in_range_filter_on(fx.pos, fear_attack.max_range, fear_attack.vis_flags, fear_attack.vis_bans, SU.is_valid_scare_target)

				if targets then
					for _, e in ipairs(targets) do
						if SU.scare_enemy(e, {
							duration = skill.duration[skill.level],
							friend_mod = fear_attack.entity
						}) then
							local mod = E:create_entity(fear_attack.entity)

							mod.modifier.target_id = e.id
							mod.modifier.source_id = this.id
							mod.modifier.level = skill.level
							mod.modifier.damage_factor = this.unit.damage_factor

							simulation:queue_insert_entity(mod)
						end

						local mod2 = E:create_entity(fear_attack.damage_entity)

						mod2.modifier.target_id = e.id
						mod2.modifier.source_id = this.id
						mod2.modifier.level = skill.level
						mod2.modifier.damage_factor = this.unit.damage_factor

						simulation:queue_insert_entity(mod2)
					end
				end

				if SU.y_hero_animation_wait(this) then
					force_idle_ts = true

					goto next_tick
				end

				U.animation_start_group(this, "idle", nil, store.tick_ts, true, "layers")
			end
		end

		if ready_to_use_skill(barrage_attack, store, this.unit.cooldown_factor) then
			local skill = he.skills.fire_at_will
			local target = U.detect_foremost_enemy_in_range_filter_off(this.pos, barrage_attack.max_range, barrage_attack.vis_flags, barrage_attack.vis_bans)

			if not target then
				barrage_attack.ts = barrage_attack.ts + 0.4
			else
				local nodes = P:nearest_nodes(this.pos.x, this.pos.y, {target.nav_path.pi}, nil, nil, NF_RALLY)

				if #nodes < 1 then
					barrage_attack.ts = barrage_attack.ts + 0.4
				else
					local s_pi, _, s_ni = unpack(nodes[1])
					local ni = target.nav_path.ni
					local spi = target.nav_path.spi
					local flip = target.pos.x < this.pos.x
					local n_step = ni < s_ni and -2 or 2

					U.animation_start_group(this, "ability", nil, store.tick_ts, false, "layers")

					if SU.y_hero_wait(store, this, barrage_attack.spawn_time) then
						force_idle_ts = true

						goto next_tick
					end

					barrage_attack.ts = store.tick_ts
					SU.hero_gain_xp_from_skill(this, skill)
					ni = km.clamp(1, #P:path(s_pi), ni < s_ni and ni + 6 or ni)

					for i = 1, skill.count[skill.level] do
						local b = E:create_entity(barrage_attack.entity)
						local pos = P:node_pos(target.nav_path.pi, spi, ni)

						b.pos = V.vclone(pos)
						b.bullet.from = V.vclone(pos)
						b.bullet.to = V.vclone(pos)
						b.render.sprites[1].flip_x = not flip
						b.bullet.source_id = this.id
						b.bullet.damage_factor = this.unit.damage_factor
						b.bullet.level = skill.level

						simulation:queue_insert_entity(b)

						ni = ni + n_step
						spi = km.zmod(spi + math.random(1, 2), 3)

						U.y_wait_unconditional(store, fts(math.random(1, 3)) * this.unit.cooldown_factor)
					end

					if SU.y_hero_animation_wait(this) then
						force_idle_ts = true

						goto next_tick
					end

					U.animation_start_group(this, "idle", nil, store.tick_ts, true, "layers")
				end
			end
		end

		if ready_to_use_skill(golem_attack, store, this.unit.cooldown_factor) then
			local skill = he.skills.damned_crew

			local target = U.detect_foremost_enemy_in_range_filter_on(this.pos, golem_attack.max_range * 1.5, golem_attack.vis_flags, golem_attack.vis_bans, function(e)
				local offset = P:predict_enemy_node_advance(e, golem_attack.spawn_time)
				local ppos = P:node_pos(e.nav_path.pi, e.nav_path.spi, e.nav_path.ni + offset)

				return P:is_node_valid(e.nav_path.pi, e.nav_path.ni + offset, NF_RALLY) and GR:cell_is_only(ppos.x, ppos.y, TERRAIN_LAND)
			end)

			local spawn_pos

			if target then
				local offset = P:predict_enemy_node_advance(target, golem_attack.spawn_time)

				spawn_pos = P:node_pos(target.nav_path.pi, target.nav_path.spi, target.nav_path.ni + offset)
			end

			if not spawn_pos then
				golem_attack.ts = golem_attack.ts + 0.4
			else
				S:queue(golem_attack.sound)
				U.animation_start_group(this, "summon", nil, store.tick_ts, false, "layers")

				if SU.y_hero_wait(store, this, golem_attack.spawn_time) then
					force_idle_ts = true

					goto next_tick
				end

				golem_attack.ts = store.tick_ts
				SU.hero_gain_xp_from_skill(this, skill)

				local offsets = {{0, -20}, {-20, 10}, {20, 10}}

				for i = 1, 2 do
					local e = E:create_entity(golem_attack.entity)
					local px = spawn_pos.x + offsets[i][1]
					local py = spawn_pos.y + offsets[i][2]
					local fx = E:create_entity("fx_ghost_spawn_lucerna")
					local flip = math.random() < 0.5

					e.pos.x, e.pos.y = px, py
					e.nav_rally.pos.x, e.nav_rally.pos.y = px, py
					e.nav_rally.center = V.vclone(e.nav_rally.pos)
					e.render.sprites[1].flip_x = flip
					e.owner_id = this.id

					fx.pos.x, fx.pos.y = px, py
					fx.render.sprites[1].flip_x = flip
					fx.render.sprites[1].ts = store.tick_ts

					simulation:queue_insert_entity(e)
					simulation:queue_insert_entity(fx)
				end

				force_idle_ts = true

				if SU.y_hero_animation_wait(this) then
					goto next_tick
				end

				U.animation_start_group(this, "idle", nil, store.tick_ts, true, "layers")
			end
		end

		if ready_to_use_skill(this.ultimate, store, this.unit.cooldown_factor) then
			local target = find_target_at_critical_moment(this, 200, F_RANGED, F_NONE, SU.is_valid_betray_target)

			if target then
				HU.apply_ultimate(this, store, target.pos, "lvlup")
			else
				this.ultimate.ts = this.ultimate.ts + 1
			end
		end

		if not this.health.dead then
			if ready_to_attack(ranged_attack, store, this.unit.cooldown_factor) then
				local target = U.detect_foremost_enemy_in_range_filter_off(this.pos, ranged_attack.max_range, ranged_attack.vis_flags, ranged_attack.vis_bans)

				if target then
					local an, af = U.animation_name_facing_point(this, ranged_attack.animation, target.pos)

					U.animation_start_group(this, an, af, store.tick_ts, false, "layers")

					if SU.y_hero_wait(store, this, ranged_attack.shoot_time) then
						force_idle_ts = true

						goto next_tick
					end

					ranged_attack.ts = store.tick_ts
					S:queue(ranged_attack.sound)

					local b = E:create_entity(ranged_attack.bullet)

					b.bullet.target_id = target.id
					b.bullet.source_id = this.id
					b.bullet.xp_dest_id = this.id
					b.bullet.damage_factor = this.unit.damage_factor
					b.pos.x = this.pos.x + (af and -1 or 1) * ranged_attack.bullet_start_offset[1].x
					b.pos.y = this.pos.y + ranged_attack.bullet_start_offset[1].y
					b.bullet.from = V.vclone(b.pos)
					b.bullet.to = V.vclone(target.pos)

					simulation:queue_insert_entity(b)

					if SU.y_hero_animation_wait(this) then
						force_idle_ts = true

						goto next_tick
					end

					force_idle_ts = true
				end
			end
		end

		::next_tick::

		SU.soldier_idle(store, this, force_idle_ts)
		SU.soldier_regen(store, this)
		force_idle_ts = nil

		coroutine.yield()
	end
end

tt = RT("mod_lucerna_pillage", "modifier")
tt.chance = 0
tt.gold = 3
tt.main_script.insert = mod_lucerna_pillage_insert

tt = RT("bolt_lucerna", "bullet")
tt.bullet.acceleration_factor = 0.2
tt.bullet.damage_flags = F_AREA
tt.bullet.damage_max = 80
tt.bullet.damage_min = 20
tt.bullet.damage_radius = 55
tt.bullet.damage_type = DAMAGE_MAGICAL
tt.bullet.hit_fx = "fx_explosion_lucerna"
tt.bullet.hit_fx_air = "fx_explosion_lucerna_air"
tt.bullet.hit_fx_water = "fx_explosion_water"
tt.bullet.max_speed = 600
tt.bullet.min_speed = 300
tt.bullet.mods = {"mod_lucerna_pillage"}
tt.bullet.particles_name = "ps_missile_lucerna"
tt.bullet.retarget_range = 99999
tt.bullet.turn_speed = 10 * math.pi / 180 * 30
tt.bullet.vis_flags = F_RANGED
tt.bullet.xp_gain_factor = 1.2
tt.main_script.insert = scripts.missile.insert
tt.main_script.update = scripts.missile.update
tt.render.sprites[1].flip_x = true
tt.render.sprites[1].loop = true
tt.render.sprites[1].name = "flying"
tt.render.sprites[1].prefix = "Lucerna_projectile"
tt.sound_events.hit = "BombExplosionSound"
tt.sound_events.hit_water = "RTWaterExplosion"
tt.sound_events.insert = "RocketLaunchSound"

tt = RT("ps_missile_lucerna")
AC(tt, "pos", "particle_system")
tt.particle_system.alphas = {255, 0}
tt.particle_system.animated = true
tt.particle_system.animation_fps = 50
tt.particle_system.emission_rate = 30
tt.particle_system.loop = false
tt.particle_system.particle_lifetime = {fts(16), fts(16)}
tt.particle_system.name = "Lucerna_projectileTrail_run"
tt.particle_system.scales_x = {1, 1.25}
tt.particle_system.scales_y = {1, 1.25}
tt.particle_system.track_rotation = true

tt = RT("fx_explosion_lucerna", "fx")
tt.render.sprites[1].anchor.y = 0.13
tt.render.sprites[1].name = "run"
tt.render.sprites[1].offset = v(0, -30)
tt.render.sprites[1].prefix = "Lucerna_explosion"
tt.render.sprites[1].scale = v(1.4, 1.4)
tt.render.sprites[1].sort_y_offset = 0
tt.render.sprites[1].z = Z_OBJECTS

tt = RT("fx_explosion_lucerna_air", "fx")
tt.render.sprites[1].anchor.y = 0.13
tt.render.sprites[1].name = "run"
tt.render.sprites[1].offset = v(0, -15)
tt.render.sprites[1].prefix = "Lucerna_explosion"
tt.render.sprites[1].scale = v(1.4, 1.4)
tt.render.sprites[1].sort_y_offset = 0
tt.render.sprites[1].z = Z_OBJECTS

tt = RT("fx_explosion_lucerna_ability", "fx")
tt.render.sprites[1].anchor.y = 0.13
tt.render.sprites[1].name = "run"
tt.render.sprites[1].offset = v(0, -30)
tt.render.sprites[1].prefix = "Lucerna_Ship_ability"
tt.render.sprites[1].sort_y_offset = -2
tt.render.sprites[1].z = Z_OBJECTS

tt = RT("ability_lucerna", "bomb")
tt.bullet.damage_max = 40
tt.bullet.damage_min = 40
tt.bullet.damage_radius = 55
tt.bullet.damage_type = DAMAGE_EXPLOSION
tt.bullet.flight_time = fts(1)
tt.bullet.hit_decal = "decal_bomb_crater"
tt.bullet.hit_fx = "fx_explosion_lucerna_ability"
tt.bullet.hit_fx_water = "fx_explosion_water"
tt.bullet.pop = nil
tt.bullet.rotation_speed = 20 * FPS * math.pi / 180
tt.sound_events.insert = nil
tt.sound_events.hit = "BombExplosionSound"
tt.sound_events.hit_water = "RTWaterExplosion"

tt = RT("hero_lucerna_fear_run", "fx")
tt.render.sprites[1].anchor = v(0.5, 0.14)
tt.render.sprites[1].name = "Lucerna_run"
tt.render.sprites[1].z = Z_EFFECTS

tt = RT("fx_lucerna_levelup", "fx")
tt.render.sprites[1].anchor = v(0.5, 0.04)
tt.render.sprites[1].name = "run"
tt.render.sprites[1].prefix = "Lucerna_Ship_lvlup"
tt.render.sprites[1].z = Z_FLYING_HEROES + 2

tt = RT("fx_lucerna_teleport_out", "fx")
tt.render.sprites[1].anchor = v(0.5, 0.04)
tt.render.sprites[1].name = "teleportOut"
tt.render.sprites[1].prefix = "Lucerna_Ship_teleport"
tt.render.sprites[1].z = Z_FLYING_HEROES + 1

tt = RT("fx_lucerna_teleport_in", "fx")
tt.render.sprites[1].anchor = v(0.5, 0.04)
tt.render.sprites[1].name = "teleportIn"
tt.render.sprites[1].prefix = "Lucerna_Ship_teleport"
tt.render.sprites[1].z = Z_FLYING_HEROES + 1

tt = RT("mod_fear_lucerna", "modifier")
AC(tt, "render", "slow")
tt.main_script.insert = scripts.mod_slow.insert
tt.main_script.remove = scripts.mod_slow.remove
tt.main_script.update = scripts.mod_track_target.update
tt.modifier.duration = 1.5
tt.render.sprites[1].anchor = v(0.5, 0.5)
tt.render.sprites[1].draw_order = DO_MOD_FX
tt.render.sprites[1].loop = true
tt.render.sprites[1].name = "run"
tt.render.sprites[1].prefix = "Lucerna_fearModifier"
tt.render.sprites[1].size_scales = {V.vv(1), V.vv(1.3), V.vv(1.5)}
tt.slow.factor = 1.2

tt = RT("mod_fear_damage_lucerna", "modifier")
AC(tt, "dps", "render")
tt.dps.damage_every = 0.2
tt.dps.damage_inc = 0
tt.dps.damage_max = 6
tt.dps.damage_min = 6
tt.dps.damage_type = DAMAGE_TRUE
tt.dps.kill = true
tt.main_script.insert = scripts.mod_dps.insert
tt.main_script.update = scripts.mod_dps.update
tt.modifier.allows_duplicates = true
tt.modifier.duration = 3
tt.modifier.use_mod_offset = false
tt.render.sprites[1].draw_order = 10
tt.render.sprites[1].name = "run"
tt.render.sprites[1].prefix = "Lucerna_fearDecal"
tt.render.sprites[1].size_names = {"run", "run", "run"}
tt.render.sprites[1].size_scales = {V.vv(1), V.vv(1.4), V.vv(1.8)}

tt = RT("hero_lucerna_ultimate")
AC(tt, "pos", "main_script")
tt.cooldown = 48
tt.entity = "totem_lucerna"
tt.main_script.update = hero_lucerna_ultimate_update

tt = RT("totem_lucerna")
AC(tt, "pos", "main_script", "sound_events", "attacks", "render")
tt.duration = 7
tt.level = 0
tt.render.sprites[1] = CC("sprite")
tt.render.sprites[1].anchor.y = 0.04
tt.render.sprites[1].animated = true
tt.render.sprites[1].hidden = true
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].offset = v(0, -38)
tt.render.sprites[1].prefix = "Lucerna_totemDecal"
tt.render.sprites[1].z = Z_DECALS
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].anchor.y = 0.04
tt.render.sprites[2].animated = true
tt.render.sprites[2].name = "idle"
tt.render.sprites[2].offset = v(0, -38)
tt.render.sprites[2].prefix = "Lucerna_totem"
tt.attacks.list[1] = CC("bullet_attack")
tt.attacks.list[1].animation = "summon"
tt.attacks.list[1].bullet = {"fx_bolt_possession_spawn_lucerna", "bolt_possession_lucerna"}
tt.attacks.list[1].bullet_start_offset = {v(0, -11), v(0, 6)}
tt.attacks.list[1].cooldown = 0.85
tt.attacks.list[1].range = 150
tt.attacks.list[1].shoot_time = 0.3
tt.attacks.list[1].vis_bans = bor(F_BOSS, F_MINIBOSS, F_FLYING, F_NIGHTMARE, F_CLIFF, F_WATER)
tt.attacks.list[1].vis_flags = bor(F_RANGED, F_BLOCK, F_POLYMORPH)
tt.main_script.update = totem_lucerna_update
tt.sound_events.sound_cast = "hero_lucerna_ultimate_flagcast"
tt.sound_events.sound_in = "hero_lucerna_ultimate_in"
tt.sound_events.sound_out = "hero_lucerna_ultimate_out"

tt = RT("fx_bolt_possession_spawn_lucerna", "fx")
tt.render.sprites[1].anchor = v(0.5, 0.14)
tt.render.sprites[1].name = "Lucerna_possession_projectile_spawn"
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = RT("fx_bolt_possession_hit_lucerna", "fx_bolt_possession_hit")
tt.render.sprites[1].name = "Lucerna_possession_projectile_hit"

tt = RT("mod_possession_lucerna", "mod_possession")
tt.betray_duration = {8, 9, 11, 13}
tt.render.sprites[1].prefix = "Lucerna_possession_decal"

tt = RT("bolt_possession_lucerna", "bullet")
tt.bullet.acceleration_factor = 0.01
tt.bullet.damage_type = DAMAGE_NONE
tt.bullet.hit_fx = "fx_bolt_possession_hit_lucerna"
tt.bullet.max_speed = 200
tt.bullet.min_speed = 100
tt.bullet.mod = "mod_possession_lucerna"
tt.bullet.pop = nil
tt.bullet.pop_conds = nil
tt.main_script.update = bolt_possession_lucerna_update
tt.render.sprites[1].anchor = v(0.5, 0.5)
tt.render.sprites[1].name = "travel"
tt.render.sprites[1].prefix = "Lucerna_possession_projectile"
tt.sound_events.hit = "hero_lucerna_possession_hit"
tt.sound_events.insert = "hero_lucerna_ultimate_flagcast"

tt = RT("controller_lucerna_ambient")
AC(tt, "pos", "main_script")
tt.main_script.update = controller_lucerna_ambient_update

tt = RT("controller_lucerna_bob")
AC(tt, "pos", "main_script")
tt.main_script.update = controller_lucerna_bob_update

tt = RT("fx_ghost_spawn_lucerna", "fx")
tt.render.sprites[1].anchor.y = 0.17
tt.render.sprites[1].name = "spawn"
tt.render.sprites[1].prefix = "lucerna_unitghosts"

tt = RT("hero_lucerna_golem", "soldier_militia")
AC(tt, "reinforcement")
tt.health.armor = 0
tt.health.hp_max = 120
tt.health_bar.offset = v(0, 40)
tt.info.i18n_key = "HERO_LUCERNA_GOLEM"
tt.info.portrait = "kr4_info_portraits_soldiers_0034"
tt.info.random_name_count = nil
tt.info.random_name_format = nil
tt.main_script.insert = scripts.soldier_reinforcement.insert
tt.main_script.update = hero_lucerna_golem_update
tt.patrol_max_cd = 6
tt.patrol_min_cd = 3
tt.patrol_pos_offset = v(15, 10)
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_max = 20
tt.melee.attacks[1].damage_min = 10
tt.render.sprites[1].prefix = "lucerna_unitghosts"
tt.render.sprites[1].name = "idle"
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].anchor.y = 0.17
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "lucerna_unitghosts_shadow"
tt.render.sprites[2].z = Z_DECALS + 1
tt.regen.cooldown = 2
tt.regen.health = 0
tt.reinforcement.duration = 7.5
tt.reinforcement.fade = true

tt = RT("hero_lucerna", "hero")
AC(tt, "ranged", "timed_attacks", "teleport")
tt.health.dead_lifetime = 15
tt.health_bar.draw_order = -1
tt.health_bar.offset = v(0, 168)
tt.health_bar.sort_y_offset = -200
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.hero.fn_level_up = hero_lucerna_level_up
tt.info.hero_portrait = "kr4_hero_portraits_0017"
tt.info.portrait = "kr4_info_portraits_heroes_0018"
tt.main_script.update = hero_lucerna_update
tt.motion.max_speed = 1.5 * FPS
tt.nav_grid.ignore_waypoints = true
tt.nav_grid.valid_terrains = bor(TERRAIN_LAND, TERRAIN_ICE)
tt.nav_grid.valid_terrains_dest = bor(TERRAIN_LAND, TERRAIN_ICE)
tt.nav_rally.requires_node_nearby = false
tt.regen.cooldown = 1
tt.render.sprites[1] = CC("sprite")
tt.render.sprites[1].anchor.y = 0.04
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"idle"}
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].prefix = "Lucerna_Ship_layer1"
tt.render.sprites[1].z = Z_FLYING_HEROES
tt.render.sprites[1].group = "layers"

for i = 2, 6 do
	tt.render.sprites[i] = CC("sprite")
	tt.render.sprites[i].anchor.y = 0.04
	tt.render.sprites[i].angles = {}
	tt.render.sprites[i].angles.walk = {"idle"}
	tt.render.sprites[i].name = "idle"
	tt.render.sprites[i].prefix = "Lucerna_Ship_layer" .. i
	tt.render.sprites[i].z = Z_FLYING_HEROES
	tt.render.sprites[i].group = "layers"
end

tt.render.sprites[7] = CC("sprite")
tt.render.sprites[7].animated = false
tt.render.sprites[7].name = "Lucerna_Ship_shadow"
tt.render.sprites[7].z = Z_DECALS + 1

tt.render.sprites[8] = CC("sprite")
tt.render.sprites[8].anchor.y = 0.04
tt.render.sprites[8].angles = {}
tt.render.sprites[8].group = "ambient"
tt.render.sprites[8].ignore_start = true
tt.render.sprites[8].name = "run"
tt.render.sprites[8].prefix = "Lucerna_Ship_flag"
tt.render.sprites[8].z = Z_FLYING_HEROES + 1

tt.render.sprites[9] = CC("sprite")
tt.render.sprites[9].anchor.y = 0.04
tt.render.sprites[9].angles = {}
tt.render.sprites[9].group = "ambient"
tt.render.sprites[9].ignore_start = true
tt.render.sprites[9].name = "run"
tt.render.sprites[9].prefix = "Lucerna_Ship_remosBack"
tt.render.sprites[9].z = Z_FLYING_HEROES - 1

tt.render.sprites[10] = CC("sprite")
tt.render.sprites[10].anchor.y = 0.04
tt.render.sprites[10].angles = {}
tt.render.sprites[10].group = "ambient"
tt.render.sprites[10].ignore_start = true
tt.render.sprites[10].name = "run"
tt.render.sprites[10].prefix = "Lucerna_Ship_remos"
tt.render.sprites[10].z = Z_FLYING_HEROES + 1
tt.sound_events.change_rally_point = "group_lucerna_taunt"
tt.sound_events.death = "hero_lucerna_death"
tt.sound_events.hero_room_select = "hero_lucerna_taunt_1"
tt.sound_events.insert = "hero_lucerna_taunt_1"
tt.sound_events.respawn = "hero_lucerna_respawn"
tt.soldier.melee_slot_offset = v(5, 0)
tt.teleport.animations = {"teleportOut", "teleportIn"}
tt.teleport.delay = 0
tt.teleport.fx_in = "fx_lucerna_teleport_in"
tt.teleport.fx_out = "fx_lucerna_teleport_out"
tt.teleport.min_distance = 175
tt.teleport.sound = "hero_lucerna_teleport"
tt.ui.click_rect = r(-45, 79, 90, 50)
tt.unit.head_offset = v(0, 130)
tt.unit.hit_offset = v(0, 92)
tt.unit.marker_offset = v(0, 130)
tt.unit.mod_offset = v(0, 150)
tt.vis.bans = bor(tt.vis.bans, F_EAT, F_NET)
tt.vis.flags = bor(tt.vis.flags, F_FLYING)

tt.ranged.attacks[1] = CC("bullet_attack")
tt.ranged.attacks[1].animation = "attack"
tt.ranged.attacks[1].bullet = "bolt_lucerna"
tt.ranged.attacks[1].bullet_start_offset = {v(40, 90)}
tt.ranged.attacks[1].cooldown = 1.8
tt.ranged.attacks[1].max_range = 250
tt.ranged.attacks[1].min_range = 0
tt.ranged.attacks[1].shoot_time = fts(3)
tt.ranged.attacks[1].sound = "hero_lucerna_attack_impact"

tt.timed_attacks.list[1] = CC("spawn_attack")
tt.timed_attacks.list[1].animation = "summon"
tt.timed_attacks.list[1].cooldown = 14
tt.timed_attacks.list[1].disabled = true
tt.timed_attacks.list[1].entity = "hero_lucerna_golem"
tt.timed_attacks.list[1].max_range = 100
tt.timed_attacks.list[1].min_range = 0
tt.timed_attacks.list[1].sound = "hero_lucerna_summon"
tt.timed_attacks.list[1].spawn_time = fts(10)
tt.timed_attacks.list[1].vis_bans = bor(F_FRIEND, F_NIGHTMARE, F_FLYING, F_CLIFF, F_WATER)
tt.timed_attacks.list[1].vis_flags = bor(F_RANGED, F_BLOCK)

tt.timed_attacks.list[2] = CC("spawn_attack")
tt.timed_attacks.list[2].animation = "ability"
tt.timed_attacks.list[2].cooldown = 20
tt.timed_attacks.list[2].disabled = true
tt.timed_attacks.list[2].entity = "ability_lucerna"
tt.timed_attacks.list[2].max_range = 200
tt.timed_attacks.list[2].min_range = 0
tt.timed_attacks.list[2].spawn_time = fts(15)
tt.timed_attacks.list[2].vis_bans = bor(F_FLYING)
tt.timed_attacks.list[2].vis_flags = bor(F_RANGED)

tt.timed_attacks.list[3] = CC("bullet_attack")
tt.timed_attacks.list[3].animation = "fear"
tt.timed_attacks.list[3].cast_time = fts(15)
tt.timed_attacks.list[3].cooldown = 45
tt.timed_attacks.list[3].damage_entity = "mod_fear_damage_lucerna"
tt.timed_attacks.list[3].disabled = true
tt.timed_attacks.list[3].entity = "mod_fear_lucerna"
tt.timed_attacks.list[3].lucerna_animation = "hero_lucerna_fear_run"
tt.timed_attacks.list[3].max_range = 150
tt.timed_attacks.list[3].min_range = 0
tt.timed_attacks.list[3].sound = "hero_lucerna_scare"
tt.timed_attacks.list[3].vis_bans = 0
tt.timed_attacks.list[3].vis_flags = bor(F_RANGED, F_SCARE)

tt.hero.level_stats.hp_max = {354, 384, 414, 444, 474, 504, 534, 564, 594, 624}
tt.hero.level_stats.armor = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
tt.hero.level_stats.magic_armor = {0.13, 0.13, 0.13, 0.13, 0.13, 0.13, 0.13, 0.13, 0.13, 0.13}
tt.hero.level_stats.ranged_damage_max = {23, 26, 29, 32, 36, 39, 42, 46, 49, 54}
tt.hero.level_stats.ranged_damage_min = {13, 15, 17, 21, 23, 25, 27, 31, 33, 35}

tt.hero.skills.scurvy_vissage = CC("hero_skill")
tt.hero.skills.scurvy_vissage.damage_duration = {3, 4, 5}
tt.hero.skills.scurvy_vissage.duration = {1.5, 2, 2.5}
tt.hero.skills.scurvy_vissage.xp_gain = {240, 480, 720}
tt.hero.skills.scurvy_vissage.xp_level_steps = {
	[3] = 1,
	[6] = 2,
	[9] = 3
}

tt.hero.skills.fire_at_will = CC("hero_skill")
tt.hero.skills.fire_at_will.count = {6, 8, 10}
tt.hero.skills.fire_at_will.damage_config = {40, 60, 80}
tt.hero.skills.fire_at_will.xp_gain = {120, 240, 360}
tt.hero.skills.fire_at_will.xp_level_steps = {
	[2] = 1,
	[5] = 2,
	[8] = 3
}

tt.hero.skills.damned_crew = CC("hero_skill")
tt.hero.skills.damned_crew.cooldown = {14, 12, 10}
tt.hero.skills.damned_crew.xp_gain = {60, 120, 180}
tt.hero.skills.damned_crew.xp_level_steps = {
	[2] = 1,
	[5] = 2,
	[8] = 3
}

tt.hero.skills.pirates_pillage = CC("hero_skill")
tt.hero.skills.pirates_pillage.rate = {0.1, 0.2, 0.3, 0.4}
tt.hero.skills.pirates_pillage.xp_level_steps = {
	[1] = 1,
	[4] = 2,
	[7] = 3,
	[10] = 4
}

tt.hero.skills.ultimate = CC("hero_skill")
tt.hero.skills.ultimate.betray_duration = {8, 9, 11, 13}
tt.hero.skills.ultimate.cooldown = {48, 48, 48, 48}
tt.hero.skills.ultimate.controller_name = "hero_lucerna_ultimate"
tt.hero.skills.ultimate.duration = {7, 7, 7, 7}
tt.hero.skills.ultimate.xp_level_steps = {
	[1] = 1,
	[4] = 2,
	[7] = 3,
	[10] = 4
}

tt.ultimate = {
	cooldown = 48,
	disabled = true,
	ts = 0
}
