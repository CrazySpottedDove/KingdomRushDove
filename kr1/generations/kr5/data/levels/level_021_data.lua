return {
	required_templates = {"kr1.generations.kr5.templates.level_021_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_hunger",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(1100, 257)
	}, {
		pos = v(1092, 569)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(671, 395)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain3AmbienceSoundGutural"}
		},
		{
			template = "decal_achievement_stage_21_croc_boat",
			pos = v(970, 166)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage21_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1099, 257)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1094, 567)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(436, 683)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(1100, 181)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(1095, 310)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(1092, 489)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(1091, 628)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(368, 679)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(506, 680)
		},
		{
			template = "decal_stage_21_bubbles",
			pos = v(512, 384)
		},
		{
			["delayed_play.min_delay"] = 15,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_21_dragonfly_1",
			["delayed_play.max_delay"] = 35,
			pos = v(512, 390),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 15,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_21_dragonfly_2",
			["delayed_play.max_delay"] = 35,
			pos = v(512, 334),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_stage_21_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_21_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_21_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_21_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_21_mask_lianas",
			pos = v(-150, 739)
		},
		{
			template = "decal_stage_21_mask_lianas",
			["render.sprites[1].flip_x"] = true,
			pos = v(1153, 739)
		},
		{
			["delayed_play.min_delay"] = 15,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_21_particlesLeft",
			["delayed_play.max_delay"] = 35,
			pos = v(512, 334),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 105,
			pos = v(520, 63)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 105,
			pos = v(579, 63)
		},
		{
			["editor.r"] = -3.124139,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-79, 170)
		},
		{
			["editor.r"] = -3.106686,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-79, 212)
		},
		{
			["editor.r"] = -3.106686,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-79, 255)
		},
		{
			["editor.r"] = -3.141593,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 67,
			pos = v(-10, 371)
		},
		{
			["editor.r"] = -3.124139,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 67,
			pos = v(-10, 410)
		},
		{
			["editor.r"] = -3.159046,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-13, 516)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(762, 203),
			["tower.default_rally_pos"] = v(758, 272)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(895, 243),
			["tower.default_rally_pos"] = v(893, 313)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(407, 244),
			["tower.default_rally_pos"] = v(368, 341)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(63, 270),
			["tower.default_rally_pos"] = v(44, 212)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(768, 328),
			["tower.default_rally_pos"] = v(822, 290)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(252, 350),
			["tower.default_rally_pos"] = v(325, 307)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(968, 371),
			["tower.default_rally_pos"] = v(971, 299)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(786, 475),
			["tower.default_rally_pos"] = v(718, 525)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(596, 530),
			["tower.default_rally_pos"] = v(656, 488)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(301, 539),
			["tower.default_rally_pos"] = v(248, 601)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(495, 564),
			["tower.default_rally_pos"] = v(398, 599)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(958, 564),
			["tower.default_rally_pos"] = v(940, 651)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_hunger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(110, 576),
			["tower.default_rally_pos"] = v(137, 528)
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {
		{
			from = 43,
			to = 69,
			path_id = 2
		},
		{
			from = 83,
			to = 102,
			path_id = 2
		},
		{
			from = 43,
			to = 69,
			path_id = 3
		},
		{
			from = 83,
			to = 123,
			path_id = 3
		},
		{
			from = 43,
			to = 69,
			path_id = 4
		},
		{
			from = 84,
			to = 131,
			path_id = 4
		},
		{
			path_id = 5,
			to = 78
		},
		{
			path_id = 6,
			to = 56
		},
		{
			path_id = 7,
			to = 60
		},
		{
			from = 74,
			to = 112,
			path_id = 7
		},
		{
			path_id = 8,
			to = 59
		},
		{
			from = 74,
			to = 121,
			path_id = 8
		}
	},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_demon_pit", "tower_build_hermit_toad"},
		locked_towers = {"tower_build_arcane_wizard", "tower_build_paladin_covenant", "tower_build_tricannon", "tower_build_barrel", "tower_build_arborean_emissary", "tower_build_elven_stargazers", "tower_build_rocket_gunners", "tower_build_necromancer", "tower_build_ghost"}
	}},
	nav_mesh = {
		{9, 12, 2},
		{1, 5, 7},
		{nil, 6, 9},
		{5, nil, nil, 7},
		{12, nil, 4, 2},
		{nil, 14, 8, 3},
		{2, 4},
		{6, 13, nil, 9},
		{3, 8, 1},
		[11] = {13, nil, 12, 8},
		[12] = {11, nil, 5, 1},
		[13] = {14, nil, 11, 8},
		[14] = {
			[3] = 13,
			[4] = 6
		}
	},
	required_exoskeletons = {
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
		"stage_21_bubbles_02Def",
		"stage_21_dragonfly_01Def",
		"stage_21_dragonfly_02Def",
		"stage_21_particlesDef",
		"Tank_crocs_animationsDef",
		"Fx_Shaman_BlocktowerDef"
	},
	required_sounds = {"music_stage121", "enemies_terrain_crocs", "stage_21"},
	required_textures = {"go_stage121_bg", "go_stage121", "go_enemies_terrain_5"}
}
