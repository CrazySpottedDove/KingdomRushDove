local E = require("entity_db")
require("all.constants")
require("lib.klua.table")
local tt
tt = E:register_t("decal_water_sparks_small", "decal_loop")
tt.render.sprites[1].name = "decal_water_sparks_idle"
tt.render.sprites[1].scale = vec_2(0.6, 0.6)
tt = E:register_t("decal_water_wave_3", "decal_loop")
tt.render.sprites[1].name = "decal_water_wave_3_play"
tt = E:register_t("decal_water_wave_4", "decal_loop")
tt.render.sprites[1].name = "decal_water_wave_4_play"
tt = E:register_t("decal_water_splash", "decal_loop")
tt.render.sprites[1].name = "decal_water_splash_play"
tt = E:register_t("decal_stage_02_waterfall_1", "decal")
tt.render.sprites[1].name = "decal_stage_02_waterfall_1_idle"
tt = E:register_t("decal_stage_02_waterfall_2", "decal")
tt.render.sprites[1].name = "decal_stage_02_waterfall_2_idle"
tt = E:register_t("decal_stage_02_waterfall_3", "decal")
tt.render.sprites[1].name = "decal_stage_02_waterfall_3_idle"
tt = E:register_t("decal_stage_02_waterfall_4", "decal")
tt.render.sprites[1].name = "decal_stage_02_waterfall_4_idle"
tt = E:register_t("decal_stage_02_bigwaves", "decal")
tt.render.sprites[1].name = "decal_stage_02_bigwaves_idle"
tt = E:register_t("decal_stage_02_bridge_mask", "decal")
tt.render.sprites[1].name = "stage2_bridge"
tt.render.sprites[1].animated = false
tt = E:register_t("decal_stage_02_bridge_shadows", "decal")
tt.render.sprites[1].name = "stage2_shadows"
tt.render.sprites[1].animated = false

for i = 1, 6 do
	tt = E:register_t("decal_stage_02_stone_" .. i, "decal")
	tt.render.sprites[1].name = "stage2_stones_000" .. i
	tt.render.sprites[1].animated = false
end
