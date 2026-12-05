return {
	required_templates = {"kr1.generations.kr1.templates.level_015_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_wasteland",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_15",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(60, 340)
		},
		{
			template = "decal_demon_portal_big",
			out_nodes = {
				[2] = 3
			},
			pos = v(785, 644)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_swamp_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(410, 86),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_swamp_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(420, 100),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_swamp_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(450, 116),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_swamp_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(417, 126),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_swamp_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(1181, 263),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_swamp_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(1176, 420),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_swamp_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(1146, 456),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_swamp_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(1182, 456),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 80,
			pos = v(666, 57)
		},
		{
			["editor.r"] = -1.553343,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 30,
			pos = v(456, 202)
		},
		{
			["editor.r"] = 0.925025,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 40,
			pos = v(733, 539)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 70,
			pos = v(444, 740)
		},
		{
			template = "s15_rotten_spawner",
			["editor.game_mode"] = 1,
			pos = v(0, 0)
		},
		{
			template = "swamp_controller",
			["graveyard.pi"] = 4,
			["graveyard.spawn_pos"] = {v(417, 126), v(420, 100), v(410, 86), v(450, 116)},
			pos = v(0, 0)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(591, 122),
			["tower.default_rally_pos"] = v(682, 140)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(794, 144),
			["tower.default_rally_pos"] = v(696, 198)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(341, 202),
			["tower.default_rally_pos"] = v(412, 294)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(846, 222),
			["tower.default_rally_pos"] = v(746, 268)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(536, 285),
			["tower.default_rally_pos"] = v(528, 219)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(659, 285),
			["tower.default_rally_pos"] = v(629, 222)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(227, 331),
			["tower.default_rally_pos"] = v(227, 275)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(312, 359),
			["tower.default_rally_pos"] = v(315, 305)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(620, 373),
			["tower.default_rally_pos"] = v(502, 409)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(853, 416),
			["tower.default_rally_pos"] = v(755, 402)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(327, 443),
			["tower.default_rally_pos"] = v(340, 545)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(424, 445),
			["tower.default_rally_pos"] = v(445, 367)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(623, 467),
			["tower.default_rally_pos"] = v(520, 474)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(817, 485),
			["tower.default_rally_pos"] = v(724, 466)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "15",
			pos = v(615, 556),
			["tower.default_rally_pos"] = v(719, 538)
		},
		{
			["tower.holder_id"] = "16",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "16",
			pos = v(375, 597),
			["tower.default_rally_pos"] = v(277, 587)
		},
		{
			["tower.holder_id"] = "17",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "17",
			pos = v(472, 600),
			["tower.default_rally_pos"] = v(476, 549)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		[3] = {
			max_upgrade_level = 6,
			locked_towers = {"tower_build_archer", "tower_build_engineer"}
		}
	},
	nav_mesh = {
		{2, 6, 3},
		{nil, 4, 1},
		{5, 8, 7, 1},
		{nil, 10, 6, 2},
		{6, 9, 3, 1},
		{4, 9, 5, 1},
		{8, 11, nil, 3},
		{9, 11, 7, 3},
		{10, 13, 8, 6},
		{nil, 14, 9, 4},
		{12, 16, 7, 8},
		{13, 17, 11, 8},
		{14, 15, 12, 9},
		{nil, 15, 13, 10},
		{14, nil, 17, 13},
		{17, nil, nil, 11},
		{15, nil, 16, 12}
	},
	required_sounds = {"music_stage15", "MushroomSounds"},
	required_textures = {"go_enemies_rotten", "go_enemies_wastelands", "go_stages_rotten_torment", "go_stage15", "go_stage15_bg", "go_enemies_blackburn"}
}
