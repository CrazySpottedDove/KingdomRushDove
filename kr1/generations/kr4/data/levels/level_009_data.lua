return {
	level_terrain_style = TERRAIN_STYLE_KR4_ICE,
	required_templates = {"kr1.generations.kr4.templates.frozen_north_templates", "kr1.generations.kr4.templates.level_009_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(966, 338)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_009",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(440, 525),
			["tower.default_rally_pos"] = v(490, 471),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(670, 331),
			["tower.default_rally_pos"] = v(595, 290),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			pos = v(589, 627),
			["tower.default_rally_pos"] = v(524, 587),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(221, 347),
			["tower.default_rally_pos"] = v(218, 294),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(266, 195),
			["tower.default_rally_pos"] = v(307, 307),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(266, 195),
			["tower.default_rally_pos"] = v(307, 307),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(266, 195),
			["tower.default_rally_pos"] = v(307, 307),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(362, 617),
			["tower.default_rally_pos"] = v(465, 636),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(626, 523),
			["tower.default_rally_pos"] = v(540, 560),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(626, 523),
			["tower.default_rally_pos"] = v(540, 560),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(626, 523),
			["tower.default_rally_pos"] = v(540, 560),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(860, 264),
			["tower.default_rally_pos"] = v(751, 281),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(494, 248),
			["tower.default_rally_pos"] = v(572, 307),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(494, 248),
			["tower.default_rally_pos"] = v(572, 307),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(494, 248),
			["tower.default_rally_pos"] = v(572, 307),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(572, 405),
			["tower.default_rally_pos"] = v(512, 340),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(138, 218),
			["tower.default_rally_pos"] = v(146, 300),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-83, 379)
		},
		{
			["editor.r"] = 1.5769312191527725,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(459, 716)
		},
		{
			["editor.r"] = -1.1034173918274317,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(650, 70)
		},
		{
			template = "decal_defense_flag",
			pos = v(966, 264),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(966, 398),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(966, 338)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(10, 774)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(183, 702)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(355, 632)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(-11, 641)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(-170, 680)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(149, 559)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(321, 486)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(-33, 509)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(-200, 530)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(120, 430)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(289, 355)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(983, 788)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(787, 727)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(948, 646)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(765, 596)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(920, 515)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(687, 480)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(1030, 339)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(857, 409)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(1130, 620)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(1155.0, 720)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(83, 135)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(55, 5)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(256, 64)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(224, -66)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(448, 129)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(426, -5)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(620, 57)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(587, -87)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(793, 133)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(792, -14)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(965, 61)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(963, -84)
		},
		{
			template = "decal_kr4_009_water",
			pos = v(1150, 60)
		},
		{
			template = "decal_kr4_009_iceberg",
			pos = v(996, -221)
		},
		{
			template = "decal_static",
			pos = v(274.5, 440),
			["render.sprites[1].name"] = "stage_kr4_009_Stage8_ship_mask"
		},
		{
			template = "decal_kr4_009_seal",
			pos = v(785, 592)
		},
		{
			template = "decal_kr4_009_seal",
			pos = v(357, 100)
		},
		{
			template = "decal_kr4_009_penguin",
			walk_x = 335,
			["render.sprites[1].flip_x"] = true,
			pos = v(278, 706)
		},
		{
			template = "decal_kr4_009_penguin",
			walk_x = 772,
			pos = v(792, 477)
		},
		{
			template = "decal_kr4_009_penguin",
			walk_x = 810,
			pos = v(830, 490)
		},
		{
			template = "decal_kr4_009_penguin",
			walk_x = 210,
			["render.sprites[1].flip_x"] = true,
			pos = v(180, 178)
		},
		{
			template = "decal_kr4_009_tiny_penguin",
			walk_x = 220,
			["render.sprites[1].flip_x"] = true,
			pos = v(140, 161)
		},
		{
			template = "decal_kr4_009_tiny_penguin",
			walk_x = 300,
			pos = v(330, 690)
		},
		{
			template = "decal_kr4_009_tiny_penguin",
			walk_x = 295,
			pos = v(270, 670)
		},
		{
			template = "decal_kr4_009_tiny_penguin",
			walk_x = 813,
			["render.sprites[1].flip_x"] = true,
			pos = v(822, 470)
		},
		{
			template = "decal_kr4_009_boxing_penguin",
			pos = v(140, 666)
		},
		{
			template = "decal_kr4_009_boxing_penguin",
			pos = v(880, 110)
		},
		{
			template = "decal_kr4_009_boxing_penguin",
			pos = v(140, 430)
		},
		{
			template = "decal_kr4_009_boxing_penguin",
			pos = v(940, 245)
		},
		{
			template = "decal_kr4_009_boxing_penguin",
			pos = v(450, 135)
		},
		{
			template = "decal_kr4_009_fish",
			pos = v(110, 590)
		},
		{
			template = "decal_kr4_009_fish",
			pos = v(770, 640)
		},
		{
			template = "decal_kr4_009_fish",
			pos = v(748, 560)
		},
		{
			template = "decal_kr4_009_fish",
			pos = v(430, 30)
		}
	},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			locked_towers = {},
			max_upgrade_level = 6
		}
	},
	nav_mesh = {
		{10, 6, 4, 9},
		{8, 7, 10, nil},
		{nil, nil, 1, 7},
		{1, 6, nil, 11},
		{9, 4, 11, nil},
		{3, nil, nil, 1},
		{nil, 3, 1, 10},
		{nil, 7, 2, nil},
		{2, 10, 5, nil},
		{2, 7, 1, 9},
		{5, 4, nil, nil}
	},
	invalid_path_ranges = {},
	unlock_towers = {},
	required_sounds = {"sounds_stage_kr4_009"},
	required_textures = {"go_stage_kr4_009", "go_stage_kr4_009_decor", "kr4_frozen_north", "kr4_mercenary_troll_hut"}
}
