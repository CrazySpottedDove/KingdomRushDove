return {
	required_templates = {"kr1.template_groups.decal_wisp_501", "kr1.generations.kr5.templates.level_004_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_deforest",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-68, 218)
	}, {
		pos = v(-68, 510)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(0, 360)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain1AmbienceSoundBirds"}
		},
		{
			template = "bush_ladder",
			["spawner.name"] = "trail1",
			["spawner.pi"] = 3,
			pos = v(593, 230)
		},
		{
			template = "bush_ladder",
			["spawner.name"] = "trail2",
			["spawner.pi"] = 1,
			pos = v(337, 493)
		},
		{
			template = "controller_stage_04_arboreans",
			pos = v(829, 120)
		},
		{
			template = "controller_stage_04_easteregg_sheepy",
			pos = v(585, 660)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage04_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 5,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 218)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 3,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 510)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 159)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 284)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 448)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 567)
		},
		{
			template = "decal_stage_04_arborean_center",
			pos = v(568, 410)
		},
		{
			template = "decal_stage_04_arborean_left",
			pos = v(-54, 618)
		},
		{
			template = "decal_stage_04_arborean_right",
			pos = v(1035, 593)
		},
		{
			template = "decal_stage_04_easteregg_sheepy_old_man",
			pos = v(540, 660)
		},
		{
			template = "decal_stage_04_easteregg_sheepy_sheepy",
			pos = v(585, 660)
		},
		{
			template = "decal_stage_04_elder_rune",
			["editor.game_mode"] = 1,
			pos = v(1004, 228)
		},
		{
			template = "decal_stage_04_elder_rune_static",
			["editor.game_mode"] = 2,
			pos = v(837, 202)
		},
		{
			template = "decal_stage_04_elder_rune_static",
			["editor.game_mode"] = 3,
			pos = v(837, 202)
		},
		{
			template = "decal_stage_04_mask_tunnel",
			pos = v(969, 607)
		},
		{
			template = "decal_stage_04_waterfall",
			pos = v(1114, 589)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(1131, 46),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(134, 61),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(1009, 70),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(352, 71),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(1160, 127),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(232, 139),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(1015, 159),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(1122, 162),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(-151, 325),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(-129, 370),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(545, 381),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(690, 430),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(646, 464),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(1146, 477),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(1168, 525),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(1057, 591),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(1166, 635),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(1084, 661),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(154, 667),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(-82, 671),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(-60, 706),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(-35, 727),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(51, 730),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_501",
			["render.sprites[1].r"] = 0,
			pos = v(532, 736),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -5.884182e-15,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1070, 328)
		},
		{
			["editor.r"] = -5.884182e-15,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1070, 371)
		},
		{
			["editor.r"] = 0.698132,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(866, 649)
		},
		{
			["editor.r"] = 0.698132,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(826, 668)
		},
		{
			load_file = "level_004_heroic_spawner",
			template = "mega_spawner",
			["editor.game_mode"] = 2
		},
		{
			load_file = "level_004_iron_spawner",
			template = "mega_spawner",
			["editor.game_mode"] = 3
		},
		{
			load_file = "level_004_spawner",
			template = "mega_spawner",
			["editor.game_mode"] = 1
		},
		{
			template = "stage_04_mask_bottom",
			pos = v(512, 384)
		},
		{
			template = "stage_04_mask_bridge_center_back",
			pos = v(512, 384)
		},
		{
			template = "stage_04_mask_bridge_center_front",
			pos = v(512, 384)
		},
		{
			template = "stage_04_mask_bridge_left_back",
			pos = v(512, 382)
		},
		{
			template = "stage_04_mask_bridge_left_front",
			pos = v(512, 384)
		},
		{
			template = "stage_04_mask_bridge_right_back",
			pos = v(512, 384)
		},
		{
			template = "stage_04_mask_bridge_right_front",
			pos = v(512, 384)
		},
		{
			template = "stage_04_mask_top",
			pos = v(512, 384)
		},
		{
			template = "stage_4_arborean_vine",
			pos = v(438, 737)
		},
		{
			template = "stage_4_leaf_anim",
			["render.sprites[1].r"] = 0,
			pos = v(150, 221),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "stage_4_leaf_anim",
			["render.sprites[1].r"] = 0,
			pos = v(-73, 302),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "stage_4_leaf_anim",
			["render.sprites[1].r"] = 0,
			pos = v(750, 473),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "stage_4_leaf_anim",
			["render.sprites[1].r"] = 0,
			pos = v(1147, 572),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "stage_4_leaf_anim",
			["render.sprites[1].r"] = 0,
			pos = v(973, 603),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "stage_4_leaf_anim",
			["render.sprites[1].r"] = 0,
			pos = v(141, 627),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "stage_4_leaf_anim",
			["render.sprites[1].r"] = 0,
			pos = v(383, 738),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_arborean_sentinels",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(217, 346),
			["tower.default_rally_pos"] = v(204, 289)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_arborean_sentinels",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(790, 386),
			["tower.default_rally_pos"] = v(894, 395)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(294, 196),
			["tower.default_rally_pos"] = v(372, 248)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(499, 265),
			["tower.default_rally_pos"] = v(458, 210)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(940, 267),
			["tower.default_rally_pos"] = v(879, 317)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(728, 288),
			["tower.default_rally_pos"] = v(785, 242)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(119, 341),
			["tower.default_rally_pos"] = v(95, 278)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(324, 341),
			["tower.default_rally_pos"] = v(307, 436)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(493, 456),
			["tower.default_rally_pos"] = v(417, 509)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(152, 478),
			["tower.default_rally_pos"] = v(130, 425)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(270, 482),
			["tower.default_rally_pos"] = v(242, 423)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(596, 508),
			["tower.default_rally_pos"] = v(550, 584)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(738, 508),
			["tower.default_rally_pos"] = v(788, 591)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_deforest",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(922, 552),
			["tower.default_rally_pos"] = v(851, 499)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		available_towers = {"tower_build_tricannon", "tower_build_ballista"}
	}},
	nav_mesh = {
		{3, 2},
		{4, nil, nil, 1},
		{6, 4, 1, 5},
		{7, nil, 2, 6},
		{8, 6, 3},
		{8, 4, 3, 5},
		{9, nil, 4, 8},
		{10, 7, 5},
		{11, nil, 7, 8},
		{14, 12, 8},
		{13, nil, 9, 12},
		{nil, 11, nil, 10},
		{
			[3] = 11,
			[4] = 14
		},
		{nil, 13, 10}
	},
	required_exoskeletons = {"elevator_cosoDef", "elevator_explosionDef", "elevatorDef"},
	required_sounds = {"music_stage104", "enemies_sea_of_trees", "stage_04", "terrain_1_common"},
	required_textures = {"go_enemies_sea_of_trees", "go_stage104_bg", "go_stage104", "go_stages_sea_of_trees"},
	unlock_towers = {"tower_royal_archers_lvl4", "tower_arcane_wizard_lvl4", "tower_tricannon_lvl4", "tower_paladin_covenant_lvl4"}
}
