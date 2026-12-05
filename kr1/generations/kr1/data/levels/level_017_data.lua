return {
	required_templates = {"kr1.generations.kr1.templates.level_017_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_wasteland",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage17_wall_bottom_",
			pos = v(1180, 182),
			["render.sprites[1].anchor"] = v(0.5, 0.5)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_17",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 350,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage17_wall_top",
			pos = v(1149, 415),
			["render.sprites[1].anchor"] = v(0.5, 0.5)
		},
		{
			template = "decal_bandits_flag",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_bandits_flag_idle",
			pos = v(983, 134),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_bandits_flag",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_bandits_flag_idle",
			pos = v(983, 520),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(46, 190)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(46, 414)
		},
		{
			destroy_node = 104,
			template = "decal_s17_barricade",
			["editor.game_mode"] = 1,
			pos = v(403, 421)
		},
		{
			destroy_node = 95,
			template = "decal_s17_barricade",
			["editor.game_mode"] = 1,
			pos = v(466, 439)
		},
		{
			destroy_node = 111,
			template = "decal_s17_barricade",
			["editor.game_mode"] = 1,
			pos = v(357, 445)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 250,
			pos = v(974, 214)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 250,
			pos = v(974, 384)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 250,
			pos = v(974, 426)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 250,
			pos = v(974, 470)
		},
		{
			["editor.r"] = 1.58825,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 90,
			pos = v(591, 723)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(714, 140),
			["tower.default_rally_pos"] = v(711, 221)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(231, 181),
			["tower.default_rally_pos"] = v(293, 249)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(577, 228),
			["tower.default_rally_pos"] = v(576, 174)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(755, 268),
			["tower.default_rally_pos"] = v(770, 206)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(648, 273),
			["tower.default_rally_pos"] = v(654, 199)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(376, 285),
			["tower.default_rally_pos"] = v(373, 232)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(227, 326),
			["tower.default_rally_pos"] = v(223, 266)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(444, 345),
			["tower.default_rally_pos"] = v(547, 364)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(650, 351),
			["tower.default_rally_pos"] = v(661, 432)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(201, 476),
			["tower.default_rally_pos"] = v(261, 435)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(408, 489),
			["tower.default_rally_pos"] = v(386, 569)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(507, 489),
			["tower.default_rally_pos"] = v(507, 587)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(607, 489),
			["tower.default_rally_pos"] = v(599, 425)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(427, 625),
			["tower.default_rally_pos"] = v(450, 576)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "15",
			pos = v(639, 631),
			["tower.default_rally_pos"] = v(630, 578)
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
		{4, 5, 3},
		{6, 7},
		{5, 9, 6, 1},
		{nil, 9, 5, 1},
		{4, 9, 3, 1},
		{3, 8, 7, 2},
		{6, 10, nil, 2},
		{9, 11, 6, 6},
		{4, 13, 8, 5},
		{11, 14, nil, 7},
		{12, 14, 10, 8},
		{13, 14, 11, 8},
		{nil, 15, 12, 9},
		{15, nil, 10, 11},
		{nil, nil, 14, 13}
	},
	required_sounds = {"music_stage17"},
	required_textures = {"go_enemies_grass", "go_enemies_bandits", "go_stages_grass", "go_stage17", "go_stage17_bg"}
}
