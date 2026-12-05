return {
	required_templates = {"kr1.generations.kr5.templates.level_039_templates"},
	custom_spawn_pos = {{
		pos = v(813, 305)
	}, {
		pos = v(630, 130)
	}},
	custom_start_pos = {
		pos = v(512, 430),
		zoom = 1
	},
	entities_list = {
		{
			template = "controller_stage_39_boss",
			pos = v(494, 432)
		},
		{
			template = "decal_background",
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage39_0001",
			["render.sprites[1].z"] = 1000
		},
		{
			template = "decal_defend_point",
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			pos = v(770, 45)
		},
		{
			template = "decal_defend_point",
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			pos = v(1063, 211)
		},
		{
			template = "decal_defend_point",
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(-40, 222)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(697, 42)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(843, 54)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(1050, 149)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = -1,
			["editor.tag"] = 0,
			pos = v(-37, 158)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(1074, 270)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(-45, 280)
		},
		{
			template = "decal_stage_39_cocoon_center_2_back",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_39_cocoon_center_5_back",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_39_easter_egg_sheepy",
			pos = v(920, 668)
		},
		{
			template = "decal_stage_39_floor_veins_controller",
			pos = v(512, 384)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 145,
			["editor.path_id"] = 6,
			["editor.r"] = -4.468043,
			pos = v(527, 199)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 145,
			["editor.path_id"] = 7,
			["editor.r"] = -5.585054,
			pos = v(376, 255)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 145,
			["editor.path_id"] = 5,
			["editor.r"] = -3.630285,
			pos = v(728, 306)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 145,
			["editor.path_id"] = 4,
			["editor.r"] = -3.630285,
			pos = v(748, 343)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 145,
			["editor.path_id"] = 1,
			["editor.r"] = -6.073746,
			pos = v(236, 410)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 149,
			["editor.path_id"] = 3,
			["editor.r"] = -8.58702,
			pos = v(695, 576)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 145,
			["editor.path_id"] = 2,
			["editor.r"] = -7.068583,
			pos = v(387, 599)
		},
		{
			template = "stage_39_cocoon",
			path_index = {17},
			pos = v(279, 162),
			vena = "decal_stage_39_cocoon_vena_1"
		},
		{
			template = "stage_39_cocoon",
			path_index = {8},
			pos = v(-61, 441),
			vena = "decal_stage_39_cocoon_vena_4"
		},
		{
			template = "stage_39_cocoon",
			path_index = {14},
			pos = v(1137, 451),
			["render.sprites[1].flip_x"] = true,
			["render.sprites[2].flip_x"] = true,
			vena = "decal_stage_39_cocoon_vena_3"
		},
		{
			template = "stage_39_cocoon",
			path_index = {9},
			pos = v(247, 649),
			["render.sprites[1].flip_x"] = true,
			["render.sprites[2].flip_x"] = true,
			vena = "decal_stage_39_cocoon_vena_5"
		},
		{
			template = "stage_39_cocoon",
			path_index = {11},
			pos = v(786, 651),
			vena = "decal_stage_39_cocoon_vena_2"
		},
		{
			template = "stage_39_cocoon",
			path_index = {13},
			pos = v(1040, 651),
			["render.sprites[1].flip_x"] = true,
			["render.sprites[2].flip_x"] = true,
			vena = "decal_stage_39_cocoon_vena_2_2"
		},
		{
			template = "stage_39_cocoon_center_1",
			path_index = {6, 7},
			pos = v(512, 384)
		},
		{
			template = "stage_39_cocoon_center_2",
			path_index = {4, 5},
			pos = v(512, 384)
		},
		{
			template = "stage_39_cocoon_center_3",
			path_index = {3},
			pos = v(512, 384)
		},
		{
			template = "stage_39_cocoon_center_4",
			path_index = {2},
			pos = v(512, 384)
		},
		{
			template = "stage_39_cocoon_center_5",
			path_index = {1},
			pos = v(512, 384)
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(848, 107),
			["tower.default_rally_pos"] = v(755, 106),
			["tower.holder_id"] = "64"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(1065, 341),
			["tower.default_rally_pos"] = v(952, 286),
			["tower.holder_id"] = "58"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(898, 442),
			["tower.default_rally_pos"] = v(959, 381),
			["tower.holder_id"] = "60"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(256, 494),
			["tower.default_rally_pos"] = v(257, 421),
			["tower.holder_id"] = "62"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(547, 554),
			["tower.default_rally_pos"] = v(644, 541),
			["tower.holder_id"] = "66"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(138, 180),
			["tower.default_rally_pos"] = v(156, 265),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(628, 189),
			["tower.default_rally_pos"] = v(645, 120),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(437, 192),
			["tower.default_rally_pos"] = v(510, 236),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(896, 218),
			["tower.default_rally_pos"] = v(929, 296),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(702, 248),
			["tower.default_rally_pos"] = v(775, 228),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(32, 299),
			["tower.default_rally_pos"] = v(116, 272),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(239, 308),
			["tower.default_rally_pos"] = v(254, 247),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(835, 359),
			["tower.default_rally_pos"] = v(841, 305),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(133, 440),
			["tower.default_rally_pos"] = v(164, 390),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(829, 518),
			["tower.default_rally_pos"] = v(813, 601),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(959, 523),
			["tower.default_rally_pos"] = v(1053, 544),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			template = "tower_holder_sea_of_trees_19",
			["editor.game_mode"] = 0,
			pos = v(42, 569),
			["tower.default_rally_pos"] = v(105, 529),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		}
	},
	ignore_walk_backwards_paths = {
		8,
		9,
		10,
		11,
		12,
		13,
		14,
		15,
		16,
		17,
		18,
		19,
		20,
		21,
		22
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		locked_powers = {},
		locked_towers = {},
		max_upgrade_level = 6
	}, {
		nav_mesh = {
			[21] = {32, 22},
			[22] = {33, 23, nil, 21},
			[23] = {24, 24, nil, 22},
			[24] = {26, nil, 23, 23},
			[26] = {27, nil, 24, 33},
			[27] = {28, nil, 26, 34},
			[28] = {29, nil, 27, 34},
			[29] = {30, nil, 28, 34},
			[30] = {nil, 29, 29, 31},
			[31] = {nil, 30, 34},
			[32] = {34, 33, 21},
			[33] = {34, 26, 22, 32},
			[34] = {30, 28, 33, 31}
		}
	}, {
		available_towers = {"tower_build_hermit_toad", "tower_build_dwarf"},
		locked_towers = {
			"tower_build_necromancer",
			"tower_build_elven_stargazers",
			"tower_build_arborean_emissary",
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
			"tower_build_sand"
		},
		nav_mesh = {
			[41] = {52, 42},
			[42] = {53, 44, nil, 41},
			[44] = {47, nil, nil, 42},
			[47] = {48, nil, 44, 54},
			[48] = {49, nil, 47, 54},
			[49] = {50, nil, 48, 54},
			[50] = {nil, 49, 49, 51},
			[51] = {nil, 50, 54},
			[52] = {54, 53, 41},
			[53] = {54, 44, 42, 52},
			[54] = {50, 48, 53, 51}
		}
	}},
	level_terrain_style = "tower_holder_sea_of_trees_19",
	locked_hero = false,
	max_upgrade_level = 6,
	nav_mesh = {
		{12, 2, 3},
		{12, 4, 3, 1},
		{2, 4, nil, 1},
		{6, 5, 3, 2},
		{6, nil, nil, 4},
		{7, nil, 5, 8},
		{
			[3] = 6,
			[4] = 8
		},
		{7, 6, 10, 9},
		{nil, 8, 10},
		{9, 8, 12, 11},
		{9, 10, 12},
		{11, 2, 1}
	},
	required_exoskeletons = {
		"stage_39_stun_tower1Def",
		"stage_39_stun_tower2Def",
		"stage_39_stun_tower3Def",
		"stage_39_stun_tower4Def",
		"stage_39_stun_tower5Def",
		"stage_39_stun_towerDef",
		"stage_39_stun_tower_toweroutDef",
		"stage_39_spawnerDef",
		"stage_39_spawner_backDef",
		"stage_39_spawner_splashDef",
		"stage_39_spawner_splash2Def",
		"boss_stage_39Def",
		"spawner_centro_1Def",
		"spawner_centro_2_backDef",
		"spawner_centro_2_frontDef",
		"spawner_centro_3Def",
		"spawner_centro_4Def",
		"spawner_centro_5_backDef",
		"spawner_centro_5_frontDef",
		"stage_39_venas_spawner_01Def",
		"stage_39_venas_spawner_02Def",
		"stage_39_venas_spawner_02_02Def",
		"stage_39_venas_spawner_03Def",
		"stage_39_venas_spawner_04Def",
		"stage_39_venas_spawner_05Def"
	},
	required_sounds = {"enemies_terrain_dragons_1", "music_stage139", "stage_139"},
	required_textures = {"go_stage139_bg", "go_stage139", "go_enemies_terrain_9_1", "go_enemies_terrain_9_2", "go_enemies_terrain_9_3", "go_enemies_terrain_9_4", "go_enemies_terrain_3"}
}
