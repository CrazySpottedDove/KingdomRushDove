return {
	required_templates = {"kr1.generations.kr6.templates.level_006_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_terrain_1_1",
	max_upgrade_level = 7,
	custom_spawn_pos = {{
		pos = v(563, 228)
	}, {
		pos = v(609, 239)
	}, {
		pos = v(456, 162)
	}, {
		pos = v(772, 328)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(460, 400)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain1AmbienceSoundBirds", "Terrain1AmbienceSoundWind", "Terrain1AmbienceSoundCicadas"}
		},
		{
			template = "controller_stage_206_nivus",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage206_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(575, 242)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(508, 238)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(637, 272)
		},
		{
			template = "decal_stage_206_flush_mage",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_206_flush_stick",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_206_flush_wave",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_206_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_206_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_206_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_206_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_206_mushroom_mage",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_206_mushroom_mage_lights",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_206_mushroom_mage_smoke",
			pos = v(512, 384)
		},
		{
			["editor.r"] = 3.316126,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-79, 212)
		},
		{
			["editor.r"] = -8.826273e-15,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1094, 303)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(296, 676)
		},
		{
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(736, 154),
			["tower.default_rally_pos"] = v(664, 224)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(241, 189),
			["tower.default_rally_pos"] = v(297, 258)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(108, 207),
			["tower.default_rally_pos"] = v(100, 289)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(857, 239),
			["tower.default_rally_pos"] = v(853, 327)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(342, 314),
			["tower.default_rally_pos"] = v(344, 403)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(674, 314),
			["tower.default_rally_pos"] = v(741, 263)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(673, 316),
			["tower.default_rally_pos"] = v(741, 263)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "7",
			pos = v(673, 316),
			["tower.default_rally_pos"] = v(741, 263)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "7",
			pos = v(673, 316),
			["tower.default_rally_pos"] = v(741, 263)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "7",
			pos = v(673, 316),
			["tower.default_rally_pos"] = v(741, 263)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(230, 328),
			["tower.default_rally_pos"] = v(196, 281)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "3",
			pos = v(230, 328),
			["tower.default_rally_pos"] = v(196, 281)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "3",
			pos = v(230, 328),
			["tower.default_rally_pos"] = v(196, 281)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "3",
			pos = v(230, 328),
			["tower.default_rally_pos"] = v(196, 281)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "3",
			pos = v(230, 328),
			["tower.default_rally_pos"] = v(196, 281)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(971, 364),
			["tower.default_rally_pos"] = v(964, 304)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(848, 397),
			["tower.default_rally_pos"] = v(777, 354)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(296, 462),
			["tower.default_rally_pos"] = v(240, 413)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(743, 467),
			["tower.default_rally_pos"] = v(696, 414)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(138, 552),
			["tower.default_rally_pos"] = v(207, 511)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(673, 316),
			["tower.default_rally_pos"] = v(741, 263)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "3",
			pos = v(229, 321),
			["tower.default_rally_pos"] = v(174, 256)
		}
	},
	ignore_walk_backwards_paths = {5},
	invalid_path_ranges = {},
	level_mode_overrides = {
		{
			locked_towers = {}
		},
		{
			locked_towers = {}
		},
		{
			available_towers = {"tower_build_engineer", "tower_build_barrack"}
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
			max_upgrade_level = 2
		}
	},
	nav_mesh = {
		{4, 2},
		{5, nil, nil, 1},
		{6, 5, 1, 4},
		{8, 3, 1},
		{9, nil, 2, 3},
		{7, 5, 3, 4},
		{11, 9, 6, 8},
		{11, 7, 4},
		{10, nil, 5, 7},
		{12, nil, 9, 11},
		{12, 10, 7, 8},
		{
			[3] = 10,
			[4] = 11
		}
	},
	required_exoskeletons = {"mushroom_mageDef", "mushroom_mage_smokeDef", "mushroom_mage_lightDef", "float_mageDef", "float_mage_stickDef", "float_mage_waveDef"},
	required_sounds = {"music_stage206", "enemies_T1", "stage_206", "terrain_1_common", "terrain_1_common_kr6"},
	required_textures = {"go_stage206_bg", "go_stage206", "go_enemies_T1"}
}
