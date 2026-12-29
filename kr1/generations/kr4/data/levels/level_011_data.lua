return {
	level_terrain_style = TERRAIN_STYLE_KR4_ICE,
	required_templates = {"kr1.generations.kr4.templates.frozen_north_templates", "kr1.generations.kr4.templates.level_011_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(683, 70)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_011",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(406, 408),
			["tower.default_rally_pos"] = v(316, 385),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(230, 465),
			["tower.default_rally_pos"] = v(310, 531),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(412, 296),
			["tower.default_rally_pos"] = v(317, 282),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(412, 296),
			["tower.default_rally_pos"] = v(317, 282),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(412, 296),
			["tower.default_rally_pos"] = v(317, 282),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(222, 287),
			["tower.default_rally_pos"] = v(247, 221),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(727, 465),
			["tower.default_rally_pos"] = v(622, 443),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(551, 535),
			["tower.default_rally_pos"] = v(642, 520),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(551, 535),
			["tower.default_rally_pos"] = v(642, 520),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(551, 535),
			["tower.default_rally_pos"] = v(642, 520),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(400, 555),
			["tower.default_rally_pos"] = v(327, 467),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(400, 555),
			["tower.default_rally_pos"] = v(327, 467),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(400, 555),
			["tower.default_rally_pos"] = v(327, 467),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			pos = v(295, 610),
			["tower.default_rally_pos"] = v(233, 565),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(543, 363),
			["tower.default_rally_pos"] = v(650, 366),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			pos = v(765, 380),
			["tower.default_rally_pos"] = v(748, 322),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(793, 213),
			["tower.default_rally_pos"] = v(695, 184),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(926, 264),
			["tower.default_rally_pos"] = v(880, 362),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(610, 253),
			["tower.default_rally_pos"] = v(705, 254),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(610, 253),
			["tower.default_rally_pos"] = v(705, 254),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(610, 253),
			["tower.default_rally_pos"] = v(705, 254),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = -2.9441970937399127,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(199, 604)
		},
		{
			["editor.r"] = 0.5244092235441183,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(814, 627)
		},
		{
			["editor.r"] = -0.18061861058426748,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1142, 438)
		},
		{
			template = "decal_defense_flag",
			pos = v(60, 270),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(60, 134),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(60, 205)
		},
		{
			template = "decal_defense_flag",
			pos = v(610, 73),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(754, 73),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(683, 70)
		},
		{
			template = "decal_static",
			pos = v(463, 104),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.251,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_011_Stage_10_mask_2"
		},
		{
			template = "decal_static",
			pos = v(901, 562),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.068,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_011_Stage_10_mask_1"
		},
		{
			template = "decal_static",
			pos = v(33, 472),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_011_Stage_10_mask_0"
		},
		{
			template = "decal_static",
			pos = v(921, 580),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.074,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_011_Stage10_mask1"
		},
		{
			template = "decal_static",
			pos = v(113, 497),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_011_Stage10_mask_bones"
		},
		{
			template = "decal_static",
			pos = v(815, 543),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.07,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_011_Stage10_cuernos_1"
		},
		{
			template = "decal_static",
			pos = v(815, 550),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.204,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_011_Stage10_cuernos_2"
		},
		{
			template = "decal_static",
			pos = v(815, 568),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.488,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_011_Stage10_cuernos_3"
		},
		{
			template = "decal_static",
			pos = v(494, 111),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_011_Stage10_mask_drogon"
		},
		{
			template = "decal_kr4_011_bone",
			pos = v(824, 444),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "decal_kr4_011_bone",
			pos = v(526, 320),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "decal_kr4_011_bone",
			pos = v(875, 246),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "decal_kr4_011_bone",
			pos = v(223, 395),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "decal_kr4_011_bone",
			pos = v(456, 566),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "decal_kr4_011_skull",
			pos = v(510, 577),
			["render.sprites[1].z"] = Z_DECALS
		}
	},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			locked_towers = {},
			max_upgrade_level = 6
		}
	},
	nav_mesh = {
		{9, 7, 2, 3},
		{1, 8, nil, 4},
		{9, 1, 4, nil},
		{3, 2, nil, nil},
		{nil, nil, 6, 10},
		{5, nil, 7, 9},
		{6, nil, 8, 1},
		{7, nil, nil, 2},
		{5, 6, 1, 13},
		{12, 5, 13, 11},
		{12, 10, 13, nil},
		{nil, 5, 11, nil},
		{11, 9, 3, nil}
	},
	invalid_path_ranges = {},
	unlock_towers = {"tower_goblirang"},
	required_exoskeletons = {"stage_kr4_011_boneheart"},
	required_sounds = {"sounds_stage_kr4_011"},
	required_textures = {"go_stage_kr4_011", "go_stage_kr4_011_decor", "kr4_frozen_north", "kr4_mercenary_troll_hut"}
}
