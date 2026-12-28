local E = require("entity_db")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_020_frogger", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-18, -6, 36, 30)
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "stage_kr4_020_Stage_19_frogger_0001"
tt.render.sprites[1].anchor.y = 0.131
tt.render.sprites[1].z = Z_DECALS
tt.main_script.update = function(this, store)
	while not this.ui.clicked do
		coroutine.yield()
	end
	this.ui.can_click = false
	this.render.sprites[1].animated = true
	U.y_animation_play_default(this, "stage_kr4_020_Stage_19_frogger_run", nil, store.tick_ts)
	simulation:queue_remove_entity(this)
end

tt = E:register_t("decal_kr4_020_goblin", "decal_delayed_play")
tt.render.sprites[1].name = "stage_kr4_020_stage_19_pool_party_goblin_3_idle"
tt.delayed_play.min_delay = 15
tt.delayed_play.max_delay = 25
tt.delayed_play.idle_animation = "stage_kr4_020_stage_19_pool_party_goblin_3_idle"
tt.delayed_play.play_animation = "stage_kr4_020_stage_19_pool_party_goblin_3_run"

tt = E:register_t("decal_kr4_020_polyx", "decal")
tt.render.sprites = table.deepclone(E:get_template("enemy_boss_anurian").render.sprites)
tt.render.sprites[1].z = Z_DECALS + 1
tt.render.sprites[2].z = Z_DECALS + 2
tt.render.sprites[3].z = Z_DECALS + 2
E:add_comps(tt, "taunts")
tt.taunts.duration = 2.5
tt.taunts.shoutbox = {
	tail = "bottom",
	border_color = {58, 123, 110, 255}
}
for key, count in pairs({
	INTRO = 2,
	BATTLE = 5,
	BOSSFIGHT = 1
}) do
	local set = E:clone_c("taunt_set")
	set.format = "ENEMY_POLYX_" .. key .. "_TAUNT_%d"
	set.end_idx = count
	tt.taunts.sets[key] = set
end

tt = E:register_t("decal_kr4_020_water", "decal")
tt.render.sprites[1].name = "anurian_boss_water_run"
tt.render.sprites[1].anchor.y = 0
tt.render.sprites[1].scale = V.v(0.8, 0.8)
tt.render.sprites[1].z = Z_DECALS + 3

for _, name in ipairs({"teleport", "teleport_back"}) do
	tt = E:register_t("fx_kr4_020_" .. name, "fx")
	tt.render.sprites[1].anchor = V.v(0.5, 0.15)
	tt.render.sprites[1].name = "anurian_boss_" .. name .. "_run"
end
