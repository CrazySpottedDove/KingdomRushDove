return {
	required_templates = {"kr1.generations.kr5.templates.level_018_templates", "kr1.template_groups.decal_terrain_4"},
	locked_hero = false,
	level_terrain_style = "tower_holder_anger",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(220, 416)
	}, {
		pos = v(355, 519)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(475, 480)
	},
	entities_list = {
		{
			template = "controller_stage_18_eridan",
			pos = v(226, 568)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage18_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(220, 416)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(355, 519)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(166, 372)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(271, 456)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(301, 476)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(403, 558)
		},
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain4AmbienceSoundWind"}
		},
		{
			template = "decal_stage_18_bubbles",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_18_bubbles_water",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_18_cuckoo",
			pos = v(176, 670)
		},
		{
			template = "decal_stage_18_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_18_streetlight_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_18_streetlight_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_18_streetlight_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_18_streetlight_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_18_tree_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_18_tree_2",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_terrain_4_cheshire_cat_easter_egg",
			level_index = 1,
			pos = v(18, 213)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 160,
			pos = v(512, 121)
		},
		{
			["editor.r"] = 3.38618e-15,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(1070, 356)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(1070, 402)
		},
		{
			["editor.r"] = 0.034907,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(1070, 566)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(729, 185),
			["tower.default_rally_pos"] = v(648, 237)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(317, 248),
			["tower.default_rally_pos"] = v(360, 335)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_anger",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(438, 248),
			["tower.default_rally_pos"] = v(461, 326)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_anger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(438, 248),
			["tower.default_rally_pos"] = v(461, 326)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(543, 248),
			["tower.default_rally_pos"] = v(554, 331)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(760, 256),
			["tower.default_rally_pos"] = v(718, 338)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(827, 292),
			["tower.default_rally_pos"] = v(773, 366)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(225, 299),
			["tower.default_rally_pos"] = v(278, 372)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(412, 394),
			["tower.default_rally_pos"] = v(407, 495)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(532, 394),
			["tower.default_rally_pos"] = v(568, 487)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(651, 394),
			["tower.default_rally_pos"] = v(641, 328)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "15",
			pos = v(924, 437),
			["tower.default_rally_pos"] = v(876, 376)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(749, 520),
			["tower.default_rally_pos"] = v(667, 480)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(907, 540),
			["tower.default_rally_pos"] = v(849, 633)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_stage_18_elven_barrack",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "4",
			pos = v(438, 248),
			["tower.default_rally_pos"] = v(461, 326)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_stage_18_elven_barrack",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(831, 473),
			["tower.default_rally_pos"] = v(759, 432)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_stage_18_elven_barrack",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(518, 548),
			["tower.default_rally_pos"] = v(490, 484)
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_flamespitter", "tower_build_ray"},
		locked_towers = {
			"tower_build_royal_archers",
			"tower_build_arcane_wizard",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_arborean_emissary",
			"tower_build_demon_pit",
			"tower_build_elven_stargazers",
			"tower_build_rocket_gunners",
			"tower_build_necromancer",
			"tower_build_barrel",
			"tower_build_ghost"
		}
	}},
	nav_mesh = {
		{2, nil, nil, 2},
		{4, 3, 1},
		{6, 5, 2, 4},
		{7, 3, 2},
		{10, nil, nil, 6},
		{8, 5, 3, 7},
		{9, 6, 4},
		{12, 10, 6, 7},
		{nil, 11, 7},
		{13, nil, 5, 8},
		{12, 12, 7, 9},
		{15, 15, 11, 11},
		{15, 14, 10, 12},
		{
			[3] = 10,
			[4] = 15
		},
		{nil, 14, 13, 12}
	},
	required_exoskeletons = {"stage_18_bubblesDef", "stage_18_bubbles_waterDef", "stage_18_light_1Def", "stage_18_light_2Def", "stage_18_light_3Def", "stage_18_light_4Def", "stage_18_tree_1Def", "stage_18_tree_2Def"},
	required_sounds = {"music_stage118", "terrain_4_common", "enemies_terrain_4", "stage_18"},
	required_textures = {"go_enemies_terrain_4", "go_stage118_bg", "go_stage118", "go_stages_terrain4"}
}
