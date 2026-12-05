return {
	required_templates = {"kr1.generations.kr6.templates.level_007_templates"},
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_1_1,
	nav_mesh = {
		[1] = {
			[1] = 4,
			[2] = 2,
			[4] = 3
		},
		[2] = {
			[1] = 4,
			[4] = 1
		},
		[3] = {
			[1] = 5,
			[2] = 4,
			[3] = 1
		},
		[4] = {
			[1] = 5,
			[2] = 2,
			[3] = 1,
			[4] = 3
		},
		[5] = {
			[1] = 9,
			[2] = 6,
			[3] = 4,
			[4] = 7
		},
		[6] = {
			[1] = 10,
			[3] = 4,
			[4] = 5
		},
		[7] = {
			[1] = 8,
			[2] = 5,
			[3] = 3
		},
		[8] = {
			[1] = 9,
			[2] = 9,
			[3] = 7
		},
		[9] = {
			[1] = 11,
			[2] = 10,
			[3] = 5,
			[4] = 8
		},
		[10] = {
			[1] = 12,
			[3] = 6,
			[4] = 9
		},
		[11] = {
			[2] = 12,
			[3] = 9
		},
		[12] = {
			[4] = 11,
			[3] = 10
		}
	},
	ignore_walk_backwards_paths = {
		[1] = 7
	},
	invalid_path_ranges = {},
	entities_list = {
		[1] = {
			sounds = {
				[1] = "Terrain1AmbienceSoundBirds",
				[2] = "Terrain1AmbienceSoundWind",
				[3] = "Terrain1AmbienceSoundCicadas"
			},
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true
		},
		[2] = {
			pos = v(823, 226),
			template = "controller_stage_207_barn"
		},
		[3] = {
			template = "controller_stage_207_bushes"
		},
		[4] = {
			pos = v(823, 226),
			template = "controller_stage_207_horse"
		},
		[5] = {
			pos = v(823, 226),
			template = "controller_stage_207_horse"
		},
		[6] = {
			pos = v(823, 226),
			template = "controller_stage_207_horse"
		},
		[7] = {
			["render.sprites[1].name"] = "Stage207_0001",
			pos = v(512, 384),
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		[8] = {
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1124, 310),
			["editor.flip"] = 1,
			["editor.orientation"] = 4,
			template = "decal_defend_point"
		},
		[9] = {
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1124, 476),
			["editor.flip"] = 1,
			["editor.orientation"] = 9,
			template = "decal_defend_point"
		},
		[10] = {
			pos = v(1124, 248),
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag"
		},
		[11] = {
			pos = v(1124, 369),
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag"
		},
		[12] = {
			pos = v(1124, 409),
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag"
		},
		[13] = {
			pos = v(1124, 536),
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag"
		},
		[14] = {
			pos = v(512, 384),
			template = "decal_stage_207_barn"
		},
		[15] = {
			pos = v(891, 579),
			template = "decal_stage_207_bonfire"
		},
		[16] = {
			pos = v(415, 142),
			template = "decal_stage_207_bush"
		},
		[17] = {
			pos = v(544, 297),
			template = "decal_stage_207_bush"
		},
		[18] = {
			pos = v(201, 388),
			template = "decal_stage_207_bush"
		},
		[19] = {
			pos = v(709, 480),
			template = "decal_stage_207_bush"
		},
		[20] = {
			pos = v(512, 384),
			template = "decal_stage_207_horse_1"
		},
		[21] = {
			pos = v(512, 384),
			template = "decal_stage_207_horse_2"
		},
		[22] = {
			pos = v(512, 384),
			template = "decal_stage_207_horse_3"
		},
		[23] = {
			pos = v(512, 650),
			template = "decal_stage_207_mask_1"
		},
		[24] = {
			pos = v(512, 384),
			template = "decal_stage_207_mask_2"
		},
		[25] = {
			pos = v(512, 384),
			template = "decal_stage_207_mask_3"
		},
		[26] = {
			pos = v(512, 384),
			template = "decal_stage_207_mask_4"
		},
		[27] = {
			pos = v(512, 384),
			template = "decal_stage_207_shield_eastereggs"
		},
		[28] = {
			pos = v(512, 384),
			template = "decal_stage_207_tent"
		},
		[29] = {
			["editor.r"] = 4.712389,
			["editor.path_id"] = 4,
			["editor.len"] = 130,
			pos = v(742, 57),
			template = "editor_wave_flag"
		},
		[30] = {
			["editor.r"] = -3.141593,
			["editor.path_id"] = 1,
			["editor.len"] = 130,
			pos = v(-33, 354),
			template = "editor_wave_flag"
		},
		[31] = {
			["editor.r"] = 1.570796,
			["editor.path_id"] = 3,
			["editor.len"] = 130,
			pos = v(172, 660),
			template = "editor_wave_flag"
		},
		[32] = {
			["editor.r"] = 1.570796,
			["editor.path_id"] = 2,
			["editor.len"] = 130,
			pos = v(221, 660),
			template = "editor_wave_flag"
		},
		[33] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(633, 253),
			pos = v(648, 157),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8",
			template = "tower_holder_terrain_1_1"
		},
		[34] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(377, 248),
			pos = v(327, 164),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7",
			template = "tower_holder_terrain_1_1"
		},
		[35] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(166, 313),
			pos = v(87, 253),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3",
			template = "tower_holder_terrain_1_1"
		},
		[36] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(835, 288),
			pos = v(746, 335),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9",
			template = "tower_holder_terrain_1_1"
		},
		[37] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(258, 271),
			pos = v(279, 342),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5",
			template = "tower_holder_terrain_1_1"
		},
		[38] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(952, 315),
			pos = v(964, 379),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11",
			template = "tower_holder_terrain_1_1"
		},
		[39] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(53, 336),
			pos = v(37, 410),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1",
			template = "tower_holder_terrain_1_1"
		},
		[40] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(204, 497),
			pos = v(134, 424),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4",
			template = "tower_holder_terrain_1_1"
		},
		[41] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(828, 423),
			pos = v(793, 484),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10",
			template = "tower_holder_terrain_1_1"
		},
		[42] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(266, 443),
			pos = v(311, 509),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6",
			template = "tower_holder_terrain_1_1"
		},
		[43] = {
			["editor.game_mode"] = 0,
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["tower.default_rally_pos"] = v(191, 581),
			pos = v(81, 532),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2",
			template = "tower_holder_terrain_1_1"
		},
		[44] = {
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			["tower.default_rally_pos"] = v(936, 466),
			["tower.holder_id"] = "12",
			pos = v(1004, 579),
			template = "tower_stage_207_barn"
		},
		[45] = {
			["tunnel.place_pi"] = 5,
			pos = v(377, 428),
			untargetable_distance = 3,
			["tunnel.pick_pi"] = 2,
			["tunnel.name"] = "1",
			template = "tunnel_KR5"
		},
		[46] = {
			["tunnel.place_pi"] = 6,
			pos = v(377, 428),
			["tunnel.pick_pi"] = 3,
			["tunnel.name"] = "2",
			template = "tunnel_KR5"
		}
	},
	max_upgrade_level = 7,
	custom_spawn_pos = {
		[1] = {
			pos = v(1124, 310)
		},
		[2] = {
			pos = v(1124, 476)
		},
		[3] = {
			pos = v(828, 416)
		},
		[4] = {
			pos = v(868, 302)
		}
	},
	custom_start_pos = {
		pos = v(660, 350),
		zoom = 1.3
	},
	required_textures = {
		[1] = "go_stage207_bg",
		[2] = "go_stage207",
		[3] = "go_enemies_T1"
	},
	required_exoskeletons = {
		[1] = "stage_207_ambush_bushDef",
		[2] = "stage_207_ambush_out_fxDef",
		[3] = "stage_207_speech_bubbleDef",
		[4] = "stage_207_stable_frontDef",
		[5] = "stage_207_stable_horse1Def",
		[6] = "stage_207_stable_horse2Def",
		[7] = "stage_207_stable_horse3Def"
	},
	required_sounds = {
		[1] = "music_stage207",
		[2] = "enemies_T1",
		[3] = "stage_207",
		[4] = "terrain_1_common",
		[5] = "terrain_1_common_kr6"
	},
	level_mode_overrides = {
		[1] = {
			locked_towers = {}
		},
		[2] = {
			locked_towers = {}
		},
		[3] = {
			comment = "IRON MODE",
			available_towers = {
				[1] = "tower_build_ranger",
				[2] = "tower_build_catapult"
			}
		},
		[7] = {
			comment = "BLITZ MODE"
		},
		[8] = {
			comment = "KR1 MODE",
			max_upgrade_level = 2
		},
		[5] = {
			comment = "SPELL RUSH MODE"
		},
		[6] = {
			comment = "HERO PARTY MODE"
		}
	},
	locked_hero = false,
	unlock_towers = {"tower_sentry"}
}
