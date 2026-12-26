-- chunkname: @./all/script_utils.lua
local SU = {}
local log = require("lib.klua.log"):new("script_utils")

require("lib.klua.table")

local km = require("lib.klua.macros")
local signal = require("lib.hump.signal")
local E = require("entity_db")
local GR = require("grid_db")
local GS = require("kr1.game_settings")
local P = require("path_db")
local S = require("sound_db")
local U = require("utils")
local TU = require("all.tower_utils")
local LU = require("level_utils")
local UP = require("kr1.upgrades")
local kr5_tb = require("kr5_taunt_balloon")

local V = require("lib.klua.vector")
local bit = require("bit")
local band = bit.band
local bor = bit.bor

require("i18n")

---将伤害插入伤害队列
---@param store table game.store
---@param damage table 伤害实体
---@return nil
local queue_damage = U.queue_damage
---帧转秒
---@param v number 帧数
---@return number 秒数
local fts = U.fts

SU.has_modifiers = U.has_modifiers

---添加UI点击代理
---@param proxy table 代理实体
---@param dest table 目标实体
---@return nil
function SU.ui_click_proxy_add(proxy, dest)
	if not proxy.ui then
		log.error("cannot proxy. entity has no ui component: (%s)%s", proxy.id, proxy.template_name)

		return
	end

	proxy.ui.click_proxies = proxy.ui.click_proxies or {}

	table.insert(proxy.ui.click_proxies, dest)
end

---移除UI点击代理
---@param proxy table 代理实体
---@param dest table 目标实体
---@return nil
function SU.ui_click_proxy_remove(proxy, dest)
	if proxy.ui and proxy.ui.click_proxies then
		table.removeobject(proxy.ui.click_proxies, dest)
	end
end

---移除指定mod
---@param store table game.store
---@param entity table 实体
---@param mod_name string? mod名称（可选，默认移除所有）
---@param exclude_name string? 排除的mod名称（可选）
---@return nil
function SU.remove_modifiers(store, entity, mod_name, exclude_name)
	if not entity._applied_mods then
		return
	end

	local mods = entity._applied_mods

	for i = 1, #mods do
		local m = mods[i]

		if (not mod_name or m.template_name == mod_name) and (not exclude_name or m.template_name ~= exclude_name) then
			simulation:queue_remove_entity(m)
		end
	end
end

---按类型移除mod
---@param store table game.store
---@param entity table 实体
---@param mod_type string mod类型
---@param exclude_name string? 排除的mod名称（可选）
---@return nil
function SU.remove_modifiers_by_type(store, entity, mod_type, exclude_name)
	if not entity._applied_mods then
		return
	end

	local mods = entity._applied_mods

	for i = 1, #mods do
		local m = mods[i]

		if m.modifier.type == mod_type and (not exclude_name or exclude_name ~= m.template_name) then
			simulation:queue_remove_entity(m)
		end
	end
end

---移除实体的所有光环
---@param store table game.store
---@param entity table 实体
---@return nil
function SU.remove_auras(store, entity)
	local auras = table.filter(store.auras, function(k, v)
		return v.aura.track_source and v.aura.source_id == entity.id
	end)

	for _, a in ipairs(auras) do
		simulation:queue_remove_entity(a)
	end
end

---隐藏目标为entity的mod的精灵
---@param store table game.store
---@param entity table 实体
---@param keep boolean 是否使用多层隐藏计数
---@param exclude_mod table? 排除的mod（可选）
---@return nil
function SU.hide_modifiers(store, entity, keep, exclude_mod)
	local mods = entity._applied_mods

	if not mods then
		return
	end

	for i = 1, #mods do
		local mod = mods[i]

		if mod ~= exclude_mod then
			U.sprites_hide(mods[i], nil, nil, keep)
		end
	end
end

---显示目标为entity的mod的精灵
---@param store table game.store
---@param entity table 实体
---@param restore boolean 是否恢复
---@param exclude_mod table? 排除的mod（可选）
---@return nil
function SU.show_modifiers(store, entity, restore, exclude_mod)
	local mods = entity._applied_mods

	if not mods then
		return
	end

	for i = 1, #mods do
		local mod = mods[i]

		if mod ~= exclude_mod then
			U.sprites_show(mods[i], nil, nil, restore)
		end
	end
end

---隐藏所有源为entity的光环的精灵
---@param store table game.store
---@param entity table 实体
---@param keep boolean 是否保留
---@return nil
function SU.hide_auras(store, entity, keep)
	local auras = table.filter(store.auras, function(k, v)
		return v.aura.track_source and v.aura.source_id == entity.id
	end)

	for _, a in ipairs(auras) do
		U.sprites_hide(a, nil, nil, keep)
	end
end

---显示所有源为entity的光环的精灵
---@param store table game.store
---@param entity table 实体
---@param restore boolean 是否恢复
---@return nil
function SU.show_auras(store, entity, restore)
	local auras = table.filter(store.auras, function(k, v)
		return v.aura.track_source and v.aura.source_id == entity.id
	end)

	for _, a in ipairs(auras) do
		U.sprites_show(a, nil, nil, restore)
	end
end

---判断单位是否闪避攻击
---@param store table game.store
---@param this table 单位实体
---@param ranged_attack boolean 是否远程攻击
---@param attack table 攻击
---@param source table 来源实体
---@return boolean 是否闪避
function SU.unit_dodges(store, this, ranged_attack, attack, source)
	if not this.dodge then
		return false
	end

	this.dodge.last_check_ts = store.tick_ts

	local is_special_attack = ranged_attack or (attack and attack.type == "area")

	if not this.unit.is_stunned and (not this.enemy or this.enemy.can_do_magic) and (not ranged_attack or this.dodge.ranged) and (not this.dodge.cooldown or store.tick_ts - this.dodge.ts > this.dodge.cooldown) and (not attack or not attack.damage_type or band(attack.damage_type, DAMAGE_NO_DODGE) == 0) and ((not is_special_attack and math.random() <= this.dodge.chance) or (is_special_attack and math.random() <= 0.6 * this.dodge.chance)) and (not this.dodge.can_dodge or this.dodge.can_dodge(store, this, ranged_attack, attack, source)) then
		this.dodge.last_doge_ts = store.tick_ts
		this.dodge.last_attack = attack
		this.dodge.active = true

		if ranged_attack then
			this.dodge.from_ranged_attack = true
		else
			this.dodge.from_ranged_attack = false
		end

		return true
	end

	return false
end

---增加眩晕计数
---@param this table 单位实体
---@return nil
function SU.stun_inc(this)
	if this and this.unit and not this.unit.ignore_stun then
		local u = this.unit

		u.stun_count = u.stun_count + 1

		if u.stun_count > 0 then
			u.is_stunned = true
		end
	end
end

---减少眩晕计数
---@param this table 单位实体
---@param remove_all boolean 是否全部移除
---@return nil
function SU.stun_dec(this, remove_all)
	if this and this.unit and not this.unit.ignore_stun then
		local u = this.unit

		u.stun_count = remove_all and 0 or u.stun_count - 1

		if u.stun_count < 1 then
			u.is_stunned = nil
			u.stun_count = 0
		end
	end
end

function SU.armor_inc_self(this, value)
	if not this.health.raw_armor then
		this.health.raw_armor = this.health.armor
	end
	this.health.raw_armor = this.health.raw_armor + value
	this.health.armor = km.clamp(0, 1, this.health.raw_armor + this.health.armor_buff)
end

function SU.magic_armor_inc_self(this, value)
	if not this.health.raw_magic_armor then
		this.health.raw_magic_armor = this.health.magic_armor
	end
	this.health.raw_magic_armor = this.health.raw_magic_armor + value
	this.health.magic_armor = km.clamp(0, 1, this.health.raw_magic_armor + this.health.magic_armor_buff)
end

---更新护甲
---@param this table 单位实体
---@return nil
function SU.update_armor(this)
	if not this.health.raw_armor then
		this.health.raw_armor = this.health.armor
	end

	this.health.armor = km.clamp(0, this.health.raw_armor >= 1 and 1 or 0.99, this.health.raw_armor + this.health.armor_buff)
end

---更新魔法护甲
---@param this table 单位实体
---@return nil
function SU.update_magic_armor(this)
	if not this.health.raw_magic_armor then
		this.health.raw_magic_armor = this.health.magic_armor
	end

	this.health.magic_armor = km.clamp(0, this.health.raw_magic_armor >= 1 and 1 or 0.99, this.health.raw_magic_armor + this.health.magic_armor_buff)
end

---增加护甲buff
---@param this table 单位实体
---@param value number 增加值
---@return nil
function SU.armor_inc(this, value)
	this.health.armor_buff = this.health.armor_buff + value * (1 - this.health.armor_resilience)

	SU.update_armor(this)
end

---减少护甲buff
---@param this table 单位实体
---@param value number 减少值
---@return nil
function SU.armor_dec(this, value)
	SU.armor_inc(this, -1 * value)
end

---增加魔法护甲buff
---@param this table 单位实体
---@param value number 增加值
---@return nil
function SU.magic_armor_inc(this, value)
	this.health.magic_armor_buff = this.health.magic_armor_buff + value * (1 - this.health.armor_resilience)

	SU.update_magic_armor(this)
end

---减少魔法护甲buff
---@param this table 单位实体
---@param value number 减少值
---@return nil
function SU.magic_armor_dec(this, value)
	SU.magic_armor_inc(this, -1 * value)
end

---增加伤害buff
---@param this table 单位实体
---@param value number 增加值
---@return nil
function SU.damage_inc(this, value)
	this.unit.damage_buff = this.unit.damage_buff + value
end

---减少伤害buff
---@param this table 单位实体
---@param value number 减少值
---@return nil
function SU.damage_dec(this, value)
	this.unit.damage_buff = this.unit.damage_buff - value
end

local function prepare_unit_damage_factor(target)
	local u = target.unit

	if u.damage_factor_base == nil then
		u.damage_factor_base = u.damage_factor
		u.damage_factor_add = 0
		u.damage_factor_mul = 1
	end
end

local function apply_unit_damage_factor(target)
	local u = target.unit

	u.damage_factor = (u.damage_factor_base + u.damage_factor_add) * u.damage_factor_mul
end

---增加单位伤害倍率（加算，参数为倍率增量，如 0.2 表示 +20%）
---@param target table 单位实体
---@param damage_factor number 倍率增量
---@return nil
function SU.insert_unit_damage_factor_buff(target, damage_factor)
	prepare_unit_damage_factor(target)

	local u = target.unit

	u.damage_factor_add = u.damage_factor_add + damage_factor

	apply_unit_damage_factor(target)
end

---移除单位伤害倍率（加算逆操作）
---@param target table 单位实体
---@param damage_factor number 倍率增量
---@return nil
function SU.remove_unit_damage_factor_buff(target, damage_factor)
	prepare_unit_damage_factor(target)

	local u = target.unit

	u.damage_factor_add = u.damage_factor_add - damage_factor

	apply_unit_damage_factor(target)
end

---增加单位伤害倍率（乘算减伤，参数为倍率本身，如 0.8 表示造成 80% 伤害）
---@param target table 单位实体
---@param damage_factor number 减伤倍率
---@return nil
function SU.insert_unit_damage_factor_mul_buff(target, damage_factor)
	prepare_unit_damage_factor(target)

	local u = target.unit

	u.damage_factor_mul = u.damage_factor_mul * damage_factor

	apply_unit_damage_factor(target)
end

---移除单位伤害倍率（乘算逆操作）
---@param target table 单位实体
---@param damage_factor number 减伤倍率
---@return nil
function SU.remove_unit_damage_factor_mul_buff(target, damage_factor)
	prepare_unit_damage_factor(target)

	local u = target.unit

	u.damage_factor_mul = u.damage_factor_mul / damage_factor

	apply_unit_damage_factor(target)
end

---按倍率应用单位伤害倍率：大于 1 加算，小于 1 乘算
---@param target table 单位实体
---@param damage_factor number 倍率本身
---@return nil
function SU.insert_unit_damage_factor_by_factor(target, damage_factor)
	if damage_factor >= 1 then
		SU.insert_unit_damage_factor_buff(target, damage_factor - 1)
	else
		SU.insert_unit_damage_factor_mul_buff(target, damage_factor)
	end
end

---按倍率移除单位伤害倍率：大于 1 加算逆操作，小于 1 乘算逆操作
---@param target table 单位实体
---@param damage_factor number 倍率本身
---@return nil
function SU.remove_unit_damage_factor_by_factor(target, damage_factor)
	if damage_factor >= 1 then
		SU.remove_unit_damage_factor_buff(target, damage_factor - 1)
	else
		SU.remove_unit_damage_factor_mul_buff(target, damage_factor)
	end
end

local function prepare_received_damage_factor(target)
	local h = target.health

	if h.damage_factor_base == nil then
		h.damage_factor_base = h.damage_factor
		h.damage_factor_add = 0
		h.damage_factor_mul = 1
	end
end

local function apply_received_damage_factor(target)
	local h = target.health

	h.damage_factor = (h.damage_factor_base + h.damage_factor_add) * h.damage_factor_mul
end

---增加受到伤害倍率（加算，参数为倍率增量，如 0.2 表示 +20%）
---@param target table 单位实体
---@param damage_factor number 倍率增量
---@return nil
function SU.insert_received_damage_factor_buff(target, damage_factor)
	prepare_received_damage_factor(target)

	local h = target.health

	h.damage_factor_add = h.damage_factor_add + damage_factor

	apply_received_damage_factor(target)
end

---移除受到伤害倍率（加算逆操作）
---@param target table 单位实体
---@param damage_factor number 倍率增量
---@return nil
function SU.remove_received_damage_factor_buff(target, damage_factor)
	prepare_received_damage_factor(target)

	local h = target.health

	h.damage_factor_add = h.damage_factor_add - damage_factor

	apply_received_damage_factor(target)
end

---增加受到伤害倍率（乘算减速伤，参数为倍率本身，如 0.8 表示受到 80% 伤害）
---@param target table 单位实体
---@param damage_factor number 减伤倍率
---@return nil
function SU.insert_received_damage_factor_mul_buff(target, damage_factor)
	prepare_received_damage_factor(target)

	local h = target.health

	h.damage_factor_mul = h.damage_factor_mul * damage_factor

	apply_received_damage_factor(target)
end

---移除受到伤害倍率（乘算逆操作）
---@param target table 单位实体
---@param damage_factor number 减伤倍率
---@return nil
function SU.remove_received_damage_factor_mul_buff(target, damage_factor)
	prepare_received_damage_factor(target)

	local h = target.health

	h.damage_factor_mul = h.damage_factor_mul / damage_factor

	apply_received_damage_factor(target)
end

---按倍率应用受到伤害倍率：大于 1 加算，小于 1 乘算
---@param target table 单位实体
---@param damage_factor number 倍率本身
---@return nil
function SU.insert_received_damage_factor_by_factor(target, damage_factor)
	if damage_factor >= 1 then
		SU.insert_received_damage_factor_buff(target, damage_factor - 1)
	else
		SU.insert_received_damage_factor_mul_buff(target, damage_factor)
	end
end

---按倍率移除受到伤害倍率：大于 1 加算逆操作，小于 1 乘算逆操作
---@param target table 单位实体
---@param damage_factor number 倍率本身
---@return nil
function SU.remove_received_damage_factor_by_factor(target, damage_factor)
	if damage_factor >= 1 then
		SU.remove_received_damage_factor_buff(target, damage_factor - 1)
	else
		SU.remove_received_damage_factor_mul_buff(target, damage_factor)
	end
end

---增加反伤甲
---@param this table 单位实体
---@param value number 增加值
---@return nil
function SU.spiked_armor_inc(this, value)
	if not this.health.raw_spiked_armor then
		this.health.raw_spiked_armor = this.health.spiked_armor
	end

	this.health.raw_spiked_armor = this.health.raw_spiked_armor + value
	-- this.health.spiked_armor = km.clamp(0, 1, this.health.raw_spiked_armor)
	this.health.spiked_armor = math.max(0, this.health.raw_spiked_armor)
end

---减少反伤甲
---@param this table 单位实体
---@param value number 减少值
---@return nil
function SU.spiked_armor_dec(this, value)
	SU.spiked_armor_inc(this, -1 * value)
end

---增加防御塔block计数
---@param this table 塔实体
---@return nil
function SU.tower_block_inc(this)
	if this and this.tower and not this.tower_holder then
		local t = this.tower

		t.block_count = t.block_count + 1

		if t.block_count > 0 then
			t.blocked = true

			if this.ui then
				this.ui.can_click = false
			end
		end
	end
end

---减少防御塔block计数
---@param this table 塔实体
---@param remove_all boolean 是否全部移除
---@return nil
function SU.tower_block_dec(this, remove_all)
	if this and this.tower and not this.tower_holder then
		local t = this.tower

		t.block_count = remove_all and 0 or t.block_count - 1

		if t.block_count < 1 then
			t.blocked = nil
			t.block_count = 0

			if this.ui then
				this.ui.can_click = true
			end
		end
	end
end

---召唤死亡生成物
---@param store table game.store
---@param this table 实体
---@return nil
function SU.do_death_spawns(store, this)
	if this.death_spawns.fx then
		local fx = E:create_entity(this.death_spawns.fx)

		fx.pos = V.vclone(this.pos)
		fx.render.sprites[1].ts = store.tick_ts

		if this.death_spawns.fx_flip_to_source and this.render and this.render.sprites[1] then
			fx.render.sprites[1].flip_x = this.render.sprites[1].flip_x
		end

		simulation:queue_insert_entity(fx)
	end

	if this.enemy and not this.enemy.can_do_magic then
		return
	end

	for i = 1, this.death_spawns.quantity do
		local s = E:create_entity(this.death_spawns.name)

		s.pos = V.vclone(this.pos)

		if this.death_spawns.spawn_animation and s.render then
			s.render.sprites[1].name = this.death_spawns.spawn_animation
		end

		if s.render and this.render then
			s.render.sprites[1].flip_x = this.render.sprites[1].flip_x
		end

		if s.nav_path then
			s.nav_path.pi = this.nav_path.pi

			local spread_nodes = this.death_spawns.spread_nodes

			if spread_nodes > 0 then
				s.nav_path.spi = km.zmod(this.nav_path.spi + i, 3)

				local node_offset = spread_nodes * -2 * math.floor(i / 3)

				s.nav_path.ni = this.nav_path.ni + node_offset + spread_nodes
			else
				s.nav_path.spi = this.nav_path.spi
				s.nav_path.ni = this.nav_path.ni + 2
			end
		end

		if this.death_spawns.offset then
			s.pos.x = s.pos.x + this.death_spawns.offset.x
			s.pos.y = s.pos.y + this.death_spawns.offset.y
		end

		simulation:queue_insert_entity(s)
	end
end

---延迟攻击
---@param store table game.store
---@param attack table 攻击
---@param time number 延迟时间
---@return nil
function SU.delay_attack(store, attack, time)
	-- attack.ts = store.tick_ts - attack.cooldown + time - 1e-06
	attack.ts = attack.ts + time
end

---插入精灵
---@param store table game.store
---@param name string 精灵名称
---@param pos table 位置
---@param flip_x boolean 是否翻转
---@param ts_offset number? 时间偏移（可选，默认 0）
---@return table 精灵实体
function SU.insert_sprite(store, name, pos, flip_x, ts_offset)
	local e = E:create_entity(name)

	e.pos.x, e.pos.y = pos.x, pos.y

	if e.render then
		for _, s in ipairs(e.render.sprites) do
			s.ts = store.tick_ts + (ts_offset or 0)
			s.flip_x = flip_x
		end
	end

	simulation:queue_insert_entity(e)

	return e
end

-- 淡入淡出的辅助插值函数，为 system.lua 中的副本，用于满足 fade_out_entity 中的运行时修改 tween 的需求。
local function lerp_number_linear(a, b, t, s, key)
	s[key] = a == b and a[2] or (a[2] + (b[2] - a[2]) * (t - a[1]) / (b[1] - a[1]))
end

---实体淡出
---@param store table game.store
---@param entity table 实体
---@param delay number 延迟时间
---@param duration number? 持续时间（可选，默认 2）
---@return nil
function SU.fade_out_entity(store, entity, delay, duration)
	duration = duration or 2
	if entity.tween then
		-- 如果实体有tween，你应该直接在模板里面预留一个fade out的tween，而不是在运行时动态添加
		log.error("entity %s already has tween. cannot be faded out", entity.id)

		return
	end

	local tween = E:clone_c("tween")
	tween.remove = false
	tween.ts = store.tick_ts

	-- 通知系统有实体在运行时增添了 tween 组件
	store.entities_with_tween[entity.id] = entity

	local p = E:clone_c("tween_prop")
	p.keys = {{0, 255}, {delay, 255}, {delay + duration, 0}}
	p.name = "alpha"
	p.interp_fn = lerp_number_linear

	for i = 1, #entity.render.sprites do
		local p = E:clone_c("tween_prop")
		p.keys = {{0, 255}, {delay, 255}, {delay + duration, 0}}
		p.name = "alpha"
		p.interp_fn = lerp_number_linear
		p.sprite_id = i
		tween.props[i] = p
	end

	entity.tween = tween
end

