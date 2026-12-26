return {
	level_terrain_style = TERRAIN_STYLE_KR4_CAVE,
	required_templates = {"kr1.generations.kr4.templates.level_005_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(56, 393)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_005",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(423, 414),
			["tower.default_rally_pos"] = v(394, 494),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(589, 487),
			["tower.default_rally_pos"] = v(588, 587),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(590, 327),
			["tower.default_rally_pos"] = v(588, 422),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(710, 447),
			["tower.default_rally_pos"] = v(675, 401),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(840, 222),
			["tower.default_rally_pos"] = v(840, 314),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(836, 370),
			["tower.default_rally_pos"] = v(762, 328),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(436, 559),
			["tower.default_rally_pos"] = v(487, 520),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(246, 454),
			["tower.default_rally_pos"] = v(261, 404),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(513, 265),
			["tower.default_rally_pos"] = v(523, 206),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(665, 282),
			["tower.default_rally_pos"] = v(717, 224),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(395, 227),
			["tower.default_rally_pos"] = v(446, 164),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(167, 323),
			["tower.default_rally_pos"] = v(159, 407),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(271, 310),
			["tower.default_rally_pos"] = v(199, 390),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(338, 155),
			["tower.default_rally_pos"] = v(427, 108),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(783, 716)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(839, 716)
		},
		{
			["editor.r"] = -0.00826427465965116,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1139, 358)
		},
		{
			["editor.r"] = -0.00826427465965116,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1139, 304)
		},
		{
			template = "decal_defense_flag",
			pos = v(348, 23),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(498, 23),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(56, 329),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(56, 452),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(425, 39)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(56, 393)
		},
		{
			template = "decal_kr4_005_brewery",
			pos = v(563, 690)
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(176, 687),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_fire_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(122, 667),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_fire_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(72, 642),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_fire_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(169, 552),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_fire_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(219, 577),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_fire_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(258, 598),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_fire_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(322, 766),
			["render.sprites[1].scale.x"] = 1.18,
			["render.sprites[1].scale.y"] = 1.18,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_smoke_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(488, 783),
			["render.sprites[1].scale.x"] = 1.18,
			["render.sprites[1].scale.y"] = 1.18,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_smoke_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(1019, 728),
			["render.sprites[1].scale.x"] = 1.18,
			["render.sprites[1].scale.y"] = 1.18,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_smoke_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(1016.0, 480),
			["render.sprites[1].scale.x"] = 1.1,
			["render.sprites[1].scale.y"] = 1.1,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_smoke_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(865, 190),
			["render.sprites[1].scale.x"] = 0.61,
			["render.sprites[1].scale.y"] = 0.61,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_smoke_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(983, 156),
			["render.sprites[1].scale.x"] = 1.1,
			["render.sprites[1].scale.y"] = 1.1,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_smoke_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(983, 156),
			["render.sprites[1].scale.x"] = 1.1,
			["render.sprites[1].scale.y"] = 1.1,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_smoke_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(730, -15),
			["render.sprites[1].scale.x"] = 1.1,
			["render.sprites[1].scale.y"] = 1.1,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_smoke_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal_kr4_005_loop",
			pos = v(133, 144),
			["render.sprites[1].scale.x"] = 0.9,
			["render.sprites[1].scale.y"] = 0.9,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_005_smoke_run",
			["render.sprites[1].animated"] = true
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
		{2, 7, 8, 9},
		{4, nil, 7, 3},
		{10, 2, 9, nil},
		{6, nil, 2, 10},
		{nil, 6, 10, nil},
		{nil, nil, 4, 5},
		{2, nil, 8, 1},
		{1, nil, nil, 13},
		{3, 1, 11, nil},
		{5, 4, 3, nil},
		{9, 1, 13, 14},
		{13, 8, nil, nil},
		{11, 8, 12, 14},
		{9, 11, 12, nil}
	},
	invalid_path_ranges = {},
	unlock_towers = {"tower_shadow_archer", "tower_orc_warriors", "tower_infernal_mage", "tower_rocket_riders"},
	required_sounds = {"sounds_stage_kr4_005", "enemies_terrain_6"},
	required_textures = {"go_stage_kr4_005", "go_stage_kr4_005_decor", "kr4_dwarven_empire"}
}
