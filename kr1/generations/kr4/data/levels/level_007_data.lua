return {
	level_terrain_style = TERRAIN_STYLE_KR4_CAVE,
	required_templates = {"kr1.generations.kr4.templates.level_007_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(443, 38)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_007",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(475, 237),
			["tower.default_rally_pos"] = v(470, 167),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(375, 185),
			["tower.default_rally_pos"] = v(456, 132),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(812, 357),
			["tower.default_rally_pos"] = v(913, 343),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(860, 198),
			["tower.default_rally_pos"] = v(935, 273),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(750, 152),
			["tower.default_rally_pos"] = v(660, 200),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(430, 336),
			["tower.default_rally_pos"] = v(424, 434),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(601, 252),
			["tower.default_rally_pos"] = v(690, 241),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(309, 243),
			["tower.default_rally_pos"] = v(224, 315),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(224, 407),
			["tower.default_rally_pos"] = v(297, 367),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(518, 582),
			["tower.default_rally_pos"] = v(623, 580),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(428, 515),
			["tower.default_rally_pos"] = v(497, 471),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(695, 485),
			["tower.default_rally_pos"] = v(706, 569),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(550, 380),
			["tower.default_rally_pos"] = v(612, 454),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(800, 443),
			["tower.default_rally_pos"] = v(863, 505),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(815, 277),
			["tower.default_rally_pos"] = v(909, 309),
			["ui.nav_mesh_id"] = "15",
			["tower.holder_id"] = "15"
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-116, 261)
		},
		{
			["editor.r"] = 2.4588625338089294,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(339, 494)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(591, 718)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(647, 718)
		},
		{
			["editor.r"] = -0.00826427465965116,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1139, 670)
		},
		{
			template = "decal_defense_flag",
			pos = v(968, 198),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(968, 301),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(513, 38),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(370, 38),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(968, 255)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(443, 38)
		},
		{
			template = "decal_kr4_007_mcpato",
			pos = v(72, 580)
		},
		{
			template = "decal_static",
			pos = v(224, 134),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.24,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_007_stage6_pillar_left"
		},
		{
			template = "decal_static",
			pos = v(308, 75),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.22,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_007_stage6_pillar_right"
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
		{7, 6, 2, nil},
		{1, 6, 8, nil},
		{nil, 14, 7, 15},
		{nil, 15, 5, nil},
		{4, 15, 7, nil},
		{13, 11, 8, 1},
		{5, 13, 1, nil},
		{2, 9, nil, nil},
		{6, nil, nil, 8},
		{12, nil, 11, 13},
		{10, nil, 9, 6},
		{14, nil, 13, 3},
		{12, 11, 6, 7},
		{nil, nil, 12, 3},
		{nil, 3, 7, 4}
	},
	invalid_path_ranges = {},
	unlock_towers = {"tower_shadow_archer", "tower_orc_warriors", "tower_infernal_mage", "tower_rocket_riders"},
	required_sounds = {"sounds_stage_kr4_007", "enemies_terrain_6"},
	required_textures = {"go_stage_kr4_007", "go_stage_kr4_007_decor", "kr4_dwarven_empire", "kr4_dwarven_empire_boss"}
}
