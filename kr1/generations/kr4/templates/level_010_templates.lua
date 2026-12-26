local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local function leave_hut(this, store)
	local body, shadow = this.render.sprites[1], this.render.sprites[2]
	local bans, body_z, shadow_z = this.vis.bans, body.z, shadow.z
	this.vis.bans = F_ALL
	this.health_bar.hidden = true
	body.z, shadow.z = Z_OBJECTS - 1, Z_OBJECTS - 2
	U.animation_start(this, "walk", false, store.tick_ts, true, 1, true)
	U.set_destination(this, V.v(805, 597))
	while not U.walk(this, store.tick_length) do
		coroutine.yield()
	end
	body.z, shadow.z = body_z, shadow_z
	this.vis.bans = bans
	this.health_bar.hidden = false
	this.motion.forced_waypoint = P:node_pos(this.nav_path.pi, this.nav_path.spi, this.nav_path.ni)
	this.main_script.update = E:get_template(this.template_name).main_script.update
	this.main_script.update(this, store)
end

local tt = E:register_t("decal_kr4_010_hodor", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-30, -10, 65, 66)
tt.render.sprites[1].prefix = "stage_kr4_010_hodor"
tt.render.sprites[1].anchor.y = 0.34
tt.render.sprites[1].z = Z_DECALS
tt.main_script.update = function(this, store)
	this.ui.can_click = true
	local sprite = this.render.sprites[1]
	for i = 1, 16 do
		while not this.ui.clicked do
			if not sprite.loop and U.animation_finished_default(this) then
				U.animation_start_default(this, i <= 8 and "idle" or "idle2", nil, store.tick_ts, true)
			end
			coroutine.yield()
		end
		this.ui.clicked = nil
		if i == 16 then
			break
		end
		S:queue("stage_kr4_010_holdthedoor_doorhit")
		if i == 8 then
			S:queue("stage_kr4_010_holdthedoor_doorbreak")
		end
		U.animation_start_once_specific_no_flip(this, i < 8 and "tap1" or i == 8 and "tap2" or "tap3", store.tick_ts, 1)
	end
	this.ui.can_click = false
	store.level.releasing_draugr = true
	S:queue("stage_kr4_010_holdthedoor_doorfall")
	U.y_animation_play_once_specific_no_flip(this, "end", store.tick_ts, 1)
	S:queue("stage_kr4_010_holdthedoor_zombies")
	for i = 1, 8 do
		local enemy = E:create_entity("enemy_draugr_gold")
		enemy.pos = V.v(this.pos.x - 53, this.pos.y + 32)
		enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = 3, (i - 1) % 3 + 1, 70
		enemy.main_script.update = leave_hut
		simulation:queue_insert_entity(enemy)
		U.y_wait_unconditional(store, 0.65)
	end
	store.level.releasing_draugr = false
end

local weapons = {{
	name = "viking_boss_arrow",
	slope = 0.24,
	anchor_y = 0.5
}, {
	name = "viking_boss_axe",
	slope = 0.55,
	anchor_y = 0.2
}, {
	name = "viking_boss_spear",
	slope = -0.35,
	anchor_y = 0.1
}}
local damage_type = bit.bor(DAMAGE_TRUE, DAMAGE_EXPLOSION, DAMAGE_FX_EXPLODE)

tt = E:register_t("decal_kr4_010_strike", "decal_scripted")
tt.render.sprites[1].name = "viking_boss_power_shadows"
tt.render.sprites[1].animated = false
tt.render.sprites[1].alpha = 180
tt.render.sprites[1].z = Z_DECALS
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].hidden = true
tt.render.sprites[2].anchor.x = 0
tt.render.sprites[2].z = Z_BULLETS
tt.main_script.update = function(this, store)
	local shadow, sprite = this.render.sprites[1], this.render.sprites[2]
	local weapon = this.weapon
	U.y_wait_unconditional(store, this.delay)
	local height = math.max(store.visible_coords.top - this.pos.y, 0) + 60
	sprite.r = math.atan2(1, weapon.slope)
	S:queue("stage_kr4_010_weapon_release")
	sprite.hidden = false
	U.y_ease_keys(store, {sprite.offset, sprite.offset}, {"x", "y"}, {height * weapon.slope, height}, {0, 0}, 0.4)

	shadow.hidden = true
	sprite.animated = true
	sprite.r = 0
	sprite.anchor = V.v(0.5, weapon.anchor_y)
	sprite.z = Z_OBJECTS
	U.animation_start_once_specific_no_flip(this, "stage_kr4_010_" .. weapon.name .. "_decal_run", store.tick_ts, 2)
	local targets = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 80, 0, F_FLYING)
	if targets then
		for _, target in ipairs(targets) do
			U.queue_damage(store, E.assign_damage(damage_type, 80, this.source_id, target.id))
		end
	end
	U.y_animation_wait_specific(this, 2)
	U.y_wait_unconditional(store, 0.3)
	U.y_ease_key(store, sprite, "alpha", 255, 0, 0.2)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_010_stairs", "decal")
tt.render.sprites[1].prefix = "stage_kr4_010_viking_boss_stairs"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].loop = false
tt.render.sprites[1].anchor.y = 0
tt.render.sprites[1].z = Z_OBJECTS_COVERS

tt = E:register_t("decal_kr4_010_viking", "decal_scripted")
E:add_comps(tt, "taunts")
tt.taunts.offset = V.v(0, -8)
tt.taunts.shoutbox = {
	tail = "top",
	dialog = {255, 153, 0, 255},
	bg_color = {0, 0, 0, 255},
	duration = tt.taunts.duration
}
tt.taunts.sets.battle = E:clone_c("taunt_set")
tt.taunts.sets.battle.format = "ENEMY_VIKING_BOSS_TAUNT_%d"
tt.taunts.sets.battle.end_idx = 6
tt.render.sprites[1].prefix = "stage_kr4_010_viking_boss"
tt.render.sprites[1].anchor.y = 0.136
tt.main_script.update = function(this, store)
	while store.wave_group_number < 2 do
		coroutine.yield()
	end
	while not store.waves_finished do
		local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 1e99, 0, F_FLYING)
		if soldiers then
			local cluster = {}
			for _, soldier in ipairs(table.random_order(soldiers)) do
				local near = U.find_soldiers_in_range(soldiers, soldier.pos, 0, 120, 0, F_FLYING)
				if #near > #cluster then
					cluster = near
				end
			end
			local x, y = 0, 0
			for _, soldier in ipairs(cluster) do
				x, y = x + soldier.pos.x, y + soldier.pos.y
			end
			x, y = x / #cluster, y / #cluster

			U.animation_start_once_specific_no_flip(this, "attack", store.tick_ts, 1)
			for i = 1, math.random(4, 7) do
				local pos = V.v(x + math.random(-70, 70), y + math.random(-45, 45))
				local strike = SU.insert_sprite(store, "decal_kr4_010_strike", pos)
				strike.source_id = this.id
				strike.weapon = table.random(weapons)
				strike.render.sprites[2].name = strike.weapon.name
				strike.delay = 0.45 + (i - 1) * 0.12
			end
			U.y_animation_wait_default(this)
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			U.y_wait_unconditional(store, math.random(20, 25))
		else
			U.y_wait_unconditional(store, 2)
		end
	end
end
