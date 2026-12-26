local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_012_ice", "decal_static")

tt = E:register_t("decal_kr4_012_dragon", "decal")
tt.render.sprites = table.deepclone(E:get_template("enemy_mega_boss_dragon_kr4_012").render.sprites)

for _, fx in ipairs({{"dragon_camouflage_grietas", Z_TOWER_BASES, 0.5}, {"dragon_camouflage_iceshards", Z_OBJECTS + 6, 0.5}, {"mega_boss_dragon_explotion", Z_OBJECTS + 8, 0.18}, {"mega_boss_dragon_proyectile_smoke", Z_OBJECTS + 8, 0.5}, {"viking_boss_dragon_breath_floor", Z_DECALS, 0.5}, {"viking_boss_dragon_breath_hits", Z_OBJECTS + 1, 0.5}, {"spawn", Z_OBJECTS + 1, 0.16}}) do
	tt = E:register_t("fx_kr4_012_" .. fx[1], "fx")
	tt.render.sprites[1].name = "stage_kr4_012_" .. fx[1]
	tt.render.sprites[1].z = fx[2]
	tt.render.sprites[1].anchor.y = fx[3]
end

tt = E:register_t("decal_kr4_012_traffic", "decal_scripted")
tt.render.sprites[1].prefix = "stage_kr4_012_traffic"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor.y = 0.2
tt.main_script.update = function(this, store)
	while true do
		U.y_wait_unconditional(store, math.random(5, 10))
		U.y_animation_play_default(this, "signs" .. math.random(1, 3), nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end

tt = E:register_t("decal_kr4_012_shell", "decal_static")
tt.render.sprites[1].name = "mega_boss_dragon_proyectile"
tt.render.sprites[1].anchor.x = 0
tt.render.sprites[1].z = Z_BULLETS

tt = E:register_t("decal_kr4_012_cannon", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_click = false
tt.ui.can_select = false
tt.ui.click_rect = V.r(-60, -18, 120, 135)
tt.cooldown = 30
tt.action_time = 0.4
tt.hit_time = 0.35
for i = 1, 9 do
	local sprite = E:clone_c("sprite")
	sprite.prefix = "stage_kr4_012_cannon_" .. i
	sprite.name = "loopready"
	sprite.anchor = V.v(0.5, 0.2)
	sprite.z = Z_OBJECTS + 2
	tt.render.sprites[i] = sprite
end

tt.main_script.update = function(this, store)
	local boss = store.entities[this.boss_id]
	local left = this.id == boss.left_cannon_id
	U.y_ease_key(store, this.pos, "y", this.pos.y, this.pos.y - 800, 0.8, "quad-in")

	local function final_shot()
		return boss.hits >= boss.max_hits - 1
	end

	while not boss.health.dead do
		U.animation_start_default(this, "loopready", nil, store.tick_ts, true)
		this.ui.can_click = not final_shot()
		while not this.ui.clicked and not final_shot() do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		local forced = final_shot()
		if forced then
			if left then
				S:queue("stage_kr4_012_goblincannon_explodes")
				SU.insert_sprite(store, "fx_kr4_012_mega_boss_dragon_explotion", V.v(this.pos.x, this.pos.y + 42))
				U.y_animation_play_default(this, "dead", nil, store.tick_ts)
				U.animation_start_default(this, "loopdead", nil, store.tick_ts, true)
				return
			end
			U.y_wait_unconditional(store, 1.2)
		end
		S:queue("stage_kr4_012_goblincannon_drop")
		U.animation_start_default(this, "startcharge", nil, store.tick_ts, false)
		U.y_wait_unconditional(store, this.action_time)
		S:queue("stage_kr4_012_goblincannon_fire")
		U.animation_start_default(this, "shoot", nil, store.tick_ts, false)
		local start = V.v(this.pos.x + (left and 30 or -30), this.pos.y + 80)
		local hit = V.v(boss.pos.x, boss.pos.y + 45)
		local shell = SU.insert_sprite(store, "decal_kr4_012_shell", start)
		shell.render.sprites[1].r = V.angleTo(hit.x - start.x, hit.y - start.y)
		U.y_ease_keys(store, {shell.pos, shell.pos}, {"x", "y"}, {start.x, start.y}, {hit.x, hit.y}, this.hit_time)
		simulation:queue_remove_entity(shell)
		SU.insert_sprite(store, "fx_kr4_012_mega_boss_dragon_explotion", hit)
		SU.insert_sprite(store, "fx_kr4_012_mega_boss_dragon_proyectile_smoke", V.v(hit.x, hit.y + 18))
		if forced or not final_shot() then
			boss.hits = boss.hits + 1
			local damage = forced and boss.health.hp_max or math.ceil(boss.health.hp_max / boss.max_hits)
			U.queue_damage(store, E.assign_damage(DAMAGE_TRUE, damage, this.id, boss.id))
		end
		if forced then
			return
		end
		if not final_shot() then
			U.animation_start_default(this, "loopcharge", nil, store.tick_ts, true)
			if not U.y_wait_conditional(store, this.cooldown - U.fts(28), final_shot) then
				U.y_animation_play_default(this, "endcharge", nil, store.tick_ts)
			end
		end
	end
end
