return {
	required_templates = {"kr1.generations.kr6.templates.level_016_templates", "kr1.template_groups.controller_swamp"},
	["custom_spawn_pos"] = {{
		["pos"] = v(178, 630)
	}, {
		["pos"] = v(626, 134)
	}, {
		["pos"] = v(197, 572)
	}, {
		["pos"] = v(626, 238)
	}},
	["custom_start_pos"] = {
		["pos"] = v(450, 425),
		["zoom"] = 1.3
	},
	["entities_list"] = {
		{
			["max_delay"] = 13,
			["min_delay"] = 7,
			["only_on_preparation"] = true,
			["sounds"] = {"Terrain3Ambience"},
			["template"] = "background_sounds"
		},
		{
			["path_spawner_map"] = {
				[7] = 1,
				[8] = 1
			},
			["pos"] = v(0, 0),
			["template"] = "controller_swamp_bubbles"
		},
		{
			["pos"] = v(80, 150),
			["swamp_id"] = 1,
			["template"] = "controller_swamp_bubbles_spawner"
		},
		{
			["center_spawn"] = v(95, 145),
			["graveyard.spawn_pos"] = {v(50, 158), v(60, 123), v(76, 154), v(114, 145), v(90, 128), v(110, 168)},
			["pos"] = v(0, 0),
			["swamp_id"] = 1,
			["template"] = "controller_swamp_spawn_points"
		},
		{
			["path_spawner_map"] = {
				[7] = 1,
				[8] = 1
			},
			["pos"] = v(0, 0),
			["template"] = "controller_swamps"
		},
		{
			["pos"] = v(512, 384),
			["render.sprites[1].name"] = "Stage216_0001",
			["render.sprites[1].z"] = 1000,
			["template"] = "decal_background"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			["pos"] = v(626, 134),
			["template"] = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			["pos"] = v(178, 630),
			["template"] = "decal_defend_point"
		},
		{
			["editor.flip"] = 0,
			["pos"] = v(570, 134),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			["pos"] = v(690, 134),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			["pos"] = v(115, 630),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["pos"] = v(240, 630),
			["template"] = "decal_defense_flag"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_216_mask_1"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_216_mask_2"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_216_mask_3"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_216_mask_4"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_216_mask_5"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_216_mask_6"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_216_mask_7"
		},
		{
			["pos"] = v(420, 240),
			["template"] = "decal_easter_egg_stage_216_deku_sprout"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 4,
			["editor.r"] = -0.174533,
			["pos"] = v(1075, 250),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 6,
			["editor.r"] = 2.694788,
			["pos"] = v(-48, 318),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 1,
			["editor.r"] = -3.665191,
			["pos"] = v(-48, 363),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 3,
			["editor.r"] = 0.366519,
			["pos"] = v(1075, 460),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 5,
			["editor.r"] = 0.296706,
			["pos"] = v(1028, 471),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 2,
			["editor.r"] = 0.366519,
			["pos"] = v(1075, 501),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(738, 196),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(703, 278),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(513, 231),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(627, 234),
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(332, 240),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(265, 282),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(362, 304),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(363, 383),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(661, 338),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(601, 296),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(833, 353),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(804, 289),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(951, 353),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(956, 290),
			["tower.holder_id"] = "15",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "15"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(750, 411),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(769, 508),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(504, 441),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(544, 375),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(380, 442),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(276, 445),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(584, 497),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(674, 461),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(143, 512),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(249, 536),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(347, 570),
			["template"] = "tower_holder_terrain_3_5",
			["tower.default_rally_pos"] = v(368, 512),
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_5,
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(137, 323),
			["template"] = "tower_stage_216_treant_killer",
			["tower.bullets_zone_1"] = v(100, 264),
			["tower.bullets_zone_2"] = v(444, 381),
			["tower.bullets_zone_3"] = v(506, 544),
			["tower.bullets_zone_radius"] = 90,
			["tower.default_rally_pos"] = v(188, 262),
			["tower.holder_id"] = "1",
			["tower.tree_name"] = "tree_2",
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(962, 513),
			["render.sprites[2].flip_x"] = true,
			["template"] = "tower_stage_216_treant_killer",
			["tower.bullets_zone_1"] = v(795, 617),
			["tower.bullets_zone_2"] = v(642, 449),
			["tower.bullets_zone_3"] = v(889, 297),
			["tower.bullets_zone_radius"] = 90,
			["tower.default_rally_pos"] = v(905, 462),
			["tower.holder_id"] = "14",
			["tower.tree_name"] = "tree_1",
			["ui.nav_mesh_id"] = "14"
		}
	},
	["ignore_walk_backwards_paths"] = {7, 8},
	["invalid_path_ranges"] = {{
		["from"] = 92,
		["path_id"] = 2,
		["to"] = 114
	}},
	["level_mode_overrides"] = {
		[1] = {
			["locked_towers"] = {}
		},
		[2] = {},
		[3] = {
			["available_towers"] = {"tower_build_wildcat", "tower_build_tree"},
			["locked_towers"] = {}
		},
		[5] = {
			["comment"] = "SPELL RUSH MODE"
		},
		[6] = {
			["comment"] = "HERO PARTY MODE"
		},
		[7] = {
			["comment"] = "BLITZ MODE"
		},
		[8] = {
			["comment"] = "KR1 MODE",
			["max_upgrade_level"] = 5
		}
	},
	["level_terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
	["level_terrain_type"] = 5,
	["locked_hero"] = false,
	["max_upgrade_level"] = 6,
	["nav_mesh"] = {
		{3, 2},
		{
			[1] = 5,
			[4] = 1
		},
		{
			[1] = 4,
			[3] = 1
		},
		{8, 5, 1, 3},
		{7, 6, 2, 4},
		{
			[1] = 9,
			[3] = 2,
			[4] = 5
		},
		{
			[1] = 9,
			[3] = 5,
			[4] = 8
		},
		{11, 7, 4},
		{
			[1] = 12,
			[3] = 7,
			[4] = 10
		},
		{13, 9, 8, 11},
		{13, 10, 8},
		{
			[1] = 14,
			[3] = 9,
			[4] = 13
		},
		{15, 12, 10, 11},
		{
			[3] = 12,
			[4] = 15
		},
		{
			[2] = 14,
			[3] = 13
		}
	},
	["required_exoskeletons"] = {
		"old_treantDef",
		"old_treant_decalDef",
		"old_treant_hitDef",
		"old_treant_proyectileDef",
		"old_treant_tangleDef",
		"old_treant_tongueDef",
		"stg216_fog_aDef",
		"stg216_fog_bDef",
		"stg216_fog_cDef",
		"stg216_fog_dDef",
		"stg216_rider_fog_trailDef"
	},
	["required_sounds"] = {"music_stage216", "enemies_T3", "stage_216", "terrain_3_common", "terrain_3_common_kr6"},
	["required_textures"] = {"go_stage216_bg", "go_stage216", "go_enemies_T3"},
	unlock_towers = {"tower_tree"}
}
