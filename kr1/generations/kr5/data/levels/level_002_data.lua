return {
	required_templates = {"kr1.template_groups.decal_water", "kr1.template_groups.decal_stage_02", "kr1.generations.kr5.templates.level_002_templates", "kr1.template_groups.decal_arborean_baby_clickeable"},
	locked_hero = false,
	level_terrain_style = "tower_holder_forest",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(112.39512, 350.416398)
	}, {
		pos = v(157.972865, 376.803514)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(0, 380)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain1AmbienceSoundBirds"}
		},
		{
			template = "decal_arborean_baby_clickeable",
			pos = v(515, 428)
		},
		{
			template = "decal_arborean_baby_clickeable",
			["render.sprites[1].flip_x"] = true,
			pos = v(428, 469)
		},
		{
			template = "decal_arborean_baby_clickeable",
			["render.sprites[1].flip_x"] = true,
			pos = v(504, 511)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage02_0001",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3100,
			["render.sprites[1].name"] = "stage_2_mask_path",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 3,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(113, 393)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(38, 374)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(182, 406)
		},
		{
			["delayed_play.min_delay"] = 10,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_02_butterfly_1",
			["delayed_play.max_delay"] = 30,
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 15,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_02_butterfly_2",
			["delayed_play.max_delay"] = 35,
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 12,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_02_butterfly_3",
			["delayed_play.max_delay"] = 32,
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_stage_02_elder_rune",
			["editor.game_mode"] = 1,
			pos = v(567, 522)
		},
		{
			template = "decal_stage_02_elder_rune_static",
			["editor.game_mode"] = 2,
			pos = v(567, 522)
		},
		{
			template = "decal_stage_02_elder_rune_static",
			["editor.game_mode"] = 3,
			pos = v(567, 522)
		},
		{
			template = "decal_stage_02_fishing_link",
			pos = v(380, 209)
		},
		{
			template = "decal_stage_02_fishing_link_water_splash",
			pos = v(327, 110)
		},
		{
			template = "decal_stage_02_lion_king",
			pos = v(979, 428)
		},
		{
			template = "decal_stage_02_wisps",
			pos = v(512, 384)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(316, 7),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(115, 10),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(211, 12),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(381, 14),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(273, 21),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(232, 39),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(133, 40),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(361, 43),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(301, 52),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(34, 56),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(191, 59),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(241, 74),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(137, 83),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(322, 87),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(379, 91),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(207, 98),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(36, 106),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(265, 111),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(124, 116),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_waterfall",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage_2_props_waterfall",
			pos = v(-192, 286),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_waterfall_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage_2_props_waterfall_splash",
			pos = v(6, 113),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -0.558505,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(148, 20),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -1.064651,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(182, 24),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -0.837758,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(326, 49),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -0.296706,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(352, 59),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -0.087266,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(78, 76),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -0.628319,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(6, 81),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = 0.017453,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(258, 91),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -0.05236,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(79, 98),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -0.191986,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(37, 108),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = 0.139626,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(278, 113),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -9.513224e-15,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 164,
			pos = v(1062, 224)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 166,
			pos = v(1062, 532)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(539, 216),
			["tower.default_rally_pos"] = v(589, 294)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(293, 257),
			["tower.default_rally_pos"] = v(314, 346)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(846, 266),
			["tower.default_rally_pos"] = v(854, 206)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(738, 270),
			["tower.default_rally_pos"] = v(684, 217)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(961, 273),
			["tower.default_rally_pos"] = v(932, 218)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(393, 279),
			["tower.default_rally_pos"] = v(430, 354)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(572, 355),
			["tower.default_rally_pos"] = v(507, 316)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(264, 392),
			["tower.default_rally_pos"] = v(217, 327)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(646, 402),
			["tower.default_rally_pos"] = v(686, 337)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(847, 466),
			["tower.default_rally_pos"] = v(771, 523)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(921, 511),
			["tower.default_rally_pos"] = v(832, 578)
		},
		{
			template = "trees_guardian_tree",
			pos = v(77, 448)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_mage_3", "tower_engineer_3"}
	}, {
		max_upgrade_level = 3,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_mage_3", "tower_engineer_3"}
	}, {
		max_upgrade_level = 3,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_mage_3", "tower_engineer_3"}
	}},
	nav_mesh = {
		{5, nil, nil, 2},
		{3, 1},
		{4, nil, 2},
		{7, 5, 3},
		{6, nil, 1, 4},
		{8, nil, 5, 7},
		{9, 6, 4},
		{10, nil, 6, 9},
		{11, 8, 7},
		{
			[3] = 8,
			[4] = 11
		},
		{nil, 10, 9}
	},
	required_exoskeletons = {"Stage02TreePart2Def", "Stage02TreeDef", "stage_2_butterfly_2Def", "stage_2_butterfly_3Def", "stage_2_wisps_1Def", "stage_2_butterfly_1Def", "stage_2_wisps_2Def"},
	required_sounds = {"music_stage102", "enemies_sea_of_trees", "stage_02", "terrain_1_common"},
	required_textures = {"go_enemies_sea_of_trees", "go_stages_sea_of_trees", "go_stage102_bg", "go_stage102"}
}
