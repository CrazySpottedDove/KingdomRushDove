return {
	required_templates = {"kr1.template_groups.decal_achievement_saitam", "kr1.template_groups.controller_lava_splash", "kr1.generations.kr5.templates.level_032_templates", "kr1.template_groups.fx_fireball"},
	locked_hero = false,
	level_terrain_style = "tower_holder_sea_of_trees_12",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(541, 49)
	}, {
		pos = v(706, 51)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 450)
	},
	entities_list = {
		{
			template = "controller_stage_32_boss",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_32_lava_splash"
		},
		{
			template = "controller_stage_32_lava_splash_2"
		},
		{
			template = "decal_achievement_saitam_stage32",
			pos = v(110, 167)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage32_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(541, 65)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(708, 65)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(476, 55),
			target_only_paths = {1, 2}
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(610, 55),
			target_only_paths = {1, 2}
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(648, 55),
			target_only_paths = {3, 4}
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(771, 55),
			target_only_paths = {3, 4}
		},
		{
			template = "decal_stage_32_easter_egg_sheepy",
			["editor.game_mode"] = 1,
			pos = v(975, 161)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(1115, 315)
		},
		{
			["editor.r"] = -3.141593,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(-64, 329)
		},
		{
			["editor.r"] = -4.555309,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(205, 495)
		},
		{
			["editor.r"] = -4.939282,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(813, 510)
		},
		{
			template = "stage_32_mask_fire_decals",
			pos = v(512, 384)
		},
		{
			template = "stage_32_mask_front",
			pos = v(512, 384)
		},
		{
			template = "stage_32_mask_heads",
			pos = v(512, 384)
		},
		{
			template = "stage_32_mask_heads_2",
			pos = v(512, 384)
		},
		{
			template = "stage_32_mask_lava_bubbles",
			pos = v(512, 384)
		},
		{
			template = "stage_32_mask_lava_rocks",
			pos = v(512, 384)
		},
		{
			template = "stage_32_mask_waterfall_1",
			pos = v(512, 384)
		},
		{
			template = "stage_32_mask_waterfall_2",
			pos = v(512, 384)
		},
		{
			template = "stage_32_mask_waterfall_3",
			pos = v(512, 384)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_blocked_elemental_fire",
			["editor.game_mode"] = 1,
			should_flip = true,
			["ui.nav_mesh_id"] = "5",
			pos = v(327, 246),
			["tower.default_rally_pos"] = v(277, 190)
		},
		{
			["tower.holder_id"] = "29",
			template = "tower_holder_blocked_elemental_fire",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "29",
			pos = v(770, 303),
			["tower.default_rally_pos"] = v(818, 254)
		},
		{
			["tower.holder_id"] = "32",
			template = "tower_holder_blocked_elemental_fire",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "32",
			pos = v(1010, 348),
			["tower.default_rally_pos"] = v(1003, 280)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_blocked_elemental_fire",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(812, 386),
			["tower.default_rally_pos"] = v(908, 377)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(620, 158),
			["tower.default_rally_pos"] = v(524, 118)
		},
		{
			["tower.holder_id"] = "27",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "27",
			pos = v(620, 158),
			["tower.default_rally_pos"] = v(524, 118)
		},
		{
			["tower.holder_id"] = "47",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "47",
			pos = v(620, 158),
			["tower.default_rally_pos"] = v(524, 118)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(904, 206),
			["tower.default_rally_pos"] = v(896, 302)
		},
		{
			["tower.holder_id"] = "33",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "33",
			pos = v(904, 206),
			["tower.default_rally_pos"] = v(896, 302)
		},
		{
			["tower.holder_id"] = "53",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "53",
			pos = v(904, 206),
			["tower.default_rally_pos"] = v(896, 302)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(480, 229),
			["tower.default_rally_pos"] = v(435, 172)
		},
		{
			["tower.holder_id"] = "26",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "26",
			pos = v(480, 229),
			["tower.default_rally_pos"] = v(435, 172)
		},
		{
			["tower.holder_id"] = "46",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "46",
			pos = v(480, 229),
			["tower.default_rally_pos"] = v(435, 172)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(688, 237),
			["tower.default_rally_pos"] = v(761, 204)
		},
		{
			["tower.holder_id"] = "28",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "28",
			pos = v(688, 237),
			["tower.default_rally_pos"] = v(761, 204)
		},
		{
			["tower.holder_id"] = "48",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "48",
			pos = v(688, 237),
			["tower.default_rally_pos"] = v(761, 204)
		},
		{
			["tower.holder_id"] = "25",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "25",
			pos = v(327, 246),
			["tower.default_rally_pos"] = v(277, 190)
		},
		{
			["tower.holder_id"] = "45",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "45",
			pos = v(327, 246),
			["tower.default_rally_pos"] = v(277, 190)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(770, 303),
			["tower.default_rally_pos"] = v(818, 254)
		},
		{
			["tower.holder_id"] = "49",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "49",
			pos = v(770, 303),
			["tower.default_rally_pos"] = v(818, 254)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(227, 311),
			["tower.default_rally_pos"] = v(168, 257)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "24",
			pos = v(227, 311),
			["tower.default_rally_pos"] = v(168, 257)
		},
		{
			["tower.holder_id"] = "44",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "44",
			pos = v(227, 311),
			["tower.default_rally_pos"] = v(168, 257)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(1010, 348),
			["tower.default_rally_pos"] = v(1003, 280)
		},
		{
			["tower.holder_id"] = "52",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "52",
			pos = v(1010, 348),
			["tower.default_rally_pos"] = v(1003, 280)
		},
		{
			["tower.holder_id"] = "30",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "30",
			pos = v(812, 386),
			["tower.default_rally_pos"] = v(908, 377)
		},
		{
			["tower.holder_id"] = "50",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "50",
			pos = v(812, 386),
			["tower.default_rally_pos"] = v(908, 377)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(32, 390),
			["tower.default_rally_pos"] = v(58, 330)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "21",
			pos = v(32, 390),
			["tower.default_rally_pos"] = v(58, 330)
		},
		{
			["tower.holder_id"] = "41",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "41",
			pos = v(32, 390),
			["tower.default_rally_pos"] = v(58, 330)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(231, 394),
			["tower.default_rally_pos"] = v(132, 363)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "23",
			pos = v(231, 394),
			["tower.default_rally_pos"] = v(132, 363)
		},
		{
			["tower.holder_id"] = "43",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "43",
			pos = v(231, 394),
			["tower.default_rally_pos"] = v(132, 363)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(977, 455),
			["tower.default_rally_pos"] = v(908, 419)
		},
		{
			["tower.holder_id"] = "31",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "31",
			pos = v(977, 455),
			["tower.default_rally_pos"] = v(908, 419)
		},
		{
			["tower.holder_id"] = "51",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "51",
			pos = v(977, 455),
			["tower.default_rally_pos"] = v(908, 419)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(73, 469),
			["tower.default_rally_pos"] = v(154, 439)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "22",
			pos = v(73, 469),
			["tower.default_rally_pos"] = v(154, 439)
		},
		{
			["tower.holder_id"] = "42",
			template = "tower_holder_sea_of_trees_12",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "42",
			pos = v(73, 469),
			["tower.default_rally_pos"] = v(154, 439)
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {
		nav_mesh = {
			[21] = {23, 22, nil, 24},
			[22] = {23, nil, nil, 21},
			[23] = {nil, 22, 21, 24},
			[24] = {25, 23, 21},
			[25] = {26, nil, 24},
			[26] = {27, nil, 25},
			[27] = {28, nil, 26},
			[28] = {33, 29, 26, 27},
			[29] = {32, 30, 28, 33},
			[30] = {31, nil, nil, 29},
			[31] = {
				[3] = 30,
				[4] = 32
			},
			[32] = {nil, 31, 30, 33},
			[33] = {nil, 32, 28}
		}
	}, {
		locked_towers = {},
		nav_mesh = {
			[41] = {43, 42, nil, 44},
			[42] = {43, nil, nil, 41},
			[43] = {
				[3] = 42,
				[4] = 44
			},
			[44] = {45, 43, 41},
			[45] = {46, nil, 44},
			[46] = {47, nil, 45},
			[47] = {48, nil, 46},
			[48] = {53, 49, 46, 47},
			[49] = {52, 50, 48, 53},
			[50] = {51, nil, 49, 53},
			[51] = {
				[3] = 50,
				[4] = 52
			},
			[52] = {nil, 51, 50, 53},
			[53] = {52, 49, 48}
		}
	}},
	nav_mesh = {
		{4, 2},
		{3, nil, nil, 1},
		{
			[3] = 2,
			[4] = 4
		},
		{5, 3, 1, 5},
		{7, 4, 3, 6},
		{7, nil, 5, 7},
		{8, 8, 5},
		{13, 9, 6, 7},
		{12, 10, 8, 13},
		{11, nil, nil, 9},
		{
			[3] = 10,
			[4] = 12
		},
		{nil, 11, 10, 13},
		{nil, 12, 8}
	},
	required_exoskeletons = {
		"dragon_redboy_stun_vfx_01Def",
		"dragon_redboy_stun_vfx_02Def",
		"animations_tower_killDef",
		"dragon_redboy_ADef",
		"dragon_redboy_BDef",
		"dragon_redboy_CDef",
		"dragon_redboy_bubblesDef",
		"dragon_redboy_splashDef",
		"dragon_redboy_transformDef",
		"teen_redboy_ADef",
		"teen_redboy_BDef",
		"teen_redboy_decalDef",
		"teen_redboy_uiexploDef",
		"teen_redboy_skyrockDef",
		"teen_redboy_decal_fireabsorbDef",
		"teen_redboy_smokeDef",
		"teen_redboy_hitDef",
		"dragon_redboy_screenDef",
		"stage_32_lava_waterfall_1Def",
		"stage_32_lava_waterfall_2Def",
		"stage_32_lava_waterfall_3Def",
		"stage_32_lava_bubbleDef",
		"stage_32_rockDef",
		"stage_32_lava_splashDef",
		"stage_32_lava_buffDef",
		"stage_32_lava_shadow_dragonDef",
		"dragon_cracks_geyserDef",
		"dragon_cracks_floorDef",
		"dragon_rock_stunDef",
		"stage_31_sign_decal_lDef",
		"stage_31_sign_decal_rDef",
		"stage_32_fireball_lDef",
		"stage_32_fireball_rDef",
		"fireholder_cuernosDef",
		"fireholder_dragonDef",
		"fireholder_dragon_executionDef",
		"fireholder_dragon_rootDef",
		"fireholder_gradienteDef",
		"fireholder_habilidad_1Def",
		"fireholder_jarraDef",
		"fireholder_jarrahojasDef",
		"fireholder_rayoDef",
		"fireholder_rayo_explosionDef",
		"fireholder_dragon_executionDef",
		"stage31_wood_holder_animations_parcheDef",
		"stage_32_lava_splash_bigDef",
		"ash_spiritDef"
	},
	required_sounds = {"music_stage132", "enemies_terrain_wukong_1", "stage_32", "terrain_wukong_common", "tower_royal_archers", "tower_ray"},
	required_textures = {"go_stage132_bg", "go_stage132", "go_enemies_terrain_8_1_a", "go_enemies_terrain_8_1_b", "go_wukong_elemental_holders"}
}
