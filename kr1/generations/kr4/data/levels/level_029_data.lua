return {
	required_sounds = {"sounds_stage_kr4_029"},
	required_templates = {"kr1.generations.kr4.templates.halloween_templates", "kr1.generations.kr4.templates.level_029_templates"},
	required_textures = {"go_stage_kr4_029", "go_stage_kr4_029_decor", "kr4_halloween", "kr4_halloween_decor", "kr4_halloween_boss"},
	level_terrain_style = TERRAIN_STYLE_KR4_WASTELAND,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(388, 43)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_029",
			pos = v(512, 384)
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(547, 429),
			["tower.default_rally_pos"] = v(630, 398),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(826, 463),
			["tower.default_rally_pos"] = v(705, 470),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(160, 293),
			["tower.default_rally_pos"] = v(105, 246),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(707, 339),
			["tower.default_rally_pos"] = v(783, 390),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(494, 212),
			["tower.default_rally_pos"] = v(392, 246),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(290, 266),
			["tower.default_rally_pos"] = v(354, 336),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(405, 404),
			["tower.default_rally_pos"] = v(300, 415),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(492, 307),
			["tower.default_rally_pos"] = v(386, 293),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(710, 185),
			["tower.default_rally_pos"] = v(654, 119),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(924, 302),
			["tower.default_rally_pos"] = v(835, 249),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(105, 157),
			["tower.default_rally_pos"] = v(176, 225),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(502, 117),
			["tower.default_rally_pos"] = v(599, 191),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-117, 566)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-117, 254)
		},
		{
			["editor.r"] = 0.0,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1139, 671)
		},
		{
			["editor.r"] = -0.008333140440135918,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1139, 627)
		},
		{
			template = "decal_defense_flag",
			pos = v(310, 17),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(465, 17),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(669, 17),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(805, 17),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(956, 123),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(956, 257),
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
			pos = v(388, 43)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(729, 43)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(966, 197)
		},
		{
			template = "veznan_crystal",
			pos = v(227, 358)
		},
		{
			template = "veznan_crystal",
			pos = v(725, 290)
		},
		{
			template = "veznan_crystal",
			pos = v(222, 272)
		},
		{
			template = "veznan_crystal",
			pos = v(870, 421)
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{4, nil, 7, 8},
		{nil, nil, 1, 4},
		{6, nil, nil, 11},
		{10, 2, 1, 9},
		{9, 8, 6, 12},
		{8, 7, 3, nil},
		{1, nil, 3, 8},
		{4, 7, 6, 5},
		{10, 4, 5, nil},
		{nil, 2, 4, nil},
		{6, 3, nil, nil},
		{9, 5, 6, nil}
	}
}
