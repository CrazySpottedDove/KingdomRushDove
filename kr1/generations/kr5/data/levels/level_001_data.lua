return {
	required_templates = {"kr1.template_groups.decal_water", "kr1.generations.kr5.templates.level_001_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_forest",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-68, 402)
	}, {
		pos = v(-68, 352)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(480, 412)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain1AmbienceSoundBirds"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage01_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 3,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 382)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 314)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 430)
		},
		{
			template = "decal_stage1_decos_waterfalltop",
			pos = v(1075, 163)
		},
		{
			template = "decal_stage1_waterfall1",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage1_waterfall_1",
			pos = v(1075, 164),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_stage1_waterfall2",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage1_waterfall_2",
			pos = v(418, 565),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_stage1_waterfall_ripples",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage1_waterfall_ripples",
			pos = v(906, 53),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 10,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_01_butterfly_1",
			["delayed_play.max_delay"] = 30,
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 15,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_01_butterfly_2",
			["delayed_play.max_delay"] = 35,
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_stage_01_campfire_guy_campfire",
			pos = v(242, 219)
		},
		{
			template = "decal_stage_01_decos_waterfall",
			pos = v(1076, 163)
		},
		{
			template = "decal_stage_01_elder_rune",
			["editor.game_mode"] = 1,
			pos = v(570, 190)
		},
		{
			template = "decal_stage_01_robin_hood",
			["editor.game_mode"] = 1,
			pos = v(271, 639)
		},
		{
			template = "decal_stage_01_robin_hood",
			["editor.game_mode"] = 2,
			pos = v(271, 639)
		},
		{
			template = "decal_stage_01_robin_hood",
			["editor.game_mode"] = 3,
			pos = v(271, 639)
		},
		{
			template = "decal_stage_01_wisps",
			pos = v(512, 384)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(792, 16),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(763, 60),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(719, 63),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(812, 74),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(863, 76),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(758, 102),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(821, 123),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(752, 148),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(714, 177),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(686, 230),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(610, 279),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_shine",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "props_water_shine",
			pos = v(534, 316),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = 0.767945,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(727, 17),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = 3.508112,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(862, 20),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = 0.191986,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(706, 104),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = 3.717551,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(882, 138),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = 4.363323,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(789, 174),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = 3.717551,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(718, 231),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 3101,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -2.321288,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(1128, 239),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = 4.363323,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(658, 275),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = 0.767945,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(560, 291),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -0.139626,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(510, 337),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -0.575959,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(327, 591),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -1.762783,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(463, 602),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -1.762783,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(535, 655),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -2.076942,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(626, 660),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -1.53589,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(629, 704),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -1.047198,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(564, 718),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = 0.069813,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 220,
			pos = v(1070, 435)
		},
		{
			template = "stage_01_bush",
			["editor.game_mode"] = 1,
			pos = v(83, 250)
		},
		{
			template = "stage_01_bush",
			["editor.game_mode"] = 1,
			pos = v(361, 286)
		},
		{
			template = "stage_01_bush",
			["editor.game_mode"] = 1,
			pos = v(217, 385)
		},
		{
			template = "stage_01_bush",
			["editor.game_mode"] = 1,
			pos = v(100, 400)
		},
		{
			template = "stage_01_bush",
			["editor.game_mode"] = 1,
			pos = v(920, 443)
		},
		{
			template = "stage_01_bush",
			bush_id = "1",
			["editor.game_mode"] = 1,
			pos = v(859, 537)
		},
		{
			template = "stage_01_bush",
			["editor.game_mode"] = 1,
			pos = v(655, 597)
		},
		{
			template = "stage_01_shaman",
			pos = v(982, 500)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(84, 238),
			["tower.default_rally_pos"] = v(142, 315)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(361, 274),
			["tower.default_rally_pos"] = v(300, 340)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(218, 372),
			["tower.default_rally_pos"] = v(224, 314)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(101, 388),
			["tower.default_rally_pos"] = v(73, 329)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(922, 431),
			["tower.default_rally_pos"] = v(820, 423)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(694, 436),
			["tower.default_rally_pos"] = v(734, 517)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(860, 522),
			["tower.default_rally_pos"] = v(770, 490)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(657, 583),
			["tower.default_rally_pos"] = v(675, 523)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}, {
		max_upgrade_level = 2,
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}, {
		max_upgrade_level = 2,
		locked_towers = {"tower_barrack_2", "tower_engineer_2", "tower_archer_2", "tower_mage_2"}
	}},
	nav_mesh = {{4, 2}, {3, nil, nil, 1}, {5, nil, 2, 4}, {6, 3, 1}, {7, nil, 3, 6}, {8, 5, 4}, {
		[3] = 5,
		[4] = 8
	}, {nil, 7, 6}},
	required_exoskeletons = {"stage_1_butterfly_1Def", "stage_1_butterfly_2Def", "stage_1_wisps_1Def", "stage_1_wisps_2Def", "drag_tutorialDef"},
	required_sounds = {"music_stage101", "enemies_sea_of_trees", "stage_01", "terrain_1_common"},
	required_textures = {"go_stages_sea_of_trees", "go_stage101_bg", "go_stage101", "go_enemies_sea_of_trees"}
}
