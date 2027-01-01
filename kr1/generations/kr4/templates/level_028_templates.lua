local E = require("entity_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_028_gill_man", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.can_click = false
tt.ui.click_rect = V.r(-70, -45, 140, 90)
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix = "stage_27_gill_man_all_layer" .. i
	s.name = "idle"
	s.z = Z_DECALS + 1
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	while true do
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		U.y_wait_unconditional(store, math.random(5, 10))
		U.y_animation_play_default(this, "prep", nil, store.tick_ts)
		S:queue("stage_kr4_028_girl_drinking")
		U.animation_start_default(this, "drink", nil, store.tick_ts, true)
		U.y_wait_unconditional(store, 2)
		U.y_animation_play_default(this, "back", nil, store.tick_ts)
		S:queue("stage_kr4_028_gillman_appear")
		U.y_animation_play_default(this, "sale", nil, store.tick_ts)
		U.animation_start_default(this, "loop", nil, store.tick_ts, true)
		this.ui.can_click = true
		U.y_wait(store, 3, function()
			return this.ui.clicked
		end)
		this.ui.can_click = false
		if this.ui.clicked then
			S:queue("stage_kr4_028_gillman_jump")
			U.y_animation_play_default(this, "attack", nil, store.tick_ts)
			simulation:queue_remove_entity(this)
			return
		end
		U.y_animation_play_default(this, "hide", nil, store.tick_ts)
	end
end
