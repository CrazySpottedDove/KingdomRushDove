return {
	required_templates = {"kr1.generations.kr1.templates.level_012_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_wasteland",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_12_0001",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 590,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_12_0009",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 358,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_12_0007",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 316,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_12_0003",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 284,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_12_0002",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 338,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_12_0005",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 329,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_12_0004",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 362,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_12_0006",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 376,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_12_0008",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].z"] = 3000,
			template = "decal_background",
			["editor.game_mode"] = 2,
			["render.sprites[1].name"] = "stage12_forsale",
			pos = v(516, 697)
		},
		{
			["render.sprites[1].z"] = 3000,
			template = "decal_background",
			["editor.game_mode"] = 3,
			["render.sprites[1].name"] = "stage12_forsale",
			pos = v(516, 697)
		},
		{
			["render.sprites[1].z"] = 3000,
			template = "decal_burner_big",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_burner_big_idle",
			pos = v(329, 555),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 3000,
			template = "decal_burner_big",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_burner_big_idle",
			pos = v(680, 555),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 3000,
			template = "decal_burner_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_burner_small_idle",
			pos = v(280, 653),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 3000,
			template = "decal_burner_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_burner_small_idle",
			pos = v(735, 653),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(726, 54)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 30,
			pos = v(270, 618)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 30,
			pos = v(760, 618)
		},
		{
			template = "graveyard_controller",
			["graveyard.spawn_pos"] = {v(109, 370), v(140, 355), v(107, 333), v(200, 354), v(150, 316), v(161, 340)},
			pos = v(201, 315)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(822, 143),
			["tower.default_rally_pos"] = v(726, 95)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(777, 208),
			["tower.default_rally_pos"] = v(717, 130)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(393, 211),
			["tower.default_rally_pos"] = v(392, 145)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(492, 211),
			["tower.default_rally_pos"] = v(492, 148)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(588, 211),
			["tower.default_rally_pos"] = v(585, 148)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(685, 211),
			["tower.default_rally_pos"] = v(680, 148)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(332, 371),
			["tower.default_rally_pos"] = v(339, 308)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(436, 371),
			["tower.default_rally_pos"] = v(434, 310)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(535, 371),
			["tower.default_rally_pos"] = v(535, 309)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(747, 383),
			["tower.default_rally_pos"] = v(743, 326)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(761, 450),
			["tower.default_rally_pos"] = v(638, 410)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(750, 519),
			["tower.default_rally_pos"] = v(857, 521)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(282, 528),
			["tower.default_rally_pos"] = v(280, 467)
		},
		{
			template = "veznan_portal",
			["editor.game_mode"] = 0,
			portal_idx = 3,
			out_nodes = {221},
			pos = v(520, 137)
		},
		{
			template = "veznan_portal",
			["editor.game_mode"] = 0,
			portal_idx = 2,
			out_nodes = {146},
			pos = v(520, 300)
		},
		{
			template = "veznan_portal",
			["editor.game_mode"] = 0,
			portal_idx = 1,
			out_nodes = {101},
			pos = v(520, 453)
		}
	},
	invalid_path_ranges = {{
		from = 1,
		to = 10,
		path_id = 1
	}, {
		from = 1,
		to = 10,
		path_id = 2
	}},
	level_mode_overrides = {{
		max_upgrade_level = 6
	}, {
		max_upgrade_level = 6
	}, {
		max_upgrade_level = 6,
		locked_towers = {"tower_build_engineer"}
	}},
	nav_mesh = {
		{nil, 2, 6},
		{nil, 10, 6, 1},
		{4, 7},
		{5, 8, 3},
		{6, 9, 4},
		{2, 10, 5},
		{8, 13, nil, 3},
		{9, 13, 7, 4},
		{10, nil, 8, 5},
		{nil, 11, 9, 2},
		{nil, 12, 9, 10},
		{
			[3] = 13,
			[4] = 11
		},
		{12, nil, nil, 7}
	},
	required_sounds = {"music_stage12", "VeznanEffects"},
	required_textures = {"go_enemies_wastelands", "go_stage12", "go_stage12_bg", "go_enemies_blackburn"}
}
