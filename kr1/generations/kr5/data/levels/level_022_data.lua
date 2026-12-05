return {
	required_templates = {"kr1.generations.kr5.templates.level_022_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_hunger",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(402, 212)
	}, {
		pos = v(905, 300)
	}},
	custom_start_pos = {
		zoom = 2,
		pos = v(510, 800)
	},
	entities_list = {
		{
			template = "controller_stage_22_boss_crocs",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "decal_achievement_stage_22_croc_king",
			pos = v(940, 188)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage22_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(533, 92)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1007, 303)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(465, 92)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(604, 92)
		},
		{
			["editor.flip"] = -1,
			template = "decal_defense_flag",
			extra_trigger_dist = 30,
			pos = v(1040, 227)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(982, 368)
		},
		{
			template = "decal_stage_22_easteregg_sheepy",
			pos = v(890, 600)
		},
		{
			template = "decal_stage_22_puerta1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_22_puerta2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_22_puerta3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_22_puerta4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_22_puerta5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_22_puerta6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_22_remolino",
			pos = v(358, 372)
		},
		{
			template = "decal_stage_22_rune_doors",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_22_rune_rock",
			["render.sprites[1].flip_x"] = true,
			pos = v(1013, 152)
		},
		{
			template = "decal_stage_22_rune_rock",
			pos = v(527, 237)
		},
		{
			template = "decal_stage_22_rune_rock",
			["render.sprites[1].flip_x"] = true,
			pos = v(160, 349)
		},
		{
			template = "decal_stage_22_sombras",
			["render.sprites[1].flip_x"] = true,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_22_sombras",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_22_water_vfx1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_22_water_vfx2",
			pos = v(512, 384)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 10,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-2, 270)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 9,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-2, 296)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 11,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-2, 316)
		},
		{
			["editor.r"] = 1.741662e-15,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(997, 537)
		},
		{
			["editor.r"] = 1.741662e-15,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(997, 590)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(816, 690)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(733, 691)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 12,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(775, 691)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(193, 693)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(237, 693)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(237, 693)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(279, 693)
		},
		{
			load_file = "level_022_spawner",
			template = "mega_spawner",
			["editor.game_mode"] = 1
		},
		{
			template = "stage_22_paths_mask1",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage_22_mascara1",
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "stage_22_paths_mask2",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage_22_mascara4",
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "stage_22_paths_mask3",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage_22_mascara2",
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "stage_22_paths_mask4",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage_22_mascara3",
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(717, 195),
			["tower.default_rally_pos"] = v(710, 274)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(594, 198),
			["tower.default_rally_pos"] = v(474, 185)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "8",
			pos = v(607, 201),
			["tower.default_rally_pos"] = v(474, 185)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(198, 212),
			["tower.default_rally_pos"] = v(188, 293)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(54, 213),
			["tower.default_rally_pos"] = v(60, 289)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(826, 223),
			["tower.default_rally_pos"] = v(821, 301)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(950, 223),
			["tower.default_rally_pos"] = v(938, 303)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "14",
			pos = v(698, 335),
			["tower.default_rally_pos"] = v(605, 312)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "14",
			pos = v(702, 339),
			["tower.default_rally_pos"] = v(605, 312)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(55, 352),
			["tower.default_rally_pos"] = v(130, 438)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "1",
			pos = v(75, 355),
			["tower.default_rally_pos"] = v(130, 438)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(609, 405),
			["tower.default_rally_pos"] = v(517, 388)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(740, 473),
			["tower.default_rally_pos"] = v(643, 526)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(87, 496),
			["tower.default_rally_pos"] = v(49, 434)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(208, 508),
			["tower.default_rally_pos"] = v(264, 462)
		},
		{
			["tower.holder_id"] = "44",
			["ui.nav_mesh_id"] = "44",
			template = "tower_stage_22_arborean_mages",
			["editor.game_mode"] = 3,
			pos = v(592, 211),
			["tower.default_rally_pos"] = v(474, 185)
		},
		{
			["tower.holder_id"] = "45",
			["ui.nav_mesh_id"] = "45",
			template = "tower_stage_22_arborean_mages",
			["editor.game_mode"] = 3,
			pos = v(708, 350),
			["tower.default_rally_pos"] = v(605, 312)
		},
		{
			["tower.holder_id"] = "46",
			["ui.nav_mesh_id"] = "46",
			template = "tower_stage_22_arborean_mages",
			["editor.game_mode"] = 3,
			pos = v(55, 360),
			["tower.default_rally_pos"] = v(130, 438)
		},
		{
			["tower.holder_id"] = "42",
			["ui.nav_mesh_id"] = "42",
			template = "tower_stage_22_arborean_mages",
			["editor.game_mode"] = 1,
			pos = v(405, 480),
			["tower.default_rally_pos"] = v(429, 442)
		},
		{
			["tower.holder_id"] = "42",
			["ui.nav_mesh_id"] = "42",
			template = "tower_stage_22_arborean_mages",
			["editor.game_mode"] = 3,
			pos = v(405, 480),
			["tower.default_rally_pos"] = v(429, 442)
		},
		{
			["tunnel.speed_factor"] = 1,
			["tunnel.place_pi"] = 10,
			template = "tunnel_KR5",
			["tunnel.name"] = "1",
			["tunnel.pick_pi"] = 1,
			pos = v(-128, 409)
		},
		{
			["tunnel.speed_factor"] = 1,
			["tunnel.place_pi"] = 11,
			template = "tunnel_KR5",
			["tunnel.name"] = "2",
			["tunnel.pick_pi"] = 2,
			pos = v(-128, 409)
		},
		{
			["tunnel.speed_factor"] = 1,
			["tunnel.place_pi"] = 9,
			template = "tunnel_KR5",
			["tunnel.name"] = "3",
			["tunnel.pick_pi"] = 3,
			pos = v(-128, 409)
		},
		{
			["tunnel.speed_factor"] = 1,
			["tunnel.place_pi"] = 9,
			template = "tunnel_KR5",
			["tunnel.name"] = "4",
			["tunnel.pick_pi"] = 12,
			pos = v(-128, 409)
		},
		{
			["tunnel.name"] = "5",
			["tunnel.place_pi"] = 20,
			template = "tunnel_KR5_stage22_boss",
			["tunnel.pick_pi"] = 19,
			pos = v(-128, 409)
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {{
		from = 52,
		to = 74,
		path_id = 4
	}, {
		from = 76,
		to = 105,
		path_id = 5
	}, {
		from = 84,
		to = 113,
		path_id = 8
	}, {
		from = 64,
		to = 94,
		path_id = 11
	}, {
		path_id = 13,
		to = 15
	}, {
		path_id = 14,
		to = 15
	}, {
		path_id = 15,
		to = 18
	}, {
		path_id = 16,
		to = 13
	}, {
		path_id = 17,
		to = 13
	}, {
		path_id = 18,
		to = 13
	}},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {
		nav_mesh = {
			{nil, 2, nil, 5},
			{4, nil, nil, 1},
			[4] = {7, nil, 2},
			[5] = {6, 1},
			[6] = {8, 4, 5},
			[7] = {14, 8, 4, 8},
			[8] = {9, 7, 6},
			[9] = {13, 14, 8},
			[11] = {nil, 12, 13},
			[12] = {11, nil, 7, 14},
			[13] = {11, 14, 9},
			[14] = {13, 12, 7, 9}
		}
	}, {
		available_towers = {"tower_build_dark_elf", "tower_build_barrel"},
		locked_towers = {
			"tower_build_arborean_emissary",
			"tower_build_ballista",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_demon_pit",
			"tower_build_rocket_gunners",
			"tower_build_elven_stargazers",
			"tower_build_royal_archers",
			"tower_build_ray",
			"tower_build_ghost",
			"tower_build_sand",
			"tower_build_arcane_wizard",
			"tower_build_necromancer"
		},
		nav_mesh = {
			[2] = {4, nil, nil, 46},
			[4] = {42, nil, 2, 6},
			[5] = {6, 46},
			[6] = {44, 4, 5},
			[7] = {45, nil, 42, 44},
			[9] = {13, 45, 44},
			[11] = {nil, 12, 13},
			[12] = {11, nil, 7, 45},
			[13] = {11, 45, 9},
			[42] = {7, nil, 4},
			[44] = {9, 7, 6},
			[45] = {13, 12, 7, 9},
			[46] = {nil, 2, nil, 5}
		}
	}},
	nav_mesh = {
		{nil, 2, nil, 5},
		{4, nil, nil, 1},
		[4] = {42, nil, 2, 6},
		[5] = {6, 1},
		[6] = {8, 4, 5},
		[7] = {14, nil, 42, 8},
		[8] = {9, 7, 6},
		[9] = {13, 14, 8},
		[11] = {nil, 12, 13},
		[12] = {11, nil, 7, 14},
		[13] = {11, 14, 9},
		[14] = {13, 12, 7, 9},
		[42] = {7, nil, 4}
	},
	required_exoskeletons = {
		"boss_gator1Def",
		"boss_gator2Def",
		"boss_gator3Def",
		"boss_gator4Def",
		"boss_gator5Def",
		"hydra_unitDef",
		"hydra_unit_transformedDef",
		"hydra_deathDef",
		"hydra_trailDef",
		"hydra_poisonDef",
		"hydra_hit_Skill1Def",
		"hydra_projectileDef",
		"hydra_decal_skill2Def",
		"hydra_death1_headsDef",
		"hydra_death_threeheadsDef",
		"boss_gator_dirt_explosionDef",
		"boss_gator_groundcrack_lvl1Def",
		"boss_gator_groundcrack_lvl2Def",
		"boss_gator_groundcrack_lvl3Def",
		"boss_gator_lvl2_bubbleDef",
		"boss_gator_lvl2_puddleDef",
		"boss_gator_lvl3_explosionDef",
		"boss_gator_lvl3_puddleDef",
		"boss_gator_tower_killDef",
		"Rocks_Paths1Def",
		"Rocks_Paths2Def",
		"Rocks_Paths3Def",
		"Rocks_Paths4Def",
		"rune_rockDef",
		"boss_crocs_intro_bossDef",
		"stage_22_bubbles_01Def",
		"stage_22_bubbles_02Def",
		"stage_22_Glow_Rock1Def",
		"stage_22_Glow_Rock2Def",
		"stage_22_Glow_Rock3Def",
		"stage_22_Glow_Rock4Def",
		"stage_22_Glow_Rock5Def",
		"Shaman_baseDef",
		"Tank_crocs_animationsDef",
		"Fx_Shaman_BlocktowerDef",
		"animations_tower_killDef"
	},
	required_sounds = {"music_stage122", "enemies_terrain_crocs", "stage_22"},
	required_textures = {"go_stage122_bg", "go_stage122", "go_enemies_terrain_5"}
}
