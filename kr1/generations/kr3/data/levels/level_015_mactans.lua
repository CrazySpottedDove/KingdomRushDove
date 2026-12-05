return {
	sequence_groups = {
		paths = {
			[6] = {{
				path_id = 3,
				pos = v(272, 467)
			}},
			[7] = {{
				path_id = 7,
				pos = v(535, 454)
			}},
			[8] = {{
				path_id = 2,
				pos = v(203, 307)
			}},
			[9] = {{
				path_id = 5,
				pos = v(540, 324)
			}},
			[10] = {{
				path_id = 6,
				pos = v(878, 335)
			}}
		},
		towers = {{"8", "10", "11", "13"}, {"14"}}
	},
	sequence = {
		[GAME_MODE_CAMPAIGN] = {
			[3] = {{3.333333, "tower_block", 2, 5, 1}, {21.666667, "tower_block", 4, 5, 1}},
			[6] = {{10, "tower_block", 1, 5, 1}, {48.333333, "tower_block", 3, 5, 1}},
			[7] = {{5, "path_web", 6, 10, 2, 3}, {21.666667, "path_web", 7, 10, 2, 3}, {48.333333, "path_web", 9, 10, 2, 3}},
			[8] = {{11.666667, "path_web", 6, 10, 2, 3}, {30, "path_web", 7, 10, 2, 3}},
			[9] = {{16.666667, "path_web", 8, 10, 2, 3}},
			[10] = {{0.5, "tower_block", 1, 5, 1}, {16.666667, "tower_block", 5, 5, 1}},
			[11] = {{0.5, "tower_block", 4, 5, 1}, {25, "tower_block", 3, 5, 1}},
			[12] = {{1.666667, "path_web", 6, 10, 2, 3}, {15, "path_web", 7, 10, 2, 3}, {28.333333, "path_web", 9, 10, 2, 3}, {45, "path_web", 10, 10, 2, 3}},
			[13] = {{6.666667, "tower_block", 1, 5, 1}, {26.666667, "path_web", 9, 10, 2, 3}},
			[14] = {{3.333333, "path_web", 8, 10, 2, 3}, {20, "path_web", 9, 10, 2, 3}, {50, "path_web", 10, 10, 2, 3}},
			[15] = {{3.333333, "tower_block", 2, 5, 1}, {23.333333, "tower_block", 4, 5, 1}, {41.666667, "path_web", 7, 10, 2, 3}}
		},
		[GAME_MODE_HEROIC] = {},
		[GAME_MODE_IRON] = {}
	}
}
