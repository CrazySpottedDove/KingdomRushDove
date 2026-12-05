return {
	required_templates = {"kr1.template_groups.decal_water", "kr1.template_groups.decal_arborean_baby_clickeable", "kr1.generations.kr5.templates.level_003_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_forest",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(200, 524)
	}, {
		pos = v(828, 544)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 500)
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
			template = "controller_stage_03_arborean_babies",
			pos = v(829, 120)
		},
		{
			template = "decal_arborean_baby_clickeable",
			pos = v(829, 120)
		},
		{
			template = "decal_arborean_baby_clickeable",
			["render.sprites[1].flip_x"] = true,
			pos = v(160, 171)
		},
		{
			template = "decal_arborean_baby_clickeable",
			["render.sprites[1].flip_x"] = true,
			pos = v(-105, 473)
		},
		{
			template = "decal_arborean_baby_clickeable",
			pos = v(1090, 524)
		},
		{
			template = "decal_arborean_baby_clickeable",
			pos = v(165, 604)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage03_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 9,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(200, 524)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(828, 544)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(210, 466)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(804, 494)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(180, 572)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(852, 598)
		},
		{
			["delayed_play.min_delay"] = 10,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_03_butterfly_1",
			["delayed_play.max_delay"] = 30,
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 15,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_03_butterfly_2",
			["delayed_play.max_delay"] = 35,
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 12,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_03_butterfly_3",
			["delayed_play.max_delay"] = 32,
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_stage_03_elder_rune",
			["editor.game_mode"] = 1,
			pos = v(305, 663)
		},
		{
			template = "decal_stage_03_fat_arborean",
			pos = v(207, 415)
		},
		{
			template = "decal_stage_03_heart_back_waves",
			pos = v(508, 430)
		},
		{
			template = "decal_stage_03_heart_front_waves",
			pos = v(508, 428)
		},
		{
			template = "decal_stage_03_river",
			pos = v(450, 73)
		},
		{
			template = "decal_stage_03_wisps",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -1.850049,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(391, 25),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -2.024582,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(443, 64),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1401,
			template = "decal_waterfall_waves",
			["render.sprites[1].r"] = -1.518436,
			["render.sprites[1].name"] = "props_waterfall_waves",
			pos = v(471, 125),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -2.234021,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 170,
			pos = v(597, 74)
		},
		{
			["editor.r"] = -2.181662,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 170,
			pos = v(641, 74)
		},
		{
			["editor.r"] = -0.10472,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 170,
			pos = v(1070, 248)
		},
		{
			template = "stage3_decos_barriles1",
			pos = v(160, 125)
		},
		{
			template = "stage3_decos_barriles2",
			pos = v(1134, 360)
		},
		{
			template = "stage_3_treeTop",
			pos = v(512, 385)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(652, 232),
			["tower.default_rally_pos"] = v(695, 175.5)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(64, 244),
			["tower.default_rally_pos"] = v(102, 317.5)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(386, 254),
			["tower.default_rally_pos"] = v(298, 219.5)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(865, 280),
			["tower.default_rally_pos"] = v(864, 216.5)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(246, 293),
			["tower.default_rally_pos"] = v(170, 261.5)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(958, 301),
			["tower.default_rally_pos"] = v(952, 228)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(100, 390),
			["tower.default_rally_pos"] = v(11, 365.5)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(937, 446),
			["tower.default_rally_pos"] = v(960, 382)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(83, 540),
			["tower.default_rally_pos"] = v(102, 482.5)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(924, 582),
			["tower.default_rally_pos"] = v(885, 535.5)
		},
		{
			template = "trees_heart_of_the_arborean_decal",
			pos = v(508, 430)
		},
		{
			template = "trees_heart_of_the_arborean_shaman_decal",
			pos = v(510, 332)
		},
		{
			template = "trees_heart_of_the_arborean_shaman_water_decal",
			pos = v(510, 332)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {}
	}, {
		max_upgrade_level = 3,
		locked_towers = {}
	}, {
		max_upgrade_level = 3,
		locked_towers = {}
	}},
	nav_mesh = {{4, 2}, {4, 3, nil, 1}, {8, nil, nil, 2}, {5, nil, 1}, {6, nil, 4}, {7, nil, 5}, {9, nil, 6}, {
		[3] = 3,
		[4] = 10
	}, {nil, 10, 7}, {nil, 8, nil, 9}},
	required_exoskeletons = {
		"wavesDef",
		"heartDef",
		"shamanDef",
		"heartExplosionDef",
		"stage03RiverDef",
		"explosiondecalDef",
		"explosionDef",
		"riverDef",
		"heart_back_wavesDef",
		"heart_front_wavesDef",
		"heart_proyectileDef",
		"heart_trailDef",
		"stage_3_butterfly_2Def",
		"stage_3_butterfly_1Def",
		"stage_3_butterfly_3Def",
		"stage_3_wisps_1Def",
		"stage_3_wisps_2Def"
	},
	required_sounds = {"music_stage103", "enemies_sea_of_trees", "stage_03", "terrain_1_common"},
	required_textures = {"go_enemies_sea_of_trees", "go_stage103_bg", "go_stage103", "go_stages_sea_of_trees"}
}
