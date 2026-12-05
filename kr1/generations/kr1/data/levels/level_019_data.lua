return {
	required_templates = {"kr1.generations.kr1.templates.level_019_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_snow",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_19",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 3,
			template = "decal_defend_point",
			pos = v(512, 93)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(46, 221)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(51, 448)
		},
		{
			template = "decal_frozen_mushroom",
			["click_play.achievement_flag"] = {"DEFEAT_MUSHROOM", 1},
			pos = v(874, 55)
		},
		{
			template = "decal_frozen_mushroom",
			["click_play.achievement_flag"] = {"DEFEAT_MUSHROOM", 2},
			pos = v(689, 90)
		},
		{
			template = "decal_frozen_mushroom",
			["click_play.achievement_flag"] = {"DEFEAT_MUSHROOM", 4},
			pos = v(190, 123)
		},
		{
			template = "decal_frozen_mushroom",
			["click_play.achievement_flag"] = {"DEFEAT_MUSHROOM", 8},
			pos = v(921, 379)
		},
		{
			template = "decal_frozen_mushroom",
			["click_play.achievement_flag"] = {"DEFEAT_MUSHROOM", 16},
			pos = v(162, 579)
		},
		{
			template = "decal_troll_burner",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_troll_burner_idle",
			pos = v(949, 512),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_troll_flag",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_troll_flag_idle",
			pos = v(976, 236),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_troll_flag",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_troll_flag_idle",
			pos = v(946, 686),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(969, 174)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(969, 614)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 60,
			pos = v(366, 723)
		},
		{
			template = "ps_stage_snow",
			pos = v(512, 768)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(726, 152),
			["tower.default_rally_pos"] = v(753, 241)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(329, 173),
			["tower.default_rally_pos"] = v(305, 282)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(405, 224),
			["tower.default_rally_pos"] = v(346, 314)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(844, 276),
			["tower.default_rally_pos"] = v(804, 221)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(466, 300),
			["tower.default_rally_pos"] = v(377, 363)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(750, 309),
			["tower.default_rally_pos"] = v(701, 257)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(228, 322),
			["tower.default_rally_pos"] = v(232, 254)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(606, 412),
			["tower.default_rally_pos"] = v(592, 351)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(381, 462),
			["tower.default_rally_pos"] = v(362, 398)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(828, 473),
			["tower.default_rally_pos"] = v(826, 562)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(730, 485),
			["tower.default_rally_pos"] = v(714, 440)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(244, 513),
			["tower.default_rally_pos"] = v(198, 448)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(478, 559),
			["tower.default_rally_pos"] = v(528, 496)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(568, 594),
			["tower.default_rally_pos"] = v(612, 542)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_snow",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "15",
			pos = v(662, 623),
			["tower.default_rally_pos"] = v(702, 567)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			max_upgrade_level = 6,
			locked_towers = {"tower_build_barrack", "tower_build_mage"}
		}
	},
	nav_mesh = {
		{4, 6, 3},
		{3, 7, 7},
		{1, 5, 2, 2},
		{nil, 10, 6, 1},
		{6, 9, 7, 3},
		{4, 11, 5, 1},
		{5, 12, nil, 2},
		{11, 14, 9, 6},
		{8, 13, 12, 5},
		{nil, 15, 11, 4},
		{10, 15, 8, 6},
		{9, nil, nil, 7},
		{14, nil, 9, 8},
		{15, nil, 13, 8},
		{10, nil, 14, 11}
	},
	required_sounds = {"music_stage19", "MushroomSounds"},
	required_textures = {"go_enemies_ice", "go_enemies_storm", "go_stages_ice", "go_stage19", "go_stage19_bg"}
}
