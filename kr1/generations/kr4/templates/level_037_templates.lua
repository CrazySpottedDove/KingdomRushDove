local E = require("entity_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")

local tt = E:register_t("decal_kr4_037_chair", "decal")
tt.render.sprites[1].name = "kr4_hh_malik_chair"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 1
tt.render.sprites[1].anchor = V.v(0.5, 0.34)

tt = E:register_t("decal_kr4_037_throne", "decal")
for i = 1, 2 do
	local s = E:clone_c("sprite")
	s.prefix = "kr4_hh_malik_layer" .. i
	s.name = "sitIdle"
	s.z = Z_OBJECTS_COVERS + 2
	s.anchor = V.v(0.5, 0.34)
	s.draw_order = i
	tt.render.sprites[i] = s
end

tt = E:register_t("decal_kr4_037_crowd", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-23, -18, 46, 36)
tt.render.sprites[1].name = "run"
tt.render.sprites[1].z = Z_OBJECTS_COVERS
tt.main_script.update = function(this, store)
	while true do
		if this.ui.clicked then
			this.ui.clicked = nil
			S:queue((this.malik and "stage36_malik_crowd_v" or "stage36_veznan_crowd_v") .. math.random(3))
			local fx = require("script_utils").insert_sprite(store, "fx_kr4_037_confetti", this.pos)
			fx.render.sprites[1].name = this.malik and "kr4_hh_croud_confetti_hm_run" or "kr4_hh_croud_confetti_vez_run"
			U.y_wait_unconditional(store, 2)
		end
		coroutine.yield()
	end
end

tt = E:register_t("fx_kr4_037_confetti", "fx")
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 1
tt = E:register_t("fx_kr4_hh_malik_attack_decal", "fx")
tt.render.sprites[1].name = "kr4_hh_malik_attack_decal_run"
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("fx_kr4_hh_malik_jump_decal", "fx")
tt.render.sprites[1].name = "kr4_hh_malik_jump_decal_run"
tt.render.sprites[1].anchor.y = 0.32
tt.render.sprites[1].sort_y_offset = 2
tt.render.sprites[1].z = Z_OBJECTS

tt = E:register_t("fx_kr4_hh_malik_towerdestroction_ray", "fx")
tt.render.sprites[1].name = "kr4_hh_malik_towerdestroction_ray_run"
tt.render.sprites[1].anchor.y = 0.04
tt.render.sprites[1].offset.y = 20
tt.render.sprites[1].sort_y_offset = -20

tt = E:register_t("fx_kr4_hh_malik_tower_explotion", "decal")
tt.render.sprites[1].loop = false
tt.render.sprites[1].name = "kr4_hh_malik_tower_explotion_start"
tt.render.sprites[1].anchor.y = 0.28
tt.render.sprites[1].offset = V.v(1, 19)
tt.render.sprites[1].sort_y_offset = 10
