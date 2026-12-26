return {
	level_terrain_style = TERRAIN_STYLE_KR4_LINIREA,
	required_templates = {"kr1.generations.kr4.templates.level_014_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(73, 553)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_014",
			pos = v(512, 384)
		},
		{
			template = "tunnel_kr4_014",
			pos = v(0, 0),
			["tunnel.pick_pi"] = 3,
			["tunnel.place_pi"] = 3,
			["tunnel.place_ni"] = 313
		},
		{
			template = "tunnel_kr4_014",
			pos = v(0, 0),
			["tunnel.pick_pi"] = 4,
			["tunnel.place_pi"] = 4,
			["tunnel.place_ni"] = 261
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(377, 480),
			["tower.default_rally_pos"] = v(325, 560),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(303, 354),
			["tower.default_rally_pos"] = v(368, 306),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(592, 604),
			["tower.default_rally_pos"] = v(593, 544),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(454, 519),
			["tower.default_rally_pos"] = v(466, 598),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(485, 304),
			["tower.default_rally_pos"] = v(451, 384),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "spider_nest",
			pos = v(581, 452),
			["tower.default_rally_pos"] = v(537, 388),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "spider_nest",
			pos = v(244, 219),
			["tower.default_rally_pos"] = v(273, 299),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(275, 469),
			["tower.default_rally_pos"] = v(190, 561),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(519, 182),
			["tower.default_rally_pos"] = v(595, 129),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(450, 232),
			["tower.default_rally_pos"] = v(348, 236),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(707, 183),
			["tower.default_rally_pos"] = v(820, 210),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(687, 315),
			["tower.default_rally_pos"] = v(603, 288),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(910, 219),
			["tower.default_rally_pos"] = v(904, 154),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(160, 463),
			["tower.default_rally_pos"] = v(133, 553),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(770, 516),
			["tower.default_rally_pos"] = v(680, 570),
			["ui.nav_mesh_id"] = "15",
			["tower.holder_id"] = "15"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(422, 152),
			["tower.default_rally_pos"] = v(334, 195),
			["ui.nav_mesh_id"] = "16",
			["tower.holder_id"] = "16"
		},
		{
			["editor.r"] = 1.5707963267948966,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(699, 716)
		},
		{
			["editor.r"] = -1.5791294672350324,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(600, 103)
		},
		{
			["editor.r"] = -0.008333140440135918,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1138, 126)
		},
		{
			["editor.r"] = -0.008333140440135918,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1138, 175)
		},
		{
			template = "decal_defense_flag",
			pos = v(56, 608),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(56, 499),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(57, 553)
		},
		{
			template = "decal_defense_flag",
			pos = v(57, 461),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(57, 351),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(57, 406)
		},
		{
			template = "decal_static",
			pos = v(74, 87),
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_014_Stage13_mask_leftTunnel"
		},
		{
			template = "decal_static",
			pos = v(929, 289),
			["render.sprites[1].anchor.y"] = 0.169,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_014_Stage13_mask_tree"
		},
		{
			template = "decal_static",
			pos = v(306, 621),
			["render.sprites[1].anchor.y"] = 0.096,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_014_Stage13_mask_upperTunnel"
		},
		{
			template = "decal_loop",
			pos = v(170, 645),
			["render.sprites[1].name"] = "stage_kr4_014_floating_light_run"
		},
		{
			template = "decal_loop",
			pos = v(430, 740),
			["render.sprites[1].name"] = "stage_kr4_014_floating_light_run"
		},
		{
			template = "decal_loop",
			pos = v(600, 740),
			["render.sprites[1].name"] = "stage_kr4_014_floating_light_run"
		},
		{
			template = "decal_loop",
			pos = v(90, 310),
			["render.sprites[1].name"] = "stage_kr4_014_floating_light_run"
		},
		{
			template = "decal_kr4_014_gummi_bears",
			pos = v(725, 401)
		},
		{
			template = "decal_static",
			pos = v(384.5, 606.5),
			["render.sprites[1].name"] = "stage_kr4_014_stage13_glow1",
			["render.sprites[1].anchor.y"] = 0.2,
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_static",
			pos = v(148, 170),
			["render.sprites[1].name"] = "stage_kr4_014_stage13_glow2",
			["render.sprites[1].anchor.y"] = 0.5,
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_loop",
			["render.sprites[1].name"] = "stage_kr4_014_lamp_on",
			pos = v(416, 694)
		},
		{
			template = "decal_loop",
			["render.sprites[1].name"] = "stage_kr4_014_lamp_on",
			pos = v(326, 673),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_loop",
			["render.sprites[1].name"] = "stage_kr4_014_lamp_on",
			pos = v(97, 160),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_loop",
			["render.sprites[1].name"] = "stage_kr4_014_lamp_on",
			pos = v(135, 225)
		},
		{
			template = "decal_loop",
			["render.sprites[1].name"] = "stage_kr4_014_lamp_on",
			pos = v(825, 364)
		},
		{
			template = "decal_loop",
			["render.sprites[1].name"] = "stage_kr4_014_lamp_on",
			pos = v(898, 345),
			["render.sprites[1].z"] = Z_OBJECTS
		}
	},
	invalid_path_ranges = {{
		path_id = 3,
		from = 86,
		to = 329
	}, {
		path_id = 4,
		from = 86,
		to = 277
	}},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			locked_towers = {},
			max_upgrade_level = 6
		}
	},
	nav_mesh = {
		{4, nil, 8, 2},
		{5, 8, 14, 7},
		{15, nil, 4, 6},
		{6, nil, 1, 5},
		{12, 6, 2, 10},
		{15, 3, 4, 12},
		{16, 2, nil, nil},
		{1, nil, 14, 2},
		{11, 5, 10, nil},
		{9, 5, 2, 16},
		{13, 12, 9, nil},
		{13, 6, 5, 11},
		{nil, 15, 11, nil},
		{8, nil, nil, 7},
		{nil, nil, 3, 12},
		{9, 10, 7, nil}
	},
	unlock_towers = {"tower_shadow_archer", "tower_orc_warriors", "tower_infernal_mage", "tower_rocket_riders"},
	required_sounds = {"sounds_stage_kr4_014"},
	required_textures = {"go_stage_kr4_014", "go_stage_kr4_014_decor", "kr4_linirea", "kr4_spider_nest", "kr4_linirea_alleria"}
}
