return {
	required_templates = {"kr1.generations.kr3.templates.level_010_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_faerie_grove",
	max_upgrade_level = 6,
	custom_spawn_pos = v(210, 360),
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"FaerieGroveAmbienceTenElevenSound"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage10_0001",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(437, 76)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(42, 368)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(367, 54)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(517, 54)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(30, 293)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(30, 427)
		},
		{
			delay = 0,
			path_id = 7,
			template = "decal_faerie_crystal",
			pos = v(701, 202)
		},
		{
			delay = 0.12,
			path_id = 7,
			template = "decal_faerie_crystal",
			pos = v(613, 212)
		},
		{
			delay = 0.24,
			path_id = 7,
			template = "decal_faerie_crystal",
			pos = v(533, 257)
		},
		{
			delay = 0.84,
			path_id = 3,
			template = "decal_faerie_crystal",
			pos = v(219, 476)
		},
		{
			delay = 0.72,
			path_id = 3,
			template = "decal_faerie_crystal",
			pos = v(228, 571)
		},
		{
			delay = 0.36,
			path_id = 3,
			template = "decal_faerie_crystal",
			pos = v(499, 598)
		},
		{
			delay = 0.48,
			path_id = 3,
			template = "decal_faerie_crystal",
			pos = v(414, 621)
		},
		{
			delay = 0.6,
			path_id = 3,
			template = "decal_faerie_crystal",
			pos = v(310, 631)
		},
		{
			delay = 0.24,
			path_id = 3,
			template = "decal_faerie_crystal",
			pos = v(731, 644)
		},
		{
			delay = 0.12,
			path_id = 3,
			template = "decal_faerie_crystal",
			pos = v(785, 696)
		},
		{
			delay = 0,
			path_id = 3,
			template = "decal_faerie_crystal",
			pos = v(809, 751)
		},
		{
			template = "decal_s10_gnome",
			pos = v(872, 57)
		},
		{
			template = "decal_s10_gnome",
			pos = v(740, 95)
		},
		{
			template = "decal_s10_gnome",
			pos = v(562, 120)
		},
		{
			template = "decal_s10_gnome",
			pos = v(-94, 272)
		},
		{
			template = "decal_s10_gnome",
			pos = v(1094, 297)
		},
		{
			template = "decal_s10_gnome",
			pos = v(985, 375)
		},
		{
			template = "decal_s10_gnome",
			pos = v(-110, 558)
		},
		{
			template = "decal_s10_gnome",
			pos = v(192, 619)
		},
		{
			template = "decal_s10_gnome",
			pos = v(472, 672)
		},
		{
			template = "decal_s10_gnome",
			pos = v(390, 680)
		},
		{
			template = "decal_s10_gnome",
			pos = v(321, 705)
		},
		{
			template = "decal_s10_gnome",
			pos = v(728, 718)
		},
		{
			template = "decal_s10_gnome_walking",
			pos = v(-15, 470),
			walk_points = {v(-15, 470), v(70, 514)}
		},
		{
			template = "decal_s10_gnome_walking",
			pos = v(1045, 688),
			walk_points = {v(1047, 681), v(967, 675)}
		},
		{
			template = "decal_wisp_1",
			pos = v(547, 74)
		},
		{
			template = "decal_wisp_1",
			pos = v(47, 250)
		},
		{
			template = "decal_wisp_1",
			pos = v(47, 514)
		},
		{
			template = "decal_wisp_1",
			pos = v(288, 708)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_10",
			["delayed_play.max_delay"] = 6,
			pos = v(967, 367),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_2",
			pos = v(264, 186)
		},
		{
			template = "decal_wisp_2",
			pos = v(929, 670)
		},
		{
			template = "decal_wisp_3",
			pos = v(880, 70)
		},
		{
			template = "decal_wisp_3",
			pos = v(300, 81)
		},
		{
			template = "decal_wisp_3",
			pos = v(979, 426)
		},
		{
			template = "decal_wisp_3",
			pos = v(413, 729)
		},
		{
			template = "decal_wisp_3",
			pos = v(706, 748)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_7",
			["delayed_play.max_delay"] = 6,
			pos = v(560, 142),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_8",
			["delayed_play.max_delay"] = 6,
			pos = v(868, 666),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -0.349066,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(982, 206)
		},
		{
			["editor.r"] = -0.349066,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(982, 253)
		},
		{
			["editor.r"] = 6.933343e-14,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(982, 549)
		},
		{
			["editor.r"] = 6.933343e-14,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(982, 598)
		},
		{
			["editor.r"] = 1.919862,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(558, 723)
		},
		{
			["editor.r"] = 1.919862,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(608, 723)
		},
		{
			["editor.r"] = 1.22173,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(798, 723)
		},
		{
			template = "faerie_trails",
			path_speed_per_wave = {
				[3] = {
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					1,
					0,
					1,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					0
				},
				[7] = {
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					1,
					0,
					0,
					1,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					0
				}
			}
		},
		{
			template = "mega_spawner",
			load_file = "level_010_spawner"
		},
		{
			template = "plant_poison_pumpkin",
			pos = v(838, 336)
		},
		{
			template = "plant_poison_pumpkin",
			pos = v(528, 640)
		},
		{
			template = "simon_controller",
			pos = v(0, 0)
		},
		{
			template = "simon_gnome",
			pos = v(90, 212)
		},
		{
			template = "simon_gnome_mushrooom_glow",
			pos = v(83, 175)
		},
		{
			template = "simon_mushroom_1",
			pos = v(151, 122)
		},
		{
			template = "simon_mushroom_2",
			pos = v(152, 164)
		},
		{
			template = "simon_mushroom_3",
			pos = v(207, 163)
		},
		{
			template = "simon_mushroom_4",
			pos = v(206, 122)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(517, 184),
			["tower.default_rally_pos"] = v(411, 179)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(845, 188),
			["tower.default_rally_pos"] = v(860, 282)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(296, 232),
			["tower.default_rally_pos"] = v(287, 322)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(661, 247),
			["tower.default_rally_pos"] = v(751, 296)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(156, 273),
			["tower.default_rally_pos"] = v(158, 368)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(492, 326),
			["tower.default_rally_pos"] = v(483, 431)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(637, 381),
			["tower.default_rally_pos"] = v(634, 475)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(308, 389),
			["tower.default_rally_pos"] = v(366, 332)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(135, 429),
			["tower.default_rally_pos"] = v(207, 354)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(904, 478),
			["tower.default_rally_pos"] = v(793, 501)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(518, 513),
			["tower.default_rally_pos"] = v(531, 450)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(712, 522),
			["tower.default_rally_pos"] = v(697, 463)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(792, 609),
			["tower.default_rally_pos"] = v(829, 547)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6
	}, {
		max_upgrade_level = 5
	}, {
		max_upgrade_level = 5,
		locked_towers = {"tower_build_archer", "tower_build_barrack"}
	}},
	unlock_towers = {"tower_entwood"},
	nav_mesh = {
		{3, 2, 6, 10},
		{3, nil, 6, 1},
		{nil, 2, 1, 5},
		{5, 10, 9},
		{nil, 3, 4},
		{1, nil, 13, 12},
		{13, nil, nil, 11},
		{9, 13, 11},
		{4, 12, 8},
		{3, 1, 12, 4},
		{8, 7},
		{10, 6, 13, 9},
		{12, 6, 7, 8}
	},
	required_sounds = {"music_stage58", "ElvesVenomPlants", "ElvesLevelTenSounds", "ElvesCreepHoplite", "ElvesScourger", "ElvesCreepAvenger", "FaerieGroveAmbienceSounds", "FaerieGroveAmbienceSoundsTenEleven"},
	required_textures = {"go_enemies_faerie_grove", "go_stage58", "go_stage58_bg", "go_stages_faerie_grove"}
}
