return {
	required_templates = {"kr1.generations.kr6.templates.level_023_templates"},
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_3_11,
	max_upgrade_level = 6,
	locked_hero = false,
	level_terrain_type = 5,
	custom_spawn_pos = {{
		pos = v(365, 613)
	}, {
		pos = v(262, 577)
	}, {
		pos = v(440, 613)
	}, {
		pos = v(215, 540)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(440, 480)
	},
	entities_list = {
		{
			template = "background_sounds_kr5",
			only_on_preparation = true,
			min_delay = 7,
			max_delay = 13,
			sounds = {"Terrain1AmbienceSoundBirds", "Terrain1AmbienceSoundWind", "Terrain1AmbienceSoundCicadas"}
		},
		{
			["render.sprites[1].name"] = "stage_223_export0016",
			template = "decal_background",
			["render.sprites[1].z"] = 1399,
			pos = v(512, 384)
		},
		{
			["render.sprites[1].name"] = "stage_223_export0006",
			template = "decal_background",
			["render.sprites[1].z"] = 3100,
			pos = v(512, 384)
		},
		{
			["render.sprites[1].hidden"] = true,
			template = "decal_background",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage_223_export0010",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].z"] = 3000,
			template = "decal_background",
			["render.sprites[1].name"] = "stage_223_export0008",
			["render.sprites[1].sort_y_offset"] = 14,
			pos = v(512, 384)
		},
		{
			["render.sprites[1].hidden"] = true,
			template = "decal_background",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage_223_export0015",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].hidden"] = true,
			template = "decal_background",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage_223_export0011",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].z"] = 3000,
			template = "decal_background",
			["render.sprites[1].name"] = "stage_223_export0017",
			["render.sprites[1].sort_y_offset"] = -9,
			pos = v(512, 384)
		},
		{
			["render.sprites[1].z"] = 3000,
			template = "decal_background",
			["render.sprites[1].name"] = "stage_223_export0018",
			["render.sprites[1].sort_y_offset"] = -279,
			pos = v(512, 384)
		},
		{
			["render.sprites[1].name"] = "stage_223_export0005",
			template = "decal_background",
			["render.sprites[1].z"] = 3100,
			pos = v(512, 384)
		},
		{
			["render.sprites[1].z"] = 3500,
			template = "decal_background",
			["render.sprites[1].name"] = "stage_223_export0001",
			pos = v(512, 384),
			["render.sprites[1].scale"] = v(2, 2)
		},
		{
			["render.sprites[1].name"] = "stage_223_export0004",
			template = "decal_background",
			["render.sprites[1].z"] = 3100,
			pos = v(512, 384)
		},
		{
			["render.sprites[1].name"] = "stage_223_export0007",
			template = "decal_background",
			["render.sprites[1].z"] = 3100,
			pos = v(512, 384)
		},
		{
			["render.sprites[1].hidden"] = true,
			template = "decal_background",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage_223_export0014",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].name"] = "Stage223_0001",
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			pos = v(512, 384)
		},
		{
			template = "decal_defend_point",
			["editor.orientation"] = 4,
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(257, 728)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(184, 725)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(340, 725)
		},
		{
			template = "decal_stage_223_light",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_223_panoramix",
			["editor.game_mode"] = 1,
			pos = v(987, 430)
		},
		{
			template = "decal_stage_223_panoramix_cauldron",
			["editor.game_mode"] = 1,
			pos = v(958, 429)
		},
		{
			template = "decal_stage_223_panoramix_mushroom_blue",
			["editor.game_mode"] = 1,
			pos = v(966, 404)
		},
		{
			template = "decal_stage_223_panoramix_mushroom_red",
			["editor.game_mode"] = 1,
			pos = v(1004, 404)
		},
		{
			template = "decal_stage_223_panoramix_mushroom_yellow",
			["editor.game_mode"] = 1,
			pos = v(1015, 440)
		},
		{
			template = "decal_stage_223_panoramix",
			["editor.game_mode"] = 8,
			pos = v(987, 430)
		},
		{
			template = "decal_stage_223_panoramix_cauldron",
			["editor.game_mode"] = 8,
			pos = v(958, 429)
		},
		{
			template = "decal_stage_223_panoramix_mushroom_blue",
			["editor.game_mode"] = 8,
			pos = v(966, 404)
		},
		{
			template = "decal_stage_223_panoramix_mushroom_red",
			["editor.game_mode"] = 8,
			pos = v(1004, 404)
		},
		{
			template = "decal_stage_223_panoramix_mushroom_yellow",
			["editor.game_mode"] = 8,
			pos = v(1015, 440)
		},
		{
			template = "decal_stage_223_plants_01",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_223_plants_02",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_223_wisps",
			pos = v(512, 384)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -1.3962634015955,
			["editor.path_id"] = 1,
			["editor.len"] = 130,
			pos = v(702, 91)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -1.3962634015955,
			["editor.path_id"] = 2,
			["editor.len"] = 130,
			pos = v(751, 91)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -2.9845130209103,
			["editor.path_id"] = 3,
			["editor.len"] = 130,
			pos = v(197, 184)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -0.78539816339748,
			["editor.path_id"] = 6,
			["editor.len"] = 130,
			pos = v(912, 193)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -2.8972465583106,
			["editor.path_id"] = 4,
			["editor.len"] = 130,
			pos = v(38, 336)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -2.8921309791485e-14,
			["editor.path_id"] = 7,
			["editor.len"] = 130,
			pos = v(1051, 357)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = -3.0543261909901,
			["editor.path_id"] = 5,
			["editor.len"] = 130,
			pos = v(23, 520)
		},
		{
			template = "editor_wave_flag",
			["editor.r"] = 0.034906585039857,
			["editor.path_id"] = 8,
			["editor.len"] = 130,
			pos = v(955, 587)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "10",
			["editor.game_mode"] = 0,
			pos = v(823, 173),
			["tower.default_rally_pos"] = v(719, 228)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "1",
			["editor.game_mode"] = 0,
			pos = v(151, 223),
			["tower.default_rally_pos"] = v(232, 278)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "6",
			["editor.game_mode"] = 0,
			pos = v(493, 285),
			["tower.default_rally_pos"] = v(491, 209)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "11",
			["editor.game_mode"] = 0,
			pos = v(906, 298),
			["tower.default_rally_pos"] = v(819, 353)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "5",
			["editor.game_mode"] = 0,
			pos = v(288, 348),
			["tower.default_rally_pos"] = v(195, 322)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "9",
			["editor.game_mode"] = 0,
			pos = v(710, 352),
			["tower.default_rally_pos"] = v(793, 316)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "2",
			["editor.game_mode"] = 0,
			pos = v(63, 426),
			["tower.default_rally_pos"] = v(162, 425)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "12",
			["editor.game_mode"] = 0,
			pos = v(921, 475),
			["tower.default_rally_pos"] = v(819, 479)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "8",
			["editor.game_mode"] = 0,
			pos = v(708, 480),
			["tower.default_rally_pos"] = v(797, 524)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "4",
			["editor.game_mode"] = 0,
			pos = v(290, 489),
			["tower.default_rally_pos"] = v(228, 558)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "3",
			["editor.game_mode"] = 0,
			pos = v(114, 568),
			["tower.default_rally_pos"] = v(192, 527)
		},
		{
			template = "tower_holder_terrain_3_11",
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_11,
			["ui.nav_mesh_id"] = "13",
			["editor.game_mode"] = 0,
			pos = v(869, 585),
			["tower.default_rally_pos"] = v(772, 565)
		},
		{
			template = "tower_stage_223_druid",
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7",
			["editor.game_mode"] = 0,
			pos = v(494, 485),
			["tower.default_rally_pos"] = v(626, 223)
		}
	},
	invalid_path_ranges = {{
		path_id = 1,
		from = 175,
		flags = NF_ALL
	}, {
		path_id = 2,
		from = 177,
		flags = NF_ALL
	}},
	level_mode_overrides = {{}, {}, {
		available_towers = {"tower_build_archer", "tower_build_engineer"},
		locked_towers = {}
	}},
	nav_mesh = {
		{5, 2},
		{5, 3, nil, 1},
		{4, nil, nil, 2},
		{7, nil, 2, 5},
		{6, 4, 1},
		{9, 7, 5},
		{8, nil, 4, 6},
		{12, nil, 7, 9},
		{11, 8, 6, 10},
		{11, 9, 6},
		{nil, 12, 9, 10},
		{nil, 13, 8, 11},
		{
			[3] = 8,
			[4] = 12
		}
	},
	required_exoskeletons = {"stage223_lightDef", "stage223_plants_01Def", "stage223_plants_02Def", "stage223_wispsDef", "stage223_decalDef"},
	required_sounds = {"music_stage223", "enemies_UPDATE2", "stage_223", "terrain_1_common", "terrain_1_common_kr6"},
	required_textures = {"go_stage223_bg", "go_stage223", "go_enemies_UPDATE2"}
}
