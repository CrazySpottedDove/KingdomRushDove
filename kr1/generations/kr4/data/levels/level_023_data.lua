return {
	required_sounds = {"sounds_stage_kr4_023"},
	required_templates = {"kr1.generations.kr4.templates.frozen_north_templates", "kr1.generations.kr4.templates.winter_templates", "kr1.generations.kr4.templates.level_023_templates"},
	required_textures = {"go_stage_kr4_023", "go_stage_kr4_023_decor", "kr4_frozen_north", "kr4_winter", "kr4_winter_fx", "kr4_winter_boss", "kr4_mercenary_troll_hut"},
	level_terrain_style = TERRAIN_STYLE_KR4_ICE,
	locked_hero = false,
	max_upgrade_level = 6,
	ice_blocks = {
		["17"] = {
			wave = 6,
			heroic_wave = 2,
			pi = 5,
			ni = 55
		},
		["18"] = {
			wave = 3,
			heroic_wave = 2,
			pi = 5,
			ni = 45
		},
		["19"] = {
			wave = 10,
			heroic_wave = 3,
			pi = 5,
			ni = 85
		},
		["20"] = {
			wave = 15,
			heroic_wave = 4,
			pi = 5,
			ni = 105
		},
		["21"] = {
			wave = 14,
			heroic_wave = 5,
			pi = 5,
			ni = 125
		},
		["22"] = {
			wave = 6,
			heroic_wave = 3,
			pi = 3,
			ni = 90
		},
		["23"] = {
			wave = 14,
			heroic_wave = 5,
			pi = 3,
			ni = 100
		},
		["24"] = {
			wave = 15,
			heroic_wave = 6,
			pi = 3,
			ni = 110
		},
		["25"] = {
			wave = 14,
			heroic_wave = 4,
			pi = 2,
			ni = 50
		},
		["26"] = {
			wave = 15,
			heroic_wave = 6,
			pi = 5,
			ni = 85
		},
		["27"] = {
			wave = 10,
			heroic_wave = 6,
			pi = 2,
			ni = 60
		}
	},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(961, 275)
	}},
	entities_list = {

		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_023",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(616, 522),
			["tower.default_rally_pos"] = v(548, 460),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(694, 377),
			["tower.default_rally_pos"] = v(641, 468),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(321, 449),
			["tower.default_rally_pos"] = v(351, 405),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(321, 449),
			["tower.default_rally_pos"] = v(351, 405),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(321, 449),
			["tower.default_rally_pos"] = v(351, 405),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(160, 331),
			["tower.default_rally_pos"] = v(245, 405),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(866, 344),
			["tower.default_rally_pos"] = v(827, 292),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(490, 307),
			["tower.default_rally_pos"] = v(478, 432),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(431, 465),
			["tower.default_rally_pos"] = v(437, 565),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(620, 160),
			["tower.default_rally_pos"] = v(530, 124),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(620, 160),
			["tower.default_rally_pos"] = v(530, 124),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(620, 160),
			["tower.default_rally_pos"] = v(530, 124),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(460, 204),
			["tower.default_rally_pos"] = v(401, 160),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(697, 114),
			["tower.default_rally_pos"] = v(607, 94),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(764, 181),
			["tower.default_rally_pos"] = v(751, 297),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(764, 181),
			["tower.default_rally_pos"] = v(751, 297),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(764, 181),
			["tower.default_rally_pos"] = v(751, 297),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(210, 198),
			["tower.default_rally_pos"] = v(298, 255),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(400, 302),
			["tower.default_rally_pos"] = v(293, 334),
			["ui.nav_mesh_id"] = "15",
			["tower.holder_id"] = "15"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(583, 238),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "16",
			["tower.holder_id"] = "16"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(228, 477),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "17",
			["tower.holder_id"] = "17"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(91, 332),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "18",
			["tower.holder_id"] = "18"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(184, 273),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "19",
			["tower.holder_id"] = "19"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(241, 130),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "20",
			["tower.holder_id"] = "20"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(537, 179),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "21",
			["tower.holder_id"] = "21"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(540, 261),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "22",
			["tower.holder_id"] = "22"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(670, 197),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "23",
			["tower.holder_id"] = "23"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(777, 337),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "24",
			["tower.holder_id"] = "24"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(909, 460),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "25",
			["tower.holder_id"] = "25"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(413, 247),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "26",
			["tower.holder_id"] = "26"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(810, 395),
			["tower.default_rally_pos"] = v(607, 326),
			["ui.nav_mesh_id"] = "27",
			["tower.holder_id"] = "27"
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(869, 717)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(825, 717)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(286, 717)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(242, 717)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-115, 450)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(869, 717)
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 335),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 204),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(731, 17),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(545, 17),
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
			pos = v(960, 275)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(635, 43)
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{27, nil, 8, 3},
		{25, nil, 27, 6},
		{24, 1, 22, 16},
		{8, nil, 17, 15},
		{4, 17, 18, 19},
		{nil, 2, 27, 14},
		{22, 8, 15, 10},
		{1, nil, 4, 15},
		{23, 16, 21, nil},
		{21, 7, 26, nil},
		{14, 23, 9, nil},
		{14, 24, 23, nil},
		{26, 19, nil, 20},
		{nil, 6, 12, nil},
		{7, 8, 13, 26},
		{23, 3, 22, 21},
		{4, nil, nil, 5},
		{5, 17, nil, 13},
		{15, 5, 18, 13},
		{26, 13, nil, nil},
		{9, 16, 10, nil},
		{16, 8, 7, 21},
		{12, 24, 9, 11},
		{6, 27, 3, 12},
		{nil, nil, 2, 6},
		{10, 15, 20, nil},
		{6, nil, 3, 24}
	}
}
