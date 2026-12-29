local E = require("entity_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_025_master", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.can_click = false
tt.ui.click_rect = V.r(-32, -12, 64, 75)
tt.render.sprites[1].prefix = "achievement_shaolin_master"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor.y = 0.15
tt.render.sprites[1].hidden = true
tt.main_script.update = function(this, store)
	for _, pos in ipairs({V.v(425, 32), V.v(485, 704), V.v(156, 270)}) do
		U.y_wait_unconditional(store, 3)
		this.pos = pos
		this.render.sprites[1].hidden = false
		U.y_animation_play_default(this, "in", nil, store.tick_ts)
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		this.ui.can_click = true
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.clicked = nil
		this.ui.can_click = false
		S:queue("stage_kr4_025_followthemaster")
		U.y_animation_play_default(this, "action", nil, store.tick_ts)
		U.y_animation_play_default(this, "out", nil, store.tick_ts)
		this.render.sprites[1].hidden = true
	end
	simulation:queue_remove_entity(this)
end
