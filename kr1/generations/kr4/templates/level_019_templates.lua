local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_019_hypnotoad", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-20, -15, 40, 30)
tt.render.sprites[1].prefix = "stage_kr4_019_stage_18_hypnotoad"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].z = Z_DECALS
tt.main_script.update = function(this, store)
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.can_click = false
	U.y_animation_play_default(this, "toLoop", nil, store.tick_ts)
	U.animation_start_default(this, "loop", nil, store.tick_ts, true)
	for _, target in pairs(store.entities) do
		if (target.soldier or target.enemy) and not target.health.dead and not U.flag_has(target.vis.flags, F_BOSS) then
			local mod = E:create_entity("mod_kr4_019_hypnotoad")
			mod.modifier.target_id = target.id
			simulation:queue_insert_entity(mod)
		end
	end
	U.y_wait_unconditional(store, 2)
	U.y_animation_play_default(this, "death", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("mod_kr4_019_hypnotoad", "mod_stun")
tt.modifier.duration = 2

local function crystal(name, prefix, count, animation)
	local crystal = E:register_t(name, "decal_scripted")
	for i = 1, count do
		local sprite = E:clone_c("sprite")
		sprite.prefix = prefix .. i
		sprite.name = animation
		sprite.group = 1
		sprite.z = Z_OBJECTS
		sprite.anchor.y = 0.246
		crystal.render.sprites[i] = sprite
	end
	return crystal
end

tt = crystal("kr4_bubble_crystal", "bullywag_bubble_crystals_layer", 10, "cooldown")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.can_click = false
tt.ui.click_rect = V.r(-37, -16, 74, 65)
tt.main_script.update = function(this, store)
	while true do
		U.animation_start_group(this, "cooldown", nil, store.tick_ts, true, 1)
		U.y_wait_unconditional(store, 30)
		U.animation_start_group(this, "ready", nil, store.tick_ts, true, 1)
		this.ui.can_click = true
		local targets
		repeat
			coroutine.yield()
			if this.ui.clicked then
				this.ui.clicked = nil
				targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 187.5, F_RANGED, 0)
			end
		until targets
		this.ui.can_click = false
		S:queue("kr4_frog_infuser_shield-complete")
		for i = 1, math.min(8, #targets) do
			local mod = E:create_entity("mod_kr4_bubble_crystal")
			mod.modifier.target_id = targets[i].id
			simulation:queue_insert_entity(mod)
		end
		SU.insert_sprite(store, "fx_kr4_bubble_blast", this.pos)
		U.y_animation_play_group(this, "shoot", nil, store.tick_ts, 1, 1)
	end
end

tt = E:register_t("fx_kr4_bubble_blast", "fx")
tt.render.sprites[1].name = "bullywag_bubble_crystals_blast_run"

tt = E:register_t("mod_kr4_bubble_crystal", "mod_anurian_armor")
tt.modifier.duration = 6
tt.modifier.use_mod_offset = false
tt.armor_buff.both = true
tt.armor_buff.max_factor = 2
tt.render.sprites[1].name = "bullywag_bubble_crystals_shield_modifier_run"
tt.render.sprites[1].anchor.y = 0.15625

tt = crystal("kr4_overcharge_crystal", "overcharge_crystals_base_layer", 2, "idle")
tt.main_script.update = function(this, store)
	table.insert(store.level.crystals, this)
	while true do
		while not this.charged do
			coroutine.yield()
		end
		S:queue("kr4_frog_infuser_crystal_charged")
		U.animation_start_group(this, "charged", nil, store.tick_ts, true, 1)
		U.y_wait_unconditional(store, 2)
		local towers = U.find_towers_in_range(store.towers, this.pos, {
			min_range = 0,
			max_range = 9999
		}, function(t)
			return t.tower.type ~= "holder" and t.tower.can_be_mod
		end)
		if towers then
			local tower = table.random(towers)
			S:queue("kr4_frog_infuser_crystal_bolt-loopstart")
			U.animation_start_group(this, "shoot", nil, store.tick_ts, false, 1)
			U.y_wait_unconditional(store, 0.2)
			SU.insert_sprite(store, "fx_kr4_overcharge_bolt", tower.pos)
			U.y_wait_unconditional(store, 0.2)
			if store.entities[tower.id] then
				SU.insert_sprite(store, "fx_kr4_overcharge", tower.pos)
				local mod = E:create_entity("mod_kr4_overcharge")
				mod.modifier.source_id = this.id
				mod.modifier.target_id = tower.id
				mod.pos = tower.pos
				simulation:queue_insert_entity(mod)
			end
			U.y_animation_wait_group(this, 1)
		end
		this.charged = false
		U.animation_start_group(this, "idle", nil, store.tick_ts, true, 1)
		U.y_wait_unconditional(store, 20)
		this.busy = false
	end
end

tt = E:register_t("fx_kr4_overcharge_bolt", "fx")
tt.render.sprites[1].name = "overcharge_crystals_ray_loop_loop"
tt.render.sprites[1].scale = V.v(2, 2)
tt.render.sprites[1].anchor.y = 0

tt = E:register_t("fx_kr4_overcharge", "fx")
tt.render.sprites[1].name = "overcharge_crystals_explotion_run"

tt = E:register_t("mod_kr4_overcharge", "modifier")
E:add_comps(tt, "render")
tt.main_script.update = function(this, store)
	local target = store.entities[this.modifier.target_id]
	if target then
		SU.tower_block_inc(target)
		this.modifier.ts = store.tick_ts
		U.y_animation_play_default(this, "start", nil, store.tick_ts)
		U.animation_start_default(this, "loop", nil, store.tick_ts, true)
		U.y_wait_unconditional(store, this.modifier.duration - (store.tick_ts - this.modifier.ts))
		S:queue(this.sound_events.finish)
		U.animation_start_default(this, "end", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, 0.33)
		SU.tower_block_dec(target)
		U.y_animation_wait_default(this)
	end
	simulation:queue_remove_entity(this)
end
tt.modifier.duration = 10
tt.render.sprites[1].prefix = "overcharge_crystals_modifier"
tt.render.sprites[1].name = "start"
tt.render.sprites[1].anchor = V.v(0.5, 0.35)
tt.sound_events.insert = "kr4_frog_infuser_crystal_blockedtower-loop"
tt.sound_events.finish = "kr4_frog_infuser_crystal_blockedtower-loop-end"
tt.sound_events.remove_stop = tt.sound_events.insert
