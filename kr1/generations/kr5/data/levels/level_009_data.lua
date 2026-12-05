return {
	required_templates = {"kr1.template_groups.decal_terrain_2", "kr1.generations.kr5.templates.level_009_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_temple",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-51, 266)
	}, {
		pos = v(-51, 521)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(300, 400)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain2AmbienceSoundBats", "Terrain2AmbienceSoundWind"}
		},
		{
			template = "controller_stage_09_spawn_nightmares",
			pos = v(0, 0)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage09_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(-51, 266)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(-51, 521)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-51, 196)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-51, 326)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-51, 458)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-51, 580)
		},
		{
			template = "decal_stage_09_fire",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_09_mask",
			pos = v(435, 393.5)
		},
		{
			template = "decal_stage_09_sheepy_easteregg",
			["editor.game_mode"] = 1,
			pos = v(478, 628)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(897, -10)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(31, -7)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(-113, -1)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(1088, 7)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(-142, 373)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(1173, 571)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(-90, 643)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(1194, 660)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(-160, -77)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(915, -75)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(1096, -49)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(-257, -10)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(-229, 639)
		},
		{
			["editor.r"] = -1.549852,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 270,
			pos = v(481, 145.5)
		},
		{
			["editor.r"] = -0.001745,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 270,
			pos = v(1020, 212)
		},
		{
			["editor.r"] = 1.204277,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(488, 664)
		},
		{
			["editor.r"] = 0.855211,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(990, 664)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(278, 286),
			["tower.default_rally_pos"] = v(264, 221)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(406, 440),
			["tower.default_rally_pos"] = v(393, 541)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(580, 177),
			["tower.default_rally_pos"] = v(555, 266)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(720, 177),
			["tower.default_rally_pos"] = v(733, 276)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(106, 180),
			["tower.default_rally_pos"] = v(178, 249)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(378, 286),
			["tower.default_rally_pos"] = v(362, 213)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(464, 312),
			["tower.default_rally_pos"] = v(461, 229)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(808, 392),
			["tower.default_rally_pos"] = v(806, 318)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(512, 456),
			["tower.default_rally_pos"] = v(560, 540)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(202, 542),
			["tower.default_rally_pos"] = v(212, 485)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(770, 556),
			["tower.default_rally_pos"] = v(743, 483)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(114, 570),
			["tower.default_rally_pos"] = v(115, 502)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(290, 572),
			["tower.default_rally_pos"] = v(309, 507)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(672, 572),
			["tower.default_rally_pos"] = v(652, 503)
		}
	},
	ignore_walk_backwards_paths = {1, 4, 5, 6},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		available_towers = {"tower_build_demon_pit", "tower_build_arcane_wizard"},
		locked_towers = {"tower_build_royal_archers", "tower_build_paladin_covenant", "tower_build_tricannon", "tower_build_arborean_emissary", "tower_build_elven_stargazers", "tower_build_rocket_gunners", "tower_build_necromancer", "tower_build_ballista"}
	}},
	nav_mesh = {
		{3, nil, nil, 2},
		{4, 1},
		{5, nil, 1, 4},
		{6, 5, 2},
		{7, nil, 3, 4},
		{8, 7, 4},
		{9, 5, 5, 6},
		{10, 9, 6, 10},
		{14, 11, 7, 8},
		{12, 8, 8},
		{13, nil, 9, 9},
		{nil, 14, 10},
		{
			[3] = 11,
			[4] = 14
		},
		{nil, 13, 9, 12}
	},
	required_exoskeletons = {
		"stage_9_bridge1Def",
		"stage_9_bridge2Def",
		"stage_9_bridge3Def",
		"stage_9_bridge1_maskDef",
		"stage_9_bridge2_maskDef",
		"stage_9_bridge3_maskDef",
		"stage_9_candles_back_1Def",
		"stage_9_candles_back_2Def",
		"stage_9_candles_back_3Def",
		"stage_9_candles_front_1Def",
		"stage_9_candles_front_2Def",
		"stage_9_candles_front_3Def",
		"stage_9_candles_glow_backDef",
		"stage_9_candles_glow_frontDef",
		"stage_9_fireDef",
		"stage_9_portal_path_spawn_FXDef",
		"stage_9_portal_pathDef",
		"stage_9_portalDef",
		"t2_dustDef",
		"t2_smokeDef",
		"skeleton_koopaDef",
		"stage_9_sheepyDef"
	},
	required_sounds = {"stage_09", "music_stage109", "enemies_terrain_2", "terrain_2_common"},
	required_textures = {"go_enemies_terrain_2", "go_stage109_bg", "go_stage109", "go_stages_terrain2"},
	unlock_towers = {"tower_elven_stargazers_lvl4"}
}
