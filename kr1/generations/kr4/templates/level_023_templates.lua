local E = require("entity_db")
local P = require("path_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_023_queen", "decal")
tt.render.sprites = table.deepclone(E:get_template("enemy_winter_queen").render.sprites)

for i = 1, 6 do
	tt.render.sprites[i].name = "throne"
end
E:add_comps(tt, "taunts")
tt.taunts.duration = 2.5
tt.taunts.shoutbox = {
	tail = "side-left",
	border_color = {56, 117, 188, 255}
}
for key, count in pairs({
	INTRO = 2,
	BATTLE = 5,
	BOSSFIGHT = 1
}) do
	local set = E:clone_c("taunt_set")
	set.format = key == "BOSSFIGHT" and "ENEMY_WINTER_QUEEN_BOSSFIGHT_START_%d" or "ENEMY_WINTER_QUEEN_" .. key .. "_TAUNT_%d"
	set.end_idx = count
	tt.taunts.sets[key] = set
end

tt = E:register_t("mod_kr4_023_freeze", "mod_svell_druid_tower_frost")

tt = E:register_t("fx_kr4_023_freeze", "fx")
tt.render.sprites[1].name = "stage_kr4_023_winter_queen_freeze_run"

tt = E:register_t("fx_kr4_023_icecube", "fx")
tt.render.sprites[1].name = "stage_kr4_023_winter_queen_icecube_run"
tt.render.sprites[1].anchor.y = 0.245

tt = E:register_t("fx_kr4_023_awake_flash", "fx_screen_white_flash")
tt.tween.props[1].keys = {{0, 0}, {0.1, 255}, {0.3, 0}, {0.4, 255}, {0.6, 0}, {0.7, 255}, {0.73, 255}, {0.9, 0}}

tt = E:register_t("fx_kr4_023_ice_explotion", "fx")
tt.render.sprites[1].name = "stage_kr4_023_stage_22_ice_explotion_run"

tt = E:register_t("decal_kr4_023_goblins", "decal_scripted")
for i, name in ipairs({"goblin1", "goblin2_layer1", "goblin2_layer2"}) do
	local s = E:clone_c("sprite")
	s.prefix = "stage_kr4_023_stage_22_modes_" .. name
	s.name = "idle"
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	while true do
		U.y_wait_unconditional(store, math.random(4, 9))
		U.animation_start_default(this, "run", nil, store.tick_ts, false)
		while not U.animation_finished(this, 2) do
			coroutine.yield()
		end
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
	end
end

tt = E:register_t("decal_kr4_023_skier", "decal")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-22, -6, 44, 46)
tt.render.sprites[1].prefix = "stage_kr4_023_achievement_ski_yeti_ski"
tt.render.sprites[1].name = "walkDown"
tt.render.sprites[1].anchor.y = 0.139
tt.render.sprites[1].z = Z_OBJECTS

local function advance(path, pos, node, distance)
	while node < #path do
		local dest = path[node + 1]
		local remaining = pos:dist(dest)
		if remaining > distance then
			local ratio = distance / remaining
			pos.x = pos.x + (dest.x - pos.x) * ratio
			pos.y = pos.y + (dest.y - pos.y) * ratio
			break
		end
		pos:copy(dest)
		distance = distance - remaining
		node = node + 1
	end
	return node
end

tt = E:register_t("decal_kr4_023_yeti", "decal_scripted")
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix = "stage_kr4_023_achievement_ski_yeti_yeti_layer" .. i
	s.name = "walk"
	s.anchor.y = 0.085
	s.z = Z_OBJECTS
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	local path = P:path(6)
	local speed = 170
	while not store.waves_finished do
		local ski = SU.insert_sprite(store, "decal_kr4_023_skier", path[1])
		local sprite = ski.render.sprites[1]
		local skier_node, yeti_node = 1, 1
		local start = store.tick_ts + 100 / speed
		while yeti_node < #path and not ski.ui.clicked do
			local step = speed * store.tick_length
			if skier_node < #path then
				skier_node = advance(path, ski.pos, skier_node, step)
				local a, b = path[skier_node], path[math.min(skier_node + 1, #path)]
				local dx, dy = b.x - a.x, b.y - a.y
				sprite.flip_x = dx < 0
				sprite.name = -dy > math.abs(dx) * 2 and "walkDown" or -dy > math.abs(dx) * 0.5 and "walkQuarter" or "walk"
			end
			if store.tick_ts >= start then
				yeti_node = advance(path, this.pos, yeti_node, step)
				local flip = path[math.min(yeti_node + 1, #path)].x < path[yeti_node].x
				this.render.sprites[1].flip_x = flip
				this.render.sprites[2].flip_x = flip
			end
			coroutine.yield()
		end
		if ski.ui.clicked then
			ski.ui.can_click = false
			sprite.name = sprite.name:gsub("^walk", "idle")
			local flip = this.pos.x > ski.pos.x
			local grab = V.v(ski.pos.x + (flip and 29 or -29), ski.pos.y)
			U.animation_start_default(this, "walk", flip, store.tick_ts, true)
			local approach = {this.pos, grab}
			while advance(approach, this.pos, 1, speed * store.tick_length) == 1 do
				coroutine.yield()
			end
			local ts = store.tick_ts
			U.animation_start_default(this, "eat", flip, ts, false)
			while (store.tick_ts - ts) * FPS <= 6 do
				coroutine.yield()
			end
			sprite.hidden = true
			simulation:queue_remove_entity(ski)
			U.y_animation_wait_default(this)
			SU.fade_out_entity(store, this, 0, 0.5)
			this.tween.remove = true
			return
		end
		simulation:queue_remove_entity(ski)
		U.y_wait_unconditional(store, 20)
		this.pos:copy(path[1])
	end
	simulation:queue_remove_entity(this)
end
