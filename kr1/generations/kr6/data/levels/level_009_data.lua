return {
	required_templates = {"kr1.generations.kr6.templates.level_009_templates"},
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_2_1,
	locked_hero = false,
	level_terrain_type = 5,
	max_upgrade_level = 7,
	custom_spawn_pos = {{
		pos = v(-48, 410)
	}, {
		pos = v(-48, 370)
	}, {
		pos = v(464, 310)
	}, {
		pos = v(580, 440)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(360, 420)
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
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage209_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-48, 401)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-58, 331)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-35, 464)
		},
		{
			template = "decal_stage_209_bg_brazier",
			pos = v(490, 603)
		},
		{
			template = "decal_stage_209_brazier",
			pos = v(484, 533)
		},
		{
			template = "decal_stage_209_cliff_mask_big",
			pos = v(529, 94)
		},
		{
			template = "decal_stage_209_cliff_mask_small",
			pos = v(177, 137)
		},
		{
			template = "decal_stage_209_cliff_mask_small",
			pos = v(865, 137)
		},
		{
			template = "decal_stage_209_entrance_cover",
			pos = v(940, 655)
		},
		{
			template = "decal_stage_209_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_209_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_209_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_209_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_209_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_209_mortal_kombat",
			pos = v(491, 606)
		},
		{
			["editor.r"] = 4.712389,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(178, 84)
		},
		{
			["editor.r"] = 4.712389,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(530, 84)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(839, 84)
		},
		{
			["editor.r"] = 4.712389,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(884, 84)
		},
		{
			["editor.r"] = 0.174533,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1031, 353)
		},
		{
			["editor.r"] = 0.174533,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1031, 405)
		},
		{
			["editor.r"] = 0.872665,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 100,
			pos = v(962, 626)
		},
		{
			["editor.r"] = 0.523599,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(926, 635)
		},
		{
			["pillar.holder_id"] = "12",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 1,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "12",
			["pillar.default_rally_pos"] = v(1001, 365),
			["pillar.pillar_damage_center"] = v(968, 359),
			pos = v(968, 424)
		},
		{
			["pillar.holder_id"] = "12",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 4,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "12",
			["pillar.default_rally_pos"] = v(1001, 365),
			["pillar.pillar_damage_center"] = v(968, 359),
			pos = v(968, 424)
		},
		{
			["pillar.holder_id"] = "12",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 2,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "12",
			["pillar.default_rally_pos"] = v(1001, 365),
			["pillar.pillar_damage_center"] = v(968, 359),
			pos = v(968, 424)
		},
		{
			["pillar.holder_id"] = "12",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 6,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "12",
			["pillar.default_rally_pos"] = v(1001, 365),
			["pillar.pillar_damage_center"] = v(968, 359),
			pos = v(968, 424)
		},
		{
			["pillar.holder_id"] = "12",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 7,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "12",
			["pillar.default_rally_pos"] = v(1001, 365),
			["pillar.pillar_damage_center"] = v(968, 359),
			pos = v(968, 424)
		},
		{
			["pillar.holder_id"] = "12",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 8,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "12",
			["pillar.default_rally_pos"] = v(1001, 365),
			["pillar.pillar_damage_center"] = v(968, 359),
			pos = v(968, 424)
		},
		{
			["pillar.holder_id"] = "1",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 0,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "1",
			["pillar.default_rally_pos"] = v(67, 365),
			["pillar.pillar_damage_center"] = v(125, 365),
			pos = v(126, 427)
		},
		{
			["pillar.holder_id"] = "3",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 1,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "3",
			["pillar.default_rally_pos"] = v(250, 364),
			["pillar.pillar_damage_center"] = v(296, 358),
			pos = v(297, 427)
		},
		{
			["pillar.holder_id"] = "3",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 4,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "3",
			["pillar.default_rally_pos"] = v(250, 364),
			["pillar.pillar_damage_center"] = v(296, 358),
			pos = v(297, 427)
		},
		{
			["pillar.holder_id"] = "3",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 2,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "3",
			["pillar.default_rally_pos"] = v(250, 364),
			["pillar.pillar_damage_center"] = v(296, 358),
			pos = v(297, 427)
		},
		{
			["pillar.holder_id"] = "3",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 6,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "3",
			["pillar.default_rally_pos"] = v(250, 364),
			["pillar.pillar_damage_center"] = v(296, 358),
			pos = v(297, 427)
		},
		{
			["pillar.holder_id"] = "3",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 7,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "3",
			["pillar.default_rally_pos"] = v(250, 364),
			["pillar.pillar_damage_center"] = v(296, 358),
			pos = v(297, 427)
		},
		{
			["pillar.holder_id"] = "3",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 8,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "3",
			["pillar.default_rally_pos"] = v(250, 364),
			["pillar.pillar_damage_center"] = v(296, 358),
			pos = v(297, 427)
		},
		{
			["pillar.holder_id"] = "8",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 1,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "8",
			["pillar.default_rally_pos"] = v(675, 378),
			["pillar.pillar_damage_center"] = v(748, 359),
			pos = v(749, 429)
		},
		{
			["pillar.holder_id"] = "8",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 4,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "8",
			["pillar.default_rally_pos"] = v(675, 378),
			["pillar.pillar_damage_center"] = v(748, 359),
			pos = v(749, 429)
		},
		{
			["pillar.holder_id"] = "8",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 2,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "8",
			["pillar.default_rally_pos"] = v(675, 378),
			["pillar.pillar_damage_center"] = v(748, 359),
			pos = v(749, 429)
		},
		{
			["pillar.holder_id"] = "8",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 6,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "8",
			["pillar.default_rally_pos"] = v(675, 378),
			["pillar.pillar_damage_center"] = v(748, 359),
			pos = v(749, 429)
		},
		{
			["pillar.holder_id"] = "8",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 7,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "8",
			["pillar.default_rally_pos"] = v(675, 378),
			["pillar.pillar_damage_center"] = v(748, 359),
			pos = v(749, 429)
		},
		{
			["pillar.holder_id"] = "8",
			template = "tower_holder_pillar_terrain_2_1_top",
			["editor.game_mode"] = 8,
			["pillar.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			["ui.nav_mesh_id"] = "8",
			["pillar.default_rally_pos"] = v(675, 378),
			["pillar.pillar_damage_center"] = v(748, 359),
			pos = v(749, 429)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(395, 237),
			["tower.default_rally_pos"] = v(465, 318)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(79, 275),
			["tower.default_rally_pos"] = v(162, 365)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(296, 275),
			["tower.default_rally_pos"] = v(373, 371)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(758, 275),
			["tower.default_rally_pos"] = v(759, 364)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(958, 275),
			["tower.default_rally_pos"] = v(938, 362)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(537, 365),
			["tower.default_rally_pos"] = v(513, 438)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(864, 424),
			["tower.default_rally_pos"] = v(860, 365)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(667, 471),
			["tower.default_rally_pos"] = v(617, 427)
		}
	},
	ignore_walk_backwards_paths = {3, 4, 5, 6, 7, 8},
	invalid_path_ranges = {{
		to = 54,
		from = 0,
		path_id = 7,
		flags = NF_NO_BACKWARDS
	}, {
		to = 125,
		from = 0,
		path_id = 8,
		flags = NF_NO_BACKWARDS
	}},
	level_mode_overrides = {
		{
			locked_towers = {}
		},
		{
			locked_towers = {}
		},
		{
			available_towers = {"tower_mage_1", "tower_archer_1"},
			locked_towers = {}
		},
		[5] = {
			comment = "SPELL RUSH MODE"
		},
		[6] = {
			comment = "HERO PARTY MODE"
		},
		[7] = {
			comment = "BLITZ MODE"
		},
		[8] = {
			comment = "KR1 MODE",
			max_upgrade_level = 3
		}
	},
	nav_mesh = {
		{3, nil, nil, 2},
		{4, 1},
		{6, nil, 1, 4},
		{5, 3, 2},
		{9, 6, 4},
		{10, 7, 3, 5},
		{8, nil, 3, 6},
		{10, nil, 7, 9},
		{11, 8, 5},
		{12, nil, 8, 11},
		{nil, 12, 9},
		{
			[3] = 10,
			[4] = 11
		}
	},
	required_exoskeletons = {"down_column_stg9Def", "top_column_stg9Def", "fire_small_stg9Def", "fire_stg9Def", "troll_door_stg9Def", "top_column_crumble_stg9Def", "down_column_crumble_stg9Def", "column_decal_stg9Def", "easter_egg_mortal_kombatDef"},
	required_sounds = {"enemies_T2", "music_stage209", "stage_209", "terrain_2_common", "terrain_2_common_kr6"},
	required_textures = {"go_stage209_bg", "go_stage209", "go_enemies_T2"}
}
