return {
	required_templates = {"kr1.generations.kr5.templates.level_019_templates", "kr1.template_groups.decal_terrain_4"},
	locked_hero = false,
	level_terrain_style = "tower_holder_anger",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-68, 288)
	}, {
		pos = v(-68, 502)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(300, 450)
	},
	entities_list = {
		{
			template = "controller_stage_19_mausoleum",
			["editor.game_mode"] = 3,
			pos = v(745, 265)
		},
		{
			template = "controller_stage_19_mausoleum",
			pos = v(551, 427)
		},
		{
			template = "controller_stage_19_navira",
			["editor.game_mode"] = 1,
			pos = v(808, 519)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage19_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 288)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 502)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 226)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 343)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 438)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 557)
		},
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain4AmbienceSoundWind"}
		},
		{
			template = "decal_stage_19_bubbles",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_19_bubbles_water",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_19_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_19_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_19_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_19_smoke",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_19_statue",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_19_statue_hands",
			["editor.game_mode"] = 1,
			pos = v(808, 520)
		},
		{
			template = "decal_terrain_4_cheshire_cat_easter_egg",
			level_index = 2,
			pos = v(1028, 633)
		},
		{
			["editor.r"] = -1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 160,
			pos = v(522, 89)
		},
		{
			["editor.r"] = 3.38618e-15,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(903, 203)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(697, 634)
		},
		{
			["editor.r"] = 0.034907,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(696, 679)
		},
		{
			load_file = "level_019_spawner",
			template = "mega_spawner",
			["editor.game_mode"] = 1
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(71, 202),
			["tower.default_rally_pos"] = v(134, 276)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(545, 259),
			["tower.default_rally_pos"] = v(531, 195)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_anger",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(745, 265),
			["tower.default_rally_pos"] = v(760, 201)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_anger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "13",
			pos = v(745, 265),
			["tower.default_rally_pos"] = v(760, 201)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_anger",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(263, 287),
			["tower.default_rally_pos"] = v(241, 238)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_anger",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(263, 287),
			["tower.default_rally_pos"] = v(241, 238)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_anger",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(263, 287),
			["tower.default_rally_pos"] = v(241, 238)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(417, 292),
			["tower.default_rally_pos"] = v(407, 230)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(347, 347),
			["tower.default_rally_pos"] = v(304, 416)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(78, 349),
			["tower.default_rally_pos"] = v(50, 299)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(147, 403),
			["tower.default_rally_pos"] = v(211, 362)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(650, 411),
			["tower.default_rally_pos"] = v(659, 350)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(227, 454),
			["tower.default_rally_pos"] = v(272, 536)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(457, 471),
			["tower.default_rally_pos"] = v(399, 422)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(417, 539),
			["tower.default_rally_pos"] = v(335, 490)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_anger",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(617, 555),
			["tower.default_rally_pos"] = v(536, 538)
		}
	},
	ignore_walk_backwards_paths = {5, 6, 7, 8},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_tricannon", "tower_build_arborean_emissary"},
		locked_towers = {
			"tower_build_royal_archers",
			"tower_build_arcane_wizard",
			"tower_build_paladin_covenant",
			"tower_build_demon_pit",
			"tower_build_elven_stargazers",
			"tower_build_rocket_gunners",
			"tower_build_necromancer",
			"tower_build_barrel",
			"tower_build_ghost",
			"tower_build_flamespitter",
			"tower_build_ray"
		}
	}},
	nav_mesh = {
		{5, 2},
		{5, 3, nil, 1},
		{4, 4, 2, 2},
		{8, nil, 3, 5},
		{7, 4, 1},
		{7, 4, 5, 7},
		{10, 9, 5},
		{11, nil, 4, 9},
		{11, 8, 4, 7},
		{10, 12, 7},
		{
			[3] = 8,
			[4] = 12
		},
		{nil, 11, 9, 13},
		{
			[2] = 12,
			[3] = 10
		}
	},
	required_exoskeletons = {"spawner_mausoleumDef", "spawner_mausoleum_lightDef", "stage_19_statue_decoDef", "stage_19_bubblesDef", "stage_19_bubbles_waterDef", "stage_19_smokeDef"},
	required_sounds = {"music_stage119", "stage_19", "terrain_4_common", "enemies_terrain_4", "tower_dark_elf"},
	required_textures = {"go_enemies_terrain_4", "go_stage119_bg", "go_stage119", "go_stages_terrain4"}
}
