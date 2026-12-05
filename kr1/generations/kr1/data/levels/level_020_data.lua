return {
	required_templates = {"kr1.generations.kr1.templates.level_020_templates", "kr1.template_groups.decal_inferno"},
	locked_hero = false,
	level_terrain_style = "tower_holder_wasteland",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "aura_burning_floor",
			pos = v(254, 262)
		},
		{
			template = "aura_burning_floor",
			pos = v(583, 293)
		},
		{
			template = "aura_burning_floor",
			pos = v(210, 301)
		},
		{
			template = "aura_burning_floor",
			pos = v(654, 301)
		},
		{
			template = "aura_burning_floor",
			pos = v(167, 338)
		},
		{
			template = "aura_burning_floor",
			pos = v(707, 338)
		},
		{
			template = "aura_burning_floor",
			pos = v(535, 502)
		},
		{
			template = "aura_burning_floor",
			pos = v(604, 529)
		},
		{
			template = "aura_burning_floor",
			pos = v(673, 557)
		},
		{
			template = "aura_burning_floor",
			pos = v(580, 577)
		},
		{
			template = "aura_burning_floor",
			pos = v(541, 615)
		},
		{
			template = "burning_floor_controller",
			cooldowns = {{
				[4] = {3, 40},
				[5] = {3, 40},
				[8] = {3, 20},
				[9] = {3, 30},
				[10] = {3, 40},
				[13] = {3, 20},
				[15] = {20, 40},
				[16] = {3, 5},
				[17] = {3, 5},
				[18] = {3, 5}
			}, {{1, 10}, {15, 25}, {15, 50}, {5, 40}, {15, 120}, {20, 240}}, {{5, 9999}}},
			pos = v(254, 262)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_20",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(570, 722)
		},
		{
			template = "decal_demon_portal_big",
			out_nodes = {
				[2] = 3
			},
			pos = v(927, 283)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_inferno_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(320, 20),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_inferno_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(353, 44),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_inferno_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(1069, 621),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_inferno_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(1101, 643),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_inferno_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(955, 647),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_inferno_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(747, 657),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_inferno_bubble",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(850, 663),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_lava_fall",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_lava_fall_idle",
			pos = v(389, 649),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_lava_splash",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(303, 50),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_lava_splash",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(987, 640),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_lava_splash",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(884, 660),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_lava_splash",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(1056, 661),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_lava_splash",
			["delayed_play.max_delay"] = 13.333333,
			pos = v(797, 665),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = 7.15585,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 30,
			pos = v(858, 178)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(37, 216)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(357, 146),
			["tower.default_rally_pos"] = v(241, 188)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(558, 206),
			["tower.default_rally_pos"] = v(553, 142)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(680, 207),
			["tower.default_rally_pos"] = v(684, 142)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(161, 223),
			["tower.default_rally_pos"] = v(162, 180)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(363, 265),
			["tower.default_rally_pos"] = v(469, 225)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(300, 320),
			["tower.default_rally_pos"] = v(235, 270)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(463, 346),
			["tower.default_rally_pos"] = v(486, 273)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(240, 376),
			["tower.default_rally_pos"] = v(183, 315)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(674, 437),
			["tower.default_rally_pos"] = v(714, 349)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(755, 476),
			["tower.default_rally_pos"] = v(777, 403)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(852, 479),
			["tower.default_rally_pos"] = v(853, 418)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(374, 489),
			["tower.default_rally_pos"] = v(375, 430)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(260, 525),
			["tower.default_rally_pos"] = v(256, 467)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_wasteland",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(648, 614),
			["tower.default_rally_pos"] = v(650, 556)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			max_upgrade_level = 6,
			locked_towers = {"tower_build_mage"}
		}
	},
	nav_mesh = {
		{2, 5, 4},
		{3, 7, 1},
		{11, 9, 2},
		{1, 8, nil, 1},
		{7, 12, 6, 1},
		{5, 12, 8, 1},
		{9, 12, 5, 2},
		{6, 13, 4, 4},
		{10, 14, 7, 3},
		{11, 14, 9, 9},
		{nil, 14, 10, 3},
		{14, nil, 13, 7},
		{12, nil, nil, 8},
		{10, nil, 12, 9}
	},
	required_sounds = {"music_stage20"},
	required_textures = {"go_enemies_wastelands", "go_enemies_torment", "go_stages_rotten_torment", "go_stage20", "go_stage20_bg", "go_enemies_blackburn"}
}
