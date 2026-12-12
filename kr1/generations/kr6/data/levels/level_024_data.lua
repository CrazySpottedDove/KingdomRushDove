return {
	locked_hero = false,
	level_terrain_type = 5,
	max_upgrade_level = 6,
	level_terrain_style = TERRAIN_STYLE_KR6_UPDATE_2_1,
	required_templates = {"kr1.generations.kr6.templates.level_024_templates"},
	custom_spawn_pos = {{
		pos = v(185, 694)
	}, {
		pos = v(36, 535)
	}, {
		pos = v(410, 354)
	}, {
		pos = v(625, 350)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(400, 385)
	},
	entities_list = {
		{
			template = "background_sounds_kr5",
			only_on_preparation = true,
			min_delay = 7,
			max_delay = 13,
			sounds = {"Terrain1AmbienceSoundBirds", "Terrain1AmbienceSoundWind", "Terrain1AmbienceSoundCicadas"}
		},
		{
			template = "decal_background",
			["render.sprites[1].name"] = "Stage224_0001",
			["render.sprites[1].z"] = 1000,
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			template = "decal_defend_point",
			["editor.orientation"] = 4,
			["editor.flip"] = 0,
			pos = v(36, 535)
		},
		{
			["editor.exit_id"] = 2,
			["editor.alpha"] = 10,
			template = "decal_defend_point",
			["editor.orientation"] = 9,
			["editor.flip"] = 0,
			pos = v(185, 694)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			pos = v(-4, 506)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			pos = v(-103, 532)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			pos = v(77, 569)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			pos = v(-103, 634)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			pos = v(130, 693)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			pos = v(242, 693)
		},
		{
			template = "decal_stage_224_boat_1",
			["render.sprites[1].flip_x"] = true,
			pos = v(49, 163)
		},
		{
			template = "decal_stage_224_boat_1",
			pos = v(978, 190)
		},
		{
			template = "decal_stage_224_boat_1",
			pos = v(1174, 373)
		},
		{
			template = "decal_stage_224_boat_1",
			pos = v(1087, 439)
		},
		{
			template = "decal_stage_224_boat_2",
			pos = v(-137, 301)
		},
		{
			template = "decal_stage_224_boat_2",
			pos = v(1150, 317)
		},
		{
			template = "decal_stage_224_boat_3",
			["render.sprites[1].flip_x"] = true,
			pos = v(-96, 303)
		},
		{
			template = "decal_stage_224_boat_3",
			pos = v(1081, 405)
		},
		{
			template = "decal_stage_224_faro",
			pos = v(523.7, 442.2)
		},
		{
			template = "decal_stage_224_fire_1_back",
			pos = v(376, 679)
		},
		{
			template = "decal_stage_224_fire_1_back",
			pos = v(766, 714)
		},
		{
			template = "decal_stage_224_fire_1_back",
			pos = v(881, 733)
		},
		{
			template = "decal_stage_224_fire_1_behind_ship",
			pos = v(995, 234)
		},
		{
			template = "decal_stage_224_fire_1_behind_ship",
			pos = v(1010, 575)
		},
		{
			template = "decal_stage_224_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_224_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_224_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_224_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_224_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_224_mask_6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_224_mask_7_ship",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_224_overlay",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_224_planks",
			["render.sprites[1].flip_x"] = true,
			pos = v(375, 87)
		},
		{
			template = "decal_stage_224_planks",
			pos = v(628, 137)
		},
		{
			template = "decal_stage_224_planks",
			pos = v(1116, 293)
		},
		{
			template = "decal_stage_224_planks",
			pos = v(1184, 322)
		},
		{
			template = "decal_stage_224_planks_short",
			["render.sprites[1].flip_x"] = true,
			pos = v(618, 142)
		},
		{
			template = "decal_stage_224_planks_short",
			pos = v(1088, 369)
		},
		{
			template = "decal_stage_224_smoke_1",
			pos = v(762, -32)
		},
		{
			template = "decal_stage_224_smoke_1",
			["render.sprites[1].flip_x"] = true,
			pos = v(1025, 286)
		},
		{
			template = "decal_stage_224_smoke_1",
			["render.sprites[1].flip_x"] = true,
			pos = v(1153, 482)
		},
		{
			template = "decal_stage_224_smoke_1_back",
			pos = v(387, 663)
		},
		{
			template = "decal_stage_224_smoke_2_back",
			pos = v(648, 634),
			["render.sprites[1].scale"] = v(2.7333, 2.7333)
		},
		{
			template = "decal_stage_224_smoke_2_back",
			pos = v(1085, 634),
			["render.sprites[1].scale"] = v(2.7333, 2.7333)
		},
		{
			template = "decal_stage_224_smoke_2_back",
			pos = v(822, 658),
			["render.sprites[1].scale"] = v(2.7333, 2.7333)
		},
		{
			template = "decal_stage_224_smoke_2_back",
			["render.sprites[1].flip_x"] = true,
			pos = v(962, 668),
			["render.sprites[1].scale"] = v(2.7333, 2.7333)
		},
		{
			template = "decal_stage_224_smoke_2_behind_ship",
			pos = v(975, 338),
			["render.sprites[1].scale"] = v(2.7333, 2.7333)
		},
		{
			template = "decal_stage_224_water",
			pos = v(591, 38)
		},
		{
			template = "decal_stage_224_water",
			pos = v(447, 66)
		},
		{
			template = "decal_stage_224_water",
			pos = v(663, 108)
		},
		{
			template = "decal_stage_224_water",
			pos = v(187, 118)
		},
		{
			template = "decal_stage_224_water",
			pos = v(-108, 178)
		},
		{
			template = "decal_stage_224_water",
			pos = v(858, 186)
		},
		{
			template = "decal_stage_224_water",
			pos = v(1154, 198)
		},
		{
			template = "decal_stage_224_water",
			pos = v(1154, 264)
		},
		{
			template = "decal_stage_224_water",
			pos = v(-140, 382)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -0.87266829920227,
			["editor.path_id"] = 5,
			["editor.len"] = 130,
			pos = v(739, 204)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -2.0420388980385,
			["editor.path_id"] = 7,
			["editor.len"] = 130,
			pos = v(325, 234)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -0.87266829920227,
			["editor.path_id"] = 4,
			["editor.len"] = 130,
			pos = v(736, 253)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -2.0420388980385,
			["editor.path_id"] = 6,
			["editor.len"] = 130,
			pos = v(373, 257)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = 0,
			["editor.path_id"] = 3,
			["editor.len"] = 130,
			pos = v(1116, 483)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = 0,
			["editor.path_id"] = 2,
			["editor.len"] = 130,
			pos = v(1067, 513)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = 0,
			["editor.path_id"] = 1,
			["editor.len"] = 130,
			pos = v(1071, 675)
		},
		{
			template = "tower_holder_update_2_1",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_1,
			pos = v(470, 259),
			["tower.default_rally_pos"] = v(485, 339)
		},
		{
			template = "tower_holder_update_2_1",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_1,
			pos = v(585, 259),
			["tower.default_rally_pos"] = v(571, 334)
		},
		{
			template = "tower_holder_update_2_1",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_1,
			pos = v(765, 313),
			["tower.default_rally_pos"] = v(677, 290)
		},
		{
			template = "tower_holder_update_2_1",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_1,
			pos = v(306, 369),
			["tower.default_rally_pos"] = v(393, 398)
		},
		{
			template = "tower_holder_update_2_1",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_1,
			pos = v(197, 374),
			["tower.default_rally_pos"] = v(207, 456)
		},
		{
			template = "tower_holder_update_2_1",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_1,
			pos = v(749, 408),
			["tower.default_rally_pos"] = v(684, 478)
		},
		{
			template = "tower_holder_update_2_1",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "13",
			["ui.nav_mesh_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_1,
			pos = v(92, 423),
			["tower.default_rally_pos"] = v(116, 498)
		},
		{
			template = "tower_holder_update_2_1",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_1,
			pos = v(307, 522),
			["tower.default_rally_pos"] = v(335, 454)
		},
		{
			template = "tower_holder_update_2_1",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_1,
			pos = v(153, 562),
			["tower.default_rally_pos"] = v(231, 621)
		},
		{
			template = "tower_holder_update_2_2",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_2,
			pos = v(933, 403),
			["tower.default_rally_pos"] = v(870, 467)
		},
		{
			template = "tower_holder_update_2_2",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_2,
			pos = v(851, 533),
			["tower.default_rally_pos"] = v(813, 482)
		},
		{
			template = "tower_holder_update_2_2",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_2,
			pos = v(757, 565),
			["tower.default_rally_pos"] = v(715, 639)
		},
		{
			template = "tower_holder_update_2_2",
			["editor.game_mode"] = 0,
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_UPDATE_2_2,
			pos = v(941, 565),
			["tower.default_rally_pos"] = v(899, 642)
		}
	},
	invalid_path_ranges = {
		{
			to = 15,
			path_id = 1,
			from = 1,
			flags = NF_ALL
		},
		{
			to = 112,
			path_id = 1,
			from = 97,
			flags = NF_ALL
		},
		{
			to = 183,
			path_id = 2,
			from = 179,
			flags = NF_RANGE
		},
		{
			to = 16,
			path_id = 2,
			from = 1,
			flags = NF_ALL
		},
		{
			to = 106,
			path_id = 2,
			from = 92,
			flags = NF_ALL
		},
		{
			path_id = 2,
			from = 181,
			flags = NF_ALL
		},
		{
			to = 17,
			path_id = 4,
			from = 1,
			flags = NF_ALL
		},
		{
			to = 90,
			path_id = 4,
			from = 73,
			flags = NF_ALL
		},
		{
			to = 192,
			path_id = 3,
			from = 189,
			flags = NF_RANGE
		},
		{
			to = 15,
			path_id = 3,
			from = 1,
			flags = NF_ALL
		},
		{
			path_id = 3,
			from = 191,
			flags = NF_ALL
		},
		{
			to = 146,
			path_id = 5,
			from = 136,
			flags = NF_RANGE
		},
		{
			to = 17,
			path_id = 5,
			from = 1,
			flags = NF_ALL
		},
		{
			path_id = 5,
			from = 139,
			flags = NF_ALL
		},
		{
			to = 113,
			path_id = 7,
			from = 105,
			flags = NF_RANGE
		},
		{
			to = 19,
			path_id = 7,
			from = 1,
			flags = NF_ALL
		},
		{
			path_id = 7,
			from = 108,
			flags = NF_ALL
		},
		{
			to = 19,
			path_id = 6,
			from = 1,
			flags = NF_ALL
		}
	},
	level_mode_overrides = {{}, {}, {
		available_towers = {"tower_build_mage", "tower_build_barrack"},
		locked_towers = {}
	}},
	nav_mesh = {
		{2, nil, nil, 13},
		{3, nil, 1, 11},
		{4, nil, 2, 7},
		{5, nil, 3, 6},
		{
			[3] = 4,
			[4] = 6
		},
		{5, 4, 7, 8},
		{6, 3, 9, 8},
		{6, 7, 9},
		{8, 7, 10},
		{9, nil, 11},
		{10, 2, 12},
		{11, 2, 13},
		{12, 1}
	},
	required_exoskeletons = {
		"stage224_faroDef",
		"stage224_faro_shootDef",
		"elf3queenshipDef",
		"elf3queenshipInandOutDef",
		"elf3queenshipcinematicDef",
		"elf3queenshiptargetDef",
		"mantisBossDef",
		"stage224_boat_1Def",
		"stage224_boat_2Def",
		"stage224_boat_3Def",
		"stage224_fire_1Def",
		"stage224_planksDef",
		"stage224_planks_shortDef",
		"stage224_smoke_1Def",
		"stage224_smoke_2Def",
		"stage224_waterDef",
		"elf3introDef",
		"elf3intro2Def",
		"elf3intro4Def",
		"elf3intro3Def",
		"elf3intro5Def",
		"elf3enemyship1Def",
		"elf3enemyship1bridgeDef",
		"elf3enemyship2Def",
		"elf3enemyship2bridgeDef"
	},
	required_sounds = {"music_stage224", "stage_205", "stage_224", "enemies_UPDATE2", "terrain_1_common", "terrain_1_common_kr6"},
	required_textures = {"go_stage224_bg", "go_stage224", "go_enemies_UPDATE2"}
}
