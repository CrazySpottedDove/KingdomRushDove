return {
	required_templates = {"kr1.template_groups.decal_achievement_saitam", "kr1.template_groups.controller_lava_splash", "kr1.generations.kr5.templates.level_035_templates", "kr1.template_groups.fx_fireball"},
	custom_spawn_pos = {{
		pos = v(543, 89)
	}, {
		pos = v(1085, 190)
	}},
	custom_start_pos = {
		pos = v(512, 384),
		zoom = 1.2
	},
	entities_list = {
		{
			template = "controller_stage_35",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_35_bull_king",
			["editor.game_mode"] = 1,
			pos = v(517, 533)
		},
		{
			template = "controller_stage_35_golden_eyed_left",
			pos = v(422, 505)
		},
		{
			template = "controller_stage_35_golden_eyed_right",
			pos = v(611, 505)
		},
		{
			template = "controller_stage_35_lava_splash",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_35_portal_left",
			pos = v(-23, 470)
		},
		{
			template = "controller_stage_35_portal_right",
			pos = v(1042, 473)
		},
		{
			template = "controller_stage_35_princess_powers",
			pos = v(502, 404)
		},
		{
			template = "controller_stage_35_redboy_powers",
			pos = v(527, 404)
		},
		{
			template = "controller_stage_35_small_spawner",
			["editor.game_mode"] = 1,
			pos = v(403, 416),
			spawner_nmbr = 2
		},
		{
			template = "controller_stage_35_small_spawner",
			["editor.game_mode"] = 1,
			pos = v(199, 456),
			spawner_nmbr = 3
		},
		{
			template = "controller_stage_35_small_spawner",
			["editor.game_mode"] = 1,
			pos = v(817, 494),
			spawner_nmbr = 1
		},
		{
			template = "controller_stage_35_water_splash",
			pos = v(512, 384)
		},
		{
			template = "decal_achievement_saitam_stage35",
			pos = v(756, 46)
		},
		{
			template = "decal_background",
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage35_0001",
			["render.sprites[1].z"] = 1000
		},
		{
			template = "decal_defend_point",
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(543, 89)
		},
		{
			template = "decal_defend_point",
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			pos = v(1085, 190)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(461, 88)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(624, 88)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = -1,
			["editor.tag"] = 0,
			pos = v(1116, 112)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(1071, 261)
		},
		{
			template = "decal_generic_kill_area_rect",
			kill_area_id = 1,
			kill_size = v(489.285714, 382.142857),
			pos = v(358, 145)
		},
		{
			template = "decal_generic_kill_area_rect",
			kill_area_id = 2,
			kill_size = v(411.428571, 800),
			pos = v(402, 380)
		},
		{
			template = "decal_generic_kill_area_rect",
			kill_area_id = 1,
			kill_size = v(317.857143, 617.857143),
			pos = v(2, 439)
		},
		{
			template = "decal_generic_kill_area_rect",
			kill_area_id = 1,
			kill_size = v(446.428571, 296.428571),
			pos = v(125, 728)
		},
		{
			template = "decal_stage_35_fume_entradas",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_35_mask_boss_bull",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_35_mask_boss_bull_left",
			pos = v(512, 400)
		},
		{
			template = "decal_stage_35_mask_boss_bull_right",
			pos = v(524, 400)
		},
		{
			template = "decal_stage_35_mask_path_open",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_35_mask_princess_bottom",
			pos = v(507, 387)
		},
		{
			template = "decal_stage_35_mask_princess_top",
			pos = v(507, 387)
		},
		{
			template = "decal_stage_35_mask_redboy_bottom",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_35_mask_redboy_top",
			pos = v(512, 384)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 130,
			["editor.path_id"] = 7,
			["editor.r"] = -3.141593,
			pos = v(28, 420)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 130,
			["editor.path_id"] = 8,
			["editor.r"] = -6.283185,
			pos = v(975, 427)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 130,
			["editor.path_id"] = 6,
			["editor.r"] = -4.712389,
			pos = v(637, 501)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 130,
			["editor.path_id"] = 5,
			["editor.r"] = -4.712389,
			pos = v(384, 506)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 130,
			["editor.path_id"] = 1,
			["editor.r"] = -4.712389,
			pos = v(203, 657)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 130,
			["editor.path_id"] = 2,
			["editor.r"] = -4.712389,
			pos = v(251, 657)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 130,
			["editor.path_id"] = 3,
			["editor.r"] = -4.712389,
			pos = v(775, 657)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 130,
			["editor.path_id"] = 4,
			["editor.r"] = -4.712389,
			pos = v(822, 657)
		},
		{
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 2,
			pos = v(364, 209),
			["tower.default_rally_pos"] = v(305, 292),
			["tower.holder_id"] = "21",
			["ui.nav_mesh_id"] = "21"
		},
		{
			template = "tower_holder_blocked_elemental_fire",
			["editor.game_mode"] = 2,
			pos = v(180, 309),
			["tower.default_rally_pos"] = v(214, 241),
			["tower.holder_id"] = "23",
			["ui.nav_mesh_id"] = "23"
		},
		{
			template = "tower_holder_blocked_elemental_metal",
			["editor.game_mode"] = 1,
			pos = v(180, 309),
			["tower.default_rally_pos"] = v(214, 241),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3",
			unlock_holder_type = "tower_holder_sea_of_trees_16"
		},
		{
			template = "tower_holder_blocked_elemental_metal",
			["editor.game_mode"] = 1,
			pos = v(831, 313),
			should_flip = true,
			["tower.default_rally_pos"] = v(740, 270),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		},
		{
			template = "tower_holder_blocked_elemental_metal",
			["editor.game_mode"] = 2,
			pos = v(831, 313),
			should_flip = true,
			["tower.default_rally_pos"] = v(740, 270),
			["tower.holder_id"] = "32",
			["ui.nav_mesh_id"] = "32"
		},
		{
			template = "tower_holder_blocked_elemental_water",
			["editor.game_mode"] = 2,
			pos = v(660, 184),
			should_flip = true,
			["tower.default_rally_pos"] = v(545, 197),
			["tower.holder_id"] = "33",
			["ui.nav_mesh_id"] = "33"
		},
		{
			template = "tower_holder_blocked_elemental_wood",
			["editor.game_mode"] = 2,
			pos = v(818, 448),
			should_flip = true,
			["tower.default_rally_pos"] = v(825, 395),
			["tower.holder_id"] = "29",
			["ui.nav_mesh_id"] = "29"
		},
		{
			template = "tower_holder_blocked_stage_35_house_1",
			["editor.game_mode"] = 1,
			pos = v(-21, 249),
			["tower.default_rally_pos"] = v(120, 240),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2",
			unlock_holder_type = "tower_holder_sea_of_trees_16"
		},
		{
			template = "tower_holder_blocked_stage_35_house_2",
			["editor.game_mode"] = 1,
			pos = v(913, 585),
			["tower.default_rally_pos"] = v(814, 558),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10",
			unlock_holder_type = "tower_holder_sea_of_trees_16"
		},
		{
			template = "tower_holder_blocked_stage_35_house_3",
			["editor.game_mode"] = 1,
			pos = v(184, 525),
			["tower.default_rally_pos"] = v(269, 575),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5",
			unlock_holder_type = "tower_holder_sea_of_trees_16"
		},
		{
			template = "tower_holder_blocked_stage_35_house_4",
			["editor.game_mode"] = 1,
			pos = v(933, 283),
			["tower.default_rally_pos"] = v(925, 210),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11",
			unlock_holder_type = "tower_holder_sea_of_trees_16"
		},
		{
			template = "tower_holder_blocked_stage_35_house_5",
			["editor.game_mode"] = 1,
			pos = v(818, 448),
			["tower.default_rally_pos"] = v(825, 395),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9",
			unlock_holder_type = "tower_holder_sea_of_trees_16"
		},
		{
			template = "tower_holder_blocked_stage_35_house_6",
			["editor.game_mode"] = 1,
			pos = v(201, 420),
			["tower.default_rally_pos"] = v(300, 425),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4",
			unlock_holder_type = "tower_holder_sea_of_trees_16"
		},
		{
			template = "tower_holder_blocked_stage_35_house_7",
			["editor.game_mode"] = 1,
			pos = v(401, 367),
			["tower.default_rally_pos"] = v(395, 301),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6",
			unlock_holder_type = "tower_holder_sea_of_trees_16"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 1,
			pos = v(660, 184),
			["tower.default_rally_pos"] = v(545, 197),
			["tower.holder_id"] = "13",
			["ui.nav_mesh_id"] = "13"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(660, 184),
			["tower.default_rally_pos"] = v(545, 197),
			["tower.holder_id"] = "53",
			["ui.nav_mesh_id"] = "53"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 1,
			pos = v(364, 209),
			["tower.default_rally_pos"] = v(305, 292),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(364, 209),
			["tower.default_rally_pos"] = v(305, 292),
			["tower.holder_id"] = "41",
			["ui.nav_mesh_id"] = "41"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 2,
			pos = v(-21, 249),
			["tower.default_rally_pos"] = v(120, 240),
			["tower.holder_id"] = "22",
			["ui.nav_mesh_id"] = "22"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(-21, 249),
			["tower.default_rally_pos"] = v(120, 240),
			["tower.holder_id"] = "42",
			["ui.nav_mesh_id"] = "42"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 2,
			pos = v(933, 283),
			["tower.default_rally_pos"] = v(925, 210),
			["tower.holder_id"] = "31",
			["ui.nav_mesh_id"] = "31"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(933, 283),
			["tower.default_rally_pos"] = v(925, 210),
			["tower.holder_id"] = "51",
			["ui.nav_mesh_id"] = "51"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(180, 309),
			["tower.default_rally_pos"] = v(214, 241),
			["tower.holder_id"] = "43",
			["ui.nav_mesh_id"] = "43"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(831, 313),
			["tower.default_rally_pos"] = v(740, 270),
			["tower.holder_id"] = "52",
			["ui.nav_mesh_id"] = "52"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 1,
			pos = v(614, 322),
			["tower.default_rally_pos"] = v(719, 369),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 2,
			pos = v(614, 322),
			["tower.default_rally_pos"] = v(719, 369),
			["tower.holder_id"] = "28",
			["ui.nav_mesh_id"] = "28"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(614, 322),
			["tower.default_rally_pos"] = v(719, 369),
			["tower.holder_id"] = "48",
			["ui.nav_mesh_id"] = "48"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 1,
			pos = v(524, 354),
			["tower.default_rally_pos"] = v(477, 290),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 2,
			pos = v(524, 354),
			["tower.default_rally_pos"] = v(477, 290),
			["tower.holder_id"] = "27",
			["ui.nav_mesh_id"] = "27"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(524, 354),
			["tower.default_rally_pos"] = v(477, 290),
			["tower.holder_id"] = "47",
			["ui.nav_mesh_id"] = "47"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 2,
			pos = v(401, 367),
			["tower.default_rally_pos"] = v(395, 301),
			["tower.holder_id"] = "26",
			["ui.nav_mesh_id"] = "26"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(401, 367),
			["tower.default_rally_pos"] = v(395, 301),
			["tower.holder_id"] = "46",
			["ui.nav_mesh_id"] = "46"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 2,
			pos = v(201, 420),
			["tower.default_rally_pos"] = v(300, 425),
			["tower.holder_id"] = "24",
			["ui.nav_mesh_id"] = "24"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(201, 420),
			["tower.default_rally_pos"] = v(300, 425),
			["tower.holder_id"] = "44",
			["ui.nav_mesh_id"] = "44"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(818, 448),
			["tower.default_rally_pos"] = v(825, 395),
			["tower.holder_id"] = "49",
			["ui.nav_mesh_id"] = "49"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 2,
			pos = v(184, 525),
			["tower.default_rally_pos"] = v(269, 575),
			["tower.holder_id"] = "25",
			["ui.nav_mesh_id"] = "25"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(184, 525),
			["tower.default_rally_pos"] = v(269, 575),
			["tower.holder_id"] = "45",
			["ui.nav_mesh_id"] = "45"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 2,
			pos = v(913, 585),
			["tower.default_rally_pos"] = v(814, 558),
			["tower.holder_id"] = "30",
			["ui.nav_mesh_id"] = "30"
		},
		{
			template = "tower_holder_sea_of_trees_16",
			["editor.game_mode"] = 3,
			pos = v(913, 585),
			["tower.default_rally_pos"] = v(814, 558),
			["tower.holder_id"] = "50",
			["ui.nav_mesh_id"] = "50"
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
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			{33, 26, 22},
			{21, 23},
			{26, 24, 22},
			{26, 25, nil, 23},
			{26, nil, nil, 24},
			{27, nil, 23, 21},
			{28, nil, 26, 21},
			{32, 29, 27, 33},
			{nil, 30, 28, 32},
			{
				[4] = 29
			},
			{nil, 30, 32},
			{31, 29, 28, 33},
			{32, 28, 21}
		}
	}, {
		available_towers = {},
		locked_towers = {},
		nav_mesh = {
			[41] = {53, 46, 42},
			[42] = {41, 43},
			[43] = {46, 44, 42},
			[44] = {46, 45, nil, 43},
			[45] = {46, nil, nil, 44},
			[46] = {47, 45, 43, 41},
			[47] = {48, nil, 46, 41},
			[48] = {52, 49, 47, 53},
			[49] = {nil, 50, 48, 52},
			[50] = {
				[4] = 49
			},
			[51] = {nil, 50, 52},
			[52] = {51, 49, 48, 53},
			[53] = {52, 48, 41}
		}
	}},
	level_terrain_style = "tower_holder_sea_of_trees_16",
	locked_hero = false,
	max_upgrade_level = 6,
	nav_mesh = {
		{13, 6, 2},
		{1, 3},
		{6, 4, nil, 2},
		{6, 5, nil, 3},
		{6, nil, nil, 4},
		{7, 5, 3, 1},
		{8, nil, 6, 1},
		{12, 9, 7, 13},
		{nil, 10, 8, 12},
		{
			[4] = 9
		},
		{nil, 10, nil, 12},
		{11, 9, 8, 13},
		{12, 8, 1}
	},
	required_exoskeletons = {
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
		"fireholder_cuernosDef",
		"fireholder_dragonDef",
		"fireholder_dragon_executionDef",
		"fireholder_dragon_rootDef",
		"fireholder_gradienteDef",
		"fireholder_habilidad_1Def",
		"fireholder_jarraDef",
		"fireholder_jarrahojasDef",
		"fireholder_rayoDef",
		"fireholder_rayo_explosionDef",
		"fireholder_dragon_executionDef",
		"dirtholder_cuernosDef",
		"dirtholder_dragonDef",
		"dirtholder_gradienteDef",
		"dirtholder_habilidad_1Def",
		"dirtholder_jarraDef",
		"dirtholder_jarrahojasDef",
		"dirtholder_parcheDef",
		"dirtholder_rayo_explosionDef",
		"dirtholder_rayoDef",
		"stage33_water_mistDef",
		"stage33_water_holder_animations_parcheDef",
		"stage33_water_holder_cuernosDef",
		"stage33_water_holder_dragonDef",
		"stage33_water_holder_gradienteDef",
		"stage33_water_holder_habilidad_1Def",
		"stage33_water_holder_healDef",
		"stage33_water_holder_jarraDef",
		"stage33_water_holder_jarrahojasDef",
		"stage33_water_holder_rayo_explosionDef",
		"stage33_water_holder_rayoDef",
		"stage33_water_dragonflyDef",
		"stage33_water_dragonrootDef",
		"stage33_water_debuff_midDef",
		"ironfan_stage5Def",
		"redboy_stage5Def",
		"stage_35_fireball_lDef",
		"stage_35_fireball_rDef",
		"stage5_samadhi_1Def",
		"stage5_samadhi_2Def",
		"stage_35_boss_bull_1Def",
		"stage_35_boss_bull_2Def",
		"stage_35_domoDef",
		"stage_35_fx_animeDef",
		"stage_35_hitDef",
		"stage_35_stun_towerDef",
		"goldholder_coin_splashDef",
		"goldholder_cuernosDef",
		"goldholder_dragon_rootDef",
		"goldholder_dragonDef",
		"goldholder_gradienteDef",
		"goldholder_habilidad_1Def",
		"goldholder_jarraDef",
		"goldholder_jarrahojasDef",
		"goldholder_rayo_explosionDef",
		"goldholder_rayoDef",
		"stage_5_puerta_princessDef",
		"stage_5_puerta_redboyDef",
		"stage_5_spawnerDef",
		"stage_5_splash_aguaDef",
		"stage_5_splash_lavaDef",
		"stage_35_stun_unitDef",
		"stage_35_areaattackDef",
		"stage5_destruccion_holderDef",
		"stage5_destruccion_holder_sinojosDef",
		"stage_5_cinematicaDef",
		"spawner_golden_beastDef",
		"stage_5_spawner_fxDef",
		"stage_35_explosion_pathDef",
		"stage_5_bloqueo_pathDef",
		"stage_5_pokebola_tntDef",
		"stage_35_fumeDef"
	},
	required_sounds = {"music_stage135", "enemies_terrain_wukong_1", "enemies_terrain_wukong_2", "enemies_terrain_wukong_3", "stage_35", "terrain_wukong_common", "tower_rocket_gunners"},
	required_textures = {"go_stage135_bg", "go_stage135", "go_enemies_terrain_8_1_b", "go_enemies_terrain_8_2_b", "go_enemies_terrain_8_3", "go_wukong_elemental_holders"}
}
