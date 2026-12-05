return {
	required_templates = {"kr1.generations.kr5.templates.level_028_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_temple",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-78, 405)
	}, {
		pos = v(540, 55)
	}},
	custom_start_pos = {
		zoom = 1.2,
		pos = v(373, 202)
	},
	entities_list = {
		{
			template = "decal_achievement_into_the_ogreverse",
			pos = v(1000, 610)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage28_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(539, 52)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-78, 405)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(462, 52)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(613, 52)
		},
		{
			["editor.flip"] = -1,
			template = "decal_defense_flag",
			pos = v(-151, 353)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-26, 457)
		},
		{
			template = "decal_stage_28_mask_1",
			pos = v(766, 549)
		},
		{
			template = "decal_stage_28_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_28_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_28_torches",
			pos = v(512, 384)
		},
		{
			["editor.r"] = -7.347836,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(858, 166)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1119, 325)
		},
		{
			["editor.r"] = -5.759587,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1079, 547)
		},
		{
			["editor.r"] = -4.712389,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(770, 591)
		},
		{
			["editor.r"] = -4.712389,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(723, 592)
		},
		{
			["editor.r"] = -4.712389,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(202, 608)
		},
		{
			["editor.r"] = -6.091199,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1064, 615)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(977, 183),
			["tower.default_rally_pos"] = v(893, 256)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(246, 261),
			["tower.default_rally_pos"] = v(225, 188)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(380, 261),
			["tower.default_rally_pos"] = v(383, 198)
		},
		{
			["tower.spawn_path_index"] = 3,
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["tower.spawn_node_index"] = 115,
			pos = v(14, 282),
			["tower.default_rally_pos"] = v(136, 263)
		},
		{
			["tower.spawn_path_index"] = 3,
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["tower.spawn_node_index"] = 15,
			pos = v(14, 282),
			["tower.default_rally_pos"] = v(136, 263)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(882, 326),
			["tower.default_rally_pos"] = v(799, 281)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "8",
			pos = v(882, 326),
			["tower.default_rally_pos"] = v(799, 281)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(628, 363),
			["tower.default_rally_pos"] = v(590, 451)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(980, 370),
			["tower.default_rally_pos"] = v(979, 283)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(330, 425),
			["tower.default_rally_pos"] = v(330, 350)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(43, 447),
			["tower.default_rally_pos"] = v(20, 380)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(842, 453),
			["tower.default_rally_pos"] = v(749, 410)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(628, 518),
			["tower.default_rally_pos"] = v(692, 462)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(513, 531),
			["tower.default_rally_pos"] = v(460, 460)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(99, 539),
			["tower.default_rally_pos"] = v(214, 543)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(316, 575),
			["tower.default_rally_pos"] = v(305, 516)
		},
		{
			["tower.holder_id"] = "14",
			["tower.spawn_path_index"] = 3,
			template = "tower_stage_28_priests_barrack",
			["editor.game_mode"] = 3,
			["tower.spawn_node_index"] = 115,
			["ui.nav_mesh_id"] = "14",
			pos = v(14, 282),
			["tower.default_rally_pos"] = v(136, 263)
		},
		{
			["tower.holder_id"] = "8",
			["tower.spawn_path_index"] = 3,
			template = "tower_stage_28_priests_barrack",
			["editor.game_mode"] = 3,
			["tower.spawn_node_index"] = 115,
			["ui.nav_mesh_id"] = "8",
			pos = v(892, 340),
			["tower.default_rally_pos"] = v(799, 281)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_stage_28_priests_barrack",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(330, 433),
			["tower.default_rally_pos"] = v(230, 360)
		},
		{
			["tower.holder_id"] = "2",
			["tower.spawn_path_index"] = 3,
			template = "tower_stage_28_priests_barrack",
			["editor.game_mode"] = 3,
			["tower.spawn_node_index"] = 115,
			["ui.nav_mesh_id"] = "2",
			pos = v(330, 433),
			["tower.default_rally_pos"] = v(230, 360)
		}
	},
	ignore_walk_backwards_paths = {5, 6, 7, 8, 9, 10},
	invalid_path_ranges = {{
		path_id = 1,
		to = 13
	}, {
		path_id = 2,
		to = 14
	}, {
		path_id = 3,
		to = 14
	}, {
		path_id = 10,
		to = 28
	}},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_hermit_toad"},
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
			"tower_build_ray",
			"tower_build_ghost",
			"tower_build_necromancer",
			"tower_build_sand"
		}
	}},
	nav_mesh = {
		{2, 3, nil, 14},
		{5, 4, 1, 12},
		{4, nil, nil, 1},
		{5, 5, 3, 2},
		{6, nil, 4, 11},
		{7, nil, 5, 11},
		{9, nil, 6, 8},
		{9, 7, 11, 10},
		{nil, 7, 8, 10},
		{nil, 8, 11},
		{10, 6, 12},
		{11, 2, 13},
		{12, 2, 14},
		{13, 1}
	},
	required_exoskeletons = {"stage_28_antorchasDef"},
	required_sounds = {"music_stage128", "enemies_terrain_spiders", "stage_28"},
	required_textures = {"go_stage128_bg", "go_enemies_terrain_7"},
	unlock_towers = {"tower_sparking_geode_lvl4", "tower_stage_28_priests_barrack"}
}
