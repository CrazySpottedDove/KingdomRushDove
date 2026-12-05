return {
	required_templates = {"kr1.generations.kr5.templates.level_024_templates", "kr1.template_groups.decal_terrain_6_exodia"},
	locked_hero = false,
	level_terrain_style = "tower_holder_factory",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(1071, 280)
	}, {
		pos = v(1071, 567)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(640, 420)
	},
	entities_list = {
		{
			template = "controller_stage_24_machinist",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage24_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1071, 280)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1071, 567)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(1109, 239)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(1040, 320)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(1071, 513)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(1071, 618)
		},
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain6AmbienceSoundForge"}
		},
		{
			template = "decal_stage_24_bubble",
			pos = v(567, 10)
		},
		{
			template = "decal_stage_24_bubble",
			pos = v(24, 21)
		},
		{
			template = "decal_stage_24_bubble",
			pos = v(496, 21)
		},
		{
			template = "decal_stage_24_bubble",
			pos = v(1009, 30)
		},
		{
			template = "decal_stage_24_bubble",
			pos = v(-78, 47)
		},
		{
			template = "decal_stage_24_bubble",
			pos = v(1052, 52)
		},
		{
			template = "decal_stage_24_bubble",
			pos = v(83, 55)
		},
		{
			template = "decal_stage_24_bubble",
			pos = v(406, 232)
		},
		{
			template = "decal_stage_24_bubble",
			pos = v(986, 432)
		},
		{
			template = "decal_stage_24_bubble",
			pos = v(1063, 692)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(717, 17)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(769, 18)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(1018, 21)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(1081, 29)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(700, 38)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(1030, 62)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(742, 68)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(1079, 79)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(-52, 85)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(19, 85)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(-12, 133)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(-95, 341)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(-162, 411)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(-106, 431)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(1096, 677)
		},
		{
			template = "decal_stage_24_dust",
			pos = v(1146, 739)
		},
		{
			template = "decal_stage_24_modes_decos",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_modes_decos",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_elevator",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_factory",
			["spawner.name"] = "factory_door",
			pos = v(516, 384)
		},
		{
			template = "decal_stage_24_factory_conveyor_belt",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_factory_sparks",
			pos = v(-92, 336)
		},
		{
			template = "decal_stage_24_factory_sparks",
			pos = v(-120, 347)
		},
		{
			template = "decal_stage_24_factory_sparks",
			pos = v(-72, 434)
		},
		{
			template = "decal_stage_24_factory_sparks",
			pos = v(-32, 462)
		},
		{
			template = "decal_stage_24_factory_sparks",
			pos = v(12, 472)
		},
		{
			template = "decal_stage_24_factory_sparks",
			pos = v(121, 584)
		},
		{
			template = "decal_stage_24_factory_sparks",
			pos = v(120, 633)
		},
		{
			template = "decal_stage_24_fans",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_gear_factory",
			pos = v(516, 384)
		},
		{
			template = "decal_stage_24_gear_floor",
			pos = v(289, 181)
		},
		{
			template = "decal_stage_24_gear_tower",
			pos = v(844, 669)
		},
		{
			template = "decal_stage_24_gears",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_mask_3",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_24_mask_6",
			pos = v(516, 384)
		},
		{
			template = "decal_stage_24_smoke",
			pos = v(572, 33)
		},
		{
			template = "decal_stage_24_smoke",
			pos = v(916, 71)
		},
		{
			template = "decal_stage_24_smoke",
			pos = v(-205, 129)
		},
		{
			template = "decal_stage_24_smoke",
			pos = v(1039, 400)
		},
		{
			template = "decal_stage_24_upgrade_station",
			pos = v(443, 445)
		},
		{
			template = "decal_terrain_6_exodia_arm",
			pos = v(136, 184)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(531, 171)
		},
		{
			["editor.r"] = -3.141593,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 160,
			pos = v(-68, 222)
		},
		{
			["editor.r"] = -3.141593,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(-68, 268)
		},
		{
			["editor.r"] = 1.064651,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(227, 674)
		},
		{
			load_file = "level_024_spawner",
			template = "mega_spawner",
			["editor.game_mode"] = 1
		},
		{
			load_file = "level_024_factory",
			template = "mega_spawner",
			["editor.game_mode"] = 1
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(625, 338),
			["tower.default_rally_pos"] = v(635, 417)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "11",
			pos = v(831, 373),
			["tower.default_rally_pos"] = v(784, 453)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(343, 395),
			["tower.default_rally_pos"] = v(371, 347)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(343, 395),
			["tower.default_rally_pos"] = v(371, 347)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(882, 573),
			["tower.default_rally_pos"] = v(792, 546)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(642, 200),
			["tower.default_rally_pos"] = v(645, 281)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(642, 200),
			["tower.default_rally_pos"] = v(585, 263)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(642, 200),
			["tower.default_rally_pos"] = v(585, 263)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(738, 200),
			["tower.default_rally_pos"] = v(739, 288)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "10",
			pos = v(738, 200),
			["tower.default_rally_pos"] = v(739, 288)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "10",
			pos = v(738, 200),
			["tower.default_rally_pos"] = v(739, 288)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_factory",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(235, 256),
			["tower.default_rally_pos"] = v(200, 346)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(342, 256),
			["tower.default_rally_pos"] = v(288, 342)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(342, 256),
			["tower.default_rally_pos"] = v(288, 342)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(342, 256),
			["tower.default_rally_pos"] = v(288, 342)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_factory",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(469, 271),
			["tower.default_rally_pos"] = v(440, 367)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_factory",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(890, 297),
			["tower.default_rally_pos"] = v(864, 242)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "8",
			pos = v(625, 338),
			["tower.default_rally_pos"] = v(635, 417)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "8",
			pos = v(625, 338),
			["tower.default_rally_pos"] = v(635, 417)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(831, 373),
			["tower.default_rally_pos"] = v(784, 453)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "11",
			pos = v(831, 373),
			["tower.default_rally_pos"] = v(784, 453)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "4",
			pos = v(343, 395),
			["tower.default_rally_pos"] = v(371, 347)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_factory",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(912, 432),
			["tower.default_rally_pos"] = v(857, 502)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_factory",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(601, 485),
			["tower.default_rally_pos"] = v(542, 419)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(703, 485),
			["tower.default_rally_pos"] = v(722, 415)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(703, 485),
			["tower.default_rally_pos"] = v(722, 415)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(703, 485),
			["tower.default_rally_pos"] = v(722, 415)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_factory",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(322, 551),
			["tower.default_rally_pos"] = v(294, 486)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "12",
			pos = v(882, 573),
			["tower.default_rally_pos"] = v(792, 546)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "12",
			pos = v(882, 573),
			["tower.default_rally_pos"] = v(792, 546)
		}
	},
	ignore_walk_backwards_paths = {5, 6, 9},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_ray", "tower_build_dwarf"},
		locked_towers = {
			"tower_build_royal_archers",
			"tower_build_arcane_wizard",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_arborean_emissary",
			"tower_build_demon_pit",
			"tower_build_elven_stargazers",
			"tower_build_rocket_gunners",
			"tower_build_flamespitter",
			"tower_build_necromancer",
			"tower_build_barrel",
			"tower_build_ghost"
		}
	}},
	nav_mesh = {
		{2},
		{5, 4, 1},
		{6, nil, nil, 4},
		{6, 3, nil, 2},
		{8, 4, 2},
		{9, nil, 3, 8},
		{10, 8, 5},
		{11, 6, 5, 7},
		{12, nil, 6, 10},
		{13, 9, 7},
		{14, 14, 8, 13},
		{
			[3] = 9,
			[4] = 14
		},
		{nil, 11, 10},
		{nil, 12, 11, 11}
	},
	required_exoskeletons = {
		"stage2dlcanimsfansDef",
		"lavabubbleDef",
		"stage2dlcanimstuercasDef",
		"t5_dustDef",
		"t5_smokeDef",
		"towerDef",
		"factoryDef",
		"factory2Def",
		"ascensorDef",
		"converterDef",
		"dlcdwarfbossstage02Def",
		"dlcdwarfbossstage02_particleDef",
		"dlcdwarfbossstage02_smokeDef",
		"dlcdwarfbossstage02_floorsmokeDef",
		"stage2DLC_ascensor_modosDef"
	},
	required_sounds = {"music_stage124", "terrain_6_common", "enemies_terrain_6", "stage_24"},
	required_textures = {"go_enemies_terrain_6", "go_stage124_bg", "go_stage124"}
}
