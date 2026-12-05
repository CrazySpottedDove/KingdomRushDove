return {
	required_templates = {"kr1.generations.kr3.templates.level_006_templates", "kr1.template_groups.decal_rabbit"},
	locked_hero = false,
	level_terrain_style = "tower_holder_elven_woods",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"ElvenWoodsAmbienceSound"}
		},
		{
			["render.sprites[1].sort_y"] = 375,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage06_0003",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage06_0001",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 474,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage06_0002",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(557, 472)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(501, 457)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(616, 457)
		},
		{
			template = "decal_rabbit",
			pos = v(192, 124)
		},
		{
			template = "decal_s06_boxed_boss",
			["editor.game_mode"] = 2,
			pos = v(575, 681)
		},
		{
			template = "decal_s06_boxed_boss",
			["editor.game_mode"] = 3,
			pos = v(575, 681)
		},
		{
			template = "decal_s06_eagle",
			["editor.game_mode"] = 1,
			pos = v(567, 705)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(572, 68)
		},
		{
			["editor.r"] = -3.141593,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(45, 490)
		},
		{
			["editor.r"] = 0.349066,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(990, 551)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(348, 733)
		},
		{
			template = "plant_magic_blossom",
			pos = v(758, 206)
		},
		{
			template = "plant_magic_blossom",
			pos = v(508, 360)
		},
		{
			template = "plant_magic_blossom",
			pos = v(363, 391)
		},
		{
			template = "soldier_gryphon_guard_lower",
			pos = v(459, 563)
		},
		{
			template = "soldier_gryphon_guard_upper",
			["nav_rally.center"] = v(460, 640),
			["nav_rally.pos"] = v(460, 640),
			pos = v(460, 640)
		},
		{
			template = "soldier_gryphon_guard_upper",
			["nav_rally.center"] = v(450, 700),
			["nav_rally.pos"] = v(450, 700),
			pos = v(450, 700)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(665, 135),
			["tower.default_rally_pos"] = v(663, 230)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(474, 138),
			["tower.default_rally_pos"] = v(436, 221)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(330, 217),
			["tower.default_rally_pos"] = v(321, 160)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(388, 278),
			["tower.default_rally_pos"] = v(286, 310)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(499, 278),
			["tower.default_rally_pos"] = v(499, 226)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(600, 278),
			["tower.default_rally_pos"] = v(600, 220)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(793, 301),
			["tower.default_rally_pos"] = v(696, 324)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(199, 324),
			["tower.default_rally_pos"] = v(286, 356)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(144, 391),
			["tower.default_rally_pos"] = v(239, 442)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(672, 417),
			["tower.default_rally_pos"] = v(663, 357)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(317, 481),
			["tower.default_rally_pos"] = v(206, 486)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(860, 510),
			["tower.default_rally_pos"] = v(771, 486)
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
		locked_towers = {"tower_build_archer", "tower_build_barrack"}
	}},
	unlock_towers = {"tower_wild_magus"},
	nav_mesh = {
		{7, 6, 2},
		{1, 5, 3},
		{2, 4, 8},
		{5, 11, 8, 3},
		{6, 11, 4, 2},
		{7, 10, 5, 1},
		{nil, 12, 6, 1},
		{4, 9, nil, 3},
		{11, 11, nil, 8},
		{12, nil, 11, 6},
		{10, nil, 9, 4},
		{nil, nil, 10, 7}
	},
	required_sounds = {"music_stage54", "ElvenWoodsAmbienceSounds", "ElvesHeroAlleria", "ElvesGryphon", "ElvesHyena", "ElvesPlants", "ElvesCreepHyena"},
	required_textures = {"go_enemies_elven_woods", "go_stage54", "go_stage54_bg", "go_stages_elven_woods", "go_hero_alleria"}
}
