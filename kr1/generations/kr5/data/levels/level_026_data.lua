return {
	required_templates = {"kr1.template_groups.decal_terrain_6_exodia", "kr1.generations.kr5.templates.level_026_templates"},
	custom_spawn_pos = {{
		pos = v(711, 128)
	}, {
		pos = v(1100, 458)
	}},
	custom_start_pos = {
		pos = v(600, 400),
		zoom = 1.2
	},
	entities_list = {
		{
			max_delay = 13,
			min_delay = 7,
			only_on_preparation = true,
			sounds = {"Terrain6AmbienceSoundForge"},
			template = "background_sounds"
		},
		{
			pos = v(512, 384),
			template = "controller_stage_26_clone_spawner"
		},
		{
			pos = v(512, 384),
			template = "controller_stage_26_clone_spawner"
		},
		{
			pos = v(512, 384),
			template = "controller_stage_26_fist_spawner"
		},
		{
			pos = v(512, 384),
			template = "controller_stage_26_fist_spawner_hand"
		},
		{
			pos = v(512, 384),
			template = "controller_stage_26_hulk_spawner"
		},
		{
			pos = v(512, 384),
			template = "controller_stage_26_spawners"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(512, 384),
			template = "controller_stage_26_taunts"
		},
		{
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage26_0001",
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			pos = v(711, 128),
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			pos = v(1100, 458),
			template = "decal_defend_point"
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			pos = v(639, 128),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			pos = v(786, 128),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			pos = v(1100, 413),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			pos = v(1100, 507),
			template = "decal_defense_flag"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(512, 384),
			template = "decal_stage_26_boss"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_bubbles"
		},
		{
			pos = v(438, 386),
			template = "decal_stage_26_clone_spawner"
		},
		{
			pos = v(742, 546),
			template = "decal_stage_26_clone_spawner"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_fist_spawner"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_fist_spawner_light"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_foreground_1"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_foreground_2"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_gears_back"
		},
		{
			pos = v(214, 487),
			template = "decal_stage_26_gears_front"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_hulk_spawner"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_mask_1"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_mask_2"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_mask_3"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_mask_4"
		},
		{
			pos = v(209, 501),
			template = "decal_stage_26_mask_5"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_mewtwo_capsules"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(512, 384),
			template = "decal_stage_26_modes_decos"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(512, 384),
			template = "decal_stage_26_modes_decos"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_tube_left"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_26_tube_right"
		},
		{
			pos = v(820, 263),
			template = "decal_terrain_6_exodia_arm_2"
		},
		{
			["editor.len"] = 150,
			["editor.path_id"] = 3,
			["editor.r"] = -3.141593,
			pos = v(-68, 354),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 150,
			["editor.path_id"] = 1,
			["editor.r"] = -3.141593,
			pos = v(-68, 399),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 160,
			["editor.path_id"] = 4,
			["editor.r"] = 1.570796,
			pos = v(474, 629),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 160,
			["editor.path_id"] = 2,
			["editor.r"] = 1.570796,
			pos = v(522, 629),
			template = "editor_wave_flag"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(555, 182),
			template = "tower_holder_blocked_factory",
			["tower.default_rally_pos"] = v(556, 270),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(759, 343),
			template = "tower_holder_blocked_factory",
			["tower.default_rally_pos"] = v(662, 406),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(434, 182),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(443, 268),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(777, 193),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(668, 197),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(742, 259),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(637, 265),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(553, 332),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(641, 339),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(867, 343),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(795, 425),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(332, 354),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(213, 369),
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(509, 415),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(497, 504),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(509, 415),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(497, 504),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(509, 415),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(497, 504),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(397, 417),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(380, 503),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(848, 485),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(863, 427),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(962, 485),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(961, 427),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(637, 527),
			template = "tower_holder_factory",
			["tower.default_rally_pos"] = v(591, 474),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = "tower_holder_factory",
			["ui.nav_mesh_id"] = "7"
		}
	},
	ignore_walk_backwards_paths = {5, 8},
	invalid_path_ranges = {{
		from = 1,
		path_id = 6
	}, {
		from = 1,
		path_id = 5
	}, {
		from = 1,
		path_id = 7
	}, {
		from = 1,
		path_id = 8
	}, {
		from = 1,
		path_id = 9
	}},
	level_mode_overrides = {{
		locked_powers = {},
		locked_towers = {},
		max_upgrade_level = 6
	}, {}, {
		available_towers = {"tower_build_flamespitter", "tower_build_dwarf"},
		locked_towers = {
			"tower_build_royal_archers",
			"tower_build_arcane_wizard",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_arborean_emissary",
			"tower_build_demon_pit",
			"tower_build_elven_stargazers",
			"tower_build_rocket_gunners",
			"tower_build_necromancer",
			"tower_build_barrel",
			"tower_build_ghost",
			"tower_build_ray"
		}
	}},
	level_terrain_style = "tower_holder_factory",
	locked_hero = false,
	max_upgrade_level = 6,
	nav_mesh = {
		{
			[1] = 2,
			[2] = 2,
			[4] = 3
		},
		{
			[1] = 4,
			[3] = 1,
			[4] = 1
		},
		{6, 1, 1},
		{
			[1] = 7,
			[3] = 2,
			[4] = 5
		},
		{8, 4, 1, 6},
		{10, 5, 3},
		{
			[1] = 11,
			[3] = 4,
			[4] = 4
		},
		{
			[1] = 12,
			[3] = 5,
			[4] = 9
		},
		{
			[2] = 8,
			[4] = 10
		},
		{
			[2] = 9,
			[3] = 6
		},
		{
			[1] = 13,
			[3] = 7,
			[4] = 12
		},
		{
			[2] = 11,
			[3] = 8
		},
		{
			[3] = 11
		}
	},
	required_exoskeletons = {
		"DLC_Enanos_S4_ActivatorLightDef",
		"DLC_Enanos_S4_BubblesDef",
		"DLC_Enanos_S4_Boss01Def",
		"DLC_Enanos_S4_Boss02Def",
		"DLC_Enanos_S4_CloneActivatorDef",
		"DLC_Enanos_S4_ElevatorDef",
		"DLC_Enanos_S4_ElevatorTubeADef",
		"DLC_Enanos_S4_ElevatorTubeBDef",
		"DLC_Enanos_S4_GearsBackDef",
		"DLC_Enanos_S4_GearsDef",
		"DLC_Enanos_S4_HulkSpawnerDef",
		"DLC_Enanos_S4_HulkSpawnerSyringeDef",
		"DLC_Enanos_S4_EasterEgg_Mewtwo_CanistersDef",
		"DLC_Enanos_S4_EasterEgg_MewtwoDef",
		"DLCstage4_deco_modosDef"
	},
	required_sounds = {"music_stage126", "terrain_6_common", "enemies_terrain_6", "stage_26"},
	required_textures = {"go_enemies_terrain_6", "go_enemies_terrain_4", "go_stage126_bg", "go_stage126"}
}
