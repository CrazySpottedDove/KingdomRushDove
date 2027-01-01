return {
	required_sounds = {"sounds_stage_kr4_024"},
	required_templates = {"kr1.generations.kr4.templates.chino_templates"},
	required_textures = {"go_stage_kr4_024", "kr4_linirea", "kr4_chino", "kr4_chino_decor"},
	level_terrain_style = TERRAIN_STYLE_KR4_LINIREA,
	water_segments = {{1, 67, 84}, {1, 130, 142}, {2, 114, 138}, {3, 116, 140}},
	locked_hero = false,
	max_upgrade_level = 6,
	unlock_towers = {"tower_shaolin"},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(963, 359)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_024",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(848, 524),
			["tower.default_rally_pos"] = v(814, 630),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(562, 598),
			["tower.default_rally_pos"] = v(587, 545),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(501, 397),
			["tower.default_rally_pos"] = v(502, 487),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(760, 477),
			["tower.default_rally_pos"] = v(743, 571),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(793, 205),
			["tower.default_rally_pos"] = v(799, 162),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(740, 367),
			["tower.default_rally_pos"] = v(782, 322),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(364, 493),
			["tower.default_rally_pos"] = v(412, 447),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(168, 498),
			["tower.default_rally_pos"] = v(158, 442),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(337, 194),
			["tower.default_rally_pos"] = v(324, 142),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(870, 260),
			["tower.default_rally_pos"] = v(886, 356),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(467, 183),
			["tower.default_rally_pos"] = v(474, 131),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(189, 342),
			["tower.default_rally_pos"] = v(195, 431),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			["editor.r"] = 2.6245607010982517,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-117, 480)
		},
		{
			["editor.r"] = -2.8820921897711043,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-117, 168)
		},
		{
			["editor.r"] = -2.8820921897711043,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-117, 123)
		},
		{
			template = "decal_defense_flag",
			pos = v(760, 706),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(905, 706),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(961, 414),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(961, 286),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(961, 225),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(961, 97),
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
			pos = v(827, 708)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(963, 359)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(963, 163)
		},
		{
			template = "decal_kr4_024_stove",
			pos = v(468, 539)
		},
		{
			template = "decal_kr4_024_stove",
			pos = v(692, 317)
		},
		{
			template = "decal_kr4_024_fireworks",
			pos = v(526, 343),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_024_fireworks",
			pos = v(365, 568),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal",
			pos = v(329, 356),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(387, 309),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(466, 279),
			["render.sprites[1].scale"] = v(0.9, 0.9),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(670, 487),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(642, 431),
			["render.sprites[1].scale"] = v(0.9, 0.9),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(618, 370),
			["render.sprites[1].scale"] = v(0.8, 0.8),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(662, 51),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(713, 53),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(700, 15),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(273, 511),
			["render.sprites[1].scale"] = v(0.9, 0.9),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(685, 632),
			["render.sprites[1].scale"] = v(0.8, 0.8),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{nil, nil, 4, 6},
		{4, nil, 7, 3},
		{6, 2, 7, 11},
		{1, nil, 2, 6},
		{10, 6, 11, nil},
		{10, 4, 3, 5},
		{3, nil, 8, 9},
		{7, nil, nil, 12},
		{11, 3, nil, nil},
		{nil, 4, 5, nil},
		{5, 3, 9, nil},
		{7, 8, nil, nil}
	}
}
