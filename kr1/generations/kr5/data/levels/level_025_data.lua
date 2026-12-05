return {
	required_templates = {"kr1.generations.kr5.templates.level_025_templates", "kr1.template_groups.decal_terrain_6_exodia"},
	locked_hero = false,
	level_terrain_style = "tower_holder_factory",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(30, 424)
	}, {
		pos = v(-5, 277)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(430, 384)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain6AmbienceSoundWindRocks"}
		},
		{
			template = "controller_stage_25_torso",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_25_tunnel_glow",
			pos = v(712, 470)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage25_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-5, 277)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(30, 424)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-15, 217)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(5, 330)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(20, 366)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(40, 477)
		},
		{
			template = "decal_stage_25_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_25_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_25_mask_2_glow",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_25_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_25_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_25_solid_snake",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_25_torso",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_25_torso_modes",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_25_torso_modes",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "decal_terrain_6_exodia_leg_2",
			pos = v(1032, 518)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(770, 173)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(819, 173)
		},
		{
			["editor.r"] = 3.38618e-15,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 180,
			pos = v(1066, 254)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 180,
			pos = v(1066, 299)
		},
		{
			["editor.r"] = 3.406997e-15,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 180,
			pos = v(1066, 434)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_blocked_dwarf",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(673, 184),
			["tower.default_rally_pos"] = v(673, 268)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_blocked_dwarf",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(947, 342),
			["tower.default_rally_pos"] = v(935, 269)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(103, 192),
			["tower.default_rally_pos"] = v(120, 270)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(965, 183),
			["tower.default_rally_pos"] = v(875, 226)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "12",
			pos = v(965, 183),
			["tower.default_rally_pos"] = v(875, 226)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "12",
			pos = v(965, 183),
			["tower.default_rally_pos"] = v(875, 226)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(673, 184),
			["tower.default_rally_pos"] = v(673, 268)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(673, 184),
			["tower.default_rally_pos"] = v(673, 268)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(817, 278),
			["tower.default_rally_pos"] = v(778, 217)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "11",
			pos = v(947, 342),
			["tower.default_rally_pos"] = v(935, 269)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "11",
			pos = v(947, 342),
			["tower.default_rally_pos"] = v(935, 269)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(825, 376),
			["tower.default_rally_pos"] = v(836, 450)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(935, 500),
			["tower.default_rally_pos"] = v(920, 435)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "10",
			pos = v(935, 500),
			["tower.default_rally_pos"] = v(920, 435)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "10",
			pos = v(935, 500),
			["tower.default_rally_pos"] = v(920, 435)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_factory",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(406, 180),
			["tower.default_rally_pos"] = v(322, 230)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(103, 192),
			["tower.default_rally_pos"] = v(120, 270)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(103, 192),
			["tower.default_rally_pos"] = v(120, 270)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(260, 275),
			["tower.default_rally_pos"] = v(358, 308)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(260, 275),
			["tower.default_rally_pos"] = v(358, 308)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(260, 275),
			["tower.default_rally_pos"] = v(358, 308)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_factory",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(195, 326),
			["tower.default_rally_pos"] = v(285, 375)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_factory",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(97, 341),
			["tower.default_rally_pos"] = v(201, 419)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(141, 482),
			["tower.default_rally_pos"] = v(121, 427)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "3",
			pos = v(141, 482),
			["tower.default_rally_pos"] = v(121, 427)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "3",
			pos = v(141, 482),
			["tower.default_rally_pos"] = v(121, 427)
		},
		{
			["tunnel.name"] = "1",
			["tunnel.place_pi"] = 6,
			template = "tunnel_KR5",
			["tunnel.pick_pi"] = 1,
			pos = v(707, 469)
		}
	},
	ignore_walk_backwards_paths = {4, 5},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_arborean_emissary", "tower_build_elven_stargazers"},
		locked_towers = {
			"tower_build_royal_archers",
			"tower_build_arcane_wizard",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_demon_pit",
			"tower_build_necromancer",
			"tower_build_barrel",
			"tower_build_ghost",
			"tower_build_flamespitter",
			"tower_build_ray",
			"tower_build_rocket_gunners"
		}
	}},
	nav_mesh = {
		{4, 3, nil, 2},
		{6, 1},
		{4, nil, nil, 1},
		{5, 3, 1, 5},
		{6, 4, 4},
		{7, 5, 2},
		{8, nil, 6},
		{12, 9, 7, 7},
		{11, 10, nil, 8},
		{
			[3] = 9,
			[4] = 11
		},
		{nil, 10, 9, 12},
		{nil, 11, 8}
	},
	required_exoskeletons = {"DLC_stage3_dwarf_inDef", "DLC_stage3_dwarf_machinistDef", "DLC_stage3_robot_arm_decalsDef", "DLC_stage3_robot_armDef", "DLC_Enanos_S3_EasterEgg_SolidSnakeDef", "DLC_stage3_dwarf_machinist_modesDef"},
	required_sounds = {"music_stage125", "terrain_6_common", "enemies_terrain_6", "stage_25"},
	required_textures = {"go_enemies_terrain_6", "go_stage125_bg", "go_stage125"}
}
