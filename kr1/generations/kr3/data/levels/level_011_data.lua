return {
	required_templates = {"kr1.generations.kr3.templates.level_011_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_faerie_grove",
	max_upgrade_level = 6,
	custom_spawn_pos = v(46, 251),
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"FaerieGroveAmbienceTenElevenSound"}
		},
		{
			template = "decal",
			["render.sprites[1].random_ts"] = 0.5,
			["render.sprites[1].name"] = "decal_s11_fire",
			pos = v(777, 183)
		},
		{
			template = "decal",
			["render.sprites[1].random_ts"] = 0.5,
			["render.sprites[1].name"] = "decal_s11_fire",
			pos = v(757, 352)
		},
		{
			template = "decal",
			["render.sprites[1].random_ts"] = 0.5,
			["render.sprites[1].name"] = "decal_s11_fire",
			pos = v(814, 352)
		},
		{
			template = "decal",
			["render.sprites[1].random_ts"] = 0.5,
			["render.sprites[1].name"] = "decal_s11_fire",
			pos = v(873, 352)
		},
		{
			template = "decal",
			["render.sprites[1].random_ts"] = 0.5,
			["render.sprites[1].name"] = "decal_s11_fire",
			pos = v(756, 447)
		},
		{
			template = "decal",
			["render.sprites[1].random_ts"] = 0.5,
			["render.sprites[1].name"] = "decal_s11_fire",
			pos = v(812, 447)
		},
		{
			template = "decal",
			["render.sprites[1].random_ts"] = 0.5,
			["render.sprites[1].name"] = "decal_s11_fire",
			pos = v(866, 447)
		},
		{
			template = "decal",
			["render.sprites[1].random_ts"] = 0.5,
			["render.sprites[1].name"] = "decal_s11_fire",
			pos = v(776, 597)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage11_0001",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 415,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage11_0006",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 450,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage11_0005",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 175,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage11_0003",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 110,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage11_0002",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 420,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage11_0004",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 620,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage11_0007",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(46, 251)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(49, 526)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(26, 179)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(26, 301)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(26, 448)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(30, 571)
		},
		{
			template = "decal_delayed_play",
			["editor.game_mode"] = 2,
			["render.sprites[1].prefix"] = "decal_s11_gnome_wheelbarrow",
			["render.sprites[1].sort_y"] = 16,
			pos = v(512, 384)
		},
		{
			template = "decal_delayed_play",
			["editor.game_mode"] = 2,
			["render.sprites[1].prefix"] = "decal_s11_gnome_painting",
			["render.sprites[1].sort_y"] = -44,
			pos = v(512, 384)
		},
		{
			template = "decal_delayed_play",
			["editor.game_mode"] = 3,
			["render.sprites[1].prefix"] = "decal_s11_gnome_painting",
			["render.sprites[1].sort_y"] = -44,
			pos = v(512, 384)
		},
		{
			template = "decal_delayed_play",
			["editor.game_mode"] = 3,
			["render.sprites[1].prefix"] = "decal_s11_gnome_wheelbarrow",
			["render.sprites[1].sort_y"] = 16,
			pos = v(512, 384)
		},
		{
			["editor.tag"] = 1,
			template = "decal_drow_queen_portal",
			path_ids = {4, 5},
			pos = v(571, 206)
		},
		{
			["editor.tag"] = 3,
			template = "decal_drow_queen_portal",
			path_ids = {2, 3, 4, 5},
			pos = v(413, 389)
		},
		{
			["editor.tag"] = 2,
			template = "decal_drow_queen_portal",
			path_ids = {2, 3},
			pos = v(571, 535)
		},
		{
			delay = 0.12,
			path_id = 6,
			template = "decal_faerie_crystal",
			pos = v(440, -7)
		},
		{
			delay = 0,
			path_id = 7,
			template = "decal_faerie_crystal",
			pos = v(329, 1)
		},
		{
			delay = 0.24,
			path_id = 6,
			template = "decal_faerie_crystal",
			pos = v(404, 60)
		},
		{
			delay = 0.12,
			path_id = 7,
			template = "decal_faerie_crystal",
			pos = v(310, 67)
		},
		{
			delay = 0.24,
			path_id = 7,
			template = "decal_faerie_crystal",
			pos = v(287, 123)
		},
		{
			delay = 0.36,
			path_id = 6,
			template = "decal_faerie_crystal",
			pos = v(395, 125)
		},
		{
			delay = 0.48,
			path_id = 6,
			template = "decal_faerie_crystal",
			pos = v(428, 178)
		},
		{
			delay = 0.36,
			path_id = 7,
			template = "decal_faerie_crystal",
			pos = v(309, 185)
		},
		{
			delay = 0.48,
			path_id = 7,
			template = "decal_faerie_crystal",
			pos = v(331, 251)
		},
		{
			delay = 0.6,
			path_id = 7,
			template = "decal_faerie_crystal",
			pos = v(322, 304)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s11_door_glow",
			pos = v(979, 150)
		},
		{
			["editor.tag"] = 2,
			template = "decal_s11_door_glow",
			pos = v(979, 666)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s11_zealot_rune",
			pos = v(821, 132)
		},
		{
			["editor.tag"] = 2,
			template = "decal_s11_zealot_rune",
			pos = v(822, 646)
		},
		{
			["render.sprites[1].sort_y"] = 0,
			template = "decal_static",
			["editor.game_mode"] = 2,
			["render.sprites[1].name"] = "stage11_bossDecal_0001",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 0,
			template = "decal_static",
			["editor.game_mode"] = 2,
			["render.sprites[1].name"] = "stage11_bossDecal_0005",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 0,
			template = "decal_static",
			["editor.game_mode"] = 2,
			["render.sprites[1].name"] = "stage11_bossDecal_0004",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 0,
			template = "decal_static",
			["editor.game_mode"] = 2,
			["render.sprites[1].name"] = "stage11_bossDecal_0003",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 0,
			template = "decal_static",
			["editor.game_mode"] = 2,
			["render.sprites[1].name"] = "stage11_bossDecal_0002",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 0,
			template = "decal_static",
			["editor.game_mode"] = 3,
			["render.sprites[1].name"] = "stage11_bossDecal_0004",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 0,
			template = "decal_static",
			["editor.game_mode"] = 3,
			["render.sprites[1].name"] = "stage11_bossDecal_0003",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 0,
			template = "decal_static",
			["editor.game_mode"] = 3,
			["render.sprites[1].name"] = "stage11_bossDecal_0001",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 0,
			template = "decal_static",
			["editor.game_mode"] = 3,
			["render.sprites[1].name"] = "stage11_bossDecal_0005",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 0,
			template = "decal_static",
			["editor.game_mode"] = 3,
			["render.sprites[1].name"] = "stage11_bossDecal_0002",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].anchor.y"] = 0,
			template = "decal_static",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage11_fungus",
			pos = v(591, 657),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_1",
			pos = v(222, 72)
		},
		{
			template = "decal_wisp_1",
			pos = v(98, 178)
		},
		{
			template = "decal_wisp_1",
			pos = v(-149, 299)
		},
		{
			template = "decal_wisp_1",
			pos = v(25, 403)
		},
		{
			template = "decal_wisp_1",
			pos = v(441, 567)
		},
		{
			template = "decal_wisp_1",
			pos = v(674, 629)
		},
		{
			template = "decal_wisp_1",
			pos = v(-112, 740)
		},
		{
			template = "decal_wisp_2",
			pos = v(342, 110)
		},
		{
			template = "decal_wisp_3",
			pos = v(517, 83)
		},
		{
			template = "decal_wisp_3",
			pos = v(671, 83)
		},
		{
			template = "decal_wisp_3",
			pos = v(-139, 112)
		},
		{
			template = "decal_wisp_3",
			pos = v(45, 115)
		},
		{
			template = "decal_wisp_3",
			pos = v(147, 143)
		},
		{
			template = "decal_wisp_3",
			pos = v(589, 354)
		},
		{
			template = "decal_wisp_3",
			pos = v(686, 713)
		},
		{
			template = "decal_wisp_3",
			pos = v(354, 742)
		},
		{
			template = "decal_wisp_4",
			pos = v(786, 60)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_6",
			["delayed_play.max_delay"] = 6,
			pos = v(192, 631),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_7",
			["delayed_play.max_delay"] = 6,
			pos = v(-95, 662),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -1.22173,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(300, 77)
		},
		{
			["editor.r"] = -1.22173,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(400, 77)
		},
		{
			["editor.r"] = -2.969847e-14,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 60,
			pos = v(985, 242)
		},
		{
			["editor.r"] = -2.969847e-14,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 60,
			pos = v(985, 288)
		},
		{
			["editor.r"] = -2.969847e-14,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 60,
			pos = v(985, 518)
		},
		{
			["editor.r"] = -2.969847e-14,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 60,
			pos = v(985, 564)
		},
		{
			["editor.r"] = 1.745329,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(506, 727)
		},
		{
			template = "faerie_trails",
			path_speed_per_wave = {
				[6] = {
					1,
					0,
					1,
					0,
					1,
					0,
					1,
					1,
					0,
					1,
					0,
					1,
					1,
					1,
					0,
					1,
					1,
					1,
					1
				},
				[7] = {
					0,
					1,
					0,
					1,
					0,
					1,
					0,
					0,
					1,
					0,
					0,
					1,
					1,
					1,
					0,
					1,
					1,
					1,
					1
				}
			}
		},
		{
			template = "mega_spawner",
			load_file = "level_011_spawner"
		},
		{
			template = "plant_poison_pumpkin",
			["editor.game_mode"] = 1,
			pos = v(600, 130)
		},
		{
			template = "plant_poison_pumpkin",
			["editor.game_mode"] = 2,
			pos = v(600, 130)
		},
		{
			template = "plant_poison_pumpkin",
			["editor.game_mode"] = 3,
			pos = v(243, 261)
		},
		{
			template = "plant_poison_pumpkin",
			["editor.game_mode"] = 3,
			pos = v(257, 555)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 3,
			pos = v(600, 118),
			["tower.default_rally_pos"] = v(568, 207)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(503, 128),
			["tower.default_rally_pos"] = v(507, 221)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(168, 202),
			["tower.default_rally_pos"] = v(120, 287)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 3,
			pos = v(403, 240),
			["tower.default_rally_pos"] = v(480, 281)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 1,
			pos = v(253, 241),
			["tower.default_rally_pos"] = v(187, 315)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 2,
			pos = v(253, 241),
			["tower.default_rally_pos"] = v(187, 315)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(577, 260),
			["tower.default_rally_pos"] = v(568, 207)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(120, 353),
			["tower.default_rally_pos"] = v(145, 299)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(526, 359),
			["tower.default_rally_pos"] = v(417, 364)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(186, 418),
			["tower.default_rally_pos"] = v(233, 373)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(574, 442),
			["tower.default_rally_pos"] = v(575, 534)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(368, 449),
			["tower.default_rally_pos"] = v(348, 394)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(417, 506),
			["tower.default_rally_pos"] = v(318, 534)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 1,
			pos = v(248, 555),
			["tower.default_rally_pos"] = v(245, 505)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 2,
			pos = v(248, 555),
			["tower.default_rally_pos"] = v(245, 505)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(506, 577),
			["tower.default_rally_pos"] = v(526, 527)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(414, 591),
			["tower.default_rally_pos"] = v(411, 668)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_pixie",
			["editor.game_mode"] = 1,
			pos = v(403, 240),
			["tower.default_rally_pos"] = v(480, 281)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_pixie",
			["editor.game_mode"] = 2,
			pos = v(403, 240),
			["tower.default_rally_pos"] = v(480, 281)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6
	}, {
		max_upgrade_level = 5
	}, {
		max_upgrade_level = 5,
		locked_towers = {"tower_build_barrack", "tower_build_mage"}
	}},
	unlock_towers = {"tower_pixie"},
	nav_mesh = {
		{3, 3, nil, 2},
		{5, 1},
		{6, 4, 1, 5},
		{8, nil, nil, 3},
		{7, 3, 2},
		{13, 9, 3, 7},
		{14, 6, 5, 10},
		{11, nil, 4, 9},
		{13, 8, 4, 6},
		{14, 14, 7},
		{nil, nil, 8, 13},
		{nil, 13, 6, 14},
		{nil, 11, 6, 12},
		{nil, 12, 7, 10}
	},
	required_sounds = {
		"music_stage59",
		"ElvesVenomPlants",
		"ElvesScourger",
		"FaerieGroveAmbienceSounds",
		"FaerieGroveAmbienceSoundsTenEleven",
		"ElvesCreepHoplite",
		"ElvesCreepAvenger",
		"ElvesMalicia",
		"FaerieGroveAmbienceSounds",
		"ElvesGnome",
		"ElvesSpecialGnome"
	},
	required_textures = {"go_enemies_faerie_grove", "go_enemies_mactans_malicia", "go_stage59", "go_stage59_bg", "go_stages_faerie_grove"}
}
