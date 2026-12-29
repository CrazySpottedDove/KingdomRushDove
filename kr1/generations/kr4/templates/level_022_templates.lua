local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")

local tt = E:register_t("decal_kr4_022_the_thing", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-34, -12, 68, 58)
for i = 1, 6 do
	local s = E:clone_c("sprite")
	s.prefix = "stage_kr4_022_achievement_the_thing_layer" .. i
	s.name = "idle"
	s.anchor.y = 0.12
	s.z = Z_DECALS
	tt.render.sprites[i] = s
end
tt.main_script.update = function(this, store)
	local prefix = "stage_kr4_022_thethingachievement_"
	for _, action in ipairs({"sniff", "dig", "bark", "death"}) do
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		if action == "bark" then
			S:queue(prefix .. "dogbarks")
		elseif action == "death" then
			S:queue(prefix .. "tentacles_loopstart")
		end
		U.y_animation_play_default(this, action, nil, store.tick_ts)
	end
	U.animation_start_default(this, "thingLoop", nil, store.tick_ts, true)
	while not this.ui.clicked do
		S:queue(prefix .. "tentacles_loop")
		U.y_wait(store, 2, function()
			return this.ui.clicked
		end)
	end
	this.ui.can_click = false
	S:queue(prefix .. "tentacles_loopend")
	U.y_animation_play_default(this, "thingDeath", nil, store.tick_ts)
	SU.fade_out_entity(store, this, 0, 0.5)
	this.tween.remove = true
end
