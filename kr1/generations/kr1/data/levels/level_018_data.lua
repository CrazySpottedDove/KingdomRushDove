return {
	required_templates = {"kr1.generations.kr1.templates.level_018_templates", "kr1.template_groups.decal_tunnel_light"},
	locked_hero = false,
	level_terrain_style = "tower_holder_snow",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_18",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 624,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_18_0004",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 588,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_18_0003",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 160,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_18_0002",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(52, 340)
		},
		{
			template = "decal_scrat",
			pos = v(169, 459)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_tunnel_light",
			pos = v(954, 229),
			track_names = {"1", "2"}
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(976, 495)
		},
		{
			["editor.r"] = 2.443461,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 30,
			pos = v(362, 598)
		},
		{
			["editor.r"] = 2.443461,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 30,
			pos = v(317, 608)
		},
		{
			["editor.r"] = 2.443461,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 30,
			pos = v(349, 640)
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
			pos = v(759, 122),
			["tower.default_rally_pos"] = v(725, 214)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(416, 157),
			["tower.default_rally_pos"] = v(404, 256)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(510, 177),
			["tower.default_rally_pos"] = v(515, 264)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(782, 270),
			["tower.default_rally_pos"] = v(786, 209)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(656, 282),
			["tower.default_rally_pos"] = v(633, 226)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(309, 285),
			["tower.default_rally_pos"] = v(298, 223)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(471, 352),
			["tower.default_rally_pos"] = v(456, 281)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(597, 365),
			["tower.default_rally_pos"] = v(562, 450)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(723, 369),
			["tower.default_rally_pos"] = v(733, 448)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(393, 511),
			["tower.default_rally_pos"] = v(396, 445)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(496, 515),
			["tower.default_rally_pos"] = v(482, 456)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(595, 515),
			["tower.default_rally_pos"] = v(629, 456)
		},
		{
			["tunnel.name"] = "1",
			["tunnel.place_pi"] = 5,
			template = "tunnel",
			["tunnel.pick_pi"] = 1,
			pos = v(0, 0)
		},
		{
			["tunnel.name"] = "2",
			["tunnel.place_pi"] = 6,
			template = "tunnel",
			["tunnel.pick_pi"] = 2,
			pos = v(0, 0)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			max_upgrade_level = 6,
			locked_towers = {"tower_build_archer", "tower_build_mage"}
		}
	},
	nav_mesh = {
		{nil, 4, 3},
		{3, 6},
		{1, 7, 2},
		{nil, 9, 5, 1},
		{4, 8, 7, 3},
		{7, 10, nil, 2},
		{8, 10, 6, 3},
		{9, 11, 7, 5},
		{nil, 12, 8, 4},
		{11, nil, 6, 7},
		{12, nil, 10, 8},
		{
			[3] = 11,
			[4] = 9
		}
	},
	required_sounds = {"music_stage18", "JtEffects"},
	required_textures = {"go_enemies_ice", "go_enemies_storm", "go_stages_ice", "go_stage18", "go_stage18_bg"}
}
