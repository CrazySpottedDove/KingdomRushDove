return {
	required_sounds = {"sounds_stage_kr4_037", "enemies_terrain_8"},
	required_templates = {"kr1.generations.kr4.templates.sandstorm_templates", "kr1.generations.kr4.templates.level_037_templates"},
	required_textures = {"go_stage_kr4_037", "go_stage_kr4_037_decor", "kr4_sandstorm", "kr4_sandstorm_aux", "kr4_sandstorm_malagar", "kr4_sandstorm_crowd", "kr4_sandstorm_malik", "kr4_sandstorm_malik_fx"},
	level_terrain_style = TERRAIN_STYLE_KR4_SANDSTORM,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(894, 384)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_037",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(328, 307),
			["tower.default_rally_pos"] = v(305, 260),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(487, 191),
			["tower.default_rally_pos"] = v(431, 255),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(645, 188),
			["tower.default_rally_pos"] = v(653, 268),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_sandstorm",
			pos = v(502, 311),
			["tower.default_rally_pos"] = v(500, 392),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_sandstorm",
			pos = v(502, 311),
			["tower.default_rally_pos"] = v(500, 392),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			editor_game_mode = GAME_MODE_IRON,
			template = "tower_orc_warriors",
			pos = v(502, 311),
			["tower.default_rally_pos"] = v(500, 392),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(835, 438),
			["tower.default_rally_pos"] = v(835, 388),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(339, 483),
			["tower.default_rally_pos"] = v(314, 558),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(762, 309),
			["tower.default_rally_pos"] = v(678, 372),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(852, 310),
			["tower.default_rally_pos"] = v(848, 262),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(439, 580),
			["tower.default_rally_pos"] = v(432, 539),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_sandstorm",
			pos = v(756, 467),
			["tower.default_rally_pos"] = v(777, 540),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_sandstorm",
			pos = v(756, 467),
			["tower.default_rally_pos"] = v(777, 540),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			editor_game_mode = GAME_MODE_IRON,
			template = "tower_orc_warriors",
			pos = v(756, 467),
			["tower.default_rally_pos"] = v(777, 540),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(589, 440),
			["tower.default_rally_pos"] = v(670, 457),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(302, 432),
			["tower.default_rally_pos"] = v(282, 395),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(624, 578),
			["tower.default_rally_pos"] = v(620, 538),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(504, 464),
			["tower.default_rally_pos"] = v(409, 457),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			["editor.r"] = 2.743488093398421,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(227, 537)
		},
		{
			["editor.r"] = -3.0899145691073633,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(236, 587)
		},
		{
			["editor.r"] = 2.295294281914357,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(197, 494)
		},
		{
			["editor.r"] = 3.132972177477657,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(176, 394)
		},
		{
			["editor.r"] = -2.7121522283603303,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(167, 444)
		},
		{
			["editor.r"] = 2.6740690950063,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(164, 343)
		},
		{
			["editor.r"] = -2.879879151188588,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(215, 256)
		},
		{
			["editor.r"] = 2.9509537476756975,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(217, 204)
		},
		{
			["editor.r"] = -2.4348199474579784,
			["editor.path_id"] = 9,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(192, 301)
		},
		{
			template = "decal_defense_flag",
			pos = v(860, 490),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(801, 572),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(901, 432),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(912, 328),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(905, 291),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(860, 192),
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
			pos = v(831, 536)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(900, 390)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(881, 245)
		},
		{
			template = "decal",
			pos = v(512, 384),
			["render.sprites[1].z"] = Z_OBJECTS_COVERS,
			["render.sprites[1].name"] = "kr4_hh_Stage_36_masks_0001",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(512.5, 384),
			["render.sprites[1].z"] = Z_OBJECTS_COVERS,
			["render.sprites[1].name"] = "kr4_hh_Stage_36_masks_0004",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(512.5, 384),
			["render.sprites[1].z"] = Z_OBJECTS_COVERS,
			["render.sprites[1].name"] = "kr4_hh_Stage_36_masks_0003",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(512, 384),
			["render.sprites[1].z"] = Z_OBJECTS_COVERS,
			["render.sprites[1].name"] = "kr4_hh_Stage_36_masks_0002",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(512.5, 384),
			["render.sprites[1].z"] = Z_OBJECTS_COVERS,
			["render.sprites[1].name"] = "kr4_hh_Stage_36_masks_0005",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(512.5, 384),
			["render.sprites[1].z"] = Z_OBJECTS_COVERS,
			["render.sprites[1].name"] = "kr4_hh_Stage_36_masks_0006",
			["render.sprites[1].animated"] = false
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{4, 12, nil, nil},
		{3, 4, 1, nil},
		{8, 7, 2, nil},
		{3, 14, 1, 2},
		{nil, nil, 10, 8},
		{9, nil, nil, 12},
		{8, 5, 11, 3},
		{nil, 5, 7, nil},
		{13, nil, 6, 14},
		{5, nil, 11, 7},
		{10, 13, 14, 4},
		{14, 6, nil, 1},
		{10, nil, 14, 11},
		{11, 9, 6, 4}
	}
}
