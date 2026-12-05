return {
	required_templates = {"kr1.generations.kr3.templates.level_016_templates", "kr1.template_groups.decal_gnoll_burner", "kr1.template_groups.decal_hr_crystal_skull"},
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"ElvenWoodsAmbienceSound"}
		},
		{
			template = "decal_background",
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage16_0001",
			["render.sprites[1].z"] = 1000
		},
		{
			template = "decal_defend_point",
			["editor.exit_id"] = 2,
			pos = v(50, 254)
		},
		{
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			pos = v(51, 481)
		},
		{
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(28, 167)
		},
		{
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(28, 316)
		},
		{
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(28, 412)
		},
		{
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(28, 540)
		},
		{
			template = "decal_hr_crystal_skull",
			["delayed_play.achievement_flag"] = {"MITCHELL_HEDGES", 1},
			pos = v(192, 134)
		},
		{
			template = "decal_s16_bush_burner",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(889, 300)
		},
		{
			template = "decal_s16_bush_burner",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(485, 365)
		},
		{
			template = "decal_s16_bush_holder",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(552, 294)
		},
		{
			template = "decal_s16_bush_holder",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(605, 354)
		},
		{
			template = "decal_s16_ground_archers_land",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			pos = v(391, 365)
		},
		{
			template = "decal_s16_land_1",
			["editor.game_mode"] = 1,
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage16_0003",
			["render.sprites[1].z"] = 1200
		},
		{
			template = "decal_s16_land_2",
			["editor.game_mode"] = 1,
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage16_0002",
			["render.sprites[1].z"] = 1200
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 240,
			["editor.path_id"] = 5,
			["editor.r"] = -4.052314e-15,
			pos = v(974, 179)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 240,
			["editor.path_id"] = 3,
			["editor.r"] = -4.052314e-15,
			pos = v(974, 225)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 240,
			["editor.path_id"] = 4,
			["editor.r"] = -0.349066,
			pos = v(979, 575)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 240,
			["editor.path_id"] = 2,
			["editor.r"] = -0.349066,
			pos = v(979, 621)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 240,
			["editor.path_id"] = 1,
			["editor.r"] = 1.570796,
			pos = v(669, 718)
		},
		{
			template = "fx_s16_burner_explosion",
			["editor.game_mode"] = 1,
			["editor.tag"] = 12,
			pos = v(647, 239),
			["render.sprites[1].r"] = 0
		},
		{
			template = "fx_s16_burner_explosion",
			["editor.game_mode"] = 1,
			["editor.tag"] = 11,
			pos = v(705, 287),
			["render.sprites[1].r"] = 0
		},
		{
			template = "fx_s16_burner_explosion",
			["editor.game_mode"] = 1,
			["editor.tag"] = 13,
			pos = v(557, 288),
			["render.sprites[1].r"] = 0
		},
		{
			template = "fx_s16_burner_explosion",
			["editor.game_mode"] = 1,
			["editor.tag"] = 12,
			pos = v(753, 302),
			["render.sprites[1].r"] = 0
		},
		{
			template = "fx_s16_burner_explosion",
			["editor.game_mode"] = 1,
			["editor.tag"] = 12,
			pos = v(672, 328),
			["render.sprites[1].r"] = 0
		},
		{
			template = "fx_s16_burner_explosion",
			["editor.game_mode"] = 1,
			["editor.tag"] = 13,
			pos = v(611, 343),
			["render.sprites[1].r"] = 0
		},
		{
			template = "fx_s16_burner_explosion",
			["editor.game_mode"] = 1,
			["editor.tag"] = 21,
			pos = v(402, 359),
			["render.sprites[1].r"] = 0
		},
		{
			template = "fx_s16_burner_explosion",
			["editor.game_mode"] = 1,
			["editor.tag"] = 22,
			pos = v(377, 362),
			["render.sprites[1].r"] = 0
		},
		{
			template = "gnoll_bush_spawner",
			pos = v(476, 61),
			["spawner.name"] = "trail1",
			["spawner.pi"] = 7
		},
		{
			template = "gnoll_bush_spawner",
			pos = v(826, 580),
			["spawner.name"] = "trail0",
			["spawner.pi"] = 6
		},
		{
			template = "mega_spawner",
			load_file = "level_016_spawner"
		},
		{
			template = "soldier_s16_ground_archer",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			["nav_rally.center"] = v(382, 369),
			["nav_rally.pos"] = v(382, 369),
			pos = v(382, 369)
		},
		{
			template = "soldier_s16_ground_archer",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			["nav_rally.center"] = v(406, 382),
			["nav_rally.pos"] = v(406, 382),
			pos = v(406, 382)
		},
		{
			template = "tower_bastion",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			pos = v(708, 300),
			["powers.razor_edge.level"] = 2,
			["render.sprites[1].z"] = 1402,
			["tower.default_rally_pos"] = v(572, 220),
			["tower.flip_x"] = true,
			["tower.holder_id"] = "17",
			["ui.nav_mesh_id"] = "17"
		},
		{
			template = "tower_bastion_holder",
			["editor.game_mode"] = 0,
			pos = v(360, 626),
			["tower.default_rally_pos"] = v(457, 577),
			["tower.holder_id"] = "16"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(513, 148),
			["tower.default_rally_pos"] = v(518, 240),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(697, 190),
			["tower.default_rally_pos"] = v(694, 131),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(231, 200),
			["tower.default_rally_pos"] = v(228, 299),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(381, 209),
			["tower.default_rally_pos"] = v(424, 288),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(820, 210),
			["tower.default_rally_pos"] = v(825, 154),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(546, 297),
			["render.sprites[1].z"] = 1100,
			["tower.can_hover"] = false,
			["tower.default_rally_pos"] = v(565, 238),
			["tower.holder_id"] = "15",
			["ui.can_click"] = false,
			["ui.nav_mesh_id"] = "15"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(816, 357),
			["tower.default_rally_pos"] = v(800, 443),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(613, 361),
			["render.sprites[1].z"] = 1100,
			["tower.can_hover"] = false,
			["tower.default_rally_pos"] = v(612, 446),
			["tower.holder_id"] = "14",
			["ui.can_click"] = false,
			["ui.nav_mesh_id"] = "14"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(291, 362),
			["tower.default_rally_pos"] = v(292, 294),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(716, 482),
			["tower.default_rally_pos"] = v(717, 423),
			["tower.holder_id"] = "13",
			["ui.nav_mesh_id"] = "13"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(511, 504),
			["tower.default_rally_pos"] = v(487, 446),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(846, 504),
			["tower.default_rally_pos"] = v(872, 447),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(323, 516),
			["tower.default_rally_pos"] = v(324, 456),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(575, 576),
			["tower.default_rally_pos"] = v(507, 633),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(721, 609),
			["tower.default_rally_pos"] = v(641, 666),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		locked_towers = {"tower_build_archer", "tower_build_engineer"}
	}},
	level_terrain_style = "tower_holder_elven_woods",
	locked_hero = false,
	max_upgrade_level = 6,
	nav_mesh = {
		{4, nil, 2, 13},
		{1, 1, 16, 7},
		{nil, 4, 17, 6},
		{nil, 1, 13, 3},
		{6, 17, 10},
		{nil, 3, 5},
		{13, 2, 8, 14},
		{7, 16, nil, 11},
		{10, 11, 12, 10},
		{5, 15, 9},
		{15, 8, nil, 12},
		{9, 11},
		{4, 1, 7, 17},
		{17, 13, 15, 15},
		{17, 14, 11, 10},
		{2, nil, nil, 8},
		{3, 13, 14, 5}
	},
	required_sounds = {"music_stage64", "ElvesTowerBastionSounds", "ElvesLevelHRSounds", "ElvenWoodsAmbienceSounds", "ElvesCreepHyena"},
	required_textures = {"go_enemies_elven_woods", "go_enemies_hulking_rage", "go_stage64", "go_stage64_bg", "go_stages_hulking_rage"},
	show_comic_idx = 7
}
