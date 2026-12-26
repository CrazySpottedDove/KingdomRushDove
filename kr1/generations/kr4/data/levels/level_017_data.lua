local castle = {
	custom_spawn_pos = {{
		pos = v(943, 519)
	}, {
		pos = v(983, 519)
	}},
	entities_list = {
		{
			template = "decal_background",
			pos = v(512, 384),
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_017_left"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(672, 619),
			["tower.default_rally_pos"] = v(570, 642),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1",
			exterior_holder = "16"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(722, 194),
			["tower.default_rally_pos"] = v(803, 250),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2",
			exterior_holder = "26"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(414, 520),
			["tower.default_rally_pos"] = v(315, 511),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3",
			exterior_holder = "22"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(675, 456),
			["tower.default_rally_pos"] = v(676, 542),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4",
			exterior_holder = "25"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(630, 143),
			["tower.default_rally_pos"] = v(535, 205),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5",
			exterior_holder = "19"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(535, 411),
			["tower.default_rally_pos"] = v(519, 345),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6",
			exterior_holder = "20"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(470, 257),
			["tower.default_rally_pos"] = v(570, 250),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7",
			exterior_holder = "23"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(795, 592),
			["tower.default_rally_pos"] = v(779, 522),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8",
			exterior_holder = "28"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(421, 412),
			["tower.default_rally_pos"] = v(438, 345),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9",
			exterior_holder = "21"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(471, 608),
			["tower.default_rally_pos"] = v(356, 608),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10",
			exterior_holder = "18"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(675, 257),
			["tower.default_rally_pos"] = v(682, 340),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11",
			exterior_holder = "27"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(375, 257),
			["tower.default_rally_pos"] = v(365, 350),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12",
			exterior_holder = "17"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(280, 257),
			["tower.default_rally_pos"] = v(254, 342),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13",
			exterior_holder = "15"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(185, 257),
			["tower.default_rally_pos"] = v(166, 342),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14",
			exterior_holder = "24"
		},
		{
			template = "editor_wave_flag",
			pos = v(151, 381),
			["editor.path_id"] = 1,
			["editor.r"] = -3.0299893589,
			["editor.len"] = 116.7261752993
		},
		{
			template = "editor_wave_flag",
			pos = v(151, 325),
			["editor.path_id"] = 2,
			["editor.r"] = 2.814347649,
			["editor.len"] = 115.1086443322
		},
		{
			template = "editor_wave_flag",
			pos = v(400, 107),
			["editor.path_id"] = 3,
			["editor.r"] = -1.5707963268,
			["editor.len"] = 120
		},
		{
			template = "editor_wave_flag",
			pos = v(569, 715),
			["editor.path_id"] = 4,
			["editor.r"] = 1.5707963268,
			["editor.len"] = 120
		},
		{
			template = "editor_wave_flag",
			pos = v(391, 714),
			["editor.path_id"] = 5,
			["editor.r"] = 1.5791294672,
			["editor.len"] = 120.0041665943
		},
		{
			template = "editor_wave_flag",
			pos = v(339, 714),
			["editor.path_id"] = 6,
			["editor.r"] = 1.5791294672,
			["editor.len"] = 120.0041665943
		},
		{
			template = "decal_defend_point",
			pos = v(883, 541),
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1
		},
		{
			template = "decal_defend_point",
			pos = v(883, 238),
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1
		},
		{
			template = "decal_defense_flag",
			pos = v(883, 604),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(883, 470),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(883, 298),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(883, 164),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_loop",
			pos = v(208, 716),
			["render.sprites[1].name"] = "stage_kr4_017_Stage16_water_run"
		},
		{
			template = "decal_loop",
			pos = v(92, 33),
			["render.sprites[1].name"] = "stage_kr4_017_Stage16_water_run"
		},
		{
			template = "decal_static",
			pos = v(-7.5, 297.5),
			["render.sprites[1].name"] = "stage_kr4_017_Stage16_door_over",
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].anchor.y"] = 0
		},
		{
			template = "decal_static",
			pos = v(50, 307),
			["render.sprites[1].name"] = "stage_kr4_017_Stage_16_castle_door_shadow",
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].anchor.x"] = 0.354,
			["render.sprites[1].anchor.y"] = -0.43
		},
		{
			template = "decal_static",
			pos = v(-66, 330),
			["render.sprites[1].name"] = "stage_kr4_017_Stage_16_mask_1",
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].anchor.y"] = 0.13
		}
	},
	nav_mesh = {
		{8, nil, 10, 4},
		{nil, 11, 5, nil},
		{6, 10, nil, 9},
		{nil, 1, 6, 11},
		{2, 11, 7, nil},
		{4, 10, 9, 7},
		{5, 9, 12, nil},
		{nil, nil, 1, 4},
		{6, 3, 14, 12},
		{1, nil, nil, 3},
		{nil, 4, 7, 2},
		{7, 9, 13, nil},
		{12, 9, 14, nil},
		{13, 3, nil, nil}
	}
}

