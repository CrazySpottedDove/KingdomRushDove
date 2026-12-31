return {
	required_sounds = {"sounds_stage_kr4_026"},
	required_templates = {"kr1.generations.kr4.templates.chino_templates", "kr1.generations.kr4.templates.level_026_templates"},
	required_textures = {"go_stage_kr4_026", "kr4_linirea", "kr4_chino", "kr4_chino_decor", "go_stage_kr4_026_decor", "kr4_chino_boss"},
	level_terrain_style = TERRAIN_STYLE_KR4_LINIREA,
	water_segments = {{2, 66, 76}, {3, 84, 94}, {3, 176, 189}, {4, 82, 93}, {5, 67, 80}},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(954, 558)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_026",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(869, 467),
			["tower.default_rally_pos"] = v(890, 562),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(769, 616),
			["tower.default_rally_pos"] = v(779, 558),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_linirea",
			pos = v(569, 477),
			["tower.default_rally_pos"] = v(608, 562),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_linirea",
			pos = v(569, 477),
			["tower.default_rally_pos"] = v(608, 562),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			editor_game_mode = GAME_MODE_IRON,
			template = "tower_engineer_1",
			pos = v(569, 477),
			["tower.default_rally_pos"] = v(608, 562),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(682, 479),
			["tower.default_rally_pos"] = v(743, 442),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(757, 277),
			["tower.default_rally_pos"] = v(756, 218),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(501, 435),
			["tower.default_rally_pos"] = v(404, 442),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(512, 623),
			["tower.default_rally_pos"] = v(513, 562),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(272, 551),
			["tower.default_rally_pos"] = v(189, 523),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(313, 277),
			["tower.default_rally_pos"] = v(311, 213),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_linirea",
			pos = v(552, 277),
			["tower.default_rally_pos"] = v(556, 213),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_linirea",
			pos = v(552, 277),
			["tower.default_rally_pos"] = v(556, 213),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			editor_game_mode = GAME_MODE_IRON,
			template = "tower_engineer_1",
			pos = v(552, 277),
			["tower.default_rally_pos"] = v(556, 213),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(425, 128),
			["tower.default_rally_pos"] = v(424, 212),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(145, 225),
			["tower.default_rally_pos"] = v(222, 264),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(555, 128),
			["tower.default_rally_pos"] = v(634, 141),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(338, 717)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(293, 716)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-116, 572)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-116, 525)
		},
		{
			["editor.r"] = -2.191045812777718,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(522, 51)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(98, 359)
		},
		{
			template = "decal_loop",
			pos = v(219, 71),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(105, 47),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, -1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(835, 62),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(972, -18),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(1.506, -1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(91, 447),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(1103, 59),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(-50, 440),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(-168, 403),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(-15, 300),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(-125, 329),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(-58, 70),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(114, 41),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(-22, 154),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_loop",
			pos = v(-169, 183),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_delayed_play",
			pos = v(52, 435),
			["render.sprites[1].anchor.x"] = 0.487,
			["render.sprites[1].anchor.y"] = 0.523,
			["render.sprites[1].name"] = "Stage_25_waves_h_run",
			["delayed_play.play_animation"] = "Stage_25_waves_h_run",
			["render.sprites[1].z"] = Z_DECALS,
			["delayed_play.idle_animation"] = false,
			["delayed_play.max_delay"] = 10,
			["delayed_play.min_delay"] = 0
		},
		{
			template = "decal_delayed_play",
			pos = v(-109, 433),
			["render.sprites[1].anchor.x"] = 0.487,
			["render.sprites[1].anchor.y"] = 0.523,
			["render.sprites[1].name"] = "Stage_25_waves_h_run",
			["delayed_play.play_animation"] = "Stage_25_waves_h_run",
			["render.sprites[1].z"] = Z_DECALS,
			["delayed_play.idle_animation"] = false,
			["delayed_play.max_delay"] = 10,
			["delayed_play.min_delay"] = 0
		},
		{
			template = "decal_delayed_play",
			pos = v(54, 218),
			["render.sprites[1].anchor.x"] = 0.677,
			["render.sprites[1].anchor.y"] = 0.5,
			["render.sprites[1].name"] = "Stage_25_waves_v_run",
			["delayed_play.play_animation"] = "Stage_25_waves_v_run",
			["render.sprites[1].z"] = Z_DECALS,
			["delayed_play.idle_animation"] = false,
			["delayed_play.max_delay"] = 10,
			["delayed_play.min_delay"] = 0
		},
		{
			template = "decal_delayed_play",
			pos = v(287, 18),
			["render.sprites[1].anchor.x"] = 0.677,
			["render.sprites[1].anchor.y"] = 0.5,
			["render.sprites[1].name"] = "Stage_25_waves_v_run",
			["delayed_play.play_animation"] = "Stage_25_waves_v_run",
			["render.sprites[1].z"] = Z_DECALS,
			["delayed_play.idle_animation"] = false,
			["delayed_play.max_delay"] = 10,
			["delayed_play.min_delay"] = 0
		},
		{
			template = "decal_delayed_play",
			pos = v(1147, 64),
			["render.sprites[1].anchor.x"] = 0.487,
			["render.sprites[1].anchor.y"] = 0.523,
			["render.sprites[1].name"] = "Stage_25_waves_h_run",
			["delayed_play.play_animation"] = "Stage_25_waves_h_run",
			["render.sprites[1].z"] = Z_DECALS,
			["delayed_play.idle_animation"] = false,
			["delayed_play.max_delay"] = 10,
			["delayed_play.min_delay"] = 0
		},
		{
			template = "decal_loop",
			pos = v(708, 34),
			["render.sprites[1].anchor.x"] = 0.572,
			["render.sprites[1].anchor.y"] = 1.175,
			["render.sprites[1].scale"] = v(-1.506, 1.506),
			["render.sprites[1].name"] = "Stage_25_reflejos_agua_run"
		},
		{
			template = "decal_defense_flag",
			pos = v(959, 620),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(959, 493),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(959, 418),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(959, 289),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(954, 563)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(954, 360)
		},
		{
			template = "decal_kr4_024_stove",
			pos = v(385, 279)
		},
		{
			template = "decal_kr4_024_stove",
			pos = v(641, 427)
		},
		{
			template = "decal_kr4_024_stove",
			pos = v(892, 217)
		},
		{
			template = "decal_kr4_024_stove",
			pos = v(596, 622)
		},
		{
			template = "decal_kr4_024_fireworks",
			pos = v(309, 438),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_024_fireworks",
			pos = v(575, 436),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal",
			pos = v(168.39, 408.88),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.1,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "Stage_25_statue",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(160.3, 274.87),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.1,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "Stage_25_statue",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(237.16, 114.98),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "Stage_25_railing_a",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(79.64, 460.36),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "Stage_25_railing_b",
			["render.sprites[1].animated"] = false
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{nil, 2, 4, 5},
		{nil, nil, 3, 4},
		{4, 7, 6, 10},
		{1, 2, 3, 5},
		{nil, 4, 10, nil},
		{3, 7, 9, 10},
		{4, nil, 8, 3},
		{7, nil, nil, 9},
		{10, 8, 12, 11},
		{5, 6, 9, 13},
		{13, 9, 12, nil},
		{9, 8, nil, nil},
		{5, 10, 11, nil}
	}
}
