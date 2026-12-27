return {
	level_terrain_style = TERRAIN_STYLE_KR4_LINIREA,
	required_templates = {"kr1.generations.kr4.templates.level_013_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(977, 603)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_013",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(858, 187),
			["tower.default_rally_pos"] = v(744, 132),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(672, 182),
			["tower.default_rally_pos"] = v(672, 122),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(632, 334),
			["tower.default_rally_pos"] = v(637, 269),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(512, 334),
			["tower.default_rally_pos"] = v(518, 268),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(776, 408),
			["tower.default_rally_pos"] = v(679, 444),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(745, 308),
			["tower.default_rally_pos"] = v(709, 259),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(455, 144),
			["tower.default_rally_pos"] = v(420, 241),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(281, 196),
			["tower.default_rally_pos"] = v(370, 168),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(331, 562),
			["tower.default_rally_pos"] = v(295, 500),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(225, 431),
			["tower.default_rally_pos"] = v(170, 500),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(682, 551),
			["tower.default_rally_pos"] = v(758, 524),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(555, 185),
			["tower.default_rally_pos"] = v(550, 265),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(430, 487),
			["tower.default_rally_pos"] = v(380, 422),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(835, 259),
			["tower.default_rally_pos"] = v(765, 220),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-82, 502)
		},
		{
			["editor.r"] = -1.5791294672350324,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(407, 60)
		},
		{
			["editor.r"] = -1.5791294672350324,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(631, 60)
		},
		{
			["editor.r"] = 1.5707963267948966,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(523, 542)
		},
		{
			["editor.r"] = 2.728,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(178, 268)
		},
		{
			template = "decal_defense_flag",
			pos = v(977, 657),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(977, 540),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(977, 603)
		},
		{
			template = "decal_static",
			pos = v(456, 568),
			["render.sprites[1].anchor.y"] = 0.187,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_013_Stage12_house_mask"
		},
		{
			template = "decal_static",
			pos = v(571, 562),
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].anchor.y"] = 0.187,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_013_Stage12_house_mask"
		},
		{
			template = "decal_static",
			pos = v(292, 312),
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].anchor.y"] = 0.187,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_013_Stage12_house_mask"
		},
		{
			template = "decal_static",
			pos = v(136, 286),
			["render.sprites[1].anchor.y"] = 0.11,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_013_Stage12_barn_mask"
		},
		{
			template = "decal_kr4_013_chicken",
			pos = v(136, 286)
		},
		{
			template = "decal_kr4_013_windmill",
			pos = v(288, 695)
		},
		{
			template = "decal_kr4_013_windmill",
			pos = v(228, 718)
		},
		{
			template = "decal_kr4_013_windmill",
			pos = v(1112, 468)
		},
		{
			template = "decal_kr4_013_bridge_waves",
			pos = v(843, 516)
		},
		{
			template = "decal_kr4_013_bridge_waves",
			pos = v(888, 531)
		},
		{
			template = "decal_loop",
			pos = v(589, 727),
			["render.sprites[1].name"] = "stage_kr4_013_water_shine_run"
		},
		{
			template = "decal_loop",
			pos = v(652, 674),
			["render.sprites[1].name"] = "stage_kr4_013_water_shine_run"
		},
		{
			template = "decal_loop",
			pos = v(742, 637),
			["render.sprites[1].name"] = "stage_kr4_013_water_shine_run"
		},
		{
			template = "decal_loop",
			pos = v(890, 469),
			["render.sprites[1].name"] = "stage_kr4_013_water_shine_run"
		},
		{
			template = "decal_loop",
			pos = v(916, 417),
			["render.sprites[1].name"] = "stage_kr4_013_water_shine_run"
		},
		{
			template = "decal_loop",
			pos = v(935, 367),
			["render.sprites[1].name"] = "stage_kr4_013_water_shine_run"
		},
		{
			template = "decal_loop",
			pos = v(975, 337),
			["render.sprites[1].name"] = "stage_kr4_013_water_shine_run"
		},
		{
			template = "decal_loop",
			pos = v(1103, 335),
			["render.sprites[1].name"] = "stage_kr4_013_water_shine_run"
		},
		{
			template = "decal_loop",
			pos = v(1181, 344),
			["render.sprites[1].name"] = "stage_kr4_013_water_shine_run"
		},
		{
			template = "decal_loop",
			pos = v(1024, 332),
			["render.sprites[1].name"] = "stage_kr4_013_water_shine_run"
		},
		{
			template = "decal_loop",
			["render.sprites[1].name"] = "stage_kr4_013_bigwaves_run",
			pos = v(640, 693)
		},
		{
			template = "decal_loop",
			["render.sprites[1].name"] = "stage_kr4_013_bigwaves_run",
			pos = v(761, 620)
		},
		{
			template = "decal_loop",
			["render.sprites[1].name"] = "stage_kr4_013_bigwaves_run",
			pos = v(919, 414)
		},
		{
			template = "decal_loop",
			["render.sprites[1].name"] = "stage_kr4_013_bigwaves_run",
			pos = v(1060, 337)
		},
		{
			template = "decal_kr4_013_lito",
			pos = v(778, 704)
		},
		{
			template = "decal_kr4_013_sheep_big",
			counts_for_joe = true,
			pos = v(264, 611)
		},
		{
			template = "decal_kr4_013_sheep_big",
			counts_for_joe = true,
			pos = v(192, 611)
		},
		{
			template = "decal_kr4_013_sheep_big",
			counts_for_joe = true,
			pos = v(129, 657)
		},
		{
			template = "decal_kr4_013_sheep_big",
			pos = v(192, 187)
		},
		{
			template = "decal_kr4_013_sheep_small",
			counts_for_joe = true,
			pos = v(85, 644)
		},
		{
			template = "decal_kr4_013_sheep_small",
			counts_for_joe = true,
			pos = v(183, 591)
		},
		{
			template = "decal_kr4_013_sheep_small",
			pos = v(174, 169)
		},
		{
			template = "decal_kr4_013_joe",
			pos = v(226, 628)
		},
		{
			template = "decal_kr4_013_pumpkin_small",
			pos = v(80, 230)
		},
		{
			template = "decal_kr4_013_pumpkin_small",
			pos = v(114, 236)
		},
		{
			template = "decal_kr4_013_pumpkin_small",
			pos = v(100, 215)
		},
		{
			template = "decal_kr4_013_pumpkin_small",
			pos = v(38, 204)
		},
		{
			template = "decal_kr4_013_pumpkin_small",
			["render.sprites[1].flip_x"] = true,
			pos = v(55, 223)
		},
		{
			template = "decal_kr4_013_pumpkin",
			pos = v(70, 200)
		},
		{
			template = "decal_kr4_013_pumpkin",
			["render.sprites[1].flip_x"] = true,
			pos = v(91, 242)
		},
		{
			template = "decal_kr4_013_pumpkin",
			pos = v(129, 221)
		},
		{
			template = "decal_kr4_013_pumpkin",
			["render.sprites[1].flip_x"] = true,
			pos = v(93, 182)
		},
		{
			template = "decal_kr4_013_pumpkin",
			pos = v(120, 195)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			locked_towers = {},
			max_upgrade_level = 6
		}
	},
	nav_mesh = {
		{nil, 14, 2, nil},
		{14, 6, 12, nil},
		{6, 11, 4, 2},
		{3, 13, 8, 12},
		{nil, 11, 3, 6},
		{14, 5, 3, 2},
		{12, 4, 8, nil},
		{7, 10, nil, nil},
		{13, nil, nil, 10},
		{13, 9, nil, 8},
		{nil, nil, 13, 5},
		{2, 4, 7, nil},
		{3, nil, 9, 4},
		{nil, 5, 6, 1}
	},
	unlock_towers = {"tower_grim_cemetery"},
	required_sounds = {"sounds_stage_kr4_013"},
	required_textures = {"go_stage_kr4_013", "go_stage_kr4_013_decor", "kr4_linirea", "kr4_farmers"}
}
