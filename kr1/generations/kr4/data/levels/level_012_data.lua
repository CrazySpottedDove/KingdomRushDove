return {
	level_terrain_style = TERRAIN_STYLE_KR4_ICE,
	required_templates = {"kr1.generations.kr4.templates.frozen_north_templates", "kr1.generations.kr4.templates.level_012_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(721, 39)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_012",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			pos = v(275, 174),
			["tower.default_rally_pos"] = v(350, 233),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(286, 332),
			["tower.default_rally_pos"] = v(203, 302),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(554, 287),
			["tower.default_rally_pos"] = v(582, 227),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(554, 287),
			["tower.default_rally_pos"] = v(582, 227),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(554, 287),
			["tower.default_rally_pos"] = v(582, 227),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(433, 285),
			["tower.default_rally_pos"] = v(464, 227),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(433, 285),
			["tower.default_rally_pos"] = v(464, 227),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(433, 285),
			["tower.default_rally_pos"] = v(464, 227),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(600, 125),
			["tower.default_rally_pos"] = v(698, 150),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(482, 125),
			["tower.default_rally_pos"] = v(380, 140),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(137, 426),
			["tower.default_rally_pos"] = v(224, 417),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(243, 559),
			["tower.default_rally_pos"] = v(186, 507),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(243, 559),
			["tower.default_rally_pos"] = v(186, 507),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(243, 559),
			["tower.default_rally_pos"] = v(186, 507),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(660, 355),
			["tower.default_rally_pos"] = v(737, 327),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(755, 222),
			["tower.default_rally_pos"] = v(665, 271),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_ice",
			pos = v(784, 545),
			["tower.default_rally_pos"] = v(866, 529),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			editor_game_mode = GAME_MODE_CAMPAIGN,
			pos = v(752, 466),
			["tower.default_rally_pos"] = v(827, 428),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_HEROIC,
			pos = v(752, 466),
			["tower.default_rally_pos"] = v(827, 428),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "mercenary_troll_hut",
			editor_game_mode = GAME_MODE_IRON,
			pos = v(752, 466),
			["tower.default_rally_pos"] = v(827, 428),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_blocked_kr4_ice",
			pos = v(844, 335),
			["tower.default_rally_pos"] = v(776, 404),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-83, 566)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-83, 586)
		},
		{
			["editor.r"] = 1.5707963267948966,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(672, 716)
		},
		{
			["editor.r"] = 1.5707963267948966,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(730, 716)
		},
		{
			template = "decal_defense_flag",
			pos = v(308, 23),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(445, 23),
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
			pos = v(378, 39)
		},
		{
			template = "decal_defense_flag",
			pos = v(654, 23),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(796, 23),
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(721, 39)
		},
		{
			template = "decal_kr4_012_ice",
			pos = v(481, 308),
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_TOWER_BASES - 2,
			["render.sprites[1].name"] = "dragon_camouflage"
		},
		{
			template = "decal_static",
			pos = v(483, 300),
			["render.sprites[1].z"] = Z_TOWER_BASES - 1,
			["render.sprites[1].name"] = "dragon_camouflage_mask"
		},
		{
			template = "decal_static",
			pos = v(66, 319),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage_kr4_012_Stage_11_old_mask_0003"
		},
		{
			template = "decal_static",
			pos = v(40, 517),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_012_Stage_11_CaveMask1"
		},
		{
			template = "decal_static",
			pos = v(23, 512),
			["render.sprites[1].anchor.x"] = 0.565,
			["render.sprites[1].anchor.y"] = 0.074,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_012_Stage_11_mask_0"
		},
		{
			template = "decal_static",
			pos = v(67, 273),
			["render.sprites[1].anchor.x"] = 0.508,
			["render.sprites[1].anchor.y"] = 0.003,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_012_Stage_11_mask_1"
		},
		{
			template = "decal_static",
			pos = v(730, 610),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.048,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage_kr4_012_Stage_11_CaveMask2"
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
		{4, 2, nil, nil},
		{4, 8, 7, 1},
		{9, 11, 4, 5},
		{3, 8, 2, 6},
		{10, 3, 6, nil},
		{5, 4, 1, nil},
		{2, 8, nil, 1},
		{3, nil, nil, 7},
		{13, 12, 3, 10},
		{nil, 13, 5, nil},
		{nil, nil, 4, 12},
		{nil, 11, 3, 9},
		{nil, 12, 9, 10}
	},
	invalid_path_ranges = {},
	unlock_towers = {"tower_bone_flingers"},
	required_exoskeletons = {"kr4_012_jokull", "kr4_012_cannon_explosion"},
	required_sounds = {"sounds_stage_kr4_012"},
	required_textures = {"go_stage_kr4_012", "go_stage_kr4_012_decor", "kr4_frozen_north", "kr4_mercenary_troll_hut", "kr4_frozen_north_viking_boss"}
}
