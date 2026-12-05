return {
	required_templates = {"kr1.generations.kr5.templates.level_005_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_wildboar",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-68, 414)
	}, {
		pos = v(551, 90)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(360, 328)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain1AmbienceSoundWind"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage05_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 6,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(550, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 414)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(490, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(617, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 349)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 470)
		},
		{
			template = "decal_stage_05_elder_rune",
			["editor.game_mode"] = 1,
			pos = v(931, 622)
		},
		{
			template = "decal_stage_05_elder_rune_base",
			pos = v(931, 622)
		},
		{
			template = "decal_stage_05_elder_rune_static",
			["editor.game_mode"] = 2,
			pos = v(931, 622)
		},
		{
			template = "decal_stage_05_elder_rune_static",
			["editor.game_mode"] = 3,
			pos = v(931, 622)
		},
		{
			["editor.r"] = 0.226893,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1103, 556)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(285, 696)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(329, 696)
		},
		{
			["editor.r"] = 1.22173,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(709, 696)
		},
		{
			template = "stage_05_bridge_mask_left",
			pos = v(512, 384)
		},
		{
			template = "stage_05_bridge_mask_right",
			pos = v(512, 384)
		},
		{
			template = "stage_05_trees_mask",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_blocked_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(458, 170),
			["tower.default_rally_pos"] = v(540, 215)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blocked_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(224, 360),
			["tower.default_rally_pos"] = v(148, 313)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_blocked_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(990, 326),
			["tower.default_rally_pos"] = v(910, 338)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(117, 211),
			["tower.default_rally_pos"] = v(187, 273)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(580, 297),
			["tower.default_rally_pos"] = v(491, 314)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(31, 313),
			["tower.default_rally_pos"] = v(105, 363)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(352, 438),
			["tower.default_rally_pos"] = v(443, 470)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(570, 442),
			["tower.default_rally_pos"] = v(512, 384)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(669, 452),
			["tower.default_rally_pos"] = v(633, 390)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(159, 494),
			["tower.default_rally_pos"] = v(212, 443)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(830, 380),
			["tower.default_rally_pos"] = v(894, 332)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(941, 442),
			["tower.default_rally_pos"] = v(988, 419)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(424, 565),
			["tower.default_rally_pos"] = v(384, 518)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(717, 584),
			["tower.default_rally_pos"] = v(666, 542)
		},
		{
			["tunnel.name"] = "1",
			["tunnel.place_pi"] = 5,
			template = "tunnel_KR5",
			["tunnel.pick_pi"] = 3,
			pos = v(666, 208)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		available_towers = {"tower_build_arcane_wizard", "tower_build_paladin_covenant"},
		locked_towers = {"tower_build_royal_archers", "tower_build_tricannon", "tower_build_arborean_emissary", "tower_build_demon_pit", "tower_build_elven_stargazers"}
	}},
	nav_mesh = {
		{4, 3, nil, 2},
		{7, 4, 1},
		{5, nil, 1, 4},
		{5, 3, 1, 2},
		{8, 6, 4, 7},
		{11, nil, 3, 5},
		{9, 5, 2},
		{10, nil, 5, 9},
		{12, 8, 7},
		{12, 11, 8, 9},
		{
			[3] = 6,
			[4] = 10
		},
		{14, 13, 9},
		{
			[3] = 12,
			[4] = 14
		},
		{nil, 13, 12}
	},
	required_exoskeletons = {"bear_woodcutterDef"},
	required_sounds = {"music_stage105", "enemies_sea_of_trees", "stage_05", "terrain_1_common"},
	required_textures = {"go_enemies_sea_of_trees", "go_stage105_bg", "go_stage105", "go_stages_sea_of_trees"},
	unlock_towers = {"tower_ballista_lvl4"}
}
