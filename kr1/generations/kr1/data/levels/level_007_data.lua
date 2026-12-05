return {
	required_templates = {"kr1.template_groups.decal_sheep", "kr1.template_groups.decal_tunnel_light"},
	locked_hero = false,
	level_terrain_style = "tower_holder_snow",
	max_upgrade_level = 6,
	entities_list = {
		{
			["render.sprites[1].name"] = "stage7_cave3",
			["render.sprites[1].anchor.y"] = 0.22,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].anchor.x"] = 0.5,
			pos = v(173, 257)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_7",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].name"] = "stage7_cave2",
			["render.sprites[1].anchor.y"] = 0.3,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].anchor.x"] = 0.5,
			pos = v(824, 464)
		},
		{
			["render.sprites[1].name"] = "stage7_cave1",
			["render.sprites[1].anchor.y"] = 0.3,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].anchor.x"] = 0.5,
			pos = v(298, 654)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(684, 84)
		},
		{
			template = "decal_goat",
			pos = v(827, 188)
		},
		{
			template = "decal_goat",
			pos = v(892, 292)
		},
		{
			template = "decal_tunnel_light",
			pos = v(231, 282),
			track_names = {"2"}
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_tunnel_light",
			pos = v(768, 490),
			track_names = {"1"}
		},
		{
			["editor.r"] = 1.58825,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 83,
			pos = v(618, 706)
		},
		{
			["editor.r"] = 1.58825,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 83,
			pos = v(678, 706)
		},
		{
			["editor.r"] = 1.623156,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 83,
			pos = v(648, 736)
		},
		{
			template = "ps_stage_snow",
			pos = v(512, 768)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_barrack_2",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "6",
			pos = v(447, 350),
			["tower.default_rally_pos"] = v(449, 445)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_barrack_2",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "4",
			pos = v(648, 350),
			["tower.default_rally_pos"] = v(724, 422)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_barrack_2",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(546, 353),
			["tower.default_rally_pos"] = v(537, 443)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(739, 160),
			["tower.default_rally_pos"] = v(648, 128)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(655, 197),
			["tower.default_rally_pos"] = v(655, 283)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(460, 201),
			["tower.default_rally_pos"] = v(465, 284)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(558, 201),
			["tower.default_rally_pos"] = v(555, 284)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(347, 348),
			["tower.default_rally_pos"] = v(350, 446)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(447, 350),
			["tower.default_rally_pos"] = v(449, 444)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "6",
			pos = v(447, 350),
			["tower.default_rally_pos"] = v(448, 443)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(648, 350),
			["tower.default_rally_pos"] = v(724, 422)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(648, 350),
			["tower.default_rally_pos"] = v(724, 422)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(546, 353),
			["tower.default_rally_pos"] = v(542, 444)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(546, 353),
			["tower.default_rally_pos"] = v(538, 443)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(585, 508),
			["tower.default_rally_pos"] = v(567, 596)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(480, 511),
			["tower.default_rally_pos"] = v(480, 596)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(375, 512),
			["tower.default_rally_pos"] = v(386, 596)
		},
		{
			["tunnel.name"] = "1",
			["tunnel.place_pi"] = 4,
			template = "tunnel",
			["tunnel.pick_pi"] = 2,
			pos = v(0, 0)
		},
		{
			["tunnel.name"] = "2",
			["tunnel.place_pi"] = 5,
			template = "tunnel",
			["tunnel.pick_pi"] = 3,
			pos = v(0, 0)
		}
	},
	invalid_path_ranges = {{
		from = 75,
		path_id = 2
	}, {
		from = 75,
		path_id = 3
	}, {
		from = 1,
		to = 5,
		path_id = 4
	}, {
		from = 1,
		to = 5,
		path_id = 5
	}},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {}
	}, {
		locked_hero = true,
		max_upgrade_level = 4,
		locked_towers = {}
	}, {
		locked_hero = true,
		max_upgrade_level = 4,
		locked_towers = {"tower_build_barrack", "tower_build_engineer"}
	}},
	unlock_towers = {"tower_musketeer"},
	nav_mesh = {
		{2, nil, nil, 7},
		{3, nil, 1, 6},
		{
			[3] = 2,
			[4] = 5
		},
		{nil, 3, 5, 10},
		{4, 3, 6, 9},
		{5, 2, 7, 8},
		{6, 1, nil, 8},
		{9, 6},
		{10, 5, 8},
		{11, 4, 9, 11},
		{nil, 4, 10}
	},
	required_sounds = {"music_stage07"},
	required_textures = {"go_enemies_ice", "go_stages_ice", "go_stage07", "go_stage07_bg"}
}
