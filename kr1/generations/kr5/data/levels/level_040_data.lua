return {
	required_templates = {"kr1.generations.kr5.templates.level_040_templates"},
	custom_spawn_pos = {{
		pos = v(-50, 534)
	}, {
		pos = v(-50, 203)
	}},
	custom_start_pos = {
		pos = v(512, 384),
		zoom = 1
	},
	entities_list = {
		{
			["editor.game_mode"] = 1,
			pos = v(150, 350),
			template = "controller_stage_40_ballista"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(253, 404),
			template = "controller_stage_40_boss_shadow_waves"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(940, 341),
			template = "controller_stage_40_moving_island"
		},
		{
			pos = v(512, 384),
			["render.sprites[1].name"] = "stage_40_background",
			["render.sprites[1].scale"] = v(20, 20),
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		{
			pos = v(463, 170),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			pos = v(549, 188),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			pos = v(602, 204),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			pos = v(377, 216),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			pos = v(314, 268),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			pos = v(575, 493),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			pos = v(505, 504),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			pos = v(458, 518),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			pos = v(404, 535),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			pos = v(338, 541),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			pos = v(477, 567),
			template = "decal_boss_40_waves_stun_decoy_position"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(-55, 207),
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(-51, 531),
			template = "decal_defend_point"
		},
		{
			["editor.flip"] = -1,
			["editor.tag"] = 0,
			pos = v(-50, 149),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(-50, 272),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(-51, 467),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(-51, 594),
			template = "decal_defense_flag"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_40_boss_fires_steps"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_40_bottom_mask"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_40_holders_mask"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(512, 384),
			template = "decal_stage_40_open_middle_mask_iron"
		},
		{
			pos = v(330, 384),
			template = "decal_stage_40_path_rock_1"
		},
		{
			pos = v(130, 384),
			template = "decal_stage_40_path_rock_2"
		},
		{
			pos = v(-70, 384),
			template = "decal_stage_40_path_rock_final"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_40_storm_decos"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_40_top_mask"
		},
		{
			["editor.len"] = 145,
			["editor.path_id"] = 4,
			["editor.r"] = -7.539822,
			pos = v(768, 93),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 145,
			["editor.path_id"] = 1,
			["editor.r"] = -7.539822,
			pos = v(737, 118),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 145,
			["editor.path_id"] = 7,
			["editor.r"] = -6.283185,
			pos = v(1093, 291),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 145,
			["editor.path_id"] = 6,
			["editor.r"] = -6.283185,
			pos = v(1127, 311),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 145,
			["editor.path_id"] = 9,
			["editor.r"] = -6.283185,
			pos = v(1093, 331),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 145,
			["editor.path_id"] = 8,
			["editor.r"] = -6.283185,
			pos = v(1127, 352),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 145,
			["editor.path_id"] = 5,
			["editor.r"] = -6.283185,
			pos = v(1126, 534),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 145,
			["editor.path_id"] = 3,
			["editor.r"] = -6.283185,
			pos = v(1094, 554),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 149,
			["editor.path_id"] = 2,
			["editor.r"] = -5.061455,
			pos = v(537, 675),
			template = "editor_wave_flag"
		},
		{
			["nav_rally.center"] = v(-52, 196),
			["nav_rally.pos"] = v(-52, 196),
			pos = v(-52, 196),
			template = "soldier_dragon_warden_warrior"
		},
		{
			["nav_rally.center"] = v(-80, 227),
			["nav_rally.pos"] = v(-80, 227),
			pos = v(-80, 227),
			template = "soldier_dragon_warden_warrior"
		},
		{
			["nav_rally.center"] = v(-23, 227),
			["nav_rally.pos"] = v(-23, 227),
			pos = v(-23, 227),
			template = "soldier_dragon_warden_warrior"
		},
		{
			["nav_rally.center"] = v(-53, 513),
			["nav_rally.pos"] = v(-53, 513),
			pos = v(-53, 513),
			template = "soldier_dragon_warden_warrior"
		},
		{
			["nav_rally.center"] = v(-30, 535),
			["nav_rally.pos"] = v(-30, 535),
			pos = v(-30, 535),
			template = "soldier_dragon_warden_warrior"
		},
		{
			["nav_rally.center"] = v(-78, 540),
			["nav_rally.pos"] = v(-78, 540),
			pos = v(-78, 540),
			template = "soldier_dragon_warden_warrior"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(273, 169),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(275, 258),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(273, 169),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(275, 258),
			["tower.holder_id"] = "21",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "21"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(273, 169),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(275, 258),
			["tower.holder_id"] = "41",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "41"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(801, 187),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(692, 202),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(801, 187),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(692, 202),
			["tower.holder_id"] = "28",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "28"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(801, 187),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(692, 202),
			["tower.holder_id"] = "48",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "48"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(492, 223),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(496, 166),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(492, 223),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(496, 166),
			["tower.holder_id"] = "30",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "30"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(492, 223),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(496, 166),
			["tower.holder_id"] = "50",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "50"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(746, 252),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(658, 221),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(746, 252),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(692, 318),
			["tower.holder_id"] = "49",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "49"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(109, 260),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(135, 205),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(109, 260),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(135, 205),
			["tower.holder_id"] = "22",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "22"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(109, 260),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(135, 205),
			["tower.holder_id"] = "42",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "42"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(578, 421),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(607, 490),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(578, 421),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(607, 490),
			["tower.holder_id"] = "32",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "32"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(578, 421),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(607, 490),
			["tower.holder_id"] = "52",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "52"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(868, 425),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(807, 496),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(868, 425),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(807, 496),
			["tower.holder_id"] = "27",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "27"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(868, 425),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(807, 496),
			["tower.holder_id"] = "47",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "47"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(365, 456),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(374, 371),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(365, 456),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(374, 371),
			["tower.holder_id"] = "51",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "51"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(724, 531),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(714, 465),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(724, 531),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(714, 465),
			["tower.holder_id"] = "26",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "26"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(724, 531),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(714, 465),
			["tower.holder_id"] = "46",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "46"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(602, 567),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(498, 544),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(602, 567),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(498, 544),
			["tower.holder_id"] = "25",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "25"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(602, 567),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(498, 544),
			["tower.holder_id"] = "45",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "45"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(64, 569),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(70, 507),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(62, 582),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(83, 519),
			["tower.holder_id"] = "23",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "23"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(62, 582),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(83, 519),
			["tower.holder_id"] = "43",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "43"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(177, 587),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(197, 534),
			["tower.holder_id"] = "24",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "24"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(170, 587),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(194, 534),
			["tower.holder_id"] = "44",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "44"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(177, 587),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(190, 516),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(280, 587),
			template = "tower_holder_sea_of_trees_20",
			["tower.default_rally_pos"] = v(321, 530),
			["tower.holder_id"] = "75",
			["tower.terrain_style"] = "tower_holder_sea_of_trees_20",
			["ui.nav_mesh_id"] = "75"
		}
	},
	ignore_walk_backwards_paths = {6, 7, 8, 9, 10},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		locked_powers = {},
		locked_towers = {},
		max_upgrade_level = 6
	}, {
		nav_mesh = {
			[21] = {32, 22},
			[22] = {
				[1] = 33,
				[2] = 23,
				[4] = 21
			},
			[23] = {
				[1] = 24,
				[2] = 24,
				[4] = 22
			},
			[24] = {
				[1] = 26,
				[3] = 23,
				[4] = 23
			},
			[25] = {},
			[26] = {
				[1] = 27,
				[3] = 24,
				[4] = 33
			},
			[27] = {
				[1] = 28,
				[3] = 26,
				[4] = 34
			},
			[28] = {
				[1] = 29,
				[3] = 27,
				[4] = 34
			},
			[30] = {
				[2] = 29,
				[3] = 29,
				[4] = 31
			},
			[32] = {34, 33, 21},
			[75] = {}
		}
	}, {
		available_towers = {"tower_build_sparking_geode", "tower_build_arcane_wizard"},
		locked_towers = {
			"tower_build_hermit_toad",
			"tower_build_ballista",
			"tower_build_elven_stargazers",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_demon_pit",
			"tower_build_rocket_gunners",
			"tower_build_barrel",
			"tower_build_royal_archers",
			"tower_build_ghost",
			"tower_build_ray",
			"tower_build_necromancer",
			"tower_build_sand",
			"tower_build_arborean_emissary"
		},
		nav_mesh = {
			[41] = {52, 42},
			[42] = {
				[1] = 53,
				[2] = 44,
				[4] = 41
			},
			[43] = {},
			[44] = {
				[1] = 47,
				[4] = 42
			},
			[45] = {},
			[46] = {},
			[47] = {
				[1] = 48,
				[3] = 44,
				[4] = 54
			},
			[48] = {
				[1] = 49,
				[3] = 47,
				[4] = 54
			},
			[49] = {
				[1] = 50,
				[3] = 48,
				[4] = 54
			},
			[50] = {
				[2] = 49,
				[3] = 49,
				[4] = 51
			},
			[51] = {
				[2] = 50,
				[3] = 54
			},
			[52] = {54, 53, 41},
			[75] = {}
		}
	}},
	level_terrain_style = "tower_holder_sea_of_trees_20",
	locked_hero = false,
	max_upgrade_level = 6,
	nav_mesh = {
		[1] = {10, 11, 2},
		[2] = {
			[1] = 11,
			[2] = 3,
			[4] = 1
		},
		[3] = {
			[1] = 4,
			[4] = 2
		},
		[4] = {
			[1] = 5,
			[3] = 3,
			[4] = 11
		},
		[5] = {6, 12, 4},
		[6] = {
			[1] = 7,
			[3] = 5,
			[4] = 9
		},
		[7] = {
			[2] = 6,
			[3] = 12,
			[4] = 9
		},
		[8] = {7, 9, 10},
		[9] = {7, 12, 10, 8},
		[10] = {9, 11, 1},
		[11] = {12, 4, 2, 10},
		[12] = {7, 5, 11, 9},
		[75] = {}
	},
	required_exoskeletons = {
		"Tank_crocs_animationsDef",
		"dragon_rock_stunDef",
		"stage_40_bossDef",
		"stage_40_splashDef",
		"mecanica_rocas_stage_40Def",
		"efecto_magia_dragonesDef",
		"stage_40_storm_01Def",
		"stage_40_storm_02Def",
		"stage_40_storm_04Def",
		"stage_40_storm_05Def",
		"roca_dragon_1Def",
		"roca_dragon_2Def",
		"roca_dragon_3Def",
		"roca_blockDef",
		"stage_40_eggDef",
		"roca_block_dragonDef",
		"animations_landmine_explotionDef",
		"roca_eggDef",
		"stage_40_fire_paso_1Def",
		"stage_40_fire_paso_2Def",
		"stage_40_fire_paso_3Def",
		"stage_40_fire_paso_4Def",
		"stage_40_fire_paso_5Def",
		"roca_block02Def",
		"roca_block_smallDef",
		"canon_balloonDef",
		"canon_vfxDef",
		"stage_40_canonDef",
		"fail_shotDef",
		"intro_fume_eggDef",
		"intro_particlesDef",
		"intro_wardenDef",
		"sparks_eggDef",
		"warden_eggDef"
	},
	required_sounds = {"enemies_terrain_dragons_1", "music_stage140", "stage_140", "kra_sfx_dragons_mechanic_stage5_mage_intro_fullSeq_v1.ogg"},
	required_textures = {"go_stage140", "go_stage140_bossfight", "go_enemies_terrain_9_1", "go_enemies_terrain_9_2", "go_enemies_terrain_9_3", "go_enemies_terrain_9_4", "go_enemies_terrain_9_5", "go_enemies_terrain_3"}
}
