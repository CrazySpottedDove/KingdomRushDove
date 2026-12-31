return {
	required_sounds = {"sounds_stage_kr4_040"},
	required_templates = {"kr1.generations.kr4.templates.pirates_templates", "kr1.generations.kr4.templates.level_040_templates"},
	required_textures = {"go_stage_kr4_040", "go_stage_kr4_040_decor", "kr4_pirates_props", "kr4_sharks", "kr4_pirates_deep_king"},
	level_terrain_style = TERRAIN_STYLE_KR4_PIRATES,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(510, 200)
	}},
	entities_list = {
		{
			template = "pirates_stage_controller",
			level = 40
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_040",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(456, 291),
			["tower.default_rally_pos"] = v(435, 251),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(362, 304),
			["tower.default_rally_pos"] = v(282, 330),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(702, 351),
			["tower.default_rally_pos"] = v(736, 309),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(542, 310),
			["tower.default_rally_pos"] = v(628, 325),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(688, 498),
			["tower.default_rally_pos"] = v(698, 444),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(541, 570),
			["tower.default_rally_pos"] = v(628, 566),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(236, 376),
			["tower.default_rally_pos"] = v(184, 338),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(169, 486),
			["tower.default_rally_pos"] = v(186, 438),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(853, 412),
			["tower.default_rally_pos"] = v(777, 394),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(779, 542),
			["tower.default_rally_pos"] = v(774, 615),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(676, 214),
			["tower.default_rally_pos"] = v(603, 262),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(425, 174),
			["tower.default_rally_pos"] = v(514, 178),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(850, 270),
			["tower.default_rally_pos"] = v(842, 358),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = 0.30587887140485215,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(192, 441)
		},
		{
			["editor.r"] = 0.6086893073274117,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(283, 345)
		},
		{
			["editor.r"] = 2.191045812777718,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(615, 306)
		},
		{
			["editor.r"] = 2.1356012362381995,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(661, 326)
		},
		{
			["editor.r"] = 3.047851112045545,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(706, 443)
		},
		{
			["editor.r"] = -2.3620423767462335,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(631, 565)
		},
		{
			template = "decal_defense_flag",
			pos = v(581, 54),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(460, 55),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(1003, 572),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(1003, 476),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(1003, 401),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(1003, 305),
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
			pos = v(522, 73)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(988, 362)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(988, 526)
		},
		{
			template = "decal",
			pos = v(-67, -20),
			["render.sprites[1].name"] = "kr4_p_stage39_silueta_pc",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(1108, -20),
			["render.sprites[1].name"] = "kr4_p_stage39_silueta_pc",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(304, 411),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.27,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage39_bone",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(430.59, 399.15),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage39_skull",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(330, 694),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_stage37_prop_animado_watership_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(329, 693),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage37_prop_animado_ship_",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(997, 127),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_stage37_prop_animado_watership_run",
			["render.sprites[1].animated"] = true,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(999, 125),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage37_prop_animado_ship_",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "stage37_plank1",
			pos = v(780, 139)
		},
		{
			template = "stage37_plank1",
			pos = v(233, 67)
		},
		{
			template = "stage37_plank1",
			pos = v(94, 83)
		},
		{
			template = "stage37_plank1",
			pos = v(733, 159)
		},
		{
			template = "stage37_plank1",
			pos = v(343, 641)
		},
		{
			template = "stage37_plank1",
			pos = v(316, 707)
		},
		{
			template = "stage37_plank2",
			pos = v(370, 663)
		},
		{
			template = "stage37_plank2",
			pos = v(283, 692)
		},
		{
			template = "stage37_plank2",
			pos = v(161, 652)
		},
		{
			template = "stage37_plank2",
			pos = v(795, 165)
		},
		{
			template = "stage37_plank2",
			pos = v(284, 83)
		},
		{
			template = "stage37_plank2",
			pos = v(373, 701)
		},
		{
			template = "stage37_plank2",
			pos = v(295, 657)
		},
		{
			template = "stage37_plank2",
			pos = v(104, 638)
		},
		{
			template = "decal",
			pos = v(284, 723),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage37_prop_animado_flagbase_",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(284, 722),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage37_prop_animado_flag_run",
			["render.sprites[1].animated"] = true,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(211, 98),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage37_prop_animado_flagbase_",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(211, 97),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage37_prop_animado_flag_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(291, 722),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_stage37_prop_animado_water_flag_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(211, 96),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_stage37_prop_animado_water_flag_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(300, 610),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(320, 770),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(220, 738),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(-1, 245),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(970, 125),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(42, 160),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(270, 665),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(8, 627),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(50, 110),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(325, 723),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(343, 386),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(410, 365),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(504, 378),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(578, 405),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(325, 723),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(567, 521),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(436, 442),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(285, 467),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(354, 581),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(387, 473),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(549, 476),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "touch_shark_achievement",
			pos = v(337, 597),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "dlc_pirates_treasure_achievement",
			pos = v(304, 208)
		}
	},
	nav_mesh = {
		{4, 6, 2, 12},
		{1, 6, 7, 12},
		{9, 5, 4, 11},
		{11, 5, 1, 12},
		{10, nil, 6, 3},
		{5, nil, 7, 4},
		{2, 8, nil, 12},
		{2, nil, nil, 7},
		{nil, 10, 3, 13},
		{nil, nil, 5, 9},
		{13, 3, 4, nil},
		{11, 1, nil, nil},
		{nil, 9, 3, nil}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}}
}
