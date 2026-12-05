return {
	level_terrain_style = TERRAIN_STYLE_KR4_CAVE,
	required_templates = {"kr1.generations.kr4.templates.level_004_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		pos = v(512, 384),
		zoom = 1.3
	},
	custom_spawn_pos = {{
		pos = v(58, 474)
	}},
	entities_list = {
		{
			template = "decal_kr4_004_mole",
			pos = v(383, 427)
		},
		{
			template = "decal_kr4_004_mole",
			pos = v(313, 406)
		},
		{
			template = "decal_kr4_004_mole",
			pos = v(361, 375)
		},
		{
			template = "decal_kr4_004_mole",
			pos = v(301, 349)
		},
		{
			template = "decal_kr4_004_mole",
			pos = v(406, 344)
		},
		{
			pos = v(512, 384),
			["render.sprites[1].name"] = "stage_kr4_004",
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		{
			pos = v(0, 0),
			template = "controller_kr4_004_trolley"
		},
		{
			pos = v(134, 262),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(226, 228),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		},
		{
			pos = v(309, 436),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(229, 393),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			pos = v(365, 285),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(373, 228),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3"
		},
		{
			pos = v(272, 169),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(305, 236),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			pos = v(378, 140),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(405, 228),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			pos = v(578, 287),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(493, 310),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			pos = v(545, 192),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(464, 238),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			pos = v(206, 490),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(194, 442),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			pos = v(130, 366),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(120, 453),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			pos = v(440, 487),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(523, 461),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			pos = v(573, 386),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(487, 402),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			pos = v(763, 371),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(673, 378),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		},
		{
			pos = v(682, 237),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(729, 318),
			["tower.holder_id"] = "13",
			["ui.nav_mesh_id"] = "13"
		},
		{
			pos = v(702, 496),
			template = "tower_holder_kr4_cave",
			["tower.default_rally_pos"] = v(687, 443),
			["tower.holder_id"] = "14",
			["ui.nav_mesh_id"] = "14"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 1,
			["editor.r"] = 0.92729521800161,
			pos = v(909, 569),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 2,
			["editor.r"] = 0.92729521800161,
			pos = v(871, 597),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 3,
			["editor.r"] = 0.5119371763072,
			pos = v(1146, 248),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 4,
			["editor.r"] = 0.5119371763072,
			pos = v(1146, 298),
			template = "editor_wave_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(58, 526),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(58, 424),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(58, 203),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(58, 102),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(58, 474),
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(58, 152),
			template = "decal_defend_point"
		},
		{
			pos = v(890, 574),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.308,
			["render.sprites[1].animated"] = false,
			["render.sprites[1].name"] = "Stage3_tunnelMask",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(881, 595),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.444,
			["render.sprites[1].animated"] = false,
			["render.sprites[1].name"] = "Stage3_tunnelShadow",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(258, 535),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.156,
			["render.sprites[1].animated"] = true,
			["render.sprites[1].name"] = "stage_kr4_004_firepit_alt",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_loop"
		},
		{
			pos = v(785, 564),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.156,
			["render.sprites[1].animated"] = true,
			["render.sprites[1].name"] = "stage_kr4_004_stage3_firepit_run",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_loop"
		},
		{
			pos = v(931, 492),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.156,
			["render.sprites[1].animated"] = true,
			["render.sprites[1].name"] = "stage_kr4_004_stage3_firepit_run",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_loop"
		},
		{
			pos = v(697, 589),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].animated"] = false,
			["render.sprites[1].name"] = "Stage3_mask2",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(377, 551),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].animated"] = false,
			["render.sprites[1].name"] = "Stage3_mask1",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(988, 554),
			["render.sprites[1].anchor.x"] = 0.119,
			["render.sprites[1].anchor.y"] = 0.166,
			["render.sprites[1].animated"] = false,
			["render.sprites[1].name"] = "Stage_3_mask_1",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(1106, -9),
			["render.sprites[1].anchor.x"] = 0.538,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].animated"] = false,
			["render.sprites[1].name"] = "Stage_3_mask_0",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		}
	},
	level_mode_overrides = {{
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_engineer_3", "tower_mage_3"}
	}, {
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_engineer_3", "tower_mage_3"}
	}, {
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_engineer_3", "tower_mage_3"}
	}},
	invalid_path_ranges = {},
	required_sounds = {"sounds_stage_kr4_004", "enemies_terrain_6"},
	required_textures = {"go_stage_kr4_004", "go_stage_kr4_004_decor", "kr4_dwarven_empire"},
	nav_mesh = {
		{4, 9},
		{10, nil, 8, 3},
		{7, 2, 1, 5},
		{5, 3, 1},
		{7, 3, 4},
		{13, 11, 3, 7},
		{13, 6, 5},
		{2, nil, nil, 9},
		{2, 8, nil, 1},
		{11, nil, 2, 3},
		{14, nil, 10, 6},
		{nil, 14, 11, 13},
		{nil, 12, 6},
		{nil, nil, 11, 12}
	}
}
