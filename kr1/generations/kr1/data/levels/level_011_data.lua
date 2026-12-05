return {
	required_templates = {"kr1.generations.kr1.templates.level_011_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_wasteland",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_11",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(505, 720)
		},
		{
			["editor.r"] = -1.58825,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 90,
			pos = v(351, 50)
		},
		{
			["editor.r"] = -1.58825,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 90,
			pos = v(665, 51)
		},
		{
			template = "s11_lava_spawner",
			pos = v(498, 383)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(771, 154),
			["tower.default_rally_pos"] = v(685, 187)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(234, 161),
			["tower.default_rally_pos"] = v(327, 178)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(461, 176),
			["tower.default_rally_pos"] = v(367, 156)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(556, 178),
			["tower.default_rally_pos"] = v(643, 160)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(624, 271),
			["tower.default_rally_pos"] = v(644, 226)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(388, 273),
			["tower.default_rally_pos"] = v(371, 215)
		},
		{
			["tower.holder_id"] = "16",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "16",
			pos = v(721, 296),
			["tower.default_rally_pos"] = v(726, 241)
		},
		{
			["tower.holder_id"] = "18",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "18",
			pos = v(299, 302),
			["tower.default_rally_pos"] = v(294, 241)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "15",
			pos = v(768, 368),
			["tower.default_rally_pos"] = v(851, 341)
		},
		{
			["tower.holder_id"] = "17",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "17",
			pos = v(258, 369),
			["tower.default_rally_pos"] = v(173, 337)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(278, 444),
			["tower.default_rally_pos"] = v(210, 510)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(743, 445),
			["tower.default_rally_pos"] = v(854, 472)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(358, 478),
			["tower.default_rally_pos"] = v(319, 557)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(660, 481),
			["tower.default_rally_pos"] = v(695, 562)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(453, 488),
			["tower.default_rally_pos"] = v(456, 577)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(562, 489),
			["tower.default_rally_pos"] = v(562, 576)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(390, 621),
			["tower.default_rally_pos"] = v(393, 568)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(628, 621),
			["tower.default_rally_pos"] = v(625, 569)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6
	}, {
		max_upgrade_level = 6
	}, {
		max_upgrade_level = 6,
		locked_towers = {"tower_build_archer", "tower_build_engineer"}
	}},
	nav_mesh = {
		{nil, nil, 4, 8},
		{nil, 16, 13},
		{14, 18},
		{1, nil, nil, 5},
		{6, 4, 9, 10},
		{7, 4, 5, 10},
		{8, 1, 6, 13},
		{12, 1, 7, 13},
		{5, 5, nil, 17},
		{13, 5, 18, 14},
		{2, 13, 14},
		{nil, 8, 8, 15},
		{16, 8, 10, 11},
		{11, 10, 3},
		{nil, 12, 17, 16},
		{nil, 15, 13, 2},
		{15, 9, nil, 18},
		{10, 17, nil, 3}
	},
	required_sounds = {"music_stage11"},
	required_textures = {"go_enemies_wastelands", "go_stage11_bg", "go_enemies_blackburn"}
}
