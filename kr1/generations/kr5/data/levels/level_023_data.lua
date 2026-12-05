return {
	required_templates = {"kr1.generations.kr5.templates.level_023_templates", "kr1.template_groups.decal_terrain_6_exodia"},
	locked_hero = false,
	level_terrain_style = "tower_holder_dwarf",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(673, 107)
	}, {
		pos = v(-68, 272)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(400, 300)
	},
	entities_list = {
		{
			["editor.path"] = 8,
			template = "controller_darksteel_guardian",
			["editor.game_mode"] = 1,
			["editor.flip_x"] = 0,
			pos = v(167, 528)
		},
		{
			["editor.path"] = 9,
			template = "controller_darksteel_guardian",
			["editor.game_mode"] = 1,
			["editor.flip_x"] = 1,
			pos = v(373, 533)
		},
		{
			template = "controller_stage_23_roboboots",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage23_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(673, 107)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 272)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(741, 93)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(600, 104)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 209)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 331)
		},
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain6AmbienceSoundWindRocks"}
		},
		{
			template = "decal_stage_23_crane",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_23_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_23_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_23_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_23_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_23_mask_6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_23_rock",
			pos = v(480, 500)
		},
		{
			template = "decal_stage_23_snow",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_23_torches",
			pos = v(512, 384)
		},
		{
			template = "decal_terrain_6_exodia_leg",
			pos = v(459, 146)
		},
		{
			["editor.r"] = 0.174533,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(957, 469)
		},
		{
			["editor.r"] = 0.191986,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(957, 515)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(262, 612)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(75, 171),
			["tower.default_rally_pos"] = v(103, 247)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(597, 190),
			["tower.default_rally_pos"] = v(610, 268)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(794, 191),
			["tower.default_rally_pos"] = v(698, 218)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(308, 214),
			["tower.default_rally_pos"] = v(258, 295)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(426, 257),
			["tower.default_rally_pos"] = v(405, 344)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(131, 317),
			["tower.default_rally_pos"] = v(188, 257)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(707, 336),
			["tower.default_rally_pos"] = v(685, 416)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(603, 337),
			["tower.default_rally_pos"] = v(586, 416)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(855, 354),
			["tower.default_rally_pos"] = v(802, 433)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(230, 365),
			["tower.default_rally_pos"] = v(331, 357)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(424, 415),
			["tower.default_rally_pos"] = v(492, 368)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "6",
			pos = v(424, 415),
			["tower.default_rally_pos"] = v(492, 368)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "6",
			pos = v(424, 415),
			["tower.default_rally_pos"] = v(492, 368)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_dwarf",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(379, 473),
			["tower.default_rally_pos"] = v(291, 449)
		}
	},
	ignore_walk_backwards_paths = {4, 5, 6, 7, 8, 9},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_arcane_wizard", "tower_build_ballista"},
		locked_towers = {
			"tower_build_royal_archers",
			"tower_build_paladin_covenant",
			"tower_build_tricannon",
			"tower_build_arborean_emissary",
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
		{4, 2},
		{3, nil, nil, 1},
		{6, nil, 2, 4},
		{7, 3, 1},
		{
			[4] = 6
		},
		{9, 5, 3, 7},
		{8, 6, 4},
		{11, 9, 7},
		{10, nil, 6, 8},
		{12, nil, 9},
		{nil, 12, 8},
		{
			[3] = 10,
			[4] = 11
		}
	},
	required_exoskeletons = {"dclenanos_stage01_snowfallDef", "dclenanos_stage01_torchesDef", "dclenanos_stage01_robobootDef", "dclenanos_stage01_roboboot2Def", "dclenanos_stage01_roboboot_topDef", "dclenanos_stage01_roboboot2_topDef", "DLCenanos_stage1_deco_gruaDef"},
	required_sounds = {"music_stage123", "terrain_6_common", "enemies_terrain_6", "stage_23"},
	required_textures = {"go_enemies_terrain_6", "go_stage123_bg", "go_stage123"},
	unlock_towers = {"tower_dwarf_lvl4"}
}
