return {
	required_templates = {"kr1.generations.kr5.templates.level_031_templates", "kr1.template_groups.decal_achievement_saitam"},
	locked_hero = false,
	level_terrain_style = "tower_holder_sea_of_trees_10",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(150, 530)
	}, {
		pos = v(60, 270)
	}},
	custom_start_pos = {
		zoom = 1.2,
		pos = v(373, 380)
	},
	entities_list = {
		{
			["ui.nav_mesh_id"] = "14",
			template = "controller_stage_31_water_mechanic",
			["editor.game_mode"] = 1,
			pos = v(741, 353)
		},
		{
			["ui.nav_mesh_id"] = "34",
			template = "controller_stage_31_water_mechanic",
			["editor.game_mode"] = 2,
			pos = v(741, 353)
		},
		{
			["ui.nav_mesh_id"] = "54",
			template = "controller_stage_31_water_mechanic",
			["editor.game_mode"] = 3,
			pos = v(741, 353)
		},
		{
			template = "decal_achievement_saitam_stage31",
			pos = v(856, 63)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage31_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-30, 273)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(109, 552)
		},
		{
			["editor.flip"] = -1,
			template = "decal_defense_flag",
			pos = v(-57, 211)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-6, 328)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(89, 500)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(126, 606)
		},
		{
			kill_radius = 354,
			template = "decal_generic_kill_area",
			kill_area_id = 3,
			pos = v(333, 125)
		},
		{
			kill_radius = 353,
			template = "decal_generic_kill_area",
			kill_area_id = 1,
			pos = v(1117, 180)
		},
		{
			kill_radius = 266,
			template = "decal_generic_kill_area",
			kill_area_id = 2,
			pos = v(538, 553)
		},
		{
			kill_radius = 321,
			template = "decal_generic_kill_area",
			kill_area_id = 1,
			pos = v(1031, 590)
		},
		{
			template = "decal_stage_31_easter_egg_littledragon",
			["editor.game_mode"] = 1,
			pos = v(900, 661)
		},
		{
			template = "decal_stage_31_easter_egg_oogway",
			["editor.game_mode"] = 1,
			pos = v(178, 664)
		},
		{
			["editor.r"] = -7.539822,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(506, 103)
		},
		{
			["editor.r"] = -7.539822,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(555, 103)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(1110, 228)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(1110, 278)
		},
		{
			["editor.r"] = -6.684611,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(1126, 555)
		},
		{
			["editor.r"] = -5.131268,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 149,
			pos = v(486, 683)
		},
		{
			template = "stage_31_exo_fire_a",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_fire_b",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_fire_c",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_forest_1",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_forest_2",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_forest_3",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_waterfall_layer_1",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_waterfall_layer_2",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_waterfall_layer_3",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_waterfall_layer_4",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_waterfall_layer_5",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_waterfall_layer_6",
			pos = v(512, 384)
		},
		{
			template = "stage_31_exo_waterfall_layer_7",
			pos = v(512, 384)
		},
		{
			template = "stage_31_mask_burned_01",
			pos = v(512, 384)
		},
		{
			template = "stage_31_mask_burned_02",
			pos = v(512, 384)
		},
		{
			template = "stage_31_mask_burned_03",
			pos = v(512, 384)
		},
		{
			template = "stage_31_mask_shadow_top",
			pos = v(512, 384)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_blocked_elemental_wood",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(114, 197),
			["tower.default_rally_pos"] = v(72, 273)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_blocked_elemental_wood",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(446, 217),
			["tower.default_rally_pos"] = v(517, 258)
		},
		{
			["tower.holder_id"] = "26",
			template = "tower_holder_blocked_elemental_wood",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "26",
			pos = v(436, 455),
			["tower.default_rally_pos"] = v(535, 417)
		},
		{
			["tower.holder_id"] = "30",
			template = "tower_holder_blocked_elemental_wood",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "30",
			pos = v(1024, 481),
			["tower.default_rally_pos"] = v(971, 437)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_blocked_elemental_wood",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "24",
			pos = v(270, 552),
			["tower.default_rally_pos"] = v(185, 521)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_blocked_elemental_wood",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(752, 582),
			["tower.default_rally_pos"] = v(735, 514)
		},
		{
			["tower.holder_id"] = "28",
			template = "tower_holder_blocked_elemental_wood",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "28",
			pos = v(752, 582),
			["tower.default_rally_pos"] = v(735, 514)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(1019, 181),
			["tower.default_rally_pos"] = v(945, 229)
		},
		{
			["tower.holder_id"] = "31",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "31",
			pos = v(1019, 181),
			["tower.default_rally_pos"] = v(945, 229)
		},
		{
			["tower.holder_id"] = "51",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "51",
			pos = v(1019, 181),
			["tower.default_rally_pos"] = v(945, 229)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "21",
			pos = v(114, 197),
			["tower.default_rally_pos"] = v(49, 273)
		},
		{
			["tower.holder_id"] = "41",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "41",
			pos = v(114, 197),
			["tower.default_rally_pos"] = v(49, 273)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(389, 299),
			["tower.default_rally_pos"] = v(451, 377)
		},
		{
			["tower.holder_id"] = "33",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "33",
			pos = v(389, 299),
			["tower.default_rally_pos"] = v(451, 377)
		},
		{
			["tower.holder_id"] = "53",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "53",
			pos = v(389, 299),
			["tower.default_rally_pos"] = v(451, 377)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(103, 354),
			["tower.default_rally_pos"] = v(164, 315)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "22",
			pos = v(103, 354),
			["tower.default_rally_pos"] = v(164, 315)
		},
		{
			["tower.holder_id"] = "42",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "42",
			pos = v(103, 354),
			["tower.default_rally_pos"] = v(164, 315)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(137, 435),
			["tower.default_rally_pos"] = v(220, 459)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "23",
			pos = v(137, 435),
			["tower.default_rally_pos"] = v(220, 459)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(436, 455),
			["tower.default_rally_pos"] = v(513, 417)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(1024, 481),
			["tower.default_rally_pos"] = v(949, 437)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(270, 552),
			["tower.default_rally_pos"] = v(163, 521)
		},
		{
			["tower.holder_id"] = "44",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "44",
			pos = v(270, 552),
			["tower.default_rally_pos"] = v(163, 521)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(859, 566),
			["tower.default_rally_pos"] = v(831, 494)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_sea_of_trees_10",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(645, 570),
			["tower.default_rally_pos"] = v(647, 495)
		},
		{
			["tower.holder_id"] = "32",
			template = "tower_holder_sea_of_trees_11",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "32",
			pos = v(446, 217),
			["tower.default_rally_pos"] = v(495, 258)
		},
		{
			["tower.holder_id"] = "52",
			template = "tower_holder_sea_of_trees_11",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "52",
			pos = v(446, 217),
			["tower.default_rally_pos"] = v(495, 258)
		},
		{
			["tower.holder_id"] = "50",
			template = "tower_holder_sea_of_trees_11",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "50",
			pos = v(1024, 481),
			["tower.default_rally_pos"] = v(949, 437)
		},
		{
			["tower.holder_id"] = "29",
			template = "tower_holder_sea_of_trees_11",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "29",
			pos = v(859, 566),
			["tower.default_rally_pos"] = v(831, 494)
		},
		{
			["tower.holder_id"] = "49",
			template = "tower_holder_sea_of_trees_11",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "49",
			pos = v(859, 566),
			["tower.default_rally_pos"] = v(831, 494)
		},
		{
			["tower.holder_id"] = "27",
			template = "tower_holder_sea_of_trees_11",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "27",
			pos = v(645, 570),
			["tower.default_rally_pos"] = v(647, 495)
		},
		{
			["tower.holder_id"] = "47",
			template = "tower_holder_sea_of_trees_11",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "47",
			pos = v(645, 570),
			["tower.default_rally_pos"] = v(647, 495)
		},
		{
			["tower.holder_id"] = "48",
			template = "tower_holder_sea_of_trees_11",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "48",
			pos = v(752, 582),
			["tower.default_rally_pos"] = v(713, 514)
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
		available_towers = {"tower_build_elven_stargazers", "tower_build_arborean_emissary"},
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
	nav_mesh = {
		{12, 2},
		{13, 3, nil, 1},
		{4, 4, nil, 2},
		{6, nil, 3, 3},
		[6] = {7, nil, 4, 13},
		[7] = {8, nil, 6, 14},
		[8] = {9, nil, 7, 14},
		[9] = {10, nil, 8, 14},
		[10] = {nil, 9, 9, 11},
		[11] = {nil, 10, 14},
		[12] = {14, 13, 1},
		[13] = {14, 6, 2, 12},
		[14] = {10, 8, 13, 11}
	},
	required_exoskeletons = {
		"stage_31_fire_ADef",
		"stage_31_fire_BDef",
		"stage_31_fire_CDef",
		"stage_31_forest_01Def",
		"stage_31_forest_02Def",
		"stage_31_forest_03Def",
		"stage_31_fireball_ADef",
		"stage_31_fireball_BDef",
		"stage_31_fireball_CDef",
		"stage_31_waterfall_layer_1Def",
		"stage_31_waterfall_layer_2Def",
		"stage_31_waterfall_layer_3Def",
		"stage_31_waterfall_layer_4Def",
		"stage_31_waterfall_layer_5Def",
		"stage_31_waterfall_layer_6Def",
		"stage_31_waterfall_layer_7Def",
		"fuente_unitDef",
		"water_splash_unitDef",
		"charco_unitDef",
		"water_cracksDef",
		"stage31_wood_holder_cuernosDef",
		"stage31_wood_holder_dragon_rootDef",
		"stage31_wood_holder_dragonDef",
		"stage31_wood_holder_gradienteDef",
		"stage31_wood_holder_habilidad_1Def",
		"stage31_wood_holder_jarraDef",
		"stage31_wood_holder_jarrahojasDef",
		"stage31_wood_holder_rayo_explosionDef",
		"stage31_wood_holder_rayoDef",
		"stage31_wood_holder_root1Def",
		"stage31_wood_holder_root2Def",
		"stage31_wood_holder_root3Def",
		"stage31_wood_holder_root4Def",
		"stage31_wood_holder_animations_parcheDef",
		"stage_31_shadowDef",
		"ash_spiritDef",
		"stage_31_oogwayDef"
	},
	required_sounds = {"music_stage131", "enemies_terrain_wukong_1", "stage_31", "terrain_wukong_common"},
	required_textures = {"go_stage131_bg", "go_stage131", "go_enemies_terrain_8_1_a", "go_enemies_terrain_8_1_b", "go_wukong_elemental_holders"},
	unlock_towers = {"tower_pandas_lvl4"}
}
