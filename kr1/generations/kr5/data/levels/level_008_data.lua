return {
	required_templates = {"kr1.generations.kr5.templates.level_008_templates", "kr1.template_groups.decal_terrain_2"},
	locked_hero = false,
	level_terrain_style = "tower_holder_temple",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(519, 92)
	}, {
		pos = v(702, 92)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 275)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain2AmbienceSoundWaterDrop", "Terrain2AmbienceSoundWind"}
		},
		{
			template = "controller_stage_08_elf_rescue",
			["editor.game_mode"] = 0,
			pos = v(0, 0)
		},
		{
			template = "controller_stage_08_gem_baskets",
			pos = v(829, 120)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage08_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 6,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(519, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 6,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(702, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(453, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(588, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(636, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(766, 92)
		},
		{
			template = "decal_stage_08_fire",
			pos = v(-189, 768)
		},
		{
			template = "decal_stage_08_gem_basket_big_clickable",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_08_gem_basket_small_clickable",
			pos = v(890, 318)
		},
		{
			template = "decal_stage_08_gem_basket_third_clickable",
			pos = v(508, 369)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(968, 10)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(85, 100)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(-62, 262)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(-153, 537)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(912, -28)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(124, -23)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(-109, -16)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(-202, 170)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(-218, 502)
		},
		{
			["editor.r"] = 4.717625,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(282, 162)
		},
		{
			["editor.r"] = 0.354302,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1070, 419)
		},
		{
			["editor.r"] = 0.319395,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1070, 461.5)
		},
		{
			["editor.r"] = 3.146829,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(-60, 472)
		},
		{
			["editor.r"] = 1.576032,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(309, 716)
		},
		{
			["editor.r"] = 1.553343,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(814, 716)
		},
		{
			["editor.r"] = 1.553343,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(868, 716)
		},
		{
			template = "stage_08_mask_1",
			pos = v(512, 618)
		},
		{
			template = "stage_08_mask_2",
			pos = v(512, 619)
		},
		{
			template = "stage_08_mask_3",
			pos = v(512, 569)
		},
		{
			template = "stage_08_mask_4",
			pos = v(512, 634)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(602, 300),
			["tower.default_rally_pos"] = v(522, 249)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(325, 360),
			["tower.default_rally_pos"] = v(235, 330)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(880, 436),
			["tower.default_rally_pos"] = v(814, 388)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(427, 214),
			["tower.default_rally_pos"] = v(395, 297)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(620, 214),
			["tower.default_rally_pos"] = v(720, 204.5)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(188, 236.5),
			["tower.default_rally_pos"] = v(276, 311)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(764, 300),
			["tower.default_rally_pos"] = v(827, 260)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(123, 334.5),
			["tower.default_rally_pos"] = v(230, 370.5)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(428, 368),
			["tower.default_rally_pos"] = v(364, 453)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(532, 370),
			["tower.default_rally_pos"] = v(482, 294)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(956, 372),
			["tower.default_rally_pos"] = v(853, 350)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(126, 428),
			["tower.default_rally_pos"] = v(228, 433.5)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(720, 445),
			["tower.default_rally_pos"] = v(649, 396)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(804, 470),
			["tower.default_rally_pos"] = v(726, 542)
		}
	},
	ignore_walk_backwards_paths = {2, 3, 4, 7, 8},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		available_towers = {"tower_build_tricannon", "tower_build_paladin_covenant"},
		locked_towers = {"tower_build_royal_archers", "tower_build_arcane_wizard", "tower_build_arborean_emissary", "tower_build_demon_pit", "tower_build_elven_stargazers", "tower_build_ballista"}
	}},
	nav_mesh = {
		{4, nil, nil, 2},
		{4, 1, nil, 3},
		{6, 2},
		{5, nil, 2, 6},
		{7, nil, 4, 6},
		{9, 5, 3},
		{10, nil, 5, 8},
		{11, 7, 6, 9},
		{11, 8, 6},
		{12, nil, 7, 11},
		{14, 10, 8, 9},
		{13, nil, 10, 11},
		{14, nil, 12, 11},
		{nil, 13, 11}
	},
	required_exoskeletons = {"ChainDef", "ElfSlaveDef", "Abomination2Def", "fire_stage_8Def", "stage_8_gems_basket_bigDef", "stage_8_gems_basket_smallDef", "stage_8_gems_basket_thirdDef", "t2_dustDef", "t2_smokeDef"},
	required_sounds = {"stage_08", "music_stage108", "enemies_terrain_2", "terrain_2_common"},
	required_textures = {"go_enemies_terrain_2", "go_stage108_bg", "go_stage108", "go_stages_terrain2"},
	unlock_towers = {"tower_necromancer_lvl4"}
}
