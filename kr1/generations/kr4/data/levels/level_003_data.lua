return {
	level_terrain_style = TERRAIN_STYLE_KR4_CAVE,
	required_templates = {"kr1.generations.kr4.templates.level_003_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		pos = v(512, 384),
		zoom = 1.3
	},
	custom_spawn_pos = {{
		pos = v(75, 408)
	}},
	entities_list = {
		{
			template = "decal_background",
			pos = v(512, 384),
			["render.sprites[1].name"] = "stage_kr4_003",
			["render.sprites[1].z"] = 1000
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(707, 487),
			["tower.default_rally_pos"] = v(661, 567),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(455, 587),
			["tower.default_rally_pos"] = v(508, 542),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(503, 367),
			["tower.default_rally_pos"] = v(415, 347),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(564, 475),
			["tower.default_rally_pos"] = v(457, 485),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(342, 249),
			["tower.default_rally_pos"] = v(426, 309),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(524, 264),
			["tower.default_rally_pos"] = v(430, 268),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(350, 462),
			["tower.default_rally_pos"] = v(349, 409),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(248, 320),
			["tower.default_rally_pos"] = v(231, 407),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(155, 464),
			["tower.default_rally_pos"] = v(131, 407),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(633, 211),
			["tower.default_rally_pos"] = v(637, 160),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(387, 168),
			["tower.default_rally_pos"] = v(482, 195),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(798, 142),
			["tower.default_rally_pos"] = v(731, 198),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 200,
			["editor.path_id"] = 1,
			["editor.r"] = 1.4628838379782,
			pos = v(720, 706)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 200,
			["editor.path_id"] = 2,
			["editor.r"] = -0.0072462499798972,
			pos = v(1110, 163)
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(74, 460),
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "decal_defense_flag",
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(74, 350),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_defend_point",
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(74, 408)
		},
		{
			template = "decal_static",
			pos = v(-196, 318),
			["render.sprites[1].anchor.x"] = 0,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].animated"] = false,
			["render.sprites[1].name"] = "Stage2_chain_pc",
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_loop",
			pos = v(233.7, 716.8),
			["render.sprites[1].animated"] = true,
			["render.sprites[1].name"] = "fire_deco_run",
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "decal_loop",
			pos = v(338, 301),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.156,
			["render.sprites[1].animated"] = true,
			["render.sprites[1].name"] = "stage2_firepit_run",
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_loop",
			pos = v(735, 288),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.156,
			["render.sprites[1].animated"] = true,
			["render.sprites[1].name"] = "stage2_firepit_run",
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "decal_loop",
			pos = v(606, 614),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.156,
			["render.sprites[1].animated"] = true,
			["render.sprites[1].name"] = "stage2_firepit_run",
			["render.sprites[1].z"] = Z_DECALS
		},
		{
			template = "decal_stage_kr4_003_armadillo",
			pos = v(344, 558)
		},
		{
			template = "decal_stage_kr4_003_armadillo",
			pos = v(589, 430)
		},
		{
			template = "decal_stage_kr4_003_armadillo",
			pos = v(495, 92)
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
	nav_mesh = {
		{nil, nil, 4, 10},
		{1, nil, 9, 4},
		{1, 4, 7, 6},
		{1, 2, 7, 3},
		{6, 7, 8, 11},
		{10, 3, 11},
		{3, 2, 9, 8},
		{5, 9, nil, 11},
		{7, nil, nil, 8},
		{12, 3, 6},
		{6, 5},
		{nil, 1, 10}
	},
	required_sounds = {"sounds_stage_kr4_003", "enemies_terrain_6"},
	required_textures = {"go_stage_kr4_003", "kr4_dwarven_empire"}
}
