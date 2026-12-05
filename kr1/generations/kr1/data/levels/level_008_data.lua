return {
	required_templates = {"kr1.template_groups.decal_sheep", "kr1.template_groups.decal_tunnel_light"},
	level_terrain_style = "tower_holder_snow",
	locked_hero = false,
	max_upgrade_level = 6,
	entities_list = {
		{
			["render.sprites[1].sort_y"] = 340,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage8_cave2",
			pos = v(877, 339),
			["render.sprites[1].anchor"] = v(0.5, 0.26)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_8",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 490,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "sasquash_cave",
			pos = v(246, 490),
			["render.sprites[1].anchor"] = v(0.5, 0.14)
		},
		{
			["render.sprites[1].sort_y"] = 660,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage8_cave1",
			pos = v(468, 658),
			["render.sprites[1].anchor"] = v(0.5, 0.18)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(45, 193)
		},
		{
			template = "decal_goat",
			pos = v(310, 139)
		},
		{
			template = "decal_goat",
			pos = v(794, 631)
		},
		{
			template = "decal_goat",
			pos = v(763, 648)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_tunnel_light",
			pos = v(820, 399),
			track_names = {"1"}
		},
		{
			["editor.r"] = 3.38618e-15,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(988, 138)
		},
		{
			["editor.r"] = 3.38618e-15,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 275,
			pos = v(969, 595)
		},
		{
			["editor.r"] = 3.38618e-15,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(988, 595)
		},
		{
			["editor.r"] = -6.314393e-16,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(988, 639)
		},
		{
			template = "ps_stage_snow",
			pos = v(512, 768)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(536, 141),
			["tower.default_rally_pos"] = v(646, 174)
		},
		{
			["tower.holder_id"] = "07",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "07",
			pos = v(403, 194),
			["tower.default_rally_pos"] = v(328, 251)
		},
		{
			["tower.holder_id"] = "08",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "08",
			pos = v(505, 195),
			["tower.default_rally_pos"] = v(500, 287)
		},
		{
			["tower.holder_id"] = "09",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "09",
			pos = v(718, 221),
			["tower.default_rally_pos"] = v(718, 174)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(812, 221),
			["tower.default_rally_pos"] = v(812, 174)
		},
		{
			["tower.holder_id"] = "06",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "06",
			pos = v(204, 257),
			["tower.default_rally_pos"] = v(207, 198)
		},
		{
			["tower.holder_id"] = "03",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "03",
			pos = v(594, 337),
			["tower.default_rally_pos"] = v(589, 426)
		},
		{
			["tower.holder_id"] = "05",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "05",
			pos = v(398, 339),
			["tower.default_rally_pos"] = v(407, 286)
		},
		{
			["tower.holder_id"] = "04",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "04",
			pos = v(495, 341),
			["tower.default_rally_pos"] = v(496, 439)
		},
		{
			["tower.holder_id"] = "02",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "02",
			pos = v(755, 483),
			["tower.default_rally_pos"] = v(753, 579)
		},
		{
			["tower.holder_id"] = "01",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "01",
			pos = v(656, 485),
			["tower.default_rally_pos"] = v(649, 582)
		},
		{
			["tower.holder_id"] = "20",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "20",
			pos = v(558, 487),
			["tower.default_rally_pos"] = v(556, 586)
		},
		{
			["tower.holder_id"] = "20",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "20",
			pos = v(558, 487),
			["tower.default_rally_pos"] = v(556, 586)
		},
		{
			["tower.holder_id"] = "20",
			template = "tower_mage_2",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "20",
			pos = v(558, 487),
			["tower.default_rally_pos"] = v(556, 586)
		},
		{
			["tower.holder_id"] = "91",
			["ui.nav_mesh_id"] = "91",
			template = "tower_sasquash_holder",
			["editor.game_mode"] = 0,
			pos = v(329, 538),
			["tower.default_rally_pos"] = v(429, 500)
		},
		{
			["tunnel.name"] = "1",
			["tunnel.place_pi"] = 5,
			template = "tunnel",
			["tunnel.pick_pi"] = 2,
			pos = v(0, 0)
		}
	},
	invalid_path_ranges = {{
		from = 105,
		path_id = 2
	}, {
		from = 1,
		to = 9,
		path_id = 4
	}},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {}
	}, {
		locked_hero = true,
		max_upgrade_level = 5,
		locked_towers = {}
	}, {
		locked_hero = true,
		max_upgrade_level = 5,
		locked_towers = {"tower_build_archer", "tower_build_mage"}
	}},
	unlock_towers = {"tower_bfg", "tower_barbarian"},
	nav_mesh = {
		{2, nil, 20, 3},
		{nil, nil, 1, 10},
		{9, 1, 4, 9},
		{3, 20, 5, 8},
		{4, 91, 6, 7},
		{5, 91, nil, 7},
		{8, 5, 6, 11},
		{9, 4, 7, 11},
		{10, 3, 8, 11},
		{nil, 2, 9, 11},
		{9, 8, 7},
		[20] = {1, nil, 91, 4},
		[91] = {20, nil, 6, 5}
	},
	required_sounds = {"music_stage08"},
	required_textures = {"go_enemies_ice", "go_stages_ice", "go_stage08", "go_stage08_bg"}
}
