local E = require("entity_db")

local tt = E:register_t("decal_kr4_036_roof", "decal_kr4_hh_archer")
tt.roof = true
for i = 1, 3 do
	local s = E:clone_c("sprite")
	s.prefix = "kr4_hh_hammerhold_roofarcher_layer" .. i
	s.name = "spawn"
	s.sort_y_offset = -70
	s.draw_order = i
	tt.render.sprites[i] = s
end

tt = E:register_t("fx_kr4_hh_citizen_merchant_proyectile_smoke", "fx")
tt.render.sprites[1].name = "kr4_hh_citizen_merchant_proyectile_smoke_run"

tt = E:register_t("decal_kr4_036_alric", "decal")
tt.render.sprites[1].prefix = "kr4_hh_alric"
tt.render.sprites[1].name = "twisterInit"
tt.render.sprites[1].anchor.y = 0.28
tt.render.sprites[2] = table.deepclone(E:get_template("enemy_alric").render.sprites[2])
