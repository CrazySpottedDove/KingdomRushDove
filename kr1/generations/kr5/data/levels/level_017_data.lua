return {
	required_templates = {"kr1.generations.kr5.templates.level_017_templates", "kr1.template_groups.decal_terrain_4"},
	locked_hero = false,
	level_terrain_style = "tower_holder_anger",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(720, 113)
	}, {
		pos = v(-68, 335)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(340, 300)
	},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage17_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(720, 113)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 335)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(650, 89)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(779, 131)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 268)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 392)
		},
		{
			template = "decal_stage_17_bubbles",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_17_bubbles_water",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_17_hidden_path_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_17_hidden_path_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_17_hidden_path_unlock_soulcaller",
			pos = v(599, 379)
		},
		{
			template = "decal_stage_17_hidden_path_unlock_soulcaller",
			pos = v(539, 634)
		},
		{
			template = "decal_stage_17_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_17_tree_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_17_tree_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_17_tree_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_17_tree_4",
			pos = v(512, 384)
		},
		{
			template = "decal_terrain_4_cheshire_cat_easter_egg",
			level_index = 0,
			pos = v(164, 500)
		},
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain4AmbienceSoundWind"}
		},
		{
			["editor.r"] = 3.38618e-15,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(1090, 282)
		},
		{
			["editor.r"] = 0.034907,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(1091, 562)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(1091, 608)
		},
		{
			["editor.r"] = 1.396263,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 160,
			pos = v(438, 660)
		},
		{
			["editor.r"] = 1.396263,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 160,
			pos = v(482, 660)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(431, 214),
			["tower.default_rally_pos"] = v(484, 276)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(690, 246),
			["tower.default_rally_pos"] = v(610, 195)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(98, 248),
			["tower.default_rally_pos"] = v(121, 328)
		},
		{
			["tower.holder_id"] = "16",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "16",
			pos = v(902, 260),
			["tower.default_rally_pos"] = v(915, 341)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "15",
			pos = v(794, 265),
			["tower.default_rally_pos"] = v(697, 342)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_anger",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(527, 334),
			["tower.default_rally_pos"] = v(593, 289)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_anger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "12",
			pos = v(527, 334),
			["tower.default_rally_pos"] = v(593, 289)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_anger",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "12",
			pos = v(527, 334),
			["tower.default_rally_pos"] = v(593, 289)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(216, 372),
			["tower.default_rally_pos"] = v(258, 295)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(330, 372),
			["tower.default_rally_pos"] = v(390, 322)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_anger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "11",
			pos = v(520, 412),
			["tower.default_rally_pos"] = v(427, 396)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_anger",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(706, 416),
			["tower.default_rally_pos"] = v(726, 502)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_anger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "10",
			pos = v(706, 416),
			["tower.default_rally_pos"] = v(726, 502)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_anger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(838, 420),
			["tower.default_rally_pos"] = v(813, 353)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_anger",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(838, 420),
			["tower.default_rally_pos"] = v(813, 353)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(466, 494),
			["tower.default_rally_pos"] = v(434, 581)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_anger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(292, 570),
			["tower.default_rally_pos"] = v(366, 525)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(712, 570),
			["tower.default_rally_pos"] = v(638, 520)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(826, 596),
			["tower.default_rally_pos"] = v(822, 523)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_anger",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(610, 598),
			["tower.default_rally_pos"] = v(543, 562)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_anger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "6",
			pos = v(604, 602),
			["tower.default_rally_pos"] = v(543, 562)
		},
		{
			["tower.holder_id"] = "11",
			["corruption_kr5.spawn_path"] = 4,
			["editor.game_mode"] = 1,
			template = "tower_stage_17_weirdwood",
			["ui.nav_mesh_id"] = "11",
			pos = v(520, 412),
			["tower.default_rally_pos"] = v(427, 396)
		},
		{
			["tower.holder_id"] = "11",
			["corruption_kr5.spawn_path"] = 3,
			["editor.game_mode"] = 3,
			template = "tower_stage_17_weirdwood",
			["ui.nav_mesh_id"] = "11",
			pos = v(520, 412),
			["tower.default_rally_pos"] = v(427, 396)
		},
		{
			["tower.holder_id"] = "10",
			["corruption_kr5.spawn_path"] = 2,
			["editor.game_mode"] = 3,
			template = "tower_stage_17_weirdwood",
			["ui.nav_mesh_id"] = "10",
			pos = v(706, 416),
			["tower.default_rally_pos"] = v(726, 502)
		},
		{
			["tower.holder_id"] = "9",
			["corruption_kr5.spawn_path"] = 2,
			["editor.game_mode"] = 1,
			template = "tower_stage_17_weirdwood",
			["ui.nav_mesh_id"] = "9",
			pos = v(838, 420),
			["tower.default_rally_pos"] = v(813, 353)
		},
		{
			["tower.holder_id"] = "4",
			["corruption_kr5.spawn_path"] = 4,
			["editor.game_mode"] = 1,
			template = "tower_stage_17_weirdwood",
			["ui.nav_mesh_id"] = "4",
			pos = v(292, 570),
			["tower.default_rally_pos"] = v(366, 525)
		},
		{
			["tower.holder_id"] = "4",
			["corruption_kr5.spawn_path"] = 4,
			["editor.game_mode"] = 3,
			template = "tower_stage_17_weirdwood",
			["ui.nav_mesh_id"] = "4",
			pos = v(292, 570),
			["tower.default_rally_pos"] = v(366, 525)
		},
		{
			["tower.holder_id"] = "6",
			["corruption_kr5.spawn_path"] = 1,
			["editor.game_mode"] = 3,
			template = "tower_stage_17_weirdwood",
			["ui.nav_mesh_id"] = "6",
			pos = v(604, 602),
			["tower.default_rally_pos"] = v(543, 562)
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_rocket_gunners", "tower_build_demon_pit"},
		locked_towers = {"tower_build_arcane_wizard", "tower_build_paladin_covenant", "tower_build_tricannon", "tower_build_arborean_emissary", "tower_build_elven_stargazers", "tower_build_necromancer", "tower_build_barrel", "tower_build_ghost", "tower_build_ray", "tower_build_royal_archers"}
	}},
	nav_mesh = {
		{13, 2},
		{3, 4, 1, 1},
		{11, 4, 2, 13},
		{5, nil, nil, 3},
		{6, nil, 4, 11},
		{7, nil, 5, 11},
		{8, nil, 6, 10},
		{
			[3] = 7,
			[4] = 9
		},
		{nil, 8, 10, 16},
		{9, 7, 11, 14},
		{10, 5, 3, 12},
		{14, 11, 3, 13},
		{14, 12, 1},
		{15, 10, 13},
		{16, 10, 14},
		{
			[2] = 9,
			[3] = 15
		}
	},
	required_exoskeletons = {
		"hidden_path_01Def",
		"hidden_path_02Def",
		"tower_treeDef",
		"tower_tree_explosion_decalDef",
		"tower_tree_leaflessFXDef",
		"tower_tree_projectileDef",
		"tower_tree_projectile_explosionDef",
		"tower_tree_transformationFXDef",
		"stage_17_bubblesDef",
		"stage_17_bubbles_waterDef",
		"stage_17_tree_1Def",
		"stage_17_tree_2Def",
		"stage_17_tree_3Def",
		"stage_17_tree_4Def"
	},
	required_sounds = {"music_stage117", "stage_17", "terrain_4_common", "enemies_terrain_4"},
	required_textures = {"go_enemies_terrain_4", "go_stage117_bg", "go_stage117", "go_stages_terrain4"},
	unlock_towers = {"tower_dark_elf_lvl4"}
}
