local E = require("entity_db")
local scripts = require("game_scripts")
local V = require("lib.klua.vector")
local v, r = V.v, V.r
local tt

tt = E:register_t("pirates_fog", "decal_scripted")
tt.main_script.update = scripts.pirates_fog.update
tt.duration = 18
tt.radius = 55
tt.fade_in = 0.3
tt.render.sprites[1].name = "kr4_p_captain_fog_run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].anchor = v(0.5, 0.3)
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].alpha = 0

tt = E:register_t("pirates_stage_controller", "decal_scripted")
tt.main_script.update = scripts.pirates_stage_controller.update
tt.render = nil

tt = E:register_t("macaque_fruit_splash", "decal_timed")
tt.timed.runs = INT_32_MAX
tt.timed.duration = 3
tt.render.sprites[1].name = "kr4_p_macaque_fruit_splash01"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_OBJECTS + 100
tt.render.sprites[1].scale = v(2.5, 2.5)
tt.render.sprites[1].alpha = 220

tt = E:register_t("fx_pirate_cannon_warning", "decal_timed")
tt.timed.runs = INT_32_MAX
tt.timed.duration = 5
tt.render.sprites[1].prefix = "kr4_p_cannon_sign"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].loop = true
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("fx_kr4_explosion_fragment", "fx_explosion_fragment")
tt.timed.duration = 1
tt.timed.runs = 1
tt.render.sprites[1].loop = false

for _, cfg in ipairs({{"fx_pirate_summon_water", "kr4_p_summonwater_run", v(0.5, 0.33)}, {"fx_pirate_corsair_summon", "kr4_p_blackcorsair_effect_run", v(0.5, 0.35)}, {"fx_pirate_corsair_smoke", "kr4_p_greensmoke_run", v(0.5, 0.5)}, {"fx_pirate_shark_heal", "kr4_p_regenshark_run", v(0.5, 0.5)}, {"fx_pirate_captain_hit", "kr4_p_hanged_captain_decal_run", v(0.5, 0.17)}, {"fx_pirate_shark_splash", "kr4_p_achievement_tiburon_splash_run", v(0.5, 0.5)}, {"fx_pirate_ghost_ship_intro", "kr4_p_boss_ghost_ship_vfx_spawn", v(0.5, 0.2)}, {"fx_pirate_ghost_ship_death", "kr4_p_boss_ghost_ship_vfx_death", v(0.5, 0.2)}, {"fx_pirate_miniboss_arrival", "kr4_p_boss_blackthorne_spawn_explosion_run", v(0.5, 0.5)}}) do
	tt = E:register_t(cfg[1], "fx")
	tt.render.sprites[1].name = cfg[2]
	tt.render.sprites[1].animated = true
	tt.render.sprites[1].anchor = cfg[3]
	tt.render.sprites[1].z = Z_OBJECTS + 1
end

tt = E:register_t("stage37_plank1", "decal")
tt.render.sprites[1].name = "kr4_p_stage37_prop_animado_tabla01_run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("stage37_plank2", "decal")
tt.render.sprites[1].name = "kr4_p_stage37_prop_animado_tabla02_run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("dlc_pirates_treasure_achievement", "decal_scripted")
E:add_comps(tt, "ui")
tt.main_script.update = scripts.stage37_clickable_prop.update
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.z = -1
tt.ui.click_rect = r(-29, -30, 58, 40)
tt.idle_animation = "idle"
tt.click_animations = {"tap"}
tt.click_sounds = {
	tap = "krv_sfx_achievement_pirates_founding_gold"
}
tt.render.sprites[1].prefix = "kr4_p_achievement_cofre"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS
