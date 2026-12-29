local E = require("entity_db")
local V = require("lib.klua.vector")

local tt = E:register_t("decal_kr4_dino_egg", "decal_kr4_dino_click")
tt.render.sprites[1].prefix = "kr4_dino_egg"
tt.render.sprites[1].name = "idle1"
tt.ui.click_rect = V.r(-26, -22, 52, 58)
tt.steps = {{"spawn2", "stage_kr4_030_dino_egg_puff"}, {"spawn1", "stage_kr4_030_dino_egg_puff"}, {"spawn2", "stage_kr4_030_dino_egg"}, {"spawn3", "stage_kr4_030_dino_egg_puff"}, {"out", "stage_kr4_030_dino_egg_rooster", "stage_kr4_030_dino_egg_puff"}}

tt = E:register_t("decal_kr4_incredibles", "decal_kr4_dino_click")
tt.render.sprites[1].prefix = "kr4_incredibles"
tt.ui.click_rect = V.r(-38, -35, 76, 70)
tt.steps = {{"run", "stage_kr4_030_incredibles_hatch", "stage_kr4_030_incredibles_yell"}}
