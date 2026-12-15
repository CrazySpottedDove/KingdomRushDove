return {
	required_templates = {"kr1.generations.kr6.templates.level_022_templates"},
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_1_4,
	max_upgrade_level = 6,
	locked_hero = false,
	level_terrain_type = 5,
	custom_spawn_pos = {{
		pos = v(824, 486)
	}, {
		pos = v(930, 291)
	}, {
		pos = v(238, 455)
	}, {
		pos = v(317, 327)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(400, 385)
	},
	entities_list = {
		{
			only_on_preparation = true,
			min_delay = 7,
			max_delay = 13,
			template = "background_sounds_kr5",
			sounds = {"Terrain1AmbienceSoundBirds", "Terrain1AmbienceSoundWind", "Terrain1AmbienceSoundCicadas"}
		},
		{
			["render.sprites[1].name"] = "Stage222_0001",
			["render.sprites[1].z"] = 1000,
			template = "decal_background",
			pos = v(512, 384)
		},
		{
			["editor.orientation"] = 4,
			["editor.flip"] = 1,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			template = "decal_defend_point",
			pos = v(930, 291)
		},
		{
			["editor.orientation"] = 4,
			["editor.flip"] = 1,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			template = "decal_defend_point",
			pos = v(824, 486)
		},
		{
			["editor.flip"] = 1,
			["render.sprites[1].z"] = 3101,
			template = "decal_defense_flag",
			pos = v(979, 262)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(866, 313)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(856, 433)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(776, 521)
		},
		{
			walk_subpath_id = 2,
			walk_path_id = 1,
			walk_node_id = 70,
			hide_at_wave = 9,
			["editor.game_mode"] = 7,
			attack_range = 300,
			["editor.flip"] = 0,
			template = "decal_stage_222_elf_archer",
			pos = v(86, 275)
		},
		{
			harasser_wave = 8,
			walk_subpath_id = 2,
			walk_path_id = 1,
			walk_node_id = 70,
			hide_at_wave = 9,
			["editor.game_mode"] = 8,
			attack_range = 300,
			["editor.flip"] = 0,
			template = "decal_stage_222_elf_archer",
			pos = v(86, 275)
		},
		{
			harasser_wave = 8,
			walk_subpath_id = 2,
			walk_path_id = 1,
			walk_node_id = 70,
			hide_at_wave = 9,
			["editor.game_mode"] = 1,
			attack_range = 300,
			["editor.flip"] = 0,
			template = "decal_stage_222_elf_archer",
			pos = v(75, 276)
		},
		{
			harasser_wave = 0,
			walk_subpath_id = 3,
			walk_path_id = 1,
			walk_node_id = 55,
			hide_at_wave = 9,
			["editor.game_mode"] = 1,
			attack_range = 265,
			["editor.flip"] = 0,
			template = "decal_stage_222_elf_archer",
			pos = v(-18, 337)
		},
		{
			walk_subpath_id = 3,
			walk_path_id = 1,
			walk_node_id = 55,
			hide_at_wave = 9,
			["editor.game_mode"] = 7,
			attack_range = 265,
			["editor.flip"] = 0,
			template = "decal_stage_222_elf_archer",
			pos = v(-18, 337)
		},
		{
			walk_subpath_id = 3,
			walk_path_id = 1,
			walk_node_id = 55,
			hide_at_wave = 9,
			["editor.game_mode"] = 8,
			attack_range = 265,
			["editor.flip"] = 0,
			template = "decal_stage_222_elf_archer",
			pos = v(-18, 337)
		},
		{
			harasser_wave = 0,
			walk_subpath_id = 3,
			walk_path_id = 1,
			walk_node_id = 140,
			hide_at_wave = 0,
			["editor.game_mode"] = 0,
			attack_range = 325,
			["editor.flip"] = 1,
			template = "decal_stage_222_elf_archer",
			pos = v(1103, 399)
		},
		{
			harasser_wave = 0,
			walk_subpath_id = 1,
			walk_path_id = 1,
			walk_node_id = 35,
			hide_at_wave = 9,
			["editor.game_mode"] = 1,
			attack_range = 225,
			["editor.flip"] = 0,
			template = "decal_stage_222_elf_archer",
			pos = v(-72, 402)
		},
		{
			attack_range = 225,
			walk_path_id = 1,
			["editor.flip"] = 0,
			walk_node_id = 35,
			hide_at_wave = 9,
			["editor.game_mode"] = 7,
			template = "decal_stage_222_elf_archer",
			pos = v(-72, 402)
		},
		{
			attack_range = 225,
			walk_path_id = 1,
			["editor.flip"] = 0,
			walk_node_id = 35,
			hide_at_wave = 9,
			["editor.game_mode"] = 8,
			template = "decal_stage_222_elf_archer",
			pos = v(-72, 402)
		},
		{
			harasser_wave = 0,
			walk_subpath_id = 2,
			walk_path_id = 1,
			walk_node_id = 140,
			hide_at_wave = 0,
			["editor.game_mode"] = 0,
			attack_range = 325,
			["editor.flip"] = 1,
			template = "decal_stage_222_elf_archer",
			pos = v(1046, 477)
		},
		{
			harasser_wave = 0,
			walk_subpath_id = 3,
			walk_path_id = 2,
			walk_node_id = 140,
			hide_at_wave = 0,
			["editor.game_mode"] = 0,
			attack_range = 350,
			["editor.flip"] = 1,
			template = "decal_stage_222_elf_archer",
			pos = v(915, 657)
		},
		{
			harasser_wave = 0,
			walk_subpath_id = 2,
			walk_path_id = 2,
			walk_node_id = 127,
			hide_at_wave = 0,
			["editor.game_mode"] = 0,
			attack_range = 325,
			["editor.flip"] = 1,
			template = "decal_stage_222_elf_archer",
			pos = v(797, 666)
		},
		{
			harasser_wave = 3,
			walk_subpath_id = 2,
			walk_path_id = 2,
			walk_node_id = 107,
			hide_at_wave = 4,
			["editor.game_mode"] = 1,
			attack_range = 315,
			["editor.flip"] = 1,
			template = "decal_stage_222_elf_archer",
			pos = v(649, 698)
		},
		{
			attack_range = 315,
			walk_path_id = 2,
			walk_node_id = 107,
			hide_at_wave = 4,
			["editor.game_mode"] = 7,
			template = "decal_stage_222_elf_archer",
			pos = v(649, 698)
		},
		{
			attack_range = 315,
			harasser_wave = 3,
			walk_path_id = 2,
			walk_node_id = 107,
			hide_at_wave = 4,
			["editor.game_mode"] = 8,
			template = "decal_stage_222_elf_archer",
			pos = v(649, 698)
		},
		{
			harasser_wave = 3,
			walk_subpath_id = 3,
			walk_path_id = 2,
			walk_node_id = 90,
			hide_at_wave = 4,
			["editor.game_mode"] = 1,
			attack_range = 315,
			["editor.flip"] = 1,
			template = "decal_stage_222_elf_archer",
			pos = v(528, 701)
		},
		{
			attack_range = 315,
			walk_subpath_id = 3,
			walk_path_id = 2,
			walk_node_id = 90,
			hide_at_wave = 4,
			["editor.game_mode"] = 7,
			template = "decal_stage_222_elf_archer",
			pos = v(528, 701)
		},
		{
			harasser_wave = 3,
			walk_subpath_id = 3,
			walk_path_id = 2,
			walk_node_id = 90,
			hide_at_wave = 4,
			["editor.game_mode"] = 8,
			attack_range = 315,
			template = "decal_stage_222_elf_archer",
			pos = v(528, 701)
		},
		{
			["editor.game_mode"] = 0,
			template = "decal_stage_222_elf_trigger",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_lamp",
			pos = v(868, 157)
		},
		{
			template = "decal_stage_222_lamp",
			pos = v(369, 219)
		},
		{
			template = "decal_stage_222_lamp",
			pos = v(770, 303)
		},
		{
			template = "decal_stage_222_lamp",
			pos = v(552, 620)
		},
		{
			template = "decal_stage_222_lamp_f",
			pos = v(7, 402)
		},
		{
			template = "decal_stage_222_lamp_f",
			pos = v(643, 534)
		},
		{
			template = "decal_stage_222_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_10",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_11",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_12",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_13",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_7",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_8",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_222_mask_9",
			pos = v(512, 384)
		},
		{
			["editor.len"] = 130,
			["editor.r"] = -1.6231562043548,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			pos = v(460, 86)
		},
		{
			["editor.len"] = 130,
			["editor.r"] = -2.8274333882309,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			pos = v(-63, 180)
		},
		{
			["editor.len"] = 130,
			["editor.r"] = -3.4382986264289,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			pos = v(8, 464)
		},
		{
			["editor.len"] = 130,
			["editor.r"] = -3.4382986264289,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			pos = v(52, 482)
		},
		{
			["editor.len"] = 130,
			["editor.r"] = 2.0245819323134,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			pos = v(360, 669)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(651, 154),
			["tower.default_rally_pos"] = v(633, 243)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(299, 205),
			["tower.default_rally_pos"] = v(278, 296)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(115, 292),
			["tower.default_rally_pos"] = v(212, 271)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(669, 311),
			["tower.default_rally_pos"] = v(708, 239)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(554, 327),
			["tower.default_rally_pos"] = v(521, 256)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(414, 359),
			["tower.default_rally_pos"] = v(383, 299)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(130, 370),
			["tower.default_rally_pos"] = v(237, 414)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(651, 391),
			["tower.default_rally_pos"] = v(659, 464)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(768, 394),
			["tower.default_rally_pos"] = v(742, 467)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 1,
			template = "tower_holder_terrain_1_4",
			pos = v(415, 443),
			["tower.default_rally_pos"] = v(405, 524)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 2,
			template = "tower_holder_terrain_1_4",
			pos = v(415, 443),
			["tower.default_rally_pos"] = v(405, 524)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 6,
			template = "tower_holder_terrain_1_4",
			pos = v(415, 443),
			["tower.default_rally_pos"] = v(405, 524)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 7,
			template = "tower_holder_terrain_1_4",
			pos = v(415, 443),
			["tower.default_rally_pos"] = v(405, 524)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 8,
			template = "tower_holder_terrain_1_4",
			pos = v(415, 443),
			["tower.default_rally_pos"] = v(405, 524)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(137, 513),
			["tower.default_rally_pos"] = v(239, 465)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(285, 574),
			["tower.default_rally_pos"] = v(311, 507)
		},
		{
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4",
			["editor.game_mode"] = 0,
			template = "tower_holder_terrain_1_4",
			pos = v(496, 585),
			["tower.default_rally_pos"] = v(482, 527)
		},
		{
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			["editor.game_mode"] = 3,
			template = "tower_sunray_master",
			pos = v(415, 443),
			["tower.default_rally_pos"] = v(405, 524)
		}
	},
	invalid_path_ranges = {
		{
			to = 23,
			path_id = 1,
			from = 1,
			flags = NF_RANGE
		},
		{
			path_id = 1,
			from = 164,
			flags = NF_RANGE
		},
		{
			to = 21,
			path_id = 1,
			from = 1,
			flags = NF_ALL
		},
		{
			path_id = 1,
			from = 169,
			flags = NF_ALL
		},
		{
			to = 23,
			path_id = 2,
			from = 1,
			flags = NF_RANGE
		},
		{
			path_id = 2,
			from = 146,
			flags = NF_RANGE
		},
		{
			to = 21,
			path_id = 2,
			from = 1,
			flags = NF_ALL
		},
		{
			path_id = 2,
			from = 151,
			flags = NF_ALL
		},
		{
			path_id = 4,
			from = 100,
			flags = NF_RANGE
		},
		{
			path_id = 4,
			from = 105,
			flags = NF_ALL
		},
		{
			path_id = 6,
			from = 1,
			flags = NF_ALL
		},
		{
			path_id = 7,
			from = 1,
			flags = NF_ALL
		},
		{
			path_id = 8,
			from = 1,
			flags = NF_ALL
		}
	},
	level_mode_overrides = {{}, {}, {
		available_towers = {"tower_build_archer", "tower_build_engineer"},
		locked_towers = {}
	}},
	nav_mesh = {
		{10, 2, nil, 13},
		{3, nil, nil, 1},
		{4, nil, 2, 11},
		{5, nil, 3, 11},
		{nil, 4, 8, 7},
		{nil, 7, 12},
		{5, 8, 9, 6},
		{5, 4, 11, 7},
		{7, 8, 10, 6},
		{9, 11, 1, 12},
		{8, 4, 2, 10},
		{6, 10, 13},
		{10, 1, nil, 12}
	},
	required_exoskeletons = {
		"stage222_path_explosion_topDef",
		"stage222_path_stormcaller_topDef",
		"stage222_path_stormcaller_ray_topDef",
		"stage222_path_explosion_downDef",
		"stage222_path_fire_topDef",
		"stage222_path_fire_downDef",
		"stage222_path_fire_top_upDef",
		"stage222_path_fire_down_upDef",
		"elfosstage222hornDef",
		"elfosstage222horn_bubbleDef",
		"lampDef"
	},
	unlock_towers = {"tower_elven_barrack"},
	required_sounds = {"music_stage222", "enemies_UPDATE2", "tower_sunray_master", "stage_222", "terrain_1_common", "terrain_1_common_kr6"},
	required_textures = {"go_stage222_bg", "go_enemies_UPDATE2", "go_stage222", "go_towers_sunray_master"}
}
