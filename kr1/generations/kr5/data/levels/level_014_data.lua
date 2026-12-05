return {
	required_templates = {"kr1.template_groups.decal_terrain_3", "kr1.generations.kr5.templates.level_014_templates", "kr1.template_groups.terrain_3_spores"},
	locked_hero = false,
	level_terrain_style = "tower_holder_rotten",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(644, 92)
	}, {
		pos = v(1086, 333)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(600, 350)
	},
	entities_list = {
		{
			template = "aura_controller_stage_14_amalgam",
			pos = v(497, 520)
		},
		{
			template = "aura_stage_14_prevent_polymorph",
			pos = v(225, 742)
		},
		{
			template = "aura_stage_14_prevent_polymorph",
			pos = v(807, 743)
		},
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain3AmbienceSoundGutural"}
		},
		{
			template = "controller_stage_14_amalgam",
			pos = v(703, 388)
		},
		{
			template = "controller_terrain_3_floating_elements",
			pos = v(703, 388)
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 1,
			decal_ground = "decal_stage_14_glare_1",
			pos = v(332, 314),
			waves = {{4, 12, 25}, {5, 15, 25}, {11, 35, 25}, {14, 35, 25}, {15, 22, 25}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 2,
			decal_ground = "decal_stage_14_glare_1",
			pos = v(332, 314),
			waves = {{1, 15, 25}, {4, 15, 25}, {6, 30, 25}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 3,
			decal_ground = "decal_stage_14_glare_1",
			pos = v(332, 314),
			waves = {{1, 80, 15}, {1, 118, 20}, {1, 208, 25}, {1, 340, 25}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 1,
			decal_ground = "decal_stage_14_glare_2",
			eyes_t = {"decal_terrain_3_glare_eye_big_stage_14", "decal_terrain_3_glare_eye_small_1_stage_14", "decal_terrain_3_glare_eye_small_2_stage_14", "decal_terrain_3_glare_eye_small_3_stage_14"},
			pos = v(761, 420),
			waves = {{2, 10, 25}, {4, 5, 25}, {8, 22, 30}, {14, 15, 25}, {15, 40, 25}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 2,
			decal_ground = "decal_stage_14_glare_2",
			eyes_t = {"decal_terrain_3_glare_eye_big_stage_14", "decal_terrain_3_glare_eye_small_1_stage_14", "decal_terrain_3_glare_eye_small_2_stage_14", "decal_terrain_3_glare_eye_small_3_stage_14"},
			pos = v(761, 420),
			waves = {{3, 5, 25}, {4, 10, 25}, {6, 15, 25}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 3,
			decal_ground = "decal_stage_14_glare_2",
			eyes_t = {"decal_terrain_3_glare_eye_big_stage_14", "decal_terrain_3_glare_eye_small_1_stage_14", "decal_terrain_3_glare_eye_small_2_stage_14", "decal_terrain_3_glare_eye_small_3_stage_14"},
			pos = v(761, 420),
			waves = {{1, 45, 15}, {1, 85, 15}, {1, 208, 25}, {1, 270, 25}, {1, 318, 25}}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage14_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(644, 92)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1086, 333)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(578, 92)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(715, 92)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(1086, 264)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(1086, 391)
		},
		{
			template = "decal_stage_14_easter_egg_rickmorty",
			pos = v(980, 682)
		},
		{
			template = "decal_stage_14_hidden_path",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_14_mask_1",
			pos = v(102, 709)
		},
		{
			template = "decal_stage_14_mask_2",
			pos = v(1124, 545)
		},
		{
			template = "decal_stage_14_mask_3",
			pos = v(987, 651)
		},
		{
			template = "decal_stage_14_mask_4",
			pos = v(1011, 421)
		},
		{
			template = "decal_stage_14_mask_amalgam",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_14_tentacles",
			pos = v(512, 384)
		},
		{
			["editor.r"] = 3.420845,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(-68, 257)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(192, 696)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(238, 696)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 120,
			pos = v(786, 696)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 120,
			pos = v(832, 696)
		},
		{
			template = "ps_terrain_3_spores_1",
			pos = v(512, 0)
		},
		{
			template = "ps_terrain_3_spores_2",
			pos = v(512, 0)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(669, 272),
			["tower.default_rally_pos"] = v(599, 222)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(233, 337),
			["tower.default_rally_pos"] = v(196, 267)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(673, 430),
			["tower.default_rally_pos"] = v(636, 380)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(487, 173),
			["tower.default_rally_pos"] = v(527, 260)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(727, 194),
			["tower.default_rally_pos"] = v(628, 155)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(911, 271),
			["tower.default_rally_pos"] = v(850, 232)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(572, 326),
			["tower.default_rally_pos"] = v(473, 346)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(29, 327),
			["tower.default_rally_pos"] = v(127, 353)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(943, 333),
			["tower.default_rally_pos"] = v(870, 388)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(368, 369),
			["tower.default_rally_pos"] = v(464, 396)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(237, 422),
			["tower.default_rally_pos"] = v(134, 437)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(307, 479),
			["tower.default_rally_pos"] = v(172, 509)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(811, 481),
			["tower.default_rally_pos"] = v(901, 501)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(727, 518),
			["tower.default_rally_pos"] = v(737, 597)
		}
	},
	ignore_walk_backwards_paths = {5, 8},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_royal_archers", "tower_build_ray"},
		locked_towers = {"tower_build_arcane_wizard", "tower_build_paladin_covenant", "tower_build_tricannon", "tower_build_arborean_emissary", "tower_build_demon_pit", "tower_build_elven_stargazers", "tower_build_rocket_gunners", "tower_build_necromancer", "tower_build_barrel", "tower_build_ghost"}
	}},
	nav_mesh = {
		{3},
		{4, 3, 1},
		{5, 2, 1},
		{5, nil, 2, 5},
		{7, 4, 3, 6},
		{10, 7, 5},
		{9, 8, 5, 6},
		{11, 11, 7, 9},
		{10, 8, 7, 10},
		{13, 9, 6},
		{12, nil, 8, 10},
		{14, nil, 11, 13},
		{14, 12, 10},
		{
			[3] = 12,
			[4] = 13
		}
	},
	required_exoskeletons = {"BKtentacle14Def", "stage_14_glare_1Def", "stage_14_glare_2Def", "dust_pathDef", "hidden_pathDef", "Rick1Def", "Rick2Def", "Rick3Def"},
	required_sounds = {"music_stage114", "terrain_3_common", "enemies_terrain_3", "stage_14", "glareling_spawn"},
	required_textures = {"go_enemies_terrain_3", "go_stage114_bg", "go_stage114", "go_stages_terrain3"},
	unlock_towers = {"tower_ray_lvl4"}
}
