return {
	required_templates = {"kr1.generations.kr1.templates.level_025_templates", "kr1.template_groups.background_sounds_blackburn", "kr1.template_groups.decal_blackburn", "kr1.template_groups.decal_bat_flying"},
	locked_hero = false,
	level_terrain_style = "tower_holder_blackburn",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "background_sounds_blackburn",
			sounds = {"BlackburnAmbienceBlackburn"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "CB_tree",
			pos = v(714, 56),
			["render.sprites[1].anchor"] = v(0.5, 0.14),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "defendFlag",
			pos = v(475, 87),
			["render.sprites[1].anchor"] = v(0.5, 0.17),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "defendFlag",
			pos = v(650, 87),
			["render.sprites[1].anchor"] = v(0.5, 0.17),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "CB_tree",
			pos = v(758, 119),
			["render.sprites[1].anchor"] = v(0.5, 0.14),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_25",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "CB_Stg25_witchHouse",
			pos = v(399, 534),
			["render.sprites[1].anchor"] = v(0.5, 0),
			["render.sprites[1].scale"] = v(1, 1)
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
			["delayed_play.min_delay"] = 0,
			["render.sprites[1].r"] = 0,
			template = "decal_blackburn_bubble",
			["delayed_play.max_delay"] = 1,
			pos = v(345, 13),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 0,
			["render.sprites[1].r"] = 0,
			template = "decal_blackburn_bubble",
			["delayed_play.max_delay"] = 1,
			pos = v(329, 87),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 0,
			["render.sprites[1].r"] = 0,
			template = "decal_blackburn_bubble",
			["delayed_play.max_delay"] = 1,
			pos = v(358, 142),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 0,
			["render.sprites[1].r"] = 0,
			template = "decal_blackburn_bubble",
			["delayed_play.max_delay"] = 1,
			pos = v(312, 480),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 0,
			["render.sprites[1].r"] = 0,
			template = "decal_blackburn_bubble",
			["delayed_play.max_delay"] = 1,
			pos = v(116, 569),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 0,
			["render.sprites[1].r"] = 0,
			template = "decal_blackburn_bubble",
			["delayed_play.max_delay"] = 1,
			pos = v(247, 606),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 0,
			["render.sprites[1].r"] = 0,
			template = "decal_blackburn_bubble",
			["delayed_play.max_delay"] = 1,
			pos = v(458, 714),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_blackburn_smoke",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_smoke_jump",
			pos = v(382, 63),
			["render.sprites[1].scale"] = v(1.2, 1.2)
		},
		{
			template = "decal_blackburn_smoke",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_smoke_jump",
			pos = v(271, 546),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_blackburn_smoke",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_smoke_jump",
			pos = v(284, 596),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_blackburn_smoke",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_smoke_jump",
			pos = v(36, 603),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_blackburn_smoke",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_smoke_jump",
			pos = v(485, 705),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_blackburn_smoke",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_smoke_jump",
			pos = v(103, 719),
			["render.sprites[1].scale"] = v(1.2, 1.2)
		},
		{
			template = "decal_blackburn_smoke",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_smoke_jump",
			pos = v(258, 736),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_blackburn_smoke",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_smoke_jump",
			pos = v(-49, 752),
			["render.sprites[1].scale"] = v(1.2, 1.2)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(291, 60),
			["render.sprites[1].scale"] = v(1.2, 1.2)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(420, 101),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(308, 135),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(313, 143),
			["render.sprites[1].scale"] = v(1.2, 1.2)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(454, 384),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(468, 393),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			["render.sprites[1].z"] = 1400,
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip"] = true,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(640, 470),
			["render.sprites[1].scale"] = v(0.5, 0.5)
		},
		{
			["render.sprites[1].z"] = 1400,
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(186, 471),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(620, 489),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(603, 497),
			["render.sprites[1].scale"] = v(-0.9, 0.9)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(302, 509),
			["render.sprites[1].scale"] = v(-0.9, 0.9)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(293, 515),
			["render.sprites[1].scale"] = v(-1.2, 1.2)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(202, 541),
			["render.sprites[1].scale"] = v(-1.2, 1.2)
		},
		{
			["render.sprites[1].z"] = 1400,
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(219, 544),
			["render.sprites[1].scale"] = v(0.9, 0.9)
		},
		{
			["render.sprites[1].z"] = 1400,
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(8, 550),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			["render.sprites[1].z"] = 1400,
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip"] = true,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(17, 555),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].z"] = 1400,
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].flip"] = true,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(-86, 650),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			["render.sprites[1].z"] = 1400,
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(166, 669),
			["render.sprites[1].scale"] = v(0.9, 0.9)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(225, 679),
			["render.sprites[1].scale"] = v(0.9, 0.9)
		},
		{
			["render.sprites[1].z"] = 1400,
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(34, 685),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(214, 688),
			["render.sprites[1].scale"] = v(-1.2, 1.2)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(574, 707),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(301, 725),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_blackburn_weed",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_blackburn_weed_idle",
			pos = v(280, 732),
			["render.sprites[1].scale"] = v(-1.2, 1.2)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(564, 75)
		},
		{
			template = "decal_s25_nessie",
			pos = v(169, 459)
		},
		{
			["editor.r"] = -0.139626,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(985, 195)
		},
		{
			["editor.r"] = 4.29351,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 32,
			pos = v(395, 231)
		},
		{
			["editor.r"] = 0.977384,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 32,
			pos = v(327, 357)
		},
		{
			["editor.r"] = 3.141593,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 250,
			pos = v(40, 371)
		},
		{
			["editor.r"] = 2.373648,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 32,
			pos = v(495, 498)
		},
		{
			["editor.r"] = 3.420845,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 32,
			pos = v(504, 643)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 60,
			pos = v(662, 720)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(473, 133),
			["tower.default_rally_pos"] = v(557, 77)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(783, 168),
			["tower.default_rally_pos"] = v(644, 182)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(540, 179),
			["tower.default_rally_pos"] = v(596, 124)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(287, 212),
			["tower.default_rally_pos"] = v(289, 312)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(203, 243),
			["tower.default_rally_pos"] = v(221, 337)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(813, 245),
			["tower.default_rally_pos"] = v(910, 254)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(716, 267),
			["tower.default_rally_pos"] = v(638, 215)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(427, 306),
			["tower.default_rally_pos"] = v(435, 244)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(525, 343),
			["tower.default_rally_pos"] = v(526, 277)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(914, 386),
			["tower.default_rally_pos"] = v(879, 312)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(267, 393),
			["tower.default_rally_pos"] = v(259, 326)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(706, 426),
			["tower.default_rally_pos"] = v(716, 362)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(761, 483),
			["tower.default_rally_pos"] = v(802, 409)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_blackburn",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(831, 529),
			["tower.default_rally_pos"] = v(860, 463)
		}
	},
	invalid_path_ranges = {{
		path_id = 7,
		from = 1,
		flags = NF_RALLY
	}},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			max_upgrade_level = 6,
			locked_towers = {"tower_build_archer", "tower_build_barrack"}
		}
	},
	nav_mesh = {
		{6, 4, 2, 9},
		{1, nil, 7, 12},
		{
			[3] = 4,
			[4] = 6
		},
		{3, 3, 1, 1},
		{6, 6, 9, 10},
		{nil, 3, 1, 5},
		{2, nil, 8, 11},
		{7, nil, 13, 14},
		{5, 1, 12, 10},
		{5, 9, 12},
		{12, 7, 14},
		{10, 2, 11},
		{14, 8},
		{11, 8, 13}
	},
	required_sounds = {"music_stage25", "BlackburnSounds"},
	required_textures = {"go_enemies_blackburn", "go_stages_blackburn", "go_stage25", "go_stage25_bg"}
}
