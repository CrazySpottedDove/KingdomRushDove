return {
	level_terrain_style = TERRAIN_STYLE_KR4_LINIREA,
	required_templates = {"kr1.generations.kr4.templates.level_016_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(969, 345)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_016",
			pos = v(512, 384)
		},
		{
			template = "linirea_house_swap_blacksmith",
			pos = v(612, 154),
			["tower.default_rally_pos"] = v(618, 98),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "linirea_house_swap_stable",
			pos = v(382, 588),
			["tower.default_rally_pos"] = v(357, 527),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "linirea_caravan",
			pos = v(823, 572),
			["tower.default_rally_pos"] = v(823, 525),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(290, 463),
			["tower.default_rally_pos"] = v(295, 537),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(142, 496),
			["tower.default_rally_pos"] = v(143, 580),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(557, 409),
			["tower.default_rally_pos"] = v(525, 356),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(237, 206),
			["tower.default_rally_pos"] = v(235, 146),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(671, 374),
			["tower.default_rally_pos"] = v(642, 317),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(752, 444),
			["tower.default_rally_pos"] = v(762, 524),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(638, 566),
			["tower.default_rally_pos"] = v(641, 510),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(464, 530),
			["tower.default_rally_pos"] = v(461, 468),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(547, 253),
			["tower.default_rally_pos"] = v(439, 354),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(866, 377),
			["tower.default_rally_pos"] = v(867, 313),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(780, 206),
			["tower.default_rally_pos"] = v(758, 319),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(494, 172),
			["tower.default_rally_pos"] = v(400, 136),
			["ui.nav_mesh_id"] = "15",
			["tower.holder_id"] = "15"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(890, 208),
			["tower.default_rally_pos"] = v(890, 151),
			["ui.nav_mesh_id"] = "16",
			["tower.holder_id"] = "16"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(448, 237),
			["tower.default_rally_pos"] = v(340, 222),
			["ui.nav_mesh_id"] = "17",
			["tower.holder_id"] = "17"
		},
		{
			["editor.r"] = 0.949551816264836,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(307, 222)
		},
		{
			["editor.r"] = -2.908164631865831,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-85, 595)
		},
		{
			["editor.r"] = 3.041259549369173,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-85, 538)
		},
		{
			["editor.r"] = -3.0622891221590063,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-82, 209)
		},
		{
			["editor.r"] = 3.0453392883661676,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-88, 158)
		},
		{
			["editor.r"] = 0.8760580505981934,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(152, 633)
		},
		{
			template = "decal_defense_flag",
			pos = v(969, 582),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(969, 465),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(969, 528)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(969, 345)
		},
		{
			template = "decal_defense_flag",
			pos = v(969, 407),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(969, 277),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(969, 155)
		},
		{
			template = "decal_defense_flag",
			pos = v(969, 213),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(969, 87),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_static",
			pos = v(611, 167),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.18,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_016_blacksmith_shadow"
		},
		{
			template = "decal_static",
			pos = v(370, 600),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_016_stable_shadow"
		},
		{
			template = "decal_loop",
			pos = v(635, 88),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_016_stage15_tent_flag_run"
		},
		{
			template = "decal_static",
			pos = v(622, 16),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.5,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_016_stage15_tent_mask"
		},
		{
			template = "decal_static",
			pos = v(770, 402),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.23,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_016_stage15_asadito"
		},
		{
			template = "decal_static",
			pos = v(650, 435),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.38,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_016_stage15_boxes"
		},
		{
			template = "decal_loop",
			pos = v(57, 743),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_016_water_shine_run",
			random_shift = true
		},
		{
			template = "decal_loop",
			pos = v(115, 709),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_016_water_shine_run",
			random_shift = true
		},
		{
			template = "decal_loop",
			pos = v(198, 684),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_016_water_shine_run",
			random_shift = true
		},
		{
			template = "decal_loop",
			pos = v(277, 710),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_016_water_shine_run",
			random_shift = true
		},
		{
			template = "decal_loop",
			pos = v(320, 751),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_016_water_shine_run",
			random_shift = true
		},
		{
			template = "decal_static",
			pos = v(109.0, 275),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.06,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_016_stage15_tower_mask"
		},
		{
			template = "decal_static",
			pos = v(109.0, 295),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.22,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_016_stage15_tower_shadow"
		},
		{
			template = "decal_kr4_016_groot",
			pos = v(706, 652),
			["render.sprites[1].z"] = Z_DECALS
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
		{14, 12, 15, nil},
		{11, nil, 5, 4},
		{nil, nil, 10, 9},
		{11, 2, 5, 7},
		{4, nil, nil, 7},
		{8, 11, 4, 12},
		{17, 4, nil, nil},
		{9, 10, 6, 14},
		{13, 3, 8, 14},
		{3, nil, 11, 9},
		{10, nil, 2, 6},
		{8, 6, 17, 15},
		{nil, 3, 9, 16},
		{16, 13, 1, nil},
		{1, 17, 7, nil},
		{nil, 13, 14, nil},
		{12, 6, 7, 15}
	},
	invalid_path_ranges = {},
	unlock_towers = {"tower_shadow_archer", "tower_orc_warriors", "tower_infernal_mage", "tower_rocket_riders"},
	required_sounds = {"sounds_stage_kr4_016"},
	required_textures = {"go_stage_kr4_016", "go_stage_kr4_016_decor", "kr4_linirea", "kr4_linirea_lightseeker", "kr4_mercenary_caravan"}
}
