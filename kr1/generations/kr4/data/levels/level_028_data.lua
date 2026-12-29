return {
	required_sounds = {"sounds_stage_kr4_028"},
	required_templates = {"kr1.generations.kr4.templates.halloween_templates", "kr1.generations.kr4.templates.level_028_templates"},
	required_textures = {"go_stage_kr4_028", "go_stage_kr4_028_decor", "kr4_halloween", "kr4_halloween_decor"},
	level_terrain_style = TERRAIN_STYLE_KR4_WASTELAND,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(50, 483)
	}, {
		pos = v(50, 270)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_028",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(137, 386),
			["tower.default_rally_pos"] = v(149, 471),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(526, 579),
			["tower.default_rally_pos"] = v(424, 587),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(672, 417),
			["tower.default_rally_pos"] = v(749, 386),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(771, 536),
			["tower.default_rally_pos"] = v(844, 494),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(901, 258),
			["tower.default_rally_pos"] = v(871, 200),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(830, 325),
			["tower.default_rally_pos"] = v(762, 264),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(384, 478),
			["tower.default_rally_pos"] = v(404, 422),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(305, 460),
			["tower.default_rally_pos"] = v(249, 408),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(484, 319),
			["tower.default_rally_pos"] = v(481, 244),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(554, 399),
			["tower.default_rally_pos"] = v(475, 462),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(387, 161),
			["tower.default_rally_pos"] = v(376, 247),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(594, 182),
			["tower.default_rally_pos"] = v(550, 261),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(215, 167),
			["tower.default_rally_pos"] = v(225, 264),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(683, 212),
			["tower.default_rally_pos"] = v(627, 286),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(137, 535),
			["tower.default_rally_pos"] = v(149, 471),
			["ui.nav_mesh_id"] = "15",
			["tower.holder_id"] = "15"
		},
		{
			["editor.r"] = 1.0921685650267206,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(555, 723)
		},
		{
			["editor.r"] = -0.008333140440135918,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1140, 562)
		},
		{
			["editor.r"] = -0.008333140440135918,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1140, 193)
		},
		{
			["editor.r"] = -1.5707963267948966,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(575, 60)
		},
		{
			template = "decal_defense_flag",
			pos = v(40, 548),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(40, 420),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(40, 320),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(40, 205),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(50, 483)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(50, 270)
		},
		{
			template = "veznan_crystal",
			pos = v(267, 327)
		},
		{
			template = "veznan_crystal",
			pos = v(389, 328)
		},
		{
			template = "veznan_crystal",
			pos = v(590, 357)
		},
		{
			template = "decal",
			pos = v(345, 665),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.5,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_level27_wharf",
			["render.sprites[1].animated"] = false
		}
	},
	nav_mesh = {
		{8, 15, nil, 13},
		{4, nil, 7, 10},
		{6, 4, 10, 14},
		{nil, nil, 2, 3},
		{nil, 4, 6, nil},
		{5, 4, 3, nil},
		{2, nil, 8, 9},
		{7, nil, 1, 13},
		{3, 10, 8, 12},
		{3, 2, 7, 9},
		{12, 9, 13, nil},
		{14, 9, 11, nil},
		{11, 1, nil, nil},
		{6, 3, 12, nil},
		{8, nil, nil, 1}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}}
}
