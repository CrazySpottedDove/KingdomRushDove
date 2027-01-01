local E = require("entity_db")
local U = require("utils")
local V = require("lib.klua.vector")

local tt = E:register_t("decal_kr4_ambar_dino", "decal_kr4_dino_click")
tt.render.sprites[1].prefix = "kr4_ambar_dino"
tt.render.sprites[1].name = "idle1"
tt.ui.click_rect = V.r(117, -46, 88, 84)
tt.steps = {{"run1", "stage_kr4_031_ambar_tap1"}, {"run2", "stage_kr4_031_ambar_tap2"}, {"run3", "stage_kr4_031_ambar_tap3"}, {"spawn", "stage_kr4_031_ambar_break", "stage_kr4_031_ambar_scream"}}

tt = E:register_t("decal_kr4_demogorgon", "decal_kr4_dino_click")
tt.render.sprites[1].prefix = "kr4_demogorgon"
tt.render.sprites[1].name = "idle1"
tt.ui.click_rect = V.r(-24, -24, 48, 48)
tt.repeatable = true
tt.steps = {{
	"run",
	"stage_kr4_031_demogorgon",
	delay = 0.2
}}

for name, steps in pairs({
	stage30_miner_1 = {{"idle", 10, 15, "descanso"}, {"idle2", 5, 10, "susto"}},
	stage30_miner_2 = {{"idle", 4, 10, "no"}, {"idle2", 4, 10, "talking"}},
	stage30_special_shine = {{"idle", 1, 4, "run"}}
}) do
	tt = E:register_t("decal_kr4_" .. name, "decal_scripted")
	tt.render.sprites[1].exo = true
	tt.render.sprites[1].prefix = "kr4_" .. name
	tt.render.sprites[1].z = Z_OBJECTS_COVERS
	tt.main_script.update = function(this, store)
		while true do
			for _, step in ipairs(steps) do
				U.animation_start_default(this, step[1], nil, store.tick_ts, true)
				U.y_wait_unconditional(store, math.random(step[2], step[3]))
				U.y_animation_play_default(this, step[4], nil, store.tick_ts)
			end
		end
	end
end
