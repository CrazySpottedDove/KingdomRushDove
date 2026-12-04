local E = require("entity_db")
local U = require("utils")
local V = require("lib.klua.vector")

local tt = E:register_t("decal_stage_kr4_003_armadillo", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.click_rect = V.r(-32, -12, 64, 56)
tt.render.sprites[1].name = "stage_2_armadillo_idle"
tt.render.sprites[1].animated = true
tt.render.sprites[1].anchor = V.v(0.5, 0.18)
tt.render.sprites[1].z = Z_OBJECTS
tt.click_animation = {"stage_2_armadillo_toBall", "stage_2_armadillo_toIdle"}
tt.loop_animation = "stage_2_armadillo_idle"

---@param this table
---@param store table
tt.main_script.update = function(this, store)
	U.animation_start_default(this, this.loop_animation, nil, store.tick_ts, true)
	this.turned_to_ball = false
	local last_ts = store.tick_ts
	local origin_x = this.pos.x
	local next_walk_duration = math.random(4, 8)
	while not this.turned_to_ball do
		if store.tick_ts - last_ts > next_walk_duration then
			last_ts = store.tick_ts
			next_walk_duration = math.random(4, 8)
			U.animation_start_default(this, "stage_2_armadillo_walk", nil, store.tick_ts, true)
			local duration = 1.2
			while store.tick_ts - last_ts < duration do
				local t = (store.tick_ts - last_ts) / duration
				local factor = this.render.sprites[1].flip_x and (1 - t) or t
				this.pos.x = origin_x + factor * 12
				coroutine.yield()
			end
			this.render.sprites[1].flip_x = not this.render.sprites[1].flip_x
			U.animation_start_default(this, this.loop_animation, nil, store.tick_ts, true)
			this.ui.clicked = nil
		end
		if this.ui.clicked then
			this.ui.clicked = nil
			local index = math.random(1, #this.click_animation)
			U.y_animation_play_default(this, this.click_animation[index], nil, store.tick_ts)
			if index == 1 then
				this.turned_to_ball = true
				this.loop_animation = "stage_2_armadillo_idleBall"
			end
			U.animation_start_default(this, this.loop_animation, nil, store.tick_ts, true)
		end

		coroutine.yield()
	end
end
