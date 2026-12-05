return {
	required_templates = {"kr1.generations.kr6.templates.level_015_templates", "kr1.template_groups.controller_swamp"},
	locked_hero = false,
	level_terrain_type = 5,
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_3_1,
	max_upgrade_level = 7,
	custom_spawn_pos = {{
		pos = v(930, 476)
	}, {
		pos = v(993, 323)
	}, {
		pos = v(796, 476)
	}, {
		pos = v(796, 323)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(650, 425)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain3Ambience"}
		},
		{
			template = "controller_stage_215_accusation_cinematic",
			["editor.game_mode"] = 1
		},
		{
			template = "controller_stage_215_bubble_decorations",
			pos = v(0, 0)
		},
		{
			template = "controller_stage_215_easter_egg_simpsons",
			pos = v(0, 0)
		},
		{
			template = "controller_swamp_bubbles",
			pos = v(0, 0)
		},
		{
			swamp_id = 2,
			template = "controller_swamp_bubbles_spawner",
			pos = v(155, 185)
		},
		{
			swamp_id = 1,
			template = "controller_swamp_bubbles_spawner",
			pos = v(308, 579)
		},
		{
			swamp_id = 2,
			template = "controller_swamp_spawn_points",
			center_spawn = v(180, 193),
			["graveyard.spawn_pos"] = {
				v(150, 214),
				v(120, 210),
				v(104, 187),
				v(127, 171),
				v(156, 183),
				v(149, 152),
				v(205, 160),
				v(191, 181),
				v(218, 176),
				v(171, 200),
				v(172, 164)
			},
			pos = v(0, 0)
		},
		{
			swamp_id = 1,
			template = "controller_swamp_spawn_points",
			center_spawn = v(336, 572),
			["graveyard.spawn_pos"] = {
				v(314, 556),
				v(303, 540),
				v(280, 552),
				v(283, 575),
				v(299, 600),
				v(329, 597),
				v(329, 585),
				v(353, 602),
				v(367, 585),
				v(283, 534),
				v(343, 580)
			},
			pos = v(0, 0)
		},
		{
			template = "controller_swamps",
			pos = v(0, 0)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage215_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(993, 323)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(930, 476)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(1010, 268)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(974, 376)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(952, 417)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(905, 532)
		},
		{
			template = "decal_easter_egg_stage_215_the_ring",
			pos = v(408, 123)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(-24, 161)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(81, 164)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(136, 177)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(90, 190)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(94, 190)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(36, 209)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(140, 212)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(111, 214)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(79, 220)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(90, 251)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(63, 266)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(79, 291)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(208, 536)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(244, 543)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(223, 559)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(308, 561)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(268, 565)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(281, 581)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(296, 598)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(352, 598)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(325, 600)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(312, 621)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(357, 622)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(338, 632)
		},
		{
			template = "decal_stage_215_ambient_bubbles",
			pos = v(358, 642)
		},
		{
			template = "decal_stage_215_cabin_smoke",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_215_cauldron",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_215_flags",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_215_lord_blackburn_corrupt_level_1_idle",
			["editor.game_mode"] = 1,
			pos = v(850, 324)
		},
		{
			template = "decal_stage_215_lord_blackburn_corrupt_level_1_idle",
			["editor.game_mode"] = 8,
			pos = v(850, 324)
		},
		{
			template = "decal_stage_215_lord_blackburn_corrupt_level_3_idle",
			["editor.game_mode"] = 3,
			pos = v(850, 324)
		},
		{
			template = "decal_stage_215_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_215_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_215_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_215_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_215_water_ripples",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_215_witch",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			["editor.r"] = -1.553343,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(497, 149)
		},
		{
			["editor.r"] = 3.159046,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-34, 411)
		},
		{
			["editor.r"] = 3.166027,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-34, 457)
		},
		{
			["editor.r"] = 1.797689,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(538, 675.5)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_archer_2",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "14",
			pos = v(799, 236),
			["tower.default_rally_pos"] = v(723, 297)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_archer_2",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "13",
			pos = v(706, 535),
			["tower.default_rally_pos"] = v(624, 507)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(625, 173),
			["tower.default_rally_pos"] = v(560, 254)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(390, 187),
			["tower.default_rally_pos"] = v(403, 274.5)
		},
		{
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "14",
			pos = v(799, 236),
			["tower.default_rally_pos"] = v(723, 297)
		},
		{
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "14",
			pos = v(799, 236),
			["tower.default_rally_pos"] = v(723, 297)
		},
		{
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "14",
			pos = v(799, 236),
			["tower.default_rally_pos"] = v(723, 297)
		},
		{
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "14",
			pos = v(799, 236),
			["tower.default_rally_pos"] = v(723, 297)
		},
		{
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "14",
			pos = v(799, 236),
			["tower.default_rally_pos"] = v(723, 297)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(254, 323),
			["tower.default_rally_pos"] = v(350, 333)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(624, 332),
			["tower.default_rally_pos"] = v(659, 265)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(474, 336),
			["tower.default_rally_pos"] = v(486, 253.5)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(681, 387),
			["tower.default_rally_pos"] = v(717, 474)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(532, 390),
			["tower.default_rally_pos"] = v(559, 465)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(215, 459),
			["tower.default_rally_pos"] = v(241, 392)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(344, 464),
			["tower.default_rally_pos"] = v(380, 403.5)
		},
		{
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(523, 528),
			["tower.default_rally_pos"] = v(476, 462)
		},
		{
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(706, 535),
			["tower.default_rally_pos"] = v(624, 507)
		},
		{
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "13",
			pos = v(706, 535),
			["tower.default_rally_pos"] = v(624, 507)
		},
		{
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "13",
			pos = v(706, 535),
			["tower.default_rally_pos"] = v(624, 507)
		},
		{
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "13",
			pos = v(706, 535),
			["tower.default_rally_pos"] = v(624, 507)
		},
		{
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "13",
			pos = v(706, 535),
			["tower.default_rally_pos"] = v(624, 507)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(460, 592),
			["tower.default_rally_pos"] = v(578, 629)
		}
	},
	ignore_walk_backwards_paths = {5, 6},
	invalid_path_ranges = {},
	level_mode_overrides = {
		{
			locked_towers = {}
		},
		{},
		{
			available_towers = {"tower_build_culverine", "tower_build_knights"},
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
			max_upgrade_level = 4
		}
	},
	nav_mesh = {
		[2] = {4, nil, nil, 1},
		[3] = {6, 2, 1},
		[4] = {5, 5, 2, 6},
		[5] = {8, nil, 4},
		[6] = {11, 4, 3},
		[7] = {10, 9, 6, 6},
		[8] = {13, nil, 5, 9},
		[9] = {10, 8, 7},
		[10] = {14, 12, 7, 11},
		[11] = {14, 10, 6},
		[12] = {nil, 13, 9, 14},
		[13] = {
			[3] = 8,
			[4] = 12
		},
		[14] = {nil, 12, 11}
	},
	required_exoskeletons = {
		"BB_decalDef",
		"BB_explosionDef",
		"BB_hit_01Def",
		"BB_hit_02Def",
		"BB_rayDef",
		"BB_V1Def",
		"BB_V2Def",
		"BB_V3Def",
		"flags_stg215Def",
		"smoke_stg215Def",
		"witch_stg215Def",
		"witch_stg215_witchstartDef",
		"blackburnDef",
		"BB_LoseDef",
		"water_ripples_stg215Def",
		"mist_stg215Def",
		"bubbles_stg215Def"
	},
	required_sounds = {"music_stage215", "enemies_T3", "stage_215", "terrain_3_common", "terrain_3_common_kr6"},
	required_textures = {"go_stage215_bg", "go_stage215", "go_enemies_T3"},
	unlock_towers = {"tower_crossbows"}
}
