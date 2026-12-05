return {
	required_templates = {"kr1.generations.kr6.templates.level_005_templates"},
	required_exoskeletons = {
		"stage205_pathDef",
		"stage205_pathburnDef",
		"stage205_pathburnlightDef",
		"treeauraDef",
		"treedecalDef",
		"treeDef",
		"treeleaffallDef",
		"treesoulsDef",
		"treeunitdecalDef",
		"treezoneDef",
		"treelightsDef",
		"treewispsDef",
		"treelampDef",
		"treestunbigDef",
		"treestunsmallDef",
		"stage205_elfDef",
		"stage205_elf2Def",
		"stage205_elfguitarDef",
		"stage205_elfhouseonfireDef",
		"stage205_elfoldDef",
		"stage205_elfoldwindowDef",
		"stage205_elfrunningDef",
		"stage205_elfwindowDef",
		"stage205_kodamaDef",
		"stage205_kodama2Def",
		"stage205_kodama3Def"
	},
	nav_mesh = {
		{4, 2},
		{3, nil, nil, 1},
		{nil, 5, 2, 4},
		{6, 3, 1},
		{7, nil, nil, 3},
		{8, nil, 4},
		{9, nil, 5, 6},
		{10, nil, 6},
		{11, nil, 7, 8},
		{12, 12, 8},
		{13, nil, 9, 12},
		{13, 11, 10, 10},
		{nil, nil, 11, 12}
	},
	locked_hero = false,
	custom_spawn_pos = {{
		pos = v(52, 287)
	}, {
		pos = v(199, 481)
	}, {
		pos = v(770, 440)
	}, {
		pos = v(698, 260)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(460, 400)
	},
	entities_list = {
		{
			template = "background_sounds",
			only_on_preparation = true,
			sounds = {"Terrain1AmbienceSoundBirds", "Terrain1AmbienceSoundWind", "Terrain1AmbienceSoundCicadas"},
			max_delay = 13,
			min_delay = 7
		},
		{
			template = "controller_stage_205_kodama",
			pos = v(511, 349)
		},
		{
			template = "controller_stage_205_leaves",
			pos = v(613, 411)
		},
		{
			template = "controller_stage_205_tree",
			pos = v(0, 0)
		},
		{
			template = "controller_stage_205_fire",
			pos = v(0, 0)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage205_0001"
		},
		{
			template = "decal_defend_point",
			["editor.alpha"] = 10,
			pos = v(52, 287),
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 4
		},
		{
			template = "decal_defend_point",
			["editor.alpha"] = 10,
			pos = v(199, 481),
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 9
		},
		{
			template = "decal_defense_flag",
			pos = v(6, 250),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(92, 321),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(176, 421),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(221, 527),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_stage_205_citizen_basic",
			["editor.flip"] = 0,
			pos = v(242, 97)
		},
		{
			template = "decal_stage_205_citizen_basic",
			["editor.flip"] = 0,
			pos = v(953, 264)
		},
		{
			template = "decal_stage_205_citizen_basic",
			["editor.flip"] = 1,
			pos = v(1142, 328)
		},
		{
			template = "decal_stage_205_citizen_basic_2",
			["editor.flip"] = 0,
			pos = v(294, 95)
		},
		{
			template = "decal_stage_205_citizen_basic_2",
			["editor.flip"] = 0,
			pos = v(864, 214)
		},
		{
			template = "decal_stage_205_citizen_basic_2",
			["editor.flip"] = 1,
			pos = v(1108, 331)
		},
		{
			template = "decal_stage_205_citizen_guitar",
			pos = v(124, 356)
		},
		{
			template = "decal_stage_205_citizen_house_on_fire",
			pos = v(826, 667)
		},
		{
			template = "decal_stage_205_citizen_old",
			pos = v(1007, 227)
		},
		{
			template = "decal_stage_205_citizen_old_window",
			pos = v(991, 342)
		},
		{
			template = "decal_stage_205_citizen_running",
			pos = v(360, 518)
		},
		{
			template = "decal_stage_205_citizen_window",
			pos = v(117, 131)
		},
		{
			template = "decal_stage_205_citizen_window",
			pos = v(132, 657)
		},
		{
			template = "decal_stage_205_kodama_1",
			pos = v(79, 579)
		},
		{
			template = "decal_stage_205_kodama_2",
			pos = v(1077, 331)
		},
		{
			template = "decal_stage_205_kodama_3",
			pos = v(726, 663)
		},
		{
			template = "decal_stage_205_lamp",
			pos = v(1149, 183)
		},
		{
			template = "decal_stage_205_lamp",
			pos = v(995, 399)
		},
		{
			template = "decal_stage_205_lamp",
			pos = v(465, 586)
		},
		{
			template = "decal_stage_205_lamp_f",
			pos = v(335, 125)
		},
		{
			template = "decal_stage_205_lamp_f",
			pos = v(394, 358)
		},
		{
			template = "decal_stage_205_lamp_f",
			pos = v(960, 573)
		},
		{
			template = "decal_stage_205_lamp_window",
			pos = v(935, 279)
		},
		{
			template = "decal_stage_205_light",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_light_spores",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_mask_10",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_mask_6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_mask_7",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_mask_8",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_mask_9",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_tree",
			pos = v(598, 410)
		},
		{
			template = "decal_stage_205_tree_zone",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_205_upper_path",
			pos = v(-186, 768),
			["editor.game_mode"] = 1
		},
		{
			template = "decal_stage_205_upper_path",
			pos = v(-186, 768),
			["editor.game_mode"] = 8
		},
		{
			template = "decal_stage_205_wisps",
			pos = v(512, 384)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = 4.712389,
			["editor.path_id"] = 2,
			pos = v(691, 74),
			["editor.len"] = 130
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -1.570796,
			["editor.path_id"] = 4,
			pos = v(736, 74),
			["editor.len"] = 130
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = 0.523599,
			["editor.path_id"] = 3,
			pos = v(1070, 535),
			["editor.len"] = 130
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = 6.806784,
			["editor.path_id"] = 1,
			pos = v(1070, 580),
			["editor.len"] = 130
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = 1.396263,
			["editor.path_id"] = 5,
			pos = v(614, 696),
			["editor.len"] = 130
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(497, 267),
			pos = v(524, 183),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(635, 261),
			pos = v(627, 185),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(726, 311),
			pos = v(806, 280),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(156, 237),
			pos = v(187, 292),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(465, 342),
			pos = v(381, 295),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(871, 458),
			pos = v(867, 380),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(369, 474),
			pos = v(342, 394),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(257, 468),
			pos = v(240, 397),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(795, 463),
			pos = v(818, 521),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(942, 464),
			pos = v(925, 521),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(452, 499),
			pos = v(403, 555),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(668, 529),
			pos = v(702, 585),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9",
			template = "tower_holder_terrain_1_4"
		},
		{
			["editor.game_mode"] = 0,
			["tower.default_rally_pos"] = v(545, 534),
			pos = v(522, 600),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_4,
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7",
			template = "tower_holder_terrain_1_4"
		}
	},
	required_textures = {"go_stage205_bg", "go_stage205", "go_enemies_T1"},
	level_terrain_style = "tower_holder_terrain_1_4",
	max_upgrade_level = 6,
	level_mode_overrides = {{
		locked_towers = {}
	}, {
		locked_towers = {}
	}, {
		available_towers = {"tower_build_archer", "tower_build_mage"},
		locked_towers = {}
	}, nil, {
		comment = "SPELL RUSH MODE"
	}, {
		comment = "HERO PARTY MODE"
	}, {
		comment = "BLITZ MODE"
	}, {
		max_upgrade_level = 2,
		comment = "KR1 MODE"
	}},
	required_sounds = {"music_stage205", "enemies_T1", "stage_205", "terrain_1_common", "terrain_1_common_kr6"},
	ignore_walk_backwards_paths = {5},
	invalid_path_ranges = {},
	unlock_towers = {"tower_elf_ranger", "tower_wildcat"}
}
