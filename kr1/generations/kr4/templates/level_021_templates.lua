local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")

local tt = E:register_t("decal_kr4_021_captain", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-32, -30, 64, 64)
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix = "stage_kr4_021_achievement_find_the_capt_layer" .. i
	s.name = "idle"
	s.loop = false
	s.z = Z_DECALS
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.can_click = false
	S:queue("stage_kr4_021_captainachievement")
	U.y_animation_play_default(this, "run", nil, store.tick_ts)
	SU.fade_out_entity(store, this, 0, 0.5)
	this.tween.remove = true
end
