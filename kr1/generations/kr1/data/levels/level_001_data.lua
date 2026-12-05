return {
	required_templates = {"kr1.generations.kr1.templates.level_001_templates", "kr1.template_groups.decal_sheep", "kr1.template_groups.decal_mill"},
	locked_hero = false,
	level_terrain_style = "tower_holder_grass",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_1",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(971, 320)
		},
		{
			template = "decal_mill_big",
			pos = v(777, 419)
		},
		{
			template = "decal_mill_small",
			pos = v(736, 442)
		},
		{
			template = "decal_s01_trees",
			pos = v(578, 393)
		},
		{
			template = "decal_sheep_big",
			pos = v(493, 82)
		},
		{
			template = "decal_sheep_big",
			pos = v(529, 99)
		},
		{
			template = "decal_sheep_big",
			pos = v(663, 355)
		},
		{
			template = "decal_sheep_big",
			pos = v(736, 358)
		},
		{
			template = "decal_sheep_big",
			pos = v(700, 373)
		},
		{
			template = "decal_sheep_small",
			pos = v(538, 74)
		},
		{
			template = "decal_sheep_small",
			pos = v(688, 339)
		},
		{
			template = "decal_sheep_small",
			pos = v(675, 399)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(488, 719)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(558, 159),
			["tower.default_rally_pos"] = v(563, 240)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(812, 190),
			["tower.default_rally_pos"] = v(765, 270)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(659, 268),
			["tower.default_rally_pos"] = v(660, 218)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(380, 283),
			["tower.default_rally_pos"] = v(382, 228)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(476, 284),
			["tower.default_rally_pos"] = v(478, 228)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(385, 356),
			["tower.default_rally_pos"] = v(277, 344)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(289, 483),
			["tower.default_rally_pos"] = v(337, 443)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(371, 512),
			["tower.default_rally_pos"] = v(403, 468)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {true, true},
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}, {
		locked_hero = true,
		max_upgrade_level = 2,
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}, {
		locked_hero = true,
		max_upgrade_level = 2,
		locked_towers = {"tower_barrack_2", "tower_engineer_2", "tower_build_archer", "tower_build_mage"}
	}},
	nav_mesh = {{6, nil, nil, 8}, {nil, 7, 5}, {4, 8, nil, 5}, {7, 8, 3, 5}, {2, 7, 4}, {4, nil, 1, 8}, {2, nil, 4, 5}, {4, 6, nil, 3}},
	required_sounds = {"music_stage01"},
	required_textures = {"go_enemies_grass", "go_stages_grass", "go_stage01", "go_stage01_bg", "gui_tutorial"}
}
