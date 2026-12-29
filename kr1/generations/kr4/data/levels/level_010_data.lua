return {
	level_terrain_style = TERRAIN_STYLE_KR4_ICE,
	required_templates = {"kr1.generations.kr4.templates.frozen_north_templates", "kr1.generations.kr4.templates.level_010_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(459, 50)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_010",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(670, 157),
			["tower.default_rally_pos"] = v(776, 140),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(419, 237),
			["tower.default_rally_pos"] = v(525, 253),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(708, 262),
			["tower.default_rally_pos"] = v(732, 355),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(410, 152),
			["tower.default_rally_pos"] = v(506, 132),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(410, 152),
			["tower.default_rally_pos"] = v(506, 132),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(410, 152),
			["tower.default_rally_pos"] = v(506, 132),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(838, 401),
			["tower.default_rally_pos"] = v(785, 347),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(799, 235),
			["tower.default_rally_pos"] = v(897, 236),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(193, 183),
			["tower.default_rally_pos"] = v(225, 264),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(239, 329),
			["tower.default_rally_pos"] = v(327, 306),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(888, 476),
			["tower.default_rally_pos"] = v(800, 500),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(628, 418),
			["tower.default_rally_pos"] = v(740, 420),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(130, 397),
			["tower.default_rally_pos"] = v(120, 310),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(130, 397),
			["tower.default_rally_pos"] = v(120, 310),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(130, 397),
			["tower.default_rally_pos"] = v(120, 310),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(415, 412),
			["tower.default_rally_pos"] = v(340, 400),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(520, 387),
			["tower.default_rally_pos"] = v(500, 325),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(520, 387),
			["tower.default_rally_pos"] = v(500, 325),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(520, 387),
			["tower.default_rally_pos"] = v(500, 325),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-83, 338)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(131, 649)
		},
		{
			["editor.r"] = 0.3743336160075839,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(897, 620)
		},
		{
			["editor.r"] = 0.9797634294924663,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(955, 429)
		},
		{
			template = "decal_defense_flag",
			pos = v(814, 50),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(663, 50),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(459, 50)
		},
		{
			template = "decal_defense_flag",
			pos = v(540, 50),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(372, 50),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(739, 50)
		},
		{
			template = "decal_static",
			pos = v(51, 462),
			["render.sprites[1].anchor.y"] = 0.024,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_010_Stage9_house_left"
		},
		{
			template = "decal_static",
			pos = v(1020, 515),
			["render.sprites[1].anchor.y"] = 0.033,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_010_Stage9_house_right"
		},
		{
			template = "decal_static",
			pos = v(-16, 532),
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_010_Stage_9_mask_1"
		},
		{
			template = "decal_static",
			pos = v(1065, 514),
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_010_Stage_9_mask_0"
		},
		{
			template = "decal_static",
			pos = v(1037, 470),
			["render.sprites[1].anchor.x"] = 0.444,
			["render.sprites[1].anchor.y"] = 0.226,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_010_Stage_9_mask_2"
		},
		{
			template = "decal_static",
			pos = v(1023.0, 444),
			["render.sprites[1].anchor.y"] = 0.052,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_010_Stage_9_tavern_top"
		},
		{
			template = "decal_static",
			pos = v(1023.0, 444),
			["render.sprites[1].anchor.y"] = 0.052,
			["render.sprites[1].name"] = "stage_kr4_010_Stage_9_tavern_floor"
		},
		{
			template = "decal_loop",
			pos = v(531, 491),
			["render.sprites[1].name"] = "stage_kr4_010_fire_run"
		},
		{
			template = "decal_kr4_010_hodor",
			pos = v(790, 610)
		},
		{
			template = "decal_static",
			pos = v(790, 610),
			["render.sprites[1].anchor.y"] = 0.34,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_010_stage_9_hodor_mask"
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
		{6, 3, 4, nil},
		{1, 12, 8, 4},
		{6, 10, 13, 1},
		{1, 2, 7, nil},
		{nil, 9, 10, 6},
		{nil, 5, 3, nil},
		{4, 8, nil, nil},
		{12, nil, 11, 7},
		{nil, nil, 10, 5},
		{5, nil, 13, 3},
		{8, nil, nil, 7},
		{13, nil, 8, 2},
		{10, nil, 12, 2}
	},
	invalid_path_ranges = {{
		path_id = 2,
		from = 1,
		to = 15
	}, {
		path_id = 4,
		from = 1,
		to = 6
	}},
	unlock_towers = {"tower_spirit_mausoleum"},
	required_sounds = {"sounds_stage_kr4_010"},
	required_textures = {"go_stage_kr4_010", "go_stage_kr4_010_decor", "kr4_frozen_north", "kr4_mercenary_troll_hut", "kr4_frozen_north_viking_boss"}
}
