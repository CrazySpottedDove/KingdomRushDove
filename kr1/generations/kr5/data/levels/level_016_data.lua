return {
	required_templates = {"kr1.template_groups.decal_terrain_3", "kr1.generations.kr5.templates.level_016_templates", "kr1.template_groups.terrain_3_spores"},
	locked_hero = false,
	level_terrain_style = "tower_holder_rotten",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(474, 92)
	}, {
		pos = v(640, 92)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(480, 350)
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
			template = "controller_stage_16_mouth_left",
			["editor.game_mode"] = 1,
			pos = v(275, 520)
		},
		{
			template = "controller_stage_16_mouth_right",
			["editor.game_mode"] = 1,
			pos = v(720, 520)
		},
		{
			template = "controller_stage_16_overseer",
			["editor.game_mode"] = 1,
			pos = v(505, 400)
		},
		{
			template = "controller_stage_16_overseer_eye1",
			["editor.game_mode"] = 1,
			pos = v(505, 400)
		},
		{
			template = "controller_stage_16_overseer_eye2",
			["editor.game_mode"] = 1,
			pos = v(505, 400)
		},
		{
			template = "controller_stage_16_overseer_eye3",
			["editor.game_mode"] = 1,
			pos = v(505, 400)
		},
		{
			template = "controller_stage_16_overseer_eye4",
			["editor.game_mode"] = 1,
			pos = v(505, 400)
		},
		{
			template = "controller_stage_16_tentacle_bottom_left",
			["editor.game_mode"] = 1,
			pos = v(280, -85)
		},
		{
			template = "controller_stage_16_tentacle_bottom_right",
			["editor.game_mode"] = 1,
			pos = v(740, 110)
		},
		{
			template = "controller_stage_16_tentacle_left",
			["editor.game_mode"] = 1,
			pos = v(-90, 630)
		},
		{
			template = "controller_stage_16_tentacle_right",
			["editor.game_mode"] = 1,
			pos = v(1150, 620)
		},
		{
			template = "controller_terrain_3_floating_elements",
			pos = v(512, 384)
		},
		{
			template = "controller_terrain_3_stage_16_glare1",
			pos = v(356, 173)
		},
		{
			template = "controller_terrain_3_stage_16_glare2",
			pos = v(844, 548)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage16_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(474, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(640, 92)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(420, 92)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(540, 92)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(584, 92)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(703, 92)
		},
		{
			template = "decal_stage_16_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_16_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_16_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_16_mask_4",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 9,
			pos = v(1119, 59.5),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 16,
			pos = v(866, 75.5),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 24,
			pos = v(253.27, 78.13),
			["render.sprites[1].scale"] = v(0.49, 0.49)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 35,
			pos = v(169.88, 94.42),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 17,
			pos = v(900, 103.5),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 26,
			pos = v(299, 121.15),
			["render.sprites[1].scale"] = v(0.87, 0.87)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 31,
			pos = v(-125, 136.38),
			["render.sprites[1].scale"] = v(0.87, 0.87)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 12,
			pos = v(-125.17, 361.15),
			["render.sprites[1].scale"] = v(0.66, 0.66)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 15,
			pos = v(-10.83, 402.65),
			["render.sprites[1].scale"] = v(0.66, 0.66)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 20,
			pos = v(-50.42, 659.67),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 21,
			pos = v(164.32, 677.15),
			["render.sprites[1].scale"] = v(0.66, 0.66)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_3_floating_rock_1",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 28,
			pos = v(943, 708.5),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 5,
			pos = v(217.47, 18.63),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 2,
			pos = v(902, 64.5),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 23,
			pos = v(221.72, 82.07),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 3,
			pos = v(1049, 85.5),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 34,
			pos = v(122.05, 99),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 32,
			pos = v(366.27, 109.67),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 37,
			pos = v(-94, 113.5),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 6,
			pos = v(-54, 118.5),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 1,
			pos = v(332.42, 123.22),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 33,
			pos = v(-13.83, 126.92),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 29,
			pos = v(-6.38, 158.38),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 13,
			pos = v(-158.45, 370.65),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 14,
			pos = v(28.5, 385.65),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 2,
			pos = v(-45.08, 389),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 1,
			pos = v(-118.67, 392.3),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 8,
			pos = v(1065.1, 401.2),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 7,
			pos = v(139, 661.5),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 19,
			pos = v(4.65, 666),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 27,
			pos = v(958, 666.5),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 8,
			pos = v(115, 670.5),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_2",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 4,
			pos = v(1041, 709.5),
			["render.sprites[1].scale"] = v(0.61, 0.61)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_3",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 39,
			pos = v(60.9, 105.1),
			["render.sprites[1].scale"] = v(0.74, 0.74)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_3",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 7,
			pos = v(64.25, 681.15),
			["render.sprites[1].scale"] = v(0.74, 0.74)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_4",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 22,
			pos = v(233.63, 61.68),
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_4",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 0,
			pos = v(144.35, 74.68),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_4",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 0,
			pos = v(-76.05, 383.83),
			["render.sprites[1].scale"] = v(0.71, 0.71)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_4",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 18,
			pos = v(-17.05, 655.23),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_4",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 4,
			pos = v(925, 677.5),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_4",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 6,
			pos = v(76, 731.5),
			["render.sprites[1].scale"] = v(0.71, 0.71)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_5",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 25,
			pos = v(231.27, 90.3),
			["render.sprites[1].scale"] = v(0.69, 0.69)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_3_floating_rock_5",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 11,
			pos = v(1084, 103.5),
			["render.sprites[1].scale"] = v(0.81, 0.81)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_5",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 36,
			pos = v(140.2, 108.63),
			["render.sprites[1].scale"] = v(0.81, 0.81)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_3_floating_rock_5",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 38,
			pos = v(-76, 130.5),
			["render.sprites[1].scale"] = v(0.81, 0.81)
		},
		{
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip_x"] = false,
			template = "decal_terrain_3_floating_rock_5",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].sort_y_offset"] = 10,
			pos = v(991, 690.5),
			["render.sprites[1].scale"] = v(0.81, 0.81)
		},
		{
			["editor.r"] = -1.743744e-14,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1110, 272)
		},
		{
			["editor.r"] = 3.148574,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(-72, 288)
		},
		{
			["editor.r"] = 1.979203,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(740, 492)
		},
		{
			["editor.r"] = 1.256637,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(264, 493)
		},
		{
			load_file = "level_016_spawner",
			template = "mega_spawner",
			["editor.game_mode"] = 1
		},
		{
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			pos = v(60, 224),
			["tower.default_rally_pos"] = v(27, 300),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		},
		{
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			pos = v(759, 384),
			["tower.default_rally_pos"] = v(821, 454),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			pos = v(158, 486),
			["tower.default_rally_pos"] = v(218, 418),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(751, 200),
			["tower.default_rally_pos"] = v(644, 201),
			["tower.holder_id"] = "14",
			["ui.nav_mesh_id"] = "14"
		},
		{
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			pos = v(560, 204),
			["tower.default_rally_pos"] = v(455, 213),
			["tower.holder_id"] = "15",
			["ui.nav_mesh_id"] = "15"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(208, 216),
			["tower.default_rally_pos"] = v(296, 277),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(945, 240),
			["tower.default_rally_pos"] = v(864, 208),
			["tower.holder_id"] = "13",
			["ui.nav_mesh_id"] = "13"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(138, 260),
			["tower.default_rally_pos"] = v(192, 348),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(505, 267),
			["tower.default_rally_pos"] = v(418, 239),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(609, 287),
			["tower.default_rally_pos"] = v(679, 258),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(403, 325),
			["tower.default_rally_pos"] = v(369, 259),
			["tower.holder_id"] = "16",
			["ui.nav_mesh_id"] = "16"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(678, 338),
			["tower.default_rally_pos"] = v(738, 279),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(312, 348),
			["tower.default_rally_pos"] = v(241, 309),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(847, 350),
			["tower.default_rally_pos"] = v(844, 285),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(125, 411),
			["tower.default_rally_pos"] = v(103, 341),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			pos = v(951, 484),
			["tower.default_rally_pos"] = v(886, 438),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		}
	},
	ignore_walk_backwards_paths = {5, 6, 7},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		locked_powers = {},
		locked_towers = {}
	}, {}, {}},
	nav_mesh = {
		{2, 2},
		{3, 4, 1, 1},
		{15, 6, 2},
		{6, 5, nil, 2},
		{12, nil, nil, 4},
		{16, nil, 4, 3},
		{8, nil, 16, 15},
		{9, nil, 7, 15},
		{10, 10, 8, 14},
		{11, nil, 9, 14},
		{13, 12, 10, 13},
		{
			[3] = 5,
			[4] = 11
		},
		{nil, 11, 14},
		{13, 10, 15},
		{14, 8, 3},
		{7, nil, 6}
	},
	required_exoskeletons = {
		"overseer_backDef",
		"overseer_mouthDef",
		"overseer_tentacleDef",
		"overseerDef",
		"overseer_minieye1Def",
		"overseer_minieye2Def",
		"overseer_minieye3Def",
		"overseer_minieye4Def",
		"overseer_tentacle2Def",
		"overseer_undertent1Def",
		"overseer_undertent2Def",
		"overseer_underbacktents1Def",
		"overseer_underbacktents2Def",
		"stage_16_glare_1Def",
		"stage_16_glare_2Def",
		"overseer_deathbrightDef",
		"t3_craterDef",
		"stage_12_glareDef"
	},
	required_sounds = {"music_stage116", "terrain_3_common", "enemies_terrain_3", "stage_16", "glareling_spawn"},
	required_textures = {"go_enemies_terrain_3", "go_stage116_bg", "go_stage116", "go_stages_terrain3"},
	unlock_towers = {"tower_ghost_lvl4"}
}
