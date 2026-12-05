return {
	required_templates = {"kr1.generations.kr5.templates.level_033_templates", "kr1.template_groups.decal_achievement_saitam"},
	locked_hero = false,
	level_terrain_style = "tower_holder_sea_of_trees_13",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(518, 262)
	}, {
		pos = v(718, 262)
	}},
	custom_start_pos = {
		zoom = 1.2,
		pos = v(373, 202)
	},
	entities_list = {
		{
			template = "controller_stage33_envelops",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_33_boat",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_33_ciclone",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_33_house_doors"
		},
		{
			area_id = 8,
			template = "controller_stage_33_lightning_strike",
			strikes_spawn_radius = 85,
			pos = v(622, 167)
		},
		{
			area_id = 4,
			template = "controller_stage_33_lightning_strike",
			strikes_spawn_radius = 117,
			pos = v(925, 264)
		},
		{
			area_id = 2,
			template = "controller_stage_33_lightning_strike",
			strikes_spawn_radius = 117,
			pos = v(268, 276)
		},
		{
			area_id = 1,
			template = "controller_stage_33_lightning_strike",
			strikes_spawn_radius = 181,
			pos = v(617, 279)
		},
		{
			area_id = 10,
			template = "controller_stage_33_lightning_strike",
			strikes_spawn_radius = 181,
			pos = v(617, 279)
		},
		{
			area_id = 3,
			template = "controller_stage_33_lightning_strike",
			strikes_spawn_radius = 117,
			pos = v(614, 467)
		},
		{
			area_id = 6,
			template = "controller_stage_33_lightning_strike",
			strikes_spawn_radius = 117,
			pos = v(614, 610)
		},
		{
			area_id = 5,
			template = "controller_stage_33_lightning_strike",
			strikes_spawn_radius = 146,
			pos = v(296, 628)
		},
		{
			area_id = 7,
			template = "controller_stage_33_lightning_strike",
			strikes_spawn_radius = 146,
			pos = v(925, 628)
		},
		{
			template = "controller_stage_33_tambor",
			pos = v(303, 390)
		},
		{
			template = "decal_achievement_saitam_stage33",
			pos = v(478, 48)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage33_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(634, 63)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(556, 58)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(711, 59)
		},
		{
			kill_radius = 178,
			template = "decal_generic_kill_area",
			kill_area_id = 1,
			pos = v(616, 617)
		},
		{
			template = "decal_stage33_envelop_spawn_pos",
			pos = v(218, 417)
		},
		{
			template = "decal_stage33_envelop_spawn_pos",
			pos = v(-47, 419)
		},
		{
			template = "decal_stage33_envelop_spawn_pos",
			pos = v(351, 419)
		},
		{
			template = "decal_stage33_envelop_spawn_pos",
			pos = v(136, 422)
		},
		{
			template = "decal_stage33_envelop_spawn_pos",
			pos = v(22, 426)
		},
		{
			template = "decal_stage33_envelop_spawn_pos",
			pos = v(267, 428)
		},
		{
			["editor.r"] = -1.174269e-13,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1131, 261)
		},
		{
			["editor.r"] = -3.141593,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(46, 275)
		},
		{
			["editor.r"] = -1.750683e-14,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1131, 640)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 145,
			pos = v(50, 659)
		},
		{
			["editor.r"] = -4.712389,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(588, 693)
		},
		{
			["editor.r"] = -4.712389,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(636, 693)
		},
		{
			template = "mega_spawner",
			load_file = "level_033_spawner"
		},
		{
			template = "stage_33_mask_1",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_1_destroyed",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_2",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_3",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_4",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_5",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_6",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_7",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_8",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_9",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_props",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_water_big",
			pos = v(512, 384)
		},
		{
			template = "stage_33_mask_water_small",
			pos = v(512, 384)
		},
		{
			template = "stage_33_spawner",
			["spawner.name"] = "trail3",
			["spawner.pi"] = 1,
			pos = v(-50, 270)
		},
		{
			template = "stage_33_spawner",
			["spawner.name"] = "trail1",
			["spawner.pi"] = 1,
			pos = v(500, 465)
		},
		{
			template = "stage_33_spawner",
			["spawner.name"] = "trail2",
			["spawner.pi"] = 1,
			pos = v(740, 465)
		},
		{
			["tower.holder_id"] = "27",
			template = "tower_holder_blocked_elemental_water",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "27",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(618, 264),
			["tower.default_rally_pos"] = v(618, 357)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_blocked_elemental_water",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(808, 326),
			["tower.default_rally_pos"] = v(808, 256)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_blocked_elemental_water",
			["editor.game_mode"] = 1,
			should_flip = true,
			["ui.nav_mesh_id"] = "10",
			pos = v(328, 530),
			["tower.default_rally_pos"] = v(328, 642)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_blocked_stage_33_house_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(618, 264),
			["tower.default_rally_pos"] = v(618, 357)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_blocked_stage_33_house_2",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			unlock_holder_type = "tower_holder_elemental_water",
			pos = v(268, 187),
			["tower.default_rally_pos"] = v(268, 271)
		},
		{
			["tower.holder_id"] = "42",
			template = "tower_holder_blocked_stage_33_house_2",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "42",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(268, 187),
			["tower.default_rally_pos"] = v(268, 271)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_blocked_stage_33_house_3",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(921, 530),
			["tower.default_rally_pos"] = v(921, 640)
		},
		{
			["tower.holder_id"] = "51",
			template = "tower_holder_blocked_stage_33_house_3",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "51",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(921, 530),
			["tower.default_rally_pos"] = v(921, 640)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_blocked_stage_33_invisible",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(503, 530),
			["tower.default_rally_pos"] = v(604, 620)
		},
		{
			["tower.holder_id"] = "52",
			template = "tower_holder_blocked_stage_33_invisible",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "52",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(503, 530),
			["tower.default_rally_pos"] = v(604, 620)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_blocked_stage_33_invisible",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(720, 530),
			["tower.default_rally_pos"] = v(604, 575)
		},
		{
			["tower.holder_id"] = "53",
			template = "tower_holder_blocked_stage_33_invisible",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "53",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(720, 530),
			["tower.default_rally_pos"] = v(604, 575)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(766, 157),
			["tower.default_rally_pos"] = v(694, 224)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "24",
			pos = v(766, 157),
			["tower.default_rally_pos"] = v(689, 228)
		},
		{
			["tower.holder_id"] = "44",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "44",
			pos = v(766, 157),
			["tower.default_rally_pos"] = v(689, 228)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(1030, 178),
			["tower.default_rally_pos"] = v(1030, 263)
		},
		{
			["tower.holder_id"] = "25",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "25",
			pos = v(1030, 178),
			["tower.default_rally_pos"] = v(1030, 263)
		},
		{
			["tower.holder_id"] = "45",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "45",
			pos = v(1030, 178),
			["tower.default_rally_pos"] = v(1030, 263)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(435, 180),
			["tower.default_rally_pos"] = v(425, 271)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "23",
			pos = v(435, 180),
			["tower.default_rally_pos"] = v(425, 271)
		},
		{
			["tower.holder_id"] = "43",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "43",
			pos = v(435, 180),
			["tower.default_rally_pos"] = v(425, 271)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 1,
			should_flip = true,
			["ui.nav_mesh_id"] = "1",
			pos = v(110, 187),
			["tower.default_rally_pos"] = v(108, 271)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "21",
			pos = v(110, 187),
			["tower.default_rally_pos"] = v(108, 271)
		},
		{
			["tower.holder_id"] = "41",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "41",
			pos = v(110, 187),
			["tower.default_rally_pos"] = v(108, 271)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "22",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(268, 187),
			["tower.default_rally_pos"] = v(268, 271)
		},
		{
			["tower.holder_id"] = "47",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "47",
			unlock_holder_type = "tower_holder_sea_of_trees_13",
			pos = v(618, 264),
			["tower.default_rally_pos"] = v(618, 357)
		},
		{
			["tower.holder_id"] = "46",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "46",
			pos = v(808, 326),
			["tower.default_rally_pos"] = v(808, 256)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(435, 342),
			["tower.default_rally_pos"] = v(435, 292)
		},
		{
			["tower.holder_id"] = "48",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "48",
			pos = v(435, 342),
			["tower.default_rally_pos"] = v(435, 292)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(164, 530),
			["tower.default_rally_pos"] = v(164, 642)
		},
		{
			["tower.holder_id"] = "29",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "29",
			pos = v(164, 530),
			["tower.default_rally_pos"] = v(164, 642)
		},
		{
			["tower.holder_id"] = "49",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "49",
			pos = v(164, 530),
			["tower.default_rally_pos"] = v(164, 642)
		},
		{
			["tower.holder_id"] = "30",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "30",
			pos = v(328, 530),
			["tower.default_rally_pos"] = v(328, 641)
		},
		{
			["tower.holder_id"] = "50",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "50",
			pos = v(328, 530),
			["tower.default_rally_pos"] = v(328, 641)
		},
		{
			["tower.holder_id"] = "32",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "32",
			pos = v(503, 530),
			["tower.default_rally_pos"] = v(604, 620)
		},
		{
			["tower.holder_id"] = "33",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "33",
			pos = v(720, 530),
			["tower.default_rally_pos"] = v(604, 575)
		},
		{
			["tower.holder_id"] = "31",
			template = "tower_holder_sea_of_trees_13",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "31",
			unlock_holder_type = "tower_holder_blocked_elemental_water",
			pos = v(921, 530),
			["tower.default_rally_pos"] = v(921, 640)
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_flamespitter", "tower_build_ballista"},
		locked_towers = {
			"tower_build_arborean_emissary",
			"tower_build_sand",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_demon_pit",
			"tower_build_arcane_wizard",
			"tower_build_elven_stargazers",
			"tower_build_rocket_gunners",
			"tower_build_barrel",
			"tower_build_royal_archers",
			"tower_build_ray",
			"tower_build_ghost",
			"tower_build_necromancer",
			"tower_build_hermit_toad"
		}
	}},
	nav_mesh = {
		{},
		{},
		{},
		{},
		{},
		{},
		{},
		{},
		{},
		{},
		{},
		{},
		{}
	},
	required_exoskeletons = {
		"stage31_wood_holder_rayoDef",
		"stage31_wood_holder_rayo_explosionDef",
		"stage_33_anim_propsDef",
		"stage_33_olas_chicasDef",
		"stage_33_olas_grandesDef",
		"stage_33_dirtyDef",
		"stage_33_shadow_screenDef",
		"stage_33_storm_clouds_derDef",
		"stage_33_storm_clouds_izqDef",
		"stage_33_tejasDef",
		"stage_33_storm_shadowDef",
		"stage_33_clouds_flyDef",
		"stage_33_shadows_flyDef",
		"stage_33_tejas_puertaDef",
		"stage_33_storm_rayosDef",
		"stage_3_barco_velaDef",
		"stage_3_barcoDef",
		"stage33_water_mistDef",
		"stage33_water_holder_animations_parcheDef",
		"stage33_water_holder_cuernosDef",
		"stage33_water_holder_dragonDef",
		"stage33_water_holder_gradienteDef",
		"stage33_water_holder_habilidad_1Def",
		"stage33_water_holder_healDef",
		"stage33_water_holder_jarraDef",
		"stage33_water_holder_jarrahojasDef",
		"stage33_water_holder_rayo_explosionDef",
		"stage33_water_holder_rayoDef",
		"stage33_water_dragonflyDef",
		"stage33_water_dragonrootDef",
		"stage33_water_debuff_midDef",
		"stage33_explosion_escombrosDef"
	},
	required_sounds = {"music_stage133", "enemies_terrain_wukong_2", "stage_33", "terrain_wukong_common"},
	required_textures = {"go_stage133_bg", "go_stage133", "go_enemies_terrain_8_2_a", "go_enemies_terrain_8_2_b", "go_wukong_elemental_holders"}
}
