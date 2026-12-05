return {
	required_templates = {"kr1.generations.kr1.templates.level_013_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_snow",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_13",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].name"] = "stage13_cave1",
			["render.sprites[1].anchor.y"] = 0.18,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].anchor.x"] = 0.5,
			pos = v(384, 577)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(594, 48)
		},
		{
			template = "decal_fredo",
			pos = v(584, 577)
		},
		{
			["editor.r"] = 2.617994,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 276,
			pos = v(40, 532)
		},
		{
			["editor.r"] = 2.443461,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 16,
			pos = v(516, 544)
		},
		{
			["editor.r"] = 2.443461,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 16,
			pos = v(569, 549)
		},
		{
			["editor.r"] = -0.314159,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 236,
			pos = v(985, 644)
		},
		{
			template = "ps_stage_snow",
			pos = v(512, 768)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(826, 208),
			["tower.default_rally_pos"] = v(821, 298)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(727, 213),
			["tower.default_rally_pos"] = v(752, 298)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(629, 220),
			["tower.default_rally_pos"] = v(570, 164)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(361, 242),
			["tower.default_rally_pos"] = v(371, 188)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(264, 245),
			["tower.default_rally_pos"] = v(256, 188)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(445, 286),
			["tower.default_rally_pos"] = v(507, 247)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(498, 351),
			["tower.default_rally_pos"] = v(543, 303)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(794, 351),
			["tower.default_rally_pos"] = v(877, 322)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(698, 352),
			["tower.default_rally_pos"] = v(690, 303)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(601, 364),
			["tower.default_rally_pos"] = v(603, 311)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(196, 374),
			["tower.default_rally_pos"] = v(194, 316)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(291, 375),
			["tower.default_rally_pos"] = v(295, 329)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(752, 488),
			["tower.default_rally_pos"] = v(748, 433)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(272, 515),
			["tower.default_rally_pos"] = v(271, 458)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			max_upgrade_level = 6,
			locked_towers = {"tower_build_mage", "tower_build_engineer"}
		}
	},
	nav_mesh = {
		{nil, 8, 2},
		{1, 9, 3},
		{2, 10, 6},
		{6, 12, 5},
		{4, 11},
		{3, 7, 4, 4},
		{10, 14, 12, 6},
		{nil, 13, 9, 1},
		{8, 13, 10, 2},
		{9, 13, 7, 3},
		{12, 14, nil, 5},
		{6, 14, 11, 4},
		{8, nil, 14, 9},
		{13, nil, 11, 12}
	},
	required_sounds = {"music_stage13"},
	required_textures = {"go_enemies_ice", "go_enemies_sarelgaz", "go_stages_ice", "go_stage13", "go_stage13_bg"}
}
