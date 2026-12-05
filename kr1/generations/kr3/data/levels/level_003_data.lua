return {
	required_templates = {"kr1.generations.kr3.templates.level_003_templates", "kr1.template_groups.decal_water", "kr1.template_groups.decal_bambi", "kr1.template_groups.decal_rabbit"},
	locked_hero = false,
	level_terrain_style = "tower_holder_elven_woods",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"ElvenWoodsAmbienceSound"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage03_0001",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3100,
			["render.sprites[1].name"] = "Stage03_0002",
			pos = v(512, 384)
		},
		{
			template = "decal_bambi",
			pos = v(64, 287)
		},
		{
			template = "decal_bambi",
			["render.sprites[1].flip_x"] = true,
			pos = v(118, 318),
			["render.sprites[1].scale"] = v(0.7, 0.7)
		},
		{
			template = "decal_crane",
			pos = v(853, 143)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(497, 68)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.767945,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(1031, -204),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.471239,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(991, -25),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.471239,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(998, -9),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.471239,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(974, -7),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_water_2",
			pos = v(963, 14),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.785398,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(912, 30),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = -0.523599,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(721, 34),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.628319,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(937, 37),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.628319,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(908, 47),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = -0.523599,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(733, 53),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.785398,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(889, 81),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = -0.523599,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(741, 87),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = -0.767945,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(769, 96),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.785398,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(870, 99),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.785398,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(834, 113),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_water_2",
			pos = v(796, 124),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.541052,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(792, 142),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_stones_water_2",
			pos = v(658, 299),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_2_b",
			pos = v(597, 380),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 1.448623,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(111, 414),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 1.047198,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(85, 423),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_2_2",
			pos = v(593, 423),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_2_1",
			pos = v(593, 425),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_2_4",
			pos = v(593, 425),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_2_3",
			pos = v(593, 425),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_3_b",
			pos = v(55, 442),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 1.832596,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(331, 450),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_water_1",
			pos = v(553, 477),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.453786,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(474, 482),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_water_2",
			pos = v(527, 492),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.628319,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(509, 512),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_3_2",
			pos = v(28, 514),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_3_3",
			pos = v(28, 514),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_3_5",
			pos = v(28, 514),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_3_6",
			pos = v(28, 514),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_3_1",
			pos = v(28, 514),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_3_4",
			pos = v(28, 514),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.575959,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(476, 515),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_water_2",
			pos = v(-8, 588),
			["render.sprites[1].scale"] = v(0.7, 0.7)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.453786,
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(-38, 596),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_stones_water_1",
			pos = v(440, 600),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0.436332,
			["render.sprites[1].name"] = "decal_water_wave_1_play",
			pos = v(-56, 616),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_1_b",
			pos = v(369, 702),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_1_3",
			pos = v(359, 757),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_1_4",
			pos = v(359, 757),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_1_2",
			pos = v(359, 757),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_loop",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_s03_cascade_1_1",
			pos = v(359, 757),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_rabbit",
			pos = v(303, 103)
		},
		{
			template = "decal_rabbit",
			pos = v(803, 583)
		},
		{
			template = "decal_rabbit",
			pos = v(791, 634)
		},
		{
			template = "decal_s03_bridge",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage3_bridge",
			pos = v(175, 426),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(945, 25),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(800, 123),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(1014, 294),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(294, 439),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(375, 462),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(559, 479),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["editor.device_profile_min"] = "hi",
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(497, 508),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(-79, 612),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = -0.244346,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			["editor.device_profile_min"] = "hi",
			pos = v(953, 42),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = -1.029744,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			["editor.device_profile_min"] = "hi",
			pos = v(900, 91),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = -0.191986,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			["editor.device_profile_min"] = "hi",
			pos = v(123, 426),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = 0.349066,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			["editor.device_profile_min"] = "hi",
			pos = v(310, 456),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			["editor.device_profile_min"] = "hi",
			pos = v(413, 473),
			["render.sprites[1].r"] = -0,
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = -0.628319,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			["editor.device_profile_min"] = "hi",
			pos = v(526, 517),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = 0.069813,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			pos = v(-76, 636),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			["editor.r"] = -0.069813,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(985, 169)
		},
		{
			["editor.r"] = 1.48353,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(696, 730)
		},
		{
			["editor.r"] = 1.658063,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(746, 730)
		},
		{
			template = "plant_magic_blossom",
			pos = v(865, 158)
		},
		{
			template = "plant_magic_blossom",
			pos = v(235, 495)
		},
		{
			template = "river_object_controller"
		},
		{
			["tower.holder_id"] = "28",
			template = "tower_barrack_2",
			["editor.game_mode"] = 3,
			pos = v(378, 531),
			["tower.default_rally_pos"] = v(294, 616)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(575, 142),
			["tower.default_rally_pos"] = v(480, 179)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(375, 151),
			["tower.default_rally_pos"] = v(481, 155)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(175, 199),
			["tower.default_rally_pos"] = v(220, 282)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(787, 229),
			["tower.default_rally_pos"] = v(787, 314)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(486, 258),
			["tower.default_rally_pos"] = v(481, 199)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(311, 289),
			["tower.default_rally_pos"] = v(289, 240)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(729, 354),
			["tower.default_rally_pos"] = v(719, 309)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(881, 357),
			["tower.default_rally_pos"] = v(850, 296)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 1,
			pos = v(378, 531),
			["tower.default_rally_pos"] = v(294, 616)
		},
		{
			["tower.holder_id"] = "28",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 2,
			pos = v(378, 531),
			["tower.default_rally_pos"] = v(294, 616)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(585, 532),
			["tower.default_rally_pos"] = v(563, 608)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(722, 557),
			["tower.default_rally_pos"] = v(688, 651)
		},
		{
			["tunnel.pick_fx"] = "fx_waterfall_splash",
			["tunnel.place_pi"] = 4,
			template = "tunnel",
			["tunnel.place_fx"] = "fx_waterfall_splash",
			["tunnel.pick_pi"] = 3,
			pos = v(0, 0)
		}
	},
	invalid_path_ranges = {{
		flags = 4294967295,
		path_id = 3,
		from = 64
	}},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {}
	}, {
		max_upgrade_level = 3,
		locked_towers = {}
	}, {
		max_upgrade_level = 3,
		locked_towers = {"tower_build_archer", "tower_build_mage"}
	}},
	nav_mesh = {
		{4, 5, 2},
		{1, 6, 3},
		{2, 6, nil, 2},
		{nil, 7, 1},
		{7, 10, 6, 1},
		{5, 9, 3, 2},
		{8, 11, 5, 4},
		{nil, 11, 7, 4},
		{10, nil, nil, 6},
		{11, nil, 9, 5},
		{8, nil, 10, 7}
	},
	required_sounds = {"music_stage51", "ElvenWoodsAmbienceSounds", "ElvesLevelThreeSounds", "ElvesPlants", "ElvesCreepHyena"},
	required_textures = {"go_enemies_elven_woods", "go_stage51", "go_stage51_bg", "go_stages_elven_woods"}
}
