return {
	required_templates = {"kr1.generations.kr3.templates.level_015_templates", "kr1.template_groups.birds", "kr1.template_groups.decal_metropolis"},
	show_comic_idx = 4,
	locked_hero = false,
	level_terrain_style = "tower_holder_ancient_metropolis",
	max_upgrade_level = 6,
	entities_list = {
		{
			portal_tag = 4,
			template = "aura_metropolis_portal",
			pos = v(915, 619)
		},
		{
			portal_tag = 1,
			template = "aura_metropolis_portal",
			pos = v(230, 628)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 42,
			pos = v(992, 261)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 52,
			pos = v(321, 351)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 62,
			pos = v(360, 396)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 62,
			pos = v(439, 396)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 42,
			pos = v(625, 456)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 42,
			pos = v(612, 502)
		},
		{
			template = "background_sounds",
			sounds = {"MetropolisAmbienceSoundFourteenFifteen"}
		},
		{
			template = "birds_formation_controller",
			time = 4.5,
			from = v(-222, 254),
			names = {"decal_bird_duck"},
			offsets = {v(0, 0)},
			to = v(449, 825)
		},
		{
			template = "birds_formation_controller",
			time = 5,
			from = v(633, -61),
			names = {"decal_bird_red", "decal_bird_red", "decal_bird_red"},
			offsets = {v(0, 0), v(-14, -22), v(-31, -44)},
			to = v(1479, 738)
		},
		{
			template = "birds_formation_controller",
			time = 4.5,
			from = v(357, -65),
			names = {"decal_bird_duck"},
			offsets = {v(0, 0)},
			to = v(-222, 520)
		},
		{
			template = "crystal_arcane",
			pos = v(539, 241)
		},
		{
			template = "crystal_arcane",
			pos = v(765, 408)
		},
		{
			template = "crystal_arcane",
			pos = v(414, 472)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage15_elements_0002",
			pos = v(728, 16),
			["render.sprites[1].anchor"] = v(0.5, 0.275)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage15_elements_0003",
			pos = v(659, 27),
			["render.sprites[1].anchor"] = v(0.5, 0.275)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage15_elements_0006",
			pos = v(740, 43),
			["render.sprites[1].anchor"] = v(0.5, 0.275)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage15_elements_0001",
			pos = v(461, 160),
			["render.sprites[1].anchor"] = v(0.5, 0.275)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage15_elements_0005",
			pos = v(40, 313),
			["render.sprites[1].anchor"] = v(0.5, 0.275)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage15_0001",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage15_elements_0004",
			pos = v(76, 403),
			["render.sprites[1].anchor"] = v(0.5, 0.275)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(398, 77)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(566, 77)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(338, 53)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(461, 53)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(513, 53)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(625, 53)
		},
		{
			["render.sprites[1].sort_y"] = 320,
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 3100,
			["render.sprites[1].name"] = "Stage15_0013",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage15_0011",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage15_0012",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage15_0005",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0002",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0005",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage15_0007",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage15_0009",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage15_0006",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage15_0010",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0003",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage15_0008",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0010",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0016",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0009",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0007",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0014",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0008",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y_offset"] = -1,
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0017",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0006",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0013",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0015",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0012",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0011",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage15_floatingStones_0004",
			pos = v(512, 385)
		},
		{
			template = "decal_metropolis_portal",
			["editor.tag"] = 3,
			detection_paths = {2, 9, 4, 11},
			detection_tags = {3, 1, 4},
			pos = v(428, 265)
		},
		{
			template = "decal_metropolis_portal",
			["editor.tag"] = 6,
			detection_paths = {6, 13},
			detection_tags = {6, 4},
			pos = v(945, 483)
		},
		{
			template = "decal_metropolis_portal",
			["editor.tag"] = 2,
			detection_paths = {1, 3, 8, 10},
			detection_tags = {2, 1},
			pos = v(157, 503)
		},
		{
			template = "decal_metropolis_portal",
			["editor.tag"] = 5,
			detection_paths = {5, 7, 12, 14},
			detection_tags = {5, 4},
			pos = v(734, 516)
		},
		{
			["editor.tag"] = 4,
			template = "decal_metropolis_portal",
			detection_tags = {4},
			pos = v(915, 619)
		},
		{
			["editor.tag"] = 1,
			template = "decal_metropolis_portal",
			detection_tags = {1},
			pos = v(230, 628)
		},
		{
			template = "decal_s15_finished_gem",
			["editor.game_mode"] = 2,
			pos = v(546, 664)
		},
		{
			template = "decal_s15_finished_gem",
			["editor.game_mode"] = 3,
			pos = v(546, 664)
		},
		{
			template = "decal_s15_finished_guard",
			["editor.game_mode"] = 2,
			pos = v(611, 642)
		},
		{
			template = "decal_s15_finished_guard",
			["editor.game_mode"] = 3,
			pos = v(611, 642)
		},
		{
			template = "decal_s15_finished_guard_flipped",
			["editor.game_mode"] = 2,
			pos = v(483, 642)
		},
		{
			template = "decal_s15_finished_guard_flipped",
			["editor.game_mode"] = 3,
			pos = v(483, 642)
		},
		{
			template = "decal_s15_finished_veznan",
			["editor.game_mode"] = 2,
			pos = v(581, 686)
		},
		{
			template = "decal_s15_finished_veznan",
			["editor.game_mode"] = 3,
			pos = v(581, 686)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(323, 690)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(726, 690)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(786, 690)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(291, 720)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(356, 720)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(696, 720)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(756, 720)
		},
		{
			template = "enemy_mactans",
			idle_pos = v(0, 780),
			pos = v(0, 780)
		},
		{
			template = "mactans_controller",
			load_file = "level_015_mactans"
		},
		{
			template = "mega_spawner",
			load_file = "level_015_spawner"
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_drow",
			["editor.game_mode"] = 0,
			["barrack.rally_pos"] = v(268, 171),
			pos = v(268, 234),
			["tower.default_rally_pos"] = v(268, 171)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_drow",
			["editor.game_mode"] = 3,
			pos = v(646, 263),
			["tower.default_rally_pos"] = v(640, 213)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(479, 115),
			["tower.default_rally_pos"] = v(565, 117)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(661, 115),
			["tower.default_rally_pos"] = v(697, 196)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(379, 180),
			["tower.default_rally_pos"] = v(374, 120)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(801, 199),
			["tower.default_rally_pos"] = v(784, 142)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(168, 220),
			["tower.default_rally_pos"] = v(165, 168)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(859, 241),
			["tower.default_rally_pos"] = v(899, 184)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 2,
			pos = v(646, 263),
			["tower.default_rally_pos"] = v(640, 213)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 1,
			pos = v(646, 267),
			["tower.default_rally_pos"] = v(640, 213)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(416, 314),
			["tower.default_rally_pos"] = v(502, 311)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(155, 353),
			["tower.default_rally_pos"] = v(158, 307)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(559, 381),
			["tower.default_rally_pos"] = v(563, 332)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(242, 387),
			["tower.default_rally_pos"] = v(242, 329)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(928, 387),
			["tower.default_rally_pos"] = v(899, 318)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(656, 398),
			["tower.default_rally_pos"] = v(657, 348)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		locked_towers = {"tower_build_archer", "tower_build_engineer"}
	}},
	unlock_towers = {"tower_drow"},
	nav_mesh = {
		{11, 2, 8},
		{14, nil, 3, 1},
		{2, nil, nil, 8},
		{7, nil, 5, 13},
		{4, nil, 14, 13},
		{7, 7, 13, 10},
		{nil, nil, 4, 6},
		{1, 3},
		{10, 13, 12},
		{6, 6, 13, 9},
		{12, 14, 1, 12},
		{9, 11, 11},
		{10, 4, 12, 9},
		{5, nil, 2, 11}
	},
	required_sounds = {
		"music_stage63",
		"MetropolisAmbienceSounds",
		"ElvesCrystalPlant",
		"ElvesCreepArachnomancerSpiderSpawn",
		"ElvesCreepAvenger",
		"ElvesCreepEvoker",
		"ElvesCreepGolem",
		"ElvesCreepRazorboar",
		"ElvesCreepSonOfMactans",
		"ElvesScourger",
		"ElvesFinalBoss",
		"ElvesMalicia",
		"ElvesLevelFourteen",
		"ElvesLevelFifteenSounds"
	},
	required_textures = {"go_enemies_ancient_metropolis", "go_enemies_mactans_malicia", "go_stage63", "go_stage63_bg", "go_stages_ancient_metropolis"}
}
