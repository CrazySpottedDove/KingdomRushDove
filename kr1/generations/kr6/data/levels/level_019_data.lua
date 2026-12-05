return {
	custom_spawn_pos = {{
		pos = v(282, 426)
	}, {
		pos = v(311, 374)
	}, {
		pos = v(390, 400)
	}, {
		pos = v(460, 400)
	}},
	custom_start_pos = {
		pos = v(400, 385),
		zoom = 1.3
	},
	entities_list = {
		{
			max_delay = 13,
			min_delay = 7,
			only_on_preparation = true,
			sounds = {"Terrain1AmbienceSoundBirds", "Terrain1AmbienceSoundWind", "Terrain1AmbienceSoundCicadas", "Update1AmbienceSoundGrizzlyRoar", "Update1AmbienceSoundHushOwl"},
			template = "background_sounds"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(730, 347),
			template = "bandit_princess_bandit"
		},
		{
			["editor.game_mode"] = 1,
			emoji_start_delay = 1,
			pos = v(680, 350),
			template = "bandit_princess_blackguard"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(780, 353),
			template = "bandit_princess_trickster"
		},
		{
			template = "controller_stage_207_bushes"
		},
		{
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage219_0001",
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			pos = v(-70, 400),
			template = "decal_defend_point"
		},
		{
			["editor.flip"] = 0,
			pos = v(-93, 302),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(-59, 515),
			template = "decal_defense_flag"
		},
		{
			pos = v(520, 259),
			["render.sprites[1].flip_x"] = true,
			template = "decal_stage_207_bush"
		},
		{
			pos = v(331, 264),
			template = "decal_stage_207_bush"
		},
		{
			pos = v(774, 471),
			template = "decal_stage_207_bush"
		},
		{
			pos = v(426, 482),
			["render.sprites[1].flip_x"] = true,
			template = "decal_stage_207_bush"
		},
		{
			pos = v(304, 581),
			template = "decal_stage_207_bush"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_219_mask_1"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_219_mask_2"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_219_mask_3"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_219_mask_4"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_219_mask_5"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_219_owl"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 4,
			["editor.r"] = -1.5882496193,
			pos = v(719, 113),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 3,
			["editor.r"] = -0,
			pos = v(1050, 370),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 2,
			["editor.r"] = -0,
			pos = v(1050, 414),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 1,
			["editor.r"] = -0,
			pos = v(1052, 635),
			template = "editor_wave_flag"
		},
		{
			pos = v(512, 384),
			template = "stage_219_water_1"
		},
		{
			pos = v(512, 384),
			template = "stage_219_water_2"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(600, 385),
			template = "tower_barracks_stage_219",
			["tower.default_rally_pos"] = v(710, 360),
			["tower.holder_id"] = "21_barracks_test",
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(588, 164),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(691, 194),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(761, 256),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(670, 286),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(901, 288),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(836, 346),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(220, 313),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(245, 400),
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(381, 320),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(447, 392),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(801, 411),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(735, 362),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(326, 470),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(353, 411),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(492, 511),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(536, 462),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(730, 513),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(646, 471),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(851, 513),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(792, 599),
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(905, 432),
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(937, 374),
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(575, 599),
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(642, 562),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "4"
		}
	},
	invalid_path_ranges = {{
		from = 22,
		path_id = 5,
		to = 49
	}},
	level_mode_overrides = {{}, {}, {
		available_towers = {"tower_build_light_priestess", "tower_build_tree"},
		locked_towers = {}
	}},
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_1_1,
	level_terrain_type = 5,
	locked_hero = false,
	nav_mesh = {
		[1] = {13, 2},
		[10] = {9, 7, 11},
		[11] = {10, 12, 12},
		[13] = {12, 2, 1, 12},
		[2] = {
			[1] = 3,
			[3] = 1,
			[4] = 13
		},
		[3] = {5, 4, 2},
		[4] = {
			[1] = 5,
			[3] = 3
		},
		[5] = {6, 4, 3, 7},
		[6] = {
			[1] = 8,
			[3] = 5,
			[4] = 7
		},
		[7] = {8, 5, 10, 9},
		[8] = {
			[2] = 6,
			[3] = 7,
			[4] = 9
		},
		[9] = {
			[2] = 8,
			[3] = 10
		}
	},
	required_exoskeletons = {"stage_207_ambush_bushDef", "stage_207_ambush_out_fxDef", "stage_1_water_1Def", "stage_1_water_2Def", "easter_egg_owl_stage_1Def"},
	required_sounds = {"music_stage219", "enemies_kr6_bandits", "enemies_T1", "stage_219", "stage_207", "terrain_1_common", "terrain_1_common_kr6", "update_1_common"},
	required_templates = {"kr1.generations.kr6.templates.level_019_templates", "kr1.generations.kr6.templates.level_007_templates"},
	required_textures = {"go_stage207", "go_stage219_bg", "go_stage219", "go_enemies_T1", "go_enemies_kr6_bandits"},
	unlock_towers = {"tower_owl"}
}
