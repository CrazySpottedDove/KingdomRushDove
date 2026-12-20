return {
	required_templates = {"kr1.generations.kr6.templates.level_013_templates"},
	locked_hero = false,
	level_terrain_type = 5,
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_2_1,
	max_upgrade_level = 7,
	custom_spawn_pos = {{
		pos = v(347, 565)
	}, {
		pos = v(679, 565)
	}, {
		pos = v(282, 370)
	}, {
		pos = v(730, 370)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(500, 420)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain2Ambience"}
		},
		{
			template = "controller_stage_213_achievement"
		},
		{
			template = "controller_stage_213_spawn_sorcerer"
		},
		{
			template = "controller_stage_213_sunray_tower_health"
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage213_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(347, 565)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(679, 565)
		},
		{
			template = "decal_stage_213_cliff_mask_small",
			pos = v(167, 97)
		},
		{
			template = "decal_stage_213_cliff_mask_small",
			pos = v(855, 105)
		},
		{
			template = "decal_stage_213_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_213_mask_2",
			pos = v(512, 466)
		},
		{
			template = "decal_stage_213_mask_3",
			pos = v(512, 546)
		},
		{
			template = "decal_stage_213_mask_4",
			pos = v(512, 466)
		},
		{
			template = "decal_stage_213_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_213_mask_6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_213_mask_7",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_213_mask_8",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_213_mask_9",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_213_water",
			pos = v(512, 384)
		},
		{
			["editor.r"] = 4.712389,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(141, 134)
		},
		{
			["editor.r"] = 4.712389,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(490, 134)
		},
		{
			["editor.r"] = 4.712389,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(540, 134)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(890, 134)
		},
		{
			["editor.r"] = -3.141593,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(16, 306)
		},
		{
			["editor.r"] = 1.165734e-15,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1003, 308)
		},
		{
			["editor.r"] = -9.075712,
			["editor.path_id"] = 9,
			template = "editor_wave_flag",
			["editor.len"] = 80,
			pos = v(149, 370)
		},
		{
			["editor.r"] = -12.915436,
			["editor.path_id"] = 10,
			template = "editor_wave_flag",
			["editor.len"] = 80,
			pos = v(869, 370)
		},
		{
			["editor.r"] = -10.995574,
			["editor.path_id"] = 11,
			template = "editor_wave_flag",
			["editor.len"] = 80,
			pos = v(149, 450)
		},
		{
			["editor.r"] = -10.995574,
			["editor.path_id"] = 12,
			template = "editor_wave_flag",
			["editor.len"] = 80,
			pos = v(874, 450)
		},
		{
			["editor.r"] = -3.839724,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(4, 500)
		},
		{
			["editor.r"] = -5.410521,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1019, 500)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(618, 200),
			["tower.default_rally_pos"] = v(552, 279)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(403, 201),
			["tower.default_rally_pos"] = v(441, 268)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(228, 275),
			["tower.default_rally_pos"] = v(292, 355)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(795, 279),
			["tower.default_rally_pos"] = v(806, 365)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(408, 355),
			["tower.default_rally_pos"] = v(360, 294)
		},
		{
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(610, 356),
			["tower.default_rally_pos"] = v(654, 299)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(73, 426),
			["tower.default_rally_pos"] = v(93, 359)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(949, 426),
			["tower.default_rally_pos"] = v(941, 360)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(222, 433),
			["tower.default_rally_pos"] = v(195, 370)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(802, 435),
			["tower.default_rally_pos"] = v(727, 377)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(607, 506),
			["tower.default_rally_pos"] = v(708, 519)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(415, 507),
			["tower.default_rally_pos"] = v(316, 494)
		},
		{
			["tower.holder_id"] = "41",
			["ui.nav_mesh_id"] = "41",
			template = "tower_stage_213_broken_sunray_obelisk",
			["editor.game_mode"] = 0,
			pos = v(107, 280),
			["tower.default_rally_pos"] = v(129, 226)
		},
		{
			["tower.holder_id"] = "40",
			["ui.nav_mesh_id"] = "40",
			template = "tower_stage_213_broken_sunray_obelisk",
			["editor.game_mode"] = 0,
			pos = v(918, 280),
			["tower.default_rally_pos"] = v(896, 239)
		},
		{
			["tower.holder_id"] = "39",
			["ui.nav_mesh_id"] = "39",
			template = "tower_stage_213_sunray_tower",
			["editor.game_mode"] = 0,
			pos = v(514, 459),
			["tower.default_rally_pos"] = v(514, 502)
		}
	},
	ignore_walk_backwards_paths = {5, 6, 7, 8, 9, 10, 11, 12, 13, 14},
	invalid_path_ranges = {{
		from = 99,
		to = 108,
		path_id = 1
	}, {
		from = 97,
		to = 103,
		path_id = 2
	}, {
		from = 114,
		to = 123,
		path_id = 3
	}, {
		from = 113,
		to = 119,
		path_id = 4
	}, {
		from = 104,
		to = 114,
		path_id = 5
	}, {
		from = 104,
		to = 112,
		path_id = 6
	}, {
		from = 95,
		to = 104,
		path_id = 13
	}, {
		from = 94,
		to = 104,
		path_id = 14
	}},
	level_mode_overrides = {{
		locked_towers = {}
	}, {
		locked_towers = {}
	}, {
		available_towers = {"tower_mage_1", "tower_engineer_1"}
	}},
	nav_mesh = {
		{2},
		{5, nil, 1, 3},
		{5, 2, 1},
		{7, nil, 2, 5},
		{8, 4, 3, 6},
		{9, 5, 3},
		{10, nil, 4, 8},
		{11, 7, 5, 9},
		{11, 8, 6},
		{12, nil, 8, 11},
		{12, 10, 8},
		{
			[3] = 10,
			[4] = 11
		},
		[39] = {},
		[40] = {},
		[41] = {}
	},
	required_exoskeletons = {
		"trollbossDef",
		"trollboss_shieldflyDef",
		"trollboss_shieldfly_trailDef",
		"trollboss_shieldDef",
		"trollboss_landDef",
		"trollboss_decallandDef",
		"trollboss_decalattackDef",
		"trollboss_cinematicsDef",
		"trollboss_leveldecowhenlandDef",
		"sorcerersideDef",
		"sunraytowers13Def",
		"sunraytowers13baseDef",
		"sunraytowers13brokenDef",
		"sunraytowers13broken2Def",
		"sunraytowerminiDef",
		"sunraytowers13hurtoverlayDef",
		"watershineS13Def"
	},
	required_sounds = {"music_stage213", "enemies_T2", "stage_213", "terrain_2_common", "terrain_2_common_kr6"},
	required_textures = {"go_stage213_bg", "go_stage213", "go_enemies_T2"},
	unlock_towers = {"tower_sunray_master"}
}
