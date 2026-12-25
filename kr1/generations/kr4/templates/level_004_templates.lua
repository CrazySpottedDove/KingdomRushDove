local E = require("entity_db")
local P = require("path_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")
local km = require("lib.klua.macros")
local simulation = require("simulation")

local v = V.v
local schedule = {
	[GAME_MODE_CAMPAIGN] = {
		{2, 8, "Bruiser2", 4, {{"bruiser", 1, 1}, {"bruiser", 1, 2}}},
		{3, 7, "DK", 4},
		{3, 8, "Kremling", 1},
		{4, 8, "IJ", 4, nil, false},
		{5, 3, "Bruiser2Warhammer1", 4, {{"bruiser", 1, 1}, {"bruiser", 1, 2}, {"warhammer", 1, 3}}},
		{8, 6, "Bruiser2Warhammer1", 4, {{"bruiser", 2, 1}, {"bruiser", 2, 2}, {"warhammer", 2, 3}}},
		{8, 9, "Warhammer3", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 3}, {"warhammer", 2, 2}}},
		{8, 24, "Warhammer3", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}, {"warhammer", 2, 3}}},
		{9, 6, "Warhammer3", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 3}, {"warhammer", 2, 2}}},
		{9, 15, "Warhammer3", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}, {"warhammer", 2, 3}}},
		{9, 24, "Warhammer3", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}, {"warhammer", 2, 2}}},
		{9, 27, "Warhammer3", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}, {"warhammer", 2, 3}}},
		{11, 3, "Bruiser2Warhammer1", 4, {{"bruiser", 1, 1}, {"bruiser", 1, 2}, {"warhammer", 1, 3}}},
		{11, 8, "Bruiser2Warhammer1", 4, {{"bruiser", 1, 1}, {"bruiser", 1, 2}, {"warhammer", 1, 3}}},
		{11, 18, "Warhammer2", 4, {{"warhammer", 1, 1}, {"warhammer", 1, 2}}},
		{11, 23, "Warhammer2", 4, {{"warhammer", 1, 1}, {"warhammer", 1, 2}}},
		{12, 10, "Warhammer3", 4, {{"warhammer", 1, 1}, {"warhammer", 1, 2}, {"warhammer", 1, 3}}},
		{12, 15, "Warhammer3", 4, {{"warhammer", 1, 1}, {"warhammer", 1, 2}, {"warhammer", 1, 3}}},
		{12, 45, "Warhammer3", 4, {{"warhammer", 1, 1}, {"warhammer", 1, 2}, {"warhammer", 1, 3}}},
		{12, 50, "Warhammer3", 4, {{"warhammer", 1, 1}, {"warhammer", 1, 2}, {"warhammer", 1, 3}}},
		{12, 55, "Warhammer3", 4, {{"warhammer", 1, 1}, {"warhammer", 1, 2}, {"warhammer", 1, 3}}}
	},
	[GAME_MODE_HEROIC] = {
		{2, 15, "Bruiser2", 4, {{"bruiser", 2, 1}, {"bruiser", 2, 2}}},
		{3, 2, "Bruiser2", 4, {{"bruiser", 2, 1}, {"bruiser", 2, 2}}},
		{3, 3, "Bruiser2", 4, {{"bruiser", 2, 1}, {"bruiser", 2, 2}}},
		{4, 2, "Bruiser2", 4, {{"bruiser", 2, 1}, {"bruiser", 2, 2}}},
		{4, 3, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{4, 25, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{4, 26, "Bruiser2", 4, {{"bruiser", 2, 1}, {"bruiser", 2, 2}}},
		{4, 50, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{4, 51, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{4, 85, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{4, 86, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{5, 10, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{5, 12, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{5, 14, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{5, 25, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{5, 27, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{5, 29, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{5, 40, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{5, 42, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{5, 44, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{5, 46, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 10, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 11, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 12, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 25, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 26, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 27, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 40, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 41, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 42, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 55, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 56, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 57, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{6, 58, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}}
	},
	[GAME_MODE_IRON] = {
		{1, 80, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 93, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 106, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 119, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 132, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 145, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 158, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 171, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 184, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 197, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 210, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 223, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 236, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 249, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 262, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 275, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 288, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 301, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}},
		{1, 314, "Warhammer2", 4, {{"warhammer", 2, 1}, {"warhammer", 2, 2}}}
	}
}

local rail = {
	v(343.5, 650.9),
	v(408.5, 632.2),
	v(457.4, 617.7),
	v(505.6, 613.6),
	v(554.5, 610.8),
	v(602.7, 612.4),
	v(651.6, 626.5),
	v(699.7, 658.4),
	v(1109.7, 45.6),
	v(1063.2, 55.7),
	v(1015.9, 48.8),
	v(969.3, 43.6),
	v(922.8, 56.5),
	v(875.5, 77.4),
	v(828.9, 102.8),
	v(781.6, 151.1),
	v(735, 184.2),
	v(688.5, 192.2),
	v(641.2, 191.4),
	v(581.8, 205.5)
}
local riders = {
	bruiser = "enemy_bruiser",
	warhammer = "enemy_warhammer_guard"
}
local fall_animations = {
	Bruiser2 = true,
	Bruiser2Warhammer1 = true,
	Warhammer2 = true,
	Warhammer3 = true
}
local rider_node = 120

-- 图集原始画布及车轮中心：行驶 168x130，坠毁 331x417。
-- 坠毁帧本身已动画化完整落体；首帧车轮中心 (271,167)，
-- 第15帧落地阴影中心 (76,340)。按原始图集的 ref_scale 换算世界坐标。
local cart_ref_scale = 0.71111111111111
local cart_contacts = {
	side = v(81, 75),
	up = v(84, 78),
	down = v(87, 77)
}
local fall_start = v(271, 167)
local fall_landing = v(76, 340)

---@param this table
---@param direction string
---@param timestamp number
---@param loop boolean
---@param flip boolean
local function animate_cart(this, direction, timestamp, loop, flip)
	for layer = 1, 2 do
		local name = "stage_kr4_004_cart" .. layer .. "_" .. direction .. this.cart
		U.animation_start(this, name, flip, timestamp, loop, layer)
	end
end

-- 保持两层图像共享同一锚点；镜像仅反转素材自身的飞行方向。
local function start_cart_fall(this, direction, flip, moving_left, timestamp, screen_scale)
	local scale = cart_ref_scale * screen_scale
	local contact = cart_contacts[direction]
	local offset_x = (contact.x - 84) * scale * (flip and -1 or 1)
	local offset_y = (65 - contact.y) * scale
	local fall_flip = not moving_left

	for _, sprite in ipairs(this.render.sprites) do
		sprite.anchor.x = fall_start.x / 331
		sprite.anchor.y = 1 - fall_start.y / 417
		sprite.offset.x, sprite.offset.y = offset_x, offset_y
	end
	animate_cart(this, "fall", timestamp, false, fall_flip)

	return v(this.pos.x + offset_x + (fall_landing.x - fall_start.x) * scale * (fall_flip and -1 or 1), this.pos.y + offset_y + (fall_start.y - fall_landing.y) * scale)
end

---@param template string
---@param x number
---@param y number
---@param timestamp number
local function cart_effect(template, x, y, timestamp)
	local fx = E:create_entity(template)
	fx.pos = v(x, y)
	fx.render.sprites[1].ts = timestamp
	simulation:queue_insert_entity(fx)
end

local tt = E:register_t("controller_kr4_004_trolley", "decal_scripted")
tt.render = nil

---@param this table
---@param store table
tt.main_script.update = function(this, store)
	local events = schedule[store.level_mode]
	local wave = 0
	local started = 0
	for _, event in ipairs(events) do
		while true do
			if store.wave_group_number ~= wave then
				wave = store.wave_group_number
				started = store.tick_ts
			end
			if wave > event[1] or wave == event[1] and store.tick_ts - started >= event[2] then
				break
			end
			coroutine.yield()
		end

		if wave == event[1] then
			local cart = E:create_entity("decal_kr4_004_trolley")
			cart.pos = V.vclone(rail[1])
			cart.cart = event[3]
			cart.touches = event[4]
			cart.riders = event[5]
			cart.ui.can_click = event[6] ~= false
			store.level.pending_trolleys = store.level.pending_trolleys + 1
			simulation:queue_insert_entity(cart)
		end
	end
	store.level.trolley_schedule_finished = true
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_004_trolley", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-58, -26, 116, 70)
tt.render.sprites[1].name = "stage_kr4_004_cart1_sideWarhammer3"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].draw_order = 1
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "stage_kr4_004_cart2_sideWarhammer3"
tt.render.sprites[2].animated = true
tt.render.sprites[2].z = Z_OBJECTS
tt.render.sprites[2].draw_order = 2

---@param this table
---@param store table
tt.main_script.remove = function(this, store)
	store.level.pending_trolleys = store.level.pending_trolleys - 1
	return true
end

---@param this table
---@param store table
tt.main_script.update = function(this, store)
	local clicks = 0
	local can_click = this.ui.can_click
	local direction, flip, moving_left = "side", false, false
	for _, sprite in ipairs(this.render.sprites) do
		sprite.ts = store.tick_ts
	end
	S:queue("trolley_loop_kr4_004")

	for i = 2, #rail do
		local from, to = rail[i - 1], rail[i]
		if i == 9 then
			this.ui.can_click = false
			this.ui.clicked = nil
			-- 彩蛋车不运送敌兵，不进入下方轨道或出兵流程。
			if not this.riders then
				S:queue("trolley_loopend_kr4_004")
				simulation:queue_remove_entity(this)
				return
			end
			for _, sprite in ipairs(this.render.sprites) do
				sprite.hidden = true
			end
			U.y_wait(store, 0.12)
			for _, sprite in ipairs(this.render.sprites) do
				sprite.hidden = false
			end
			this.ui.can_click = can_click
			this.pos.x, this.pos.y = to.x, to.y
		else
			local dx, dy = to.x - from.x, to.y - from.y
			direction = math.abs(dy) > math.abs(dx) * 0.55 and (dy > 0 and "up" or "down") or "side"
			moving_left = dx < 0
			flip = moving_left
			local duration = km.clamp(0.35, 1.35, V.len(dx, dy) / 210)
			local started = store.tick_ts
			animate_cart(this, direction, started, true, flip)

			while store.tick_ts - started < duration do
				local fraction = (store.tick_ts - started) / duration
				this.pos.x, this.pos.y = from.x + dx * fraction, from.y + dy * fraction

				if this.ui.can_click and this.ui.clicked then
					this.ui.clicked = nil
					clicks = clicks + 1
					cart_effect("fx_kr4_004_trolley_hit", this.pos.x, this.pos.y + 18, store.tick_ts)
					S:queue(math.random() < 0.5 and "trolley_hit_1_kr4_004" or "trolley_hit_2_kr4_004")
					if clicks == this.touches then
						this.ui.can_click = false
						S:queue("trolley_crash_kr4_004")
						cart_effect("fx_kr4_004_trolley_explosion", this.pos.x, this.pos.y, store.tick_ts)
						if fall_animations[this.cart] then
							start_cart_fall(this, direction, flip, moving_left, store.tick_ts, store.screen_scale)
							U.y_animation_wait(this, 1)
						end
						simulation:queue_remove_entity(this)
						return
					end
				end

				coroutine.yield()
			end
			this.pos.x, this.pos.y = to.x, to.y
		end
	end

	this.ui.can_click = false
	this.ui.clicked = nil
	local landing = start_cart_fall(this, direction, flip, moving_left, store.tick_ts, store.screen_scale)
	-- 第15帧出现落地烟尘；原生素材自带位移，不再叠加第二段抛物线。
	U.y_wait(store, fts(15))
	S:queue("trolley_loopend_kr4_004")

	for _, rider in ipairs(this.riders) do
		local enemy = E:create_entity(riders[rider[1]])
		enemy.pos = V.vclone(landing)
		enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = rider[2], rider[3], rider_node
		enemy.motion.forced_waypoint = V.vclone(P:node_pos(rider[2], rider[3], rider_node))
		simulation:queue_insert_entity(enemy)
	end

	U.y_animation_wait(this, 1)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("fx_kr4_004_trolley_hit", "fx")
tt.render.sprites[1].name = "stage_kr4_004_stage_3_cart_poke_effect_run"
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = E:register_t("fx_kr4_004_trolley_explosion", "fx")
tt.render.sprites[1].name = "stage_kr4_004_cart_explotion"
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = E:register_t("decal_kr4_004_trolley_explosion", "decal_tween")
tt.render.sprites[1].name = "stage_kr4_004_cart_explotionDecal"
tt.render.sprites[1].z = Z_DECALS
tt.tween.props[1].keys = {{1.5, 255}, {4, 0}}

tt = E:register_t("decal_kr4_004_mole", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.can_click = false
tt.ui.click_rect = V.r(-16, 2, 32, 46)
tt.render.sprites[1].name = "Stage3_mole_layer1_0001"
tt.render.sprites[1].animated = false
tt.render.sprites[1].anchor = v(0.5, 0.21)
tt.render.sprites[1].z = Z_DECALS
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "stage_kr4_004_mole2_jump"
tt.render.sprites[2].anchor = v(0.5, 0.21)
tt.render.sprites[2].hidden = true
tt.render.sprites[2].z = Z_OBJECTS

---@param this table
---@param store table
tt.main_script.update = function(this, store)
	local sprite = this.render.sprites[2]
	while true do
		U.y_wait_unconditional(store, math.random(12, 48))
		sprite.hidden = false
		U.animation_start_once_specific_no_flip(this, "stage_kr4_004_mole2_jump", store.tick_ts, 2)

		this.ui.can_click = true
		while not U.animation_finished(this, 2) do
			coroutine.yield()
		end

		this.ui.can_click = false
		if this.ui.clicked then
			this.ui.clicked = nil
			S:queue("mole_hit_kr4_004")
			U.y_animation_play_once_specific_no_flip(this, "stage_kr4_004_mole2_hit", store.tick_ts, 2)
		end
		sprite.hidden = true
	end
end
