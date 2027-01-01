local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_024_stove", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-32, -10, 64, 50)
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix = "taoist_stove_layer" .. i
	s.name = "ready"
	s.group = 1
	s.anchor.y = 0.19
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	while true do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		local ready = store.tick_ts + 60
		U.animation_start_group(this, "shoot", nil, store.tick_ts, false, 1)
		S:queue("stage_kr4_024_magicstove_absortion")
		SU.insert_sprite(store, "fx_kr4_024_stove", this.pos)
		U.y_wait_unconditional(store, 0.1)
		local targets = U.find_enemies_in_range(store, this.pos, 0, 150, 0, F_BOSS)
		if targets then
			for i = 1, math.min(60, #targets) do
				local target = targets[i]
				target.enemy.gold = math.floor(target.enemy.gold * 0.5)
				U.queue_damage(store, E.assign_damage(DAMAGE_INSTAKILL, target.health.hp, this.id, target.id))
				SU.insert_sprite(store, "fx_kr4_024_soul", target.pos)
				SU.insert_sprite(store, "decal_kr4_024_stove_projectile", target.pos).destination = this.pos
			end
			U.y_wait_unconditional(store, 0.3)
			SU.insert_sprite(store, "fx_kr4_024_stove_coin", this.pos)
			S:queue("stage_kr4_024_magicstove_coins")
		end
		U.y_animation_wait_group(this, 1)
		U.animation_start_group(this, "cooldown", nil, store.tick_ts, true, 1)
		U.y_wait_unconditional(store, ready - store.tick_ts)
		U.animation_start_group(this, "ready", nil, store.tick_ts, true, 1)
		this.ui.can_click = true
	end
end

tt = E:register_t("fx_kr4_024_stove", "fx")
tt.render.sprites[1].name = "taoist_stove_fx_run"
tt.render.sprites[1].z = Z_DECALS + 2

tt = E:register_t("fx_kr4_024_stove_coin", "fx")
tt.render.sprites[1].name = "taoist_stove_coin_run"
tt.render.sprites[1].anchor.y = 0.19
tt.render.sprites[1].offset.y = 10
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = E:register_t("fx_kr4_024_soul", "fx")
tt.render.sprites[1].name = "taoist_stove_soul_run"

tt = E:register_t("fx_kr4_024_stove_particle", "fx")
tt.render.sprites[1].name = "taoist_stove_particle_run"
tt.render.sprites[1].z = Z_EFFECTS - 1

tt = E:register_t("decal_kr4_024_stove_projectile", "decal_scripted")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "taoist_stove_proyectile"
tt.render.sprites[1].z = Z_EFFECTS
tt.main_script.update = function(this, store)
	local start = V.vclone(this.pos)
	local ts = store.tick_ts
	local particle_ts = ts
	while store.tick_ts - ts < 0.6 do
		local t = (store.tick_ts - ts) / 0.6
		this.pos.x = start.x + (this.destination.x - start.x) * t
		this.pos.y = start.y + (this.destination.y + 25 - start.y) * t + 160 * t * (1 - t)
		if store.tick_ts >= particle_ts then
			SU.insert_sprite(store, "fx_kr4_024_stove_particle", this.pos)
			particle_ts = store.tick_ts + 0.018
		end
		coroutine.yield()
	end
	S:queue("stage_kr4_024_magicstove_hit")
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_024_fireworks", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-20, -8, 40, 42)
tt.render.sprites[1].prefix = "achievement_fireworks_box"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor.y = 0.32
tt.main_script.update = function(this, store)
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.can_click = false
	U.animation_start_default(this, "run", nil, store.tick_ts, false)
	for i = 1, 3 do
		U.y_wait_unconditional(store, 0.5)
		S:queue("stage_kr4_024_fireworks_launch")
		local rocket = SU.insert_sprite(store, "fx_kr4_024_rocket", this.pos)
		rocket.variant = i
		rocket.render.sprites[1].name = "achievement_fireworks_proyectile_000" .. i
	end
	U.y_animation_wait_default(this)
	SU.fade_out_entity(store, this, 0, 0.5)
	this.tween.remove = true
end

tt = E:register_t("fx_kr4_024_spark", "fx")
tt.render.sprites[1].name = "achievement_fireworks_particle_run"

tt = E:register_t("fx_kr4_024_rocket", "decal_scripted")
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_EFFECTS
tt.main_script.update = function(this, store)
	local ts = store.tick_ts
	local x, y = this.pos.x, this.pos.y + 18
	while store.tick_ts - ts < 0.6 do
		local t = (store.tick_ts - ts) / 0.6
		this.pos.x = x + (this.variant - 2) * 55 * t
		this.pos.y = y + 150 * t
		SU.insert_sprite(store, "fx_kr4_024_spark", this.pos)
		U.y_wait_unconditional(store, 0.01)
	end
	S:queue("stage_kr4_024_fireworks_explode")
	local color = ({"", "blue_", "yellow_"})[this.variant]
	for i = 1, 10 do
		this.render.sprites[1].name = "asset_achievement_firework_explotion_" .. color .. i
		U.y_wait_unconditional(store, U.fts(2))
	end
	simulation:queue_remove_entity(this)
end
