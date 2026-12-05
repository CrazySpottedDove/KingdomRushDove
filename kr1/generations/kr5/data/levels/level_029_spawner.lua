local delay_spawn = 4
local delay_close = delay_spawn + 1
return {
	groups = {
		{1},
		som1_1 = {"cocoon1"},
		{2},
		som1_2 = {"cocoon1"},
		{3},
		som1_3 = {"cocoon1"},
		{4},
		som1_4 = {"cocoon1"},
		{5},
		som1_5 = {"cocoon1"},
		{6},
		som1_6 = {"cocoon1"},
		{7},
		som2_1 = {"cocoon2"},
		{8},
		som2_2 = {"cocoon2"},
		{9},
		som2_3 = {"cocoon2"},
		{10},
		som2_4 = {"cocoon2"},
		{11},
		som2_5 = {"cocoon2"},
		{12},
		som2_6 = {"cocoon2"},
		{13},
		som3_1 = {"cocoon3"},
		{14},
		som3_2 = {"cocoon3"},
		{15},
		som3_3 = {"cocoon3"},
		{16},
		som3_4 = {"cocoon3"},
		{17},
		som3_5 = {"cocoon3"},
		{18},
		som3_6 = {"cocoon3"},
		{19},
		som4_1 = {"cocoon4"},
		{20},
		som4_2 = {"cocoon4"},
		{21},
		som4_3 = {"cocoon4"},
		{22},
		som4_4 = {"cocoon4"},
		{23},
		som4_5 = {"cocoon4"},
		{24},
		som4_6 = {"cocoon4"},
		{25},
		som5_1 = {"cocoon5"},
		{26},
		som5_2 = {"cocoon5"},
		{27},
		som5_3 = {"cocoon5"},
		{28},
		som5_4 = {"cocoon5"},
		{29},
		som5_5 = {"cocoon5"},
		{30},
		som5_6 = {"cocoon5"}
	},
	points = {
		{
			path = 1,
			from = v(82.5, 260),
			to = v(55, 300)
		},
		{
			path = 1,
			from = v(95, 270),
			to = v(80, 320)
		},
		{
			path = 1,
			from = v(110, 265),
			to = v(105, 320)
		},
		{
			path = 1,
			from = v(120, 253),
			to = v(130, 300)
		},
		{
			path = 1,
			from = v(135, 250),
			to = v(155, 280)
		},
		{
			path = 1,
			from = v(76, 245),
			to = v(30, 280)
		},
		{
			path = 4,
			from = v(465, 354),
			to = v(435, 370)
		},
		{
			path = 4,
			from = v(474, 380),
			to = v(447, 400)
		},
		{
			path = 4,
			from = v(491, 400),
			to = v(481, 440)
		},
		{
			path = 4,
			from = v(511, 404),
			to = v(520, 450)
		},
		{
			path = 4,
			from = v(550, 405),
			to = v(564, 450)
		},
		{
			path = 4,
			from = v(560, 380),
			to = v(593, 382)
		},
		{
			path = 7,
			from = v(780, 68),
			to = v(750, 90)
		},
		{
			path = 7,
			from = v(795, 100),
			to = v(795, 110)
		},
		{
			path = 7,
			from = v(790, 118),
			to = v(790, 130)
		},
		{
			path = 7,
			from = v(800, 150),
			to = v(790, 160)
		},
		{
			path = 7,
			from = v(805, 118),
			to = v(790, 130)
		},
		{
			path = 7,
			from = v(810, 100),
			to = v(790, 110)
		},
		{
			path = 13,
			from = v(620, 590),
			to = v(690, 530)
		},
		{
			path = 13,
			from = v(670, 593),
			to = v(700, 530)
		},
		{
			path = 13,
			from = v(647, 590),
			to = v(710, 530)
		},
		{
			path = 13,
			from = v(690, 600),
			to = v(734, 514)
		},
		{
			path = 13,
			from = v(705, 604),
			to = v(744, 514)
		},
		{
			path = 13,
			from = v(710, 612),
			to = v(754, 514)
		},
		{
			path = 14,
			from = v(1065, 320),
			to = v(989, 367)
		},
		{
			path = 14,
			from = v(1050, 310),
			to = v(989, 367)
		},
		{
			path = 14,
			from = v(1040, 300),
			to = v(989, 367)
		},
		{
			path = 14,
			from = v(1040, 290),
			to = v(989, 367)
		},
		{
			path = 14,
			from = v(1050, 280),
			to = v(989, 367)
		},
		{
			path = 14,
			from = v(1065, 270),
			to = v(989, 367)
		}
	},
	waves = {{
		[4] = {{
			34,
			0,
			"som1_1",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"CUSTOM",
			{
				enable = true
			}
		}, {34 + delay_spawn, 0, 1, 1, 1, true, true, 0, 0, "enemy_spiderling"}, {34 + delay_spawn, 0, 4, 3, 1, true, true, 0, 0, "enemy_spiderling"}, {34 + delay_spawn, 0, 5, 2, 1, true, true, 0, 0, "enemy_spiderling"}, {
			34 + delay_close,
			0,
			"som1_1",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"CUSTOM",
			{
				enable = false
			}
		}},
		[6] = {{
			23,
			0,
			"som3_1",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"CUSTOM",
			{
				enable = true
			}
		}, {23 + delay_spawn, 0, 13, 3, 1, true, true, 0, 0, "enemy_spiderling"}, {23 + delay_spawn, 0, 14, 2, 1, true, true, 0, 0, "enemy_spiderling"}, {
			23 + delay_close,
			0,
			"som3_1",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"CUSTOM",
			{
				enable = false
			}
		}, {
			45,
			0,
			"som3_1",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"CUSTOM",
			{
				enable = true
			}
		}, {45 + delay_spawn, 0, 13, 3, 1, true, true, 0, 0, "enemy_spiderling"}, {45 + delay_spawn, 0, 15, 3, 1, true, true, 0, 0, "enemy_spiderling"}, {45 + delay_spawn, 0, 14, 2, 1, true, true, 0, 0, "enemy_spiderling"}, {
			45 + delay_close,
			0,
			"som3_1",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"CUSTOM",
			{
				enable = false
			}
		}},
		[8] = {
			{
				27,
				0,
				"som3_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{27 + delay_spawn, 0, 13, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{27 + delay_spawn, 0, 14, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{27 + delay_spawn, 0, 15, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				27 + delay_close,
				0,
				"som3_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			},
			{
				27,
				0,
				"som1_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{27 + delay_spawn, 0, 1, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{27 + delay_spawn, 0, 2, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{27 + delay_spawn, 0, 3, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{27 + delay_spawn, 0, 4, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{27 + delay_spawn, 0, 5, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				27 + delay_close,
				0,
				"som1_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			}
		},
		[10] = {
			{
				25,
				0,
				"som4_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{25 + delay_spawn, 0, 20, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{25 + delay_spawn, 0, 21, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				25 + delay_close,
				0,
				"som4_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			},
			{
				29,
				0,
				"som5_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{29 + delay_spawn, 0, 25, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{29 + delay_spawn, 0, 29, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{29 + delay_spawn, 0, 30, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				29 + delay_close,
				0,
				"som5_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			},
			{
				56,
				0,
				"som5_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{56 + delay_spawn, 0, 25, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{56 + delay_spawn, 0, 27, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{56 + delay_spawn, 0, 30, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				56 + delay_close,
				0,
				"som5_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			},
			{
				54,
				0,
				"som4_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{54 + delay_spawn, 0, 19, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{54 + delay_spawn, 0, 21, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				54 + delay_close,
				0,
				"som4_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			}
		},
		[12] = {{
			19,
			0,
			"som4_1",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"CUSTOM",
			{
				enable = true
			}
		}, {19 + delay_spawn, 0, 19, 3, 1, true, true, 0, 0, "enemy_spiderling"}, {19 + delay_spawn, 0, 20, 1, 1, true, true, 0, 0, "enemy_spiderling"}, {
			19 + delay_close,
			0,
			"som4_1",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"CUSTOM",
			{
				enable = false
			}
		}, {
			28,
			0,
			"som5_1",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"CUSTOM",
			{
				enable = true
			}
		}, {28 + delay_spawn, 0, 25, 1, 1, true, true, 0, 0, "enemy_spiderling"}, {28 + delay_spawn, 0, 27, 3, 1, true, true, 0, 0, "enemy_spiderling"}, {28 + delay_spawn, 0, 26, 2, 1, true, true, 0, 0, "enemy_spiderling"}, {
			28 + delay_close,
			0,
			"som5_1",
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			"CUSTOM",
			{
				enable = false
			}
		}},
		[14] = {
			{
				54,
				0,
				"som5_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{54 + delay_spawn, 0, 25, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{54 + delay_spawn, 0, 27, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{54 + delay_spawn, 0, 29, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{54 + delay_spawn, 0, 26, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				54 + delay_close,
				0,
				"som5_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			},
			{
				54,
				0,
				"som1_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{54 + delay_spawn, 0, 1, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{54 + delay_spawn, 0, 2, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{54 + delay_spawn, 0, 3, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{54 + delay_spawn, 0, 5, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				54 + delay_close,
				0,
				"som1_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			}
		},
		[15] = {
			{
				8,
				0,
				"som5_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{8 + delay_spawn, 0, 25, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{8 + delay_spawn, 0, 30, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{8 + delay_spawn, 0, 28, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				8 + delay_close,
				0,
				"som5_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			},
			{
				5,
				0,
				"som1_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{5 + delay_spawn, 0, 2, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{5 + delay_spawn, 0, 3, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{5 + delay_spawn, 0, 4, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{5 + delay_spawn, 0, 6, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				5 + delay_close,
				0,
				"som1_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			},
			{
				5,
				0,
				"som4_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{5 + delay_spawn, 0, 19, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{5 + delay_spawn, 0, 21, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{5 + delay_spawn, 0, 23, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				5 + delay_close,
				0,
				"som4_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			},
			{
				5,
				0,
				"som3_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{5 + delay_spawn, 0, 13, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{5 + delay_spawn, 0, 15, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{5 + delay_spawn, 0, 18, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				5 + delay_close,
				0,
				"som3_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = false
				}
			},
			{
				57,
				0,
				"som5_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{57 + delay_spawn, 0, 25, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{57 + delay_spawn, 0, 27, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{57 + delay_close, 0, 30, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				55,
				0,
				"som1_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{55 + delay_spawn, 0, 1, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{55 + delay_spawn, 0, 2, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{55 + delay_spawn, 0, 3, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{55 + delay_close, 0, 4, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				55,
				0,
				"som4_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{55 + delay_spawn, 0, 19, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{55 + delay_spawn, 0, 20, 1, 1, true, true, 0, 0, "enemy_spiderling"},
			{55 + delay_close, 0, 22, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{
				55,
				0,
				"som3_1",
				nil,
				nil,
				nil,
				nil,
				nil,
				nil,
				"CUSTOM",
				{
					enable = true
				}
			},
			{55 + delay_spawn, 0, 13, 3, 1, true, true, 0, 0, "enemy_spiderling"},
			{55 + delay_spawn, 0, 14, 2, 1, true, true, 0, 0, "enemy_spiderling"},
			{55 + delay_close, 0, 16, 2, 1, true, true, 0, 0, "enemy_spiderling"}
		}
	}}
}