---创建弹出效果
---@param store table game.store
---@param pos table 位置
---@param pop table 弹出效果列表
---@return table 弹出实体
function SU.create_pop(store, pos, pop)
	local name = pop[math.random(1, #pop)]
	local e = E:create_entity(name)

	e.pos = V.v(pos.x, pos.y + e.pop_y_offset)
	e.render.sprites[1].r = math.random(-21, 21) * math.pi / 180
	e.render.sprites[1].ts = store.tick_ts

	return e
end

---创建弹道弹出效果
---@param store table game.store
---@param this table 弹道实体
---@return table 弹出实体
function SU.create_bullet_pop(store, this)
	local b = this.bullet

	if b.pop then
		return SU.create_pop(store, this.pos, b.pop)
	end
end

---创建弹道伤害。会处理 bullet.damage_factor
---@param bullet table 子弹实体
---@param target_id number 目标ID
---@param source_id number 来源ID
---@return table 伤害实体
function SU.create_bullet_damage(bullet, target_id, source_id)
	local vmin, vmax = bullet.damage_min, bullet.damage_max

	if bullet.level and bullet.level > 0 then
		if bullet.damage_min_inc then
			vmin = vmin + bullet.damage_min_inc * bullet.level
		end

		if bullet.damage_max_inc then
			vmax = vmax + bullet.damage_max_inc * bullet.level
		end

		if bullet.damage_inc then
			vmax = vmax + bullet.damage_inc * bullet.level
			vmin = vmin + bullet.damage_inc * bullet.level
		end
	end

	local value = U.frandom(vmin, vmax)

	local d = E.assign_damage(bullet.damage_type, math.max(1, bullet.damage_factor * value), source_id, target_id)

	d.reduce_armor = bullet.reduce_armor
	d.reduce_magic_armor = bullet.reduce_magic_armor
	d.xp_gain_factor = bullet.xp_gain_factor
	d.xp_dest_id = bullet.xp_dest_id
	d.pop = bullet.pop
	d.pop_chance = bullet.pop_chance
	d.pop_conds = bullet.pop_conds
	d.track_damage = bullet.track_damage

	-- 传递伤害钩子，这里采用只读引用，避免不必要的表复制开销
	d.hooks = bullet.damage_hooks

	return d
end

--- 创建不弹出pop的子弹伤害，常见于范围伤害。
---@param bullet table 子弹实体
---@param target_id number 目标ID
---@param source_id number 来源ID
function SU.create_bullet_damage_without_pops(bullet, target_id, source_id)

	local vmin, vmax = bullet.damage_min, bullet.damage_max

	if bullet.level and bullet.level > 0 then
		if bullet.damage_min_inc then
			vmin = vmin + bullet.damage_min_inc * bullet.level
		end

		if bullet.damage_max_inc then
			vmax = vmax + bullet.damage_max_inc * bullet.level
		end

		if bullet.damage_inc then
			vmax = vmax + bullet.damage_inc * bullet.level
			vmin = vmin + bullet.damage_inc * bullet.level
		end
	end

	local value = U.frandom(vmin, vmax)

	local d = E.assign_damage(bullet.damage_type, math.max(1, bullet.damage_factor * value), source_id, target_id)

	d.reduce_armor = bullet.reduce_armor
	d.reduce_magic_armor = bullet.reduce_magic_armor
	d.xp_gain_factor = bullet.xp_gain_factor
	d.xp_dest_id = bullet.xp_dest_id
	d.track_damage = bullet.track_damage

	-- 传递伤害钩子，这里采用只读引用，避免不必要的表复制开销
	d.hooks = bullet.damage_hooks

	return d
end

function SU.create_bullet_damage_without_pops_and_value(bullet, target_id, source_id)
	local d = E.assign_damage(bullet.damage_type, 0, source_id, target_id)
	d.reduce_armor = bullet.reduce_armor
	d.reduce_magic_armor = bullet.reduce_magic_armor
	d.xp_gain_factor = bullet.xp_gain_factor
	d.xp_dest_id = bullet.xp_dest_id
	d.track_damage = bullet.track_damage

	-- 传递伤害钩子，这里采用只读引用，避免不必要的表复制开销
	d.hooks = bullet.damage_hooks

	return d
end

---创建攻击伤害
---@param a table 攻击
---@param target_id number 目标ID
---@param this table 攻击者实体
---@return table 伤害实体
function SU.create_attack_damage(a, target_id, this)
	local vmax, vmin = a.damage_max, a.damage_min

	if a.level and a.level > 0 then
		if a.damage_max_inc then
			vmax = vmax + a.damage_max_inc * a.level
		end

		if a.damage_min_inc then
			vmin = vmin + a.damage_min_inc * a.level
		end

		if a.damage_inc then
			vmax = vmax + a.damage_inc * a.level
			vmin = vmin + a.damage_inc * a.level
		end
	end

	local value = U.frandom(vmin, vmax)

	if this.unit then
		value = (value + this.unit.damage_buff) * this.unit.damage_factor
	end

	-- TODO: 伤害钩子尚未挂载
	return E.assign_damage(a.damage_type, value, this.id, target_id)
end

---抛物线初速度
---@param from table 起点
---@param to table 终点
---@param time number 时间
---@param g number 重力加速度
---@return table 速度向量
function SU.initial_parabola_speed(from, to, time, g)
	return V.v((to.x - from.x) / time, (to.y - from.y - 0.5 * g * time * time) / time)
end

---抛物线位置
---@param t number 时间
---@param from table 起点
---@param speed table 速度向量
---@param g number 重力加速度
---@return number x坐标, number y坐标
function SU.position_in_parabola(t, from, speed, g)
	return speed.x * t + from.x, g * t * t * 0.5 + speed.y * t + from.y
end

---抛物线y坐标
---@param phase number 阶段
---@param from_y number 起点y
---@param to_y number 终点y
---@param max_y number 最大y
---@return number y坐标
function SU.parabola_y(phase, from_y, to_y, max_y)
	local max_y = math.max(max_y, from_y, to_y)
	local reverse = to_y < from_y
	local offset = reverse and to_y or from_y
	local M = reverse and max_y - to_y or max_y - from_y
	local C = (reverse and from_y or to_y) - offset
	local x = reverse and 1 - phase or phase
	local b

	b = (M < C or C < 0.0001) and 1 or 2 / C * (M - math.sqrt(M * M - M * C))

	local y = M * 4 / (b * b) * x * (b - x)

	return y + offset
end

---判断士兵是否被打断
---@param this table 士兵实体
---@return boolean 是否被打断
function SU.soldier_interrupted(this)
	return this.nav_rally.new or this.health.dead or this.unit.is_stunned
end

---士兵等待
---@param store table game.store
---@param this table 士兵实体
---@param time number 等待时间
---@return boolean 是否提前结束
function SU.y_soldier_wait(store, this, time)
	return U.y_wait_conditional(store, time, function(store, time)
		return SU.soldier_interrupted(this)
	end)
end

---士兵动画等待
---@param this table 士兵实体
---@return boolean 是否提前结束
function SU.y_soldier_animation_wait(this)
	while not U.animation_finished_default(this) do
		if SU.soldier_interrupted(this) then
			return true
		end

		coroutine.yield()
	end

	return false
end

---判断英雄是否会传送
---@param this table 英雄实体
---@param new_rally_pos table 新集结点位置
---@return boolean 是否会传送
function SU.hero_will_teleport(this, new_rally_pos)
	local tp = this.teleport
	local r = new_rally_pos

	return tp and not tp.disabled and V.dist2(r.x, r.y, this.pos.x, this.pos.y) > tp.min_distance * tp.min_distance
end

---判断英雄是否会变形
---@param this table 英雄实体
---@param new_rally_pos table 新集结点位置
---@return boolean 是否会变形
function SU.hero_will_transfer(this, new_rally_pos)
	local tr = this.transfer
	local r = new_rally_pos

	return tr and not tr.disabled and V.dist2(r.x, r.y, this.pos.x, this.pos.y) > tr.min_distance * tr.min_distance
end

---英雄按路径点移动
---@param store table game.store
---@param this table 英雄实体
---@param animation string? 动画名称（可选，默认 "walk"）
---@return boolean 是否被打断
function SU.y_hero_walk_waypoints(store, this, animation)
	local animation = animation or "walk"
	local r = this.nav_rally
	local n = this.nav_grid
	local dest = r.pos

	while not V.veq(this.pos, dest) do
		local w = table.remove(n.waypoints, 1) or dest
		local unsnap = #n.waypoints > 0

		U.set_destination(this, w)

		local an, af = U.animation_name_facing_point(this, animation, this.motion.dest)

		U.animation_start_default(this, an, af, store.tick_ts, true)

		while not this.motion.arrived do
			if this.health.dead and not this.health.ignore_damage then
				return true
			end

			if r.new then
				return false
			end

			U.walk(this, store.tick_length, nil, unsnap)
			coroutine.yield()

			this.motion.speed.x, this.motion.speed.y = 0, 0
		end
	end
end

---英雄新集结点处理
---@param store table game.store
---@param this table 英雄实体
---@return boolean?
function SU.y_hero_new_rally(store, this)
	local r = this.nav_rally

	if r.new then
		r.new = false

		U.unblock_target(store, this)

		if this.sound_events then
			S:queue(this.sound_events.change_rally_point)
		end

		if SU.hero_will_teleport(this, r.pos) then
			local tp = this.teleport

			tp.pending = true

			U.set_destination(this, r.pos)

			U.bans_add(this.vis, F_ALL)
			this.health.ignore_damage = true
			this.health_bar.hidden = true
			S:queue(tp.sound)

			if tp.fx_out then
				local fx = E:create_entity(tp.fx_out)

				fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
				fx.render.sprites[1].ts = store.tick_ts

				if fx.tween then
					fx.tween.ts = store.tick_ts
				end

				simulation:queue_insert_entity(fx)
			end

			U.y_animation_play(this, tp.animations[1], nil, store.tick_ts)

			if tp.delay > 0 then
				U.sprites_hide(this, nil, nil, true)
				U.y_wait_unconditional(store, tp.delay)
				U.sprites_show(this, nil, nil, true)
			end

			this.pos.x, this.pos.y = r.pos.x, r.pos.y
			this.motion.speed.x, this.motion.speed.y = 0, 0

			if tp.fx_in then
				local fx = E:create_entity(tp.fx_in)

				fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
				fx.render.sprites[1].ts = store.tick_ts

				if fx.tween then
					fx.tween.ts = store.tick_ts
				end

				simulation:queue_insert_entity(fx)
			end

			U.y_animation_play(this, tp.animations[2], nil, store.tick_ts)

			if tp.side_effect then
				tp.side_effect(this, store)
			end

			tp.pending = false
			this.health_bar.hidden = false
			U.bans_remove(this.vis, F_ALL)
			this.health.ignore_damage = false

			return false
		elseif SU.hero_will_transfer(this, r.pos) then
			local tr = this.transfer
			local interrupt = false
			local ps

			U.bans_add(this.vis, F_ALL)
			this.health.ignore_damage = true
			this.health_bar.hidden = true
			local prev_scale

			if tr.scale then
				prev_scale = this.render.sprites[1].scale
				this.render.sprites[1].scale = tr.scale
			end

			S:queue(tr.sound_loop)
			U.y_animation_play(this, tr.animations[1], nil, store.tick_ts)
			U.speed_inc_self(this, tr.extra_speed)

			if tr.particles_name then
				ps = E:create_entity(tr.particles_name)
				ps.particle_system.track_id = this.id

				simulation:queue_insert_entity(ps)
			end

			repeat
				r.new = false

				if SU.y_hero_walk_waypoints(store, this, tr.animations[2]) then
					interrupt = true

					break
				end
			until this.motion.arrived

			if tr.particles_name then
				ps.particle_system.emit = false
				ps.particle_system.source_lifetime = 1
			end

			U.speed_dec_self(this, tr.extra_speed)
			S:stop(tr.sound_loop)
			U.y_animation_play(this, tr.animations[3], nil, store.tick_ts)

			if tr.scale then
				this.render.sprites[1].scale = prev_scale
			end

			this.health_bar.hidden = false
			U.bans_remove(this.vis, F_ALL)
			this.health.ignore_damage = false

			return interrupt
		else
			local prev_immune = this.health.immune_to

			U.bans_add(this.vis, F_ALL)
			this.health.immune_to = r.immune_to

			local out = SU.y_hero_walk_waypoints(store, this)

			U.animation_start_default(this, "idle", nil, store.tick_ts, true)

			U.bans_remove(this.vis, F_ALL)
			this.health.immune_to = prev_immune

			return out
		end
	end
end

---英雄技能获得经验
---@param this table 英雄实体
---@param skill table 技能实体
---@return nil
function SU.hero_gain_xp_from_skill(this, skill)
	if skill.level then
		local amount

		if skill.xp_gain then
			amount = skill.xp_gain[skill.level]
		else
			amount = skill.level * skill.xp_gain_factor
		end

		this.hero.xp_queued = this.hero.xp_queued + amount
	end
end

---英雄获得经验
---@param this table 英雄实体
---@param value number 经验值
---@param desc string 来源描述
---@return nil
function SU.hero_gain_xp(this, value, desc)
	this.hero.xp_queued = this.hero.xp_queued + value
end

---英雄升级
---@param store table game.store
---@param this table 英雄实体
---@return boolean 是否升级
function SU.hero_level_up(store, this)
	local h = this.hero

	if h.xp_queued == 0 then
		return false
	end

	local net_xp = h.xp_queued * store.hero_xp_multiplier

	h.xp = h.xp + km.round(net_xp)
	h.xp_queued = 0

	if h.level >= 10 or h.xp < GS.hero_xp_thresholds[h.level] then
		return false
	end

	this.hero.level = this.hero.level + 1

	this.hero.fn_level_up(this, store)
	signal.emit("hero-level-increased", this)
	S:queue("HeroLevelUp")

	return true
end

---英雄死亡与复活
---@param store table game.store
---@param this table 英雄实体
---@return nil
function SU.y_hero_death_and_respawn(store, this)
	local h = this.health
	local he = this.hero

	this.ui.can_click = false

	local death_ts = store.tick_ts
	local dead_lifetime = h.dead_lifetime

	U.unblock_target(store, this)

	if this.selfdestruct and not this.selfdestruct.disabled and band(h.last_damage_types, bor(DAMAGE_EAT, DAMAGE_HOST, DAMAGE_DISINTEGRATE)) == 0 then
		local sd = this.selfdestruct

		this.unit.hide_after_death = true
		this.health_bar.hidden = true
		dead_lifetime = sd.dead_lifetime or dead_lifetime

		U.animation_start_default(this, sd.animation, nil, store.tick_ts)
		S:queue(this.sound_events.death, this.sound_events.death_args)
		S:queue(sd.sound, sd.sound_args)
		U.y_wait_unconditional(store, sd.hit_time)
		S:queue(sd.sound_hit)

		if sd.hit_fx then
			SU.insert_sprite(store, sd.hit_fx, this.pos)
		end

		if sd.xp_from_skill then
			SU.hero_gain_xp_from_skill(this, this.hero.skills[sd.xp_from_skill])
		end

		local targets = U.find_enemies_in_range_filter_off(this.pos, sd.damage_radius, sd.vis_flags, sd.vis_bans)

		if targets then
			for _, t in ipairs(targets) do
				local d = E.assign_damage(sd.damage_type, ((sd.damage and sd.damage or math.random(sd.damage_min, sd.damage_max)) + this.unit.damage_buff) * this.unit.damage_factor, this.id, t.id)

				queue_damage(store, d)

				if sd.mod then
					local m = E:create_entity(sd.mod)

					m.modifier.target_id = t.id
					m.modifier.source_id = this.id
					m.modifier.damage_factor = this.unit.damage_factor

					simulation:queue_insert_entity(m)
				end
			end
		end

		U.y_animation_wait_default(this)
	elseif band(h.last_damage_types, bor(DAMAGE_DISINTEGRATE)) ~= 0 then
		this.unit.hide_after_death = true

		local fx = E:create_entity("fx_soldier_desintegrate")

		fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
		fx.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(fx)
	elseif band(h.last_damage_types, bor(DAMAGE_EAT)) ~= 0 then
		this.unit.hide_after_death = true
	elseif band(h.last_damage_types, bor(DAMAGE_HOST)) ~= 0 then
		this.unit.hide_after_death = true

		S:queue("DeathEplosion")

		local fx = E:create_entity("fx_unit_explode")

		fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
		fx.render.sprites[1].ts = store.tick_ts
		fx.render.sprites[1].name = fx.render.sprites[1].size_names[this.unit.size]

		simulation:queue_insert_entity(fx)

		if this.unit.show_blood_pool and this.unit.blood_color ~= BLOOD_NONE then
			local decal = E:create_entity("decal_blood_pool")

			decal.pos = V.vclone(this.pos)
			decal.render.sprites[1].ts = store.tick_ts
			decal.render.sprites[1].name = this.unit.blood_color

			simulation:queue_insert_entity(decal)
		end
	else
		S:queue(this.sound_events.death, this.sound_events.death_args)
		U.y_animation_play(this, "death", nil, store.tick_ts, 1)
	end

	if this.unit.hide_after_death then
		for _, s in ipairs(this.render.sprites) do
			s.hidden = true
		end
	end

	local tombstone

	if he and he.tombstone_show_time then
		while store.tick_ts - death_ts < he.tombstone_show_time and not this.force_respawn do
			coroutine.yield()
		end

		tombstone = E:create_entity(he.tombstone_decal)
		tombstone.pos = this.pos

		simulation:queue_insert_entity(tombstone)

		for _, s in ipairs(this.render.sprites) do
			s.hidden = true
		end
	end

	while dead_lifetime > store.tick_ts - death_ts and not this.force_respawn do
		coroutine.yield()
	end

	if tombstone then
		simulation:queue_remove_entity(tombstone)
	end

	if he and he.respawn_point then
		local p = he.respawn_point

		this.pos.x, this.pos.y = p.x, p.y
		this.nav_rally.pos.x, this.nav_rally.pos.y = p.x, p.y
		this.nav_rally.center.x, this.nav_rally.center.y = p.x, p.y
		this.nav_rally.new = false
	end

	for _, s in ipairs(this.render.sprites) do
		s.hidden = false
	end

	h.ignore_damage = true

	S:queue(this.sound_events.respawn)
	U.y_animation_play(this, he and he.respawn_animation or "respawn", nil, store.tick_ts, 1)

	this.health_bar.hidden = false
	this.ui.can_click = true
	h.dead = false
	h.hp = h.hp_max
	h.ignore_damage = false
	this.force_respawn = false
end

---士兵援军淡入
---@param store table game.store
---@param this table 士兵实体
---@return nil
function SU.y_reinforcement_fade_in(store, this)
	U.y_wait_unconditional(store, fts(10))

	this.tween.disabled = true
end

---士兵援军淡出
---@param store table game.store
---@param this table 士兵实体
---@return nil
function SU.y_reinforcement_fade_out(store, this)
	this.render.sprites[1].ts = store.tick_ts

	local offset = 50

	if this.render.sprites[1].flip_x then
		offset = -1 * offset
	end

	local o = V.v(this.pos.x + offset, this.pos.y)

	U.set_destination(this, o)

	local t_angle = offset > 0 and 0 or math.pi
	local an, af = U.animation_name_for_angle(this, "walk", t_angle)

	U.animation_start_default(this, an, af, store.tick_ts, true)

	this.tween.reverse = true
	this.tween.disabled = nil
	this.health.hp = 0

	while not this.motion.arrived do
		U.walk_off__accel__unsnapped(this, store.tick_length)
		coroutine.yield()
	end
end

---士兵新集结点处理
---@param store table game.store
---@param this table 士兵实体
---@return boolean 是否被打断
function SU.y_soldier_new_rally(store, this)
	local r = this.nav_rally
	local out = false
	local prev_immune = this.health.immune_to

	this.health.immune_to = r.immune_to
	U.bans_add(this.vis, F_ALL)

	if r.new then
		r.new = false

		U.unblock_target(store, this)
		U.set_destination(this, r.pos)

		local an, af = U.animation_name_facing_point(this, "walk", this.motion.dest)

		U.animation_start(this, an, af, store.tick_ts, true, nil, true)

		while not this.motion.arrived do
			if this.health.dead or this.unit.is_stunned then
				out = true

				break
			end

			if r.new then
				out = false

				break
			end

			U.walk_off__accel__unsnapped(this, store.tick_length)
			coroutine.yield()

			this.motion.speed.x, this.motion.speed.y = 0, 0
		end
	end

	U.bans_remove(this.vis, F_ALL)
	this.health.immune_to = prev_immune

	return out
end

---士兵复活
---@param store table game.store
---@param this table 士兵实体
---@return boolean 是否复活成功
function SU.y_soldier_revive(store, this)
	if not this.revive or this.revive.disabled or this.unit.is_stunned or band(this.health.last_damage_types, bor(DAMAGE_DISINTEGRATE, DAMAGE_EAT)) ~= 0 then
		return false
	end

	local r = this.revive
	local chance = r.chance + r.protect

	if math.random() < chance then
		local r = this.revive

		r.protect = r.protect * 0.5

		if r.remove_modifiers then
			SU.remove_modifiers(store, this)
		end

		this.health.ignore_damage = true
		this.health.dead = false
		this.health_bar.hidden = false
		if this.soldier.target_id then
			local enemy = store.entities[this.soldier.target_id]

			if enemy then
				U.block_enemy(store, this, enemy)
			end
		end

		if r.fx then
			local fx = E:create_entity(r.fx)

			fx.pos = this.pos
			fx.render.sprites[1].ts = store.tick_ts

			simulation:queue_insert_entity(fx)
		end

		if r.animation then
			S:queue(r.sound)
			U.animation_start_default(this, r.animation, nil, store.tick_ts, false)

			r.ts = store.tick_ts

			while store.tick_ts - r.ts < r.hit_time do
				coroutine.yield()
			end
		end

		r.revive_count = (r.revive_count or 0) + 1

		signal.emit("entity-revived", this, r.revive_count)

		U.heal(this, this.health.hp_max * r.health_recover)

		if r.animation then
			while not U.animation_finished_default(this) do
				coroutine.yield()
			end
		end

		this.health.ignore_damage = false

		return true
	end

	return false
end

---士兵死亡
---@param store table game.store
---@param this table 士兵实体
---@return nil
function SU.y_soldier_death(store, this)
	U.unblock_target(store, this)

	local h = this.health
	if this.selfdestruct and not this.selfdestruct.disabled and band(h.last_damage_types, bor(DAMAGE_EAT, DAMAGE_HOST, DAMAGE_DISINTEGRATE)) == 0 then
		local sd = this.selfdestruct

		this.unit.hide_after_death = true
		this.health_bar.hidden = true

		U.animation_start_default(this, sd.animation, nil, store.tick_ts)
		S:queue(this.sound_events.death, this.sound_events.death_args)
		S:queue(sd.sound, sd.sound_args)
		U.y_wait_unconditional(store, sd.hit_time)
		S:queue(sd.sound_hit)

		if sd.hit_fx then
			SU.insert_sprite(store, sd.hit_fx, this.pos)
		end

		local targets = U.find_enemies_in_range_filter_off(this.pos, sd.damage_radius, sd.vis_flags, sd.vis_bans)

		if targets then
			for _, t in ipairs(targets) do
				local d = E.assign_damage(sd.damage_type, ((sd.damage and sd.damage or math.random(sd.damage_min, sd.damage_max)) + this.unit.damage_buff) * this.unit.damage_factor, this.id, t.id)

				queue_damage(store, d)

				if sd.mod then
					local m = E:create_entity(sd.mod)

					m.modifier.target_id = t.id
					m.modifier.source_id = this.id
					m.modifier.damage_factor = this.unit.damage_factor

					simulation:queue_insert_entity(m)
				end
			end
		end

		U.y_animation_wait_default(this)
	elseif band(h.last_damage_types, DAMAGE_DISINTEGRATE) ~= 0 then
		this.unit.hide_during_death = true

		local fx = E:create_entity("fx_soldier_desintegrate")

		fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
		fx.render.sprites[1].ts = store.tick_ts

		simulation:queue_insert_entity(fx)
	elseif band(h.last_damage_types, bor(DAMAGE_EAT)) ~= 0 then
		this.unit.hide_during_death = true
	elseif band(h.last_damage_types, bor(DAMAGE_HOST)) ~= 0 then
		S:queue(this.sound_events.death_by_explosion)

		this.unit.hide_during_death = true

		local fx = E:create_entity("fx_unit_explode")

		fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
		fx.render.sprites[1].ts = store.tick_ts
		fx.render.sprites[1].name = fx.render.sprites[1].size_names[this.unit.size]

		simulation:queue_insert_entity(fx)

		if this.unit.show_blood_pool and this.unit.blood_color ~= BLOOD_NONE then
			local decal = E:create_entity("decal_blood_pool")

			decal.pos = V.vclone(this.pos)
			decal.render.sprites[1].ts = store.tick_ts
			decal.render.sprites[1].name = this.unit.blood_color

			simulation:queue_insert_entity(decal)
		end
	elseif this.reinforcement and (this.reinforcement.fade or this.reinforcement.fade_out) then
		SU.y_reinforcement_fade_out(store, this)

		return
	else
		S:queue(this.sound_events.death, this.sound_events.death_args)
		U.y_animation_play(this, "death", nil, store.tick_ts, 1)

		this.ui.can_select = false
	end

	if this.ui then
		this.ui.can_click = not this.unit.hide_after_death
		this.ui.z = -1
	end

	if this.unit.hide_during_death or this.unit.hide_after_death then
		for _, s in ipairs(this.render.sprites) do
			s.hidden = true
		end
	end
end

---士兵循环远程攻击
---@param store table game.store
---@param this table 士兵实体
---@param target table 目标实体
---@param attack table 攻击
---@return boolean 是否攻击完成
function SU.y_soldier_do_loopable_ranged_attack(store, this, target, attack)
	local attack_done = false
	local b, an, af, ai

	S:queue(attack.sound, attack.sound_args)

	if attack.animations[1] then
		an, af, ai = U.animation_name_facing_point(this, attack.animations[1], target.pos)

		U.y_animation_play_group(this, an, af, store.tick_ts, 1, attack.sprite_group)
	end

	for i = 1, attack.loops do
		an, af, ai = U.animation_name_facing_point(this, attack.animations[2], target.pos)

		U.animation_start_group(this, an, af, store.tick_ts, false, attack.sprite_group)

		for si, st in ipairs(attack.shoot_times) do
			while st > store.tick_ts - U.get_animation_ts(this, attack.sprite_group) do
				if this.unit.is_stunned then
					goto label_59_0
				end

				if this.health.dead or this.nav_rally and this.nav_rally.new then
					goto label_59_1
				end

				coroutine.yield()
			end

			b = E:create_entity(attack.bullet)
			b.pos:copy(this.pos)

			if attack.bullet_start_offset then
				local offset = attack.bullet_start_offset[ai]

				b.pos.x, b.pos.y = b.pos.x + (af and -1 or 1) * offset.x, b.pos.y + offset.y
			end

			if attack.bullet_shot_start_offset then
				local offset = attack.bullet_shot_start_offset[si]

				b.pos.x, b.pos.y = b.pos.x + (af and -1 or 1) * offset.x, b.pos.y + offset.y
			end

			b.bullet.from:copy(b.pos)
			b.bullet.to:set(target.pos.x + target.unit.hit_offset.x, target.pos.y + target.unit.hit_offset.y)
			b.bullet.target_id = target.id
			b.bullet.shot_index = si
			b.bullet.loop_index = i
			b.bullet.source_id = this.id
			b.bullet.xp_dest_id = this.id
			b.bullet.damage_factor = this.unit.damage_factor
			b.bullet.damage_max = b.bullet.damage_max + this.unit.damage_buff
			b.bullet.damage_min = b.bullet.damage_min + this.unit.damage_buff
			b.bullet.level = attack.level

			simulation:queue_insert_entity(b)

			if attack.xp_from_skill then
				SU.hero_gain_xp_from_skill(this, this.hero.skills[attack.xp_from_skill])
			end

			if attack.check_target_before_shot then
				if target.health.dead or target.health.hp - U.predict_damage(target, SU.create_bullet_damage_without_pops(b.bullet, target.id, b.id)) < 0 then
					local new_target = U.detect_foremost_enemy_between_range_filter_on(target.pos, attack.min_range, attack.max_range, attack.vis_flags, attack.vis_bans, function(e)
						return e.id ~= target.id and (not attack.filter_fn or attack.filter_fn(e))
					end)
					if new_target then
						target = new_target
					end
				end
			end

			attack_done = true
		end

		while not U.animation_finished_group(this, attack.sprite_group) do
			if this.unit.is_stunned then
				goto label_59_0
			end

			if this.health.dead or this.nav_rally and this.nav_rally.new then
				goto label_59_1
			end

			coroutine.yield()
		end
	end

	::label_59_0::

	if attack.animations[3] then
		an, af, ai = U.animation_name_facing_point(this, attack.animations[3], target.pos)

		U.animation_start_group(this, an, af, store.tick_ts, false, attack.sprite_group)

		while not U.animation_finished_group(this, attack.sprite_group) do
			if this.health.dead or this.nav_rally and this.nav_rally.new then
				break
			end

			coroutine.yield()
		end
	end

	::label_59_1::

	if attack_done and attack.xp_from_skill_once then
		SU.hero_gain_xp_from_skill(this, this.hero.skills[attack.xp_from_skill_once])
	end

	return attack_done
end

---士兵远程攻击
---@param store table game.store
---@param this table 士兵实体
---@param target table 目标实体
---@param attack table 攻击
---@param pred_pos table? 预测位置（可选，默认为目标实体位置）
---@return boolean 是否攻击完成
function SU.y_soldier_do_ranged_attack(store, this, target, attack, pred_pos)
	local attack_done = false
	local start_ts = store.tick_ts
	local bullet
	local bullet_to = pred_pos or target.pos
	local an, af, ai = U.animation_name_facing_point(this, attack.animation, bullet_to)

	U.animation_start_default(this, an, af, store.tick_ts, false)
	S:queue(attack.sound)

	while store.tick_ts - start_ts < attack.shoot_time do
		if this.unit.is_stunned or this.health.dead or this.nav_rally and this.nav_rally.new then
			goto label_60_0
		end

		coroutine.yield()
	end

	if attack.check_target_before_shot then
		if (not target) or target.health.dead or (not store.entities[target.id]) then
			local node_prediction

			if attack.node_prediction == true then
				node_prediction = 1 - attack.shoot_time
			elseif attack.node_prediction then
				node_prediction = attack.node_prediction - attack.shoot_time
			else
				node_prediction = nil
			end

			if attack.filter_fn then
				target = U.detect_foremost_enemy_between_range_filter_on(this.pos, attack.min_range, attack.max_range, attack.vis_flags, attack.vis_bans, attack.filter_fn)
			else
				target = U.detect_foremost_enemy_between_range_filter_off(this.pos, attack.min_range, attack.max_range, attack.vis_flags, attack.vis_bans)
			end

			if target and not target.health.dead then
				bullet_to = U.calculate_enemy_ffe_pos(target, node_prediction)
			else
				goto label_60_0
			end
		end
	end

	if attack.max_track_distance and V.dist2(target.pos.x, target.pos.y, bullet_to.x, bullet_to.y) > attack.max_track_distance * attack.max_track_distance then
	else
		if attack.side_effect then
			attack.side_effect(this, store, attack, target)
		end

		S:queue(attack.sound_shoot)

		bullet = E:create_entity(attack.bullet)

		local b = bullet.bullet

		bullet.pos = V.vclone(this.pos)

		if attack.bullet_start_offset then
			local offset = attack.bullet_start_offset[ai]

			bullet.pos.x, bullet.pos.y = bullet.pos.x + (af and -1 or 1) * offset.x, bullet.pos.y + offset.y
		end

		b.from:copy(bullet.pos)
		b.to:copy(bullet_to)

		if not attack.ignore_hit_offset then
			b.to.x = b.to.x + target.unit.hit_offset.x
			b.to.y = b.to.y + target.unit.hit_offset.y
		end

		b.target_id = target.id
		b.source_id = this.id
		b.xp_dest_id = this.id
		b.level = attack.level
		b.damage_factor = this.unit.damage_factor
		b.damage_max = b.damage_max + this.unit.damage_buff
		b.damage_min = b.damage_min + this.unit.damage_buff

		if attack.mod then
			b.mod = attack.mod
		end

		simulation:queue_insert_entity(bullet)

		if attack.xp_from_skill then
			SU.hero_gain_xp_from_skill(this, this.hero.skills[attack.xp_from_skill])
		end

		attack_done = true

		while not U.animation_finished_default(this) do
			if this.unit.is_stunned or this.health.dead or this.nav_rally and this.nav_rally.new then
				break
			end

			coroutine.yield()
		end
	end

	::label_60_0::

	return attack_done
end

---士兵选择远程攻击目标和攻击
---@param store table game.store
---@param this table 士兵实体
---@return table 目标, table 攻击, table 预测位置
function SU.soldier_pick_ranged_target_and_attack(store, this)
	local r = this.ranged

	-- 频率限制，避免所有视野内都没有攻击的时候，依然频繁索敌
	if store.tick_ts - r.last_range_ts < 0.1 then
		return nil, nil
	end

	local awaiting_target
	local target

	for _, i in ipairs(r.order) do
		local a = r.attacks[i]

		if a.disabled then
		-- block empty
		elseif a.sync_animation and not this.render.sprites[1].sync_flag then
		-- block empty
		elseif math.random() > a.chance then
		-- block empty
		else
			if a.filter_fn then
				target = U.detect_foremost_enemy_between_range_filter_on(this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans, a.filter_fn)
			else
				target = U.detect_foremost_enemy_between_range_filter_off(this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)
			end

			if target then
				local ready = store.tick_ts - a.ts >= a.cooldown * this.unit.cooldown_factor

				if r.forced_cooldown then
					ready = ready and store.tick_ts - r.forced_ts >= r.forced_cooldown * this.unit.cooldown_factor
				end

				if not ready then
					awaiting_target = target
				else
					return target, a, U.calculate_enemy_ffe_pos(target, a.node_prediction)
				end
			end
		end
	end

	if not awaiting_target then
		r.last_range_ts = store.tick_ts
	end

	return awaiting_target, nil
end

---士兵远程攻击
---@param store table game.store
---@param this table 士兵实体
---@return boolean 是否提前结束, number 状态码
---@desc 状态码：A_NO_TARGET(1) 无目标, A_IN_COOLDOWN(2) 冷却中, A_DONE(3) 完成
function SU.y_soldier_ranged_attacks(store, this)
	local target, attack, pred_pos = SU.soldier_pick_ranged_target_and_attack(store, this)

	if not target then
		return false, A_NO_TARGET
	end

	if not attack then
		return false, A_IN_COOLDOWN
	end

	local start_ts = store.tick_ts
	local attack_done

	-- U.set_destination(this, this.pos)

	if attack.loops then
		attack_done = SU.y_soldier_do_loopable_ranged_attack(store, this, target, attack)
	else
		attack_done = SU.y_soldier_do_ranged_attack(store, this, target, attack, pred_pos)
	end

	if attack_done then
		attack.ts = start_ts

		if attack.shared_cooldown then
			for _, aa in ipairs(this.ranged.attacks) do
				if aa ~= attack and aa.shared_cooldown then
					aa.ts = attack.ts
				end
			end
		end

		if this.ranged.forced_cooldown then
			this.ranged.forced_ts = start_ts
		end
	end

	if attack_done then
		return false, A_DONE
	else
		return true
	end
end

---士兵执行特殊动作
---@param store table game.store
---@param this table 士兵实体
---@param action table 动作
---@return boolean 是否动作完成
function SU.y_soldier_do_timed_action(store, this, action)
	local action_done = false
	local start_ts = store.tick_ts

	U.animation_start_default(this, action.animation, nil, store.tick_ts)
	S:queue(action.sound)

	if action.cast_time and SU.y_soldier_wait(store, this, action.cast_time) then
	-- block empty
	else
		action.ts = start_ts
		action_done = true

		if action.mod then
			local e = E:create_entity(action.mod)

			e.modifier.target_id = this.id
			e.modifier.source_id = this.id
			e.modifier.level = action.level
			e.modifier.damage_factor = this.unit.damage_factor

			simulation:queue_insert_entity(e)
		elseif action.aura then
			local e = E:create_entity(action.aura)

			e.aura.source_id = this.id
			e.aura.level = action.level
			e.aura.damage_factor = this.unit.damage_factor
			e.pos = V.vclone(this.pos)

			simulation:queue_insert_entity(e)
		end

		SU.y_soldier_animation_wait(this)
	end

	return action_done
end

---士兵特殊动作
---@param store table game.store
---@param this table 士兵实体
---@return boolean 是否提前结束, number 状态码
---@desc 状态码：A_NO_TARGET(1) 无目标, A_IN_COOLDOWN(2) 冷却中, A_DONE(3) 完成
function SU.y_soldier_timed_actions(store, this)
	for _, a in ipairs(this.timed_actions.list) do
		if a.disabled or store.tick_ts - a.ts < a.cooldown then
		-- block empty
		elseif a.fn_can and not a.fn_can(this, store, a) then
			return false, A_NO_TARGET
		elseif not a.chance or math.random() < a.chance then
			local attack_done = SU.y_soldier_do_timed_action(store, this, a)

			if attack_done then
				return false, A_DONE
			else
				return true
			end
		else
			a.ts = store.tick_ts
		end
	end

	return false, A_IN_COOLDOWN
end

---士兵特殊攻击
---@param store table game.store
---@param this table 士兵实体
---@param target table 目标实体
---@param attack table 攻击
---@return boolean 是否攻击完成
function SU.y_soldier_do_timed_attack(store, this, target, attack)
	local attack_done = false
	local start_ts = store.tick_ts
	local spell
	local an, af = U.animation_name_facing_point(this, attack.animation, target.pos)

	U.animation_start_default(this, an, af, store.tick_ts)
	S:queue(attack.sound)

	while store.tick_ts - start_ts < attack.cast_time do
		if this.health.dead or this.unit.is_stunned or this.nav_rally and this.nav_rally.new then
			goto label_65_0
		end

		coroutine.yield()
	end

	attack.ts = start_ts
	spell = E:create_entity(attack.spell)

	if attack.level then
		spell.spell.level = attack.level
	end

	spell.spell.source_id = this.id
	spell.spell.target_id = target.id

	simulation:queue_insert_entity(spell)

	attack_done = true

	while not U.animation_finished_default(this) do
		if this.health.dead or this.nav_rally and this.nav_rally.new then
			break
		end

		coroutine.yield()
	end

	::label_65_0::

	S:stop(attack.sound)

	return attack_done
end

---士兵特殊攻击
---@param store table game.store
---@param this table 士兵实体
---@return boolean 是否提前结束, number 状态码
---@desc 状态码：A_NO_TARGET(1) 无目标, A_IN_COOLDOWN(2) 冷却中, A_DONE(3) 完成
function SU.y_soldier_timed_attacks(store, this)
	local no_target = true
	for _, a in ipairs(this.timed_attacks.list) do
		if a.disabled or store.tick_ts - a.ts < a.cooldown * this.unit.cooldown_factor then
		-- block empty
		else
			local target = U.detect_foremost_enemy_between_range_filter_off(this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

			if target then
				no_target = false
				if math.random() < a.chance then
					local attack_done = SU.y_soldier_do_timed_attack(store, this, target, a)

					if attack_done then
						return false, A_DONE
					else
						return true
					end
				else
					a.ts = store.tick_ts
				end
			end
		end
	end

	if no_target then
		return false, A_NO_TARGET
	end

	return false, A_IN_COOLDOWN
end

---攻击是否被打断
---@param this table 士兵实体
---@param attack table 攻击
---@return boolean 是否被打断
function SU.attack_interrupted(this, attack)
	return this.health.dead or this.unit.is_stunned or (this.dodge and this.dodge.active and not (this.dodge.silent or attack.never_interrupt))
end

---士兵单次范围攻击
---@param store table game.store
---@param this table 士兵实体
---@param target table 目标实体
---@param attack table 攻击
---@return boolean 是否攻击完成
function SU.y_soldier_do_single_area_attack(store, this, target, attack)
	local attack_done = false
	local start_ts = store.tick_ts
	local targets, hit_pos
	local an, af = U.animation_name_facing_point(this, attack.animation, target.pos)

	U.animation_start_default(this, an, af, store.tick_ts, false)
	S:queue(attack.sound, attack.sound_args)

	while store.tick_ts - start_ts < attack.hit_time do
		if SU.attack_interrupted(this, attack) or this.nav_rally and this.nav_rally.new then
			goto label_67_0
		end

		coroutine.yield()
	end

	S:queue(attack.sound_hit, attack.sound_hit_args)

	attack.ts = start_ts

	if attack.shared_cooldown then
		for _, aa in ipairs(this.melee.attacks) do
			if aa ~= attack and aa.shared_cooldown then
				aa.ts = attack.ts
			end
		end
	end

	if attack.forced_cooldown then
		this.melee.forced_ts = attack.ts
	end

	if attack.cooldown_group then
		for _, aa in ipairs(this.melee.attacks) do
			if aa ~= attack and aa.cooldown_group == attack.cooldown_group then
				aa.ts = attack.ts
			end
		end
	end

	if attack.signal then
		signal.emit("soldier-attack", this, attack, attack.signal)
	end

	hit_pos = V.vclone(this.pos)

	if attack.hit_offset then
		hit_pos.x = hit_pos.x + (af and -1 or 1) * attack.hit_offset.x
		hit_pos.y = hit_pos.y + attack.hit_offset.y
	end

	targets = U.find_enemies_in_range_filter_off(hit_pos, attack.damage_radius, attack.damage_flags, attack.damage_bans) or {}

	if attack.count then
		table.sort(targets, function(e1, e2)
			return V.dist2(e1.pos.x, e1.pos.y, hit_pos.x, hit_pos.y) < V.dist2(e2.pos.x, e2.pos.y, hit_pos.x, hit_pos.y)
		end)
	end

	for i = 1, math.min(attack.count or #targets, #targets) do
		local e = targets[i]
		local d = E.assign_damage(attack.damage_type, (math.random(attack.damage_min, attack.damage_max) + this.unit.damage_buff) * this.unit.damage_factor, this.id, e.id)
		d.track_kills = this.track_kills ~= nil
		d.track_damage = attack.track_damage
		d.xp_gain_factor = attack.xp_gain_factor
		d.xp_dest_id = attack.xp_dest_id
		d.pop = attack.pop
		d.pop_chance = attack.pop_chance
		d.pop_conds = attack.pop_conds

		queue_damage(store, d)

		if attack.mod then
			if (not attack.mod_chance) or math.random() < attack.mod_chance then
				local mod = E:create_entity(attack.mod)

				mod.modifier.ts = store.tick_ts
				mod.modifier.target_id = e.id
				mod.modifier.source_id = this.id
				mod.modifier.level = attack.level
				mod.modifier.target_idx = i
				mod.modifier.damage_factor = this.unit.damage_factor

				simulation:queue_insert_entity(mod)
			end
		end
	end

	if attack.hit_aura then
		local a = E:create_entity(attack.hit_aura)

		a.pos = V.vclone(hit_pos)
		a.aura.target_id = target.id
		a.aura.source_id = this.id

		simulation:queue_insert_entity(a)
	end

	if attack.hit_fx then
		local fx = E:create_entity(attack.hit_fx)

		fx.pos = V.vclone(hit_pos)

		for i = 1, #fx.render.sprites do
			fx.render.sprites[i].ts = store.tick_ts
		end

		simulation:queue_insert_entity(fx)
	end

	if attack.hit_decal then
		local fx = E:create_entity(attack.hit_decal)

		fx.pos = V.vclone(hit_pos)

		for i = 1, #fx.render.sprites do
			fx.render.sprites[i].ts = store.tick_ts
		end

		simulation:queue_insert_entity(fx)
	end

	attack_done = true

	while not U.animation_finished_default(this) do
		if SU.attack_interrupted(this, attack) or this.nav_rally and this.nav_rally.new then
			break
		end

		coroutine.yield()
	end

	::label_67_0::

	S:stop(attack.sound)

	return attack_done
end

---士兵循环近战攻击
---@param store table game.store
---@param this table 士兵实体
---@param target table 目标实体
---@param attack table 攻击
---@return boolean 是否攻击完成
function SU.y_soldier_do_loopable_melee_attack(store, this, target, attack)
	local attack_done = false
	local start_ts = store.tick_ts
	local an, af

	S:queue(attack.sound, attack.sound_args)

	if attack.animations[1] then
		an, af = U.animation_name_facing_point(this, attack.animations[1], target.pos)
		U.animation_start_once_specific(this, an, af, store.tick_ts, 1)
		while not U.animation_finished_default(this) do
			if SU.attack_interrupted(this, attack) or (not attack.ignore_rally_change and this.nav_rally and this.nav_rally.new) then
				goto label_70_1
			elseif SU.dodge_active(this) then
				this.render.sprites[1].alpha = 128
			end

			coroutine.yield()
		end
	end

	for i = 1, attack.loops do
		if attack.interrupt_loop_on_dead_target and target.health.dead then
			goto label_70_1
		end

		local loop_ts = store.tick_ts

		S:queue(attack.sound_loop, attack.sound_loop_args)

		an, af = U.animation_name_facing_point(this, attack.animations[2], target.pos)

		U.animation_start_default(this, an, af, store.tick_ts, false)

		local hit_times = attack.hit_times or {attack.hit_time}

		for _, ht in ipairs(hit_times) do
			while ht > store.tick_ts - loop_ts do
				if this.unit.is_stunned then
					goto label_70_0
				end

				if attack.interrupt_on_dead_target and target.health.dead then
					goto label_70_1
				end

				if this.health.dead or this.nav_rally and this.nav_rally.new or (this.dodge and this.dodge.active and not (this.dodge.silent or attack.never_interrupt)) then
					goto label_70_1
				elseif SU.dodge_active(this) then
					this.render.sprites[1].alpha = 128
				end

				coroutine.yield()
			end

			S:queue(attack.sound_hit, attack.sound_hit_args)

			attack.ts = start_ts

			if attack.shared_cooldown then
				for _, aa in ipairs(this.melee.attacks) do
					if aa ~= attack and aa.shared_cooldown then
						aa.ts = attack.ts
					end
				end
			end

			if attack.forced_cooldown then
				this.melee.forced_ts = attack.ts
			end

			if attack.cooldown_group then
				for _, aa in ipairs(this.melee.attacks) do
					if aa ~= attack and aa.cooldown_group == attack.cooldown_group then
						aa.ts = attack.ts
					end
				end
			end

			if attack.type == "area" then
				local hit_pos = V.vclone(this.pos)

				if attack.hit_offset then
					hit_pos.x = hit_pos.x + (af and -1 or 1) * attack.hit_offset.x
					hit_pos.y = hit_pos.y + attack.hit_offset.y
				end

				local targets = U.find_enemies_in_range_filter_off(hit_pos, attack.damage_radius, attack.damage_flags, attack.damage_bans) or {}

				for _, e in ipairs(targets) do
					local d = E.assign_damage(attack.damage_type, (math.random(attack.damage_min, attack.damage_max) + this.unit.damage_buff) * this.unit.damage_factor, this.id, e.id)
					d.track_kills = this.track_kills ~= nil
					d.track_damage = attack.track_damage
					d.xp_gain_factor = attack.xp_gain_factor
					d.xp_dest_id = attack.xp_dest_id
					d.pop = attack.pop
					d.pop_chance = attack.pop_chance
					d.pop_conds = attack.pop_conds

					queue_damage(store, d)

					if attack.mod then
						local mod = E:create_entity(attack.mod)

						mod.modifier.ts = store.tick_ts
						mod.modifier.target_id = e.id
						mod.modifier.source_id = this.id
						mod.modifier.level = attack.level
						mod.modifier.damage_factor = this.unit.damage_factor

						simulation:queue_insert_entity(mod)
					end
				end

				if attack.hit_fx then
					local fx = E:create_entity(attack.hit_fx)

					fx.pos = V.vclone(hit_pos)

					for i = 1, #fx.render.sprites do
						fx.render.sprites[i].ts = store.tick_ts
					end

					simulation:queue_insert_entity(fx)
				end

				if attack.hit_decal then
					local fx = E:create_entity(attack.hit_decal)

					fx.pos = V.vclone(hit_pos)

					for i = 1, #fx.render.sprites do
						fx.render.sprites[i].ts = store.tick_ts
					end

					simulation:queue_insert_entity(fx)
				end
			elseif this.soldier and this.soldier.target_id == target.id then
				local d = E.assign_damage(attack.damage_type, 0, this.id, target.id)

				if attack.fn_damage then
					d.value = attack.fn_damage(this, store, attack, target)
				else
					d.value = this.unit.damage_factor * (math.random(attack.damage_min, attack.damage_max) + this.unit.damage_buff)
				end

				d.xp_gain_factor = attack.xp_gain_factor
				d.xp_dest_id = attack.xp_dest_id
				d.pop = attack.pop
				d.pop_chance = attack.pop_chance
				d.pop_conds = attack.pop_conds

				queue_damage(store, d)

				if attack.mod then
					if not attack.mod_chance or math.random() < attack.mod_chance then
						local mod = E:create_entity(attack.mod)

						mod.modifier.ts = store.tick_ts
						mod.modifier.target_id = target.id
						mod.modifier.source_id = this.id
						mod.modifier.level = attack.level
						mod.modifier.damage_factor = this.unit.damage_factor

						simulation:queue_insert_entity(mod)
					end
				end

				if attack.mods then
					if not attack.mod_chance or math.random() < attack.mod_chance then
						for _, m in ipairs(attack.mods) do
							local mod = E:create_entity(m)

							mod.modifier.ts = store.tick_ts
							mod.modifier.target_id = target.id
							mod.modifier.source_id = this.id
							mod.modifier.level = attack.level
							mod.modifier.damage_factor = this.unit.damage_factor

							simulation:queue_insert_entity(mod)
						end
					end
				end
			end

			attack_done = true
		end

		while not U.animation_finished_default(this) do
			if this.unit.is_stunned then
				goto label_70_0
			end

			if this.health.dead or this.nav_rally and this.nav_rally.new or (this.dodge and this.dodge.active and not (this.dodge.silent or attack.never_interrupt)) then
				goto label_70_1
			elseif SU.dodge_active(this) then
				this.render.sprites[1].alpha = 128
			end

			coroutine.yield()
		end
	end

	if attack.signal then
		signal.emit("soldier-attack", this, attack, attack.signal)
	end

	::label_70_0::

	S:queue(attack.sound_end)

	if attack.animations[3] then
		an, af = U.animation_name_facing_point(this, attack.animations[3], target.pos)

		U.animation_start_default(this, an, af, store.tick_ts, false)

		while not U.animation_finished_default(this) do
			if this.health.dead or this.nav_rally and this.nav_rally.new or (this.dodge and this.dodge.active and not (this.dodge.silent or attack.never_interrupt)) then
				break
			elseif SU.dodge_active(this) then
				this.render.sprites[1].alpha = 128
			end

			coroutine.yield()
		end
	end

	::label_70_1::

	S:stop(attack.sound)
	if SU.dodge_active(this) and this.render.sprites[1].alpha == 128 then
		this.render.sprites[1].alpha = 255
		this.dodge.active = false
	end

	return attack_done
end

---判断士兵是否处于闪避状态
---@param this table 士兵实体
---@return boolean 是否闪避激活
function SU.dodge_active(this)
	return this.dodge and this.dodge.active
end

---士兵执行单次近战攻击
---@param store table game.store
---@param this table 士兵实体
---@param target table 目标实体
---@param attack table 攻击
---@return boolean 是否攻击完成
function SU.y_soldier_do_single_melee_attack(store, this, target, attack)
	local attack_done = false
	local start_ts = store.tick_ts
	local an, af = U.animation_name_facing_point(this, attack.animation, target.pos)

	U.animation_start_default(this, an, af, store.tick_ts, false)
	S:queue(attack.sound, attack.sound_args)

	while store.tick_ts - start_ts < attack.hit_time do
		if SU.attack_interrupted(this, attack) or (not attack.ignore_rally_change and this.nav_rally and this.nav_rally.new) then
			goto label_72_0
		elseif SU.dodge_active(this) then
			this.render.sprites[1].alpha = 128
		end

		coroutine.yield()
	end

	S:queue(attack.sound_hit, attack.sound_hit_args)

	attack.ts = start_ts

	if attack.shared_cooldown then
		for _, aa in ipairs(this.melee.attacks) do
			if aa ~= attack and aa.shared_cooldown then
				aa.ts = attack.ts
			end
		end
	end

	if attack.forced_cooldown then
		this.melee.forced_ts = attack.ts
	end

	if attack.cooldown_group then
		for _, aa in ipairs(this.melee.attacks) do
			if aa ~= attack and aa.cooldown_group == attack.cooldown_group then
				aa.ts = attack.ts
			end
		end
	end

	if attack.signal then
		signal.emit("soldier-attack", this, attack, attack.signal)
	end

	-- 要求攻击的敌人被这个士兵拦截
	if not SU.unit_dodges(store, target, false, attack, this) and table.arraycontains(target.enemy.blockers, this.id) then
		if attack.damage_type ~= DAMAGE_NONE and attack.fn_damage or attack.damage_min then
			local d = E.assign_damage(attack.damage_type, ((attack.fn_damage and attack.fn_damage(this, store, attack, target) or math.random(attack.damage_min, attack.damage_max)) + this.unit.damage_buff) * this.unit.damage_factor, this.id, target.id)

			d.xp_gain_factor = attack.xp_gain_factor
			d.xp_dest_id = attack.xp_dest_id
			d.track_kills = this.track_kills ~= nil
			d.track_damage = attack.track_damage
			d.pop = attack.pop
			d.pop_chance = attack.pop_chance
			d.pop_conds = attack.pop_conds

			queue_damage(store, d)

			if attack.side_effect then
				attack.side_effect(this, store, d, target)
			end
		end

		if attack.mod then
			if not attack.mod_chance or math.random() < attack.mod_chance then
				local mod = E:create_entity(attack.mod)

				mod.modifier.ts = store.tick_ts
				mod.modifier.target_id = target.id
				mod.modifier.source_id = this.id
				mod.modifier.level = attack.level
				mod.modifier.damage_factor = this.unit.damage_factor

				simulation:queue_insert_entity(mod)
			end
		end

		if attack.mods then
			if not attack.mod_chance or math.random() < attack.mod_chance then
				for _, m in ipairs(attack.mods) do
					local mod = E:create_entity(m)

					mod.modifier.ts = store.tick_ts
					mod.modifier.target_id = target.id
					mod.modifier.source_id = this.id
					mod.modifier.level = attack.level
					mod.modifier.damage_factor = this.unit.damage_factor

					simulation:queue_insert_entity(mod)
				end
			end
		end

		local hit_pos = V.vclone(this.pos)

		if attack.hit_offset then
			hit_pos.x = hit_pos.x + (af and -1 or 1) * attack.hit_offset.x
			hit_pos.y = hit_pos.y + attack.hit_offset.y
		end

		if attack.hit_aura then
			local a = E:create_entity(attack.hit_aura)

			a.pos = V.vclone(hit_pos)
			a.aura.target_id = target.id
			a.aura.source_id = this.id

			simulation:queue_insert_entity(a)
		end

		if attack.hit_fx then
			local fx = E:create_entity(attack.hit_fx)

			fx.pos = V.vclone(hit_pos)

			for i = 1, #fx.render.sprites do
				fx.render.sprites[i].ts = store.tick_ts
			end

			simulation:queue_insert_entity(fx)
		end

		if attack.hit_decal then
			local fx = E:create_entity(attack.hit_decal)

			fx.pos = V.vclone(hit_pos)

			for i = 1, #fx.render.sprites do
				fx.render.sprites[i].ts = store.tick_ts
			end

			simulation:queue_insert_entity(fx)
		end
	end

	if this.pickpocket and (not this.pickpocket.power_name or this.powers and this.powers[this.pickpocket.power_name].level > 0) and math.random() < this.pickpocket.chance then
		local pi = this.pickpocket

		if target.enemy and target.enemy.gold_bag > 0 then
			local q = km.clamp(0, target.enemy.gold_bag, math.floor(0.5 + U.frandom(pi.steal_min, pi.steal_max)))

			if q > 0 then
				S:queue(this.pickpocket.sound)
				signal.emit("soldier-pickpocket", this, q)
			end

			target.enemy.gold_bag = target.enemy.gold_bag - q
			store.player_gold = store.player_gold + q

			if pi.fx then
				local fx = E:create_entity(pi.fx)

				fx.pos.x, fx.pos.y = target.pos.x, target.pos.y
				fx.render.sprites[1].ts = store.tick_ts

				simulation:queue_insert_entity(fx)
			end
		end
	end

	attack_done = true

	while not U.animation_finished_default(this) do
		if SU.attack_interrupted(this, attack) or (not attack.ignore_rally_change and this.nav_rally and this.nav_rally.new) then
			break
		elseif SU.dodge_active(this) then
			this.render.sprites[1].alpha = 128
		end

		coroutine.yield()
	end

	U.animation_start_default(this, "idle", nil, store.tick_ts, true)

	::label_72_0::

	S:stop(attack.sound)

	if SU.dodge_active(this) and this.render.sprites[1].alpha == 128 then
		this.render.sprites[1].alpha = 255
		this.dodge.active = false
	end

	return attack_done
end

local function default_melee_target_filter(e)
	return (not e.enemy.max_blockers or #e.enemy.blockers == 0) and band(GR:cell_type(e.pos.x, e.pos.y), TERRAIN_NOWALK) == 0
end

---士兵选择近战目标
---@param store table game.store
---@param this table 士兵实体
---@return table 目标实体
function SU.soldier_pick_melee_target(store, this)
	local target
	local rank = U.blocker_rank(store, this)

	-- 选择 soldier.target_id 作为目标 id
	if rank ~= nil then
		if not U.is_blocked_valid(store, this) then
			U.unblock_target(store, this)
		else
			target = store.entities[this.soldier.target_id]
		end
	end

	local center = this.nav_rally and this.nav_rally.center or this.pos

	if not target then
		-- 如果当前还没有 target_id，就索一下敌
		local filter = default_melee_target_filter
		if this.melee.fn_can_pick then
			filter = function(e)
				return default_melee_target_filter(e) and (not this.melee.fn_can_pick or this.melee.fn_can_pick(this, e))
			end
		end

		if this.hero then
			target = U.find_nearest_enemy(store, center, 0, this.melee.range, F_BLOCK, bor(F_CLIFF), filter)
		else
			target = U.detect_foremost_enemy_in_range_filter_on(center, this.melee.range, F_BLOCK, bor(F_CLIFF), filter)
		end
	elseif rank ~= 1 then
		-- 如果当前拦截的敌人被多个士兵拦截，就尝试寻找别的尚未被拦截的敌人作为目标
		local alt_target = U.detect_foremost_enemy_in_range_filter_on(center, this.melee.range, F_BLOCK, bor(F_CLIFF), function(e)
			return #e.enemy.blockers == 0 and band(GR:cell_type(e.pos.x, e.pos.y), TERRAIN_NOWALK) == 0
		end)

		if alt_target then
			target = alt_target
		end
	end

	return target
end

---士兵 block 目标，并移动到 melee_slot 对应位置
---@param store table game.store
---@param this table 士兵实体
---@param target table 目标实体
---@return boolean 是否还在移动
function SU.soldier_move_to_slot_step(store, this, target)
	U.block_enemy(store, this, target)

	local slot_pos = U.melee_slot_position(this, target)

	if not slot_pos then
		return true
	end

	if not (this.teleport and this.teleport.pending) and V.veq(slot_pos, this.pos) then
		this.motion.arrived = true

		return false
	else
		U.set_destination(this, slot_pos)

		local an, af = U.animation_name_facing_point(this, "walk", this.motion.dest)

		U.animation_start_default(this, an, af, store.tick_ts, true)

		if U.walk_off__accel__unsnapped(this, store.tick_length) then
			local target_is_moving = target.motion and not target.motion.arrived
			if target_is_moving then
				return true
			end

			local ani = this.melee and this.melee.arrived_slot_animation or "idle"

			an, af = U.animation_name_facing_point(this, ani, target.pos)

			U.animation_start_default(this, an, af, store.tick_ts, true)
		end

		return true
	end
end

---士兵近战攻击
---@param store table game.store
---@param this table 士兵实体
---@return table 攻击
function SU.soldier_pick_melee_attack(store, this, target)
	if this.dodge and this.dodge.counter_attack_pending then
		this.dodge.counter_attack_pending = false
		this.melee.last_attack = {
			target_id = target.id,
			attack = this.dodge.counter_attack
		}

		return this.dodge.counter_attack
	else
		for _, i in ipairs(this.melee.order) do
			do
				local a = this.melee.attacks[i]
				local cooldown = 0

				-- cooldown_factor: 全部近战攻击的冷却因子
				if this.melee.cooldown and a.shared_cooldown then
					cooldown = this.melee.cooldown
				elseif a.cooldown then
					cooldown = a.cooldown
				end

				cooldown = cooldown * this.unit.cooldown_factor

				local forced_cooldown_ok = true

				if this.melee.forced_cooldown and a.forced_cooldown then
					forced_cooldown_ok = store.tick_ts - this.melee.forced_ts > this.melee.forced_cooldown
				end

				if not a.disabled and cooldown < store.tick_ts - a.ts and forced_cooldown_ok and band(a.vis_flags, target.vis.bans) == 0 and band(a.vis_bans, target.vis.flags) == 0 and (not a.fn_can or a.fn_can(this, store, a, target)) then
					if not a.fn_chance and math.random() >= a.chance or a.fn_chance and not a.fn_chance(this, store, a, target) then
						a.ts = store.tick_ts
					else
						if a.min_count and a.type == "area" and a.damage_radius then
							local targets = U.find_enemies_in_range_filter_off(this.pos, a.damage_radius, a.vis_flags, a.vis_bans)

							if not targets or #targets < a.min_count then
								goto label_78_0
							end
						end

						this.melee.last_attack = {
							target_id = target.id,
							attack = a
						}

						return a
					end
				end
			end

			::label_78_0::
		end
	end

	return nil
end

---士兵近战拦截与攻击
---@param store table game.store
---@param this table 士兵实体
---@return boolean 是否提前结束, number 状态码
---@desc 状态码：A_NO_TARGET(1) 无目标, A_IN_COOLDOWN(2) 冷却中, A_DONE(3) 完成
function SU.y_soldier_melee_block_and_attacks(store, this)
	if store.tick_ts - this.soldier.last_block_ts < 0.1 then
		return false, A_NO_TARGET
	end

	local target = SU.soldier_pick_melee_target(store, this)

	if not target then
		this.soldier.last_block_ts = store.tick_ts

		return false, A_NO_TARGET
	end

	if SU.soldier_move_to_slot_step(store, this, target) then
		return true
	end

	local attack = SU.soldier_pick_melee_attack(store, this, target)

	if not attack then
		return false, A_IN_COOLDOWN
	end

	if attack.xp_from_skill then
		SU.hero_gain_xp_from_skill(this, this.hero.skills[attack.xp_from_skill])
	end

	local attack_done

	if attack.loops then
		attack_done = SU.y_soldier_do_loopable_melee_attack(store, this, target, attack)
	elseif attack.type == "area" then
		attack_done = SU.y_soldier_do_single_area_attack(store, this, target, attack)
	else
		attack_done = SU.y_soldier_do_single_melee_attack(store, this, target, attack)
	end

	if attack_done then
		return false, A_DONE
	else
		return true
	end
end

---士兵返回集结点
---@param store table game.store
---@param this table 士兵实体
---@return boolean 是否还在移动
function SU.soldier_go_back_step(store, this)
	local dest = this.nav_rally.pos

	if not (this.teleport and this.teleport.pending) and V.veq(this.pos, dest) then
		this.motion.arrived = true

		return false
	else
		U.set_destination(this, dest)

		if U.walk_off__accel__unsnapped(this, store.tick_length) then
			return false
		else
			local an, af = U.animation_name_facing_point_simple(this, "walk", this.motion.dest)

			U.animation_start_default(this, an, af, store.tick_ts, true)

			return true
		end
	end
end

---士兵待机
---@param store table game.store
---@param this table 士兵实体
---@param force_ts number? 强制时间戳（可选）
---@return nil
function SU.soldier_idle(store, this, force_ts)
	U.animation_start(this, this.idle_flip.last_animation, nil, store.tick_ts, this.idle_flip.loop, nil, force_ts)

	if this.unit.is_stunned then
		return
	end

	if store.tick_ts - this.idle_flip.ts > 2 * store.tick_length then
		this.idle_flip.ts_counter = 0
	end

	this.idle_flip.ts = store.tick_ts
	this.idle_flip.ts_counter = this.idle_flip.ts_counter + store.tick_length

	if this.idle_flip.ts_counter > this.idle_flip.cooldown then
		this.idle_flip.ts_counter = 0

		if math.random() < this.idle_flip.chance then
			for i = 1, #this.render.sprites do
				this.render.sprites[i].flip_x = not this.render.sprites[i].flip_x
			end
		end

		if this.idle_flip.animations then
			this.idle_flip.last_animation = table.random(this.idle_flip.animations)
		end
	end
end

---士兵回血: 应保证调用时，实体拥有 regen 属性
---@param store table game.store
---@param this table 士兵实体
function SU.soldier_regen(store, this)
	-- if not this.regen then
	-- return
	-- end

	if store.tick_ts - this.regen.last_hit_ts > this.regen.last_hit_standoff_time then
		this.regen.ts_counter = this.regen.ts_counter + store.tick_length

		if this.regen.ts_counter > this.regen.cooldown then
			if this.health.hp < this.health.hp_max then
				U.heal(this, this.regen.health)

				signal.emit("health-regen", this, this.regen.health)
			end

			this.regen.ts_counter = 0
		end
	end
end

---士兵技能升级
---@param this table 士兵实体
---@param power_name string 技能名称
---@return nil
function SU.soldier_power_upgrade(this, power_name)
	local pn = power_name
	local pow = this.powers and this.powers[pn]
	if not pow then
		return
	end
	local level_inc = pow.level - (pow._last_level or 0)
	if level_inc <= 0 then
		return
	end
	pow._last_level = pow.level

	if this.health.power_name == pn and this.health.hp_inc then
		this.health.hp_max = this.health.hp_max + this.health.hp_inc * level_inc
		this.health.hp = this.health.hp_max
	end

	if this.health.armor_power_name == pn and this.health.armor_inc then
		SU.armor_inc(this, this.health.armor_inc * level_inc)
	end

	if this.health.magic_armor_power_name == pn and this.health.magic_armor_inc then
		SU.magic_armor_inc(this, this.health.magic_armor_inc * level_inc)
	end

	if this.ranged then
		for _, a in ipairs(this.ranged.attacks) do
			if a.power_name == pn then
				a.level = pow.level

				if a.disabled then
					a.disabled = nil
				end

				if a.cooldown_inc then
					a.cooldown = a.cooldown + a.cooldown_inc * level_inc
				end

				if a.range_inc then
					a.max_range = a.max_range + a.range_inc * level_inc
				end

				if a.chance_inc then
					a.chance = a.chance + a.chance_inc * level_inc
				end
			end
		end
	end

	if this.melee then
		local min_cooldown = 1e+99
		local cooldown_changed = false

		for _, a in ipairs(this.melee.attacks) do
			if a.power_name == pn then
				a.level = pow.level

				if a.disabled then
					a.disabled = nil
				end

				if a.chance_inc then
					a.chance = a.chance + a.chance_inc * level_inc
					this.melee.order = U.attack_order(this.melee.attacks)
				end

				if a.damage_inc then
					a.damage_min = a.damage_min + a.damage_inc * level_inc
					a.damage_max = a.damage_max + a.damage_inc * level_inc
				end

				if a.damage_min_inc and a.damage_max_inc then
					a.damage_min = a.damage_min + a.damage_min_inc * level_inc
					a.damage_max = a.damage_max + a.damage_max_inc * level_inc
				end

				if a.cooldown_inc then
					a.cooldown = a.cooldown + a.cooldown_inc * level_inc
					cooldown_changed = true
				end
			end

			if a.cooldown then
				min_cooldown = math.min(a.cooldown, min_cooldown)
			end
		end

		if cooldown_changed and this.melee.forced_cooldown and min_cooldown < this.melee.forced_cooldown then
			this.melee.forced_cooldown = min_cooldown
		end
	end

	if this.timed_actions then
		for _, a in ipairs(this.timed_actions.list) do
			if a.power_name == pn then
				if a.level then
					a.level = pow.level
				end

				if a.disabled then
					a.disabled = nil
				end
			end
		end
	end

	if this.timed_attacks then
		for _, a in ipairs(this.timed_attacks.list) do
			if a.power_name == pn then
				if a.level then
					a.level = pow.level
				end

				if a.disabled then
					a.disabled = nil
				end
			end
		end
	end

	if this.revive and this.revive.power_name == pn then
		this.revive.disabled = nil

		if this.revive.chance_inc then
			this.revive.chance = this.revive.chance + this.revive.chance_inc * level_inc
		end

		if this.revive.health_recover then
			this.revive.health_recover = this.revive.health_recover + this.revive.health_recover_inc * level_inc
		end
	end

	if this.dodge then
		local d = this.dodge
		if d.power_name == pn then
			if d.chance_inc then
				d.chance = d.chance + d.chance_inc * level_inc
			end
		end
		if d.counter_attack and d.counter_attack.power_name == pn then
			if d.counter_attack.damage_inc then
				d.counter_attack.damage_min = d.counter_attack.damage_min + d.counter_attack.damage_inc * level_inc
				d.counter_attack.damage_max = d.counter_attack.damage_max + d.counter_attack.damage_inc * level_inc
			end
		end
	end

	if this.pickpocket and this.pickpocket.power_name == pn then
		local pi = this.pickpocket

		if pi.chance_inc then
			pi.chance = pi.chance + pi.chance_inc * level_inc
		end
	end

	local fn = pow and pow.on_power_upgrade

	if fn then
		fn(this, power_name, pow)
	end
end

---判断敌人是否可被近战拦截
---@param store table game.store
---@param this table 敌人实体
---@param blocker table 士兵实体
---@return boolean 是否可拦截
function SU.can_melee_blocker(store, this, blocker)
	return not this.health.dead and not this.unit.is_stunned and blocker and not blocker.health.dead and table.arraycontains(this.enemy.blockers, blocker.id) and store.entities[blocker.id]
end

---判断敌人是否可远程攻击士兵
---@param store table game.store
---@param this table 敌人实体
---@param soldier table 士兵实体
---@return boolean 是否可攻击
function SU.can_range_soldier(store, this, soldier)
	for _, ar in ipairs(this.ranged.attacks) do
		if (ar.hold_advance or store.tick_ts - ar.ts > ar.cooldown) and not this.health.dead and not this.unit.is_stunned and not soldier.health.dead and store.entities[soldier.id] and band(soldier.vis.bans, ar.vis_flags) == 0 and band(soldier.vis.flags, ar.vis_bans) == 0 and U.is_inside_ellipse(soldier.pos, this.pos, ar.max_range) and (ar.min_range == 0 or not U.is_inside_ellipse(soldier.pos, this.pos, ar.min_range)) and (this.enemy.can_do_magic) then
			return true
		end
	end

	return false
end

---判断敌人是否被打断
---@param this table 敌人实体
---@return boolean 是否被打断
function SU.enemy_interrupted(this)
	return this.health.dead or this.unit.is_stunned
end

---敌人等待
---@param store table game.store
---@param this table 敌人实体
---@param time number 等待时间
---@return boolean 是否提前结束
function SU.y_enemy_wait(store, this, time)
	return U.y_wait_conditional(store, time, function(store, time)
		return SU.enemy_interrupted(this)
	end)
end

---敌人动画等待
---@param this table 敌人实体
---@return boolean 是否提前结束
function SU.y_enemy_animation_wait(this)
	while not U.animation_finished_default(this) do
		if SU.enemy_interrupted(this) then
			return true
		end

		coroutine.yield()
	end

	return false
end

---敌人水域变化处理
---@param store table game.store
---@param this table 敌人实体
---@return number 地形类型
function SU.enemy_water_change(store, this)
	local terrain_type = band(GR:cell_type(this.pos.x, this.pos.y), TERRAIN_TYPES_MASK)
	local w = this.water

	if terrain_type ~= w.last_terrain_type then
		log.paranoid("terrain changed from %s to %s", w.last_terrain_type, terrain_type)

		if w.ignore_pi == this.nav_path.pi then
			log.debug("Enemy %s ignored path %s for water change", this.id, w.ignore_pi)

			w.last_terrain_type = terrain_type

			return
		end

		if w.last_terrain_type and bor(w.last_terrain_type, terrain_type) == bor(TERRAIN_WATER, TERRAIN_LAND) then
			local fx = E:create_entity("fx_enemy_splash")

			fx.render.sprites[1].name = fx.render.sprites[1].size_names[this.unit.size]
			fx.render.sprites[1].ts = store.tick_ts
			fx.pos = V.vclone(this.pos)

			simulation:queue_insert_entity(fx)

			if this.sound_events and this.sound_events.water_splash then
				S:queue(this.sound_events.water_splash)
			end
		end

		if terrain_type == TERRAIN_WATER then
			U.flags_add(this.vis, F_WATER)

			w.bans_added = true
			U.bans_add(this.vis, this.water.vis_bans)

			U.speed_mul_self(this, this.water.speed_factor)

			if this.health_bar then
				if this.water.health_bar_offset then
					this.health_bar._orig_offset_y = this.health_bar.offset.y
					-- this.health_bar.offset = this.water.health_bar_offset
					U.change_health_bar_offset_run_time(this.health_bar, this.water.health_bar_offset.y)
				end

				if this.water.health_bar_hidden then
					this.health_bar.hidden = true
				end
			end

			if this.water.remove_modifiers then
				SU.remove_modifiers(store, this)
			end

			if this.water.hit_offset then
				this.unit._orig_hit_offset = this.unit.hit_offset
				this.unit.hit_offset = this.water.hit_offset
			end

			if this.water.mod_offset then
				this.unit._orig_mod_offset = this.unit.mod_offset
				this.unit.mod_offset = this.water.mod_offset
			end

			this.unit._orig_can_explode = this.unit.can_explode
			this.unit._orig_show_blood_pool = this.unit.show_blood_pool
			this.unit.can_explode = false
			this.unit.show_blood_pool = false

			for i = 1, #this.render.sprites do
				local s = this.render.sprites[i]

				if not string.match(s.prefix, this.water.sprite_suffix .. "$") then
					s.prefix = s.prefix .. this.water.sprite_suffix
				end

				s._orig_angles_flip_vertical = s.angles_flip_vertical
				s.angles_flip_vertical = this.water.angles_flip_vertical
			end

			if w.hide_sprites_range then
				local r = w.hide_sprites_range
				local f = r and r[1]
				local f, t = f, r and r[2]

				U.sprites_hide(this, f, t, true)
			end
		elseif w.last_terrain_type == TERRAIN_WATER and terrain_type == TERRAIN_LAND then
			U.flags_remove(this.vis, F_WATER)

			if w.bans_added then
				U.bans_remove(this.vis, this.water.vis_bans)
				w.bans_added = nil
			end

			U.speed_div_self(this, this.water.speed_factor)

			if this.water.health_bar_offset and this.health_bar._orig_offset_y then
				U.change_health_bar_offset_run_time(this.health_bar, this.health_bar._orig_offset_y)
			end

			if this.water.health_bar_hidden then
				this.health_bar.hidden = false
			end

			if this.water.hit_offset and this.unit._orig_hit_offset then
				this.unit.hit_offset = this.unit._orig_hit_offset
			end

			if this.water.mod_offset and this.unit._orig_mod_offset then
				this.unit.mod_offset = this.unit._orig_mod_offset
			end

			if this.unit._orig_can_explode then
				this.unit.can_explode = this.unit._orig_can_explode
			end

			if this.unit._orig_show_blood_pool then
				this.unit.show_blood_pool = this.unit._orig_show_blood_pool
			end

			for i = 1, #this.render.sprites do
				local s = this.render.sprites[i]

				if string.match(s.prefix, this.water.sprite_suffix .. "$") then
					s.prefix = string.gsub(s.prefix, this.water.sprite_suffix .. "$", "")
				end

				s.angles_flip_vertical = s._orig_angles_flip_vertical
			end

			if w.hide_sprites_range then
				local r = w.hide_sprites_range
				local f = r and r[1]
				local f, t = f, r and r[2]

				U.sprites_show(this, f, t, true)
			end
		end

		w.last_terrain_type = terrain_type
	end

	return terrain_type
end

---敌人悬崖变化处理
---@param store table game.store
---@param this table 敌人实体
---@return number 地形类型
function SU.enemy_cliff_change(store, this)
	local terrain_type = band(GR:cell_type(this.pos.x, this.pos.y), TERRAIN_TYPES_MASK)
	local c = this.cliff

	if terrain_type ~= c.last_terrain_type then
		if terrain_type == TERRAIN_CLIFF then
			local next_pos = P:next_entity_node(this, store.tick_length)

			if next_pos and next_pos.y < this.pos.y then
				local i, j = GR:get_coords(this.pos.x, this.pos.y)

				while j > 1 and bit.band(GR:get_cell(i, j), TERRAIN_CLIFF) ~= 0 do
					j = j - 1
				end

				c.fall_to_pos = V.v(GR:cell_pos(i, j))
			else
				c.fall_to_pos = V.v(this.pos.x, this.pos.y)
			end

			U.flags_add(this.vis, F_CLIFF)
			U.bans_add(this.vis, c.vis_bans)

			U.speed_mul_self(this, c.speed_factor)

			this.health.dead_lifetime = 3

			for i = 1, #this.render.sprites do
				local s = this.render.sprites[i]

				if c.hide_sprite_ids and table.contains(c.hide_sprite_ids, i) then
					s.hidden = true
				else
					s.z = Z_BACKGROUND_BETWEEN

					if not string.match(s.prefix, c.sprite_suffix .. "$") then
						s.prefix = s.prefix .. c.sprite_suffix
					end
				end
			end

			U.change_health_bar_z_run_time(this.health_bar, Z_BACKGROUND_BETWEEN + 1)
		elseif c.last_terrain_type == TERRAIN_CLIFF and terrain_type == TERRAIN_LAND then
			U.flags_remove(this.vis, F_CLIFF)
			U.bans_remove(this.vis, c.vis_bans)

			U.speed_div_self(this, c.speed_factor)
			this.health.dead_lifetime = 2

			for i = 1, #this.render.sprites do
				local s = this.render.sprites[i]

				if c.hide_sprite_ids and table.contains(c.hide_sprite_ids, i) then
					s.hidden = false
				else
					s.z = Z_OBJECTS

					if string.match(s.prefix, c.sprite_suffix .. "$") then
						s.prefix = string.gsub(s.prefix, c.sprite_suffix .. "$", "")
					end
				end
			end

			U.change_health_bar_z_run_time(this.health_bar, Z_OBJECTS)
		end

		c.last_terrain_type = terrain_type
	end

	return terrain_type
end

---敌人死亡
---@param store table game.store
---@param this table 敌人实体
---@return nil
function SU.y_enemy_death(store, this)
	function SU.show_blood_pool(e, terrain_type)
		if e.unit.show_blood_pool and e.unit.blood_color ~= BLOOD_NONE and band(terrain_type, TERRAIN_WATER) == 0 then
			local decal = E:create_entity("decal_blood_pool")

			decal.pos = V.vclone(e.pos)
			decal.render.sprites[1].ts = store.tick_ts
			decal.render.sprites[1].name = e.unit.blood_color
			decal.render.sprites[1].z = e.render.sprites[1].z
			decal.render.sprites[1].sort_y_offset = 1

			simulation:queue_insert_entity(decal)
		end
	end

	local can_spawn = this.death_spawns and band(this.health.last_damage_types, bor(DAMAGE_EAT, DAMAGE_NO_SPAWNS, this.death_spawns.no_spawn_damage_types or 0)) == 0

	if can_spawn and this.death_spawns.concurrent_with_death then
		SU.do_death_spawns(store, this)
		coroutine.yield()

		can_spawn = false
	end

	local terrain_type = band(GR:cell_type(this.pos.x, this.pos.y), TERRAIN_TYPES_MASK)

	if (band(this.health.last_damage_types, bor(DAMAGE_EXPLOSION, DAMAGE_INSTAKILL, DAMAGE_FX_EXPLODE, DAMAGE_SHOT, DAMAGE_RUDE)) ~= 0 and band(this.health.last_damage_types, bor(DAMAGE_FX_NOT_EXPLODE, DAMAGE_DISINTEGRATE)) == 0 and this.unit.can_explode) or (this.unit.explode_when_silenced_death and not this.enemy.can_do_magic) and this.unit.explode_fx and band(terrain_type, TERRAIN_WATER) == 0 then
		S:queue(this.sound_events.death_by_explosion)

		local fx = E:create_entity(this.unit.explode_fx)

		fx.pos = V.vclone(this.pos)
		fx.render.sprites[1].ts = store.tick_ts
		fx.render.sprites[1].name = fx.render.sprites[1].size_names[this.unit.size]

		simulation:queue_insert_entity(fx)
		SU.show_blood_pool(this, terrain_type)

		this.unit.hide_during_death = true
	elseif (band(this.health.last_damage_types, bor(DAMAGE_DISINTEGRATE)) ~= 0 or this.unit.disintegrate_when_silenced_death and not this.enemy.can_do_magic) and this.unit.can_disintegrate and this.unit.disintegrate_fx then
		local fx = E:create_entity(this.unit.disintegrate_fx)

		fx.pos.x, fx.pos.y = this.pos.x, this.pos.y
		fx.render.sprites[1].ts = store.tick_ts

		if fx.render.sprites[1].size_names then
			fx.render.sprites[1].name = fx.render.sprites[1].size_names[this.unit.size]
		end

		if band(this.vis.flags, F_FLYING) ~= 0 and this.unit.hit_offset then
			fx.render.sprites[1].offset.y = this.unit.hit_offset.y
		end

		simulation:queue_insert_entity(fx)

		this.unit.hide_during_death = true
		this.unit.show_blood_pool = false
	elseif band(this.health.last_damage_types, bor(DAMAGE_EAT)) ~= 0 then
		this.unit.hide_during_death = true
		this.unit.show_blood_pool = false
	elseif band(terrain_type, TERRAIN_CLIFF) ~= 0 and band(this.vis.flags, F_FLYING) == 0 and this.cliff then
		S:queue("WilhemScream")
		S:queue(this.sound_events.death, this.sound_events.death_args)
		U.animation_start_default(this, "fall", nil, store.tick_ts, true)
		U.set_destination(this, this.cliff.fall_to_pos)

		while not U.walk(this, store.tick_length, this.cliff.fall_accel) do
			coroutine.yield()
		end

		SU.show_blood_pool(this, terrain_type)
		U.y_animation_play(this, "death", nil, store.tick_ts, 1)
	elseif band(terrain_type, TERRAIN_WATER) ~= 0 and band(this.vis.flags, F_FLYING) == 0 then
		S:queue(this.sound_events.death_water, this.sound_events.death_water_args)
		U.y_animation_play(this, this.unit.death_animation, nil, store.tick_ts, 1)
	elseif this.unit.death_animation then
		S:queue(this.sound_events.death, this.sound_events.death_args)
		SU.show_blood_pool(this, terrain_type)
		U.animation_start_default(this, this.unit.death_animation, nil, store.tick_ts, false)

		for i = 1, #this.render.sprites do
			local s = this.render.sprites[i]
			if s.hide_during_death then
				s.hidden = true
			end
		end

		if can_spawn and this.death_spawns.delay then
			U.y_wait_unconditional(store, this.death_spawns.delay)
			SU.do_death_spawns(store, this)

			can_spawn = false
		end

		while not U.animation_finished_default(this) do
			coroutine.yield()
		end
	end

	if can_spawn then
		SU.do_death_spawns(store, this)
		coroutine.yield()

		can_spawn = false
	end

	if this.unit.hide_during_death or this.unit.hide_after_death then
		for _, s in ipairs(this.render.sprites) do
			s.hidden = true
		end
	end

	if this.ui then
		this.ui.can_click = not this.unit.hide_after_death and not this.unit.hide_during_death
		this.ui.z = -1
	end

	if this.unit.fade_time_after_death then
		SU.fade_out_entity(store, this, this.unit.fade_time_after_death)
	end
end

---敌人行走一步
---@param store table game.store
---@param this table 敌人实体
---@param animation_name string? 动画名称（可选，默认 "walk"）
---@param sprite_id number 精灵ID
---@return boolean 是否继续行走
function SU.y_enemy_walk_step(store, this, animation_name, sprite_id)
	animation_name = animation_name or "walk"

	local next, use_path

	if this.motion.forced_waypoint then
		local w = this.motion.forced_waypoint

		if V.dist(w.x, w.y, this.pos.x, this.pos.y) < 2 * this.motion.real_speed * store.tick_length then
			this.pos.x, this.pos.y = w.x, w.y
			this.motion.forced_waypoint = nil

			return false
		end
		next = w
	else
		use_path = true
		local new
		next, new = P:next_entity_node(this, store.tick_length)

		if not next then
			coroutine.yield()

			return false
		end

		if this.sound_events and new then
			S:queue(this.sound_events.new_node, this.sound_events.new_node_args)
		end
	end

	U.set_destination(this, next)

	local dx, dy = next.x, next.y
	if use_path then
		local npos = P:node_pos_ref(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)
		dx, dy = dx - npos.x, dy - npos.y
	else
		dx, dy = dx - this.pos.x, dy - this.pos.y
	end

	local an, af = U.animation_name_with_direction(this.render.sprites[sprite_id or 1], animation_name, dx, dy)

	U.animation_start(this, an, af, store.tick_ts, true, sprite_id)
	U.walk_off__accel__unsnapped(this, store.tick_length)

	coroutine.yield()

	this.motion.speed.x, this.motion.speed.y = 0, 0

	return true
end

function SU.y_enemy_walk_step_default(store, this)
	local step = this.motion.real_speed * store.tick_length
	local m = this.motion
	local pos = this.pos

	if m.forced_waypoint then
		local w = m.forced_waypoint
		local dx = w.x - pos.x
		local dy = w.y - pos.y
		if dx * dx + dy * dy < 4 * step * step then
			pos.x, pos.y = w.x, w.y
			m.forced_waypoint = nil

			return false
		end
		m.dest.x, m.dest.y = w.x, w.y
	else
		-- this is a hack of P:next_entity_node() for performance. Dont't learn it -- CrazySpottedDove
		local n = this.nav_path
		local path = P.paths[n.pi][n.spi]
		local next = path[n.ni + n.dir]

		if not next or ((next.x - pos.x) * (next.x - pos.x) + (next.y - pos.y) * (next.y - pos.y)) < 4 * step * step then
			n.ni = n.ni + n.dir

			if n.ni < 1 or n.ni > #path then
				if P.path_connections[n.pi] and n.dir > 0 then
					local newni = P.path_connections_spi_to_ni[n.pi][n.spi]

					n.pi = P.path_connections[n.pi]
					n.ni = newni + n.dir
					path = P.paths[n.pi][n.spi]
				else
					coroutine.yield()

					return false
				end
			end

			if this.sound_events then
				S:queue(this.sound_events.new_node, this.sound_events.new_node_args)
			end
			-- 只读引用
			next = path[n.ni + n.dir]
		end

		if not next then
			coroutine.yield()

			return false
		end
		m.dest.x, m.dest.y = next.x, next.y
	end

	m.arrived = false

	local dx, dy = m.dest.x - pos.x, m.dest.y - pos.y
	local an
	local af = false
	do
		local _sprite = this.render.sprites[1]
		local _angles = _sprite.angles and _sprite.angles["walk"]

		if _angles then
			local _angle_count = #_angles

			if _angle_count == 1 then
				an, af = _angles[1], dx < 0
			elseif _angle_count == 2 then
				local _coordinate_idx = dy > 0 and 1 or 2
				an = _angles[_coordinate_idx]
				af = dx < 0
				if _sprite.angles_flip_horizontal and _sprite.angles_flip_horizontal[_coordinate_idx] then
					af = not af
				end
			else
				local _angle = math.atan2(dy, dx) % 6.2831853071795862
				local _coordinate_idx = 1
				local _a1, _a2, _a3, _a4 = 45, 135, 225, 315
				if _sprite.angles_custom and _sprite.angles_custom["walk"] then
					_a1, _a2, _a3, _a4 = _sprite.angles_custom["walk"][1], _sprite.angles_custom["walk"][2], _sprite.angles_custom["walk"][3], _sprite.angles_custom["walk"][4]
				end

				local _stickiness = _sprite.angles_stickiness and _sprite.angles_stickiness["walk"]
				local _angle_deg = _angle * 57.295779513082323

				if _stickiness then
					local _skew_factor = _sprite._last_skew_factor
					if _skew_factor then
						local _skew = _stickiness * _skew_factor
						_a1, _a3 = _a1 - _skew, _a3 - _skew
						_a2, _a4 = _a2 + _skew, _a4 + _skew
					end
					if _a1 <= _angle_deg and _angle_deg < _a2 then
						_coordinate_idx = 2
						_sprite._last_skew_factor = 1
					elseif _a3 <= _angle_deg and _angle_deg < _a4 then
						_coordinate_idx = 3
						_sprite._last_skew_factor = 1
					else
						_sprite._last_skew_factor = -1
						if dx < 0 then
							af = true
						end
					end
				else
					if _a1 <= _angle_deg and _angle_deg < _a2 then
						_coordinate_idx = 2
					elseif _a3 <= _angle_deg and _angle_deg < _a4 then
						_coordinate_idx = 3
					elseif dx < 0 then
						af = true
					end
				end

				if _sprite.angles_flip_vertical and _sprite.angles_flip_vertical["walk"] then
					af = dx < 0
				end

				an = _angles[_coordinate_idx]
			end
		else
			an, af = "walk", dx < 0
		end
	end

	-- U.animation_start_default(this, an, af, store.tick_ts, true)
	for i = 1, #this.render.sprites do
		local a = this.render.sprites[i]

		if not a.ignore_start then
			a.flip_x = af

			if a.animated then
				a.loop = true

				a.name = an
			end
		end
	end

	if dx * dx + dy * dy <= step * step and not (this.teleport and this.teleport.pending) then
		pos.x, pos.y = m.dest.x, m.dest.y
		m.speed.x, m.speed.y = 0, 0
		m.arrived = true
	else
		local v_angle = math.atan2(dy, dx)
		if this.heading then
			this.heading.angle = v_angle
		end
		local sx, sy = step * math.cos(v_angle), step * math.sin(v_angle)
		pos.x, pos.y = pos.x + sx, pos.y + sy
		m.speed.x, m.speed.y = sx / store.tick_length, sy / store.tick_length
	end

	coroutine.yield()

	m.speed.x, m.speed.y = 0, 0

	return true
end

---敌人行走直到被拦截
---@param store table game.store
---@param this table 敌人实体
---@param ignore_soldiers boolean 是否忽略士兵
---@param func function? 额外判断函数（可选）
---@return boolean 是否继续, table 拦截者, table 远程目标
---@desc 无视士兵、被拦截、且没有远程目标时，敌人首先尝试远程索敌。若远程攻击是 hold_advance 的，敌人站桩攻击，停下返回 true, nil, ranged。接着，若不无视士兵，且 blockers 不为空，清除其中已经被删除的 blocker。若没有远程攻击与 blocker，敌人继续行走。否则敌人呆在原地不动。
function SU.y_enemy_walk_until_blocked(store, this, ignore_soldiers, func)
	local ranged, blocker
	local terrain_type = band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, TERRAIN_LAND))

	while ignore_soldiers or not blocker and not ranged do
		if this.unit.is_stunned then
			return false
		end

		if func and func(store, this) then
			return false, nil, nil
		end

		if this.health.dead then
			return false
		end

		local node_valid = P:is_node_valid(this.nav_path.pi, this.nav_path.ni)

		if node_valid and not ignore_soldiers and this.ranged then
			if store.tick_ts - this.ranged.last_range_ts > 0.1 and this.enemy.can_do_magic then
				for _, a in ipairs(this.ranged.attacks) do
					if not a.disabled and (a.hold_advance or store.tick_ts - a.ts > a.cooldown) then
						ranged = U.find_nearest_soldier(store.soldiers, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

						if ranged ~= nil then
							break
						end
					end
				end
				if not ranged then
					this.ranged.last_range_ts = store.tick_ts
				end
			end
		end

		if node_valid and not ignore_soldiers and #this.enemy.blockers > 0 then
			U.cleanup_blockers(store, this)

			blocker = store.entities[this.enemy.blockers[1]]
		end

		if ignore_soldiers or not blocker and not ranged then
			SU.y_enemy_walk_step_default(store, this)
		else
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		end

		if terrain_type ~= band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, TERRAIN_LAND)) then
			return false, nil, nil
		end
	end

	return true, blocker, ranged
end

function SU.y_enemy_walk_until_blocked_off__ignore_soldiers__func(store, this)
	local ranged, blocker
	local terrain_type = band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, TERRAIN_LAND))

	while not blocker and not ranged do
		if this.unit.is_stunned then
			return false
		end

		if this.health.dead then
			return false
		end

		if P:is_node_valid(this.nav_path.pi, this.nav_path.ni) then
			if this.ranged then
				if store.tick_ts - this.ranged.last_range_ts > 0.1 and this.enemy.can_do_magic then
					for i = 1, #this.ranged.attacks do
						local a = this.ranged.attacks[i]
						if not a.disabled and (a.hold_advance or store.tick_ts - a.ts > a.cooldown) then
							ranged = U.find_nearest_soldier(store.soldiers, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

							if ranged then
								break
							else
								a.ts = a.ts + 0.1
							end
						end
					end
					if not ranged then
						this.ranged.last_range_ts = store.tick_ts
					end
				end
			end
			if #this.enemy.blockers > 0 then
				U.cleanup_blockers(store, this)

				blocker = store.entities[this.enemy.blockers[1]]
			end
		end

		if not blocker and not ranged then
			SU.y_enemy_walk_step_default(store, this)
		else
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		end

		if terrain_type ~= band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, TERRAIN_LAND)) then
			return false, nil, nil
		end
	end

	return true, blocker, ranged
