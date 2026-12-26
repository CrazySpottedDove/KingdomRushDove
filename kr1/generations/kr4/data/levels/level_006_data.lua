return {
	level_terrain_style = TERRAIN_STYLE_KR4_CAVE,
	required_templates = {"kr1.generations.kr4.templates.level_006_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(419, 45)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_006",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(618, 441),
			["tower.default_rally_pos"] = v(621, 529),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(915, 242),
			["tower.default_rally_pos"] = v(836, 299),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(600, 597),
			["tower.default_rally_pos"] = v(508, 606),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(168, 359),
			["tower.default_rally_pos"] = v(164, 447),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(474, 452),
			["tower.default_rally_pos"] = v(493, 538),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(747, 308),
			["tower.default_rally_pos"] = v(845, 347),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(340, 432),
			["tower.default_rally_pos"] = v(281, 378),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(398, 600),
			["tower.default_rally_pos"] = v(408, 538),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(165, 508),
			["tower.default_rally_pos"] = v(269, 487),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(460, 344),
			["tower.default_rally_pos"] = v(367, 313),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(617, 267),
			["tower.default_rally_pos"] = v(665, 203),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(319, 232),
			["tower.default_rally_pos"] = v(402, 260),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(517, 147),
			["tower.default_rally_pos"] = v(404, 145),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(510, 247),
			["tower.default_rally_pos"] = v(408, 195),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(835, 182),
			["tower.default_rally_pos"] = v(781, 251),
			["ui.nav_mesh_id"] = "15",
			["tower.holder_id"] = "15"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(262, 287),
			["tower.default_rally_pos"] = v(306, 355),
			["ui.nav_mesh_id"] = "16",
			["tower.holder_id"] = "16"
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-86, 449)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(501, 720)
		},
		{
			["editor.r"] = 1.5792707001978672,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(544, 720)
		},
		{
			["editor.r"] = 0.0,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(941, 375)
		},
		{
			["editor.r"] = 0.0,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(941, 375)
		},
		{
			["editor.r"] = 0.0,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(941, 375)
		},
		{
			template = "decal_defense_flag",
			pos = v(344, 45),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(490, 45),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(539, 45),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(686, 45),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(419, 45)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(612, 45)
		},
		{
			template = "decal_kr4_006_machine",
			pos = v(862, 521)
		},
		{
			template = "decal_kr4_006_hand",
			pos = v(83, 249)
		},
		{
			template = "decal_kr4_006_gollum",
			pos = v(909, 168)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(60, 255)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(62, 239)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(105, 243)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(92, 119)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(118, 110)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(130, 126)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(107, 132)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(835, 100)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(942, 77)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(974, 124)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(784, 50)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(884, 133)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(964, 439)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(995, 415)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(1000, 317)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(811, 752)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(852, 750)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(960, 727)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(1000, 705)
		},
		{
			template = "decal_static",
			pos = v(862, 550),
			["render.sprites[1].anchor.y"] = 0.209,
			["render.sprites[1].name"] = "stage_kr4_006_machine_spawner_shadow"
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(1158, 662)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(1096, 510)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(1160, 477)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(1118, 440)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(1050, 60)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(1150, 45)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(-119, 150)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(-73, 157)
		},
		{
			template = "decal_kr4_006_bubble",
			pos = v(-91, 165)
		},
		{
			template = "decal_static",
			pos = v(-71, 578),
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].name"] = "stage_kr4_006_Stage_5_machine_left_wide_cover"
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
		{2, 3, 5, 11},
		{nil, 3, 15, nil},
		{nil, nil, 8, 1},
		{16, 9, nil, nil},
		{1, 8, 7, 10},
		{2, 1, 11, 15},
		{5, 8, 4, 16},
		{3, nil, 9, 5},
		{7, nil, nil, 4},
		{11, 5, 7, 14},
		{6, 1, 14, 13},
		{10, 7, 16, nil},
		{6, 14, 12, nil},
		{11, 10, 12, 13},
		{2, 6, 11, nil},
		{12, 7, 4, nil}
	},
	invalid_path_ranges = {{
		path_id = 6,
		from = 1,
		to = 11
	}},
	unlock_towers = {"tower_shadow_archer", "tower_orc_warriors", "tower_infernal_mage", "tower_rocket_riders"},
	required_sounds = {"sounds_stage_kr4_006", "enemies_terrain_6"},
	required_textures = {"go_stage_kr4_006", "go_stage_kr4_006_decor", "kr4_dwarven_empire"}
}
