return {
	required_templates = {"kr1.template_groups.decal_terrain_6_exodia", "kr1.generations.kr5.templates.level_027_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_factory",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(526, 71)
	}, {
		pos = v(710, 76)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(600, 350)
	},
	entities_list = {
		{
			template = "controller_stage_27_cannon_L",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_27_cannon_R",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_27_head",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_27_platform",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage27_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(528, 71)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(711, 72)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(465, 71)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(590, 71)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(653, 71)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(767, 71)
		},
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain6AmbienceSoundWindRocks"}
		},
		{
			template = "decal_stage_27_cannon_left",
			pos = v(143, 437)
		},
		{
			template = "decal_stage_27_cannon_right",
			pos = v(1020, 417)
		},
		{
			template = "decal_stage_27_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_27_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_27_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_27_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_27_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_27_beam",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_27_beam",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_27_platform",
			["editor.game_mode"] = 1,
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_27_platform_bars",
			["editor.game_mode"] = 1,
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_27_head",
			["editor.game_mode"] = 2,
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_27_head",
			["editor.game_mode"] = 3,
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_27_smoke_back",
			["editor.game_mode"] = 2,
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_27_smoke_back",
			["editor.game_mode"] = 3,
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_27_smoke_front",
			["editor.game_mode"] = 2,
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_27_smoke_front",
			["editor.game_mode"] = 3,
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_27_sparks",
			["editor.game_mode"] = 2,
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_27_sparks",
			["editor.game_mode"] = 3,
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_27_snow",
			pos = v(324, 384)
		},
		{
			template = "decal_stage_27_snow",
			pos = v(1024, 384)
		},
		{
			template = "decal_stage_27_modes_decos",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_27_modes_decos",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "decal_terrain_6_exodia_head",
			pos = v(1060, 368)
		},
		{
			["editor.r"] = -4.107825e-15,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 160,
			pos = v(1088, 279)
		},
		{
			["editor.r"] = -3.455752,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(-61, 391)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(615, 123),
			["tower.default_rally_pos"] = v(707, 155)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "8",
			pos = v(615, 123),
			["tower.default_rally_pos"] = v(707, 155)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "8",
			pos = v(615, 123),
			["tower.default_rally_pos"] = v(707, 155)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(430, 149),
			["tower.default_rally_pos"] = v(469, 231)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(430, 149),
			["tower.default_rally_pos"] = v(469, 229)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(430, 149),
			["tower.default_rally_pos"] = v(469, 229)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(812, 177),
			["tower.default_rally_pos"] = v(736, 240)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "10",
			pos = v(812, 177),
			["tower.default_rally_pos"] = v(736, 240)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "10",
			pos = v(812, 177),
			["tower.default_rally_pos"] = v(736, 240)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(614, 214),
			["tower.default_rally_pos"] = v(521, 185)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(614, 214),
			["tower.default_rally_pos"] = v(521, 185)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(614, 214),
			["tower.default_rally_pos"] = v(521, 185)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(315, 236),
			["tower.default_rally_pos"] = v(316, 314)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "3",
			pos = v(315, 236),
			["tower.default_rally_pos"] = v(316, 314)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "3",
			pos = v(315, 236),
			["tower.default_rally_pos"] = v(316, 314)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(203, 237),
			["tower.default_rally_pos"] = v(213, 311)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(203, 237),
			["tower.default_rally_pos"] = v(213, 311)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(203, 237),
			["tower.default_rally_pos"] = v(213, 311)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(863, 248),
			["tower.default_rally_pos"] = v(890, 324)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "12",
			pos = v(863, 248),
			["tower.default_rally_pos"] = v(890, 324)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "12",
			pos = v(863, 248),
			["tower.default_rally_pos"] = v(890, 324)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(968, 251),
			["tower.default_rally_pos"] = v(980, 324)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "13",
			pos = v(968, 251),
			["tower.default_rally_pos"] = v(980, 324)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "13",
			pos = v(968, 251),
			["tower.default_rally_pos"] = v(980, 324)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(89, 267),
			["tower.default_rally_pos"] = v(121, 345)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "1",
			pos = v(89, 267),
			["tower.default_rally_pos"] = v(121, 345)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "1",
			pos = v(89, 267),
			["tower.default_rally_pos"] = v(121, 345)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(495, 309),
			["tower.default_rally_pos"] = v(472, 391)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "6",
			pos = v(495, 309),
			["tower.default_rally_pos"] = v(472, 391)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "6",
			pos = v(495, 309),
			["tower.default_rally_pos"] = v(472, 391)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(689, 311),
			["tower.default_rally_pos"] = v(726, 387)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(689, 311),
			["tower.default_rally_pos"] = v(726, 387)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(689, 311),
			["tower.default_rally_pos"] = v(726, 387)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(311, 375),
			["tower.default_rally_pos"] = v(393, 347)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(311, 375),
			["tower.default_rally_pos"] = v(393, 347)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "4",
			pos = v(311, 375),
			["tower.default_rally_pos"] = v(393, 347)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_factory",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(851, 391),
			["tower.default_rally_pos"] = v(803, 331)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_factory",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "11",
			pos = v(851, 391),
			["tower.default_rally_pos"] = v(803, 331)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_blocked_factory",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "11",
			pos = v(851, 391),
			["tower.default_rally_pos"] = v(803, 331)
		}
	},
	ignore_walk_backwards_paths = {3, 4, 5, 6, 7, 8, 9},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_tricannon", "tower_build_sand"},
		locked_towers = {
			"tower_build_royal_archers",
			"tower_build_arcane_wizard",
			"tower_build_paladin_covenant",
			"tower_build_arborean_emissary",
			"tower_build_demon_pit",
			"tower_build_elven_stargazers",
			"tower_build_rocket_gunners",
			"tower_build_barrel",
			"tower_build_ghost",
			"tower_build_ray",
			"tower_build_hermit_toad"
		}
	}},
	nav_mesh = {
		{2},
		{3, nil, 1},
		{5, 4, 2},
		{6, nil, nil, 3},
		{8, 6, 3},
		{7, nil, 4, 5},
		{9, nil, 6},
		{10, 7, 5},
		{11, nil, 7},
		{12, 12, 8},
		{
			[3] = 9,
			[4] = 12
		},
		{13, 11, 10, 10},
		{
			[3] = 12
		}
	},
	required_exoskeletons = {
		"dclenanos_stage05_platform_barsDef",
		"dclenanos_stage05_platformDef",
		"dclenanos_stage05_platform_introDef",
		"dclenanos_stage05_snowfallDef",
		"dlcenanos_stage05_cannonDef",
		"dlcenanos_stage05_cannon_explosionDef",
		"dclenanos_head_goblinsDef",
		"dclenanos_stage05_headrayDef",
		"dclenanos_stage05_headplasmaDef",
		"dclenanos_stage05_headplasmabgDef",
		"dclenanos_stage05_headDef",
		"dclenanos_stage05_grymmissileDef",
		"dclenanos_stage05_grymmissiledecalDef",
		"dclenanos_stage05_grymdebree2Def",
		"dclenanos_stage05_grymdebree1Def",
		"dclenanos_stage05_grymbossflytrailDef",
		"dclenanos_stage05_grymbossflyDef",
		"dclenanos_stage05_grymbossDef",
		"dclenanos_stage05_grymbossdecalDef",
		"dclenanos_stage05_HeadSmokeBackDef",
		"dclenanos_stage05_HeadSmokeFrontDef",
		"dclenanos_stage05_HeadSparksDef",
		"dclenanos_stage05_ScrapDef",
		"dclenanos_stage05_ScrapProjectileDef",
		"dclenanos_stage05_ScrapProjectileFXDef",
		"dclenanos_stage05_ScrapProjectileHitFXDef",
		"dclenanos_stage05_ScrapProjectileTrailDef",
		"DLCstage5_deco_modosDef",
		"DLCstage5_enanos_vigaDef"
	},
	required_sounds = {"music_stage127", "terrain_6_common", "enemies_terrain_6", "stage_27"},
	required_textures = {"go_enemies_terrain_6", "go_enemies_terrain_4", "go_stage127_bg", "go_stage127"}
}
