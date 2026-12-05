return {
	required_templates = {"kr1.generations.kr5.templates.level_034_templates", "kr1.template_groups.decal_achievement_saitam"},
	locked_hero = false,
	level_terrain_style = "tower_holder_sea_of_trees_15",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(89, 626)
	}, {
		pos = v(-17, 293)
	}},
	custom_start_pos = {
		zoom = 1.2,
		pos = v(373, 202)
	},
	entities_list = {
		{
			template = "controller_boss_princess_iron_fan_waves",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "controller_stage_34_fuentes",
			pos = v(512, 382)
		},
		{
			template = "controller_stage_34_ponds_spawner"
		},
		{
			template = "decal_achievement_saitam_stage34",
			pos = v(892, 77)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage34_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-35, 303)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 2,
			["editor.alpha"] = 10,
			pos = v(22, 466)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 3,
			["editor.alpha"] = 10,
			pos = v(79, 627)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-62, 235),
			target_only_paths = {1, 9}
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-14, 361),
			target_only_paths = {1, 9}
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(1, 401),
			target_only_paths = {10}
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(41, 522),
			target_only_paths = {10}
		},
		{
			["editor.flip"] = -1,
			template = "decal_defense_flag",
			pos = v(65, 568),
			target_only_paths = {2, 11, 12}
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(96, 683),
			target_only_paths = {2, 11, 12}
		},
		{
			template = "decal_stage_34_easter_egg_mono",
			pos = v(618, 98)
		},
		{
			template = "decal_stage_34_fuente_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_34_fuente_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_34_fuente_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_34_fuente_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_34_fuente_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_34_fuente_6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_34_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_34_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_34_mask_cascadas_1",
			pos = v(129, 106)
		},
		{
			template = "decal_stage_34_mask_cascadas_2",
			pos = v(1044, 56)
		},
		{
			template = "decal_stage_34_mask_cascadas_3",
			pos = v(1048, 366)
		},
		{
			template = "decal_stage_34_mask_cascadas_6",
			pos = v(546, 737)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(494, 95)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(1115, 171)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(1115, 204)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(1116, 238)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(886, 612)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(886, 649)
		},
		{
			["editor.r"] = -4.712389,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(658, 681)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(886, 682)
		},
		{
			template = "ps_stage_34_petalos_1",
			pos = v(1300, 0)
		},
		{
			template = "ps_stage_34_petalos_2",
			pos = v(1300, 0)
		},
		{
			template = "stage_34_nubes",
			pos = v(512, 384)
		},
		{
			template = "stage_34_nubes_camino",
			pos = v(512, 384)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(356, 166),
			["tower.default_rally_pos"] = v(362, 246)
		},
		{
			["tower.holder_id"] = "31",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "31",
			pos = v(826, 259),
			["tower.default_rally_pos"] = v(823, 181)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "23",
			pos = v(72, 311),
			["tower.default_rally_pos"] = v(90, 232)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "22",
			pos = v(282, 311),
			["tower.default_rally_pos"] = v(305, 249)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "24",
			pos = v(157, 454),
			["tower.default_rally_pos"] = v(177, 385)
		},
		{
			["tower.holder_id"] = "26",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "26",
			pos = v(357, 454),
			["tower.default_rally_pos"] = v(337, 395)
		},
		{
			["tower.holder_id"] = "29",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "29",
			pos = v(690, 545),
			["tower.default_rally_pos"] = v(598, 580)
		},
		{
			["tower.holder_id"] = "30",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "30",
			pos = v(880, 546),
			["tower.default_rally_pos"] = v(790, 569)
		},
		{
			["tower.holder_id"] = "28",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "28",
			pos = v(512, 593),
			["tower.default_rally_pos"] = v(515, 527)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(357, 596),
			["tower.default_rally_pos"] = v(381, 532)
		},
		{
			["tower.holder_id"] = "27",
			template = "tower_holder_blocked_elemental_earth",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "27",
			pos = v(357, 596),
			["tower.default_rally_pos"] = v(381, 532)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_elemental_earth",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(826, 259),
			["tower.default_rally_pos"] = v(823, 181)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "21",
			pos = v(356, 166),
			["tower.default_rally_pos"] = v(362, 246)
		},
		{
			["tower.holder_id"] = "41",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "41",
			pos = v(356, 166),
			["tower.default_rally_pos"] = v(362, 246)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(938, 225),
			["tower.default_rally_pos"] = v(933, 159)
		},
		{
			["tower.holder_id"] = "32",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "32",
			pos = v(938, 225),
			["tower.default_rally_pos"] = v(933, 159)
		},
		{
			["tower.holder_id"] = "52",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "52",
			pos = v(938, 225),
			["tower.default_rally_pos"] = v(933, 159)
		},
		{
			["tower.holder_id"] = "51",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "51",
			pos = v(826, 259),
			["tower.default_rally_pos"] = v(823, 181)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(109, 523),
			["tower.default_rally_pos"] = v(174, 589)
		},
		{
			["tower.holder_id"] = "25",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "25",
			pos = v(109, 523),
			["tower.default_rally_pos"] = v(174, 589)
		},
		{
			["tower.holder_id"] = "45",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "45",
			pos = v(109, 523),
			["tower.default_rally_pos"] = v(174, 589)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(880, 546),
			["tower.default_rally_pos"] = v(790, 569)
		},
		{
			["tower.holder_id"] = "50",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "50",
			pos = v(880, 546),
			["tower.default_rally_pos"] = v(790, 569)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(512, 593),
			["tower.default_rally_pos"] = v(515, 527)
		},
		{
			["tower.holder_id"] = "48",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "48",
			pos = v(512, 593),
			["tower.default_rally_pos"] = v(515, 527)
		},
		{
			["tower.holder_id"] = "47",
			template = "tower_holder_sea_of_trees_14",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "47",
			pos = v(357, 596),
			["tower.default_rally_pos"] = v(381, 532)
		},
		{
			["tower.holder_id"] = "43",
			template = "tower_holder_sea_of_trees_15",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "43",
			pos = v(72, 309),
			["tower.default_rally_pos"] = v(90, 232)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_sea_of_trees_15",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(72, 311),
			["tower.default_rally_pos"] = v(90, 232)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_sea_of_trees_15",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(282, 311),
			["tower.default_rally_pos"] = v(305, 249)
		},
		{
			["tower.holder_id"] = "42",
			template = "tower_holder_sea_of_trees_15",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "42",
			pos = v(282, 311),
			["tower.default_rally_pos"] = v(305, 249)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_sea_of_trees_15",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(157, 454),
			["tower.default_rally_pos"] = v(177, 385)
		},
		{
			["tower.holder_id"] = "44",
			template = "tower_holder_sea_of_trees_15",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "44",
			pos = v(157, 454),
			["tower.default_rally_pos"] = v(177, 385)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_sea_of_trees_15",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(357, 454),
			["tower.default_rally_pos"] = v(337, 395)
		},
		{
			["tower.holder_id"] = "46",
			template = "tower_holder_sea_of_trees_15",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "46",
			pos = v(357, 454),
			["tower.default_rally_pos"] = v(337, 395)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_sea_of_trees_15",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(690, 545),
			["tower.default_rally_pos"] = v(598, 580)
		},
		{
			["tower.holder_id"] = "49",
			template = "tower_holder_sea_of_trees_15",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "49",
			pos = v(690, 545),
			["tower.default_rally_pos"] = v(598, 580)
		},
		{
			["tunnel.name"] = "4",
			["tunnel.place_pi"] = 9,
			template = "tunnel_KR5_stage_34_ponds",
			["tunnel.pick_pi"] = 6,
			pos = v(694, 238)
		},
		{
			["tunnel.name"] = "5",
			["tunnel.place_pi"] = 10,
			template = "tunnel_KR5_stage_34_ponds",
			["tunnel.pick_pi"] = 7,
			pos = v(694, 238)
		},
		{
			["tunnel.name"] = "6",
			["tunnel.place_pi"] = 12,
			template = "tunnel_KR5_stage_34_ponds",
			["tunnel.pick_pi"] = 8,
			pos = v(694, 238)
		},
		{
			["tunnel.name"] = "1",
			["tunnel.place_pi"] = 9,
			template = "tunnel_KR5_stage_34_ponds",
			["tunnel.pick_pi"] = 3,
			pos = v(738, 356)
		},
		{
			["tunnel.name"] = "2",
			["tunnel.place_pi"] = 10,
			template = "tunnel_KR5_stage_34_ponds",
			["tunnel.pick_pi"] = 4,
			pos = v(738, 356)
		},
		{
			["tunnel.name"] = "3",
			["tunnel.place_pi"] = 11,
			template = "tunnel_KR5_stage_34_ponds",
			["tunnel.pick_pi"] = 5,
			pos = v(738, 356)
		}
	},
	ignore_walk_backwards_paths = {11},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {
		nav_mesh = {
			[21] = {31, 22},
			[22] = {32, 26, 23, 21},
			[23] = {22, 24, nil, 21},
			[24] = {26, 25, nil, 23},
			[25] = {27, nil, nil, 24},
			[26] = {31, 27, 24, 22},
			[27] = {28, nil, 25, 26},
			[28] = {29, nil, 27, 31},
			[29] = {30, nil, 28, 31},
			[30] = {
				[3] = 29,
				[4] = 31
			},
			[31] = {32, 30, 26},
			[32] = {nil, 30, 31}
		}
	}, {
		available_towers = {"tower_build_hermit_toad", "tower_build_sparking_geode"},
		locked_towers = {
			"tower_build_arborean_emissary",
			"tower_build_ballista",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_demon_pit",
			"tower_build_elven_stargazers",
			"tower_build_rocket_gunners",
			"tower_build_arcane_wizard",
			"tower_build_barrel",
			"tower_build_royal_archers",
			"tower_build_ghost",
			"tower_build_ray",
			"tower_build_necromancer",
			"tower_build_sand"
		},
		nav_mesh = {
			[41] = {52, 42, 43},
			[42] = {52, 46, 43, 41},
			[43] = {42, 44, nil, 41},
			[44] = {46, 45, nil, 43},
			[45] = {46, 47, nil, 44},
			[46] = {51, 47, 44, 42},
			[47] = {48, nil, 45, 46},
			[48] = {49, nil, 47, 51},
			[49] = {50, nil, 48, 51},
			[50] = {
				[3] = 48,
				[4] = 51
			},
			[51] = {52, 50, 46},
			[52] = {nil, 50, 51}
		}
	}},
	nav_mesh = {
		{12, 2, 3},
		{12, 6, 3, 1},
		{2, 4, nil, 1},
		{6, 5, nil, 3},
		{6, 7, nil, 4},
		{11, 7, 4, 2},
		{8, nil, 5, 6},
		{9, nil, 7, 11},
		{10, nil, 8, 11},
		{
			[3] = 9,
			[4] = 11
		},
		{12, 10, 6},
		{nil, 10, 11}
	},
	required_exoskeletons = {
		"stage_34_fuente_1Def",
		"stage_34_fuente_2Def",
		"stage_34_fuente_3Def",
		"stage_34_fuente_4Def",
		"stage_34_fuente_5Def",
		"stage_34_fuente_6Def",
		"dirtholder_cuernosDef",
		"dirtholder_dragonDef",
		"dirtholder_gradienteDef",
		"dirtholder_habilidad_1Def",
		"dirtholder_jarraDef",
		"dirtholder_jarrahojasDef",
		"dirtholder_parcheDef",
		"dirtholder_rayo_explosionDef",
		"dirtholder_rayoDef",
		"boss_princessDef",
		"boss_princess_cloneDef",
		"boss_princess_vfxDef",
		"stage_4_nubesDef",
		"stage_4_nubescaminoDef"
	},
	required_sounds = {"music_stage134", "enemies_terrain_wukong_2", "stage_34", "terrain_wukong_common"},
	required_textures = {"go_stage120", "go_stage134_bg", "go_stage134", "go_enemies_terrain_8_2_a", "go_enemies_terrain_8_2_b", "go_enemies_terrain_8_4", "go_wukong_elemental_holders", "go_stage130"}
}
