return {
	level_terrain_type = 5,
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_1_1,
	locked_hero = false,
	required_templates = {"kr1.generations.kr6.templates.level_020_templates"},
	custom_spawn_pos = {{
		pos = v(0, 485)
	}, {
		pos = v(0, 237)
	}, {
		pos = v(515, 485)
	}, {
		pos = v(850, 250)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(350, 345)
	},
	entities_list = {
		{
			template = "background_sounds",
			only_on_preparation = true,
			min_delay = 7,
			max_delay = 13,
			sounds = {"Terrain1AmbienceSoundBirds", "Terrain1AmbienceSoundWind", "Terrain1AmbienceSoundCicadas", "Update1AmbienceSoundGrizzlyRoar", "Update1AmbienceSoundHushOwl"}
		},
		{
			template = "decal_background",
			["render.sprites[1].name"] = "Stage220_0001",
			["render.sprites[1].z"] = 1000,
			pos = v(512, 384)
		},
		{
			template = "decal_defend_point",
			["editor.orientation"] = -13,
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-54, 209)
		},
		{
			template = "decal_defend_point",
			["editor.orientation"] = -13,
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-76, 486)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			pos = v(-52, 142)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			pos = v(-57, 275)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			pos = v(-77, 425)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(-74, 541)
		},
		{
			template = "decal_stage_220_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_220_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_220_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_220_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_220_mask_6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_220_mask_7",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_220_mask_8",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_220_monkey",
			random_wait_min = 10,
			random_wait_max = 20,
			random_wait_clickeable_min = 5,
			random_wait_clickeable_max = 7,
			pos = v(512, 384)
		},
		{
			["editor.path_id"] = 7,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			["editor.r"] = -1.239183768916,
			pos = v(553, 62)
		},
		{
			["editor.path_id"] = 6,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			["editor.r"] = 4.8869219055841,
			pos = v(874, 147)
		},
		{
			["editor.path_id"] = 5,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			["editor.r"] = -5.8643062867009,
			pos = v(970, 274)
		},
		{
			["editor.path_id"] = 4,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			["editor.r"] = -0.1396263401596,
			pos = v(1047, 467)
		},
		{
			["editor.path_id"] = 3,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			["editor.r"] = -0.15707963267954,
			pos = v(1051, 505)
		},
		{
			["editor.path_id"] = 1,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			["editor.r"] = 1.5533430342749,
			pos = v(814, 675)
		},
		{
			["editor.path_id"] = 2,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			["editor.r"] = 1.5533430342749,
			pos = v(855, 675)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12",
			["editor.game_mode"] = 0,
			pos = v(757, 172),
			["tower.default_rally_pos"] = v(780, 253)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10",
			["editor.game_mode"] = 0,
			pos = v(967, 177),
			["tower.default_rally_pos"] = v(909, 259)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1",
			["editor.game_mode"] = 1,
			pos = v(169, 180),
			["tower.default_rally_pos"] = v(150, 258)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1",
			["editor.game_mode"] = 2,
			pos = v(169, 180),
			["tower.default_rally_pos"] = v(150, 258)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1",
			["editor.game_mode"] = 6,
			pos = v(169, 180),
			["tower.default_rally_pos"] = v(150, 258)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1",
			["editor.game_mode"] = 7,
			pos = v(169, 180),
			["tower.default_rally_pos"] = v(150, 258)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1",
			["editor.game_mode"] = 8,
			pos = v(169, 180),
			["tower.default_rally_pos"] = v(150, 258)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13",
			["editor.game_mode"] = 0,
			pos = v(184, 338),
			["tower.default_rally_pos"] = v(209, 275)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2",
			["editor.game_mode"] = 3,
			pos = v(55, 343),
			["tower.default_rally_pos"] = v(61, 268)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9",
			["editor.game_mode"] = 0,
			pos = v(935, 421),
			["tower.default_rally_pos"] = v(961, 504)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14",
			["editor.game_mode"] = 0,
			pos = v(166, 432),
			["tower.default_rally_pos"] = v(112, 505)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7",
			["editor.game_mode"] = 0,
			pos = v(844, 470),
			["tower.default_rally_pos"] = v(910, 525)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6",
			["editor.game_mode"] = 0,
			pos = v(657, 478),
			["tower.default_rally_pos"] = v(562, 476)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3",
			["editor.game_mode"] = 0,
			pos = v(427, 541),
			["tower.default_rally_pos"] = v(477, 487)
		},
		{
			template = "tower_holder_terrain_1_2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4",
			["editor.game_mode"] = 1,
			pos = v(45, 550),
			["tower.default_rally_pos"] = v(56, 489)
		},
		{
			template = "tower_holder_terrain_1_2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4",
			["editor.game_mode"] = 2,
			pos = v(45, 550),
			["tower.default_rally_pos"] = v(56, 489)
		},
		{
			template = "tower_holder_terrain_1_2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4",
			["editor.game_mode"] = 6,
			pos = v(45, 550),
			["tower.default_rally_pos"] = v(56, 489)
		},
		{
			template = "tower_holder_terrain_1_2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4",
			["editor.game_mode"] = 7,
			pos = v(45, 550),
			["tower.default_rally_pos"] = v(56, 489)
		},
		{
			template = "tower_holder_terrain_1_2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4",
			["editor.game_mode"] = 8,
			pos = v(45, 550),
			["tower.default_rally_pos"] = v(56, 489)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8",
			["editor.game_mode"] = 1,
			pos = v(991, 575),
			["tower.default_rally_pos"] = v(881, 559)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8",
			["editor.game_mode"] = 2,
			pos = v(991, 575),
			["tower.default_rally_pos"] = v(881, 559)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8",
			["editor.game_mode"] = 6,
			pos = v(991, 575),
			["tower.default_rally_pos"] = v(881, 559)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8",
			["editor.game_mode"] = 7,
			pos = v(991, 575),
			["tower.default_rally_pos"] = v(881, 559)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8",
			["editor.game_mode"] = 8,
			pos = v(991, 575),
			["tower.default_rally_pos"] = v(881, 559)
		},
		{
			template = "tower_holder_terrain_1_1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5",
			["editor.game_mode"] = 0,
			pos = v(532, 580),
			["tower.default_rally_pos"] = v(585, 534)
		},
		{
			template = "tower_sentry",
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1",
			["editor.game_mode"] = 3,
			pos = v(169, 180),
			["tower.default_rally_pos"] = v(150, 258)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 1,
			pos = v(840, 322),
			["tower.default_rally_pos"] = v(833, 247)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 3,
			pos = v(840, 322),
			["tower.default_rally_pos"] = v(833, 247)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 2,
			pos = v(840, 322),
			["tower.default_rally_pos"] = v(833, 247)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 6,
			pos = v(840, 322),
			["tower.default_rally_pos"] = v(833, 247)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 7,
			pos = v(840, 322),
			["tower.default_rally_pos"] = v(833, 247)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 8,
			pos = v(840, 322),
			["tower.default_rally_pos"] = v(833, 247)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2",
			["editor.game_mode"] = 2,
			pos = v(59, 326),
			["tower.default_rally_pos"] = v(61, 255)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2",
			["editor.game_mode"] = 6,
			pos = v(59, 326),
			["tower.default_rally_pos"] = v(61, 255)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2",
			["editor.game_mode"] = 7,
			pos = v(59, 326),
			["tower.default_rally_pos"] = v(61, 255)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2",
			["editor.game_mode"] = 8,
			pos = v(59, 326),
			["tower.default_rally_pos"] = v(61, 255)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2",
			["editor.game_mode"] = 1,
			pos = v(50, 345),
			["tower.default_rally_pos"] = v(61, 255)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4",
			["editor.game_mode"] = 3,
			pos = v(55, 553),
			["tower.default_rally_pos"] = v(56, 489)
		},
		{
			template = "tower_update1_hunter_outpost",
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8",
			["editor.game_mode"] = 3,
			pos = v(991, 585),
			["tower.default_rally_pos"] = v(940, 540)
		}
	},
	invalid_path_ranges = {
		{
			to = 10,
			path_id = 1,
			from = 1
		},
		{
			to = 44,
			path_id = 1,
			from = 26
		},
		{
			to = 109,
			path_id = 1,
			from = 85
		},
		{
			to = 10,
			path_id = 2,
			from = 1
		},
		{
			to = 45,
			path_id = 2,
			from = 26
		},
		{
			to = 110,
			path_id = 2,
			from = 70
		},
		{
			to = 10,
			path_id = 3,
			from = 1
		},
		{
			to = 74,
			path_id = 3,
			from = 57
		},
		{
			to = 138,
			path_id = 3,
			from = 117
		},
		{
			to = 10,
			path_id = 4,
			from = 1
		},
		{
			to = 74,
			path_id = 4,
			from = 57
		},
		{
			to = 144,
			path_id = 4,
			from = 101
		},
		{
			to = 10,
			path_id = 5,
			from = 1
		},
		{
			to = 110,
			path_id = 5,
			from = 50
		},
		{
			to = 10,
			path_id = 6,
			from = 1
		},
		{
			to = 74,
			path_id = 6,
			from = 45
		},
		{
			to = 129,
			path_id = 6,
			from = 108
		},
		{
			to = 8,
			path_id = 7,
			from = 1
		},
		{
			to = 66,
			path_id = 7,
			from = 28
		}
	},
	level_mode_overrides = {{
		locked_towers = {}
	}, {
		locked_towers = {}
	}, {
		available_towers = {"tower_build_alchemist", "tower_build_ranger"},
		nav_mesh = {
			{12, 13, 2},
			{13, 4, nil, 1},
			{5, nil, 4},
			{3, nil, nil, 2},
			{6, nil, 3},
			{7, nil, 5},
			{9, 8, 6},
			{
				[3] = 7,
				[4] = 9
			},
			{nil, 8, 7, 11},
			{nil, 11, 12},
			{10, 9, nil, 12},
			{10, 11, 1},
			{12, 14, 2, 1},
			{3, 4, 2, 13}
		}
	}, {
		comment = "ENDLESS"
	}, {
		comment = "TOWER RUSH MODE"
	}, {
		comment = "HERO PARTY MODE"
	}, {
		comment = "BLITZ MODE"
	}, {
		comment = "KR1 MODE"
	}},
	nav_mesh = {
		{12, 13, 2},
		{13, 4, nil, 1},
		{5, nil, 4},
		{3, nil, nil, 2},
		{6, nil, 3},
		{7, nil, 5},
		{9, 8, 6},
		{
			[3] = 7,
			[4] = 9
		},
		{nil, 8, 7, 11},
		{nil, 11, 12},
		{10, 9, nil, 12},
		{10, 11, 1},
		{12, 14, 2, 1},
		{3, 4, 2, 13}
	},
	required_exoskeletons = {"st_2_monkey_easter_eggDef"},
	required_sounds = {"music_stage220", "enemies_kr6_bandits", "enemies_T1", "stage_220", "terrain_1_common", "terrain_1_common_kr6", "update_1_common"},
	required_textures = {"go_stage220_bg", "go_stage220", "go_enemies_T1", "go_enemies_kr6_bandits"}
}
