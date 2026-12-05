return {
	required_templates = {"kr1.generations.kr5.templates.level_037_templates", "kr1.template_groups.decal_stage_36"},
	locked_hero = false,
	level_terrain_style = "tower_holder_sea_of_trees_17",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-61, 555)
	}, {
		pos = v(-70, 296)
	}},
	custom_start_pos = {
		zoom = 1,
		pos = v(373, 380)
	},
	entities_list = {
		{
			template = "controller_stage_37_dragon_boss",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage37_0001",
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(6, 6)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-70, 296)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-61, 555)
		},
		{
			["editor.flip"] = -1,
			template = "decal_defense_flag",
			pos = v(-74, 237)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-74, 348)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-60, 497)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-61, 602)
		},
		{
			template = "decal_stage_37_bridge",
			pos = v(486, 323)
		},
		{
			template = "decal_stage_37_easter_daenerys",
			["editor.game_mode"] = 1,
			pos = v(398, 514)
		},
		{
			template = "decal_stage_37_easter_egg_how_to_train_dragon",
			["editor.game_mode"] = 1,
			pos = v(822, 676)
		},
		{
			template = "decal_stage_37_fires_exo",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_37_layer01",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_37_layer02",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_37_mask_01",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_37_mask_02",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_37_mask_03",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_37_mask_04",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_37_mask_05",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_37_mask_islas",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_37_tall_tower_left",
			pos = v(342, 557)
		},
		{
			template = "decal_stage_37_tall_tower_mid",
			pos = v(623, 383)
		},
		{
			template = "decal_stage_37_tall_tower_right",
			pos = v(1053, 244)
		},
		{
			["editor.r"] = -5.201081,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(1081, 519)
		},
		{
			["editor.r"] = -5.201081,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(1042, 534)
		},
		{
			["editor.r"] = -5.201081,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(1075, 561)
		},
		{
			["editor.r"] = -5.166175,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(644, 655)
		},
		{
			["tower.holder_id"] = "64",
			["ui.nav_mesh_id"] = "64",
			template = "stage_37_barrack_dragon_wardens",
			["editor.game_mode"] = 1,
			pos = v(555, 300),
			["tower.default_rally_pos"] = v(755, 163)
		},
		{
			["tower.holder_id"] = "62",
			["ui.nav_mesh_id"] = "62",
			template = "stage_37_barrack_dragon_wardens",
			["editor.game_mode"] = 1,
			pos = v(301, 507),
			["tower.default_rally_pos"] = v(227, 439)
		},
		{
			["tower.holder_id"] = "62",
			["ui.nav_mesh_id"] = "62",
			template = "stage_37_barrack_dragon_wardens",
			["editor.game_mode"] = 2,
			pos = v(301, 507),
			["tower.default_rally_pos"] = v(227, 439)
		},
		{
			template = "stage_37_paths_controller",
			pos = v(512, 384)
		},
		{
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9",
			template = "tower_dragons_warden",
			["editor.game_mode"] = 1,
			pos = v(475, 204),
			["tower.default_rally_pos"] = v(429, 402)
		},
		{
			["tower.holder_id"] = "49",
			["ui.nav_mesh_id"] = "49",
			template = "tower_dragons_warden",
			["editor.game_mode"] = 3,
			pos = v(475, 204),
			["tower.default_rally_pos"] = v(429, 402)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(646, 156),
			["tower.default_rally_pos"] = v(728, 123)
		},
		{
			["tower.holder_id"] = "28",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "28",
			pos = v(646, 156),
			["tower.default_rally_pos"] = v(728, 123)
		},
		{
			["tower.holder_id"] = "48",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "48",
			pos = v(646, 156),
			["tower.default_rally_pos"] = v(728, 123)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(62, 207),
			["tower.default_rally_pos"] = v(62, 301)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "21",
			pos = v(62, 207),
			["tower.default_rally_pos"] = v(62, 301)
		},
		{
			["tower.holder_id"] = "41",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "41",
			pos = v(62, 207),
			["tower.default_rally_pos"] = v(62, 301)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(752, 240),
			["tower.default_rally_pos"] = v(819, 198)
		},
		{
			["tower.holder_id"] = "27",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "27",
			pos = v(752, 240),
			["tower.default_rally_pos"] = v(819, 198)
		},
		{
			["tower.holder_id"] = "47",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "47",
			pos = v(752, 240),
			["tower.default_rally_pos"] = v(819, 198)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(295, 308),
			["tower.default_rally_pos"] = v(316, 390)
		},
		{
			["tower.holder_id"] = "30",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "30",
			pos = v(295, 308),
			["tower.default_rally_pos"] = v(316, 390)
		},
		{
			["tower.holder_id"] = "50",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "50",
			pos = v(295, 308),
			["tower.default_rally_pos"] = v(316, 390)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(146, 374),
			["tower.default_rally_pos"] = v(144, 299)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "22",
			pos = v(146, 374),
			["tower.default_rally_pos"] = v(144, 299)
		},
		{
			["tower.holder_id"] = "42",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "42",
			pos = v(146, 374),
			["tower.default_rally_pos"] = v(144, 299)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(740, 427),
			["tower.default_rally_pos"] = v(769, 375)
		},
		{
			["tower.holder_id"] = "25",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "25",
			pos = v(740, 427),
			["tower.default_rally_pos"] = v(769, 375)
		},
		{
			["tower.holder_id"] = "45",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "45",
			pos = v(740, 427),
			["tower.default_rally_pos"] = v(769, 375)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(927, 467),
			["tower.default_rally_pos"] = v(1000, 430)
		},
		{
			["tower.holder_id"] = "26",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "26",
			pos = v(927, 467),
			["tower.default_rally_pos"] = v(1000, 430)
		},
		{
			["tower.holder_id"] = "46",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "46",
			pos = v(927, 467),
			["tower.default_rally_pos"] = v(1000, 430)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(498, 577),
			["tower.default_rally_pos"] = v(578, 537)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "24",
			pos = v(498, 577),
			["tower.default_rally_pos"] = v(578, 537)
		},
		{
			["tower.holder_id"] = "44",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "44",
			pos = v(498, 577),
			["tower.default_rally_pos"] = v(578, 537)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(112, 579),
			["tower.default_rally_pos"] = v(75, 507)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "23",
			pos = v(112, 579),
			["tower.default_rally_pos"] = v(75, 507)
		},
		{
			["tower.holder_id"] = "43",
			template = "tower_holder_sea_of_trees_17",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "43",
			pos = v(112, 579),
			["tower.default_rally_pos"] = v(75, 507)
		},
		{
			["tunnel.name"] = "1",
			template = "tunnel_KR5",
			["tunnel.place_pi"] = 5,
			["tunnel.pick_ni"] = 133,
			["tunnel.pick_pi"] = 2,
			pos = v(669, -33)
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {
		nav_mesh = {
			[21] = {30, 22},
			[22] = {30, 23, nil, 21},
			[23] = {24, nil, nil, 22},
			[24] = {25, nil, 23, 25},
			[25] = {26, 24, 30, 27},
			[26] = {
				[3] = 25,
				[4] = 27
			},
			[27] = {26, 25, 28, 28},
			[28] = {27, nil, 30},
			[30] = {28, 24, 22, 21},
			[62] = {}
		}
	}, {
		available_towers = {},
		locked_towers = {},
		nav_mesh = {
			[41] = {50, 42},
			[42] = {50, 43, nil, 41},
			[43] = {44, nil, nil, 42},
			[44] = {45, nil, 43, 49},
			[45] = {46, nil, 44, 47},
			[46] = {
				[3] = 45,
				[4] = 47
			},
			[47] = {46, 45, 49, 48},
			[48] = {47, 45, 49},
			[49] = {48, 44, 50},
			[50] = {45, 43, 41, 49}
		}
	}},
	nav_mesh = {
		{10, 2},
		{10, 3, nil, 1},
		{4, nil, nil, 2},
		{5, nil, 3, 9},
		{6, 4, nil, 7},
		{
			[3] = 5,
			[4] = 7
		},
		{6, 5, 9, 8},
		{7, 5, 9},
		{8, 4, 10},
		{7, nil, 1, 9},
		[62] = {},
		[64] = {}
	},
	required_exoskeletons = {"mecanica_camino_2_stage_2Def", "fuego_fx_stage2_fire1Def", "fuego_fx_stage2_fire2Def", "fuego_fx_stage2_fire3Def", "fuego_fx_stage2_fire6Def", "fuego_fx_stage2_fire7Def", "daenerys_easter_eggDef"},
	required_sounds = {"enemies_terrain_dragons_1", "music_stage137", "stage_137"},
	required_textures = {"go_stage137_bg", "go_stage137", "go_enemies_terrain_9_1", "go_enemies_terrain_9_2", "go_enemies_terrain_3"}
}
