local E = require("entity_db")

local tt = E:register_t("fx_kr4_017_wall_smoke", "fx")
tt.render.sprites[1].name = "stage_kr4_017_veznan_wall_smoke_run"
tt.render.sprites[1].z = Z_OBJECTS_COVERS
tt.render.sprites[1].anchor.y = 0

tt = E:register_t("controller_kr4_017_tower_swap", "controller_tower_swap")
tt.fx_out = nil
tt.fx_in = "fx_tower_sell_dust"
tt.swap_sound = nil
tt.fx_spawn_delay = 0
