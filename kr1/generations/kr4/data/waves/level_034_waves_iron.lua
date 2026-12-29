return {
	cash = 3300,
	groups = {{
		interval = 0,
		waves = {{
			delay = 300,
			path_index = 1,
			spawns = {{
				creep = "enemy_djini",
				fixed_sub_path = 1,
				interval = 0,
				interval_next = 3000,
				max = 1,
				max_same = 0,
				path = 1
			}, {
				creep = "enemy_legion_nomad",
				fixed_sub_path = 1,
				interval = 0,
				interval_next = 45,
				max = 1,
				max_same = 0,
				path = 2
			}, {
				creep = "enemy_legion_nomad",
				fixed_sub_path = 1,
				interval = 0,
				interval_next = 45,
				max = 1,
				max_same = 0,
				path = 3
			}}
		}, {
			delay = 1500,
			path_index = 2,
			spawns = {{
				creep = "enemy_djini",
				fixed_sub_path = 1,
				interval = 0,
				interval_next = 0,
				max = 1,
				max_same = 0,
				path = 1
			}}
		}}
	}}
}
