local E = require("entity_db")
local scripts = require("game_scripts")
local V = require("lib.klua.vector")
local v, r = V.v, V.r
local tt

tt = E:register_t("stage39_deep_king_throne_scene", "decal")
for i = 1, 5 do
	if i > 1 then
		tt.render.sprites[i] = E:clone_c("sprite")
	end
	tt.render.sprites[i].prefix = "kr4_p_boss_deep_king_throne_layer" .. i
	tt.render.sprites[i].name = "idle"
	tt.render.sprites[i].animated = true
	tt.render.sprites[i].anchor = v(0.5, 0.5)
	tt.render.sprites[i].z = Z_OBJECTS + 2
	tt.render.sprites[i].draw_order = i
end

tt = E:register_t("stage39_deep_king_splash", "fx")
tt.render.sprites[1].name = "kr4_p_bullsharksplash_run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = E:register_t("touch_shark_achievement", "decal_scripted")
E:add_comps(tt, "ui")
tt.main_script.update = scripts.stage37_clickable_prop.update
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.z = -1
tt.ui.click_rect = r(-22, -20, 44, 34)
tt.idle_animation = "idle"
tt.click_animations = {"tap_one", "tap_two"}
tt.click_sounds = {
	tap_one = "krv_sfx_achievement_pirates_shark_swim",
	tap_two = "krv_sfx_achievement_pirates_shark_bite"
}
tt.render.sprites[1].prefix = "kr4_p_achievement_tiburon"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS
