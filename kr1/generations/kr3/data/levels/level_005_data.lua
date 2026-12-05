return {
	required_templates = {"kr1.generations.kr3.templates.level_005_templates", "kr1.template_groups.decal_bambi", "kr1.template_groups.decal_rabbit"},
	level_terrain_style = "tower_holder_elven_woods",
	locked_hero = false,
	max_upgrade_level = 6,
	custom_spawn_pos = v(275, 370),
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"ElvenWoodsAmbienceSound"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage05_0001",
			pos = v(512, 384)
		},
		{
			template = "decal_bambi",
			pos = v(60, 559),
			["render.sprites[1].scale"] = v(0.8, 0.8),
			run_offset = v(164, 96)
		},
		{
			template = "decal_bambi",
			["render.sprites[1].flip_x"] = true,
			pos = v(258, 586)
		},
		{
			template = "decal_bush_statue",
			statue_id = 2,
			pos = v(721, 77)
		},
		{
			template = "decal_bush_statue",
			statue_id = 1,
			pos = v(336, 457)
		},
		{
			template = "decal_bush_statue",
			statue_id = 3,
			pos = v(798, 470)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(41, 190)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(41, 434)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(37, 107)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(37, 254)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(37, 355)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(37, 487)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s05_cascade_2",
			pos = v(348, 748),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s05_cascade_3",
			pos = v(348, 748),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s05_cascade_splash",
			pos = v(348, 748),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s05_cascade_waves",
			pos = v(348, 748),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s05_cascade_1",
			pos = v(348, 748),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s05_cascade_splashes",
			pos = v(348, 748),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_rabbit",
			pos = v(108, 356)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(441, -42)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(583, -42)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(441, -13)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(583, -13)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(931, 2)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(969, 2)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1007, 2)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1100, 2)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1140, 2)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(441, 12)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(583, 12)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1112, 184)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1150, 184)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1188, 184)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1093, 322)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1093, 352)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1053, 382)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1093, 382)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1133, 382)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1113, 652)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1153, 652)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(1193, 652)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(541, 665)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(688, 665)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(541, 694)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(688, 694)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(541, 723)
		},
		{
			template = "decal_s05_tree_pine",
			pos = v(688, 723)
		},
		{
			template = "decal_s05_tree_round",
			pos = v(380, -14)
		},
		{
			template = "decal_s05_tree_round",
			pos = v(253, 31)
		},
		{
			template = "decal_s05_tree_round",
			pos = v(19, 292)
		},
		{
			template = "decal_s05_tree_round",
			pos = v(-24, 312)
		},
		{
			template = "decal_s05_tree_round",
			pos = v(137, 577)
		},
		{
			template = "decal_s05_tree_round",
			pos = v(176, 587)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(515, 86)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(977, 120)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(977, 500)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(615, 726)
		},
		{
			template = "plant_magic_blossom",
			pos = v(432, 220)
		},
		{
			template = "plant_magic_blossom",
			pos = v(928, 272)
		},
		{
			template = "plant_magic_blossom",
			pos = v(175, 305)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_barrack_1",
			["editor.game_mode"] = 3,
			pos = v(750, 255),
			["tower.default_rally_pos"] = v(714, 346)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_barrack_1",
			["editor.game_mode"] = 3,
			pos = v(426, 502),
			["tower.default_rally_pos"] = v(462, 437)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_barrack_2",
			["editor.game_mode"] = 1,
			["barrack.rally_pos"] = v(553, 303),
			pos = v(554, 359),
			["tower.default_rally_pos"] = v(553, 303)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_barrack_2",
			["editor.game_mode"] = 2,
			pos = v(554, 359),
			["tower.default_rally_pos"] = v(553, 303)
		},
		{
			["tower.holder_id"] = "19",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(414, 97),
			["tower.default_rally_pos"] = v(514, 98)
		},
		{
			["tower.holder_id"] = "17",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(710, 181),
			["tower.default_rally_pos"] = v(616, 243)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(347, 207),
			["tower.default_rally_pos"] = v(381, 300)
		},
		{
			["tower.holder_id"] = "18",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(516, 207),
			["tower.default_rally_pos"] = v(528, 147)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(164, 216),
			["tower.default_rally_pos"] = v(166, 154)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 1,
			pos = v(750, 255),
			["tower.default_rally_pos"] = v(714, 346)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 2,
			pos = v(750, 255),
			["tower.default_rally_pos"] = v(714, 346)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 3,
			pos = v(554, 359),
			["tower.default_rally_pos"] = v(553, 303)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(353, 360),
			["tower.default_rally_pos"] = v(350, 300)
		},
		{
			["tower.holder_id"] = "16",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(164, 398),
			["tower.default_rally_pos"] = v(172, 488)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(846, 406),
			["tower.default_rally_pos"] = v(846, 346)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(746, 408),
			["tower.default_rally_pos"] = v(760, 346)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 1,
			pos = v(426, 502),
			["tower.default_rally_pos"] = v(462, 437)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 2,
			pos = v(426, 502),
			["tower.default_rally_pos"] = v(462, 437)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(622, 506),
			["tower.default_rally_pos"] = v(613, 452)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {}
	}, {
		max_upgrade_level = 3,
		locked_towers = {}
	}, {
		max_upgrade_level = 3,
		locked_towers = {"tower_build_barrack", "tower_build_engineer"}
	}},
	unlock_towers = {"tower_blade"},
	nav_mesh = {
		[10] = {18, 11, 15, 19},
		[11] = {23, 21, 16, 10},
		[12] = {14, nil, 21, 23},
		[13] = {nil, nil, 14, 22},
		[14] = {13, 12, 23, 22},
		[15] = {10, 16, nil, 19},
		[16] = {11, nil, nil, 15},
		[17] = {nil, 22, 18, 19},
		[18] = {17, 23, 10, 19},
		[19] = {17, 10, 15},
		[21] = {12, nil, 16, 11},
		[22] = {13, 14, 23, 17},
		[23] = {14, 12, 11, 18}
	},
	required_sounds = {"music_stage53", "ElvenWoodsAmbienceSounds", "ElvesHeroAlleria", "ElvesLevelFiveSounds", "ElvesPlants", "ElvesCreepHyena"},
	required_textures = {"go_enemies_elven_woods", "go_stage53", "go_stage53_bg", "go_stages_elven_woods", "go_hero_alleria"}
}