end

function SU.y_enemy_walk_until_blocked_off__ignore_soldiers__func__ranged(store, this)
	local blocker
	local terrain_type = band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, TERRAIN_LAND))

	while not blocker do
		if this.unit.is_stunned then
			return false, nil
		end

		if this.health.dead then
			return false, nil
		end

		if #this.enemy.blockers > 0 and P:is_node_valid(this.nav_path.pi, this.nav_path.ni, NF_ALL) then
			U.cleanup_blockers(store, this)

			blocker = store.entities[this.enemy.blockers[1]]
		end

		if not blocker then
			SU.y_enemy_walk_step_default(store, this)
		else
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		end

		if terrain_type ~= band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, TERRAIN_LAND)) then
			return false, nil
		end
	end

	return true, blocker
end

function SU.y_enemy_walk_until_blocked_on__ranged_off__ignore_soldiers__func(store, this)
	local ranged, blocker
	local terrain_type = band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, TERRAIN_LAND))

	while not blocker and not ranged do
		if this.unit.is_stunned then
			return false
		end

		if this.health.dead then
			return false
		end

		if P:is_node_valid(this.nav_path.pi, this.nav_path.ni) then
			if store.tick_ts - this.ranged.last_range_ts > 0.1 and this.enemy.can_do_magic then
				for i = 1, #this.ranged.attacks do
					local a = this.ranged.attacks[i]
					if not a.disabled and (a.hold_advance or store.tick_ts - a.ts > a.cooldown) then
						ranged = U.find_nearest_soldier(store.soldiers, this.pos, a.min_range, a.max_range, a.vis_flags, a.vis_bans)

						if ranged then
							break
						else
							a.ts = a.ts + 0.1
						end
					end
				end
				if not ranged then
					this.ranged.last_range_ts = store.tick_ts
				end
			end

			if #this.enemy.blockers > 0 then
				U.cleanup_blockers(store, this)

				blocker = store.entities[this.enemy.blockers[1]]
			end
		end

		if not blocker and not ranged then
			SU.y_enemy_walk_step_default(store, this)
		else
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		end

		if terrain_type ~= band(GR:cell_type(this.pos.x, this.pos.y), bor(TERRAIN_WATER, TERRAIN_LAND)) then
			return false, nil, nil
		end
	end

	return true, blocker, ranged
