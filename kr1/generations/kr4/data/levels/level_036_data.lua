return {
	required_sounds = {"sounds_stage_kr4_036", "enemies_terrain_8"},
	required_templates = {"kr1.generations.kr4.templates.sandstorm_templates", "kr1.generations.kr4.templates.level_036_templates"},
	required_textures = {"go_stage_kr4_036", "go_stage_kr4_036_decor", "kr4_sandstorm", "kr4_sandstorm_aux", "kr4_sandstorm_malagar", "kr4_sandstorm_citizens", "kr4_sandstorm_alric"},
	level_terrain_style = TERRAIN_STYLE_KR4_SANDSTORM,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(974, 526)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_036",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(324, 368),
			["tower.default_rally_pos"] = v(315, 307),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(151, 321),
			["tower.default_rally_pos"] = v(157, 267),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(759, 218),
			["tower.default_rally_pos"] = v(773, 302),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(591, 350),
			["tower.default_rally_pos"] = v(551, 292),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(822, 440),
			["tower.default_rally_pos"] = v(736, 429),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(405, 442),
			["tower.default_rally_pos"] = v(495, 452),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(692, 352),
			["tower.default_rally_pos"] = v(681, 298),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(861, 347),
			["tower.default_rally_pos"] = v(865, 298),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(505, 580),
			["tower.default_rally_pos"] = v(500, 525),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(819, 580),
			["tower.default_rally_pos"] = v(818, 534),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(320, 583),
			["tower.default_rally_pos"] = v(318, 531),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(146, 446),
			["tower.default_rally_pos"] = v(150, 531),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(701, 579),
			["tower.default_rally_pos"] = v(682, 527),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = 2.737798561704661,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-115, 244)
		},
		{
			["editor.r"] = -2.7641966863533685,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-114, 291)
		},
		{
			["editor.r"] = 1.9373717166390754,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(439, 687)
		},
		{
			["editor.r"] = 1.140718191739034,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(382, 690)
		},
		{
			["editor.r"] = -1.9636668342595442,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(495, 113)
		},
		{
			["editor.r"] = -1.1702618114091106,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(435, 115)
		},
		{
			["editor.r"] = 2.741058138204007,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-114, 504)
		},
		{
			["editor.r"] = -2.7672590375822095,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-113, 551)
		},
		{
			template = "decal_defense_flag",
			pos = v(977, 451),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(978, 582),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(978, 349),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(979, 223),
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
			pos = v(977, 292)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(974, 526)
		},
		{
			template = "decal",
			pos = v(21, 402),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -82,
			["render.sprites[1].name"] = "kr4_hh_mask_casas_medio_iz",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(100, 400),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -29,
			["render.sprites[1].name"] = "kr4_hh_mask_statue",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(409, 387),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -30,
			["render.sprites[1].name"] = "kr4_hh_mask_spawner_medio",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(614, 466),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -37,
			["render.sprites[1].name"] = "kr4_hh_mask_genie",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(614, 466),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -37,
			["render.sprites[1].name"] = "kr4_hh_mask_genie",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(872, 416),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -14,
			["render.sprites[1].name"] = "kr4_hh_mask_boxes",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(987, 413),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -35,
			["render.sprites[1].name"] = "kr4_hh_mask_casas_medio_der",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(154.23, 194.88),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_mask_casas_abajo_iz",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(819.2, 196.39),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_mask_casas_abajo_der",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(331.22, 142.29),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -27,
			["render.sprites[1].name"] = "kr4_hh_mask_casa_abajo_1",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(342.34, 13.84),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -50,
			["render.sprites[1].name"] = "kr4_hh_mask_casa_abajo_2",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(595.18, 181.22),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -34,
			["render.sprites[1].name"] = "kr4_hh_mask_casa_abajo_3",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(627.55, 85.65),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -57,
			["render.sprites[1].name"] = "kr4_hh_mask_casa_abajo_4",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(555.74, 0.7),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -57,
			["render.sprites[1].name"] = "kr4_hh_mask_casa_abajo_5",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(409, 387),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -36,
			["render.sprites[1].name"] = "kr4_hh_mask_spawner_medio_mask",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(121.11, 644.42),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -36,
			["render.sprites[1].name"] = "kr4_hh_mask_spawner_medio_mask2",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(610.86, 679.32),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = -40,
			["render.sprites[1].name"] = "kr4_hh_mask_barrack",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(855, 153.5),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_stage35_fountain_run",
			["render.sprites[1].animated"] = true
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{6, 11, 2, nil},
		{1, 12, nil, nil},
		{nil, 7, 4, nil},
		{7, 9, 6, nil},
		{nil, 10, 7, 8},
		{4, 11, 1, nil},
		{5, 13, 4, 3},
		{nil, 5, 7, 3},
		{13, nil, 11, 6},
		{nil, nil, 13, 5},
		{9, nil, 12, 6},
		{1, nil, nil, 2},
		{10, nil, 9, 5}
	}
}
