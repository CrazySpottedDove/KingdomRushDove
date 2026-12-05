return {
	required_templates = {"kr1.generations.kr3.templates.level_014_templates", "kr1.template_groups.birds", "kr1.template_groups.decal_metropolis"},
	locked_hero = false,
	level_terrain_style = "tower_holder_ancient_metropolis",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "aura_metropolis_portal",
			pos = v(839, 619)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 23,
			pos = v(861, 179)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 23,
			pos = v(861, 205)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 23,
			pos = v(877, 219)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 65,
			pos = v(506, 369)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 62,
			pos = v(501, 433)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 42,
			pos = v(741, 458)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 42,
			pos = v(718, 466)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 50,
			pos = v(208, 576)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 29,
			pos = v(765, 596)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 54,
			pos = v(258, 609)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 29,
			pos = v(765, 627)
		},
		{
			template = "aura_spider_sprint",
			["aura.radius"] = 52,
			pos = v(566, 635)
		},
		{
			template = "background_sounds",
			sounds = {"MetropolisAmbienceSoundFourteenFifteen"}
		},
		{
			template = "birds_formation_controller",
			time = 4,
			from = v(1230, 244),
			names = {"decal_bird_red"},
			offsets = {v(0, 0)},
			to = v(547, 831)
		},
		{
			template = "birds_formation_controller",
			time = 4.5,
			from = v(679, -70),
			names = {"decal_bird_duck", "decal_bird_duck", "decal_bird_duck", "decal_bird_duck", "decal_bird_duck"},
			offsets = {v(0, 0), v(-19, 1), v(-38, 4), v(-9, -17), v(-19, -34)},
			to = v(1257, 532)
		},
		{
			template = "birds_formation_controller",
			time = 4.5,
			from = v(-211, 315),
			names = {"decal_bird_red"},
			offsets = {v(0, 0)},
			to = v(339, 831)
		},
		{
			template = "crystal_arcane",
			pos = v(311, 144)
		},
		{
			template = "crystal_arcane",
			pos = v(709, 323)
		},
		{
			template = "crystal_arcane",
			pos = v(332, 413)
		},
		{
			["render.sprites[1].sort_y"] = 650,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage14_0002",
			pos = v(512, 384)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage14_0001",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(373, 76)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(607, 76)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(299, 53)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(444, 53)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(551, 53)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(656, 53)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0009",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0004",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0002",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0006",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0008",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0014",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0013",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0007",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0005",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage14_0009",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0001",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0011",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage14_0011",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage14_0006",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0010",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage14_0010",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage14_0005",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0015",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage14_0008",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage14_0007",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0003",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "stage14_floatingStones_0012",
			pos = v(512, 384)
		},
		{
			["editor.tag"] = 81,
			template = "decal_metropolis_portal",
			detection_tags = {81, 42},
			pos = v(105, 232)
		},
		{
			["editor.tag"] = 42,
			template = "decal_metropolis_portal",
			detection_tags = {42},
			pos = v(839, 617)
		},
		{
			template = "decal_s14_break_egg",
			pos = v(863, 80),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s14_break_egg",
			pos = v(863, 80),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s14_break_egg",
			pos = v(877, 85)
		},
		{
			template = "decal_s14_break_egg",
			pos = v(264, 122)
		},
		{
			template = "decal_s14_break_egg",
			pos = v(248, 127),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s14_break_egg",
			pos = v(582, 162),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			template = "decal_s14_break_egg",
			pos = v(585, 180)
		},
		{
			template = "decal_s14_break_egg",
			pos = v(528, 202),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			pi = 7,
			template = "decal_s14_break_egg",
			pos = v(1000, 622),
			["render.sprites[1].scale"] = v(0.8, 0.8)
		},
		{
			pi = 7,
			template = "decal_s14_break_egg",
			pos = v(971, 625)
		},
		{
			["editor.r"] = 0.523599,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 290,
			pos = v(978, 486)
		},
		{
			["editor.r"] = 0.523599,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 290,
			pos = v(978, 533)
		},
		{
			["editor.r"] = 2.443461,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 1,
			pos = v(566, 636)
		},
		{
			["editor.r"] = 0.698132,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 1,
			pos = v(309, 645)
		},
		{
			["editor.r"] = 2.443461,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 1,
			pos = v(526, 658)
		},
		{
			["editor.r"] = 2.792527,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 1,
			pos = v(603, 664)
		},
		{
			["editor.r"] = 2.792527,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 1,
			pos = v(563, 687)
		},
		{
			template = "enemy_mactans",
			idle_pos = v(0, 780),
			pos = v(0, 780)
		},
		{
			template = "mactans_controller",
			load_file = "level_014_mactans"
		},
		{
			template = "mega_spawner",
			load_file = "level_014_spawner"
		},
		{
			["spawner.name"] = "egg5",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 4,
			pos = v(139, 279),
			["spawner.forced_waypoint"] = v(197, 258)
		},
		{
			["spawner.name"] = "egg4",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 4,
			pos = v(113, 284),
			["spawner.forced_waypoint"] = v(173, 265)
		},
		{
			["spawner.name"] = "egg6",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 4,
			pos = v(136, 294),
			["spawner.forced_waypoint"] = v(203, 273)
		},
		{
			["spawner.name"] = "egg8",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 5,
			pos = v(675, 399),
			["spawner.forced_waypoint"] = v(714, 448)
		},
		{
			["spawner.name"] = "egg7",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 3,
			pos = v(675, 415),
			["spawner.forced_waypoint"] = v(624, 473)
		},
		{
			["spawner.name"] = "egg0",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 2,
			pos = v(421, 454),
			["spawner.forced_waypoint"] = v(450, 419)
		},
		{
			["spawner.name"] = "egg2",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 3,
			pos = v(443, 459),
			["spawner.forced_waypoint"] = v(470, 413)
		},
		{
			["spawner.name"] = "egg1",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 2,
			pos = v(427, 470),
			["spawner.forced_waypoint"] = v(451, 419)
		},
		{
			["spawner.name"] = "egg3",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 3,
			pos = v(454, 470),
			["spawner.forced_waypoint"] = v(470, 432)
		},
		{
			["spawner.name"] = "egg9",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 1,
			pos = v(80, 560),
			["spawner.forced_waypoint"] = v(97, 522)
		},
		{
			["spawner.name"] = "egg10",
			template = "spider_arachnomancer_egg_spawner",
			["spawner.pi"] = 1,
			pos = v(96, 569),
			["spawner.forced_waypoint"] = v(116, 541)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(645, 171),
			["tower.default_rally_pos"] = v(648, 116)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(741, 174),
			["tower.default_rally_pos"] = v(745, 130)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(465, 208),
			["tower.default_rally_pos"] = v(383, 168)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(275, 209),
			["tower.default_rally_pos"] = v(368, 219)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(547, 258),
			["tower.default_rally_pos"] = v(525, 344)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(877, 272),
			["tower.default_rally_pos"] = v(776, 264)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(191, 323),
			["tower.default_rally_pos"] = v(282, 304)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(381, 341),
			["tower.default_rally_pos"] = v(354, 277)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(741, 374),
			["tower.default_rally_pos"] = v(798, 325)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(909, 387),
			["tower.default_rally_pos"] = v(824, 397)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(597, 394),
			["tower.default_rally_pos"] = v(588, 330)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(196, 459),
			["tower.default_rally_pos"] = v(190, 417)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(761, 511),
			["tower.default_rally_pos"] = v(757, 465)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(582, 526),
			["tower.default_rally_pos"] = v(616, 485)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		locked_towers = {"tower_build_barrack", "tower_build_engineer"}
	}},
	nav_mesh = {
		{nil, 2, 14, 15},
		{1, nil, 7, 14},
		{4, 14, 6},
		{15, 14, 3},
		{6, 13, 10},
		{3, 12, 5},
		{2, nil, 8, 12},
		{7, nil, nil, 9},
		{13, 8, nil, 10},
		{5, 9},
		[12] = {14, 7, 13, 6},
		[13] = {12, 8, 9, 5},
		[14] = {1, 2, 12, 4},
		[15] = {nil, 1, 4, 4}
	},
	required_sounds = {
		"music_stage62",
		"MetropolisAmbienceSounds",
		"ElvesCrystalPlant",
		"ElvesCreepArachnomancerSpiderSpawn",
		"ElvesCreepAvenger",
		"ElvesCreepEvoker",
		"ElvesCreepGolem",
		"ElvesCreepRazorboar",
		"ElvesCreepSonOfMactans",
		"ElvesScourger",
		"ElvesMalicia",
		"ElvesLevelFourteen"
	},
	required_textures = {"go_enemies_ancient_metropolis", "go_enemies_mactans_malicia", "go_stage62", "go_stage62_bg", "go_stages_ancient_metropolis"}
}
