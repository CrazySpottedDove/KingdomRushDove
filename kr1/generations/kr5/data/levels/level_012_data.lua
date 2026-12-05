return {
	required_templates = {"kr1.template_groups.decal_terrain_3", "kr1.generations.kr5.templates.level_012_templates", "kr1.template_groups.terrain_3_spores"},
	locked_hero = false,
	level_terrain_style = "tower_holder_rotten",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-68, 244)
	}, {
		pos = v(-68, 500)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(400, 380)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain3AmbienceSoundGutural"}
		},
		{
			template = "controller_terrain_3_floating_elements",
			pos = v(512, 384)
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 1,
			pos = v(621, 420),
			waves = {{2, 12, 25}, {5, 35, 15}, {8, 5, 25}, {11, 10, 20}, {13, 15, 25}, {14, 10, 20}, {15, 50, 15}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 2,
			pos = v(621, 420),
			waves = {{2, 12, 25}, {4, 5, 25}, {6, 10, 30}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 3,
			pos = v(621, 420),
			waves = {{1, 10, 25}, {1, 90, 25}, {1, 210, 40}, {1, 270, 40}}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage12_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 244)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 500)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 180)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 304)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 453)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 552)
		},
		{
			template = "decal_stage_12_easter_egg_strangerthings",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].flip_x"] = false,
			template = "decal_stage_12_mask_1",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].sort_y_offset"] = 1,
			pos = v(547, 630),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = false,
			template = "decal_stage_12_mask_2",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].sort_y_offset"] = 2,
			pos = v(892.92, 674.9),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = false,
			template = "decal_stage_12_mask_3",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].sort_y_offset"] = 0,
			pos = v(610.95, 526.27),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = false,
			template = "decal_stage_12_mask_4",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].sort_y_offset"] = 3,
			pos = v(1089.42, 112.75),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_stage_12_sheepy_easteregg",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_12_tentacles",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_12_windmill",
			pos = v(733.73, 633.95)
		},
		{
			["render.sprites[1].sort_y_offset"] = 5,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(217.47, 18.63),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].sort_y_offset"] = 22,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_04",
			pos = v(233.63, 61.68),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].sort_y_offset"] = 0,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_04",
			pos = v(144.35, 74.68),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 24,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(253.27, 78.13),
			["render.sprites[1].scale"] = v(0.49, 0.49)
		},
		{
			["render.sprites[1].sort_y_offset"] = 23,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(221.72, 82.07),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].sort_y_offset"] = 25,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_05",
			pos = v(231.27, 90.3),
			["render.sprites[1].scale"] = v(0.69, 0.69)
		},
		{
			["render.sprites[1].sort_y_offset"] = 35,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(169.88, 94.42),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].sort_y_offset"] = 34,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(122.05, 99),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 39,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_03",
			pos = v(60.9, 105.1),
			["render.sprites[1].scale"] = v(0.74, 0.74)
		},
		{
			["render.sprites[1].sort_y_offset"] = 36,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_05",
			pos = v(140.2, 108.63),
			["render.sprites[1].scale"] = v(0.81, 0.81)
		},
		{
			["render.sprites[1].sort_y_offset"] = 32,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(366.27, 109.67),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].sort_y_offset"] = 26,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(299, 121.15),
			["render.sprites[1].scale"] = v(0.87, 0.87)
		},
		{
			["render.sprites[1].sort_y_offset"] = 1,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(332.42, 123.22),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].sort_y_offset"] = 33,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(-13.83, 126.92),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].sort_y_offset"] = 16,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(888.53, 129.13),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].sort_y_offset"] = 31,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(-125, 136.38),
			["render.sprites[1].scale"] = v(0.87, 0.87)
		},
		{
			["render.sprites[1].sort_y_offset"] = 37,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(383.43, 153.82),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].sort_y_offset"] = 29,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(-6.38, 158.38),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].sort_y_offset"] = 2,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(881, 161.55),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 6,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(335.88, 168.52),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].sort_y_offset"] = 38,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_05",
			pos = v(365, 169.07),
			["render.sprites[1].scale"] = v(0.81, 0.81)
		},
		{
			["render.sprites[1].sort_y_offset"] = 17,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(900.18, 196.97),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].sort_y_offset"] = 3,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_04",
			pos = v(1033.75, 241.23),
			["render.sprites[1].scale"] = v(0.71, 0.71)
		},
		{
			["render.sprites[1].sort_y_offset"] = 3,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(896.25, 242.9),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 4,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(989.58, 245.05),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].sort_y_offset"] = 11,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_05",
			pos = v(925.8, 245.32),
			["render.sprites[1].scale"] = v(0.81, 0.81)
		},
		{
			["render.sprites[1].sort_y_offset"] = 5,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(1064.73, 246.4),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].sort_y_offset"] = 10,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0.11,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_06",
			pos = v(1026.75, 257.35),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 12,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(-125.17, 361.15),
			["render.sprites[1].scale"] = v(0.66, 0.66)
		},
		{
			["render.sprites[1].sort_y_offset"] = 13,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(-158.45, 370.65),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 0,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_04",
			pos = v(-76.05, 383.83),
			["render.sprites[1].scale"] = v(0.71, 0.71)
		},
		{
			["render.sprites[1].sort_y_offset"] = 14,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(28.5, 385.65),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 2,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(-45.08, 389),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].sort_y_offset"] = 1,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(-118.67, 392.3),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].sort_y_offset"] = 9,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(1112.93, 396.63),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].sort_y_offset"] = 8,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(1065.1, 401.2),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 15,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(-10.83, 402.65),
			["render.sprites[1].scale"] = v(0.66, 0.66)
		},
		{
			["render.sprites[1].sort_y_offset"] = 9,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0.03,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_06",
			pos = v(-82.23, 404.35),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 10,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_05",
			pos = v(1083.25, 410.82),
			["render.sprites[1].scale"] = v(0.81, 0.81)
		},
		{
			["render.sprites[1].sort_y_offset"] = 2,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_09",
			pos = v(673.57, 617.02),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 1,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_08",
			pos = v(654.78, 640.25),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 6,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_04",
			pos = v(373.45, 645.77),
			["render.sprites[1].scale"] = v(0.71, 0.71)
		},
		{
			["render.sprites[1].sort_y_offset"] = 0,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = -0.36,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_08",
			pos = v(682.42, 650.1),
			["render.sprites[1].scale"] = v(0.79, 0.79)
		},
		{
			["render.sprites[1].sort_y_offset"] = 8,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(404.42, 650.95),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].sort_y_offset"] = 7,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(330.83, 654.25),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].sort_y_offset"] = 18,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_04",
			pos = v(-17.05, 655.23),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 20,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(-50.42, 659.67),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].sort_y_offset"] = 19,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(4.65, 666),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 12,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0.03,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_06",
			pos = v(366.92, 667.4),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 4,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_04",
			pos = v(740.7, 676.13),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 21,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(164.32, 677.15),
			["render.sprites[1].scale"] = v(0.66, 0.66)
		},
		{
			["render.sprites[1].sort_y_offset"] = 27,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(638.2, 679.15),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 7,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_03",
			pos = v(64.25, 681.15),
			["render.sprites[1].scale"] = v(0.74, 0.74)
		},
		{
			["render.sprites[1].sort_y_offset"] = 28,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(767.02, 694.58),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(620, 102)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(666, 102)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1086, 514)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1086, 557)
		},
		{
			template = "ps_terrain_3_spores_1",
			pos = v(512, 0)
		},
		{
			template = "ps_terrain_3_spores_2",
			pos = v(512, 0)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(807, 257),
			["tower.default_rally_pos"] = v(733, 334)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(181, 356),
			["tower.default_rally_pos"] = v(219, 291)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(517, 414),
			["tower.default_rally_pos"] = v(396, 404)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "13",
			pos = v(975, 439),
			["tower.default_rally_pos"] = v(860, 461)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(403, 560),
			["tower.default_rally_pos"] = v(349, 482)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(579, 235),
			["tower.default_rally_pos"] = v(579, 327)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(424, 253),
			["tower.default_rally_pos"] = v(435, 355)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(84, 304),
			["tower.default_rally_pos"] = v(78, 244)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(917, 334),
			["tower.default_rally_pos"] = v(831, 397)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(282, 393),
			["tower.default_rally_pos"] = v(342, 329)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(725, 412),
			["tower.default_rally_pos"] = v(790, 358)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(975, 439),
			["tower.default_rally_pos"] = v(860, 461)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "13",
			pos = v(975, 439),
			["tower.default_rally_pos"] = v(860, 461)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(196, 446),
			["tower.default_rally_pos"] = v(196, 531)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(451, 483),
			["tower.default_rally_pos"] = v(376, 448)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(403, 560),
			["tower.default_rally_pos"] = v(349, 482)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(403, 560),
			["tower.default_rally_pos"] = v(349, 482)
		}
	},
	ignore_walk_backwards_paths = {5, 6},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_rocket_gunners", "tower_build_flamespitter"},
		locked_towers = {"tower_build_royal_archers", "tower_build_arcane_wizard", "tower_build_tricannon", "tower_build_arborean_emissary", "tower_build_demon_pit", "tower_build_elven_stargazers", "tower_build_ballista", "tower_build_necromancer", "tower_build_paladin_covenant", "tower_build_barrel"}
	}},
	nav_mesh = {
		{2},
		{4, 3, 1},
		{4, nil, nil, 2},
		{8, 5, 2, 6},
		{7, nil, 3, 4},
		{9, 7, 4},
		{8, 5, 5, 6},
		{10, 7, 4, 9},
		{11, 8, 6},
		{13, nil, 8, 11},
		{12, 10, 9},
		{nil, 13, 11},
		{
			[3] = 10,
			[4] = 12
		}
	},
	required_exoskeletons = {"BKtentacleDef", "stage_12_glareDef", "t3_windmillDef", "stranger_thingsDef", "stage_12_sheepyDef"},
	required_sounds = {"music_stage112", "stage_12", "terrain_3_common", "enemies_terrain_3", "glareling_spawn"},
	required_textures = {"go_enemies_terrain_3", "go_stage112_bg", "go_stage112", "go_stages_terrain3"},
	unlock_towers = {"tower_rocket_gunners_lvl4"}
}
