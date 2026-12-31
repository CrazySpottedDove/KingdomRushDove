return {
	required_sounds = {"sounds_stage_kr4_035", "enemies_terrain_8", "hero_isfet"},
	required_templates = {"kr1.generations.kr4.templates.sandstorm_templates", "kr1.generations.kr4.templates.level_035_templates"},
	required_textures = {"go_stage_kr4_035", "go_stage_kr4_035_decor", "kr4_sandstorm", "kr4_sandstorm_aux", "kr4_sandstorm_malagar", "kr4_sandstorm_shatra", "kr4_sandstorm_shatra2", "go_hero_isfet"},
	level_terrain_style = TERRAIN_STYLE_KR4_SANDSTORM,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(940, 565)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_035",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(350, 325),
			["tower.default_rally_pos"] = v(344, 284),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(218, 397),
			["tower.default_rally_pos"] = v(264, 346),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(621, 201),
			["tower.default_rally_pos"] = v(624, 160),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(501, 225),
			["tower.default_rally_pos"] = v(503, 176),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(751, 416),
			["tower.default_rally_pos"] = v(736, 373),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(275, 216),
			["tower.default_rally_pos"] = v(271, 169),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(697, 308),
			["tower.default_rally_pos"] = v(673, 262),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(785, 277),
			["tower.default_rally_pos"] = v(786, 230),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(393, 211),
			["tower.default_rally_pos"] = v(392, 162),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(826, 538),
			["tower.default_rally_pos"] = v(836, 615),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(281, 524),
			["tower.default_rally_pos"] = v(279, 605),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(291, 440),
			["tower.default_rally_pos"] = v(346, 408),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(723, 534),
			["tower.default_rally_pos"] = v(685, 599),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = 2.6742137186223283,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(644, 416)
		},
		{
			["editor.r"] = 0.43007813505586256,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(376, 422)
		},
		{
			["editor.r"] = -2.4149503129080676,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(146, 447)
		},
		{
			["editor.r"] = 0.9944211062037129,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(319, 693)
		},
		{
			["editor.r"] = -0.11710874456686428,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(848, 382)
		},
		{
			["editor.r"] = 2.3209150165987538,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(114, 220)
		},
		{
			["editor.r"] = 2.7004131731748124,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(144, 259)
		},
		{
			["editor.r"] = 3.0079404062725996,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(165, 304)
		},
		{
			["editor.r"] = 0.0838366420684145,
			["editor.path_id"] = 9,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(849, 335)
		},
		{
			["editor.r"] = -0.5346889039760393,
			["editor.path_id"] = 10,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(359, 596)
		},
		{
			["editor.r"] = 1.7044485741120903,
			["editor.path_id"] = 11,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(373, 681)
		},
		{
			template = "decal_defense_flag",
			pos = v(940, 173),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(940, 263),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(940, 505),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(940, 615),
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
			pos = v(940, 570)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(930, 225)
		},
		{
			template = "decal",
			pos = v(506, 377),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.07,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_Stage_34_pyramid_center_mask",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(14.16, 207.33),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.07,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_stage34_pyramid_left_mask",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(989.11, 276.9),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.2,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_stage34_pyramid_right_mask",
			["render.sprites[1].animated"] = false
		}
	},
	invalid_path_ranges = {{
		from = 74,
		to = 275,
		path_id = 1
	}},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{14, 12, 2, 9},
		{12, 11, nil, 6},
		{8, 7, 4, nil},
		{3, 14, 9, nil},
		{nil, 13, 14, 7},
		{9, 1, nil, nil},
		{8, 5, 14, 3},
		{nil, 5, 7, nil},
		{4, 1, 6, nil},
		{nil, nil, 13, 5},
		{13, nil, nil, 12},
		{14, 11, 2, 1},
		{10, nil, 11, 5},
		{7, 13, 1, 3}
	}
}
