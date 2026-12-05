return {
	required_templates = {"kr1.generations.kr5.templates.level_030_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_temple",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(549, 119)
	}, {
		pos = v(757, 122)
	}},
	custom_start_pos = {
		zoom = 2,
		pos = v(512, 800)
	},
	entities_list = {
		{
			template = "aura_spider_webs_slowness",
			["aura.radius"] = 103,
			pos = v(804, 366)
		},
		{
			template = "aura_spider_webs_slowness",
			["aura.radius"] = 92,
			pos = v(388, 376)
		},
		{
			template = "aura_spider_webs_sprint",
			["aura.radius"] = 104,
			pos = v(804, 366)
		},
		{
			template = "aura_spider_webs_sprint",
			["aura.radius"] = 92,
			pos = v(388, 376)
		},
		{
			template = "decal_achievement_lucas_spider",
			pos = v(2, 293)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage30_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(550, 118)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(761, 118)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(460, 118),
			target_only_paths = {1, 3, 4, 7}
		},
		{
			["editor.flip"] = -1,
			template = "decal_defense_flag",
			pos = v(630, 118),
			target_only_paths = {1, 3, 4, 7}
		},
		{
			["editor.flip"] = -1,
			template = "decal_defense_flag",
			pos = v(682, 118),
			target_only_paths = {2, 5, 6, 8}
		},
		{
			["editor.flip"] = -1,
			template = "decal_defense_flag",
			pos = v(855, 118),
			target_only_paths = {2, 5, 6, 8}
		},
		{
			template = "decal_stage_30_door",
			pos = v(512, 410)
		},
		{
			["editor.r"] = 0.174533,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1016, 329)
		},
		{
			["editor.r"] = -3.298672,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-6, 383)
		},
		{
			["editor.r"] = 1.605703,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(77, 525)
		},
		{
			["editor.r"] = 1.605703,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(128, 525)
		},
		{
			["editor.r"] = 1.22173,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1002, 535)
		},
		{
			["editor.r"] = 0.977384,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(956, 560)
		},
		{
			template = "mask_stage_30_1",
			pos = v(512, 384)
		},
		{
			template = "mask_stage_30_2",
			pos = v(512, 384)
		},
		{
			template = "mask_stage_30_3",
			pos = v(512, 384)
		},
		{
			template = "mask_stage_30_4",
			pos = v(512, 384)
		},
		{
			template = "mask_stage_30_5",
			pos = v(512, 384)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(373, 181),
			["tower.default_rally_pos"] = v(442, 269)
		},
		{
			["tower.holder_id"] = "21",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "21",
			pos = v(373, 181),
			["tower.default_rally_pos"] = v(442, 269)
		},
		{
			["tower.holder_id"] = "41",
			template = "tower_holder_temple",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "41",
			pos = v(373, 181),
			["tower.default_rally_pos"] = v(442, 269)
		},
		{
			["tower.holder_id"] = "50",
			template = "tower_holder_temple",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "50",
			pos = v(657, 186),
			["tower.default_rally_pos"] = v(523, 184)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(630, 202),
			["tower.default_rally_pos"] = v(523, 184)
		},
		{
			["tower.holder_id"] = "29",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "29",
			pos = v(710, 223),
			["tower.default_rally_pos"] = v(823, 175)
		},
		{
			["tower.holder_id"] = "49",
			template = "tower_holder_temple",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "49",
			pos = v(972, 235),
			["tower.default_rally_pos"] = v(863, 235)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(770, 238),
			["tower.default_rally_pos"] = v(820, 183)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(972, 250),
			["tower.default_rally_pos"] = v(863, 235)
		},
		{
			["tower.holder_id"] = "28",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "28",
			pos = v(972, 250),
			["tower.default_rally_pos"] = v(863, 235)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(560, 259),
			["tower.default_rally_pos"] = v(479, 228)
		},
		{
			["tower.holder_id"] = "24",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "24",
			pos = v(560, 259),
			["tower.default_rally_pos"] = v(479, 228)
		},
		{
			["tower.holder_id"] = "31",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "31",
			pos = v(715, 289),
			["tower.default_rally_pos"] = v(804, 365)
		},
		{
			["tower.holder_id"] = "48",
			template = "tower_holder_temple",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "48",
			pos = v(714, 293),
			["tower.default_rally_pos"] = v(800, 370)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(311, 314),
			["tower.default_rally_pos"] = v(404, 344)
		},
		{
			["tower.holder_id"] = "22",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "22",
			pos = v(311, 314),
			["tower.default_rally_pos"] = v(404, 344)
		},
		{
			["tower.holder_id"] = "42",
			template = "tower_holder_temple",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "42",
			pos = v(311, 314),
			["tower.default_rally_pos"] = v(404, 344)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(625, 336),
			["tower.default_rally_pos"] = v(673, 408)
		},
		{
			["tower.holder_id"] = "30",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "30",
			pos = v(625, 336),
			["tower.default_rally_pos"] = v(673, 408)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(188, 337),
			["tower.default_rally_pos"] = v(223, 423)
		},
		{
			["tower.holder_id"] = "23",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "23",
			pos = v(188, 337),
			["tower.default_rally_pos"] = v(223, 423)
		},
		{
			["tower.holder_id"] = "43",
			template = "tower_holder_temple",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "43",
			pos = v(560, 343),
			["tower.default_rally_pos"] = v(537, 440)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(520, 355),
			["tower.default_rally_pos"] = v(466, 422)
		},
		{
			["tower.holder_id"] = "32",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "32",
			pos = v(520, 355),
			["tower.default_rally_pos"] = v(466, 422)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(918, 356),
			["tower.default_rally_pos"] = v(819, 347)
		},
		{
			["tower.holder_id"] = "27",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "27",
			pos = v(918, 356),
			["tower.default_rally_pos"] = v(819, 347)
		},
		{
			["tower.holder_id"] = "47",
			template = "tower_holder_temple",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "47",
			pos = v(918, 356),
			["tower.default_rally_pos"] = v(819, 347)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(42, 425),
			["tower.default_rally_pos"] = v(139, 460)
		},
		{
			["tower.holder_id"] = "44",
			template = "tower_holder_temple",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "44",
			pos = v(42, 425),
			["tower.default_rally_pos"] = v(139, 460)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(742, 460),
			["tower.default_rally_pos"] = v(786, 387)
		},
		{
			["tower.holder_id"] = "26",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "26",
			pos = v(742, 460),
			["tower.default_rally_pos"] = v(786, 387)
		},
		{
			["tower.holder_id"] = "46",
			template = "tower_holder_temple",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "46",
			pos = v(742, 460),
			["tower.default_rally_pos"] = v(786, 387)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_temple",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(377, 470),
			["tower.default_rally_pos"] = v(341, 409)
		},
		{
			["tower.holder_id"] = "25",
			template = "tower_holder_temple",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "25",
			pos = v(377, 470),
			["tower.default_rally_pos"] = v(341, 409)
		},
		{
			["tower.holder_id"] = "45",
			template = "tower_holder_temple",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "45",
			pos = v(377, 470),
			["tower.default_rally_pos"] = v(341, 409)
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {
		nav_mesh = {
			[21] = {24, 22},
			[22] = {32, 25, 23, 21},
			[23] = {22, 25, nil, 22},
			[24] = {29, 32, 21},
			[25] = {26, nil, 23, 32},
			[26] = {27, nil, 25, 31},
			[27] = {nil, 26, 31, 28},
			[28] = {nil, 27, 29},
			[29] = {28, 31, 24},
			[30] = {31, 26, 32, 24},
			[31] = {27, 26, 30, 29},
			[32] = {30, 25, 22, 24}
		}
	}, {
		available_towers = {"tower_build_dark_elf", "tower_build_paladin_covenant"},
		locked_towers = {
			"tower_build_sand",
			"tower_build_ballista",
			"tower_build_arborean_emissary",
			"tower_build_tricannon",
			"tower_build_elven_stargazers",
			"tower_build_rocket_gunners",
			"tower_build_arcane_wizard",
			"tower_build_barrel",
			"tower_build_necromancer",
			"tower_build_ray",
			"tower_build_demon_pit",
			"tower_build_ghost"
		},
		nav_mesh = {
			[41] = {50, 42},
			[42] = {43, 45, 44, 41},
			[43] = {48, 45, 42, 50},
			[44] = {45, nil, nil, 42},
			[45] = {46, nil, 44, 42},
			[46] = {47, nil, 45, 48},
			[47] = {nil, 46, 48, 49},
			[48] = {47, 46, 43, 50},
			[49] = {nil, 47, 50},
			[50] = {49, 48, 41}
		}
	}},
	nav_mesh = {
		{13, 2},
		{11, 5, 3, 1},
		{2, 5, 4, 2},
		{5, nil, nil, 3},
		{6, nil, 4, 11},
		{7, nil, 5, 9},
		{nil, 6, 10, 8},
		{nil, 7, 9},
		{8, 10, 13},
		{9, 6, 11, 12},
		{10, 5, 2, 12},
		{9, 11, 1, 13},
		{9, 12, 1}
	},
	required_exoskeletons = {"spider_queen_animationsDef", "spider_queen_animations_stunDef", "spiderqueen_queen_assetDef", "spiderqueen_smokeDef", "spiderqueen_spider_jumpDef", "spiderqueen_spider_queenDef", "stage_30_spider_doorDef"},
	required_sounds = {"music_stage130", "enemies_terrain_spiders", "stage_30"},
	required_textures = {"go_stage130_bg", "go_stage130", "go_enemies_terrain_7"}
}
