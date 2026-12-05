return {
	required_templates = {"kr1.generations.kr3.templates.level_002_templates", "kr1.template_groups.decal_bambi", "kr1.template_groups.decal_rabbit"},
	level_terrain_style = "tower_holder_elven_woods",
	locked_hero = false,
	max_upgrade_level = 6,
	custom_spawn_pos = v(180, 356),
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"ElvenWoodsAmbienceSound"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage02_0001",
			pos = v(512, 384)
		},
		{
			template = "decal_bambi",
			pos = v(136, 562),
			run_offset = v(66, 20)
		},
		{
			template = "decal_bambi",
			["render.sprites[1].flip_x"] = true,
			pos = v(663, 680),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(56, 357)
		},
		{
			template = "decal_rabbit",
			pos = v(815, 130)
		},
		{
			template = "decal_rabbit",
			pos = v(136, 489)
		},
		{
			template = "decal_rabbit",
			pos = v(185, 518)
		},
		{
			template = "decal_stage_02_bigwaves",
			pos = v(459, 634)
		},
		{
			template = "decal_stage_02_bridge_mask",
			["render.sprites[1].sort_y_offset"] = -5,
			pos = v(489, 541)
		},
		{
			template = "decal_stage_02_bridge_shadows",
			pos = v(503, 125)
		},
		{
			template = "decal_stage_02_stone_1",
			pos = v(337, 721)
		},
		{
			template = "decal_stage_02_stone_2",
			pos = v(415, 44)
		},
		{
			template = "decal_stage_02_stone_2",
			pos = v(505, 711)
		},
		{
			template = "decal_stage_02_stone_3",
			pos = v(397, 38)
		},
		{
			template = "decal_stage_02_stone_3",
			pos = v(376, 101)
		},
		{
			template = "decal_stage_02_stone_3",
			pos = v(478, 682)
		},
		{
			template = "decal_stage_02_stone_4",
			pos = v(315, 660)
		},
		{
			template = "decal_stage_02_stone_5",
			pos = v(386, 608)
		},
		{
			template = "decal_stage_02_stone_6",
			pos = v(633, 73)
		},
		{
			template = "decal_stage_02_stone_6",
			pos = v(535, 570)
		},
		{
			template = "decal_stage_02_stone_6",
			pos = v(337, 720)
		},
		{
			template = "decal_stage_02_waterfall_1",
			pos = v(347, 679)
		},
		{
			template = "decal_stage_02_waterfall_2",
			pos = v(469, 577)
		},
		{
			template = "decal_stage_02_waterfall_3",
			pos = v(455, 690)
		},
		{
			template = "decal_stage_02_waterfall_4",
			pos = v(502, 689)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(370, -11),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(468, 7),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(566, 19),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(420, 136),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(583, 136),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(410, 555),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(528, 608),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(477, 643),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(389, 654),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(460, 758),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(318, 767),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_sparks_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(398, 796),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(388, 47),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(426, 48),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(615, 79),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(636, 83),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(385, 106),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(369, 107),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(510, 565),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(522, 583),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(540, 585),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(417, 594),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(417, 609),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(400, 621),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(383, 629),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(365, 633),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(334, 653),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(554, 661),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(559, 677),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(462, 681),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(383, 689),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(546, 689),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(470, 692),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(533, 694),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(433, 695),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(489, 714),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_splash",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_splash_play",
			pos = v(316, 718),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = 1.832596,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(320, -12),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = -1.239184,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(617, 32),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = 0.750492,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(329, 46),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = 0.750492,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(552, 58),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = -1.029744,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(442, 66),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = 0.436332,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(379, 122),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = -0.558505,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(610, 159),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = -0.15708,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(469, 536),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = 0.925025,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(385, 547),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = -0.05236,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(489, 547),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = -0.436332,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(439, 552),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = 0.069813,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(570, 552),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = 1.082104,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(379, 561),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = -0.383972,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(454, 561),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = -0.488692,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(418, 570),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_3",
			["render.sprites[1].r"] = -1.151917,
			["render.sprites[1].name"] = "decal_water_wave_3_play",
			pos = v(563, 607),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_4",
			["render.sprites[1].r"] = -0.10472,
			["render.sprites[1].name"] = "decal_water_wave_4_play",
			pos = v(469, 15),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_4",
			["render.sprites[1].r"] = -0.10472,
			["render.sprites[1].name"] = "decal_water_wave_4_play",
			pos = v(342, 23),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_4",
			["render.sprites[1].r"] = -0.10472,
			["render.sprites[1].name"] = "decal_water_wave_4_play",
			pos = v(578, 46),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_4",
			["render.sprites[1].r"] = -0.10472,
			["render.sprites[1].name"] = "decal_water_wave_4_play",
			pos = v(581, 159),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_4",
			["render.sprites[1].r"] = -0.10472,
			["render.sprites[1].name"] = "decal_water_wave_4_play",
			pos = v(420, 160),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_4",
			["render.sprites[1].r"] = 0.698132,
			["render.sprites[1].name"] = "decal_water_wave_4_play",
			pos = v(360, 671),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_4",
			["render.sprites[1].r"] = -0.191986,
			["render.sprites[1].name"] = "decal_water_wave_4_play",
			pos = v(458, 733),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_4",
			["render.sprites[1].r"] = -0.261799,
			["render.sprites[1].name"] = "decal_water_wave_4_play",
			pos = v(381, 749),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_4",
			["render.sprites[1].r"] = 0.523599,
			["render.sprites[1].name"] = "decal_water_wave_4_play",
			pos = v(319, 767),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_wave_4",
			["render.sprites[1].r"] = 0.034907,
			["render.sprites[1].name"] = "decal_water_wave_4_play",
			pos = v(411, 788),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -0.244346,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(986, 208)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(986, 362)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(981, 386)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(988, 386)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(986, 409)
		},
		{
			["editor.r"] = 0.20944,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(986, 622)
		},
		{
			["tower.holder_id"] = "27",
			template = "tower_barrack_1",
			["editor.game_mode"] = 1,
			["barrack.rally_pos"] = v(308, 249),
			pos = v(258, 199),
			["tower.default_rally_pos"] = v(308, 249)
		},
		{
			["tower.holder_id"] = "28",
			template = "tower_barrack_1",
			["editor.game_mode"] = 3,
			pos = v(397, 334),
			["tower.default_rally_pos"] = v(387, 283)
		},
		{
			["tower.holder_id"] = "29",
			template = "tower_barrack_1",
			["editor.game_mode"] = 3,
			pos = v(592, 384),
			["tower.default_rally_pos"] = v(576, 465)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(732, 192),
			["tower.default_rally_pos"] = v(718, 291)
		},
		{
			["tower.holder_id"] = "27",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 2,
			pos = v(258, 199),
			["tower.default_rally_pos"] = v(320, 278)
		},
		{
			["tower.holder_id"] = "27",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 3,
			pos = v(258, 199),
			["tower.default_rally_pos"] = v(320, 278)
		},
		{
			["tower.holder_id"] = "28",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 1,
			pos = v(397, 334),
			["tower.default_rally_pos"] = v(387, 283)
		},
		{
			["tower.holder_id"] = "28",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 2,
			pos = v(397, 334),
			["tower.default_rally_pos"] = v(387, 283)
		},
		{
			["tower.holder_id"] = "26",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(655, 334),
			["tower.default_rally_pos"] = v(650, 274)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(274, 335),
			["tower.default_rally_pos"] = v(262, 279)
		},
		{
			["tower.holder_id"] = "29",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 1,
			pos = v(592, 384),
			["tower.default_rally_pos"] = v(576, 465)
		},
		{
			["tower.holder_id"] = "29",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 2,
			pos = v(592, 384),
			["tower.default_rally_pos"] = v(576, 465)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(717, 384),
			["tower.default_rally_pos"] = v(745, 316)
		},
		{
			["tower.holder_id"] = "20",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(339, 388),
			["tower.default_rally_pos"] = v(326, 469)
		},
		{
			["tower.holder_id"] = "25",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(264, 508),
			["tower.default_rally_pos"] = v(247, 433)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(729, 509),
			["tower.default_rally_pos"] = v(703, 462)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_mage_3", "tower_engineer_3"}
	}, {
		max_upgrade_level = 3,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_mage_3", "tower_engineer_3"}
	}, {
		max_upgrade_level = 3,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_build_mage", "tower_build_engineer"}
	}},
	nav_mesh = {
		[20] = {28, 25, 24, 27},
		[21] = {nil, 26, 27},
		[22] = {nil, nil, 25, 23},
		[23] = {nil, 22, 26, 21},
		[24] = {20, 25, nil, 27},
		[25] = {22, nil, nil, 20},
		[26] = {23, 22, 29, 21},
		[27] = {21, 24},
		[28] = {29, 20, 20, 27},
		[29] = {26, 22, 28, 26}
	},
	required_sounds = {"music_stage50", "ElvenWoodsAmbienceSounds"},
	required_textures = {"go_enemies_elven_woods", "go_stage50", "go_stage50_bg", "go_stages_elven_woods"}
}
