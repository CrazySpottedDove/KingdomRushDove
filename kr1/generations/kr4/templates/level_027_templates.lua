local E = require("entity_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_027_paper", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-10, 25, 36, 28)
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "stage_26_paper_0001"
tt.render.sprites[1].anchor.y = 0.228
tt.main_script.update = function(this, store)
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.can_click = false
	store.level.papers = store.level.papers + 1
	this.render.sprites[1].animated = true
	U.y_animation_play_default(this, "stage_26_paper_run", nil, store.tick_ts)
	SU.fade_out_entity(store, this, 0, 0.5)
	this.tween.remove = true
end

tt = E:register_t("decal_kr4_027_slender", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.can_click = false
tt.ui.click_rect = V.r(-30, -42, 60, 84)
tt.render.sprites[1].prefix = "stage_26_slender_man"
tt.render.sprites[1].name = "appear"
tt.render.sprites[1].hidden = true
tt.main_script.update = function(this, store)
	while store.level.papers < 3 do
		coroutine.yield()
	end
	while not this.ui.clicked do
		U.y_wait_unconditional(store, math.random(5, 15))
		this.render.sprites[1].hidden = false
		this.ui.can_click = true
		U.y_animation_play_default(this, "appear", nil, store.tick_ts)
		U.animation_start_default(this, "loop", nil, store.tick_ts, true)
		U.y_wait(store, 3, function()
			return this.ui.clicked
		end)
		this.ui.can_click = false
		if not this.ui.clicked then
			U.y_animation_play_default(this, "hide", nil, store.tick_ts)
			this.render.sprites[1].hidden = true
		end
	end
	U.y_animation_play_default(this, "goOut", nil, store.tick_ts)
	U.animation_start_default(this, "loopOut", nil, store.tick_ts, true)
	U.y_wait_unconditional(store, 3)
	U.y_animation_play_default(this, "dissapear", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end
