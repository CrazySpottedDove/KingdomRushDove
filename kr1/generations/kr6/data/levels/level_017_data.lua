return {
	required_templates = {"kr1.generations.kr6.templates.level_017_templates"},
	locked_hero = false,
	level_terrain_type = 5,
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_3_2,
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-72, 414)
	}, {
		pos = v(-72, 264)
	}, {
		pos = v(28.3, 413)
	}, {
		pos = v(15.3, 265)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(0, 384)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain3Ambience"}
		},
		{
			template = "controller_stage_217_castle_paladins",
			default_rally_pos = v(509, 428),
			pos = v(510, 542)
		},
		{
			template = "controller_stage_217_duel"
		},
		{
			template = "controller_stage_217_slayers",
			pos = v(510, 542)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage217_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-72, 264)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-72, 414)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-72, 208)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-72, 324)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-72, 365)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-72, 466)
		},
		{
			template = "decal_stage_217_banners",
			pos = v(514, 385)
		},
		{
			template = "decal_stage_217_blacksmith",
			pos = v(524, 388)
		},
		{
			template = "decal_stage_217_bonfire",
			pos = v(704, 112)
		},
		{
			template = "decal_stage_217_bonfire",
			pos = v(942, 115)
		},
		{
			template = "decal_stage_217_bonfire",
			pos = v(984, 406)
		},
		{
			template = "decal_stage_217_bonfire",
			pos = v(913, 601)
		},
		{
			template = "decal_stage_217_bonfire_interactable",
			pos = v(174, 169)
		},
		{
			template = "decal_stage_217_duel",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_217_lady",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_217_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_217_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_217_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_217_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_217_mask_6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_217_mask_8",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_217_welders",
			pos = v(512, 384)
		},
		{
			["editor.r"] = -1.343904,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(471, 114)
		},
		{
			["editor.r"] = -3.567285e-14,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1080, 292)
		},
		{
			["editor.r"] = 1.743744e-14,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1080, 332)
		},
		{
			["editor.r"] = -6.933343e-14,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1080, 468)
		},
		{
			["editor.r"] = 0.006981,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1080, 508)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(524, 270),
			["tower.default_rally_pos"] = v(515, 186)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "11",
			pos = v(524, 270),
			["tower.default_rally_pos"] = v(515, 186)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "11",
			pos = v(524, 270),
			["tower.default_rally_pos"] = v(515, 186)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "11",
			pos = v(524, 270),
			["tower.default_rally_pos"] = v(515, 186)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "11",
			pos = v(524, 270),
			["tower.default_rally_pos"] = v(515, 186)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(142, 332),
			["tower.default_rally_pos"] = v(170, 264)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(142, 332),
			["tower.default_rally_pos"] = v(170, 264)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "4",
			pos = v(142, 332),
			["tower.default_rally_pos"] = v(170, 264)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "4",
			pos = v(142, 332),
			["tower.default_rally_pos"] = v(170, 264)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "4",
			pos = v(142, 332),
			["tower.default_rally_pos"] = v(170, 264)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "6",
			pos = v(460, 332),
			["tower.default_rally_pos"] = v(415, 422)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(580, 333),
			["tower.default_rally_pos"] = v(606, 420)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_6,
			template = "tower_holder_blocked_terrain_3_6",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(270, 378),
			["tower.default_rally_pos"] = v(265, 303)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_7,
			template = "tower_holder_blocked_terrain_3_7",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(892, 544),
			["tower.default_rally_pos"] = v(846, 480)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_7,
			template = "tower_holder_blocked_terrain_3_7",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(892, 544),
			["tower.default_rally_pos"] = v(846, 480)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_7,
			template = "tower_holder_blocked_terrain_3_7",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "2",
			pos = v(892, 544),
			["tower.default_rally_pos"] = v(846, 480)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_7,
			template = "tower_holder_blocked_terrain_3_7",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "2",
			pos = v(892, 544),
			["tower.default_rally_pos"] = v(846, 480)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_7,
			template = "tower_holder_blocked_terrain_3_7",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "2",
			pos = v(892, 544),
			["tower.default_rally_pos"] = v(846, 480)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(302, 212),
			["tower.default_rally_pos"] = v(383, 262)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "11",
			pos = v(524, 270),
			["tower.default_rally_pos"] = v(515, 186)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(25, 332),
			["tower.default_rally_pos"] = v(70, 407)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "4",
			pos = v(142, 332),
			["tower.default_rally_pos"] = v(170, 264)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(460, 332),
			["tower.default_rally_pos"] = v(415, 422)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "6",
			pos = v(460, 332),
			["tower.default_rally_pos"] = v(415, 422)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "6",
			pos = v(460, 332),
			["tower.default_rally_pos"] = v(415, 422)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "6",
			pos = v(460, 332),
			["tower.default_rally_pos"] = v(415, 422)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "6",
			pos = v(460, 332),
			["tower.default_rally_pos"] = v(415, 422)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(580, 333),
			["tower.default_rally_pos"] = v(606, 420)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(580, 333),
			["tower.default_rally_pos"] = v(606, 420)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "7",
			pos = v(580, 333),
			["tower.default_rally_pos"] = v(606, 420)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "7",
			pos = v(580, 333),
			["tower.default_rally_pos"] = v(606, 420)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "7",
			pos = v(580, 333),
			["tower.default_rally_pos"] = v(606, 420)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(270, 378),
			["tower.default_rally_pos"] = v(265, 303)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(270, 378),
			["tower.default_rally_pos"] = v(265, 303)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "5",
			pos = v(270, 378),
			["tower.default_rally_pos"] = v(265, 303)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "5",
			pos = v(270, 378),
			["tower.default_rally_pos"] = v(265, 303)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_2,
			template = "tower_holder_terrain_3_2",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "5",
			pos = v(270, 378),
			["tower.default_rally_pos"] = v(265, 303)
		},
		{
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_4,
			template = "tower_holder_terrain_3_4",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(576, 110),
			["tower.default_rally_pos"] = v(481, 191)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_4,
			template = "tower_holder_terrain_3_4",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(718, 177),
			["tower.default_rally_pos"] = v(641, 248)
		},
		{
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_4,
			template = "tower_holder_terrain_3_4",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(820, 218),
			["tower.default_rally_pos"] = v(837, 299)
		},
		{
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_4,
			template = "tower_holder_terrain_3_4",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(784, 385),
			["tower.default_rally_pos"] = v(749, 475)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_4,
			template = "tower_holder_terrain_3_4",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(890, 385),
			["tower.default_rally_pos"] = v(950, 313)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_4,
			template = "tower_holder_terrain_3_4",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(892, 544),
			["tower.default_rally_pos"] = v(846, 480)
		},
		{
			["tower.holder_id"] = "54",
			["ui.nav_mesh_id"] = "54",
			template = "tower_stage_217_joust",
			["editor.game_mode"] = 0,
			pos = v(14, 516),
			["tower.default_rally_pos"] = v(120, 529)
		},
		{
			["tunnel.name"] = "1",
			["tunnel.place_pi"] = 7,
			template = "tunnel_stage_217",
			untargetable_distance = 3,
			["tunnel.pick_pi"] = 6,
			pos = v(377, 428)
		}
	},
	ignore_walk_backwards_paths = {7},
	invalid_path_ranges = {{
		from = 65,
		to = 100,
		path_id = 6
	}},
	level_mode_overrides = {
		{
			locked_towers = {}
		},
		{
			max_upgrade_level = 5
		},
		{
			available_towers = {"tower_build_knights", "tower_build_ranger"},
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
			comment = "KR1 MODE",
			max_upgrade_level = 5
		}
	},
	nav_mesh = {
		[2] = {
			[4] = 9
		},
		[3] = {4, 54},
		[4] = {5, 54, 3, 10},
		[5] = {6, nil, 4, 10},
		[6] = {7, nil, 5, 11},
		[7] = {8, nil, 6, 11},
		[8] = {9, 2, 7, 13},
		[9] = {nil, 2, 8, 13},
		[10] = {11, 5, 4},
		[11] = {12, 7, 10, 14},
		[12] = {13, 8, 14},
		[13] = {nil, 9, 12},
		[14] = {12, nil, 10},
		[54] = {
			[4] = 3
		}
	},
	required_exoskeletons = {"banner_stage_217Def", "blacksmith_stage_217Def", "bonfire_stage_217Def", "dark_welderDef", "justa_stage_217Def", "clash_stage_217Def", "groupie_justaDef", "justa_win_coinsDef"},
	required_sounds = {"music_stage217", "enemies_T3", "stage_217", "terrain_3_common", "terrain_3_common_kr6"},
	required_textures = {"go_stage217_bg", "go_stage217", "go_enemies_T3"},
	unlock_towers = {"tower_light_priestess"}
}
