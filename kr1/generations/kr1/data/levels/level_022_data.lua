return {
	locked_hero = false,
	level_terrain_style = "tower_holder_wasteland",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_22",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(514, 78)
		},
		{
			["editor.r"] = 6.248279,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(978, 303)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(44, 396)
		},
		{
			["editor.r"] = 7.853982,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 50,
			pos = v(532, 703)
		},
		{
			["editor.r"] = 7.853982,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 50,
			pos = v(502, 733)
		},
		{
			["editor.r"] = 7.853982,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 50,
			pos = v(562, 733)
		},
		{
			template = "swamp_controller",
			["graveyard.spawn_pos"] = {v(830, 494), v(816, 503), v(819, 483), v(807, 492), v(880, 216), v(866, 211), v(871, 197), v(857, 200), v(882, 203)},
			pos = v(0, 0)
		},
		{
			["tower.holder_id"] = "18",
			template = "tower_elf",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "18",
			["barrack.rally_pos"] = v(630, 177),
			pos = v(630, 239),
			["tower.default_rally_pos"] = v(630, 177)
		},
		{
			["tower.holder_id"] = "18",
			template = "tower_elf",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "18",
			["barrack.rally_pos"] = v(627, 178),
			pos = v(630, 239),
			["tower.default_rally_pos"] = v(627, 178)
		},
		{
			["tower.holder_id"] = "16",
			template = "tower_elf_holder",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "16",
			pos = v(422, 125),
			["tower.default_rally_pos"] = v(519, 140)
		},
		{
			["tower.holder_id"] = "18",
			template = "tower_elf_holder",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "18",
			pos = v(630, 239),
			["tower.default_rally_pos"] = v(627, 178)
		},
		{
			["tower.holder_id"] = "17",
			template = "tower_elf_holder",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "17",
			pos = v(434, 259),
			["tower.default_rally_pos"] = v(432, 204)
		},
		{
			["tower.holder_id"] = "16",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "16",
			pos = v(422, 125),
			["tower.default_rally_pos"] = v(519, 140)
		},
		{
			["tower.holder_id"] = "16",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "16",
			pos = v(422, 125),
			["tower.default_rally_pos"] = v(519, 140)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(777, 133),
			["tower.default_rally_pos"] = v(782, 230)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "13",
			pos = v(777, 133),
			["tower.default_rally_pos"] = v(782, 230)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "13",
			pos = v(777, 133),
			["tower.default_rally_pos"] = v(782, 230)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(146, 196),
			["tower.default_rally_pos"] = v(204, 257)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "8",
			pos = v(146, 196),
			["tower.default_rally_pos"] = v(204, 257)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "8",
			pos = v(146, 196),
			["tower.default_rally_pos"] = v(204, 257)
		},
		{
			["tower.holder_id"] = "17",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "17",
			pos = v(434, 259),
			["tower.default_rally_pos"] = v(432, 204)
		},
		{
			["tower.holder_id"] = "17",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "17",
			pos = v(434, 259),
			["tower.default_rally_pos"] = v(432, 204)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(905, 261),
			["tower.default_rally_pos"] = v(872, 339)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "12",
			pos = v(905, 261),
			["tower.default_rally_pos"] = v(872, 339)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "12",
			pos = v(905, 261),
			["tower.default_rally_pos"] = v(872, 339)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(715, 271),
			["tower.default_rally_pos"] = v(726, 212)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "11",
			pos = v(715, 271),
			["tower.default_rally_pos"] = v(726, 212)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "11",
			pos = v(715, 271),
			["tower.default_rally_pos"] = v(726, 212)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(279, 296),
			["tower.default_rally_pos"] = v(273, 243)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(279, 296),
			["tower.default_rally_pos"] = v(273, 243)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(279, 296),
			["tower.default_rally_pos"] = v(273, 243)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "15",
			pos = v(578, 367),
			["tower.default_rally_pos"] = v(590, 306)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "15",
			pos = v(578, 367),
			["tower.default_rally_pos"] = v(590, 306)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "15",
			pos = v(578, 367),
			["tower.default_rally_pos"] = v(590, 306)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "14",
			pos = v(402, 371),
			["tower.default_rally_pos"] = v(423, 452)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "14",
			pos = v(402, 371),
			["tower.default_rally_pos"] = v(423, 452)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "14",
			pos = v(402, 371),
			["tower.default_rally_pos"] = v(423, 452)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(258, 376),
			["tower.default_rally_pos"] = v(165, 364)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(258, 376),
			["tower.default_rally_pos"] = v(165, 364)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(258, 376),
			["tower.default_rally_pos"] = v(165, 364)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(840, 406),
			["tower.default_rally_pos"] = v(932, 410)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(840, 406),
			["tower.default_rally_pos"] = v(932, 410)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(840, 406),
			["tower.default_rally_pos"] = v(932, 410)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(495, 493),
			["tower.default_rally_pos"] = v(486, 437)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "3",
			pos = v(495, 493),
			["tower.default_rally_pos"] = v(486, 437)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "3",
			pos = v(495, 493),
			["tower.default_rally_pos"] = v(486, 437)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(692, 493),
			["tower.default_rally_pos"] = v(647, 426)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(692, 493),
			["tower.default_rally_pos"] = v(647, 426)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(692, 493),
			["tower.default_rally_pos"] = v(647, 426)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(297, 511),
			["tower.default_rally_pos"] = v(194, 529)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "1",
			pos = v(297, 511),
			["tower.default_rally_pos"] = v(194, 529)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "1",
			pos = v(297, 511),
			["tower.default_rally_pos"] = v(194, 529)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(583, 517),
			["tower.default_rally_pos"] = v(577, 452)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "6",
			pos = v(583, 517),
			["tower.default_rally_pos"] = v(577, 452)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "6",
			pos = v(583, 517),
			["tower.default_rally_pos"] = v(577, 452)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(793, 548),
			["tower.default_rally_pos"] = v(868, 597)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "10",
			pos = v(793, 548),
			["tower.default_rally_pos"] = v(868, 597)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "10",
			pos = v(793, 548),
			["tower.default_rally_pos"] = v(868, 597)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(349, 579),
			["tower.default_rally_pos"] = v(355, 665)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(349, 579),
			["tower.default_rally_pos"] = v(355, 665)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "4",
			pos = v(349, 579),
			["tower.default_rally_pos"] = v(355, 665)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			max_upgrade_level = 6,
			locked_towers = {"tower_build_archer", "tower_build_engineer"}
		}
	},
	nav_mesh = {
		{3, 4, nil, 2},
		{14, 1, nil, 7},
		{6, 4, 1, 14},
		{3, nil, 1, 1},
		{10, 10, 6, 15},
		{5, nil, 3, 15},
		{17, 2, 8, 8},
		{16, 7},
		{nil, 10, 15, 12},
		{
			[3] = 5,
			[4] = 9
		},
		{12, 9, 18, 13},
		{nil, 9, 11, 13},
		{12, 11, 18},
		{15, 3, 2, 17},
		{9, 6, 14, 18},
		{18, 17, 8},
		{18, 14, 7, 16},
		{11, 15, 17, 13}
	},
	required_sounds = {"music_stage22", "MushroomSounds"},
	required_textures = {"go_enemies_rotten", "go_enemies_wastelands", "go_stages_rotten_torment", "go_stage22", "go_stage22_bg", "go_enemies_blackburn"}
}
