return {
	level_terrain_style = TERRAIN_STYLE_KR4_GRANITE,
	required_templates = {"kr1.generations.kr4.templates.level_015_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(965, 556)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_015",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(690, 607),
			["tower.default_rally_pos"] = v(671, 538),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(484, 630),
			["tower.default_rally_pos"] = v(484, 567),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(476, 262),
			["tower.default_rally_pos"] = v(510, 195),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(312, 407),
			["tower.default_rally_pos"] = v(206, 413),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(656, 301),
			["tower.default_rally_pos"] = v(689, 236),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(586, 478),
			["tower.default_rally_pos"] = v(609, 556),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(262, 598),
			["tower.default_rally_pos"] = v(350, 556),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(173, 544),
			["tower.default_rally_pos"] = v(138, 481),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(401, 122),
			["tower.default_rally_pos"] = v(402, 200),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(211, 182),
			["tower.default_rally_pos"] = v(176, 264),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(868, 460),
			["tower.default_rally_pos"] = v(840, 549),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(813, 185),
			["tower.default_rally_pos"] = v(771, 269),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(851, 335),
			["tower.default_rally_pos"] = v(866, 265),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_granite",
			pos = v(742, 442),
			["tower.default_rally_pos"] = v(800, 549),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-115, 626)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-115, 578)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-115, 191)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-115, 239)
		},
		{
			["editor.r"] = 1.8399638195805972,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(331, 717)
		},
		{
			template = "decal_defense_flag",
			pos = v(965, 616),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(965, 501),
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
			pos = v(965, 556)
		},
		{
			template = "decal_defense_flag",
			pos = v(965, 296),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(965, 181),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(965, 236)
		},
		{
			template = "decal_kr4_015_light",
			pos = v(17, 594),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_015_light",
			pos = v(164, 611),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_015_light",
			pos = v(436, 702),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_015_light",
			pos = v(654, 673),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_015_light",
			pos = v(810, 398),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_015_light",
			pos = v(40, 89),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_015_light",
			pos = v(316, 42),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_015_light",
			pos = v(504, 19),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_015_light",
			pos = v(604, 20),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_015_light",
			pos = v(746, 10),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_kr4_015_light",
			pos = v(775, 97),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_static",
			pos = v(39, 103),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_015_Stage14_mask_light_0001"
		},
		{
			template = "decal_static",
			pos = v(502, 26),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_015_Stage14_mask_light_0002"
		},
		{
			template = "decal_static",
			pos = v(602, 46),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_015_Stage14_mask_light_0003"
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
		{11, nil, 2, 6},
		{1, nil, 7, 6},
		{5, 6, 4, 9},
		{3, 7, 8, 10},
		{12, 14, 3, nil},
		{14, 1, 4, 5},
		{2, nil, 8, 4},
		{7, nil, nil, 10},
		{5, 3, 10, nil},
		{9, 4, nil, nil},
		{nil, nil, 14, 13},
		{nil, 13, 5, nil},
		{nil, 11, 14, 12},
		{11, 1, 6, 5}
	},
	invalid_path_ranges = {},
	unlock_towers = {"tower_shadow_archer", "tower_orc_warriors", "tower_infernal_mage", "tower_rocket_riders"},
	required_sounds = {"sounds_stage_kr4_015"},
	required_textures = {"go_stage_kr4_015", "go_stage_kr4_015_decor", "kr4_linirea", "kr4_linirea_magnus"}
}