end

---士兵等待拦截者
---@param store table game.store
---@param this table 士兵实体
---@param blocker table 拦截者
---@return boolean 是否等待成功
function SU.y_wait_for_blocker(store, this, blocker)
	local pos = blocker.motion.arrived and blocker.pos or blocker.motion.dest
	local an, af = U.animation_name_facing_point(this, "idle", pos)

	U.animation_start_default(this, an, af, store.tick_ts, true)

	-- 停下来等，所以 motion 标记为 arrived
	this.motion.arrived = true
	while not blocker.motion.arrived do
		coroutine.yield()

		if this.health.dead or this.unit.is_stunned or not table.arraycontains(this.enemy.blockers, blocker.id) or blocker.health.dead or not store.entities[blocker.id] then
			return false
		end

		if blocker.unit.is_stunned then
			blocker.soldier.target_id = nil

			U.dec_blocker(store, this, blocker.id)

			return false
		end
	end

	return true
end

---敌人远程攻击
---@param store table game.store
---@param this table 敌人实体
---@param target table 士兵实体
---@param attack table 攻击
---@return boolean 是否攻击完成
function SU.y_enemy_do_ranged_attack(store, this, target, attack)
	local an, af, ai = U.animation_name_facing_point(this, attack.animation, target.pos)

	U.animation_start_default(this, an, af, store.tick_ts, false)

	while store.tick_ts - attack.ts < attack.shoot_time do
		if this.health.dead or this.unit.is_stunned and not attack.ignore_stun then
			return false
		end

		coroutine.yield()
	end

	local targets
	local target_num = 1

	if attack.multi_num then
		targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, attack.max_range, attack.vis_flags, attack.vis_bans)

		if targets and #targets < attack.multi_num then
			target_num = #targets
		end
	else
		targets = {target}
	end

	if targets then
		for index, target in ipairs(targets) do
			if index > target_num then
				break
			end

			if band(target.vis.bans, attack.vis_flags) == 0 and band(target.vis.flags, attack.vis_bans) == 0 then
				local bullet = E:create_entity(attack.bullet)

				bullet.pos = V.vclone(this.pos)

				if attack.bullet_start_offset then
					local offset = attack.bullet_start_offset[ai]

					bullet.pos.x, bullet.pos.y = bullet.pos.x + (af and -1 or 1) * offset.x, bullet.pos.y + offset.y
				end

				bullet.bullet.from = V.vclone(bullet.pos)
				bullet.bullet.to = V.vclone(target.pos)

				if not attack.ignore_hit_offset then
					bullet.bullet.to.x = bullet.bullet.to.x + target.unit.hit_offset.x
					bullet.bullet.to.y = bullet.bullet.to.y + target.unit.hit_offset.y
				end

				bullet.bullet.target_id = target.id
				bullet.bullet.source_id = this.id
				bullet.bullet.damage_factor = this.unit.damage_factor

				if attack.damage_factor then
					bullet.bullet.damage_factor = bullet.bullet.damage_factor * attack.damage_factor
				end

				simulation:queue_insert_entity(bullet)
			end
		end
	end

	while not attack.resume_after_shot and not U.animation_finished_default(this) do
		if this.health.dead or this.unit.is_stunned and not attack.ignore_stun then
			return false
		end

		coroutine.yield()
	end

	U.animation_start_default(this, "idle", nil, store.tick_ts, true)

	return true
