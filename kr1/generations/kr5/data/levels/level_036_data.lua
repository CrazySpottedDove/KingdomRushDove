return {
	required_templates = {"kr1.generations.kr5.templates.level_036_templates", "kr1.template_groups.decal_stage_36"},
	custom_spawn_pos = {{
		pos = v(-93, 233)
	}, {
		pos = v(100, 233)
	}},
	custom_start_pos = {
		pos = v(400, 200),
		zoom = 1
	},
	entities_list = {
		{
			template = "controller_stage_36_portal_splash",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage36_0001",
			["render.sprites[1].z"] = 1000
		},
		{
			template = "decal_defend_point",
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(-93, 233)
		},
		{
			template = "decal_defend_point",
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(-95, 508)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = -1,
			["editor.tag"] = 0,
			extra_trigger_dist = 15,
			pos = v(-96, 166)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(-96, 296)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(-96, 448)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(-96, 562)
		},
		{
			template = "decal_stage_36_easter_egg_ranger_verde",
			pos = v(783, 117)
		},
		{
			template = "decal_stage_36_easter_egg_spyro",
			pos = v(249, 703)
		},
		{
			template = "decal_stage_36_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_36_mask_islas",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_36_mask_path_main",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_36_mask_portal",
			pos = v(1040, 517)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 149,
			["editor.path_id"] = 1,
			["editor.r"] = -5.585054,
			pos = v(1018, 461)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 149,
			["editor.path_id"] = 3,
			["editor.r"] = -5.585054,
			pos = v(985, 489)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 149,
			["editor.path_id"] = 2,
			["editor.r"] = -5.585054,
			pos = v(1027, 504)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 149,
			["editor.path_id"] = 4,
			["editor.r"] = -5.585054,
			pos = v(991, 531)
		},
		{
			template = "stage_36_paths_controller",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 0,
			pos = v(868, 176),
			["tower.default_rally_pos"] = v(835, 274),
			["tower.holder_id"] = "64"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			pos = v(429, 175),
			["tower.default_rally_pos"] = v(367, 248),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			pos = v(429, 175),
			["tower.default_rally_pos"] = v(354, 245),
			["tower.holder_id"] = "29",
			["ui.nav_mesh_id"] = "29"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			pos = v(429, 175),
			["tower.default_rally_pos"] = v(354, 245),
			["tower.holder_id"] = "49",
			["ui.nav_mesh_id"] = "49"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			pos = v(794, 188),
			["tower.default_rally_pos"] = v(813, 280),
			["tower.holder_id"] = "27",
			["ui.nav_mesh_id"] = "27"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			pos = v(794, 188),
			["tower.default_rally_pos"] = v(813, 280),
			["tower.holder_id"] = "47",
			["ui.nav_mesh_id"] = "47"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			pos = v(731, 201),
			["tower.default_rally_pos"] = v(789, 276),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			pos = v(168, 306),
			["tower.default_rally_pos"] = v(165, 240),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			pos = v(168, 306),
			["tower.default_rally_pos"] = v(165, 240),
			["tower.holder_id"] = "31",
			["ui.nav_mesh_id"] = "31"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			pos = v(168, 306),
			["tower.default_rally_pos"] = v(165, 240),
			["tower.holder_id"] = "51",
			["ui.nav_mesh_id"] = "51"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			pos = v(296, 316),
			["tower.default_rally_pos"] = v(294, 243),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			pos = v(296, 316),
			["tower.default_rally_pos"] = v(294, 243),
			["tower.holder_id"] = "30",
			["ui.nav_mesh_id"] = "30"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			pos = v(296, 316),
			["tower.default_rally_pos"] = v(294, 243),
			["tower.holder_id"] = "50",
			["ui.nav_mesh_id"] = "50"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			pos = v(555, 322),
			["tower.default_rally_pos"] = v(624, 387),
			["tower.holder_id"] = "48",
			["ui.nav_mesh_id"] = "48"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			pos = v(38, 444),
			["tower.default_rally_pos"] = v(81, 522),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			pos = v(38, 444),
			["tower.default_rally_pos"] = v(81, 522),
			["tower.holder_id"] = "22",
			["ui.nav_mesh_id"] = "22"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			pos = v(38, 444),
			["tower.default_rally_pos"] = v(81, 522),
			["tower.holder_id"] = "42",
			["ui.nav_mesh_id"] = "42"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			pos = v(476, 472),
			["tower.default_rally_pos"] = v(527, 409),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			pos = v(476, 472),
			["tower.default_rally_pos"] = v(527, 409),
			["tower.holder_id"] = "24",
			["ui.nav_mesh_id"] = "24"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			pos = v(476, 472),
			["tower.default_rally_pos"] = v(527, 409),
			["tower.holder_id"] = "44",
			["ui.nav_mesh_id"] = "44"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			pos = v(159, 559),
			["tower.default_rally_pos"] = v(199, 513),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			pos = v(159, 559),
			["tower.default_rally_pos"] = v(199, 513),
			["tower.holder_id"] = "23",
			["ui.nav_mesh_id"] = "23"
		},
		{
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			pos = v(159, 559),
			["tower.default_rally_pos"] = v(199, 513),
			["tower.holder_id"] = "43",
			["ui.nav_mesh_id"] = "43"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 1,
			pos = v(552, 300),
			["tower.default_rally_pos"] = v(624, 387),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 1,
			pos = v(17, 305),
			["tower.default_rally_pos"] = v(16, 247),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 2,
			pos = v(17, 305),
			["tower.default_rally_pos"] = v(16, 247),
			["tower.holder_id"] = "21",
			["ui.nav_mesh_id"] = "21"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 3,
			pos = v(17, 305),
			["tower.default_rally_pos"] = v(16, 247),
			["tower.holder_id"] = "41",
			["ui.nav_mesh_id"] = "41"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 2,
			pos = v(555, 322),
			["tower.default_rally_pos"] = v(624, 387),
			["tower.holder_id"] = "28",
			["ui.nav_mesh_id"] = "28"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 1,
			pos = v(842, 343),
			["tower.default_rally_pos"] = v(952, 338),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 2,
			pos = v(842, 343),
			["tower.default_rally_pos"] = v(952, 338),
			["tower.holder_id"] = "26",
			["ui.nav_mesh_id"] = "26"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 3,
			pos = v(842, 343),
			["tower.default_rally_pos"] = v(952, 338),
			["tower.holder_id"] = "46",
			["ui.nav_mesh_id"] = "46"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 1,
			pos = v(701, 504),
			["tower.default_rally_pos"] = v(696, 589),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 2,
			pos = v(701, 504),
			["tower.default_rally_pos"] = v(705, 592),
			["tower.holder_id"] = "25",
			["ui.nav_mesh_id"] = "25"
		},
		{
			template = "tower_holder_sea_of_trees_18",
			["editor.game_mode"] = 3,
			pos = v(701, 504),
			["tower.default_rally_pos"] = v(705, 592),
			["tower.holder_id"] = "45",
			["ui.nav_mesh_id"] = "45"
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		locked_powers = {},
		locked_towers = {},
		max_upgrade_level = 6
	}, {
		nav_mesh = {
			[21] = {31, 22},
			[22] = {31, 23, nil, 21},
			[23] = {24, nil, nil, 22},
			[24] = {25, nil, 23, 28},
			[25] = {26, nil, 24, 28},
			[26] = {nil, 25, 28, 27},
			[27] = {nil, 26, 28},
			[28] = {26, 24, 29, 27},
			[29] = {27, 28, 30},
			[30] = {28, 24, 31, 29},
			[31] = {30, 23, 21}
		}
	}, {
		available_towers = {"tower_build_sand", "tower_build_dark_elf"},
		locked_towers = {
			"tower_build_hermit_toad",
			"tower_build_ballista",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_demon_pit",
			"tower_build_rocket_gunners",
			"tower_build_arcane_wizard",
			"tower_build_barrel",
			"tower_build_royal_archers",
			"tower_build_ghost",
			"tower_build_ray",
			"tower_build_necromancer",
			"tower_build_elven_stargazers",
			"tower_build_arborean_emissary"
		},
		nav_mesh = {
			[41] = {51, 42},
			[42] = {51, 43, nil, 41},
			[43] = {44, nil, nil, 42},
			[44] = {45, nil, 43, 48},
			[45] = {46, nil, 43, 48},
			[46] = {nil, 45, 48, 47},
			[47] = {nil, 46, 48},
			[48] = {46, 44, 49, 47},
			[49] = {47, 48, 50},
			[50] = {48, 44, 51, 49},
			[51] = {50, 43, 41}
		}
	}},
	level_terrain_style = "tower_holder_sea_of_trees_17",
	locked_hero = false,
	max_upgrade_level = 6,
	nav_mesh = {
		{11, 2},
		{11, 3, nil, 1},
		{4, nil, 2, 11},
		{5, nil, 3, 8},
		{6, nil, 4, 8},
		{nil, 5, 8, 7},
		{nil, 6, 8},
		{6, 4, 9, 7},
		{7, 8, 10},
		{8, 4, 11, 9},
		{10, 3, 1}
	},
	required_exoskeletons = {"mecanica_camino_1_stage_1Def", "mecanica_camino_2_stage_1Def", "stage_1_portalDef"},
	required_sounds = {"enemies_terrain_dragons_1", "music_stage136", "stage_136"},
	required_textures = {"go_stage136_bg", "go_stage136", "go_enemies_terrain_9_1", "go_enemies_terrain_9_2", "go_enemies_terrain_3"},
	unlock_towers = {"tower_dragons_lvl4"}
}
