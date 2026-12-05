return {
	locked_hero = false,
	level_terrain_style = "tower_holder_wasteland",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_16",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 51,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_16_0002",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 602,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_16_0003",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(45, 415)
		},
		{
			["editor.r"] = -2.942091e-15,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(978, 166)
		},
		{
			["editor.r"] = 0.174533,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(978, 351)
		},
		{
			["editor.r"] = 0.174533,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(979, 395)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(182, 189),
			["tower.default_rally_pos"] = v(194, 301)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(558, 241),
			["tower.default_rally_pos"] = v(602, 194)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(654, 255),
			["tower.default_rally_pos"] = v(660, 202)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(288, 299),
			["tower.default_rally_pos"] = v(262, 243)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(427, 339),
			["tower.default_rally_pos"] = v(518, 357)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(590, 383),
			["tower.default_rally_pos"] = v(588, 343)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(687, 397),
			["tower.default_rally_pos"] = v(749, 357)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(299, 431),
			["tower.default_rally_pos"] = v(349, 390)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(547, 437),
			["tower.default_rally_pos"] = v(476, 408)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(232, 467),
			["tower.default_rally_pos"] = v(194, 408)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(470, 481),
			["tower.default_rally_pos"] = v(397, 451)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(700, 481),
			["tower.default_rally_pos"] = v(789, 485)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(206, 534),
			["tower.default_rally_pos"] = v(296, 554)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(754, 558),
			["tower.default_rally_pos"] = v(827, 539)
		}
	},
	invalid_path_ranges = {{
		from = 120,
		to = 162,
		path_id = 1
	}, {
		from = 96,
		to = 127,
		path_id = 3
	}},
	level_mode_overrides = {
		[3] = {
			max_upgrade_level = 6,
			locked_towers = {"tower_build_archer", "tower_build_mage"}
		}
	},
	nav_mesh = {
		{4, 4},
		{3, 6, 5},
		{nil, 7, 2},
		{5, 8, 1, 1},
		{6, 11, 4, 2},
		{7, 9, 5, 2},
		{nil, 12, 6, 3},
		{11, 10, 10, 4},
		{12, 11, 11, 6},
		{11, 13, 13, 8},
		{9, nil, 8, 5},
		{14, 14, 9, 7},
		{11, nil, nil, 10},
		{
			[3] = 11,
			[4] = 12
		}
	},
	required_sounds = {"music_stage16"},
	required_textures = {"go_enemies_grass", "go_enemies_bandits", "go_stages_grass", "go_stage16", "go_stage16_bg"}
}
