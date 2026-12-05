return {
	required_templates = {"kr1.template_groups.decal_terrain_2", "kr1.generations.kr5.templates.level_007_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_temple",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(710, 76)
	}, {
		pos = v(1070, 327)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(670, 275)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain2AmbienceSoundBats", "Terrain2AmbienceSoundWind"}
		},
		{
			template = "controller_stage_07_crows",
			pos = v(-12, 202)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage07_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(710, 76)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 9,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(1070, 327)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(636, 76)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(787, 76)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(1092, 256)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(1048, 392)
		},
		{
			template = "decal_stage_07_cave_mask_smoke",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_07_crow_clickable_1",
			pos = v(-12, 202)
		},
		{
			template = "decal_stage_07_crow_clickable_2",
			pos = v(16, 214)
		},
		{
			template = "decal_stage_07_crow_clickable_3",
			pos = v(98, 153)
		},
		{
			template = "decal_stage_07_crow_clickable_4",
			pos = v(23, 577)
		},
		{
			template = "decal_stage_07_crow_clickable_5",
			pos = v(562, 664)
		},
		{
			template = "decal_stage_07_dust",
			pos = v(170, 416)
		},
		{
			template = "decal_stage_07_dust",
			pos = v(63, 437)
		},
		{
			template = "decal_stage_07_fire",
			pos = v(-188, 768)
		},
		{
			template = "decal_stage_07_fireMask",
			pos = v(-187, 775)
		},
		{
			template = "decal_stage_07_mask",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_07_temple",
			pos = v(-190, 768)
		},
		{
			template = "decal_stage_07_temple_mask",
			pos = v(-190.4, 768)
		},
		{
			template = "decal_stage_07_witcher_easter_egg",
			pos = v(512, 384)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(108, 2)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(976, 11)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(513, 504)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(1030, 509)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(1012, -72)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(13, -44)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(174, 7)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(-210, 475)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(507, 510)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(1027, 519)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(1003, 701)
		},
		{
			["editor.r"] = 3.146829,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(-60, 308)
		},
		{
			["editor.r"] = 3.146829,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(-60, 356)
		},
		{
			["editor.r"] = 2.157227,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(776, 696)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(208, 182),
			["tower.default_rally_pos"] = v(260, 280)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(732, 190),
			["tower.default_rally_pos"] = v(636, 148)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(834, 352),
			["tower.default_rally_pos"] = v(836, 288)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(330, 190),
			["tower.default_rally_pos"] = v(418, 252)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(864, 190),
			["tower.default_rally_pos"] = v(880, 280)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(98, 220),
			["tower.default_rally_pos"] = v(170, 292)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(621, 241),
			["tower.default_rally_pos"] = v(546, 168)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(514, 287),
			["tower.default_rally_pos"] = v(435, 357)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(258, 350),
			["tower.default_rally_pos"] = v(300, 288)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(942, 354),
			["tower.default_rally_pos"] = v(942, 286)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(732, 386),
			["tower.default_rally_pos"] = v(708, 306)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(542, 454),
			["tower.default_rally_pos"] = v(574, 374)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(864, 454),
			["tower.default_rally_pos"] = v(774, 524)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(732, 580),
			["tower.default_rally_pos"] = v(714, 494)
		}
	},
	ignore_walk_backwards_paths = {4, 5, 6, 7},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		available_towers = {"tower_build_ballista", "tower_build_paladin_covenant"},
		locked_towers = {"tower_build_royal_archers", "tower_build_arcane_wizard", "tower_build_tricannon", "tower_build_arborean_emissary", "tower_build_demon_pit", "tower_build_elven_stargazers", "tower_build_rocket_gunners", "tower_build_necromancer"}
	}},
	nav_mesh = {
		{2, 3},
		{4, 3, 1},
		{5, nil, 1, 2},
		{5, 3, 2},
		{7, 6, 3},
		{9, 8, 3, 5},
		{10, 9, 5},
		{12, nil, 6, 9},
		{11, 8, 6, 10},
		{13, 9, 7},
		{14, 12, 9, 13},
		{14, 8, 9, 11},
		{14, 11, 10},
		{nil, 12, 11, 13}
	},
	required_exoskeletons = {
		"fireDef",
		"fire_maskDef",
		"templeDef",
		"temple_maskDef",
		"stage_7_crow1Def",
		"stage_7_crow2Def",
		"stage_7_crow3Def",
		"stage_7_crow4Def",
		"stage_7_crow5Def",
		"the_witcherDef",
		"t2_dustDef",
		"t2_smokeDef"
	},
	required_sounds = {"stage_07", "music_stage107", "enemies_terrain_2", "terrain_2_common"},
	required_textures = {"go_enemies_terrain_2", "go_stage107_bg", "go_stage107", "go_stages_terrain2"},
	unlock_towers = {"tower_demon_pit_lvl4", "tower_barrel_lvl4"}
}
