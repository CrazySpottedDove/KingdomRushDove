return {
	required_templates = {"kr1.generations.kr3.templates.level_004_templates", "kr1.template_groups.birds", "kr1.template_groups.decal_bambi", "kr1.template_groups.decal_gnoll_burner"},
	level_terrain_style = "tower_holder_elven_woods",
	locked_hero = false,
	max_upgrade_level = 6,
	custom_spawn_pos = v(303, 570),
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"ElvenWoodsAmbienceSound"}
		},
		{
			template = "birds_controller",
			destinations = {v(1047, 298), v(1054, 275), v(777, 828), v(743, 823), v(743, 823), v(184, 825)},
			origins = {v(507, -54), v(514, -77), v(1053, 391), v(1054, 368), v(1054, 368), v(-26, 309)}
		},
		{
			["render.sprites[1].sort_y"] = 344,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage04_0002",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage04_0001",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3100,
			["render.sprites[1].name"] = "Stage04_0005",
			pos = v(512, 384)
		},
		{
			template = "decal_bambi",
			["render.sprites[1].flip_x"] = true,
			pos = v(836, 608)
		},
		{
			template = "decal_bambi",
			["motion.max_speed"] = 30,
			pos = v(734, 634),
			["render.sprites[1].scale"] = v(0.7, 0.7),
			run_offset = v(34, 0)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(300, 718)
		},
		{
			template = "decal_george_jungle",
			pos = v(0, 0)
		},
		{
			template = "decal_s04_charcoal_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(540, 114),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(491, 143),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-66, 168),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(436, 191),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(11, 198),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-154, 205),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(126, 205),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-87, 221),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(63, 224),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(583, 95),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(608, 111),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(422, 142),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(11, 166),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(553, 178),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(73, 181),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(501, 190),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(97, 203),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(18, 217),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-30, 231),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-183, 243),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-143, 260),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_3",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(608, 111),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_3",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(18, 144),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_3",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(591, 149),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_3",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(73, 154),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_3",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-179, 172),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_3",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-112, 184),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_charcoal_3",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(478, 222),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_land_1",
			["render.sprites[1].z"] = 1401,
			["render.sprites[1].name"] = "Stage04_0003",
			pos = v(512, 384)
		},
		{
			template = "decal_s04_land_2",
			["render.sprites[1].z"] = 1200,
			["render.sprites[1].name"] = "Stage04_0004",
			pos = v(512, 384)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(6, 66),
			["render.sprites[1].scale"] = v(0.8, 1)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(538, 72),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(601, 76),
			["render.sprites[1].scale"] = v(0.78, 0.78)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-145, 89),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(76, 92),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-53, 106),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(496, 120),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(422, 123),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(566, 126),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(12, 133),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-84, 134),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-163, 142),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(558, 163),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(129, 164),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(40, 167),
			["render.sprites[1].scale"] = v(0.9, 0.9)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(451, 167),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-111, 170),
			["render.sprites[1].scale"] = v(0.9, 0.9)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-30, 178),
			["render.sprites[1].scale"] = v(0.8, 0.9)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(75, 194),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(17, 203),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-169, 214),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-78, 235),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s04_tree_burn",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-136, 237),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_tree_ewok",
			path_id = 5,
			pos = v(0, 0)
		},
		{
			template = "decal_tree_ewok",
			path_id = 6,
			pos = v(0, 0)
		},
		{
			["editor.r"] = -1.396263,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(715, 53)
		},
		{
			["editor.r"] = -1.396263,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(762, 53)
		},
		{
			["editor.r"] = 3.01942,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(43, 201)
		},
		{
			["editor.r"] = -0.174533,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(980, 465)
		},
		{
			["render.sprites[1].r"] = 0,
			template = "fx_s04_tree_fire_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(640, 107)
		},
		{
			["render.sprites[1].r"] = -1.570796,
			template = "fx_s04_tree_fire_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(462, 142)
		},
		{
			["render.sprites[1].r"] = 3.141593,
			template = "fx_s04_tree_fire_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(620, 164)
		},
		{
			["render.sprites[1].r"] = 1.919862,
			template = "fx_s04_tree_fire_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(38, 194)
		},
		{
			["render.sprites[1].r"] = 0,
			template = "fx_s04_tree_fire_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(165, 218)
		},
		{
			["render.sprites[1].r"] = 1.919862,
			template = "fx_s04_tree_fire_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-119, 227)
		},
		{
			["render.sprites[1].r"] = 2.617994,
			template = "fx_s04_tree_fire_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-162, 282)
		},
		{
			["render.sprites[1].r"] = 0,
			template = "fx_s04_tree_fire_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-160, 171)
		},
		{
			["render.sprites[1].r"] = 2.792527,
			template = "fx_s04_tree_fire_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(394, 185)
		},
		{
			["render.sprites[1].r"] = -0.698132,
			template = "fx_s04_tree_fire_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-83, 190)
		},
		{
			["render.sprites[1].r"] = 0,
			template = "fx_s04_tree_fire_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(432, 234)
		},
		{
			["render.sprites[1].r"] = -0.349066,
			template = "fx_s04_tree_fire_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(514, 236)
		},
		{
			["render.sprites[1].r"] = 0,
			template = "fx_s04_tree_fire_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(132, 250)
		},
		{
			["render.sprites[1].r"] = 0.349066,
			template = "fx_s04_tree_fire_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-9, 261)
		},
		{
			["render.sprites[1].r"] = 0,
			template = "fx_s04_tree_fire_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(48, 303)
		},
		{
			["render.sprites[1].r"] = -0.698132,
			template = "fx_s04_tree_fire_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(-115, 331)
		},
		{
			template = "plant_magic_blossom",
			pos = v(628, 198)
		},
		{
			template = "plant_magic_blossom",
			pos = v(307, 332)
		},
		{
			template = "plant_magic_blossom",
			pos = v(894, 494)
		},
		{
			template = "plant_magic_blossom",
			pos = v(386, 572)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_ewok",
			["editor.game_mode"] = 3,
			pos = v(827, 222),
			["tower.default_rally_pos"] = v(819, 307)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_ewok_holder",
			["editor.game_mode"] = 3,
			pos = v(276, 180),
			["tower.default_rally_pos"] = v(254, 283)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_ewok_holder",
			["editor.game_mode"] = 1,
			pos = v(303, 474),
			["tower.default_rally_pos"] = v(231, 423)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_ewok_holder",
			["editor.game_mode"] = 2,
			pos = v(303, 474),
			["tower.default_rally_pos"] = v(231, 423)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 1,
			["ui.can_click"] = false,
			pos = v(479, 127),
			["tower.default_rally_pos"] = v(510, 199)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 2,
			pos = v(479, 127),
			["tower.default_rally_pos"] = v(510, 199)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 3,
			pos = v(479, 127),
			["tower.default_rally_pos"] = v(510, 199)
		},
		{
			["tower.holder_id"] = "17",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(798, 141),
			["tower.default_rally_pos"] = v(705, 156)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 1,
			pos = v(276, 180),
			["tower.default_rally_pos"] = v(254, 283)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 2,
			pos = v(276, 180),
			["tower.default_rally_pos"] = v(254, 283)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 1,
			pos = v(827, 222),
			["tower.default_rally_pos"] = v(819, 307)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 2,
			pos = v(827, 222),
			["tower.default_rally_pos"] = v(819, 307)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(134, 265),
			["tower.default_rally_pos"] = v(227, 300)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(643, 265),
			["tower.default_rally_pos"] = v(729, 236)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(480, 273),
			["tower.default_rally_pos"] = v(389, 300)
		},
		{
			["tower.holder_id"] = "16",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(775, 354),
			["tower.default_rally_pos"] = v(764, 300)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(145, 383),
			["tower.default_rally_pos"] = v(218, 338)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(817, 444),
			["tower.default_rally_pos"] = v(880, 371)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 3,
			pos = v(303, 474),
			["tower.default_rally_pos"] = v(231, 423)
		}
	},
	invalid_path_ranges = {{
		flags = 4294967295,
		to = 122,
		from = 95,
		path_id = 1
	}, {
		flags = 4294967295,
		to = 92,
		from = 65,
		path_id = 2
	}},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {}
	}, {
		max_upgrade_level = 3,
		locked_towers = {}
	}, {
		max_upgrade_level = 3,
		locked_towers = {"tower_build_barrack", "tower_build_mage"}
	}},
	unlock_towers = {"tower_ewok", "tower_arcane"},
	nav_mesh = {
		[11] = {12, 23, 22, 24},
		[12] = {21, 16, 11, 24},
		[13] = {23, 23, nil, 14},
		[14] = {11, 13, nil, 22},
		[15] = {nil, nil, 16, 16},
		[16] = {nil, 15, 12, 21},
		[17] = {nil, 21, 24},
		[21] = {nil, 16, 12, 17},
		[22] = {11, 23, 14},
		[23] = {11, nil, 13, 22},
		[24] = {12, 11, 22}
	},
	required_sounds = {"music_stage52", "ElvesLevelFourSounds", "ElvenWoodsAmbienceSounds", "ElvesSpecialEwoks", "ElvesPlants", "ElvesCreepHyena"},
	required_textures = {"go_enemies_elven_woods", "go_stage52", "go_stage52_bg", "go_stages_elven_woods"}
}
