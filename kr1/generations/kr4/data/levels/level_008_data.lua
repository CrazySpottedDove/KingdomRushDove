return {
	level_terrain_style = TERRAIN_STYLE_KR4_ICE,
	required_templates = {"kr1.generations.kr4.templates.frozen_north_templates", "kr1.generations.kr4.templates.level_008_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(963, 329)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_008",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(380, 357),
			["tower.default_rally_pos"] = v(320, 300),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(380, 357),
			["tower.default_rally_pos"] = v(320, 300),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(380, 357),
			["tower.default_rally_pos"] = v(320, 300),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			pos = v(560, 427),
			["tower.default_rally_pos"] = v(649, 344),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(445, 293),
			["tower.default_rally_pos"] = v(355, 264),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(728, 196),
			["tower.default_rally_pos"] = v(631, 173),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(534, 151),
			["tower.default_rally_pos"] = v(576, 234),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			pos = v(746, 359),
			["tower.default_rally_pos"] = v(730, 310),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(860, 229),
			["tower.default_rally_pos"] = v(812, 312),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(207, 279),
			["tower.default_rally_pos"] = v(300, 322),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(290, 412),
			["tower.default_rally_pos"] = v(229, 363),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "mercenary_troll_hut",
			pos = v(853, 387),
			["tower.default_rally_pos"] = v(904, 333),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(701, 536),
			["tower.default_rally_pos"] = v(605, 529),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(701, 536),
			["tower.default_rally_pos"] = v(605, 529),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(701, 536),
			["tower.default_rally_pos"] = v(605, 529),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			pos = v(360, 552),
			["tower.default_rally_pos"] = v(462, 567),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(545, 603),
			["tower.default_rally_pos"] = v(535, 558),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(335, 617),
			["tower.default_rally_pos"] = v(430, 630),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-83, 392)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-83, 346)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(444, 703)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(394, 705)
		},
		{
			template = "decal_defense_flag",
			pos = v(963, 384),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(963, 252),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(963, 329)
		},
		{
			template = "decal_defense_flag",
			pos = v(553, 35),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(692, 35),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(626, 35)
		},
		{
			template = "decal_loop",
			pos = v(210, 491),
			["render.sprites[1].name"] = "stage_kr4_008_fire_run"
		},
		{
			template = "decal_kr4_008_mast",
			pos = v(950, 635)
		},
		{
			template = "decal_static",
			pos = v(874.825, 777.924),
			["render.sprites[1].anchor.x"] = 0,
			["render.sprites[1].anchor.y"] = 1,
			["render.sprites[1].name"] = "stage_kr4_008_Stage_7_mask_0"
		},
		{
			template = "decal_static",
			pos = v(900.109, 777.924),
			["render.sprites[1].anchor.x"] = 0,
			["render.sprites[1].anchor.y"] = 1,
			["render.sprites[1].name"] = "stage_kr4_008_Stage_7_mask"
		},
		{
			template = "decal_static",
			pos = v(457, 400),
			["render.sprites[1].anchor.y"] = 0.33,
			["render.sprites[1].name"] = "stage_kr4_008_Stage7_hornHouse"
		},
		{
			template = "decal_kr4_008_horn",
			pos = v(457, 400)
		},
		{
			template = "decal_kr4_008_olaf",
			pos = v(90, 170)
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
		{3, 12, 9, 5},
		{11, 13, 1, 3},
		{4, 2, 1, 5},
		{7, 6, 5, nil},
		{4, 3, 8, nil},
		{10, 11, 2, 4},
		{nil, 10, 4, nil},
		{1, 9, nil, nil},
		{1, 12, nil, 8},
		{nil, nil, 6, 7},
		{10, nil, 13, 6},
		{13, 14, nil, 9},
		{11, nil, 12, 2},
		{13, nil, nil, 12}
	},
	invalid_path_ranges = {},
	unlock_towers = {"tower_melting_furnace"},
	required_sounds = {"sounds_stage_kr4_008"},
	required_textures = {"go_stage_kr4_008", "go_stage_kr4_008_decor", "kr4_frozen_north", "kr4_mercenary_troll_hut"}
}
