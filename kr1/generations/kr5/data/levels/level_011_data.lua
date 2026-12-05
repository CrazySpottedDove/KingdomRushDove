return {
	required_templates = {"kr1.generations.kr5.templates.level_011_templates", "kr1.template_groups.decal_terrain_2"},
	locked_hero = false,
	level_terrain_style = "tower_holder_temple",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-68, 330)
	}, {
		pos = v(537, 92)
	}},
	custom_start_pos = {
		zoom = 1.2,
		pos = v(460, 150)
	},
	entities_list = {
		{
			template = "controller_stage_11_cult_leader",
			pos = v(-53, 134)
		},
		{
			template = "controller_stage_11_cultist_leader_modes",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "controller_stage_11_cultist_leader_modes",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "controller_stage_11_portal",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage11_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 6,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(535, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 15,
			pos = v(-68, 330)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(457, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(615, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 262)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 398)
		},
		{
			template = "decal_stage_11_boss_corrupted_denas_intro_base",
			["editor.game_mode"] = 1,
			pos = v(735, 430)
		},
		{
			template = "decal_stage_11_boss_corrupted_denas_intro_chains",
			["editor.game_mode"] = 1,
			pos = v(729, 512)
		},
		{
			template = "decal_stage_11_cultist_leader_modes",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_11_cultist_leader_modes",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_11_cultist_leader_modes_worker",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_11_cultist_leader_modes_worker",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_11_lightnings_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_11_lightnings_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_11_lightnings_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_11_rock_1",
			tween_amplitude = 20,
			tween_frecueny = 210,
			pos = v(18, 612)
		},
		{
			template = "decal_stage_11_rock_10",
			tween_amplitude = 20,
			tween_frecueny = 240,
			pos = v(554, 640)
		},
		{
			template = "decal_stage_11_rock_11",
			tween_amplitude = 20,
			tween_frecueny = 150,
			pos = v(803, 37)
		},
		{
			template = "decal_stage_11_rock_11",
			tween_amplitude = 20,
			tween_frecueny = 150,
			pos = v(152, 107)
		},
		{
			template = "decal_stage_11_rock_11",
			tween_amplitude = 10,
			tween_frecueny = 150,
			pos = v(-95, 482)
		},
		{
			template = "decal_stage_11_rock_12",
			tween_amplitude = 20,
			tween_frecueny = 180,
			pos = v(1161, 464)
		},
		{
			template = "decal_stage_11_rock_12",
			tween_amplitude = 10,
			tween_frecueny = 150,
			pos = v(-61, 466)
		},
		{
			template = "decal_stage_11_rock_12",
			tween_amplitude = 10,
			tween_frecueny = 200,
			pos = v(1086, 486)
		},
		{
			template = "decal_stage_11_rock_12",
			tween_amplitude = 10,
			tween_frecueny = 180,
			pos = v(-32, 602)
		},
		{
			template = "decal_stage_11_rock_12",
			tween_amplitude = 30,
			tween_frecueny = 180,
			pos = v(399, 668)
		},
		{
			template = "decal_stage_11_rock_12",
			tween_amplitude = 20,
			tween_frecueny = 180,
			pos = v(648, 690)
		},
		{
			template = "decal_stage_11_rock_13",
			tween_amplitude = 30,
			tween_frecueny = 210,
			pos = v(-162, 92)
		},
		{
			template = "decal_stage_11_rock_14",
			tween_amplitude = 20,
			tween_frecueny = 210,
			pos = v(-109, 110)
		},
		{
			template = "decal_stage_11_rock_15",
			tween_amplitude = 30,
			tween_frecueny = 270,
			pos = v(-101, 4)
		},
		{
			template = "decal_stage_11_rock_15",
			tween_amplitude = 30,
			tween_frecueny = 270,
			pos = v(1142, 18)
		},
		{
			template = "decal_stage_11_rock_16",
			tween_amplitude = 30,
			tween_frecueny = 240,
			pos = v(971, -1)
		},
		{
			template = "decal_stage_11_rock_16",
			tween_amplitude = 30,
			tween_frecueny = 240,
			pos = v(-181, 152)
		},
		{
			template = "decal_stage_11_rock_17",
			tween_amplitude = 10,
			tween_frecueny = 180,
			pos = v(583, 710)
		},
		{
			template = "decal_stage_11_rock_18",
			tween_amplitude = 20,
			tween_frecueny = 180,
			pos = v(-124, 195)
		},
		{
			template = "decal_stage_11_rock_18",
			tween_amplitude = 10,
			tween_frecueny = 180,
			pos = v(455, 635)
		},
		{
			template = "decal_stage_11_rock_19",
			tween_amplitude = 20,
			tween_frecueny = 180,
			pos = v(628, 640)
		},
		{
			template = "decal_stage_11_rock_2",
			tween_amplitude = 30,
			tween_frecueny = 240,
			pos = v(856, -3)
		},
		{
			template = "decal_stage_11_rock_2",
			tween_amplitude = 30,
			tween_frecueny = 240,
			pos = v(45, 55)
		},
		{
			template = "decal_stage_11_rock_2",
			tween_amplitude = 15,
			tween_frecueny = 240,
			pos = v(1225, 488)
		},
		{
			template = "decal_stage_11_rock_3",
			tween_amplitude = 30,
			tween_frecueny = 240,
			pos = v(298, 42)
		},
		{
			template = "decal_stage_11_rock_4",
			tween_amplitude = 30,
			tween_frecueny = 240,
			pos = v(176, 65)
		},
		{
			template = "decal_stage_11_rock_5",
			tween_amplitude = 30,
			tween_frecueny = 210,
			pos = v(98, 22)
		},
		{
			template = "decal_stage_11_rock_5",
			tween_amplitude = 20,
			tween_frecueny = 180,
			pos = v(907, 46)
		},
		{
			template = "decal_stage_11_rock_5",
			tween_amplitude = 20,
			tween_frecueny = 180,
			pos = v(234, 93)
		},
		{
			template = "decal_stage_11_rock_5",
			tween_amplitude = 30,
			tween_frecueny = 200,
			pos = v(-112, 143)
		},
		{
			template = "decal_stage_11_rock_5",
			tween_amplitude = 20,
			tween_frecueny = 150,
			pos = v(-84, 540)
		},
		{
			template = "decal_stage_11_rock_5",
			tween_amplitude = 20,
			tween_frecueny = 180,
			pos = v(32, 565)
		},
		{
			template = "decal_stage_11_rock_6",
			tween_amplitude = 10,
			tween_frecueny = 180,
			pos = v(1097, 466)
		},
		{
			template = "decal_stage_11_rock_7",
			tween_amplitude = 10,
			tween_frecueny = 150,
			pos = v(44, 443)
		},
		{
			template = "decal_stage_11_rock_7",
			tween_amplitude = 10,
			tween_frecueny = 180,
			pos = v(1076, 464)
		},
		{
			template = "decal_stage_11_rock_8",
			tween_amplitude = 10,
			tween_frecueny = 180,
			pos = v(-89, 180)
		},
		{
			template = "decal_stage_11_rock_8",
			tween_amplitude = 10,
			tween_frecueny = 150,
			pos = v(575, 347)
		},
		{
			template = "decal_stage_11_rock_8",
			tween_amplitude = 10,
			tween_frecueny = 180,
			pos = v(54, 588)
		},
		{
			template = "decal_stage_11_rock_8",
			tween_amplitude = 30,
			tween_frecueny = 200,
			pos = v(389, 694)
		},
		{
			template = "decal_stage_11_rock_9",
			tween_amplitude = 15,
			tween_frecueny = 210,
			pos = v(1126, 496)
		},
		{
			template = "decal_stage_11_sam_and_frodo",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_11_sam_and_frodo_mask",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_11_veznan_modes",
			["editor.game_mode"] = 2,
			pos = v(111, 555)
		},
		{
			template = "decal_stage_11_veznan_modes",
			["editor.game_mode"] = 3,
			pos = v(111, 555)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(963, -9)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(745, 16)
		},
		{
			template = "decal_terrain_2_dust",
			pos = v(376, 18)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(-166, -14)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(-64, -14)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(889, 0)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(96, 9)
		},
		{
			template = "decal_terrain_2_smoke",
			pos = v(994, 22)
		},
		{
			["editor.r"] = 6.108652,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 210,
			pos = v(1070, 335)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 190,
			pos = v(221, 696)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 190,
			pos = v(266, 696)
		},
		{
			load_file = "level_011_spawner",
			template = "mega_spawner",
			["editor.game_mode"] = 1
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(340, 200),
			["tower.default_rally_pos"] = v(320, 285)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(852, 292),
			["tower.default_rally_pos"] = v(743, 340.5)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_blocked_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(536, 539),
			["tower.default_rally_pos"] = v(567, 476)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(659, 178),
			["tower.default_rally_pos"] = v(542, 200)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(433, 182),
			["tower.default_rally_pos"] = v(485, 261.5)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(748, 230),
			["tower.default_rally_pos"] = v(672, 296)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(955, 282),
			["tower.default_rally_pos"] = v(878, 391)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(212, 316),
			["tower.default_rally_pos"] = v(195, 247)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(566, 316),
			["tower.default_rally_pos"] = v(594, 254)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(442, 347),
			["tower.default_rally_pos"] = v(395, 275.5)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(134, 350),
			["tower.default_rally_pos"] = v(97, 277)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(536, 386),
			["tower.default_rally_pos"] = v(464, 467)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(246, 428),
			["tower.default_rally_pos"] = v(335, 358)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_temple",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(432, 523),
			["tower.default_rally_pos"] = v(330, 499)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_ballista", "tower_build_paladin_covenant"},
		locked_towers = {"tower_build_royal_archers", "tower_build_arcane_wizard", "tower_build_tricannon", "tower_build_arborean_emissary", "tower_build_demon_pit", "tower_build_elven_stargazers", "tower_build_rocket_gunners", "tower_build_necromancer"}
	}},
	nav_mesh = {
		{2, 3},
		{6, 3, 1, 4},
		{5, nil, 1, 2},
		{7, 6, 2},
		{8, nil, 3, 6},
		{10, 5, 2, 7},
		{11, 6, 4},
		{
			[3] = 5,
			[4] = 9
		},
		{nil, 8, 6, 10},
		{13, 9, 6, 11},
		{12, 10, 7},
		{13, nil, 11},
		{14, nil, 12},
		{
			[3] = 13
		}
	},
	required_exoskeletons = {
		"stage_11_portalDef",
		"stage_11_portal_fxDef",
		"stage_11_torchesDef",
		"stage_11_crystal1_1Def",
		"stage_11_crystal1_2Def",
		"stage_11_crystal2_1Def",
		"stage_11_crystal2_2Def",
		"stage_11_crystal2_3Def",
		"stage_11_crystal2_4Def",
		"stage_11_crystal2_5Def",
		"stage_11_crystal2_6Def",
		"denas_intro_baseDef",
		"denas_intro_chainsDef",
		"denas_intro_jumpDef",
		"mydriasDef",
		"stage_11_deco_mydrias_baseDef",
		"stage_11_deco_mydrias_workerDef",
		"t2_dustDef",
		"t2_smokeDef",
		"stage_11_elec1Def",
		"stage_11_elec2Def",
		"stage_11_elec3Def",
		"sam_and_frodoDef"
	},
	required_sounds = {"stage_11", "music_stage111", "enemies_terrain_2"},
	required_textures = {"go_enemies_terrain_2", "go_stage111_bg", "go_stage111", "go_stages_terrain2"},
	unlock_towers = {"tower_sand_lvl4"}
}
