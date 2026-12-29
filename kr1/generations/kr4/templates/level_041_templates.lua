local E = require("entity_db")
local scripts = require("game_scripts")
local tt

tt = E:register_t("stage40_lightning", "decal_scripted")
tt.main_script.update = scripts.stage40_lightning.update
tt.render.sprites[1].anchor.y = 0
tt.render.sprites[1].prefix = "kr4_p_stage_40_lightning"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS

tt = E:register_t("stage40_sun_rays", "decal_scripted")
tt.main_script.update = scripts.stage40_sun_rays.update
tt.render.sprites[1].anchor.y = 0
tt.render.sprites[1].name = "kr4_p_stage40_sunray"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].alpha = 0
