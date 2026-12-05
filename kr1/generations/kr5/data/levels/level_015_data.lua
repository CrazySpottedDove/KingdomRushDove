return {
	required_templates = {"kr1.template_groups.decal_terrain_3", "kr1.generations.kr5.templates.level_015_templates", "kr1.template_groups.terrain_3_spores"},
	locked_hero = false,
	level_terrain_style = "tower_holder_rotten",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-68, 435)
	}, {
		pos = v(-68, 292)
	}},
	custom_start_pos = {
		zoom = 1.2,
		pos = v(200, 300)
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
			decal_ground = "decal_stage_15_glare",
			eyes_t = {"decal_terrain_3_glare_eye_big_stage_15", "decal_terrain_3_glare_eye_small_1_stage_15", "decal_terrain_3_glare_eye_small_2_stage_15", "decal_terrain_3_glare_eye_small_3_stage_15"},
			pos = v(570, 374),
			waves = {{1, 6, 25}, {3, 6, 30}, {6, 6, 25}, {7, 10, 30}, {10, 6, 30}, {11, 6, 45}, {13, 6, 30}, {15, 6, 30}, {16, 6, 30}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 2,
			decal_ground = "decal_stage_15_glare",
			eyes_t = {"decal_terrain_3_glare_eye_big_stage_15", "decal_terrain_3_glare_eye_small_1_stage_15", "decal_terrain_3_glare_eye_small_2_stage_15", "decal_terrain_3_glare_eye_small_3_stage_15"},
			pos = v(570, 374),
			waves = {{2, 10, 26}, {3, 30, 30}, {5, 10, 30}, {6, 40, 25}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 3,
			decal_ground = "decal_stage_15_glare",
			eyes_t = {"decal_terrain_3_glare_eye_big_stage_15", "decal_terrain_3_glare_eye_small_1_stage_15", "decal_terrain_3_glare_eye_small_2_stage_15", "decal_terrain_3_glare_eye_small_3_stage_15"},
			pos = v(570, 374),
			waves = {{1, 45, 25}, {1, 115, 30}, {1, 170, 35}, {1, 273, 35}}
		},
		{
			template = "controller_terrain_3_stage_15_glare",
			["editor.game_mode"] = 1,
			decal_ground = "decal_stage_15_glare",
			eyes_t = {"decal_terrain_3_glare_eye_big_stage_15", "decal_terrain_3_glare_eye_small_1_stage_15", "decal_terrain_3_glare_eye_small_2_stage_15", "decal_terrain_3_glare_eye_small_3_stage_15"},
			phases = {{45, 30}, {26, 30}, {8, 30}},
			pos = v(570, 374)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage15_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 292)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 435)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 228)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 339)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 374)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 486)
		},
		{
			template = "decal_stage_15_cult_leader_tower_mask",
			["editor.game_mode"] = 0,
			pos = v(952, 495)
		},
		{
			template = "decal_stage_15_mask_1",
			pos = v(320, 614)
		},
		{
			template = "decal_stage_15_mask_2",
			pos = v(-158, 568)
		},
		{
			template = "decal_stage_15_mask_3",
			pos = v(763, 731)
		},
		{
			template = "decal_stage_15_mask_4",
			pos = v(920, 425)
		},
		{
			template = "decal_stage_15_mask_5",
			pos = v(1125, 201)
		},
		{
			template = "decal_stage_15_mask_modes",
			["editor.game_mode"] = 2,
			pos = v(516, 386)
		},
		{
			template = "decal_stage_15_mask_modes",
			["editor.game_mode"] = 3,
			pos = v(516, 386)
		},
		{
			template = "decal_stage_15_tentacles",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y_offset"] = 8,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_04",
			pos = v(469.2, 22.85),
			["render.sprites[1].scale"] = v(0.72, 0.72)
		},
		{
			["render.sprites[1].sort_y_offset"] = 7,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_04",
			pos = v(493.35, 32),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 10,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_01",
			pos = v(541.18, 46.2),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 9,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_04",
			pos = v(464.15, 48.05),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 12,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_20",
			pos = v(829.05, 73.75),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 11,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_21",
			pos = v(517.55, 89.08),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 13,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_19",
			pos = v(887.8, 97.48),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 6,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_04",
			pos = v(411, 117),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 14,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3100,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_18",
			pos = v(1134.35, 192.13),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 26,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3100,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_05",
			pos = v(1159.45, 304.73),
			["render.sprites[1].scale"] = v(0.86, 0.86)
		},
		{
			["render.sprites[1].sort_y_offset"] = 27,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3100,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_05",
			pos = v(1135.95, 358.23),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 15,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3121,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_17",
			pos = v(1047.95, 472.78),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 17,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_15",
			pos = v(1101.17, 520.65),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 23,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_08",
			pos = v(1190.27, 550.3),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 16,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3121,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_16",
			pos = v(1072.45, 586.7),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 31,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_04",
			pos = v(389.15, 602.4),
			["render.sprites[1].scale"] = v(0.72, 0.72)
		},
		{
			["render.sprites[1].sort_y_offset"] = 32,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_04",
			pos = v(423.3, 610.95),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 36,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_02",
			pos = v(7.3, 611.15),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 30,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_04",
			pos = v(590.5, 617.9),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 34,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_03",
			pos = v(46.4, 626.4),
			["render.sprites[1].scale"] = v(0.83, 0.83)
		},
		{
			["render.sprites[1].sort_y_offset"] = 19,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_12",
			pos = v(750.98, 638.35),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 3,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_25",
			pos = v(460.32, 641.33),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 29,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_04",
			pos = v(633.15, 643.05),
			["render.sprites[1].scale"] = v(0.72, 0.72)
		},
		{
			["render.sprites[1].sort_y_offset"] = 35,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_03",
			pos = v(82.1, 644.13),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 4,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_25",
			pos = v(424.1, 647.27),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 37,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_01",
			pos = v(-9.33, 648.2),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 18,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_13",
			pos = v(829.72, 649.1),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 38,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_11",
			pos = v(796.52, 659.42),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 5,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_22",
			pos = v(214.18, 666.1),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 25,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_06",
			pos = v(1067.5, 668.17),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 2,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_25",
			pos = v(461.23, 673),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 33,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_02",
			pos = v(91.25, 674.75),
			["render.sprites[1].scale"] = v(0.9, 0.9)
		},
		{
			["render.sprites[1].sort_y_offset"] = 28,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_04",
			pos = v(666.45, 682.05),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 21,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_09",
			pos = v(869.92, 687.42),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 1,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = -0.77,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_25",
			pos = v(655.23, 699.77),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 24,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_07",
			pos = v(1145.45, 707.42),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 20,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_10",
			pos = v(1013.1, 725.4),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 22,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_14",
			pos = v(915.65, 729.92),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 39,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_05",
			pos = v(850.3, 731.58),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y_offset"] = 0,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "stage_15_rock_25",
			pos = v(732.08, 736.98),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -1.047198,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 160,
			pos = v(817, 92)
		},
		{
			["editor.r"] = 0.872665,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 140,
			pos = v(1066, 220)
		},
		{
			["editor.r"] = 0.872665,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(1066, 268)
		},
		{
			["editor.r"] = 0.034907,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 120,
			pos = v(825, 505)
		},
		{
			["editor.r"] = 0.872665,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 190,
			pos = v(792, 709)
		},
		{
			load_file = "level_015_spawner",
			template = "mega_spawner",
			["editor.game_mode"] = 1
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
			["tower.holder_id"] = "10",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "10",
			pos = v(682, 356),
			["tower.default_rally_pos"] = v(743, 285)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(100, 358),
			["tower.default_rally_pos"] = v(80, 278)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(331, 361),
			["tower.default_rally_pos"] = v(447, 389)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(565, 506),
			["tower.default_rally_pos"] = v(552, 448)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(598, 214),
			["tower.default_rally_pos"] = v(517, 275)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(714, 214),
			["tower.default_rally_pos"] = v(652, 297)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(402, 274),
			["tower.default_rally_pos"] = v(402, 212)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(214, 280),
			["tower.default_rally_pos"] = v(155, 237)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(682, 356),
			["tower.default_rally_pos"] = v(756, 280)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "10",
			pos = v(682, 356),
			["tower.default_rally_pos"] = v(661, 296)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(258, 437),
			["tower.default_rally_pos"] = v(177, 489)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(46, 495),
			["tower.default_rally_pos"] = v(75, 444)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(694, 509),
			["tower.default_rally_pos"] = v(754, 450)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(436, 510),
			["tower.default_rally_pos"] = v(377, 461)
		}
	},
	ignore_walk_backwards_paths = {1, 5},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_rocket_gunners", "tower_build_ray"},
		locked_towers = {"tower_build_royal_archers", "tower_build_arcane_wizard", "tower_build_tricannon", "tower_build_arborean_emissary", "tower_build_demon_pit", "tower_build_elven_stargazers"}
	}},
	nav_mesh = {
		{4, nil, nil, 2},
		{3, 1, nil, 3},
		{6, 4, 2},
		{5, nil, 1, 3},
		{10, 7, 2, 6},
		{9, 5, 3},
		{8, nil, 4, 5},
		{11, nil, 7, 9},
		{12, 8, 6},
		{nil, 11, 5, 12},
		{
			[3] = 8,
			[4] = 10
		},
		{nil, 10, 9}
	},
	required_exoskeletons = {"BKtentacle_S15Def", "stage_15_glareDef", "mydrias_finalstage_topDef", "mydrias_finalstage_bottomDef", "mutamydriasDef", "mutamydrias_ray_decalDef", "mutamydrias_rayDef", "t3stage15_eastereggDef", "t3stage15_easteregg_tempportalDef"},
	required_sounds = {"music_stage115", "terrain_3_common", "enemies_terrain_3", "stage_15", "stage_11", "glareling_spawn"},
	required_textures = {"go_enemies_terrain_3", "go_stage115_bg", "go_stage115", "go_stages_terrain3"}
}
