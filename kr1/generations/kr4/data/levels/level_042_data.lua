return {
	required_sounds = {"sounds_stage_kr4_042"},
	required_templates = {"kr1.generations.kr4.templates.pirates_templates", "kr1.generations.kr4.templates.level_042_templates"},
	required_textures = {
		"go_stage_kr4_042",
		"go_stage_kr4_042_decor",
		"kr4_pirates_props",
		"kr4_pirates",
		"kr4_monkeys",
		"kr4_sharks",
		"kr4_pirates_undead",
		"kr4_pirates_black_corsair",
		"kr4_pirates_macaque",
		"kr4_pirates_macaque_final",
		"kr4_pirates_deep_king_final",
		"kr4_pirates_ghost_ship",
		"kr4_pirates_blackthorne",
		"kr4_pirates_prisoners"
	},
	level_terrain_style = TERRAIN_STYLE_KR4_PIRATES,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(477, 300)
	}, {
		pos = v(517, 300)
	}},
	entities_list = {
		{
			template = "pirates_stage_controller",
			level = 42
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_042",
			pos = v(512, 384)
		},
		{
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_pirates",
			pos = v(375, 344),
			["tower.default_rally_pos"] = v(375, 289),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_pirates",
			pos = v(375, 344),
			["tower.default_rally_pos"] = v(375, 289),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			editor_game_mode = GAME_MODE_IRON,
			template = "tower_engineer_1",
			pos = v(375, 344),
			["tower.default_rally_pos"] = v(375, 289),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(442, 510),
			["tower.default_rally_pos"] = v(497, 466),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(569, 328),
			["tower.default_rally_pos"] = v(548, 277),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(569, 419),
			["tower.default_rally_pos"] = v(469, 398),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(652, 344),
			["tower.default_rally_pos"] = v(715, 302),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(480, 222),
			["tower.default_rally_pos"] = v(477, 302),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(189, 320),
			["tower.default_rally_pos"] = v(273, 355),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(127, 432),
			["tower.default_rally_pos"] = v(209, 486),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(820, 291),
			["tower.default_rally_pos"] = v(756, 355),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(713, 222),
			["tower.default_rally_pos"] = v(646, 271),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(295, 568),
			["tower.default_rally_pos"] = v(298, 524),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(289, 216),
			["tower.default_rally_pos"] = v(213, 271),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_pirates",
			pos = v(312, 449),
			["tower.default_rally_pos"] = v(375, 486),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_pirates",
			pos = v(312, 449),
			["tower.default_rally_pos"] = v(375, 486),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			editor_game_mode = GAME_MODE_IRON,
			template = "tower_engineer_1",
			pos = v(312, 449),
			["tower.default_rally_pos"] = v(375, 486),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = 0.7618730924122314,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(511, 555)
		},
		{
			["editor.r"] = 1.241171919374154,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(758, 423)
		},
		{
			["editor.r"] = 0.7618730924122314,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(547, 525)
		},
		{
			["editor.r"] = 1.241171919374154,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(811, 405)
		},
		{
			["editor.r"] = -1.4206738407791344,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(588, 242)
		},
		{
			["editor.r"] = -1.4206738407791344,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(639, 250)
		},
		{
			["editor.r"] = 0.7618730924122314,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(499, 512)
		},
		{
			["editor.r"] = 0.184324408899699,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(889, 377)
		},
		{
			["editor.r"] = 0.184324408899699,
			["editor.path_id"] = 9,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(909, 338)
		},
		{
			["editor.r"] = 0.184324408899699,
			["editor.path_id"] = 10,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(924, 293)
		},
		{
			template = "decal_defense_flag",
			pos = v(44, 570),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(44, 473),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(44, 305),
			open_step = 1,
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(44, 212),
			open_step = 1,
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
			pos = v(46, 521)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(46, 263),
			open_step = 1
		},
		{
			template = "decal",
			pos = v(734.5, 322.81),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = 145,
			["render.sprites[1].name"] = "kr4_p_stage_41_ship_mask_01",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(734.5, 322.81),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = 46,
			["render.sprites[1].name"] = "kr4_p_stage_41_ship_mask_02",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(260.68, -3.86),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = 100,
			["render.sprites[1].name"] = "kr4_p_stage_41_mask03",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(656.37, 360.23),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = 70,
			["render.sprites[1].name"] = "kr4_p_stage_41_mask04",
			["render.sprites[1].animated"] = false
		},
		{
			template = "dlc_pirates_treasure_achievement",
			pos = v(782, 257)
		},
		{
			template = "stage41_gold_shine",
			pos = v(53, 643),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "stage41_gold_shine",
			pos = v(88, 588),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "stage41_gold_shine",
			pos = v(212, 671),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "stage41_gold_shine",
			pos = v(303, 122)
		},
		{
			template = "stage41_gold_shine",
			pos = v(10, 112)
		},
		{
			template = "stage41_gold_shine",
			pos = v(1010, 303),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "decal",
			pos = v(425, 676),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(580, 32),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(652, 110),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(750, 42),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(587, 62),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(723, 81),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(1141, 427),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(1106, 471),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(1119, 531),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		}
	},
	nav_mesh = {
		{3, 13, 7, 12},
		{4, nil, 13, 1},
		{5, 4, 1, 6},
		{5, nil, 2, 3},
		{9, nil, 3, 10},
		{5, 3, 12, nil},
		{1, 8, nil, 12},
		{13, nil, nil, 7},
		{nil, nil, 10, nil},
		{9, 5, 3, nil},
		{2, nil, 8, 13},
		{6, 7, nil, nil},
		{2, 11, 8, 1}
	},
	open_paths = {{3, 4, 5}, {7}},
	grid_open_ranges = {{
		{1, 23, 16},
		{1, 30, 17},
		{1, 30, 18},
		{1, 30, 19},
		{39, 47, 19},
		{1, 30, 20},
		{39, 48, 20},
		{18, 30, 21},
		{39, 49, 21},
		{18, 31, 22},
		{39, 49, 22},
		{18, 32, 23},
		{39, 50, 23},
		{19, 32, 24},
		{37, 50, 24},
		{19, 32, 25},
		{37, 50, 25},
		{20, 48, 26},
		{22, 50, 27},
		{55, 61, 27},
		{22, 62, 28},
		{23, 63, 29},
		{23, 63, 30},
		{22, 62, 31},
		{20, 61, 32},
		{1, 60, 33},
		{1, 60, 34},
		{1, 59, 35},
		{1, 35, 36},
		{45, 55, 36},
		{1, 15, 37},
		{46, 54, 37},
		{47, 54, 38},
		{48, 55, 39},
		{48, 49, 40},
		{48, 49, 41}
	}, {
		{1, 33, 16},
		{1, 36, 17},
		{1, 37, 18},
		{1, 47, 19},
		{1, 48, 20},
		{16, 49, 21},
		{17, 49, 22},
		{18, 50, 23},
		{19, 50, 24},
		{19, 50, 25},
		{20, 48, 26},
		{22, 50, 27},
		{55, 61, 27},
		{22, 62, 28},
		{23, 63, 29},
		{23, 63, 30},
		{22, 62, 31},
		{20, 61, 32},
		{1, 60, 33},
		{1, 60, 34},
		{1, 59, 35},
		{1, 35, 36},
		{45, 55, 36},
		{1, 15, 37},
		{46, 54, 37},
		{47, 54, 38},
		{48, 55, 39},
		{48, 49, 40},
		{48, 49, 41}
	}},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}}
}
