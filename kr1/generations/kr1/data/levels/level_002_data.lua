return {
	required_templates = {"kr1.template_groups.decal_sheep", "kr1.template_groups.decal_mill"},
	locked_hero = false,
	level_terrain_style = "tower_holder_grass",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_2",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(460, 80)
		},
		{
			template = "decal_mill_big",
			pos = v(801, 232)
		},
		{
			template = "decal_mill_big",
			pos = v(760, 259)
		},
		{
			template = "decal_sheep_big",
			pos = v(582, 79)
		},
		{
			template = "decal_sheep_big",
			pos = v(619, 96)
		},
		{
			template = "decal_sheep_big",
			pos = v(730, 187)
		},
		{
			template = "decal_sheep_big",
			pos = v(-37, 322)
		},
		{
			template = "decal_sheep_big",
			pos = v(170, 486)
		},
		{
			template = "decal_sheep_small",
			pos = v(627, 71)
		},
		{
			template = "decal_sheep_small",
			pos = v(696, 181)
		},
		{
			template = "decal_sheep_small",
			pos = v(-56, 298)
		},
		{
			template = "decal_sheep_small",
			pos = v(137, 472)
		},
		{
			["editor.r"] = 0.261799,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 250,
			pos = v(980, 499)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(564, 138),
			["tower.default_rally_pos"] = v(559, 229)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(455, 261),
			["tower.default_rally_pos"] = v(433, 354)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(553, 281),
			["tower.default_rally_pos"] = v(539, 373)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(378, 407),
			["tower.default_rally_pos"] = v(378, 503)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(623, 490),
			["tower.default_rally_pos"] = v(717, 535)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(448, 553),
			["tower.default_rally_pos"] = v(539, 554)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(624, 569),
			["tower.default_rally_pos"] = v(701, 605)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_mage_3", "tower_engineer_3"}
	}, {
		locked_hero = true,
		max_upgrade_level = 3,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_mage_3", "tower_engineer_3"}
	}, {
		locked_hero = true,
		max_upgrade_level = 3,
		locked_towers = {"tower_archer_3", "tower_build_barrack", "tower_mage_3", "tower_engineer_3"}
	}},
	nav_mesh = {{nil, nil, 2, 6}, {1, nil, nil, 3}, {6, 2, nil, 7}, {nil, 6, 7, 5}, {nil, 4, 7}, {nil, 1, 3, 4}, {4, 3, nil, 5}},
	required_sounds = {"music_stage02"},
	required_textures = {"go_enemies_grass", "go_stages_grass", "go_stage02_bg"}
}
