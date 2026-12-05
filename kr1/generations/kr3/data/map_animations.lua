local V = require("lib.klua.vector")
local v = V.v
local deco_fn = require("map_decos_functions")
local ani_paths = require("data.map_animations_paths")
local ani_paths2 = require("data.map_animations_paths2")
local i18n = require("i18n")
local function CJK(default, zh, ja, kr)
	return i18n.cjk(i18n, default, zh, ja, kr)
end
local function fc(r, g, b, a)
	return {r / 255, g / 255, b / 255, a / 255}
end
return {
	{
		id = "ma_george_shout_1",
		layer = 1,
		wait = {2, 6},
		animation = {
			to = 103,
			prefix = "ma_george_shout",
			from = 1
		},
		pos_list = {v(153, 484), v(153, 528), v(97, 490), v(210, 511), v(439, 553), v(152, 690)},
		scale_list = {v(-1, 1), v(1, 1), v(1, 1), v(-1, 1), v(1, 1), v(-1, 1)}
	},
	{
		id = "ma_venom_vine_1",
		layer = 1,
		pos = v(785, 664),
		wait = {8, 12},
		action_animation = {
			to = 79,
			prefix = "ma_venom_vine",
			from = 49
		},
		idle_animation = {
			to = 48,
			prefix = "ma_venom_vine",
			from = 1
		}
	},
	{
		id = "ma_ft_bubbles",
		layer = 1,
		pos = v(1364, 263),
		wait = {1, 3},
		animation = {
			to = 74,
			prefix = "ma_ft_bubbles",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_ft_smoke",
		layer = 1,
		pos = v(1369, 218),
		animation = {
			to = 60,
			prefix = "ma_ft_smoke",
			from = 1
		}
	},
	{
		id = "ma_hr_crystals",
		layer = 1,
		pos = v(793, 196),
		wait = {8, 12},
		animation = {
			to = 32,
			prefix = "ma_hr_crystals",
			from = 1
		}
	},
	{
		id = "ma_hr_sparks",
		layer = 1,
		pos = v(793, 194),
		wait = {4, 8},
		animation = {
			to = 42,
			prefix = "ma_hr_sparks",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_lake_water_sparks",
		layer = 1,
		pos = v(845, 503),
		animation = {
			to = 24,
			prefix = "ma_lake_water_sparks",
			from = 1
		}
	},
	{
		id = "ma_lake_crystals",
		layer = 1,
		pos = v(848, 495),
		wait = {8, 12},
		animation = {
			to = 43,
			prefix = "ma_lake_crystals",
			from = 1
		}
	},
	{
		id = "ma_lake_sparks",
		layer = 1,
		pos = v(845, 495),
		wait = {4, 8},
		animation = {
			to = 45,
			prefix = "ma_lake_sparks",
			from = 1
		}
	},
	{
		id = "ma_lake_serpent",
		layer = 1,
		wait = {6, 12},
		pos_list = {v(846, 496), v(846, 496)},
		scale_list = {v(1, 1), v(-1, 1)},
		animation = {
			to = 66,
			prefix = "ma_lake_serpent",
			from = 1
		}
	},
	{
		id = "ma_metro_spider_1",
		layer = 2,
		pos = v(1721, 632),
		wait = {3, 5},
		animation = {
			to = 35,
			prefix = "ma_metro_spider_1",
			from = 1
		}
	},
	{
		id = "ma_metro_spider_2",
		layer = 2,
		pos = v(1783, 671),
		wait = {3, 5},
		animation = {
			to = 36,
			prefix = "ma_metro_spider_2",
			from = 1
		}
	},
	{
		id = "ma_metro_spider_3",
		layer = 2,
		pos = v(1721, 753),
		wait = {3, 5},
		animation = {
			to = 34,
			prefix = "ma_metro_spider_3",
			from = 1
		}
	},
	{
		id = "ma_br_tree",
		layer = 1,
		pos = v(1541, 375),
		wait = {4, 8},
		action_animation = {
			to = 89,
			prefix = "ma_br_tree",
			from = 40
		},
		idle_animation = {
			to = 39,
			prefix = "ma_br_tree",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_br_castle_flame",
		layer = 1,
		pos = v(1767, 231),
		animation = {
			to = 14,
			prefix = "ma_br_castle_flame",
			from = 1
		}
	},
	{
		id = "ma_br_castle_glow",
		layer = 1,
		pos = v(1769, 266),
		wait = {1, 3},
		animation = {
			to = 90,
			prefix = "ma_br_castle_glow",
			from = 1
		}
	},
	{
		id = "ma_broom",
		layer = 1,
		pos = v(1662, 480),
		wait = {4, 10},
		animation = {
			to = 166,
			prefix = "ma_broom",
			from = 1
		}
	},
	{
		layer = 3,
		id = "ma_gryphon",
		move = {
			time = 8,
			from = v(-30, 700),
			to = v(1000, 1200)
		},
		wait = {10, 20},
		animation = {
			to = 16,
			prefix = "ma_gryphon",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_hr_worker",
		layer = 1,
		pos = v(724, 231),
		animation = {
			to = 34,
			prefix = "ma_hr_worker",
			from = 1
		}
	},
	{
		id = "ma_hr_worker_2",
		layer = 1,
		pos = v(804, 227),
		wait = {4, 10},
		animation = {
			to = 143,
			prefix = "ma_hr_worker_2",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_lake_waterfall",
		layer = 1,
		pos = v(801, 503),
		animation = {
			to = 20,
			prefix = "ma_lake_waterfall",
			from = 1
		}
	},
	{
		id = "ma_magic_flower_1",
		layer = 2,
		pos = v(498, 831),
		wait = {3, 6},
		action_animation = {
			to = 66,
			prefix = "ma_magic_flower",
			from = 36
		},
		idle_animation = {
			to = 35,
			prefix = "ma_magic_flower",
			from = 1
		}
	},
	{
		id = "ma_magic_flower_2",
		template = "ma_magic_flower_1",
		pos = v(380, 279),
		wait = {4, 8}
	},
	{
		loop = true,
		id = "ma_metro_diamond",
		layer = 1,
		pos = v(1798, 508),
		animation = {
			to = 147,
			prefix = "ma_metro_diamond",
			from = 1
		}
	},
	{
		loop = true,
		layer = 3,
		id = "ma_metro_ducks",
		move = {
			time = 10,
			from = v(800, 1100),
			to = v(1950, 500)
		},
		wait = {10, 30},
		animation = {
			to = 8,
			prefix = "ma_metro_ducks",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_pixie_1",
		layer = 1,
		pos = v(1107, 408),
		animation = {
			to = 21,
			prefix = "ma_pixie_1",
			from = 1
		}
	},
	{
		id = "ma_pixie_2",
		layer = 1,
		pos = v(1042, 425),
		wait = {5, 15},
		animation = {
			to = 77,
			prefix = "ma_pixie_2",
			from = 1
		}
	},
	{
		loop = true,
		alpha = 1,
		id = "ma_waterfall1_foam",
		layer = 1,
		pos = v(86, 439),
		animation = {
			to = 20,
			prefix = "ma_waterfall1_foam",
			from = 1
		}
	},
	{
		loop = true,
		alpha = 0.5,
		id = "ma_waterfall1_sparks",
		layer = 1,
		pos = v(67, 394),
		animation = {
			to = 20,
			prefix = "ma_waterfall1_sparks",
			from = 1
		}
	},
	{
		loop = true,
		alpha = 0.5,
		id = "ma_waterfall1_sparks_top",
		layer = 1,
		pos = v(45, 334),
		animation = {
			to = 20,
			prefix = "ma_waterfall1_sparks_top",
			from = 1
		}
	},
	{
		loop = true,
		alpha = 1,
		id = "ma_waterfall2_foam",
		layer = 1,
		pos = v(170, 470),
		animation = {
			to = 20,
			prefix = "ma_waterfall2_foam",
			from = 1
		}
	},
	{
		loop = true,
		alpha = 0.5,
		id = "ma_waterfall2_sparks",
		layer = 1,
		pos = v(167, 419),
		animation = {
			to = 20,
			prefix = "ma_waterfall2_sparks",
			from = 1
		}
	},
	{
		id = "ma_wolf",
		layer = 1,
		pos = v(920, 661),
		wait = {4, 10},
		animation = {
			to = 45,
			prefix = "ma_wolf",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_f_castle_glows",
		layer = 1,
		pos = v(1343, 535),
		animation = {
			to = 120,
			prefix = "ma_f_casle_glows",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_f_castle_spotlights",
		layer = 1,
		pos = v(1349, 536),
		animation = {
			to = 120,
			prefix = "ma_f_casle_spotlights",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_wisps_1_1",
		layer = 1,
		pos = v(1000, 552),
		animation = {
			to = 84,
			prefix = "wisps_1",
			from = 1
		}
	},
	{
		id = "ma_wisps_1_2",
		template = "ma_wisps_1_1",
		pos = v(900, 628)
	},
	{
		id = "ma_wisps_1_3",
		template = "ma_wisps_1_1",
		pos = v(1312, 407)
	},
	{
		id = "ma_wisps_1_4",
		template = "ma_wisps_1_1",
		pos = v(1140, 449)
	},
	{
		id = "ma_wisps_1_5",
		template = "ma_wisps_1_1",
		pos = v(1155, 908)
	},
	{
		loop = true,
		id = "ma_wisps_2_1",
		layer = 1,
		pos = v(1018, 462),
		animation = {
			to = 84,
			prefix = "wisps_2",
			from = 1
		}
	},
	{
		id = "ma_wisps_2_2",
		template = "ma_wisps_2_1",
		pos = v(1258, 338)
	},
	{
		id = "ma_wisps_2_3",
		template = "ma_wisps_2_1",
		pos = v(976, 348)
	},
	{
		id = "ma_wisps_2_4",
		template = "ma_wisps_2_1",
		pos = v(1139, 723)
	},
	{
		id = "ma_wisps_2_5",
		template = "ma_wisps_2_1",
		pos = v(886, 928)
	},
	{
		loop = true,
		id = "ma_wisps_3_1",
		layer = 1,
		pos = v(1177, 608),
		animation = {
			to = 84,
			prefix = "wisps_3",
			from = 1
		}
	},
	{
		id = "ma_wisps_3_2",
		template = "ma_wisps_3_1",
		pos = v(940, 1005)
	},
	{
		id = "ma_wisps_3_3",
		template = "ma_wisps_3_1",
		pos = v(1063, 747)
	},
	{
		id = "ma_wisps_3_4",
		template = "ma_wisps_3_1",
		pos = v(1376, 361)
	},
	{
		id = "ma_wisps_3_5",
		template = "ma_wisps_3_1",
		pos = v(1086, 313)
	},
	{
		loop = true,
		id = "ma_wisps_4_1",
		layer = 1,
		pos = v(1238, 556),
		animation = {
			to = 84,
			prefix = "wisps_4",
			from = 1
		}
	},
	{
		id = "ma_wisps_4_2",
		template = "ma_wisps_4_1",
		pos = v(1161, 812)
	},
	{
		id = "ma_wisps_4_3",
		template = "ma_wisps_4_1",
		pos = v(1048, 901)
	},
	{
		id = "ma_wisps_4_4",
		template = "ma_wisps_4_1",
		pos = v(856, 418)
	},
	{
		id = "ma_wisps_4_5",
		template = "ma_wisps_4_1",
		pos = v(885, 816)
	},
	{
		id = "ma_wisps_5_1",
		layer = 1,
		pos = v(1256, 679),
		wait = {2, 6},
		animation = {
			to = 58,
			prefix = "wisps_5",
			from = 1
		}
	},
	{
		id = "ma_wisps_5_2",
		template = "ma_wisps_5_1",
		pos = v(1082, 641)
	},
	{
		id = "ma_wisps_6_1",
		layer = 1,
		pos = v(1194, 332),
		wait = {2, 6},
		animation = {
			to = 26,
			prefix = "wisps_6",
			from = 1
		}
	},
	{
		id = "ma_wisps_6_2",
		template = "ma_wisps_6_1",
		pos = v(1179, 421)
	},
	{
		id = "ma_wisps_7_1",
		layer = 1,
		pos = v(975, 396),
		wait = {2, 6},
		animation = {
			to = 40,
			prefix = "wisps_7",
			from = 1
		}
	},
	{
		id = "ma_wisps_7_2",
		template = "ma_wisps_7_1",
		pos = v(801, 460)
	},
	{
		id = "ma_wisps_8_1",
		layer = 1,
		pos = v(1074, 414),
		wait = {2, 6},
		animation = {
			to = 26,
			prefix = "wisps_8",
			from = 1
		}
	},
	{
		id = "ma_wisps_8_2",
		template = "ma_wisps_8_1",
		pos = v(885, 780)
	},
	{
		id = "ma_wisps_9_1",
		layer = 1,
		pos = v(899, 747),
		wait = {2, 6},
		animation = {
			to = 22,
			prefix = "wisps_9",
			from = 1
		}
	},
	{
		id = "ma_wisps_9_2",
		template = "ma_wisps_9_1",
		pos = v(1097, 603)
	},
	{
		id = "ma_wisps_10_1",
		layer = 1,
		pos = v(1080, 838),
		wait = {2, 6},
		animation = {
			to = 24,
			prefix = "wisps_10",
			from = 1
		}
	},
	{
		id = "ma_wisps_10_2",
		template = "ma_wisps_10_1",
		pos = v(1367, 424)
	},
	{
		loop = true,
		id = "ma_river_ne_1",
		layer = 1,
		pos = v(862, 367),
		animation = {
			to = 20,
			prefix = "ma_river_ne_1",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_river_ne_2",
		layer = 1,
		pos = v(1014, 301),
		animation = {
			to = 20,
			prefix = "ma_river_ne_2",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_river_ne_3",
		layer = 1,
		pos = v(1153, 261),
		animation = {
			to = 20,
			prefix = "ma_river_ne_3",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_river_ne_4",
		layer = 1,
		pos = v(1266, 193),
		animation = {
			to = 20,
			prefix = "ma_river_ne_4",
			from = 1
		}
	},
	{
		loop = true,
		alpha = 0.6,
		id = "ma_river_nw_1",
		layer = 1,
		pos = v(637, 357),
		animation = {
			to = 20,
			prefix = "ma_river_nw_1",
			from = 1
		}
	},
	{
		loop = true,
		alpha = 0.4,
		id = "ma_river_nw_2",
		layer = 1,
		pos = v(550, 218),
		animation = {
			to = 20,
			prefix = "ma_river_nw_2",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_river_s_1",
		layer = 1,
		pos = v(730, 677),
		animation = {
			to = 20,
			prefix = "ma_river_s_1",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_river_s_2",
		layer = 1,
		pos = v(804, 846),
		animation = {
			to = 20,
			prefix = "ma_river_s_2",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_river_s_3",
		layer = 1,
		pos = v(807, 976),
		animation = {
			to = 20,
			prefix = "ma_river_s_3",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_0",
		layer = 1,
		pos = v(100, 122),
		wait = {0, 1},
		animation = {
			to = 143,
			prefix = "ma_sea_bounce_0",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_1",
		layer = 1,
		pos = v(119, 120),
		wait = {0, 1},
		animation = {
			to = 133,
			prefix = "ma_sea_bounce_1",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_2",
		layer = 1,
		pos = v(311, 82),
		wait = {0, 1},
		animation = {
			to = 137,
			prefix = "ma_sea_bounce_2",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_3",
		layer = 1,
		pos = v(447, 114),
		wait = {0, 1},
		animation = {
			to = 120,
			prefix = "ma_sea_bounce_3",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_4",
		layer = 1,
		pos = v(625, 89),
		wait = {0, 1},
		animation = {
			to = 120,
			prefix = "ma_sea_bounce_4",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_5",
		layer = 1,
		pos = v(821, 73),
		wait = {0, 1},
		animation = {
			to = 120,
			prefix = "ma_sea_bounce_5",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_6",
		layer = 1,
		pos = v(1005, 62),
		wait = {0, 1},
		animation = {
			to = 141,
			prefix = "ma_sea_bounce_6",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_7",
		layer = 1,
		pos = v(1203, 68),
		wait = {0, 1},
		animation = {
			to = 120,
			prefix = "ma_sea_bounce_7",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_8",
		layer = 1,
		pos = v(1323, 143),
		wait = {0, 1},
		animation = {
			to = 137,
			prefix = "ma_sea_bounce_8",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_9",
		layer = 1,
		pos = v(1505, 121),
		wait = {0, 1},
		animation = {
			to = 193,
			prefix = "ma_sea_bounce_9",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_10",
		layer = 1,
		pos = v(1636, 150),
		wait = {0, 1},
		animation = {
			to = 140,
			prefix = "ma_sea_bounce_10",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_11",
		layer = 1,
		pos = v(1840, 195),
		wait = {0, 1},
		animation = {
			to = 120,
			prefix = "ma_sea_bounce_11",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_12",
		layer = 1,
		pos = v(309, 135),
		wait = {0, 1},
		animation = {
			to = 121,
			prefix = "ma_sea_bounce_12",
			from = 1
		}
	},
	{
		id = "ma_sea_bounce_13",
		layer = 1,
		pos = v(300, 27),
		wait = {0, 1},
		animation = {
			to = 157,
			prefix = "ma_sea_bounce_13",
			from = 1
		}
	},
	{
		loop = true,
		id = "ma_sea_sparks_1",
		layer = 1,
		pos = v(31, 22),
		animation = {
			to = 24,
			prefix = "ma_sea_sparks_1",
			from = 1
		}
	},
	{
		id = "ma_sea_sparks_2",
		template = "ma_sea_sparks_1",
		pos = v(1409, 10)
	},
	{
		id = "ma_sea_sparks_3",
		template = "ma_sea_sparks_1",
		pos = v(276, 133)
	},
	{
		id = "ma_sea_sparks_4",
		template = "ma_sea_sparks_1",
		pos = v(1481, 44)
	},
	{
		id = "ma_sea_sparks_5",
		template = "ma_sea_sparks_1",
		pos = v(1890, 22)
	},
	{
		id = "ma_sea_sparks_6",
		template = "ma_sea_sparks_1",
		pos = v(1870, 123)
	},
	{
		id = "ma_sea_sparks_7",
		template = "ma_sea_sparks_1",
		pos = v(1628, 13)
	},
	{
		id = "ma_sea_sparks_8",
		template = "ma_sea_sparks_1",
		pos = v(1570, 146)
	},
	{
		id = "ma_sea_sparks_9",
		template = "ma_sea_sparks_1",
		pos = v(1751, 176)
	},
	{
		id = "ma_sea_sparks_10",
		template = "ma_sea_sparks_1",
		pos = v(990, 5)
	},
	{
		id = "ma_sea_sparks_11",
		template = "ma_sea_sparks_1",
		pos = v(778, 40)
	},
	{
		id = "ma_sea_sparks_12",
		template = "ma_sea_sparks_1",
		pos = v(1288, 37)
	},
	{
		id = "ma_sea_sparks_13",
		template = "ma_sea_sparks_1",
		pos = v(1149, 6)
	},
	{
		id = "ma_sea_sparks_14",
		template = "ma_sea_sparks_1",
		pos = v(847, 17)
	},
	{
		id = "ma_sea_sparks_15",
		template = "ma_sea_sparks_1",
		pos = v(690, 25)
	},
	{
		id = "ma_sea_sparks_16",
		template = "ma_sea_sparks_1",
		pos = v(592, 8)
	},
	{
		id = "ma_sea_sparks_17",
		template = "ma_sea_sparks_1",
		pos = v(515, 55)
	},
	{
		id = "ma_sea_sparks_18",
		template = "ma_sea_sparks_1",
		pos = v(442, 25)
	},
	{
		id = "ma_sea_sparks_19",
		template = "ma_sea_sparks_1",
		pos = v(131, 22)
	},
	{
		id = "ma_sea_sparks_20",
		template = "ma_sea_sparks_1",
		pos = v(169, 82)
	},
	{
		loop = true,
		layer = 1,
		id = "ma_metro_c1",
		move = {
			time = 6,
			permanent = true,
			pingpong = true,
			interp = "in-out-sine",
			from = v(953, 539),
			to = v(967, 541)
		},
		wait = {0, 0},
		animation = {
			to = 11,
			prefix = "kr3_map_background",
			from = 11
		}
	},
	{
		id = "ma_metro_c2",
		template = "ma_metro_c1",
		move = {
			time = 7,
			from = v(966, 538),
			to = v(954, 542)
		},
		animation = {
			from = 12,
			to = 12
		}
	},
	{
		loop = true,
		id = "ma_metro_0",
		layer = 1,
		pos = v(960, 540),
		animation = {
			to = 4,
			prefix = "kr3_map_background",
			from = 4
		}
	},
	{
		loop = true,
		layer = 1,
		id = "ma_metro_1",
		move = {
			time = 3,
			permanent = true,
			pingpong = true,
			interp = "in-out-sine",
			from = v(960, 538),
			to = v(960, 542)
		},
		wait = {0, 0},
		animation = {
			to = 5,
			prefix = "kr3_map_background",
			from = 5
		}
	},
	{
		id = "ma_metro_2",
		template = "ma_metro_1",
		move = {
			time = 1,
			from = v(960, 539),
			to = v(960, 542)
		},
		animation = {
			from = 6,
			to = 6
		}
	},
	{
		id = "ma_metro_3",
		template = "ma_metro_1",
		move = {
			time = 2,
			from = v(960, 538),
			to = v(960, 541)
		},
		animation = {
			from = 7,
			to = 7
		}
	},
	{
		id = "ma_metro_4",
		template = "ma_metro_1",
		move = {
			time = 3,
			from = v(960, 539),
			to = v(960, 542)
		},
		animation = {
			from = 8,
			to = 8
		}
	},
	{
		id = "ma_metro_5",
		template = "ma_metro_1",
		move = {
			time = 1,
			from = v(960, 538),
			to = v(960, 542)
		},
		animation = {
			from = 9,
			to = 9
		}
	},
	{
		id = "ma_metro_6",
		template = "ma_metro_1",
		move = {
			time = 2.2,
			from = v(960, 538),
			to = v(960, 542)
		},
		animation = {
			from = 10,
			to = 10
		}
	},
	{
		id = "ma_hood_l",
		layer = 2,
		pos = v(1010, 658),
		fns = {
			prepare = deco_fn.ani_seq.prepare
		},
		animations = {
			default = {
				to = 1,
				prefix = "ma_hood",
				from = 1
			},
			left = {
				to = 77,
				prefix = "ma_hood",
				from = 1
			},
			right = {
				to = 156,
				prefix = "ma_hood",
				from = 78
			}
		},
		sequence = {{"default", 3, 6}, {"left", 1, 3}, {"right", 1, 3}}
	},
	{
		id = "ma_ewok",
		layer = 1,
		pos = v(160, 600),
		fns = {
			prepare = deco_fn.ani_seq.prepare
		},
		sequence = {{"default", 3, 5}, {"go_out", 1, 3}, {"left", 1, 3}, {"right", 1, 3}, {"left", 1, 2}, {"right", 1, 2}, {"go_in", 0, 0}},
		animations = {
			default = {
				to = 89,
				prefix = "ma_ewok",
				from = 89
			},
			go_out = {
				to = 46,
				prefix = "ma_ewok",
				from = 1
			},
			go_in = {
				to = 89,
				prefix = "ma_ewok",
				from = 50
			},
			right = {
				to = 46,
				prefix = "ma_ewok",
				from = 49
			},
			left = {
				to = 49,
				prefix = "ma_ewok",
				from = 46
			}
		}
	},
	{
		id = "ma_hr_dragon",
		layer = 2,
		pos = v(1120, 66),
		fns = {
			prepare = deco_fn.ani_seq.prepare
		},
		animations = {
			default = {
				to = 1,
				prefix = "ma_hr_dragon",
				from = 1
			},
			flame = {
				to = 50,
				prefix = "ma_hr_dragon",
				from = 1
			},
			tail = {
				to = 74,
				prefix = "ma_hr_dragon",
				from = 51
			},
			blink = {
				to = 87,
				prefix = "ma_hr_dragon",
				from = 75
			},
			move = {
				to = 140,
				prefix = "ma_hr_dragon",
				from = 88
			}
		},
		sequence = {
			{"blink", 2, 3},
			{"blink", 2, 3},
			{"move", 1, 2},
			{"blink", 2, 3},
			{"tail", 1, 2},
			{"blink", 2, 3},
			{"blink", 2, 3},
			{"tail", 1, 2},
			{"move", 1, 2},
			{"blink", 2, 3},
			{"flame", 1, 2},
			{"blink", 2, 3},
			{"move", 1, 2},
			{"blink", 2, 3},
			{"tail", 1, 2}
		}
	},
	{
		speed_x = 50,
		loop = true,
		id = "ma_waterfall1_barrel",
		layer = 1,
		pos = v(-10, 307),
		fns = {
			prepare = deco_fn.ma_waterfall1_barrel.prepare
		},
		wait_out = {8, 12},
		sequence = {{"idle", v(88, 337)}, {"fall", v(110, 418)}, {"crash", v(105, 418)}},
		animations = {
			default = {
				to = 30,
				prefix = "ma_waterfall1_barrel",
				from = 1
			},
			idle = {
				to = 30,
				prefix = "ma_waterfall1_barrel",
				from = 1
			},
			fall = {
				to = 60,
				prefix = "ma_waterfall1_barrel",
				from = 31
			},
			crash = {
				to = 80,
				prefix = "ma_waterfall1_barrel",
				from = 61
			}
		}
	},
	{
		sail_time = 10,
		id = "ma_ship",
		wait_in = 12.5,
		loop = true,
		wait_out = 15,
		layer = 1,
		pos = v(253, 153),
		fns = {
			prepare = deco_fn.ma_ship.prepare
		},
		pos_in = v(194, 114),
		pos_out = v(-90, -90),
		animations = {
			in_sail = {
				to = 45,
				prefix = "ma_ship_in",
				from = 1
			},
			in_idle = {
				to = 120,
				prefix = "ma_ship_in",
				from = 46
			},
			in_trail = {
				to = 45,
				prefix = "ma_ship_trail_in",
				from = 1
			},
			out_sail = {
				to = 45,
				prefix = "ma_ship_out",
				from = 1
			},
			out_idle = {
				to = 120,
				prefix = "ma_ship_out",
				from = 46
			},
			out_trail = {
				to = 45,
				prefix = "ma_ship_trail_out",
				from = 1
			}
		}
	}
}
