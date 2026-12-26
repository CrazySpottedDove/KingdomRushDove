local E = require("entity_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")

local tt = E:register_t("decal_kr4_005_loop", "decal_loop")
tt.render.sprites[1].random_ts = 1

tt = E:register_t("decal_kr4_005_brewery", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.click_rect = V.r(-54, -10, 95, 46)
tt.render.sprites[1].name = "stage_kr4_005_moe_idle"
tt.render.sprites[1].anchor = V.v(0.5, 0.5)
tt.render.sprites[1].z = Z_DECALS

tt.main_script.update = function(this, store)
	for drink = 1, 3 do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		local animation = drink < 3 and "stage_kr4_005_moe_pour" or "stage_kr4_005_moe_faint"
		U.animation_start_once_specific_no_flip(this, animation, store.tick_ts, 1)
		S:queue("stage_kr4_005_moe_pourbeer")
		U.y_wait_unconditional(store, 1.4)
		S:queue(drink < 3 and "stage_kr4_005_barney_drinkandburp" or "stage_kr4_005_barney_drinkandfall")
		U.y_animation_wait_specific(this, 1)
		if drink < 3 then
			U.animation_start_once_specific_no_flip(this, "stage_kr4_005_moe_idle", store.tick_ts, 1)
			this.ui.can_click = true
		end
	end
	U.animation_start_once_specific_no_flip(this, "stage_kr4_005_moe_passed_out", store.tick_ts, 1)
end
