return {
	required_templates = {"kr1.generations.kr1.templates.level_023_templates", "kr1.template_groups.background_sounds_blackburn", "kr1.template_groups.decal_bat_flying"},
	locked_hero = false,
	level_terrain_style = "tower_holder_blackburn",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "background_sounds_blackburn",
			sounds = {"BlackburnGhosts"}
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "CB_Stg23_brokenHouse1",
			pos = v(483, 131),
			["render.sprites[1].anchor"] = v(0.5, 0.22)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "CB_Stg23_brokenHouse2",
			pos = v(77, 265),
			["render.sprites[1].anchor"] = v(0.5, 0.17)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "CB_Stg23_Light",
			pos = v(910, 291),
			["render.sprites[1].anchor"] = v(0.5, 0.08)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "CB_Stg23_brokenHouse2",
			pos = v(294, 320),
			["render.sprites[1].anchor"] = v(0.5, 0.17)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "CB_Stg23_brokenHouse1",
			pos = v(209, 339),
			["render.sprites[1].anchor"] = v(0.5, 0.22)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_23",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].flip_x"] = true,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "CB_Stg23_brokenHouse1",
			pos = v(956, 403),
			["render.sprites[1].anchor"] = v(0.5, 0.22)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "CB_Stg23_brokenHouse1",
			pos = v(196, 498),
			["render.sprites[1].anchor"] = v(0.5, 0.22)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "CB_Stg23_brokenHouse1",
			pos = v(537, 539),
			["render.sprites[1].anchor"] = v(0.5, 0.22)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "CB_house1",
			pos = v(969, 623),
			["render.sprites[1].anchor"] = v(0.5, 0.17)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_bat_flying_1",
			["delayed_play.max_delay"] = 20,
			snapping = "top left",
			pos = v(-7.74, 618.5),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_bat_flying_2",
			["delayed_play.max_delay"] = 20,
			snapping = "top",
			pos = v(502.46, 774.14),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_bat_flying_3",
			["delayed_play.max_delay"] = 20,
			snapping = "top right",
			pos = v(1031.49, 454.02),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_bat_flying_4",
			["delayed_play.max_delay"] = 20,
			snapping = "bottom right",
			pos = v(1028.54, 116.61),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_bat_flying_5",
			["delayed_play.max_delay"] = 20,
			snapping = "bottom",
			pos = v(687.1, -12.1),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_bat_flying_6",
			["delayed_play.max_delay"] = 20,
			snapping = "bottom left",
			pos = v(-12.86, 155.9),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(972, 223)
		},
		{
			template = "decal_s23_splinter",
			pos = v(269, 126)
		},
		{
			template = "decal_s23_splinter",
			pos = v(580, 172)
		},
		{
			template = "decal_s23_splinter",
			pos = v(966, 366)
		},
		{
			template = "decal_s23_splinter",
			pos = v(770, 700)
		},
		{
			template = "decal_s23_splinter_pizza",
			pos = v(165, 640)
		},
		{
			["editor.r"] = 4.729842,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 100,
			pos = v(492, 66)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(37, 184)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(37, 452)
		},
		{
			["editor.r"] = 7.888888,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 30,
			pos = v(959, 567)
		},
		{
			["editor.r"] = 7.888888,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 30,
			pos = v(663, 569)
		},
		{
			template = "mega_spawner",
			load_file = "level_023_spawner"
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(684, 132),
			["tower.default_rally_pos"] = v(743, 228)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(303, 193),
			["tower.default_rally_pos"] = v(304, 263)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(495, 193),
			["tower.default_rally_pos"] = v(428, 254)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(612, 236),
			["tower.default_rally_pos"] = v(613, 331)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(183, 284),
			["tower.default_rally_pos"] = v(232, 232)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(390, 303),
			["tower.default_rally_pos"] = v(367, 248)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(779, 338),
			["tower.default_rally_pos"] = v(780, 440)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(322, 386),
			["tower.default_rally_pos"] = v(313, 471)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(611, 407),
			["tower.default_rally_pos"] = v(665, 470)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(476, 482),
			["tower.default_rally_pos"] = v(406, 440)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(740, 500),
			["tower.default_rally_pos"] = v(725, 432)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(325, 527),
			["tower.default_rally_pos"] = v(341, 473)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(856, 543),
			["tower.default_rally_pos"] = v(878, 468)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(759, 579),
			["tower.default_rally_pos"] = v(653, 565)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			max_upgrade_level = 6,
			locked_towers = {"tower_build_barrack", "tower_build_engineer"}
		}
	},
	nav_mesh = {
		{3, 4, 6, 2},
		{5, 1, 12, 8},
		{nil, 4, 1, 5},
		{3, nil, 6, 1},
		{3, 3, 2, 9},
		{1, 4, 7, 2},
		{6, nil, nil, 12},
		{5, 2, 11, 9},
		{5, 8, 11},
		{11, 13, 14},
		{8, 13, 10},
		{2, 7, 14, 13},
		{8, 12, 14, 10},
		{13, 12, nil, 10}
	},
	required_sounds = {"music_stage23", "BlackburnSounds"},
	required_textures = {"go_enemies_blackburn", "go_stages_blackburn", "go_stage23", "go_stage23_bg"}
}
