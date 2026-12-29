local E = require("entity_db")
local scripts = require("game_scripts")
local V = require("lib.klua.vector")
local v, r = V.v, V.r
local tt

tt = E:register_t("stage37_ship_water_blackcorsair", "decal_scripted")
tt.render.sprites[1].prefix = "kr4_p_ship_water_blackcorsair"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("stage37_pirate_ship", "decal_scripted")
tt.main_script.update = scripts.stage37_pirate_ship.update
local ship_layers = {{"kr4_p_ship_blackcorsair_layer1", "idle", Z_OBJECTS}, {"kr4_p_ship_blackcorsair_layer2", "idle", Z_OBJECTS + 1}, {"kr4_p_ship_water_blackcorsair", "run", Z_OBJECTS - 3}, {"kr4_p_ship_motor_blackcorsair", "run", Z_OBJECTS - 2}, {"kr4_p_ship_escapes_blackcorsair", "run", Z_OBJECTS - 1}, {"kr4_p_ship_vela_blackcorsair", "run", Z_OBJECTS + 2}, {"kr4_p_ship_cannonsback_blackcorsair", "idle", Z_OBJECTS - 1}, {"kr4_p_ship_cannons_blackcorsair", "idle", Z_OBJECTS + 2}}
for i, cfg in ipairs(ship_layers) do
	if i > 1 then
		tt.render.sprites[i] = E:clone_c("sprite")
	end
	tt.render.sprites[i].prefix = cfg[1]
	tt.render.sprites[i].name = cfg[2]
	tt.render.sprites[i].anchor = v(0.5, 0.222)
	tt.render.sprites[i].animated = true
	tt.render.sprites[i].z = cfg[3]
	tt.render.sprites[i].ignore_start = i > 2
end

tt = E:register_t("fx_kr4_038_cannon", "fx")
tt.render.sprites[1].name = "kr4_p_stage32_canon_explotion_run"
tt.render.sprites[1].anchor.y = 0.25
tt.render.sprites[1].sort_y_offset = 2

tt = E:register_t("decal_kr4_038_crater", "decal_bomb_crater")
tt.tween.props[1].keys = {{3, 255}, {3.3, 0}}

tt = E:register_t("stage37_reinforcements", "decal_scripted")
tt.main_script.update = scripts.stage37_reinforcements.update
tt.render = nil

tt = E:register_t("stage37_pirate_house", "decal_scripted")
tt.main_script.update = scripts.stage37_pirate_house.update
tt.render.sprites[1].name = "kr4_p_house_light_01"
tt.render.sprites[1].animated = false
tt.render.sprites[1].alpha = 0
tt.render.sprites[1].z = Z_OBJECTS + 1
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "idle"
tt.render.sprites[2].prefix = "kr4_p_house_parrot"
tt.render.sprites[2].offset = v(-2, 9)
tt.render.sprites[2].z = Z_OBJECTS + 2

tt = E:register_t("stage37_barrel1", "decal")
tt.render.sprites[1].name = "kr4_p_stage37_prop_animado_barril01_run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("stage37_barrel1_shifted", "decal")
tt.render.sprites[1].name = "kr4_p_stage37_prop_animado_barril01_run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_DECALS
tt.render.sprites[1].random_ts = 40 / FPS

tt = E:register_t("stage37_barrel2", "decal")
tt.render.sprites[1].name = "kr4_p_stage37_prop_animado_barril02_run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("stage37_barrel2_shifted", "decal")
tt.render.sprites[1].name = "kr4_p_stage37_prop_animado_barril02_run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_DECALS
tt.render.sprites[1].random_ts = 40 / FPS

for i = 1, 2 do
	tt = E:register_t("stage37_chicken" .. i, "decal_scripted")
	E:add_comps(tt, "ui")
	tt.main_script.update = scripts.stage37_clickable_prop.update
	tt.ui.can_click = true
	tt.ui.can_select = false
	tt.ui.z = -1
	tt.ui.click_rect = r(-19, -17, 38, 34)
	tt.render.sprites[1].prefix = "kr4_p_stage37_prop_animado_pollo0" .. i
	tt.render.sprites[1].name = "run"
	tt.render.sprites[1].z = Z_OBJECTS
	tt.idle_animation = "run"
	tt.flip_delay = i == 2
	tt.render.sprites[1].random_ts = i == 2 and 40 / FPS or nil
	tt.click_animations = {false, false, "explode"}
	tt.click_sounds = {
		explode = "kr4_pirates_sfx_chicken_explotion"
	}
end
tt = E:register_t("touch_garfio", "decal_scripted")
E:add_comps(tt, "ui")
tt.main_script.update = scripts.stage37_clickable_prop.update
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.z = -1
tt.ui.click_rect = r(-59, -14, 118, 61)
tt.idle_animation = "idle"
tt.click_animations = {"tap_One", "tap_Two", "tap_three"}
tt.click_sounds = {
	tap_One = "krv_sfx_achievement_pirates_garfio_lookout_cocodrille",
	tap_Two = "krv_sfx_achievement_pirates_garfio_lookout_cocodrille",
	tap_three = "krv_sfx_achievement_pirates_garfio_cocodrille"
}
for i = 1, 2 do
	if i > 1 then
		tt.render.sprites[i] = E:clone_c("sprite")
	end
	local sprite = tt.render.sprites[i]
	sprite.prefix = "kr4_p_garfio_layer" .. i
	sprite.name = "idle"
	sprite.anchor = v(0.5, 0.13)
	sprite.z = Z_DECALS
	sprite.draw_order = i
end