end

---敌人循环远程攻击
---@param store table game.store
---@param this table 敌人实体
---@param target table 士兵实体
---@param attack table 攻击
---@return boolean 是否攻击完成
function SU.y_enemy_do_loopable_ranged_attack(store, this, target, attack)
	local attack_done = false
	local b

	S:queue(attack.sound)

	local an, af, ai = U.animation_name_facing_point(this, attack.animations[1], target.pos)

	U.y_animation_play(this, an, af, store.tick_ts, 1)

	for i = 1, attack.loops do
		an, af, ai = U.animation_name_facing_point(this, attack.animations[2], target.pos)

		U.animation_start_default(this, an, af, store.tick_ts, false)

		local shoot_times = attack.shoot_times or {attack.shoot_time}

		for si, st in ipairs(shoot_times) do
			while st > store.tick_ts - this.render.sprites[1].ts do
				if this.unit.is_stunned and not attack.ignore_stun then
					goto label_99_0
				end

				if this.health.dead then
					goto label_99_1
				end

				coroutine.yield()
			end

			b = E:create_entity(attack.bullet)
			b.pos = V.vclone(this.pos)

			if attack.bullet_start_offset then
				local offset = attack.bullet_start_offset[ai]

				b.pos.x, b.pos.y = b.pos.x + (af and -1 or 1) * offset.x, b.pos.y + offset.y
			end

			b.bullet.from = V.vclone(b.pos)
			b.bullet.to = V.v(target.pos.x + target.unit.hit_offset.x, target.pos.y + target.unit.hit_offset.y)
			b.bullet.target_id = target.id
			b.bullet.source_id = this.id

			if attack.damage_factor then
				b.bullet.damage_factor = b.bullet.damage_factor * attack.damage_factor
			end

			simulation:queue_insert_entity(b)

			attack_done = true
		end

		while not U.animation_finished_default(this) do
			if this.unit.is_stunned and not attack.ignore_stun then
				goto label_99_0
			end

			if this.health.dead then
				goto label_99_1
			end

			coroutine.yield()
		end
	end

	::label_99_0::

	an, af, ai = U.animation_name_facing_point(this, attack.animations[3], target.pos)

	U.animation_start_default(this, an, af, store.tick_ts, false)

	while not U.animation_finished_default(this) do
		if this.health.dead then
			break
		end

		coroutine.yield()
	end

	::label_99_1::

	return attack_done
end

---敌人远程攻击
---@param store table game.store
---@param this table 敌人实体
---@param target table 士兵实体
---@return boolean 是否攻击完成
function SU.y_enemy_range_attacks(store, this, target)
	for _, i in ipairs(this.ranged.order) do
		local ar = this.ranged.attacks[i]
		local cooldown = ar.cooldown

		if this.ranged.cooldown and ar.shared_cooldown then
			cooldown = this.ranged.cooldown
		end

		cooldown = cooldown * this.unit.cooldown_factor

		if not ar.disabled and cooldown <= store.tick_ts - ar.ts and band(ar.vis_flags, target.vis.bans) == 0 and band(ar.vis_bans, target.vis.flags) == 0 and (not ar.sync_animation or this.render.sprites[1].sync_flag) then
			ar.ts = store.tick_ts

			if math.random() >= ar.chance then
			-- block empty
			else
				for _, aa in ipairs(this.ranged.attacks) do
					if aa ~= ar and aa.shared_cooldown then
						aa.ts = ar.ts
					end
				end

				local attack_done

				if ar.loops then
					attack_done = SU.y_enemy_do_loopable_ranged_attack(store, this, target, ar)
				else
					attack_done = SU.y_enemy_do_ranged_attack(store, this, target, ar)
				end

				return attack_done
			end
		end
	end

	return true
end

---敌人近战攻击
---@param store table game.store
---@param this table 敌人实体
---@param target table 士兵实体
---@return boolean 是否攻击完成
function SU.y_enemy_melee_attacks(store, this, target)
	for _, i in ipairs(this.melee.order) do
		local ma = this.melee.attacks[i]
		local cooldown = ma.cooldown

		if ma.shared_cooldown then
			cooldown = this.melee.cooldown
		end

		cooldown = cooldown * this.unit.cooldown_factor

		if not ma.disabled and cooldown <= store.tick_ts - ma.ts and band(ma.vis_flags, target.vis.bans) == 0 and band(ma.vis_bans, target.vis.flags) == 0 and (not ma.fn_can or ma.fn_can(this, store, ma, target)) then
			ma.ts = store.tick_ts

			if math.random() >= ma.chance then
			-- block empty
			else
				for _, aa in ipairs(this.melee.attacks) do
					if aa ~= ma and aa.shared_cooldown then
						aa.ts = ma.ts
					end
				end

				ma.ts = store.tick_ts

				-- 处理敌人的循环近战攻击
				if ma.loops then
					return SU.y_enemy_do_loopable_melee_attack(store, this, target, ma)
				end

				S:queue(ma.sound, ma.sound_args)

				local an, af = U.animation_name_facing_point(this, ma.animation, target.pos)

				for i = 1, #this.render.sprites do
					if this.render.sprites[i].animated then
						U.animation_start(this, an, af, store.tick_ts, false, i)
					end
				end

				local hit_pos = V.vclone(this.pos)

				if ma.hit_offset then
					hit_pos.x = hit_pos.x + (af and -1 or 1) * ma.hit_offset.x
					hit_pos.y = hit_pos.y + ma.hit_offset.y
				end

				local hit_times = ma.hit_times and ma.hit_times or {ma.hit_time}

				for i = 1, #hit_times do
					local hit_time = hit_times[i]
					local dodged = false

					if ma.dodge_time and target.dodge then
						local dodge_time = ma.dodge_time

						if target.dodge and target.dodge.time_before_hit then
							dodge_time = hit_time - target.dodge.time_before_hit
						end

						while dodge_time > store.tick_ts - ma.ts do
							if this.health.dead or this.unit.is_stunned and not ma.ignore_stun or this.dodge and this.dodge.active and not this.dodge.silent then
								return false
							end

							coroutine.yield()
						end

						dodged = SU.unit_dodges(store, target, false, ma, this)
					end

					while hit_time > store.tick_ts - ma.ts do
						if this.health.dead or this.unit.is_stunned and not ma.ignore_stun or this.dodge and this.dodge.active and not this.dodge.silent then
							return false
						end

						coroutine.yield()
					end

					S:queue(ma.sound_hit, ma.sound_hit_args)

					if ma.type == "melee" and not dodged and table.arraycontains(this.enemy.blockers, target.id) then
						if ma.damage_min then
							local d = E.assign_damage(ma.damage_type, this.unit.damage_factor * math.random(ma.damage_min, ma.damage_max), this.id, target.id)
							d.track_kills = this.track_kills ~= nil
							d.track_damage = ma.track_damage
							d.pop = ma.pop
							d.pop_chance = ma.pop_chance
							d.pop_conds = ma.pop_conds

							if ma.side_effect then
								ma.side_effect(this, store, d, target)
							end

							queue_damage(store, d)
						end

						if ma.mod then
							local mod = E:create_entity(ma.mod)

							mod.modifier.target_id = target.id
							mod.modifier.source_id = this.id
							mod.modifier.damage_factor = this.unit.damage_factor

							simulation:queue_insert_entity(mod)
						end
					elseif ma.type == "area" then
						local targets = table.filter(store.soldiers, function(_, e)
							return not e.health.dead and band(e.vis.flags, ma.vis_bans) == 0 and band(e.vis.bans, ma.vis_flags) == 0 and U.is_inside_ellipse(e.pos, hit_pos, ma.damage_radius) and (not ma.fn_filter or ma.fn_filter(this, store, ma, e))
						end)
						local first_damage
						local max_count = ma.count and math.min(#targets, ma.count) or #targets

						for i = 1, max_count do
							local e = targets[i]
							local d = E.assign_damage(ma.damage_type, this.unit.damage_factor * math.random(ma.damage_min, ma.damage_max), this.id, e.id)
							d.pop = ma.pop
							d.pop_chance = ma.pop_chance
							d.pop_conds = ma.pop_conds

							if e == target then
								if dodged then
									goto next_target
								end
								first_damage = d
							end

							queue_damage(store, d)

							if ma.mod then
								local mod = E:create_entity(ma.mod)

								mod.modifier.target_id = e.id
								mod.modifier.source_id = this.id
								mod.modifier.damage_factor = this.unit.damage_factor

								simulation:queue_insert_entity(mod)
							end

							::next_target::
						end

						if ma.side_effect and first_damage then
							ma.side_effect(this, store, first_damage, target)
						end
					end

					if ma.hit_fx and (not ma.hit_fx_once or i == 1) then
						local fx = E:create_entity(ma.hit_fx)

						fx.pos = V.vclone(hit_pos)

						if ma.hit_fx_offset then
							fx.pos.x = fx.pos.x + (af and -1 or 1) * ma.hit_fx_offset.x
							fx.pos.y = fx.pos.y + ma.hit_fx_offset.y
						end

						if ma.hit_fx_flip then
							fx.render.sprites[1].flip_x = af
						end

						fx.render.sprites[1].ts = store.tick_ts

						simulation:queue_insert_entity(fx)
					end

					if ma.hit_decal then
						local fx = E:create_entity(ma.hit_decal)

						fx.pos = V.vclone(hit_pos)
						fx.render.sprites[1].ts = store.tick_ts

						simulation:queue_insert_entity(fx)
					end
				end

				while not U.animation_finished_default(this) do
					if this.health.dead or ma.ignore_stun and this.unit.is_stunned or this.dodge and this.dodge.active and not this.dodge.silent then
						return false
					end

					coroutine.yield()
				end

				U.animation_start_default(this, "idle", nil, store.tick_ts, true)

				return true
			end
		end
	end

	return true
end

---敌人循环近战攻击
---@param store table game.store
---@param this table 敌人实体
---@param target table 士兵实体
---@param attack table 攻击
---@return boolean 是否攻击完成
function SU.y_enemy_do_loopable_melee_attack(store, this, target, attack)
	local attack_done = false
	local start_ts = store.tick_ts
	local an, af

	S:queue(attack.sound, attack.sound_args)

	if attack.animations[1] then
		an, af = U.animation_name_facing_point(this, attack.animations[1], target.pos)

		U.y_animation_play(this, an, af, store.tick_ts, 1)
	end

	for i = 1, attack.loops do
		local loop_ts = store.tick_ts

		S:queue(attack.sound_loop, attack.sound_loop_args)

		an, af = U.animation_name_facing_point(this, attack.animations[2], target.pos)

		U.animation_start_default(this, an, af, store.tick_ts, false)

		local hit_times = attack.hit_times or {attack.hit_time}

		for _, ht in ipairs(hit_times) do
			while ht > store.tick_ts - loop_ts do
				if this.unit.is_stunned then
					goto label_115_0
				end

				if this.health.dead then
					goto label_115_1
				end

				coroutine.yield()
			end

			S:queue(attack.sound_hit, attack.sound_hit_args)

			attack.ts = start_ts

			if attack.shared_cooldown then
				for _, aa in ipairs(this.melee.attacks) do
					if aa ~= attack and aa.shared_cooldown then
						aa.ts = attack.ts
					end
				end
			end

			local hit_pos = V.vclone(this.pos)

			if attack.hit_offset then
				hit_pos.x = hit_pos.x + (af and -1 or 1) * attack.hit_offset.x
				hit_pos.y = hit_pos.y + attack.hit_offset.y
			end

			if attack.type == "area" then
				local targets = table.filter(store.soldiers, function(_, e)
					return not e.health.dead and band(e.vis.flags, attack.vis_bans) == 0 and band(e.vis.bans, attack.vis_flags) == 0 and U.is_inside_ellipse(e.pos, hit_pos, attack.damage_radius) and (not attack.fn_filter or attack.fn_filter(this, store, attack, e))
				end)
				local max_count = attack.count and math.min(#targets, attack.count) or #targets

				for j = 1, max_count do
					local e = targets[j]
					local d = E.assign_damage(attack.damage_type, this.unit.damage_factor * math.random(attack.damage_min, attack.damage_max), this.id, e.id)
					d.track_kills = this.track_kills ~= nil
					d.track_damage = attack.track_damage
					d.pop = attack.pop
					d.pop_chance = attack.pop_chance
					d.pop_conds = attack.pop_conds

					queue_damage(store, d)

					if attack.hit_fx_area_target then
						local fx = E:create_entity(attack.hit_fx_area_target)

						fx.pos = V.vclone(e.pos)

						for k = 1, #fx.render.sprites do
							fx.render.sprites[k].ts = store.tick_ts
						end

						simulation:queue_insert_entity(fx)
					end

					if attack.mod then
						local mod = E:create_entity(attack.mod)

						mod.modifier.target_id = e.id
						mod.modifier.source_id = this.id
						mod.modifier.damage_factor = this.unit.damage_factor

						simulation:queue_insert_entity(mod)
					end
				end
			elseif table.arraycontains(this.enemy.blockers, target.id) and attack.damage_min then
				local d = E.assign_damage(attack.damage_type, this.unit.damage_factor * math.random(attack.damage_min, attack.damage_max), this.id, target.id)
				d.track_kills = this.track_kills ~= nil
				d.track_damage = attack.track_damage
				d.pop = attack.pop
				d.pop_chance = attack.pop_chance
				d.pop_conds = attack.pop_conds

				queue_damage(store, d)

				if attack.mod then
					local mod = E:create_entity(attack.mod)

					mod.modifier.target_id = target.id
					mod.modifier.source_id = this.id
					mod.modifier.damage_factor = this.unit.damage_factor

					simulation:queue_insert_entity(mod)
				end
			end

			attack_done = true
		end

		while not U.animation_finished_default(this) do
			if this.unit.is_stunned then
				goto label_115_0
			end

			if this.health.dead then
				goto label_115_1
			end

			coroutine.yield()
		end
	end

	::label_115_0::

	S:queue(attack.sound_end)

	if attack.animations[3] then
		an, af = U.animation_name_facing_point(this, attack.animations[3], target.pos)

		U.animation_start_default(this, an, af, store.tick_ts, false)

		while not U.animation_finished_default(this) do
			if this.health.dead then
				break
			end

			coroutine.yield()
		end
	end

	::label_115_1::

	S:stop(attack.sound)

	return attack_done
end

---敌人眩晕
---@param store table game.store
---@param this table 敌人实体
---@return nil
function SU.y_enemy_stun(store, this)
	local flip_x = this.motion and this.motion.dest.x < this.pos.x or nil

	U.animation_start_default(this, "idle", flip_x, store.tick_ts, true)
	coroutine.yield()
end

---敌人混合行走、近战、远程攻击
---@param store table game.store
---@param this table 敌人实体
---@param ignore_soldiers boolean 是否忽略士兵
---@param walk_break_fn function? 行走中断函数（可选）
---@param melee_break_fn function? 近战中断函数（可选）
---@param ranged_break_fn function? 远程中断函数（可选）
---@return boolean 是否继续
function SU.y_enemy_mixed_walk_melee_ranged(store, this, ignore_soldiers, walk_break_fn, melee_break_fn, ranged_break_fn)
	ranged_break_fn = ranged_break_fn or melee_break_fn

	local cont, blocker, ranged = SU.y_enemy_walk_until_blocked(store, this, ignore_soldiers, walk_break_fn)

	if not cont then
		return false
	end

	if blocker then
		if not SU.y_wait_for_blocker(store, this, blocker) then
			return false
		end

		while SU.can_melee_blocker(store, this, blocker) and (not melee_break_fn or not melee_break_fn(store, this)) do
			if not SU.y_enemy_melee_attacks(store, this, blocker) then
				return false
			end

			coroutine.yield()
		end
	elseif ranged then
		while SU.can_range_soldier(store, this, ranged) and #this.enemy.blockers == 0 and (not ranged_break_fn or not ranged_break_fn(store, this)) do
			if not SU.y_enemy_range_attacks(store, this, ranged) then
				return false
			end

			coroutine.yield()
		end
	end

	return true
end

---显示嘲讽文本集合
---@param store table game.store
---@param taunts table 嘲讽配置表
---@param set_name string 嘲讽集合名称
---@param index number? 嘲讽索引（可选，默认随机）
---@param pos table? 显示位置（可选）
---@param duration number? 持续时间（可选）
---@param wait boolean? 是否等待显示完成（可选）
---@param decal string? 使用的贴图名称（可选）
---@return table 创建的嘲讽实体
function SU.y_show_taunt_set(store, taunts, set_name, index, pos, duration, wait, decal)
	if not taunts or not taunts.sets or set_name == nil then
		return nil
	end

	local set = taunts.sets[set_name]

	if not set or not set.format then
		return nil
	end

	if index == false then
		index = nil
	end

	index = index or (set.idxs and table.random(set.idxs)) or (set.end_idx ~= nil and math.random(set.start_idx or 1, set.end_idx))

	if index == nil then
		return nil
	end

	duration = duration or taunts.duration

	if kr5_tb.uses_balloons(store) then
		local taunt_id = string.format(set.format, index)
		local bd = kr5_tb.get_def(taunt_id)

		if bd and kr5_tb.is_gui_balloon(bd) then
			signal.emit("show-balloon_tutorial", taunt_id, false)

			if wait then
				local wait_duration = duration or kr5_tb.taunt_duration(bd.time) or taunts.duration

				U.y_wait_unconditional(store, wait_duration)
			end

			return nil
		end
	end

	pos = pos or set.pos or taunts.pos

	if not pos then
		return nil
	end

	local offset = set.offset or taunts.offset or V.v(0, 0)
	local t = E:create_entity(decal or set.decal_name or taunts.decal_name)

	if not t or not t.texts or not t.texts.list or not t.texts.list[1] then
		return nil
	end

	t.texts.list[1].text = _(string.format(set.format, index))
	t.pos.x, t.pos.y = pos.x + offset.x, pos.y + offset.y
	t.tween.ts = store.tick_ts
	t.duration = duration
	t.start_ts = store.tick_ts

	simulation:queue_insert_entity(t)

	if wait then
		U.y_wait_unconditional(store, duration)
	end

	return t
end

---生成刷怪器单位
---@param store table game.store
---@param this table 当前刷怪器实体
---@return boolean 是否被中断
---@return table 生成的单位列表
function SU.y_spawner_spawn(store, this)
	local sp = this.spawner

	sp._last_subpath = sp._last_subpath or math.random(1, 3)

	local spawns = {}

	for i = 1, sp.count do
		if sp.interrupt then
			return true, spawns
		end

		local spawn = E:create_entity(sp.entity)

		spawn.nav_path.pi = sp.pi

		if sp.random_subpath then
			spawn.nav_path.spi = sp.allowed_subpaths[math.random(1, #sp.allowed_subpaths)]
		else
			sp._last_subpath = km.zmod(sp._last_subpath + 1, #sp.allowed_subpaths)
			spawn.nav_path.spi = sp.allowed_subpaths[sp._last_subpath]
		end

		if sp.forced_waypoint_offset then
			spawn.motion.forced_waypoint = V.v(this.pos.x + sp.forced_waypoint_offset.x, this.pos.y + sp.forced_waypoint_offset.y)
		elseif sp.forced_waypoint then
			spawn.motion.forced_waypoint = V.v(sp.forced_waypoint.x, sp.forced_waypoint.y)
		end

		if spawn.motion.forced_waypoint then
			local fw = spawn.motion.forced_waypoint
			local pis = P:get_connected_paths(sp.pi)
			local nodes = P:nearest_nodes(fw.x, fw.y, pis, {spawn.nav_path.spi}, true)

			if #nodes < 1 then
				log.error("(%s) could not find point to spawn near %s,%s", this.id, fw.x, fw.y)
			else
				spawn.nav_path.pi = nodes[1][1]
				spawn.nav_path.ni = nodes[1][3] + sp.node_offset
			end
		else
			spawn.nav_path.ni = sp.ni + sp.node_offset
			spawn.motion.forced_waypoint = P:node_pos(spawn.nav_path.pi, spawn.nav_path.spi, spawn.nav_path.ni)
		end

		spawn.pos.x, spawn.pos.y = this.pos.x + sp.pos_offset.x, this.pos.y + sp.pos_offset.y
		spawn.render.sprites[1].name = sp.initial_spawn_animation
		spawn.unit.spawner_id = this.id

		if sp.patch_props then
			spawn = table.deepmerge(spawn, sp.patch_props)
		end

		simulation:queue_insert_entity(spawn)
		table.insert(spawns, spawn)

		local spawn_ts = store.tick_ts

		while store.tick_ts - spawn_ts < sp.cycle_time do
			if sp.interrupt then
				return true, spawns
			end

			coroutine.yield()
		end
	end

	return false, spawns
end

local function add_range_buff_value(holder, key, factor)
	local base_key = "_" .. key .. "_buff_base"
	local base = holder[base_key]

	if not base then
		base = holder[key]
		holder[base_key] = base
	end

	holder[key] = holder[key] + base * (factor - 1)
end

local function remove_range_buff_value(holder, key, factor)
	local base_key = "_" .. key .. "_buff_base"
	local base = holder[base_key] or holder[key]

	holder[base_key] = base
	holder[key] = holder[key] - base * (factor - 1)
end

---增加塔攻击范围（加算）
---@param target table 塔实体
---@param range_factor number 范围系数，1 表示 +0%
---@param allow_barrack boolean 是否允许兵营范围加成
---@param rally_range_factor number 兵营集结范围系数，默认与 range_factor 相同
function SU.insert_tower_range_buff(target, range_factor, allow_barrack, rally_range_factor)
	if not target then
		return
	end

	if target.attacks then
		add_range_buff_value(target.attacks, "range", range_factor)
	end

	if target.template_name == "tower_mech" or target.template_name == "tower_wicked_sisters" then
		for _, s in ipairs(target.barrack.soldiers) do
			add_range_buff_value(s.attacks.list[1], "max_range", range_factor)
			add_range_buff_value(s.attacks.list[2], "max_range", range_factor)
		end
	end

	if allow_barrack and target.barrack then
		add_range_buff_value(target.barrack, "rally_range", rally_range_factor or range_factor)
	end
end

local fps_based_keys = table.to_map({"hit_time", "cast_time", "shoot_time", "dodge_time", "cycle_time", "shoot_times", "hit_times"})

function SU.scale_fps_based_keys(tbl, factor, visited)
	visited = visited or {}

	if visited[tbl] then
		return
	end

	visited[tbl] = true

	for k, v in pairs(tbl) do
		-- 跳过 _origin_xxx 字段，避免递归
		if fps_based_keys[k] then
			local _origin_key = "_sfb_origin_" .. k

			if not tbl[_origin_key] then
				tbl[_origin_key] = table.deepclone(v)
			end
			if type(v) == "number" then
				tbl[k] = tbl[_origin_key] * factor
			else
				for i = 1, #v do
					v[i] = tbl[_origin_key][i] * factor
				end
			end
		elseif type(v) == "table" then
			SU.scale_fps_based_keys(v, factor, visited)
		end
	end
end

---改变实体动画帧率
---@param ts number 当前时间
---@param entity table 实体
---@param factor number 帧率缩放系数，factor > 1 表示加快动画，factor < 1 表示减慢动画
function SU.change_fps(ts, entity, factor)
	if entity.render then
		for _, s in ipairs(entity.render.sprites) do
			if not s._origin_fps then
				if not s.fps then
					s._origin_fps = FPS
				else
					s._origin_fps = s.fps
				end
			end

			local new_fps = s._origin_fps * factor
			local t = ts + s.time_offset

			s.ts = t - (t - s.ts) * (s.fps or s._origin_fps) / new_fps
			s.fps = new_fps
		end

		SU.scale_fps_based_keys(entity, 1 / factor)
	end
end

---增加塔冷却缩放（乘算）
---@param ts number 当前时间
---@param target table 塔实体
---@param cooldown_factor number 冷却系数，小于 1 表示冷却加快
function SU.insert_tower_cooldown_buff(ts, target, cooldown_factor)
	if not target then
		return
	end

	local divider_inc = 1 - cooldown_factor

	target.tower.cooldown_factor_divider = target.tower.cooldown_factor_divider + divider_inc
	target.tower.cooldown_factor = 1.0 / target.tower.cooldown_factor_divider

	SU.change_fps(ts, target, target.tower.cooldown_factor_divider)

	if target.barrack then
		for _, s in pairs(target.barrack.soldiers) do
			if s.unit then
				s.unit.cooldown_factor_divider = s.unit.cooldown_factor_divider + divider_inc
				s.unit.cooldown_factor = 1.0 / s.unit.cooldown_factor_divider

				SU.change_fps(ts, s, s.unit.cooldown_factor_divider)
			else
				-- 跟随防御塔
				SU.change_fps(ts, s, target.tower.cooldown_factor_divider)
			end
		end
	end
end

function SU.insert_unit_cooldown_buff(ts, target, cooldown_factor)
	if not target then
		return
	end

	if target.unit then
		target.unit.cooldown_factor_divider = target.unit.cooldown_factor_divider + (1 - cooldown_factor)
		target.unit.cooldown_factor = 1.0 / target.unit.cooldown_factor_divider

		SU.change_fps(ts, target, target.unit.cooldown_factor_divider)
	end
end

function SU.soldier_inherit_tower_buff_factor(soldier, tower, ts)
	SU.insert_unit_damage_factor_by_factor(soldier, tower.tower.damage_factor)
	SU.insert_unit_cooldown_buff(ts, soldier, tower.tower.cooldown_factor)
end

---移除塔攻击范围加成（加算逆操作）
---@param target table 塔实体
---@param range_factor number 范围系数，1 表示 +0%
---@param allow_barrack boolean 是否允许兵营范围加成
---@param rally_range_factor number 兵营集结范围系数，默认与 range_factor 相同
function SU.remove_tower_range_buff(target, range_factor, allow_barrack, rally_range_factor)
	if not target then
		return
	end

	if target.attacks then
		remove_range_buff_value(target.attacks, "range", range_factor)
	end

	if target.template_name == "tower_mech" or target.template_name == "tower_wicked_sisters" then
		for _, s in ipairs(target.barrack.soldiers) do
			remove_range_buff_value(s.attacks.list[1], "max_range", range_factor)
			remove_range_buff_value(s.attacks.list[2], "max_range", range_factor)
		end
	end

	if allow_barrack and target.barrack then
		remove_range_buff_value(target.barrack, "rally_range", rally_range_factor or range_factor)
	end
end

---移除塔冷却缩放（乘算逆操作）
---@param ts number 当前时间
---@param target table 塔实体
---@param cooldown_factor number 冷却系数
function SU.remove_tower_cooldown_buff(ts, target, cooldown_factor)
	if not target then
		return
	end

	local divider_dec = 1 - cooldown_factor
	target.tower.cooldown_factor_divider = target.tower.cooldown_factor_divider - divider_dec
	target.tower.cooldown_factor = 1.0 / target.tower.cooldown_factor_divider

	SU.change_fps(ts, target, target.tower.cooldown_factor_divider)

	if target.barrack then
		for _, s in pairs(target.barrack.soldiers) do
			if s.unit then
				s.unit.cooldown_factor_divider = s.unit.cooldown_factor_divider - divider_dec
				s.unit.cooldown_factor = 1.0 / s.unit.cooldown_factor_divider

				SU.change_fps(ts, s, s.unit.cooldown_factor_divider)
			else
				SU.change_fps(ts, target, target.tower.cooldown_factor_divider)
			end
		end
	end
end

function SU.remove_unit_cooldown_buff(ts, target, cooldown_factor)
	if not target then
		return
	end

	if target.unit then
		target.unit.cooldown_factor_divider = target.unit.cooldown_factor_divider - (1 - cooldown_factor)
		target.unit.cooldown_factor = 1.0 / target.unit.cooldown_factor_divider

		SU.change_fps(ts, target, target.unit.cooldown_factor_divider)
	end
end

---增加塔伤害加成（加法）
---@param target table 塔实体
---@param damage_factor number 伤害加成值
function SU.insert_tower_damage_factor_buff(target, damage_factor)
	target.tower.damage_factor = target.tower.damage_factor + damage_factor

	if target.barrack then
		for _, s in pairs(target.barrack.soldiers) do
			if s.unit then
				SU.insert_unit_damage_factor_by_factor(s, 1 + damage_factor)
			end
		end
	end
end

---移除塔伤害加成（加法逆操作）
---@param target table 塔实体
---@param damage_factor number 伤害加成值
function SU.remove_tower_damage_factor_buff(target, damage_factor)
	target.tower.damage_factor = target.tower.damage_factor - damage_factor

	if target.barrack then
		for _, s in pairs(target.barrack.soldiers) do
			if s.unit then
				SU.remove_unit_damage_factor_by_factor(s, 1 + damage_factor)
			end
		end
	end
end

---处理可控单位新的集结点
---@param store table game.store
---@param this table 当前单位实体
---@return any 处理结果
function SU.y_controable_new_rally(store, this)
	local r = this.nav_rally

	if r.new then
		r.new = false

		U.unblock_target(store, this)

		if this.sound_events then
			S:queue(this.sound_events.change_rally_point)
		end

		local prev_immune = this.health.immune_to

		U.bans_add(this.vis, F_ALL)
		this.health.immune_to = r.immune_to

		local out = SU.y_hero_walk_waypoints(store, this)

		U.animation_start_default(this, "idle", nil, store.tick_ts, true)

		U.bans_remove(this.vis, F_ALL)
		this.health.immune_to = prev_immune

		return out
	end
end

---获取实体所有可用攻击
---@param e table 实体
---@return table 所有攻击
function SU.get_entity_all_attacks(e)
	local all_attacks = {}
	local all_attacks_names = {"attacks", "melee", "ranged", "timed_attacks", "timed_actions"}

	for i = 1, #all_attacks_names do
		local attack_name = all_attacks_names[i]
		local as = e[attack_name]

		if not as then
			goto continue
		end

		local attacks_list

		if as.list then
			attacks_list = as.list
		elseif as.attacks then
			attacks_list = as.attacks
		end

		if not attacks_list then
			goto continue
		end

		for i = 1, #attacks_list do
			local a = attacks_list[i]

			if not a.disabled and not a.changed then
				table.insert(all_attacks, a)
			end
		end

		::continue::
	end

	return all_attacks
end

---降低实体单个攻击冷却时间
---@param a table 攻击
---@param store table game.store
---@param cooldown_factor? number 冷却降低倍率，默认为1
---@return nil
function SU.reset_attack_ts(a, store, cooldown_factor)
	cooldown_factor = cooldown_factor or 1

	if a.cooldown then
		a.ts = store.tick_ts - a.cooldown * cooldown_factor
	end
end

---降低实体所有攻击冷却时间
---@param e table 实体
---@param store table game.store
---@param cooldown_factor? number 冷却降低倍率，默认为1
---@return nil
function SU.reset_all_attacks_ts(e, store, cooldown_factor)
	local attacks = SU.get_entity_all_attacks(e)

	for i = 1, #attacks do
		local a = attacks[i]

		SU.reset_attack_ts(a, store, cooldown_factor)
	end
end

--- 清空一个表，并将表中全部实体移出游戏队列
---@param store table
---@param tbl table array
function SU.queue_remove_clean_table(store, tbl)
	local keys = {}

	for k, v in pairs(tbl) do
		table.insert(keys, k)
	end

	for _, k in ipairs(keys) do
		simulation:queue_remove_entity(tbl[k])

		tbl[k] = nil
	end
end

function SU.enemy_scale_mul(store, e, factor, duration)
	if not e.render.sprites[1].scale then
		e.render.sprites[1].scale = V.v(1, 1)
	end
	local stop_ts = store.tick_ts + duration
	local initial_scale_x = e.render.sprites[1].scale.x
	local initial_scale_y = e.render.sprites[1].scale.y
	local target_scale_x = initial_scale_x * factor
	local target_scale_y = initial_scale_y * factor

	SU.stun_inc(e)

	while store.tick_ts < stop_ts do
		local t = (store.tick_ts - (stop_ts - duration)) / duration
		e.render.sprites[1].scale.x = initial_scale_x + (target_scale_x - initial_scale_x) * t
		e.render.sprites[1].scale.y = initial_scale_y + (target_scale_y - initial_scale_y) * t
		coroutine.yield()
	end

	SU.stun_dec(e)

	e.render.sprites[1].scale.x = target_scale_x
	e.render.sprites[1].scale.y = target_scale_y

	U.speed_mul(e, factor)
	e.enemy.melee_slot.x = e.enemy.melee_slot.x * factor
	e.enemy.melee_slot.y = e.enemy.melee_slot.y * factor
	local u = e.unit
	u.hit_offset.x = u.hit_offset.x * factor
	u.hit_offset.y = u.hit_offset.y * factor
	u.marker_offset.x = u.marker_offset.x * factor
	u.marker_offset.y = u.marker_offset.y * factor
	u.mod_offset.x = u.mod_offset.x * factor
	u.mod_offset.y = u.mod_offset.y * factor
	local damage_factor_scale = factor * factor * factor
	SU.insert_unit_damage_factor_by_factor(e, damage_factor_scale)
	SU.insert_received_damage_factor_mul_buff(e, 1 / damage_factor_scale)

	if e.melee then
		for i = 1, #e.melee.attacks do
			local a = e.melee.attacks[i]
			if a.hit_offset then
				a.hit_offset.x = a.hit_offset.x * factor
				a.hit_offset.y = a.hit_offset.y * factor
			end
			if a.damage_radius then
				a.damage_radius = a.damage_radius * factor
			end
		end
	end
end

function SU.deck_shuffle(deck)
	deck.trigger_list = table.random_order(deck.trigger_list)

	local trigger_indexes = {}

	for i = #deck.trigger_list - deck.trigger_cards + 1, #deck.trigger_list do
		table.insert(trigger_indexes, deck.trigger_list[i])
	end

	deck.trigger_indexes = trigger_indexes
end

function SU.deck_new(trigger_cards, total_cards, dont_shuffle)
	if total_cards <= trigger_cards then
		log.error("Deck cant have more or equal trigger cards than total cards")

		return nil
	end

	local trigger_list = {}

	for i = 1, total_cards do
		table.insert(trigger_list, i)
	end

	local deck = {
		dont_shuffle = false,
		index = 1,
		trigger_cards = trigger_cards,
		total_cards = total_cards,
		trigger_indexes = {},
		trigger_list = trigger_list
	}

	if dont_shuffle then
		deck.dont_shuffle = true

		for i = #deck.trigger_list - deck.trigger_cards + 1, #deck.trigger_list do
			table.insert(deck.trigger_indexes, deck.trigger_list[i])
		end

		return deck
	end

	SU.deck_shuffle(deck)

	return deck
end

function SU.deck_draw(deck)
	local is_trigger = false

	if deck.index and deck.trigger_indexes and table.contains(deck.trigger_indexes, deck.index) then
		is_trigger = true
	end

	deck.index = km.zmod(deck.index + 1, deck.total_cards)

	if deck.index == 1 and not deck.dont_shuffle then
		SU.deck_shuffle(deck)
	end

	return is_trigger
end

function SU.go_to_forced_waypoint(this, store)
	if this.motion.forced_waypoint then
		local w = this.motion.forced_waypoint

		if V.dist(w.x, w.y, this.pos.x, this.pos.y) < 2 * this.motion.max_speed * store.tick_length then
			this.pos.x, this.pos.y = w.x, w.y
			this.motion.forced_waypoint = nil

			return false
		end

		U.set_destination(this, this.motion.forced_waypoint)

		local an, af = U.animation_name_facing_point(this, "walk", this.motion.dest)

		U.animation_start_default(this, an, af, store.tick_ts, true)
		U.walk_off__accel__unsnapped(this, store.tick_length)

		return true
	end

	return false
end

--- 降级防御塔
---@param store table game.store
---@param target table 塔实体
function SU.downgrade_tower(store, target)
	local function to_tower(template_name)
		target.tower.spent = 0
		store.player_gold = store.player_gold + E:get_template(template_name).tower.price
		TU.upgrade_tower(store, target, template_name)
	end
	if table.arraycontains(GS.archer_towers, target.template_name) then
		if target.tower.level == 1 and target.template_name ~= "tower_archer_1" then
			to_tower("tower_archer_3")
		elseif target.tower.level > 1 then
			to_tower("tower_archer_1")
		end
	elseif table.arraycontains(GS.engineer_towers, target.template_name) then
		if target.tower.level == 1 and target.template_name ~= "tower_engineer_1" then
			to_tower("tower_engineer_3")
		elseif target.tower.level > 1 then
			to_tower("tower_engineer_1")
		end
	elseif table.arraycontains(GS.mage_towers, target.template_name) then
		if target.tower.level == 1 and target.template_name ~= "tower_mage_1" then
			to_tower("tower_mage_3")
		elseif target.tower.level > 1 then
			to_tower("tower_mage_1")
		end
	elseif table.arraycontains(GS.barrack_towers, target.template_name) then
		if target.tower.level == 1 and target.template_name ~= "tower_barrack_1" then
			to_tower("tower_barrack_3")
		elseif target.tower.level > 1 then
			to_tower("tower_barrack_1")
		end
	end
end

function SU.get_difficulty_field_value(store, field)
	if type(field) == "table" then
		return field[store.level_difficulty]
	elseif type(field) == "number" then
		return field
	end
end

SU.y_hero_wait = SU.y_soldier_wait
SU.y_hero_animation_wait = SU.y_soldier_animation_wait
SU.hero_interrupted = SU.soldier_interrupted

function SU.find_most_crowded_area(enemies, area_center, area_range, grid_size, min_enemies)
	local grid = {}
	local max_count = 0
	local most_crowded_cell
	local min_x = area_center.x - area_range
	local min_y = area_center.y - area_range

	for _, enemy in ipairs(enemies) do
		local x = math.floor((enemy.pos.x - min_x) / grid_size)
		local y = math.floor((enemy.pos.y - min_y) / grid_size)
		local key = x .. "," .. y

		grid[key] = grid[key] or {
			sum_x = 0,
			sum_y = 0,
			count = 0
		}

		local cell = grid[key]

		cell.count = cell.count + 1
		cell.sum_x = cell.sum_x + enemy.pos.x
		cell.sum_y = cell.sum_y + enemy.pos.y

		if max_count < cell.count then
			max_count = cell.count
			most_crowded_cell = V.v(cell.sum_x / cell.count, cell.sum_y / cell.count)
		end
	end

	if min_enemies <= max_count then
		return most_crowded_cell, max_count
	else
		return nil, 0
	end
end

function SU.shake_screen(store, amplitude, duration, freq_factor)
	local shake = E:create_entity("aura_screen_shake")

	shake.aura.amplitude = amplitude
	shake.aura.duration = duration
	shake.aura.freq_factor = freq_factor

	simulation:queue_insert_entity(shake)

	return shake
end

function SU.get_camera_values()
	local camera_posX = game.camera.x / game.game_scale
	local camera_posY = game.ref_h - game.camera.y / game.game_scale
	local zoom_value = game.camera.zoom

	return {
		x = camera_posX,
		y = camera_posY
	}, zoom_value
end

function SU.remove_near_points(points, radius)
	local floor = math.floor
	local r = radius
	local r2 = r * r
	local cellSize = r
	local invCell = 1 / cellSize
	local grid = {}
	local kept = {}

	local function getBucket(cx, cy, create)
		local col = grid[cx]

		if not col then
			if not create then
				return nil
			end

			col = {}
			grid[cx] = col
		end

		local bucket = col[cy]

		if not bucket and create then
			bucket = {}
			col[cy] = bucket
		end

		return bucket
	end

	for i = 1, #points do
		local p = points[i]
		local x, y = p.x, p.y
		local cx = floor(x * invCell)
		local cy = floor(y * invCell)
		local tooClose = false

		for oy = -1, 1 do
			for ox = -1, 1 do
				local bucket = getBucket(cx + ox, cy + oy, false)

				if bucket then
					for j = 1, #bucket do
						local q = kept[bucket[j]]
						local dx = x - q.x
						local dy = y - q.y

						if r2 > dx * dx + dy * dy then
							tooClose = true

							break
						end
					end
				end

				if tooClose then
					break
				end
			end

			if tooClose then
				break
			end
		end

		if not tooClose then
			local idx = #kept + 1

			kept[idx] = p

			local bucket = getBucket(cx, cy, true)

			bucket[#bucket + 1] = idx
		end
	end

	return kept
end

function SU.spawn_fx(template, pos, store)
	local fx = E:create_entity(template)

	fx.pos = V.vclone(pos)
	fx.render.sprites[1].ts = store.tick_ts

	simulation:queue_insert_entity(fx)

	return fx
end

-- 受到嘲讽吸引的敌人的更新逻辑。保证调用该方法的敌人有 melee 域
local function enemy_mocked_logic(this, store)
	-- 嘲讽源解除嘲讽，退出
	if not this._mock_source_id then
		return
	end
	-- 嘲讽源死亡或离开游戏，退出
	local source = store.entities[this._mock_source_id]
	if not source or source.health.dead then
		return
	end

	-- 逻辑上，让敌人被嘲讽源拦截，以使相关函数正常工作
	if not table.arraycontains(this.enemy.blockers, source.id) then
		this.enemy.blockers[1] = source.id
	end

	while true do
		-- 嘲讽源解除嘲讽，退出
		if not this._mock_source_id then
			return
		end
		-- 嘲讽源死亡或离开游戏，退出
		local source = store.entities[this._mock_source_id]
		if not source or source.health.dead then
			return
		end
		-- 敌人死亡，退出
		if this.health.dead then
			-- 具体怎么死的，交给原逻辑
			return
		end

		if not this.unit.is_stunned then
			local destination, flip_x = U.melee_slot_enemy_position(this, source, 1)
			if not (destination:equals(this.pos)) then
				U.set_destination(this, destination)
				local an, af = U.animation_name_facing_point(this, "walk", destination)
				U.animation_start_default(this, an, af, store.tick_ts, true)
				U.walk_off__accel__unsnapped(this, store.tick_length)
				-- 还需要更新敌人的 nav_path
				local nearest_nodes = P:nearest_nodes(this.pos.x, this.pos.y, {this.nav_path.pi}, {this.nav_path.spi}, true)
				this.nav_path.ni = nearest_nodes[1][3]
				coroutine.yield()
				this.motion.speed.x = 0
				this.motion.speed.y = 0
			else
				this.motion.arrived = true
				U.animation_start_default(this, "idle", flip_x, store.tick_ts, true)
				-- 让敌人只会傻乎乎地近战普攻
				SU.y_enemy_melee_attacks(store, this, source)
				coroutine.yield()
			end
		else
			SU.y_enemy_stun(store, this)
		end
	end
end

function SU.is_valid_mock_target(target)
	return target.melee and band(target.vis.flags, bor(F_BOSS, F_FLYING)) == 0 and band(target.vis.bans, F_BLOCK) == 0 and not target._main_script_overwritten
end

--- 嘲讽一个敌人，需要保证敌人有 melee 属性
---@param store any
---@param this any
---@param target any
---@return boolean 是否成功嘲讽
function SU.mock_enemy(this, target)
	if U.overwrite_main_script(target, enemy_mocked_logic) then
		target._mock_source_id = this.id

		return true
	end
	return false
end

function SU.unmock_enemy(target)
	for i = 1, #target.enemy.blockers do
		if target.enemy.blockers[i] == target._mock_source_id then
			table.remove(target.enemy.blockers, i)

			break
		end
	end

	target._mock_source_id = nil
end

local function enemy_beat_back_logic(this, store)
	local beat_back_distance = this._beat_back_distance
	local beat_back_duration = this._beat_back_duration
	-- 避免击退效果被传送影响
	U.bans_add(this.vis, F_TELEPORT)
	U.unblock_all(store, this)

	-- 初始化一个缓动状态，使得击退效果拥有一个平滑的过渡过程
	-- 该运动函数需保证约在 beat_back_duration 时间内使单位移动 beat_back_distance 距离
	-- 这里使用一个简单的线性缓动函数，实际使用中可以根据需要替换为其他类型的缓动函数

	-- 临时更新 motion 的 real_speed，在结束时重新动态计算
	this.motion.real_speed = 2 * beat_back_distance / beat_back_duration

	this.nav_path.dir = -this.nav_path.dir

	local a = -this.motion.real_speed / beat_back_duration
	local start_ts = store.tick_ts
	local last_ts = start_ts

	-- 使用 idle 动画作为击退过程的动画
	local flip_x = this.motion and this.motion.dest.x < this.pos.x or nil
	U.animation_start_default(this, "idle", flip_x, store.tick_ts, true)
	this.motion.speed.x, this.motion.speed.y = 0, 0
	coroutine.yield()

	-- 在击退过程中，持续更新单位位置，直到达到预定的击退时间
	while store.tick_ts - start_ts < beat_back_duration do
		local dt = store.tick_ts - last_ts
		last_ts = store.tick_ts
		this.motion.real_speed = math.max(this.motion.real_speed + a * dt, 0)
		local next_pos = P:next_entity_node(this, dt) or this.pos
		U.set_destination(this, next_pos)
		U.walk_off__accel__unsnapped(this, dt)
		coroutine.yield()
		this.motion.speed.x, this.motion.speed.y = 0, 0
	end

	-- 保持前后一致性
	U.bans_remove(this.vis, F_TELEPORT)
	this.motion.real_speed = U.real_max_speed(this)
	this.nav_path.dir = -this.nav_path.dir
	this._beat_back_distance = nil
	this._beat_back_duration = nil
end

--- 击退敌人
---@param target table 敌人
---@param distance number 击退距离
---@param duration number 击退持续时间
---@return boolean 是否成功击退
function SU.beat_back_enemy(target, distance, duration)
	if U.overwrite_main_script(target, enemy_beat_back_logic) then
		target._beat_back_distance = distance
		target._beat_back_duration = duration
		return true
	end
	return false
end

function SU.is_valid_betray_target(target)
	return not target._betray_data and target.melee and band(target.vis.flags, bor(F_FLYING, F_BOSS)) == 0 and not target._main_script_overwritten and U.has_valid_rally_node_nearby(target.pos) and band(target.vis.bans, F_BLOCK) == 0 and target.health_bar and not target.health_bar.hidden
end

-- 避开所有可能导致错误的因素，选择直接让被策反的敌人沉默，并只能进行近战攻击，作为一个白板
local function enemy_betray_logic(this, store)
	U.unblock_all(store, this)
	this._betray_data.ts = store.tick_ts
	E:add_comps(this, "nav_rally")
	U.flags_add(this.vis, F_FRIEND)
	U.flags_remove(this.vis, F_ENEMY)
	U.cast_silence(this, store.tick_ts)
	E:add_comps(this, "soldier", "idle_flip")
	store.enemy_spatial_index.remove_entity(this)
	this.soldier.melee_slot_offset:set(this.enemy.melee_slot.x * 0.5, this.enemy.melee_slot.y)
	store.enemies[this.id] = nil
	store.soldiers[this.id] = this
	this.nav_rally.pos:copy(this.pos)
	this.nav_rally.center = this.nav_rally.pos
	this.nav_path.dir = -1
	this.melee.range = 100

	for _, a in ipairs(this.melee.attacks) do
		a._original_vis_bans = a.vis_bans
		a.vis_bans = bor(U.flag_clear(a.vis_bans, F_ENEMY), F_FRIEND)
		if a.hit_times and not a.animations then
			a.animations = {nil, a.animation, nil}
			a.loops = 1
		end
	end

	local brk, sta

	while store.tick_ts - this._betray_data.ts < this._betray_data.duration do
		if this.health.dead then
			break
		end

		if this.unit.is_stunned then
			SU.soldier_idle(store, this)
		else
			brk, sta = SU.y_soldier_melee_block_and_attacks(store, this)
			if brk or sta ~= A_NO_TARGET then
				goto continue
			end

			local nearest_nodes = P:nearest_nodes(this.pos.x, this.pos.y, {this.nav_path.pi}, {this.nav_path.spi}, true)

			if nearest_nodes[1] then
				this.nav_path.ni = nearest_nodes[1][3]
			end

			SU.soldier_idle(store, this)

			local next_pos = P:next_entity_node(this, store.tick_length)
			if not next_pos or not U.has_valid_rally_node_nearby(this.pos) then
			-- SU.soldier_idle(store, this)
			else
				U.set_destination(this, next_pos)
				local an, af = U.animation_name_facing_point(this, "walk", this.motion.dest)
				U.animation_start_default(this, an, af, store.tick_ts, true)
				U.walk_off__accel__unsnapped(this, store.tick_length)
				this.nav_rally.pos:copy(this.pos)
				this.nav_rally.center:copy(this.pos)
			end
		end

		::continue::

		coroutine.yield()
	end

	if this.health.dead then
		store.player_gold = store.player_gold + this.enemy.gold
	end

	store.enemy_spatial_index.insert_entity(this)

	for _, a in ipairs(this.melee.attacks) do
		a.vis_bans = a._original_vis_bans
		a._original_vis_bans = nil
	end

	U.unblock_target(store, this)
	store.soldiers[this.id] = nil
	store.enemies[this.id] = this
	U.flags_remove(this.vis, F_FRIEND)
	U.flags_add(this.vis, F_ENEMY)
	U.remove_silence(this, store.tick_ts)
	this.nav_path.dir = 1
	local nearest_nodes = P:nearest_nodes(this.pos.x, this.pos.y, {this.nav_path.pi}, {this.nav_path.spi}, true)
	if nearest_nodes[1] then
		this.nav_path.ni = nearest_nodes[1][3]
	end
	this.nav_rally = nil
	this.soldier = nil
	this.idle_flip = nil
	this._betray_data = nil
end

--- 策反敌人。调用前，应保证已使用 SU.is_valid_betray_target 判断目标是否合法。
--- betray = {ts, duration}
---@param target table 敌人
---@param betray table 策反相关数据{ts, duration}
---@return boolean 是否成功策反
function SU.betray_enemy(target, betray)
	if U.overwrite_main_script(target, enemy_betray_logic) then
		target._betray_data = betray
		return true
	end
	return false
end

function SU.is_valid_scare_target(target)
	return not target._scare_data and not target._main_script_overwritten and U.has_valid_rally_node_nearby(target.pos) and band(target.vis.flags, F_BOSS) == 0 and band(target.vis.bans, F_SCARE) == 0 and target.health_bar and not target.health_bar.hidden
end

local function enemy_scared_logic(this, store)
	this.nav_path.dir = -1
	this._scare_data.ts = store.tick_ts
	U.unblock_all(store, this)
	U.bans_add(this.vis, F_BLOCK)

	while store.tick_ts - this._scare_data.ts < this._scare_data.duration do
		if this.health.dead then
			break
		end
		if this.unit.is_stunned then
			SU.y_enemy_stun(store, this)
		else
			local next_pos = P:next_entity_node(this, store.tick_length)
			if not next_pos or not U.has_valid_rally_node_nearby(this.pos) then
				break
			end
			U.set_destination(this, next_pos)
			local an, af = U.animation_name_facing_point(this, "walk", this.motion.dest)
			U.animation_start_default(this, an, af, store.tick_ts, true)
			U.walk_off__accel__unsnapped(this, store.tick_length)
		end
		coroutine.yield()
	end

	if this._scare_data.friend_mod then
		SU.remove_modifiers(store, this, this._scare_data.friend_mod)
	end
	U.bans_remove(this.vis, F_BLOCK)
	this._scare_data = nil
	this.nav_path.dir = 1
end

--- 恐惧敌人
---@param target table 敌人
---@param scare_data table 恐惧相关数据{duration, friend_mod}
function SU.scare_enemy(target, scare_data)
	if U.overwrite_main_script(target, enemy_scared_logic) then
		target._scare_data = scare_data
		return true
	end
	return false
end

--- 处理单体子弹命中时的伤害与modifier效果
---@param bullet_entity table
---@param target table
---@param store table
function SU.apply_single_bullet_simulation(bullet_entity, target, store)
	local b = bullet_entity.bullet
	local mods = b.mods or (b.mod and {b.mod})
	local d = SU.create_bullet_damage(b, target.id, bullet_entity.id)
	queue_damage(store, d)
	if mods then
		for i = 1, #mods do
			local mod_name = mods[i]
			if U.flags_pass(target.vis, E:get_template(mod_name).modifier) then
				local m = E:create_entity(mod_name)
				m.modifier.source_id = bullet_entity.id
				m.modifier.target_id = target.id
				m.modifier.level = b.level
				m.modifier.damage_factor = b.damage_factor
				simulation:queue_insert_entity(m)
			end
		end
	end
end

--- 处理子弹命中多个目标时的伤害与 modifier 效果
---@param bullet_entity table
---@param targets table
---@param store table
function SU.apply_batch_bullet_simulation(bullet_entity, targets, store)
	local b = bullet_entity.bullet
	local mods = b.mods or (b.mod and {b.mod})
	for i = 1, #targets do
		local target = targets[i]
		local d = SU.create_bullet_damage(b, target.id, bullet_entity.id)
		queue_damage(store, d)
		if mods then
			for j = 1, #mods do
				local mod_name = mods[j]
				if U.flags_pass(target.vis, E:get_template(mod_name).modifier) then
					local m = E:create_entity(mod_name)
					m.modifier.source_id = bullet_entity.id
					m.modifier.target_id = target.id
					m.modifier.level = b.level
					m.modifier.damage_factor = b.damage_factor
					simulation:queue_insert_entity(m)
				end
			end
		end
	end
end

--- 获取金币，自带特效和音效
---@param store table
---@param amount number
---@param x number
---@param y number
---@param fx_delay number?
function SU.get_gold(store, amount, x, y, fx_delay)
	store.player_gold = store.player_gold + amount
	local fx = E:create_entity("fx_coin_jump")
	fx.pos:set(x, y)
	fx.render.sprites[1].ts = store.tick_ts + (fx_delay or 0)
	simulation:queue_insert_entity(fx)
end

return SU
