return {
	required_sounds = {"sounds_stage_kr4_022"},
	required_templates = {"kr1.generations.kr4.templates.frozen_north_templates", "kr1.generations.kr4.templates.winter_templates", "kr1.generations.kr4.templates.level_022_templates"},
	required_textures = {"go_stage_kr4_022", "go_stage_kr4_022_decor", "kr4_frozen_north", "kr4_winter", "kr4_winter_fx", "kr4_mercenary_troll_hut"},
	level_terrain_style = TERRAIN_STYLE_KR4_ICE,
	locked_hero = false,
	max_upgrade_level = 6,
	ice_blocks = {
		["17"] = {
			wave = 15,
			heroic_wave = 6,
			pi = 4,
			ni = 75
		},
		["18"] = {
			wave = 6,
			heroic_wave = 2,
			pi = 4,
			ni = 75
		},
		["19"] = {
			wave = 3,
			heroic_wave = 1,
			pi = 4,
			ni = 50
		},
		["20"] = {
			wave = 15,
			heroic_wave = 6,
			pi = 3,
			ni = 125
		},
		["21"] = {
			wave = 12,
			heroic_wave = 5,
			pi = 4,
			ni = 130
		},
		["22"] = {
			wave = 14,
			heroic_wave = 5,
			pi = 4,
			ni = 135
		},
		["23"] = {
			wave = 10,
			heroic_wave = 3,
			pi = 4,
			ni = 115
		},
		["24"] = {
			wave = 15,
			heroic_wave = 6,
			pi = 4,
			ni = 125
		},
		["25"] = {
			wave = 10,
			heroic_wave = 4,
			pi = 3,
			ni = 75
		},
		["26"] = {
			wave = 14,
			heroic_wave = 5,
			pi = 1,
			ni = 75
		},
		["27"] = {
			wave = 12,
			heroic_wave = 4,
			pi = 1,
			ni = 60
		},
		["28"] = {
			wave = 6,
			heroic_wave = 3,
			pi = 2,
			ni = 90,
			heroic_pi = 3
		}
	},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(961, 301)
	}},
	entities_list = {

		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_022",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(827, 458),
			["tower.default_rally_pos"] = v(831, 546),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(678, 456),
			["tower.default_rally_pos"] = v(633, 549),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(355, 532),
			["tower.default_rally_pos"] = v(319, 460),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(355, 532),
			["tower.default_rally_pos"] = v(319, 460),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(355, 532),
			["tower.default_rally_pos"] = v(319, 460),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(262, 375),
			["tower.default_rally_pos"] = v(265, 286),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(805, 364),
			["tower.default_rally_pos"] = v(768, 301),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(728, 616),
			["tower.default_rally_pos"] = v(719, 546),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(728, 616),
			["tower.default_rally_pos"] = v(719, 546),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(545, 629),
			["tower.default_rally_pos"] = v(449, 587),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(590, 212),
			["tower.default_rally_pos"] = v(505, 223),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(590, 212),
			["tower.default_rally_pos"] = v(505, 223),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(590, 212),
			["tower.default_rally_pos"] = v(505, 223),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(381, 207),
			["tower.default_rally_pos"] = v(392, 315),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(740, 145),
			["tower.default_rally_pos"] = v(645, 125),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(478, 373),
			["tower.default_rally_pos"] = v(520, 311),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(146, 207),
			["tower.default_rally_pos"] = v(140, 306),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(853, 202),
			["tower.default_rally_pos"] = v(866, 301),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(425, 482),
			["tower.default_rally_pos"] = v(524, 556),
			["ui.nav_mesh_id"] = "16",
			["tower.holder_id"] = "16"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(228, 205),
			["tower.default_rally_pos"] = v(213, 275),
			["ui.nav_mesh_id"] = "17",
			["tower.holder_id"] = "17"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(306, 205),
			["tower.default_rally_pos"] = v(317, 274),
			["ui.nav_mesh_id"] = "18",
			["tower.holder_id"] = "18"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(111, 354),
			["tower.default_rally_pos"] = v(159, 281),
			["ui.nav_mesh_id"] = "19",
			["tower.holder_id"] = "19"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(430, 111),
			["tower.default_rally_pos"] = v(522, 170),
			["ui.nav_mesh_id"] = "20",
			["tower.holder_id"] = "20"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(675, 200),
			["tower.default_rally_pos"] = v(670, 304),
			["ui.nav_mesh_id"] = "21",
			["tower.holder_id"] = "21"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(760, 200),
			["tower.default_rally_pos"] = v(765, 291),
			["ui.nav_mesh_id"] = "22",
			["tower.holder_id"] = "22"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(580, 363),
			["tower.default_rally_pos"] = v(580, 306),
			["ui.nav_mesh_id"] = "23",
			["tower.holder_id"] = "23"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(677, 357),
			["tower.default_rally_pos"] = v(672, 304),
			["ui.nav_mesh_id"] = "24",
			["tower.holder_id"] = "24"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(250, 525),
			["tower.default_rally_pos"] = v(242, 465),
			["ui.nav_mesh_id"] = "25",
			["tower.holder_id"] = "25"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(630, 602),
			["tower.default_rally_pos"] = v(613, 544),
			["ui.nav_mesh_id"] = "26",
			["tower.holder_id"] = "26"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(550, 460),
			["tower.default_rally_pos"] = v(546, 552),
			["ui.nav_mesh_id"] = "27",
			["tower.holder_id"] = "27"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(447, 432),
			["tower.default_rally_pos"] = v(359, 421),
			["ui.nav_mesh_id"] = "28",
			["tower.holder_id"] = "28"
		},
		{
			["editor.r"] = 1.5874614505088374,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(337, 717)
		},
		{
			["editor.r"] = -3.1249275298758525,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-114, 525)
		},
		{
			["editor.r"] = -3.1249275298758525,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-114, 470)
		},
		{
			["editor.r"] = -3.1249275298758525,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-114, 308)
		},
		{
			template = "decal_defense_flag",
			pos = v(580, 15),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(741, 15),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 603),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 472),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 361),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 229),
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
			pos = v(960, 550)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(960, 301)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(660, 33)
		},
		{
			template = "decal_kr4_022_the_thing",
			pos = v(241, 678),
			["render.sprites[1].z"] = Z_DECALS
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{25, nil, nil, 15},
		{nil, 7, 3, 6},
		{2, 26, 27, 24},
		{16, nil, 25, 28},
		{28, 25, 15, 17},
		{nil, 2, 24, 14},
		{nil, nil, 26, 3},
		{26, nil, 4, 27},
		{21, 23, 20, nil},
		{9, 12, 18, 20},
		{14, 22, 21, nil},
		{23, 28, 5, 10},
		{17, 19, nil, nil},
		{nil, 6, 22, nil},
		{5, 1, 19, 13},
		{27, 8, 4, 28},
		{18, 5, 13, nil},
		{10, 5, 17, nil},
		{15, 1, nil, 13},
		{9, 10, 18, nil},
		{22, 24, 9, nil},
		{14, 6, 21, 11},
		{24, 27, 12, 9},
		{6, 3, 23, 21},
		{4, nil, 1, 5},
		{7, nil, 8, 3},
		{3, 26, 28, 23},
		{27, 16, 5, 12}
	}
}
