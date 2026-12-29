return {
	required_sounds = {"sounds_stage_kr4_034", "enemies_terrain_8"},
	required_templates = {"kr1.generations.kr4.templates.sandstorm_templates", "kr1.generations.kr4.templates.level_034_templates"},
	required_textures = {"go_stage_kr4_034", "go_stage_kr4_034_decor", "kr4_sandstorm", "kr4_sandstorm_aux", "kr4_sandstorm_malagar", "kr4_sandstorm_mirage"},
	level_terrain_style = TERRAIN_STYLE_KR4_SANDSTORM,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(320, 355)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_034",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(359, 279),
			["tower.default_rally_pos"] = v(312, 353),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(175, 419),
			["tower.default_rally_pos"] = v(179, 501),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(550, 328),
			["tower.default_rally_pos"] = v(521, 275),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(171, 286),
			["tower.default_rally_pos"] = v(212, 239),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(672, 445),
			["tower.default_rally_pos"] = v(760, 435),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(471, 386),
			["tower.default_rally_pos"] = v(422, 335),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(675, 199),
			["tower.default_rally_pos"] = v(638, 277),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(827, 348),
			["tower.default_rally_pos"] = v(739, 376),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(854, 433),
			["tower.default_rally_pos"] = v(810, 519),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(304, 514),
			["tower.default_rally_pos"] = v(254, 465),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(722, 535),
			["tower.default_rally_pos"] = v(861, 564),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			["editor.r"] = 0.033320995878247196,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1140, 555)
		},
		{
			["editor.r"] = -0.15012248601576222,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1139, 601)
		},
		{
			["editor.r"] = -0.02499479361892016,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1136, 164)
		},
		{
			["editor.r"] = -0.02499479361892016,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1136, 164)
		},
		{
			["editor.r"] = -0.02499479361892016,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1136, 164)
		},
		{
			template = "decal_defense_flag",
			pos = v(70, 454),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(70, 561),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(70, 268),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(70, 160),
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
			pos = v(70, 226)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(70, 515)
		},
		{
			template = "decal",
			pos = v(527, 517),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(427, 493),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(481, 447),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(442, 430),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(391, 475),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(378, 715),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(333, 672),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(293, 727),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(563, 485),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(646, 372),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(604, 469),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(585, 404),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(840, 191),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(864, 155),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(784, 152),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(553, 168),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(588, 146),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(326, 178),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(363, 164),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(296, 153),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(331, 150),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(897, 242),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_palmera",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(276, 606),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(190, 642),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(139, 689),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(80, 683),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(20, 719),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(544, 639),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(715, 639),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(652, 730),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(578, 692),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(589, 754),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(990, 427),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(1015, 369),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(1015, 287),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(1124, 352),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(1130, 248),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(659, 74),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(478, 97),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(412, 58),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(571, 54),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(493, 35),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(703, 24),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(629, 7),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(893, 691),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_33_stage32_firepit_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(935, 226),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_aladdin_achievement_box",
			["render.sprites[1].animated"] = false
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{6, 10, 4, nil},
		{10, nil, nil, 4},
		{5, 11, 6, 7},
		{1, 2, nil, nil},
		{9, 11, 3, 7},
		{3, nil, 1, nil},
		{8, 3, 6, nil},
		{nil, 9, 5, nil},
		{nil, nil, 11, 8},
		{6, nil, 2, 1},
		{9, nil, 6, 5}
	}
}
