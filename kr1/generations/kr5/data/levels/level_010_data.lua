return {
	required_templates = {"kr1.generations.kr5.templates.level_010_templates", "kr1.template_groups.decal_terrain_2"},
	locked_hero = false,
	level_terrain_style = "tower_holder_temple",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(556, 134)
	}, {
		pos = v(1086, 256)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 600)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain2AmbienceSoundBats", "Terrain2AmbienceSoundWind"}
		},
		{
			template = "controller_stage_10_obelisk_iron",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "controller_stage_10_obelisk_wave_fixed",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "controller_stage_10_obelisk_wave_fixed",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "controller_stage_10_ymca",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage10_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(556, 134)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 10,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(1086, 256)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 10,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(1086, 439)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(490, 134)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(622, 134)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(1086, 200)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(1086, 320)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(1086, 362)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(1086, 499)
		},
		{
			template = "decal_stage_10_fire",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_10_mask",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_10_obelisk",
			pos = v(531, 545)
		},
		{
			template = "decal_stage_10_obelisk_back",
			pos = v(531, 545)
		},
		{
			template = "decal_stage_10_ymca_ground_decos",
			pos = v(1022, 586)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(-120, 491)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(1159, 538)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(33, 588)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 160,
			pos = v(-60, 206)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 207,
			pos = v(-60, 356)
		},
		{
			["editor.r"] = -3.141593,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 210,
			pos = v(-60, 396)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 210,
			pos = v(-60, 436)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 190,
			pos = v(244, 627)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 190,
			pos = v(292, 627)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 190,
			pos = v(776, 627)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(436, 180),
			["tower.default_rally_pos"] = v(483, 254.5)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(328, 192),
			["tower.default_rally_pos"] = v(382, 276.5)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(646, 204),
			["tower.default_rally_pos"] = v(544, 199.5)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(60, 296),
			["tower.default_rally_pos"] = v(129, 222.5)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "15",
			pos = v(864, 296),
			["tower.default_rally_pos"] = v(808, 231.5)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(778, 326),
			["tower.default_rally_pos"] = v(710, 277.5)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(482, 332),
			["tower.default_rally_pos"] = v(563, 389.5)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(310, 350),
			["tower.default_rally_pos"] = v(261, 288.5)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(396, 386),
			["tower.default_rally_pos"] = v(469, 457.5)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(700, 388),
			["tower.default_rally_pos"] = v(638, 330.5)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(864, 388),
			["tower.default_rally_pos"] = v(919, 468.5)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(228, 398),
			["tower.default_rally_pos"] = v(168, 339.5)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(310, 428),
			["tower.default_rally_pos"] = v(362, 505)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(780, 428),
			["tower.default_rally_pos"] = v(830, 518)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(74, 512.5),
			["tower.default_rally_pos"] = v(120, 451.5)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_flamespitter", "tower_build_arborean_emissary"},
		locked_towers = {"tower_build_royal_archers", "tower_build_arcane_wizard", "tower_build_paladin_covenant", "tower_build_tricannon", "tower_build_demon_pit", "tower_build_ballista", "tower_build_elven_stargazers", "tower_build_rocket_gunners", "tower_build_necromancer"}
	}},
	nav_mesh = {
		{6, 2},
		{3, nil, nil, 1},
		{4, 2, 1, 5},
		{7, nil, 3, 5},
		{7, 4, 3, 6},
		{8, 5, 1},
		{9, nil, 5, 8},
		{10, 9, 6},
		{11, nil, 7, 8},
		{13, 11, 8},
		{12, nil, 9, 10},
		{14, nil, 11, 13},
		{15, 12, 11, 10},
		{
			[3] = 12,
			[4] = 15
		},
		{nil, 14, 13}
	},
	required_exoskeletons = {
		"stage_10_fireDef",
		"YMCAPuntosDef",
		"HealFx1Def",
		"HealFx2Def",
		"HealFx3Def",
		"HealFx1BigDef",
		"HealFx2BigDef",
		"TeleportDecalDef",
		"TeleportFxDef",
		"StunCircleDef",
		"StunFxDef",
		"StunWhiteDef",
		"t2_dustDef",
		"t2_smokeDef"
	},
	required_sounds = {"stage_10", "music_stage110", "enemies_terrain_2", "terrain_2_common"},
	required_textures = {"go_enemies_terrain_2", "go_stage110_bg", "go_stage110", "go_stages_terrain2"},
	unlock_towers = {"tower_flamespitter_lvl4"}
}
