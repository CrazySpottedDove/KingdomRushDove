return {
	required_templates = {"kr1.generations.kr6.templates.level_014_templates"},
	level_terrain_type = 5,
	max_upgrade_level = 7,
	invalid_path_ranges = {},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(650, 425)
	},
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_3_1,
	level_mode_overrides = {
		[1] = {
			locked_towers = {}
		},
		[2] = {},
		[3] = {
			available_towers = {"tower_build_light_priestess", "tower_build_archers"},
			locked_towers = {}
		},
		[5] = {
			comment = "SPELL RUSH MODE"
		},
		[6] = {
			comment = "HERO PARTY MODE"
		},
		[7] = {
			comment = "BLITZ MODE"
		},
		[8] = {
			max_upgrade_level = 4,
			comment = "KR1 MODE"
		}
	},
	custom_spawn_pos = {{
		pos = v(836, 681)
	}, {
		pos = v(1092, 232)
	}, {
		pos = v(695, 333)
	}, {
		pos = v(477, 333)
	}},
	required_exoskeletons = {"stage214_barracksDef", "stage214_blacksmithDef", "stage214_blacksmithauraDef", "s214_smokeDef", "stage214_graveyardDef", "stage214_barracks_alertDef", "stage214_blacksmith_alertDef", "deloreanDef"},
	nav_mesh = {
		[1] = {5, 2},
		[2] = {3, nil, nil, 1},
		[3] = {46, nil, 2, 4},
		[4] = {6, 3, 5, 6},
		[5] = {3, nil, 1, 4},
		[6] = {42, 46, 4},
		[8] = {11, nil, 46, 9},
		[9] = {12, 8, 42, 10},
		[10] = {12, 9, 42},
		[11] = {12, nil, 8, 12},
		[12] = {nil, 11, 9, 10},
		[42] = {10, 46, 6},
		[46] = {8, nil, 3, 6}
	},
	entities_list = {
		{
			sounds = {"Terrain3Ambience"},
			template = "background_sounds",
			min_delay = 7,
			max_delay = 13,
			only_on_preparation = true
		},
		{
			pos = v(205, 510),
			template = "controller_graveyard_stage_214",
			["graveyard.spawn_pos"] = {v(465, 593), v(445, 613), v(491, 585), v(445, 592), v(521, 610)}
		},
		{
			template = "controller_stage_214_community_building_achievement"
		},
		{
			template = "controller_stage_214_houses"
		},
		{
			["render.sprites[1].name"] = "Stage214_0001",
			pos = v(512, 384),
			template = "decal_background",
			["render.sprites[1].z"] = 1000
		},
		{
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1092, 232),
			["editor.flip"] = 0,
			template = "decal_defend_point",
			["editor.orientation"] = 4
		},
		{
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(836, 681),
			["editor.flip"] = 0,
			template = "decal_defend_point",
			["editor.orientation"] = 4
		},
		{
			pos = v(1092, 182),
			template = "decal_defense_flag",
			["editor.flip"] = 1,
			["editor.tag"] = 0
		},
		{
			pos = v(1092, 282),
			["editor.flip"] = 1,
			template = "decal_defense_flag"
		},
		{
			pos = v(778, 681),
			template = "decal_defense_flag",
			["editor.flip"] = 1,
			["editor.tag"] = 0
		},
		{
			pos = v(894, 681),
			["editor.flip"] = 1,
			template = "decal_defense_flag"
		},
		{
			template = "decal_graveyard_stage_214",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_214_armory",
			pos = v(579, 448)
		},
		{
			template = "decal_stage_214_armory_alert",
			pos = v(477, 454)
		},
		{
			template = "decal_stage_214_blacksmith",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_214_blacksmith_alert",
			pos = v(649, 271)
		},
		{
			pos = v(707, 67),
			["editor.flip"] = 0,
			template = "decal_stage_214_goat_skeleton"
		},
		{
			pos = v(1001, 157),
			["editor.flip"] = 0,
			template = "decal_stage_214_goat_skeleton"
		},
		{
			template = "decal_easter_egg_stage_214_goat_fall",
			pos = v(512, 384)
		},
		{
			pos = v(1047, 504),
			["editor.flip"] = 0,
			template = "decal_stage_214_goat_skeleton"
		},
		{
			pos = v(1074, 574),
			["editor.flip"] = 1,
			template = "decal_stage_214_goat_skeleton"
		},
		{
			pos = v(771, 108),
			["editor.flip"] = 1,
			template = "decal_stage_214_goat_skeleton"
		},
		{
			pos = v(1039, 144),
			["editor.flip"] = 1,
			template = "decal_stage_214_goat_skeleton"
		},
		{
			pos = v(1050, 562),
			["editor.flip"] = 0,
			template = "decal_stage_214_goat_skeleton"
		},
		{
			pos = v(622, 661),
			["editor.flip"] = 1,
			template = "decal_stage_214_goat_skeleton"
		},
		{
			template = "decal_stage_214_house",
			pos = v(119, 560)
		},
		{
			template = "decal_stage_214_house",
			pos = v(455, 640)
		},
		{
			template = "decal_stage_214_house",
			pos = v(224, 654)
		},
		{
			template = "decal_stage_214_house",
			pos = v(382, 655)
		},
		{
			template = "decal_stage_214_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_214_mask_10",
			pos = v(508, 384)
		},
		{
			template = "decal_stage_214_mask_2",
			pos = v(512, 531)
		},
		{
			template = "decal_stage_214_mask_3",
			pos = v(512, 461)
		},
		{
			template = "decal_stage_214_mask_4",
			pos = v(512, 429)
		},
		{
			template = "decal_stage_214_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_214_mask_6",
			pos = v(512, 84)
		},
		{
			template = "decal_stage_214_mask_7",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_214_mask_8",
			pos = v(512, 384)
		},
		{
			template = "decal_easter_egg_stage_214_delorean",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_214_mask11",
			pos = v(261, 672)
		},
		{
			template = "decal_stage_214_mask12",
			pos = v(243, 682)
		},
		{
			template = "decal_stage_214_smoke",
			pos = v(512, 384)
		},
		{
			["editor.r"] = -1.32645,
			["editor.path_id"] = 3,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			pos = v(476, 120)
		},
		{
			["editor.r"] = -1.32645,
			["editor.path_id"] = 4,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			pos = v(523, 120)
		},
		{
			["editor.r"] = 3.166027,
			["editor.path_id"] = 1,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			pos = v(-20, 444)
		},
		{
			["editor.r"] = 3.159046,
			["editor.path_id"] = 2,
			["editor.len"] = 130,
			template = "editor_wave_flag",
			pos = v(-20, 480)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(921, 381),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			["tower.holder_id"] = "12",
			template = "tower_holder_terrain_3_1",
			["tower.default_rally_pos"] = v(825, 445)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(484, 481),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			["tower.holder_id"] = "3",
			template = "tower_holder_terrain_3_1",
			["tower.default_rally_pos"] = v(581, 563.5)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(728, 486),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			["tower.holder_id"] = "8",
			template = "tower_holder_terrain_3_1",
			["tower.default_rally_pos"] = v(746, 577)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(153, 491),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			["tower.holder_id"] = "2",
			template = "tower_holder_terrain_3_1",
			["tower.default_rally_pos"] = v(219, 443)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(836, 519),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			["tower.holder_id"] = "11",
			template = "tower_holder_terrain_3_1",
			["tower.default_rally_pos"] = v(900, 476)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(524, 232),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			["tower.holder_id"] = "6",
			template = "tower_holder_terrain_3_2",
			["tower.default_rally_pos"] = v(429, 261)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(870, 243),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			["tower.holder_id"] = "10",
			template = "tower_holder_terrain_3_2",
			["tower.default_rally_pos"] = v(794, 185)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(372, 318),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			["tower.holder_id"] = "4",
			template = "tower_holder_terrain_3_2",
			["tower.default_rally_pos"] = v(454, 372)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(801, 320),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			["tower.holder_id"] = "9",
			template = "tower_holder_terrain_3_2",
			["tower.default_rally_pos"] = v(722, 390)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(150, 352),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			["tower.holder_id"] = "1",
			template = "tower_holder_terrain_3_2",
			["tower.default_rally_pos"] = v(102, 420)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(307, 395),
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			["tower.holder_id"] = "5",
			template = "tower_holder_terrain_3_2",
			["tower.default_rally_pos"] = v(371, 464)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "42",
			pos = v(638, 200),
			["tower.holder_id"] = "42",
			template = "tower_stage_214_blacksmith",
			["tower.default_rally_pos"] = v(644, 109)
		},
		{
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "46",
			pos = v(590, 418),
			["tower.holder_id"] = "46",
			template = "tower_stage_214_armory",
			["tower.default_rally_pos"] = v(576, 332),
			["barrack.rally_pos"] = v(576, 332)
		}
	},
	required_textures = {"go_stage214_bg", "go_stage214", "go_enemies_T3"},
	required_sounds = {"music_stage214", "enemies_T3", "stage_214", "terrain_3_common", "terrain_3_common_kr6"},
	locked_hero = false,
	unlock_towers = {"tower_alchemist"}
}