return {
	level_terrain_style = TERRAIN_STYLE_KR4_LINIREA,
	required_templates = {"kr1.generations.kr4.templates.level_017_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(680, 532)
	}, {
		pos = v(720, 532)
	}},
	entities_list = {
		{
			template = "decal_background",
			pos = v(512, 384),
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_017",
			exterior = true
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(170, 480),
			["tower.default_rally_pos"] = v(158, 564),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "15"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(647, 599),
			["tower.default_rally_pos"] = v(659, 530),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "16"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(225, 345),
			["tower.default_rally_pos"] = v(262, 291),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "17"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(462, 609),
			["tower.default_rally_pos"] = v(461, 544),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "18"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(555, 285),
			["tower.default_rally_pos"] = v(584, 229),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "19"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(460, 355),
			["tower.default_rally_pos"] = v(450, 281),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "20"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(353, 455),
			["tower.default_rally_pos"] = v(357, 546),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "21"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(274, 608),
			["tower.default_rally_pos"] = v(252, 558),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "22"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(382, 217),
			["tower.default_rally_pos"] = v(362, 313),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "23"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(151, 204),
			["tower.default_rally_pos"] = v(152, 292),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "24"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(563, 461),
			["tower.default_rally_pos"] = v(556, 544),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "25"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(759, 189),
			["tower.default_rally_pos"] = v(775, 281),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "26"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(625, 344),
			["tower.default_rally_pos"] = v(703, 390),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "27"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(735, 632),
			["tower.default_rally_pos"] = v(788, 550),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "28"
		},
		{
			template = "editor_wave_flag",
			pos = v(57, 547),
			["editor.path_id"] = 1,
			["editor.r"] = 3.1415926536,
			["editor.len"] = 242
		},
		{
			template = "editor_wave_flag",
			pos = v(57, 240),
			["editor.path_id"] = 2,
			["editor.r"] = 3.1415926536,
			["editor.len"] = 242
		},
		{
			template = "editor_wave_flag",
			pos = v(428, 107),
			["editor.path_id"] = 3,
			["editor.r"] = -1.5791294672,
			["editor.len"] = 120.0041665943
		},
		{
			template = "editor_wave_flag",
			pos = v(557, 715),
			["editor.path_id"] = 4,
			["editor.r"] = 1.5791294672,
			["editor.len"] = 120.0041665943
		},
		{
			template = "decal_defend_point",
			pos = v(842, 567),
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			exterior = true
		},
		{
			template = "decal_defense_flag",
			pos = v(842, 630),
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			exterior = true
		},
		{
			template = "decal_defense_flag",
			pos = v(842, 508),
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			exterior = true
		},
		{
			template = "decal_defense_flag",
			pos = v(842, 347),
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			exterior = true
		},
		{
			template = "decal_defense_flag",
			pos = v(842, 213),
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			exterior = true
		},
		{
			template = "decal_defend_point",
			pos = v(842, 280),
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			exterior = true
		},
		{
			template = "decal_static",
			pos = v(1158, 209),
			["render.sprites[1].name"] = "stage_kr4_017_Stage_16_mask_0",
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].anchor.y"] = 0.078,
			exterior = true
		}
	},
	nav_mesh = {
		{7, 8, nil, 3},
		{14, nil, 4, 11},
		{7, 1, nil, 10},
		{2, nil, 8, 11},
		{13, 11, 6, nil},
		{5, 11, 7, 9},
		{6, 8, 3, 9},
		{4, nil, nil, 1},
		{5, 6, 3, nil},
		{9, 3, nil, nil},
		{14, 2, 7, 13},
		{nil, 13, 5, nil},
		{nil, 11, 5, 12},
		{nil, nil, 2, 13}
	},
	castle = castle,
	level_mode_overrides = {
		[2] = castle,
		[3] = castle
	},
	invalid_path_ranges = {},
	unlock_towers = {"tower_shadow_archer", "tower_orc_warriors", "tower_infernal_mage", "tower_rocket_riders"},
	required_sounds = {"sounds_stage_kr4_017"},
	required_textures = {"go_stage_kr4_017", "go_stage_kr4_017_decor", "kr4_linirea", "kr4_linirea_castle"},
	required_exoskeletons = {"imperial_guard"}
}
