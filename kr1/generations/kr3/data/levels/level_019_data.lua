return {
	required_templates = {"kr1.generations.kr3.templates.level_019_templates"},
	show_comic_idx = 8,
	locked_hero = false,
	level_terrain_style = "tower_holder_bittering_rancor",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"MetropolisAmbienceSound"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage19_0001",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 624,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage19_0002",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(65, 242)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(65, 467)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(55, 168)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(44, 306)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(44, 397)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(39, 523)
		},
		{
			template = "decal_s19_drizzt",
			pos = v(107, 656)
		},
		{
			template = "decal_wisp_1",
			pos = v(822, 91)
		},
		{
			template = "decal_wisp_1",
			pos = v(319, 104)
		},
		{
			template = "decal_wisp_1",
			pos = v(121, 120)
		},
		{
			template = "decal_wisp_1",
			pos = v(319, 746)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_10",
			["delayed_play.max_delay"] = 6,
			pos = v(705, 732),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_2",
			pos = v(383, 85)
		},
		{
			template = "decal_wisp_2",
			pos = v(887, 91)
		},
		{
			template = "decal_wisp_2",
			pos = v(193, 115)
		},
		{
			template = "decal_wisp_2",
			pos = v(-38, 710)
		},
		{
			template = "decal_wisp_2",
			pos = v(382, 757)
		},
		{
			template = "decal_wisp_3",
			pos = v(745, 95)
		},
		{
			template = "decal_wisp_3",
			pos = v(953, 100)
		},
		{
			template = "decal_wisp_3",
			pos = v(244, 127)
		},
		{
			template = "decal_wisp_3",
			pos = v(46, 142)
		},
		{
			template = "decal_wisp_3",
			pos = v(244, 742)
		},
		{
			template = "decal_wisp_3",
			pos = v(771, 742)
		},
		{
			template = "decal_wisp_4",
			pos = v(202, 587)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_6",
			["delayed_play.max_delay"] = 6,
			pos = v(881, 310),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_7",
			["delayed_play.max_delay"] = 6,
			pos = v(989, 284),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_8",
			["delayed_play.max_delay"] = 6,
			pos = v(455, 83),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 20,
			pos = v(579, 77)
		},
		{
			["editor.r"] = 0.174533,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(986, 162)
		},
		{
			["editor.r"] = -0.174533,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(986, 572)
		},
		{
			["editor.r"] = -0.174533,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(986, 620)
		},
		{
			["editor.r"] = 1.396263,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(557, 708)
		},
		{
			template = "paralyzing_tree",
			pos = v(605, 325)
		},
		{
			template = "paralyzing_tree",
			pos = v(646, 650)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(431, 157),
			["tower.default_rally_pos"] = v(400, 251)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(673, 157),
			["tower.default_rally_pos"] = v(749, 219)
		},
		{
			["tower.holder_id"] = "09",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(867, 245),
			["tower.default_rally_pos"] = v(870, 169)
		},
		{
			["tower.holder_id"] = "01",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(280, 314),
			["tower.default_rally_pos"] = v(269, 251)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(496, 322),
			["tower.default_rally_pos"] = v(530, 242)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(717, 326),
			["tower.default_rally_pos"] = v(644, 252)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(820, 355),
			["tower.default_rally_pos"] = v(764, 455)
		},
		{
			["tower.holder_id"] = "02",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(164, 378),
			["tower.default_rally_pos"] = v(153, 467)
		},
		{
			["tower.holder_id"] = "04",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(338, 425),
			["tower.default_rally_pos"] = v(400, 374)
		},
		{
			["tower.holder_id"] = "08",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(432, 494),
			["tower.default_rally_pos"] = v(381, 560)
		},
		{
			["tower.holder_id"] = "07",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(902, 497),
			["tower.default_rally_pos"] = v(813, 554)
		},
		{
			["tower.holder_id"] = "05",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(685, 500),
			["tower.default_rally_pos"] = v(663, 437)
		},
		{
			["tower.holder_id"] = "03",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(563, 502),
			["tower.default_rally_pos"] = v(552, 592)
		},
		{
			["tower.holder_id"] = "06",
			template = "tower_holder_bittering_rancor",
			["editor.game_mode"] = 0,
			pos = v(304, 635),
			["tower.default_rally_pos"] = v(407, 594)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		locked_towers = {"tower_build_archer", "tower_build_mage"}
	}},
	nav_mesh = {
		{14, 4, 2, 13},
		{4, 6, nil, 1},
		{5, 6, 8, 14},
		{8, 6, 2, 1},
		{7, nil, 3, 11},
		{3, nil, nil, 8},
		{nil, nil, 5, 10},
		{3, 6, 4, 14},
		{nil, 10, 12, 12},
		{nil, 7, 11, 9},
		{10, 5, 14, 12},
		{9, 11, 13},
		{12, 14, 1},
		{11, 8, 1, 13}
	},
	required_sounds = {
		"music_stage67",
		"ElvesDrizzt",
		"ElvesCreepServant",
		"ElvesWhiteTree",
		"MetropolisAmbienceSounds",
		"ElvesCreepEvoker",
		"ElvesCreepGolem",
		"ElvesScourger",
		"ElvesCreepAvenger",
		"ElvesCreepMountedAvenger",
		"ElvesCreepScreecher"
	},
	required_textures = {"go_enemies_ancient_metropolis", "go_enemies_bittering_rancor", "go_stage67", "go_stage67_bg", "go_stages_faerie_grove", "go_stages_bittering_rancor"}
}
