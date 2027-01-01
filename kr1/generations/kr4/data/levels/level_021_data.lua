return {
	required_sounds = {"sounds_stage_kr4_021"},
	required_templates = {"kr1.generations.kr4.templates.frozen_north_templates", "kr1.generations.kr4.templates.winter_templates", "kr1.generations.kr4.templates.level_021_templates"},
	required_textures = {"go_stage_kr4_021", "go_stage_kr4_021_decor", "kr4_frozen_north", "kr4_winter", "kr4_winter_fx", "kr4_mercenary_troll_hut"},
	level_terrain_style = TERRAIN_STYLE_KR4_ICE,
	locked_hero = false,
	max_upgrade_level = 6,
	ice_blocks = {
		["15"] = {
			wave = 6,
			heroic_wave = 3,
			pi = 2,
			ni = 75
		},
		["16"] = {
			wave = 15,
			heroic_wave = 5,
			pi = 2,
			ni = 75
		},
		["17"] = {
			wave = 14,
			heroic_wave = 4,
			pi = 4,
			ni = 100
		},
		["18"] = {
			wave = 14,
			heroic_wave = 5,
			pi = 3,
			ni = 125
		},
		["19"] = {
			wave = 6,
			heroic_wave = 5,
			pi = 3,
			ni = 125
		},
		["20"] = {
			wave = 10,
			heroic_wave = 4,
			pi = 2,
			ni = 137
		},
		["21"] = {
			wave = 15,
			heroic_wave = 6,
			pi = 4,
			ni = 145
		},
		["22"] = {
			wave = 15,
			heroic_wave = 6,
			pi = 4,
			ni = 75
		},
		["23"] = {
			wave = 10,
			heroic_wave = 6,
			pi = 4,
			ni = 95
		},
		["24"] = {
			wave = 3,
			heroic_wave = 3,
			pi = 4,
			ni = 50
		}
	},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(961, 465)
	}},
	entities_list = {

		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_021",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(810, 548),
			["tower.default_rally_pos"] = v(751, 493),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(580, 422),
			["tower.default_rally_pos"] = v(487, 426),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(368, 435),
			["tower.default_rally_pos"] = v(337, 552),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(236, 351),
			["tower.default_rally_pos"] = v(210, 291),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(829, 387),
			["tower.default_rally_pos"] = v(850, 473),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(829, 387),
			["tower.default_rally_pos"] = v(850, 473),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(829, 387),
			["tower.default_rally_pos"] = v(850, 473),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(567, 581),
			["tower.default_rally_pos"] = v(568, 526),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(567, 581),
			["tower.default_rally_pos"] = v(568, 526),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(567, 581),
			["tower.default_rally_pos"] = v(568, 526),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(428, 591),
			["tower.default_rally_pos"] = v(436, 526),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(428, 591),
			["tower.default_rally_pos"] = v(436, 526),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(428, 591),
			["tower.default_rally_pos"] = v(436, 526),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(480, 203),
			["tower.default_rally_pos"] = v(566, 169),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(398, 268),
			["tower.default_rally_pos"] = v(311, 214),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(398, 268),
			["tower.default_rally_pos"] = v(311, 214),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(398, 268),
			["tower.default_rally_pos"] = v(311, 214),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(695, 132),
			["tower.default_rally_pos"] = v(717, 231),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(676, 294),
			["tower.default_rally_pos"] = v(618, 233),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(820, 294),
			["tower.default_rally_pos"] = v(816, 231),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(820, 294),
			["tower.default_rally_pos"] = v(816, 231),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(820, 294),
			["tower.default_rally_pos"] = v(816, 231),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(285, 596),
			["tower.default_rally_pos"] = v(285, 636),
			["ui.nav_mesh_id"] = "15",
			["tower.holder_id"] = "15"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(284, 449),
			["tower.default_rally_pos"] = v(219, 480),
			["ui.nav_mesh_id"] = "16",
			["tower.holder_id"] = "16"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(220, 162),
			["tower.default_rally_pos"] = v(273, 158),
			["ui.nav_mesh_id"] = "17",
			["tower.holder_id"] = "17"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(415, 317),
			["tower.default_rally_pos"] = v(407, 348),
			["ui.nav_mesh_id"] = "18",
			["tower.holder_id"] = "18"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(630, 327),
			["tower.default_rally_pos"] = v(407, 348),
			["ui.nav_mesh_id"] = "19",
			["tower.holder_id"] = "19"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(702, 407),
			["tower.default_rally_pos"] = v(702, 413),
			["ui.nav_mesh_id"] = "20",
			["tower.holder_id"] = "20"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(785, 132),
			["tower.default_rally_pos"] = v(785, 145),
			["ui.nav_mesh_id"] = "21",
			["tower.holder_id"] = "21"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(315, 305),
			["tower.default_rally_pos"] = v(315, 318),
			["ui.nav_mesh_id"] = "22",
			["tower.holder_id"] = "22"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(316, 83),
			["tower.default_rally_pos"] = v(316, 96),
			["ui.nav_mesh_id"] = "23",
			["tower.holder_id"] = "23"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(121, 347),
			["tower.default_rally_pos"] = v(121, 366),
			["ui.nav_mesh_id"] = "24",
			["tower.holder_id"] = "24"
		},
		{
			["editor.r"] = 1.6796085316121416,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(650, 718)
		},
		{
			["editor.r"] = -3.1245003011920764,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-116, 630)
		},
		{
			["editor.r"] = -3.115957245068116,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-116, 577)
		},
		{
			["editor.r"] = -3.0045264792796056,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-116, 282)
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 530),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 401),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 282),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 151),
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
			pos = v(960, 465)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(960, 222)
		},
		{
			template = "decal_kr4_021_captain",
			pos = v(229, 689),
			["render.sprites[1].z"] = Z_DECALS
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{16, 15, nil, 24},
		{nil, nil, 7, 6},
		{20, 7, 18, 19},
		{3, 8, 16, 18},
		{22, 16, 24, 13},
		{nil, 2, 20, 14},
		{2, nil, 8, 3},
		{7, nil, 15, 4},
		{19, 18, 10, nil},
		{9, 18, 22, 23},
		{21, 12, 9, nil},
		{14, 20, 19, 11},
		{17, 24, nil, nil},
		{nil, 6, 12, 21},
		{8, nil, nil, 16},
		{4, 15, 1, 5},
		{23, 22, 13, nil},
		{3, 4, 22, 10},
		{12, 3, 9, 11},
		{6, 2, 3, 19},
		{nil, 14, 11, nil},
		{10, 4, 5, 17},
		{9, 10, 17, nil},
		{5, 1, nil, 13}
	}
}
