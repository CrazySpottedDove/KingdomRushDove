return {
	river_objects = {
		{
			name = "kr4_p_Stage38_river_layer02_0001",
			pos = v(374, 330),
			reveal = true,
			delay = 1,
			duration = 1.5
		},
		{
			name = "kr4_p_Stage38_river_layer02_0002",
			pos = v(742, 400),
			reveal = true,
			delay = 1,
			duration = 1.5
		},
		{
			name = "kr4_p_Stage38_river_layer02_0003",
			pos = v(168, 252),
			reveal = true,
			delay = 1,
			duration = 1.5
		},
		{
			name = "kr4_p_Stage38_river_layer02_0001",
			pos = v(608, 372),
			reveal = true,
			delay = 1,
			duration = 1.5
		},
		{
			name = "kr4_p_Stage38_river_layer02_0002",
			pos = v(290, 290),
			reveal = true,
			delay = 1,
			duration = 1.5
		},
		{
			name = "kr4_p_Stage38_river_layer02_0003",
			pos = v(500, 350),
			reveal = true,
			delay = 1,
			duration = 1.5
		},
		{
			name = "kr4_p_stage38_river",
			pos = v(512, 384),
			delay = 0.3,
			duration = 1.5
		},
		{
			name = "kr4_p_stage38_water_details_run",
			pos = v(68, 241),
			animated = true,
			delay = 0.1,
			duration = 0.6
		},
		{
			name = "kr4_p_stage38_water_details_run",
			pos = v(168, 244),
			animated = true,
			delay = 0.1,
			duration = 0.6
		},
		{
			name = "kr4_p_stage38_water_details_run",
			pos = v(358, 328),
			animated = true,
			delay = 0.1,
			duration = 0.6
		},
		{
			name = "kr4_p_stage38_water_details_run",
			pos = v(448, 333),
			animated = true,
			delay = 0.1,
			duration = 0.6
		},
		{
			name = "kr4_p_stage38_water_details_run",
			pos = v(211, 259),
			animated = true,
			delay = 0.1,
			duration = 0.6
		},
		{
			name = "kr4_p_stage38_water_details_run",
			pos = v(305, 314),
			animated = true,
			delay = 0.1,
			duration = 0.6
		},
		{
			name = "kr4_p_stage38_water_details_run",
			pos = v(730, 381),
			animated = true,
			delay = 0.1,
			duration = 0.6
		},
		{
			name = "kr4_p_stage38_water_details_run",
			pos = v(-40, 233),
			animated = true,
			delay = 0.1,
			duration = 0.6
		},
		{
			name = "kr4_p_stage38_waterfall_run",
			pos = v(797, 454),
			animated = true,
			z = Z_OBJECTS,
			delay = 0,
			duration = 0.6
		},
		{
			name = "kr4_p_stage_38_palmers",
			pos = v(508, 398),
			explode = true,
			z = Z_OBJECTS,
			delay = 0.6
		},
		{
			name = "kr4_p_stage_38_palmers",
			pos = v(478, 420),
			flip = true,
			explode = true,
			z = Z_OBJECTS,
			delay = 0.6
		},
		{
			name = "kr4_p_stage_38_palmers",
			pos = v(542, 420),
			flip = true,
			explode = true,
			z = Z_OBJECTS,
			delay = 0.6
		},
		{
			name = "kr4_p_stage_38_palmers",
			pos = v(283, 188),
			flip = true,
			explode = true,
			z = Z_OBJECTS,
			delay = 0.3
		},
		{
			name = "kr4_p_stage_38_palmers",
			pos = v(310, 218),
			flip = true,
			explode = true,
			z = Z_OBJECTS,
			delay = 0.3
		}
	},
	required_sounds = {"sounds_stage_kr4_039"},
	required_templates = {"kr1.generations.kr4.templates.pirates_templates", "kr1.generations.kr4.templates.level_039_templates"},
	required_textures = {"go_stage_kr4_039", "go_stage_kr4_039_decor", "kr4_pirates_props", "kr4_monkeys", "kr4_pirates_explosion", "kr4_pirates", "kr4_pirates_macaque"},
	level_terrain_style = TERRAIN_STYLE_KR4_PIRATES,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	entities_list = {
		{
			template = "pirates_stage_controller",
			level = 39
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_039",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(173, 317),
			["tower.default_rally_pos"] = v(200, 400),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(556, 541),
			["tower.default_rally_pos"] = v(532, 491),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(647, 436),
			["tower.default_rally_pos"] = v(618, 486),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(382, 397),
			["tower.default_rally_pos"] = v(323, 453),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(531, 285),
			["tower.default_rally_pos"] = v(555, 224),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(444, 269),
			["tower.default_rally_pos"] = v(450, 207),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(507, 420),
			["tower.default_rally_pos"] = v(509, 344),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(290, 204),
			["tower.default_rally_pos"] = v(243, 261),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(395, 525),
			["tower.default_rally_pos"] = v(400, 465),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(212, 461),
			["tower.default_rally_pos"] = v(221, 527),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(809, 329),
			["tower.default_rally_pos"] = v(845, 274),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(727, 315),
			["tower.default_rally_pos"] = v(727, 248),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(660, 173),
			["tower.default_rally_pos"] = v(654, 244),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(841, 203),
			["tower.default_rally_pos"] = v(840, 256),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			["editor.r"] = 0.5160340910978656,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(658, 519)
		},
		{
			["editor.r"] = 0.5160340910978656,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(681, 481)
		},
		{
			["editor.r"] = 0.779481072691421,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(923, 342)
		},
		{
			["editor.r"] = 0.511937176307204,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(773, 423)
		},
		{
			template = "decal_defense_flag",
			pos = v(338, 60),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(456, 60),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(62, 575),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(62, 478),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(62, 430),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(62, 333),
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
			pos = v(62, 537)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(62, 385)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(399, 50)
		},
		{
			template = "decal",
			pos = v(-170, 0),
			["render.sprites[1].anchor.x"] = 0,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage38_mask_1",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(832, 417),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.3,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = 35,
			["render.sprites[1].name"] = "kr4_p_stage38_mask_2",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(830, 495),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].sort_y_offset"] = 35,
			["render.sprites[1].name"] = "kr4_p_stage38_mask_3",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(12, 306),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(51, 160),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(103, 177),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(14, 123),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(71, 133),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(345, 252),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(367, 216),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(492, 123),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(588, 289),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(657, 317),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(764, 182),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(916, 213),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(958, 179),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(1004, 158),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(990, 197),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(1023, 221),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(970, 230),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(976, 265),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(1008, 249),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(1008, 249),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.28,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_38_palmers",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].flip_x"] = true
		},
		{
			template = "decal",
			pos = v(849, 399),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_Stage38_canon_base01",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(851, 592),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_Stage38_canon_base02",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(152, 668),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(334, 661),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(423, 697),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(866, 111),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(625, 70),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(546, 772),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(238, 665),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(281, 763),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(80, 640),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(762, 7),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_p_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "monkey_three_heads",
			pos = v(951, 137),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "dlc_pirates_treasure_achievement",
			pos = v(116, 461)
		}
	},
	river_walkable = {
		{14, 25, 18},
		{14, 27, 19},
		{14, 29, 20},
		{36, 39, 20},
		{14, 30, 21},
		{36, 45, 21},
		{17, 48, 22},
		{18, 48, 23},
		{52, 57, 23},
		{18, 47, 24},
		{52, 58, 24},
		{18, 47, 25},
		{52, 58, 25},
		{30, 47, 26},
		{51, 58, 26},
		{33, 47, 27},
		{51, 57, 27},
		{33, 47, 28},
		{50, 55, 28},
		{35, 46, 29},
		{50, 54, 29},
		{39, 46, 30},
		{50, 54, 30},
		{52, 53, 31}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}}
}
