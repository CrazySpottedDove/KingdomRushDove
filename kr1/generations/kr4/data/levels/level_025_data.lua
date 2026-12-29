return {
	required_sounds = {"sounds_stage_kr4_025"},
	required_templates = {"kr1.generations.kr4.templates.chino_templates", "kr1.generations.kr4.templates.level_025_templates"},
	required_textures = {"go_stage_kr4_025", "kr4_linirea", "kr4_chino", "kr4_chino_decor", "go_stage_kr4_025_decor"},
	level_terrain_style = TERRAIN_STYLE_KR4_LINIREA,
	water_segments = {{1, 62, 74}, {1, 108, 123}, {2, 78, 93}, {2, 125, 139}, {3, 78, 92}, {3, 132, 143}, {4, 88, 104}, {4, 134, 146}},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(958, 523)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_025",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(541, 463),
			["tower.default_rally_pos"] = v(565, 408),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(775, 496),
			["tower.default_rally_pos"] = v(812, 581),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(266, 429),
			["tower.default_rally_pos"] = v(249, 381),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(438, 395),
			["tower.default_rally_pos"] = v(436, 341),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(803, 344),
			["tower.default_rally_pos"] = v(782, 439),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(168, 432),
			["tower.default_rally_pos"] = v(136, 384),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(679, 557),
			["tower.default_rally_pos"] = v(680, 637),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(364, 583),
			["tower.default_rally_pos"] = v(366, 669),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(486, 202),
			["tower.default_rally_pos"] = v(481, 140),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(585, 314),
			["tower.default_rally_pos"] = v(556, 264),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(823, 182),
			["tower.default_rally_pos"] = v(833, 272),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(295, 192),
			["tower.default_rally_pos"] = v(287, 140),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_linirea",
			pos = v(650, 144),
			["tower.default_rally_pos"] = v(568, 182),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = 2.7389380000379204,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-116, 604)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-113, 410)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-113, 365)
		},
		{
			["editor.r"] = -2.9876479891314434,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-117, 148)
		},
		{
			template = "decal_defense_flag",
			pos = v(959, 580),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(959, 458),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(959, 295),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(959, 170),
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
			pos = v(958, 523)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(958, 238)
		},
		{
			template = "decal_kr4_024_stove",
			pos = v(485, 437)
		},
		{
			template = "decal_kr4_024_stove",
			pos = v(723, 485)
		},
		{
			template = "decal_kr4_024_stove",
			pos = v(744, 316)
		},
		{
			template = "decal_kr4_025_master",
			pos = v(-100, -100),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_024_fireworks",
			pos = v(473, 549),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal",
			pos = v(279, 571),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(589, 564),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(351, 294),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(669, 362),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(509, 71),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(725, 188),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(216, 705),
			["render.sprites[1].scale"] = v(0.9, 0.9),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(553, 703),
			["render.sprites[1].scale"] = v(0.8, 0.8),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(318, 527),
			["render.sprites[1].scale"] = v(0.9, 0.9),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(625, 500),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(360, 250),
			["render.sprites[1].scale"] = v(0.8, 0.8),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(673, 320),
			["render.sprites[1].scale"] = v(0.7, 0.7),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(546, 33),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(757, 137),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "cascade_water_flow_run",
			["render.sprites[1].animated"] = true
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{7, nil, 4, 10},
		{nil, nil, 7, 5},
		{4, 8, 6, 12},
		{1, 8, 3, 9},
		{nil, 2, 10, 11},
		{3, nil, nil, 12},
		{2, nil, 1, 5},
		{1, nil, 6, 3},
		{13, 10, 12, nil},
		{5, 1, 4, 9},
		{nil, 5, 13, nil},
		{9, 3, nil, nil},
		{11, 10, 9, nil}
	}
}
