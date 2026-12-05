return {
	required_templates = {"kr1.generations.kr6.templates.level_004_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_terrain_1_3",
	max_upgrade_level = 7,
	custom_spawn_pos = {{
		pos = v(580, 684)
	}, {
		pos = v(766, 684)
	}, {
		pos = v(430, 376)
	}, {
		pos = v(930, 376)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(645, 450)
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
			template = "controller_stage_204_wall_explosion",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage204_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 9,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(580, 684)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(766, 684)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(515, 684)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(650, 684)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(701, 684)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(830, 684)
		},
		{
			template = "decal_stage_204_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_3",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_3",
			["editor.game_mode"] = 8,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_4",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_4",
			["editor.game_mode"] = 8,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_10",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_11",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_12",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_7",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_8",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_mask_water_9",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_minecraft",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_water_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_204_water_1",
			pos = v(512, 384)
		},
		{
			["editor.r"] = 4.712389,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(551, 72)
		},
		{
			["editor.r"] = 0.349066,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1070, 214)
		},
		{
			["editor.r"] = -3.141593,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(80, 353)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_archer_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(539, 301),
			["tower.default_rally_pos"] = v(631, 335)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_archer_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(676, 440),
			["tower.default_rally_pos"] = v(602, 384)
		},
		{
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(682, 179),
			["tower.default_rally_pos"] = v(600, 219)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(749, 248),
			["tower.default_rally_pos"] = v(866, 235)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 5,
			["ui.nav_mesh_id"] = "9",
			pos = v(749, 248),
			["tower.default_rally_pos"] = v(866, 235)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(749, 248),
			["tower.default_rally_pos"] = v(866, 235)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 4,
			["ui.nav_mesh_id"] = "9",
			pos = v(749, 248),
			["tower.default_rally_pos"] = v(866, 235)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(749, 248),
			["tower.default_rally_pos"] = v(866, 235)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "9",
			pos = v(749, 248),
			["tower.default_rally_pos"] = v(866, 235)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "9",
			pos = v(749, 248),
			["tower.default_rally_pos"] = v(866, 235)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "9",
			pos = v(749, 248),
			["tower.default_rally_pos"] = v(866, 235)
		},
		{
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(971, 268),
			["tower.default_rally_pos"] = v(929, 206)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(539, 301),
			["tower.default_rally_pos"] = v(632, 334)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 5,
			["ui.nav_mesh_id"] = "5",
			pos = v(539, 301),
			["tower.default_rally_pos"] = v(632, 334)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 4,
			["ui.nav_mesh_id"] = "5",
			pos = v(539, 301),
			["tower.default_rally_pos"] = v(632, 334)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(539, 301),
			["tower.default_rally_pos"] = v(632, 334)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "5",
			pos = v(539, 301),
			["tower.default_rally_pos"] = v(632, 334)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "5",
			pos = v(539, 301),
			["tower.default_rally_pos"] = v(632, 334)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "5",
			pos = v(539, 301),
			["tower.default_rally_pos"] = v(632, 334)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(308, 316),
			["tower.default_rally_pos"] = v(348, 405)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(765, 335),
			["tower.default_rally_pos"] = v(874, 311)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(843, 396),
			["tower.default_rally_pos"] = v(945, 429)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(676, 440),
			["tower.default_rally_pos"] = v(602, 384)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 5,
			["ui.nav_mesh_id"] = "7",
			pos = v(676, 440),
			["tower.default_rally_pos"] = v(602, 384)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(676, 440),
			["tower.default_rally_pos"] = v(602, 384)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "7",
			pos = v(676, 440),
			["tower.default_rally_pos"] = v(602, 384)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "7",
			pos = v(676, 440),
			["tower.default_rally_pos"] = v(602, 384)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "7",
			pos = v(676, 440),
			["tower.default_rally_pos"] = v(602, 384)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 4,
			["ui.nav_mesh_id"] = "7",
			pos = v(655, 441),
			["tower.default_rally_pos"] = v(602, 384)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(416, 463),
			["tower.default_rally_pos"] = v(431, 390)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(540, 465),
			["tower.default_rally_pos"] = v(541, 394)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(876, 568),
			["tower.default_rally_pos"] = v(814, 497)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_3,
			template = "tower_holder_terrain_1_3",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(669, 569),
			["tower.default_rally_pos"] = v(556, 586)
		},
		{
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1",
			template = "tower_stage_204_crane",
			["editor.game_mode"] = 0,
			pos = v(179, 394),
			["tower.default_rally_pos"] = v(157, 301)
		}
	},
	ignore_walk_backwards_paths = {3},
	invalid_path_ranges = {},
	level_mode_overrides = {
		{
			locked_towers = {}
		},
		{
			locked_towers = {}
		},
		{
			available_towers = {"tower_build_engineer", "tower_build_barrack"},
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
			max_upgrade_level = 1
		}
	},
	nav_mesh = {
		{2},
		{5, 3, 1},
		{4, nil, 1, 2},
		{7, nil, 3, 5},
		{10, 4, 2, 8},
		{12, nil, 4, 7},
		{11, 6, 4, 8},
		{9, 7, 5},
		{13, 10, 8},
		{11, 7, 5, 9},
		{13, 12, 10},
		{13, nil, 6, 11},
		{nil, 12, 9}
	},
	required_exoskeletons = {"CraneDef", "CraneProjectileDef", "CraneProjectileFXDecalDef", "CraneProjectileFXDef", "GobliExplosionDef", "stage_204_water_1Def", "stage_204_water_2Def", "stage_204_easteregg_minecraftDef", "CraneSpeechBubbleDef"},
	required_sounds = {"music_stage204", "enemies_T1", "stage_204", "terrain_1_common", "terrain_1_common_kr6"},
	required_textures = {"go_stage204_bg", "go_stage204", "go_enemies_T1"},
	unlock_towers = {"tower_culverine", "tower_miners"}
}
