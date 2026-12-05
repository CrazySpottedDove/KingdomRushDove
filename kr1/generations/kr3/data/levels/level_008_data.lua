return {
	required_templates = {"kr1.generations.kr3.templates.level_008_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_faerie_grove",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"FaerieGroveAmbienceSound"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage08_0001",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(570, 73)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(486, 53)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(660, 53)
		},
		{
			template = "decal_s08_hansel_gretel",
			pos = v(327, 254)
		},
		{
			template = "decal_s08_magic_bean",
			pos = v(312, 697)
		},
		{
			template = "decal_s08_peekaboo_pork",
			pos = v(906, 135),
			pos_list = {v(906, 135), v(898, 250), v(925, 343)}
		},
		{
			template = "decal_s08_peekaboo_rrh",
			pos = v(993, 187)
		},
		{
			template = "decal_s08_peekaboo_wolf",
			pos = v(976, 420)
		},
		{
			template = "decal_wisp_1",
			pos = v(871, 680)
		},
		{
			template = "decal_wisp_1",
			pos = v(993, 701)
		},
		{
			template = "decal_wisp_1",
			pos = v(1177, 740)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_10",
			["delayed_play.max_delay"] = 6,
			pos = v(304, 170),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_2",
			pos = v(1186, 97)
		},
		{
			template = "decal_wisp_2",
			pos = v(-109, 131)
		},
		{
			template = "decal_wisp_2",
			pos = v(62, 247)
		},
		{
			template = "decal_wisp_3",
			pos = v(735, 70)
		},
		{
			template = "decal_wisp_3",
			pos = v(109, 133)
		},
		{
			template = "decal_wisp_3",
			pos = v(919, 417)
		},
		{
			template = "decal_wisp_4",
			pos = v(521, 513)
		},
		{
			template = "decal_wisp_4",
			pos = v(393, 720)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_6",
			["delayed_play.max_delay"] = 6,
			pos = v(109, 317),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_6",
			["delayed_play.max_delay"] = 6,
			pos = v(181, 666),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_8",
			["delayed_play.max_delay"] = 6,
			pos = v(-168, 386),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_8",
			["delayed_play.max_delay"] = 6,
			pos = v(1104, 471),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_8",
			["delayed_play.max_delay"] = 6,
			pos = v(1121, 676),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_8",
			["delayed_play.max_delay"] = 6,
			pos = v(781, 700),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_9",
			["delayed_play.max_delay"] = 6,
			pos = v(840, 182),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_9",
			["delayed_play.max_delay"] = 6,
			pos = v(-120, 643),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(43, 450)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(43, 498)
		},
		{
			["editor.r"] = -3.080869e-14,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(989, 522)
		},
		{
			["editor.r"] = -3.080869e-14,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(989, 573)
		},
		{
			["editor.r"] = 1.22173,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(638, 734)
		},
		{
			["editor.r"] = 1.22173,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(692, 734)
		},
		{
			template = "faerie_trails",
			path_speed_per_wave = {
				{
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1
				},
				[3] = {
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1
				},
				[6] = {
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1,
					1
				}
			}
		},
		{
			template = "plant_poison_pumpkin",
			pos = v(313, 463)
		},
		{
			template = "plant_poison_pumpkin",
			pos = v(534, 546)
		},
		{
			template = "plant_poison_pumpkin",
			pos = v(666, 640)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(749, 137),
			["tower.default_rally_pos"] = v(645, 162)
		},
		{
			["tower.holder_id"] = "20",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(545, 162),
			["tower.default_rally_pos"] = v(622, 122)
		},
		{
			["tower.holder_id"] = "16",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(722, 262),
			["tower.default_rally_pos"] = v(623, 264)
		},
		{
			["tower.holder_id"] = "19",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(508, 279),
			["tower.default_rally_pos"] = v(550, 369)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(399, 313),
			["tower.default_rally_pos"] = v(429, 390)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(683, 349),
			["tower.default_rally_pos"] = v(593, 358)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(147, 386),
			["tower.default_rally_pos"] = v(166, 471)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(514, 428),
			["tower.default_rally_pos"] = v(501, 370)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(414, 465),
			["tower.default_rally_pos"] = v(386, 398)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(721, 486),
			["tower.default_rally_pos"] = v(629, 502)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(870, 503),
			["tower.default_rally_pos"] = v(862, 589)
		},
		{
			["tower.holder_id"] = "17",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(585, 615),
			["tower.default_rally_pos"] = v(560, 701)
		},
		{
			["tower.holder_id"] = "18",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(376, 619),
			["tower.default_rally_pos"] = v(377, 562)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(752, 626),
			["tower.default_rally_pos"] = v(757, 577)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {}
	}, {
		max_upgrade_level = 4,
		locked_towers = {}
	}, {
		max_upgrade_level = 4,
		locked_towers = {"tower_build_mage", "tower_build_engineer"}
	}},
	unlock_towers = {"tower_silver", "tower_forest"},
	nav_mesh = {
		[11] = {nil, 12, 14, 16},
		[12] = {11, nil, 17, 14},
		[13] = {11, 14, 23, 16},
		[14] = {11, 12, 23, 13},
		[15] = {11, 16, 20},
		[16] = {11, 13, 19, 15},
		[17] = {12, nil, 18, 23},
		[18] = {17, nil, 24, 21},
		[19] = {16, 23, 22, 20},
		[20] = {15, 19, 22},
		[21] = {23, 18, 24, 22},
		[22] = {19, 21, 24, 20},
		[23] = {13, 17, 21, 19},
		[24] = {21, 18, nil, 22}
	},
	required_sounds = {"music_stage56", "ElvesVenomPlants", "ElvesLevelEightSounds", "ElvesCreepHoplite", "ElvesScourger", "FaerieGroveAmbienceSounds"},
	required_textures = {"go_enemies_faerie_grove", "go_stage56", "go_stage56_bg", "go_stages_faerie_grove"}
}
