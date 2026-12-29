return {
	fog_trails = {{
		delay = 15,
		path = 1,
		first = 1,
		last = 29,
		step = 2,
		interval = 3.1
	}, {
		delay = 5,
		path = 3,
		first = 6,
		last = 86,
		step = 2,
		interval = 3.1
	}, {
		delay = 98,
		path = 3,
		first = 67,
		last = 103,
		step = 3,
		interval = 3.1
	}, {
		delay = 80,
		path = 4,
		first = 46,
		last = 71,
		step = 2,
		interval = 3.1
	}, {
		delay = 0,
		path = 5,
		first = 6,
		last = 66,
		step = 2,
		interval = 3.1
	}, {
		delay = 93,
		path = 5,
		first = 67,
		last = 161,
		step = 3,
		interval = 3.1
	}, {
		delay = 10,
		path = 7,
		first = 1,
		last = 61,
		step = 2,
		interval = 3.1
	}, {
		delay = 103,
		path = 7,
		first = 62,
		last = 131,
		step = 3,
		interval = 3.1
	}},
	required_sounds = {"sounds_stage_kr4_041"},
	required_templates = {"kr1.generations.kr4.templates.pirates_templates", "kr1.generations.kr4.templates.level_041_templates"},
	required_textures = {"go_stage_kr4_041", "go_stage_kr4_041_decor", "kr4_pirates_props", "kr4_pirates", "kr4_pirates_undead", "kr4_pirates_ghost_ship"},
	level_terrain_style = TERRAIN_STYLE_KR4_PIRATES,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(525, 400)
	}},
	entities_list = {
		{
			template = "pirates_stage_controller",
			level = 41
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_041",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(421, 384),
			["tower.default_rally_pos"] = v(501, 448),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(513, 521),
			["tower.default_rally_pos"] = v(449, 583),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(518, 285),
			["tower.default_rally_pos"] = v(451, 333),
			["ui.nav_mesh_id"] = "15",
			["tower.holder_id"] = "15"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(349, 257),
			["tower.default_rally_pos"] = v(336, 322),
			["ui.nav_mesh_id"] = "16",
			["tower.holder_id"] = "16"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(844, 491),
			["tower.default_rally_pos"] = v(799, 557),
			["ui.nav_mesh_id"] = "17",
			["tower.holder_id"] = "17"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(753, 455),
			["tower.default_rally_pos"] = v(744, 410),
			["ui.nav_mesh_id"] = "18",
			["tower.holder_id"] = "18"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(333, 425),
			["tower.default_rally_pos"] = v(323, 506),
			["ui.nav_mesh_id"] = "19",
			["tower.holder_id"] = "19"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(722, 604),
			["tower.default_rally_pos"] = v(676, 565),
			["ui.nav_mesh_id"] = "20",
			["tower.holder_id"] = "20"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(602, 199),
			["tower.default_rally_pos"] = v(657, 265),
			["ui.nav_mesh_id"] = "21",
			["tower.holder_id"] = "21"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(630, 364),
			["tower.default_rally_pos"] = v(609, 442),
			["ui.nav_mesh_id"] = "22",
			["tower.holder_id"] = "22"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(820, 337),
			["tower.default_rally_pos"] = v(850, 410),
			["ui.nav_mesh_id"] = "23",
			["tower.holder_id"] = "23"
		},
		{
			template = "tower_holder_kr4_pirates",
			pos = v(751, 273),
			["tower.default_rally_pos"] = v(744, 221),
			["ui.nav_mesh_id"] = "24",
			["tower.holder_id"] = "24"
		},
		{
			["editor.r"] = 2.313795672266405,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(420, 636)
		},
		{
			["editor.r"] = 2.313795672266405,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(379, 598)
		},
		{
			["editor.r"] = 3.0393859354825397,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(219, 524)
		},
		{
			["editor.r"] = 3.0309354324158977,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(214, 472)
		},
		{
			["editor.r"] = -3.0750244898139694,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(200, 309)
		},
		{
			["editor.r"] = -3.0750244898139694,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(204, 258)
		},
		{
			["editor.r"] = -1.7126933813990606,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(418, 233)
		},
		{
			["editor.r"] = -3.0744667653876925,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(237, 286)
		},
		{
			template = "decal_defense_flag",
			pos = v(983, 580),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(983, 483),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(983, 450),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(983, 353),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(983, 309),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(983, 212),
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
			pos = v(983, 535)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(983, 402)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(983, 261)
		},
		{
			template = "decal",
			pos = v(512, 0),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_Stage_40_ship1",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(512, 1),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_Stage_40_ship2",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(512, 1),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_Stage_40_ship3",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(512, 1),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_Stage_40_mask4",
			["render.sprites[1].animated"] = false
		},
		{
			template = "stage40_sun_rays",
			pos = v(392, 150)
		},
		{
			template = "stage40_sun_rays",
			pos = v(464, 269)
		},
		{
			template = "stage40_sun_rays",
			pos = v(692, 410)
		},
		{
			template = "stage40_sun_rays",
			pos = v(605, 292)
		},
		{
			template = "stage40_sun_rays",
			pos = v(522, 158)
		},
		{
			template = "stage40_sun_rays",
			pos = v(691, 230)
		},
		{
			template = "stage40_sun_rays",
			pos = v(478, 471)
		},
		{
			template = "stage40_sun_rays",
			pos = v(571, 203)
		},
		{
			template = "stage40_sun_rays",
			pos = v(612, 420)
		},
		{
			template = "stage40_sun_rays",
			pos = v(512, 240)
		},
		{
			template = "stage40_sun_rays",
			pos = v(692, 363)
		},
		{
			template = "stage40_sun_rays",
			pos = v(452, 360)
		},
		{
			template = "stage40_sun_rays",
			pos = v(392, 150)
		},
		{
			template = "stage40_sun_rays",
			pos = v(602, 330)
		},
		{
			template = "stage40_sun_rays",
			pos = v(512, 230)
		},
		{
			template = "stage40_sun_rays",
			pos = v(392, 150)
		},
		{
			template = "decal",
			pos = v(409, 667),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_40_fire_torch_idle",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(215, 524),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_40_fire_torch_idle",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(169, 291),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_p_stage_40_fire_torch_idle",
			["render.sprites[1].animated"] = true
		},
		{
			template = "stage40_lightning",
			pos = v(870, 645)
		},
		{
			template = "stage40_lightning",
			pos = v(130, 550)
		},
		{
			template = "stage40_lightning",
			pos = v(66, 25)
		},
		{
			template = "stage40_lightning",
			pos = v(480, -60)
		},
		{
			template = "stage40_lightning",
			pos = v(481, 685)
		},
		{
			template = "stage40_lightning",
			pos = v(832, -2)
		},
		{
			template = "stage40_lightning",
			pos = v(6, 450)
		},
		{
			template = "stage40_lightning",
			pos = v(610, 633)
		},
		{
			template = "stage40_lightning",
			pos = v(292, 52)
		},
		{
			template = "dlc_pirates_treasure_achievement",
			pos = v(696, 492)
		}
	},
	nav_mesh = {
		{2, 8, 13, 11},
		{10, 8, 1, 11},
		{10, 8, 1, 11},
		{10, 8, 1, 11},
		{17, 20, 14, 18},
		{17, 20, 14, 18},
		{17, 20, 14, 18},
		{12, 14, 13, 2},
		{18, 5, 12, 22},
		{22, 8, 2, 21},
		{10, 2, 13, 15},
		{9, 5, 10, 22},
		{1, 14, 19, 15},
		{5, nil, 19, 8},
		{10, 11, 16, 21},
		{1, 13, nil, nil},
		{nil, nil, 18, 23},
		{17, 5, 9, 23},
		{13, nil, nil, 16},
		{17, nil, 14, 5},
		{24, 15, 16, nil},
		{24, 12, 10, 21},
		{nil, 18, 24, nil},
		{23, 9, 22, nil}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}}
}
