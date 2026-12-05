return {
	required_templates = {"kr1.generations.kr5.templates.level_006_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_wildboar",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(502, 92)
	}, {
		pos = v(676, 92)
	}},
	custom_start_pos = {
		zoom = 1.2,
		pos = v(512, 500)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain1AmbienceSoundWind"}
		},
		{
			template = "controller_stage_06_minecraft_easter_egg",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_06_pool_party",
			["editor.game_mode"] = 2,
			pos = v(545, 554)
		},
		{
			template = "controller_stage_06_pool_party",
			["editor.game_mode"] = 3,
			pos = v(545, 554)
		},
		{
			template = "controller_stage_06_tiki_bar",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "controller_stage_06_tiki_bar",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage06_0001",
			pos = v(512, 384)
		},
		{
			template = "decal_boss_pig_pool",
			["editor.game_mode"] = 1,
			pos = v(545, 555)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 6,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(502, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 6,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(676, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(432, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(568, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(608, 92)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(744, 92)
		},
		{
			template = "decal_gold_mount",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "decal_gold_mount",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "decal_pool_party1",
			["editor.game_mode"] = 2,
			pos = v(545, 554)
		},
		{
			template = "decal_pool_party1",
			["editor.game_mode"] = 3,
			pos = v(545, 554)
		},
		{
			template = "decal_pool_party2",
			["editor.game_mode"] = 2,
			pos = v(537, 603)
		},
		{
			template = "decal_pool_party2",
			["editor.game_mode"] = 3,
			pos = v(537, 603)
		},
		{
			template = "decal_pool_party3",
			["editor.game_mode"] = 2,
			pos = v(623, 621)
		},
		{
			template = "decal_pool_party3",
			["editor.game_mode"] = 3,
			pos = v(623, 621)
		},
		{
			template = "decal_pool_party4",
			["editor.game_mode"] = 2,
			pos = v(586, 564)
		},
		{
			template = "decal_pool_party4",
			["editor.game_mode"] = 3,
			pos = v(586, 564)
		},
		{
			template = "decal_pool_party5",
			["editor.game_mode"] = 2,
			pos = v(504, 609)
		},
		{
			template = "decal_pool_party5",
			["editor.game_mode"] = 3,
			pos = v(504, 609)
		},
		{
			template = "decal_pool_party6",
			["editor.game_mode"] = 2,
			pos = v(540, 623)
		},
		{
			template = "decal_pool_party6",
			["editor.game_mode"] = 3,
			pos = v(540, 623)
		},
		{
			template = "decal_pool_party7",
			["editor.game_mode"] = 2,
			pos = v(476, 556)
		},
		{
			template = "decal_pool_party7",
			["editor.game_mode"] = 3,
			pos = v(476, 556)
		},
		{
			template = "decal_pool_party8",
			["editor.game_mode"] = 2,
			pos = v(504, 626)
		},
		{
			template = "decal_pool_party8",
			["editor.game_mode"] = 3,
			pos = v(504, 626)
		},
		{
			template = "decal_stage_06_elder_rune",
			["editor.game_mode"] = 1,
			pos = v(1051, 110)
		},
		{
			template = "decal_stage_06_elder_rune_static",
			["editor.game_mode"] = 2,
			pos = v(1051, 110)
		},
		{
			template = "decal_stage_06_elder_rune_static",
			["editor.game_mode"] = 3,
			pos = v(1051, 110)
		},
		{
			template = "decal_stage_06_minecraft_easter_egg",
			["render.sprites[1].flip_x"] = true,
			pos = v(1122, 230)
		},
		{
			template = "decal_stage_06_minecraft_easter_egg",
			pos = v(55, 602)
		},
		{
			template = "decal_stage_06_minecraft_easter_egg",
			["render.sprites[1].flip_x"] = true,
			pos = v(1054, 614)
		},
		{
			template = "decal_tiki_bar1",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "decal_tiki_bar1",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			template = "decal_tiki_bar6",
			["editor.game_mode"] = 2,
			pos = v(512, 384)
		},
		{
			template = "decal_tiki_bar6",
			["editor.game_mode"] = 3,
			pos = v(512, 384)
		},
		{
			["editor.r"] = 0.5044,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1070, 444)
		},
		{
			["editor.r"] = 1.569051,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(302, 696)
		},
		{
			["editor.r"] = 1.569051,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(822, 700)
		},
		{
			load_file = "level_006_door",
			template = "mega_spawner",
			["editor.game_mode"] = 1
		},
		{
			load_file = "level_006_spawner",
			template = "mega_spawner",
			["editor.game_mode"] = 1
		},
		{
			["spawner.pi"] = 1,
			["spawner.name"] = "door",
			template = "stage_06_door",
			["editor.game_mode"] = 1,
			pos = v(59, 409)
		},
		{
			template = "stage_06_hole",
			pos = v(553, 383)
		},
		{
			template = "stage_06_hole_mask",
			pos = v(512, 384)
		},
		{
			template = "stage_06_mask_1",
			pos = v(-36, 586)
		},
		{
			template = "stage_06_mask_door",
			["editor.game_mode"] = 1,
			pos = v(28, 414)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_blocked_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(584, 186),
			["tower.default_rally_pos"] = v(667, 185)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_blocked_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(170, 400),
			["tower.default_rally_pos"] = v(181, 341)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_blocked_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(942, 447),
			["tower.default_rally_pos"] = v(942, 385)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(250, 258),
			["tower.default_rally_pos"] = v(250, 334)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(412, 260),
			["tower.default_rally_pos"] = v(383, 197)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(692, 278),
			["tower.default_rally_pos"] = v(725, 211)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(908, 300),
			["tower.default_rally_pos"] = v(870, 245)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(332, 396),
			["tower.default_rally_pos"] = v(310, 334)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(788, 418),
			["tower.default_rally_pos"] = v(828, 362)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(296, 536),
			["tower.default_rally_pos"] = v(295, 475)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_wildboar",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(820, 568),
			["tower.default_rally_pos"] = v(815, 498)
		}
	},
	ignore_walk_backwards_paths = {4, 5},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		available_towers = {"tower_build_royal_archers", "tower_build_demon_pit"},
		locked_towers = {"tower_build_arcane_wizard", "tower_build_paladin_covenant", "tower_build_tricannon", "tower_build_arborean_emissary", "tower_build_elven_stargazers"}
	}},
	nav_mesh = {
		{4, 3, nil, 2},
		{5, 1},
		{9, nil, 1, 4},
		{8, 3, 1, 5},
		{6, 4, 2, 6},
		{7, nil, 5},
		{10, 8, 6, 6},
		{11, 9, 4, 7},
		{11, nil, 3, 8},
		{nil, 11, 7},
		{nil, 9, 8, 10}
	},
	required_exoskeletons = {"GoregrindDef", "GoregrindPoolDef"},
	required_sounds = {"music_stage106", "enemies_sea_of_trees", "stage_06", "terrain_1_common"},
	required_textures = {"go_enemies_sea_of_trees", "go_stage106_bg", "go_stage106", "go_stages_sea_of_trees"},
	unlock_towers = {"tower_arborean_emissary_lvl4"}
}
