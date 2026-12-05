return {
	required_templates = {"kr1.generations.kr5.templates.level_020_templates", "kr1.template_groups.decal_stage_02", "kr1.template_groups.decal_wisp_501", "kr1.template_groups.decal_arborean_baby_clickeable"},
	locked_hero = false,
	level_terrain_style = "tower_holder_forest",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-68, 435)
	}, {
		pos = v(287, 600)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(373, 472)
	},
	entities_list = {
		{
			template = "decal_arborean_baby_clickeable",
			pos = v(71, 249)
		},
		{
			template = "decal_arborean_baby_clickeable",
			pos = v(-48, 576)
		},
		{
			template = "decal_arborean_baby_clickeable",
			["render.sprites[1].flip_x"] = true,
			pos = v(100, 650)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage20_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 433)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(255, 668)
		},
		{
			["editor.flip"] = -1,
			template = "decal_defense_flag",
			pos = v(-68, 370)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 498)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(161, 658)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(342, 658)
		},
		{
			template = "decal_stage20_ruperto_easter_egg",
			level_index = 0,
			pos = v(117, 610)
		},
		{
			["delayed_play.min_delay"] = 10,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_02_butterfly_1",
			["delayed_play.max_delay"] = 30,
			pos = v(39, -28),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 15,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_02_butterfly_2",
			["delayed_play.max_delay"] = 35,
			pos = v(238, 374),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 12,
			["render.sprites[1].r"] = 0,
			template = "decal_stage_02_butterfly_3",
			["delayed_play.max_delay"] = 32,
			pos = v(-229, 380),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_stage_02_wisps",
			pos = v(-250, 53)
		},
		{
			template = "decal_stage_02_wisps",
			pos = v(-125, 409)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = -0.663225,
			pos = v(110, 212),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(-103, 224),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(200, 314),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(-164, 422),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(98, 574),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(-190, 633),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(537, 72)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(588, 89)
		},
		{
			["editor.r"] = -0.122173,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1143, 257)
		},
		{
			["editor.r"] = -0.122173,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1143, 308)
		},
		{
			["editor.r"] = -0.139626,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1140, 466)
		},
		{
			["editor.r"] = -0.139626,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1140, 515)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_arborean_sentinels",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(680, 265),
			["tower.default_rally_pos"] = v(703, 342)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_arborean_sentinels",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "24",
			pos = v(328, 293),
			["tower.default_rally_pos"] = v(426, 334)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_arborean_sentinels",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(213, 527),
			["tower.default_rally_pos"] = v(230, 470)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_arborean_sentinels",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "3",
			pos = v(213, 527),
			["tower.default_rally_pos"] = v(230, 470)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_arborean_sentinels",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "23",
			pos = v(540, 586),
			["tower.default_rally_pos"] = v(540, 516)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(481, 239),
			["tower.default_rally_pos"] = v(553, 290)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_forest",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(680, 265),
			["tower.default_rally_pos"] = v(703, 342)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_forest",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(680, 265),
			["tower.default_rally_pos"] = v(703, 342)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(45, 332),
			["tower.default_rally_pos"] = v(40, 413)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_forest",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(281, 384),
			["tower.default_rally_pos"] = v(362, 461)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_forest",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "1",
			pos = v(281, 384),
			["tower.default_rally_pos"] = v(362, 461)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(807, 391),
			["tower.default_rally_pos"] = v(759, 476)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(629, 405),
			["tower.default_rally_pos"] = v(607, 342)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_forest",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "3",
			pos = v(215, 519),
			["tower.default_rally_pos"] = v(230, 470)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(818, 540),
			["tower.default_rally_pos"] = v(878, 479)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(667, 555),
			["tower.default_rally_pos"] = v(666, 496)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_forest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(410, 559),
			["tower.default_rally_pos"] = v(320, 532)
		},
		{
			["tower.holder_id"] = "24",
			["tower.spawn_path_index"] = 3,
			template = "tower_stage_20_arborean_barrack",
			["editor.game_mode"] = 1,
			["tower.spawn_node_index"] = 115,
			["ui.nav_mesh_id"] = "24",
			pos = v(328, 293),
			["tower.default_rally_pos"] = v(426, 334)
		},
		{
			["tower.holder_id"] = "24",
			["tower.spawn_path_index"] = 3,
			template = "tower_stage_20_arborean_barrack",
			["editor.game_mode"] = 2,
			["tower.spawn_node_index"] = 115,
			["ui.nav_mesh_id"] = "24",
			pos = v(328, 293),
			["tower.default_rally_pos"] = v(426, 334)
		},
		{
			["tower.holder_id"] = "23",
			["tower.spawn_path_index"] = 1,
			template = "tower_stage_20_arborean_barrack",
			["editor.game_mode"] = 1,
			["tower.spawn_node_index"] = 101,
			["ui.nav_mesh_id"] = "23",
			pos = v(540, 586),
			["tower.default_rally_pos"] = v(540, 516)
		},
		{
			["tower.holder_id"] = "23",
			["tower.spawn_path_index"] = 1,
			template = "tower_stage_20_arborean_barrack",
			["editor.game_mode"] = 2,
			["tower.spawn_node_index"] = 101,
			["ui.nav_mesh_id"] = "23",
			pos = v(540, 586),
			["tower.default_rally_pos"] = v(540, 516)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_stage_20_arborean_honey",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(685, 255),
			["tower.default_rally_pos"] = v(703, 342)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_stage_20_arborean_honey",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "1",
			pos = v(281, 384),
			["tower.default_rally_pos"] = v(362, 461)
		},
		{
			["tower.holder_id"] = "25",
			["ui.nav_mesh_id"] = "25",
			template = "tower_stage_20_arborean_honey",
			["editor.game_mode"] = 1,
			pos = v(500, 405),
			["tower.default_rally_pos"] = v(500, 350)
		},
		{
			["tower.holder_id"] = "25",
			["ui.nav_mesh_id"] = "25",
			template = "tower_stage_20_arborean_honey",
			["editor.game_mode"] = 2,
			pos = v(500, 405),
			["tower.default_rally_pos"] = v(500, 350)
		},
		{
			["tower.holder_id"] = "26",
			["ui.nav_mesh_id"] = "26",
			template = "tower_stage_20_arborean_honey",
			["editor.game_mode"] = 2,
			pos = v(75, 489),
			["tower.default_rally_pos"] = v(113, 420)
		},
		{
			["tower.holder_id"] = "27",
			["tower.payload_entity"] = "stage_20_arborean_oldtree_tree_2",
			template = "tower_stage_20_arborean_oldtree",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "27",
			pos = v(503, 405),
			["tower.default_rally_pos"] = v(500, 350)
		},
		{
			["tower.holder_id"] = "26",
			["ui.nav_mesh_id"] = "26",
			template = "tower_stage_20_arborean_oldtree",
			["editor.game_mode"] = 1,
			pos = v(65, 499),
			["tower.default_rally_pos"] = v(113, 420)
		},
		{
			["tower.holder_id"] = "26",
			["ui.nav_mesh_id"] = "26",
			template = "tower_stage_20_arborean_oldtree",
			["editor.game_mode"] = 3,
			pos = v(65, 499),
			["tower.default_rally_pos"] = v(113, 420)
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_sand", "tower_build_necromancer"},
		locked_towers = {
			"tower_build_arborean_emissary",
			"tower_build_ballista",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_demon_pit",
			"tower_build_elven_stargazers",
			"tower_build_rocket_gunners",
			"tower_build_arcane_wizard",
			"tower_build_barrel",
			"tower_build_royal_archers",
			"tower_build_ray",
			"tower_build_ghost"
		},
		nav_mesh = {
			{27, 3, 4, 24},
			{8, 7, 6},
			{5, nil, 26, 1},
			{1, 26},
			{23, nil, 3, 27},
			{9, 27, 24},
			{8, 11, 27, 9},
			{nil, 12, 7, 9},
			{2, 7, 6},
			[11] = {12, nil, 23, 7},
			[12] = {
				[3] = 11,
				[4] = 8
			},
			[23] = {11, nil, 5, 27},
			[24] = {6, 1, 4},
			[26] = {3, nil, nil, 4},
			[27] = {7, 23, 1, 6}
		}
	}},
	nav_mesh = {
		{25, 3, 4, 24},
		[3] = {5, nil, 26, 1},
		[4] = {1, 26},
		[5] = {23, nil, 3, 25},
		[6] = {9, 25, 24},
		[7] = {8, 11, 25, 9},
		[8] = {nil, 12, 7, 9},
		[9] = {8, 7, 6},
		[11] = {12, nil, 23, 7},
		[12] = {
			[3] = 11,
			[4] = 8
		},
		[23] = {11, nil, 5, 25},
		[24] = {6, 1, 4},
		[25] = {7, 23, 1, 6},
		[26] = {3, nil, nil, 4}
	},
	required_exoskeletons = {
		"stage_2_butterfly_2Def",
		"stage_2_butterfly_3Def",
		"stage_2_wisps_1Def",
		"stage_2_butterfly_1Def",
		"stage_2_wisps_2Def",
		"arborean_hitDef",
		"arborean_oldDef",
		"arborean_projectileDef",
		"arborean_smoke_trailDef",
		"arborean_treeDef",
		"arborean_woodDef",
		"arborean_oldDef",
		"Tank_crocs_animationsDef",
		"Fx_Shaman_BlocktowerDef"
	},
	required_sounds = {"music_stage120", "enemies_terrain_crocs", "stage_20", "stage_04"},
	required_textures = {"go_stage120_bg", "go_stage120", "go_enemies_terrain_5", "go_stage104"},
	unlock_towers = {"tower_hermit_toad_lvl4"}
}
