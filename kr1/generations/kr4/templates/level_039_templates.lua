local E = require("entity_db")
local scripts = require("game_scripts")
local V = require("lib.klua.vector")
local v, r = V.v, V.r
local tt

tt = E:register_t("fx_pirate_palm_explosion", "fx")
tt.render.sprites[1].name = "kr4_p_stage38_cannon_palmer_explotion_run"
tt.render.sprites[1].anchor = v(0.5, 0.28)
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = E:register_t("stage38_boss_macaque", "decal")
tt.render.sprites[1].prefix = "kr4_p_boss_macaque"
tt.render.sprites[1].name = "idleLoop"
tt.render.sprites[1].anchor = v(0.5, -0.5)
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = E:register_t("monkey_three_heads", "decal_scripted")
E:add_comps(tt, "ui")
tt.main_script.update = scripts.stage37_clickable_prop.update
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.z = -1
tt.ui.click_rect = r(-20, -15, 40, 30)
tt.idle_animation = "idle"
tt.click_animations = {"tap", "death"}
tt.click_sounds = {
	tap = "krv_sfx_achievement_pirates_monkey_dance",
	death = "krv_sfx_achievement_pirates_monkey_dance"
}
tt.render.sprites[1].prefix = "kr4_p_achievement_mono"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS
