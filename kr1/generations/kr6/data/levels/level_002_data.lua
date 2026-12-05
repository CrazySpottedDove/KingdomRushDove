return {
	required_templates = {"kr1.generations.kr6.templates.level_002_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_terrain_2_1",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(104, 391)
	}, {
		pos = v(360, 521)
	}, {
		pos = v(248, 318)
	}, {
		pos = v(468, 438)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(300, 450)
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
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage202_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 9,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(104, 391)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(360, 521)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(35, 362)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(159, 428)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(296, 493)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(415, 561)
		},
		{
			template = "decal_stage_202_book",
			pos = v(885, 318)
		},
		{
			template = "decal_stage_202_chess_bishop",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_202_chess_bishop_black",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_202_chess_knight",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_202_chess_knight_black",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_202_chess_rook",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_202_chess_rook_black",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_202_lamp",
			pos = v(874, 17)
		},
		{
			template = "decal_stage_202_lamp",
			pos = v(881, 144)
		},
		{
			template = "decal_stage_202_lamp",
			pos = v(980, 201)
		},
		{
			template = "decal_stage_202_lamp",
			pos = v(362, 202)
		},
		{
			template = "decal_stage_202_lamp",
			pos = v(222, 204)
		},
		{
			template = "decal_stage_202_lamp",
			pos = v(1027, 227)
		},
		{
			template = "decal_stage_202_lamp",
			pos = v(1118, 271)
		},
		{
			template = "decal_stage_202_lamp",
			pos = v(988, 447)
		},
		{
			template = "decal_stage_202_lamp",
			pos = v(742, 461)
		},
		{
			template = "decal_stage_202_mage_1",
			pos = v(776, 547)
		},
		{
			template = "decal_stage_202_mage_1_2",
			pos = v(-13, 295)
		},
		{
			template = "decal_stage_202_mage_2",
			pos = v(804, 562)
		},
		{
			template = "decal_stage_202_mage_3",
			pos = v(907, 161)
		},
		{
			template = "decal_stage_202_mage_3",
			pos = v(10, 347)
		},
		{
			template = "decal_stage_202_mage_3_2",
			pos = v(-33, 351)
		},
		{
			template = "decal_stage_202_mage_4",
			pos = v(840, 263)
		},
		{
			template = "decal_stage_202_mage_4_2",
			pos = v(922, 191)
		},
		{
			template = "decal_stage_202_mage_4_3",
			pos = v(498, 57)
		},
		{
			template = "decal_stage_202_magnus",
			pos = v(426, 605)
		},
		{
			template = "decal_stage_202_mask_1",
			pos = v(512, 385)
		},
		{
			template = "decal_stage_202_mask_2",
			pos = v(512, 385)
		},
		{
			template = "decal_stage_202_mask_3",
			pos = v(512, 385)
		},
		{
			template = "decal_stage_202_merlin",
			pos = v(934, 684)
		},
		{
			template = "decal_stage_202_scroll_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_202_scroll_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_202_scroll_3",
			pos = v(1543, 554)
		},
		{
			template = "decal_stage_202_scroll_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_202_water",
			pos = v(73, 216)
		},
		{
			template = "decal_stage_202_water",
			pos = v(27, 243)
		},
		{
			template = "decal_stage_202_water",
			pos = v(1024, 517)
		},
		{
			template = "decal_stage_202_water",
			pos = v(1085, 517)
		},
		{
			template = "decal_stage_202_water",
			pos = v(671, 542)
		},
		{
			template = "decal_stage_202_water",
			pos = v(628, 567)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(-78, 131)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(-146, 159)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(9, 174)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(-59, 206)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(230, 479)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(943, 540)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(1161, 540)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(1050, 553)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(755, 576)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(923, 589)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(1181, 591)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(709, 617)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(843, 620)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(788, 658)
		},
		{
			template = "decal_stage_202_water_small",
			pos = v(877, 704)
		},
		{
			template = "decal_stage_202_wisp",
			pos = v(112, 23)
		},
		{
			template = "decal_stage_202_wisp",
			pos = v(1032, 34)
		},
		{
			template = "decal_stage_202_wisp",
			pos = v(375, 39)
		},
		{
			template = "decal_stage_202_wisp",
			pos = v(19, 54)
		},
		{
			template = "decal_stage_202_wisp",
			pos = v(213, 64)
		},
		{
			template = "decal_stage_202_wisp",
			pos = v(1120, 96)
		},
		{
			template = "decal_stage_202_wisp",
			pos = v(420, 102)
		},
		{
			template = "decal_stage_202_wisp",
			pos = v(1072, 248)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(648, 74)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(694, 74)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1070, 361)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1070, 406)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(552, 174),
			["tower.default_rally_pos"] = v(596, 259)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(552, 174),
			["tower.default_rally_pos"] = v(596, 259)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "5",
			pos = v(552, 174),
			["tower.default_rally_pos"] = v(596, 259)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "5",
			pos = v(552, 174),
			["tower.default_rally_pos"] = v(596, 259)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "5",
			pos = v(552, 174),
			["tower.default_rally_pos"] = v(596, 259)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "3",
			pos = v(368, 268),
			["tower.default_rally_pos"] = v(396, 370)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "3",
			pos = v(368, 268),
			["tower.default_rally_pos"] = v(396, 370)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "3",
			pos = v(368, 268),
			["tower.default_rally_pos"] = v(396, 370)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "3",
			pos = v(368, 268),
			["tower.default_rally_pos"] = v(396, 370)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "3",
			pos = v(367, 271),
			["tower.default_rally_pos"] = v(450, 330)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(713, 278),
			["tower.default_rally_pos"] = v(661, 215)
		},
		{
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(783, 319),
			["tower.default_rally_pos"] = v(719, 387)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(852, 355),
			["tower.default_rally_pos"] = v(820, 433)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(852, 355),
			["tower.default_rally_pos"] = v(820, 433)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "9",
			pos = v(852, 355),
			["tower.default_rally_pos"] = v(820, 433)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "9",
			pos = v(852, 355),
			["tower.default_rally_pos"] = v(820, 433)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "9",
			pos = v(852, 355),
			["tower.default_rally_pos"] = v(820, 433)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(544, 371),
			["tower.default_rally_pos"] = v(625, 334)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(266, 387),
			["tower.default_rally_pos"] = v(249, 321)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "1",
			pos = v(266, 387),
			["tower.default_rally_pos"] = v(249, 321)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "1",
			pos = v(266, 387),
			["tower.default_rally_pos"] = v(249, 321)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "1",
			pos = v(266, 387),
			["tower.default_rally_pos"] = v(249, 321)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "1",
			pos = v(266, 387),
			["tower.default_rally_pos"] = v(249, 321)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(347, 429),
			["tower.default_rally_pos"] = v(396, 370)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(347, 429),
			["tower.default_rally_pos"] = v(396, 370)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(347, 429),
			["tower.default_rally_pos"] = v(396, 370)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "2",
			pos = v(347, 429),
			["tower.default_rally_pos"] = v(396, 370)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "2",
			pos = v(347, 429),
			["tower.default_rally_pos"] = v(396, 370)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "2",
			pos = v(347, 429),
			["tower.default_rally_pos"] = v(396, 370)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_1,
			template = "tower_holder_terrain_2_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(605, 452),
			["tower.default_rally_pos"] = v(466, 443)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(552, 174),
			["tower.default_rally_pos"] = v(596, 259)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(852, 355),
			["tower.default_rally_pos"] = v(820, 433)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "1",
			pos = v(266, 387),
			["tower.default_rally_pos"] = v(249, 321)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_mage_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(367, 271),
			["tower.default_rally_pos"] = v(450, 330)
		},
		{
			template = "controller_stage_202_teleport_left",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_202_teleport_right",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_202_masterclass_achievement_tracker",
			pos = v(512, 334)
		},
		{
			template = "controller_stage_202_scrolls",
			pos = v(512, 334)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		{
			locked_towers = {}
		},
		{
			locked_towers = {}
		},
		{
			available_towers = {"tower_build_barrack", "tower_build_mage"},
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
			max_upgrade_level = 0
		}
	},
	nav_mesh = {{2, 2, nil, 3}, {4, nil, 1, 3}, {5, 2, 1}, {7, 6, 2, 5}, {7, 4, 3}, {7, nil, 2, 4}, {8, 6, 5}, {9, nil, 7}, {
		[3] = 8
	}},
	required_exoskeletons = {
		"chess_bishopDef",
		"chess_knightDef",
		"chess_rookDef",
		"mage1_2_animationsDef",
		"mage1_animationsDef",
		"mage2_animationsDef",
		"mage3_2_animationsDef",
		"mage3_animationsDef",
		"mage4_2_animationsDef",
		"mage4_animationsDef",
		"magelampDef",
		"magewaterDef",
		"magewispDef",
		"magnus_animationsDef",
		"stage202_bukDef",
		"stage202_merlinDef",
		"stage202_tp2Def",
		"stage202_tpDef",
		"stage202_tpfxDef",
		"stage202_teleport_decalDef",
		"scroll_1Def",
		"scroll_2Def",
		"scroll_3Def",
		"scroll_4Def"
	},
	required_sounds = {"music_stage202", "enemies_T1", "stage_202", "terrain_1_common", "terrain_1_common_kr6"},
	required_textures = {"go_stage202_bg", "go_stage202", "go_enemies_T1"},
	unlock_towers = {"tower_archers", "tower_knights", "tower_wizard", "tower_catapult"}
}
