local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local scripts = require("game_scripts")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_026_dragon", "decal_scripted")
tt.render.sprites = table.deepclone(E:get_template("enemy_dragon_king").render.sprites)
tt.main_script.update = scripts.enemy_dragon_king.intro
tt.water_waves = {
	[3] = true,
	[4] = true,
	[8] = true,
	[9] = true,
	[13] = true,
	[15] = true
}
tt.targets = {{1, 95}, {2, 117}, {3, 35}, {3, 112}}
tt.next_target = 1
tt.next_spit = 0
E:add_comps(tt, "taunts")
tt.taunts.shoutbox = {
	tail = "side-left",
	border_color = {175, 50, 36, 255}
}
for key, count in pairs({
	INTRO = 2,
	BATTLE = 5,
	BOSSFIGHT = 1
}) do
	local set = E:clone_c("taunt_set")
	set.format = key == "BOSSFIGHT" and "ENEMY_DRAGON_KING_BOSSFIGHT_START_%d" or "ENEMY_DRAGON_KING_" .. key .. "_TAUNT_%d"
	set.end_idx = count
	tt.taunts.sets[key] = set
end

tt = E:register_t("fx_kr4_026_splash", "fx")
tt.render.sprites[1].name = "dragon_king_boss_death_water_fx_run"
tt.render.sprites[1].anchor.y = 0.18

tt = E:register_t("fx_kr4_026_trail", "fx")
tt.render.sprites[1].name = "dragon_king_boss_particle_run"

tt = E:register_t("fx_kr4_026_waterball", "decal_scripted")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "dragon_king_boss_projectile"
tt.render.sprites[1].z = Z_EFFECTS
tt.main_script.update = function(this, store)
	local start = V.vclone(this.pos)
	local dx, dy = this.destination.x - start.x, this.destination.y - start.y
	local duration = math.sqrt(dx * dx + dy * dy) / 520
	local ts = store.tick_ts
	while store.tick_ts - ts < duration do
		local t = (store.tick_ts - ts) / duration
		this.pos.x = start.x + dx * t
		this.pos.y = start.y + dy * t + 240 * t * (1 - t)
		SU.insert_sprite(store, "fx_kr4_026_trail", this.pos)
		U.y_wait_unconditional(store, 0.02)
	end
	S:queue("stage_kr4_026_dragonking_waterballsplash")
	SU.insert_sprite(store, "fx_kr4_026_splash", this.destination)
	SU.insert_sprite(store, "decal_kr4_026_pool", this.destination)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_026_pool", "decal_scripted")
local pools = {{0.7, 1}, {0.5, 0.7}, {0.6, 0.8}}
for i, cfg in ipairs(pools) do
	local s = E:clone_c("sprite")
	s.name = "dragon_king_boss_water_pool"
	s.animated = false
	s.z = Z_DECALS + 1
	s.scale = V.v(cfg[1], cfg[1])
	s.alpha = 0
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	local ts = store.tick_ts
	local tick = ts
	this.render.sprites[2].offset = V.v(math.random(2) == 1 and 34 or 18, 0)
	this.render.sprites[3].offset = V.v(math.random(2) == 1 and 38 or 22, 35)
	while store.tick_ts - ts < 8.4 do
		for i, s in ipairs(this.render.sprites) do
			local t = store.tick_ts - ts - (i - 1) * 0.2
			local progress = math.max(0, math.min(1, t / 0.3))
			local scale = pools[i][1] + (pools[i][2] - pools[i][1]) * progress
			s.scale.x, s.scale.y = scale, scale
			s.alpha = 255 * math.max(0, math.min(progress, (8 - t) / 0.3))
		end
		if store.tick_ts >= tick and tick < ts + 8 then
			tick = tick + 0.2
			local enemies = U.find_enemies_in_range(store, this.pos, 0, 60, 0, F_FLYING)
			if enemies then
				for _, enemy in ipairs(enemies) do
					if enemy.wet_until then
						enemy.wet_until = tick
						enemy.pool_id = this.id
					end
				end
			end
		end
		coroutine.yield()
	end
	simulation:queue_remove_entity(this)
end
