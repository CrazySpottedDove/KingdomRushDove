return {
	required_templates = {"kr1.generations.kr3.templates.level_013_templates", "kr1.template_groups.birds", "kr1.template_groups.decal_metropolis"},
	locked_hero = false,
	level_terrain_style = "tower_holder_ancient_metropolis",
	max_upgrade_level = 6,
	entities_list = {
		{
			portal_tag = 32,
			template = "aura_metropolis_portal",
			pos = v(736, 185)
		},
		{
			portal_tag = 22,
			template = "aura_metropolis_portal",
			pos = v(801, 319)
		},
		{
			portal_tag = 12,
			template = "aura_metropolis_portal",
			pos = v(890, 516)
		},
		{
			portal_tag = 42,
			template = "aura_metropolis_portal",
			pos = v(725, 532)
		},
		{
			template = "background_sounds",
			sounds = {"MetropolisAmbienceSound"}
		},
		{
			template = "birds_formation_controller",
			time = 3.5,
			from = v(1217, 351),
			names = {"decal_bird_duck", "decal_bird_duck", "decal_bird_duck", "decal_bird_duck", "decal_bird_duck"},
			offsets = {v(0, 0), v(19, 1), v(38, 4), v(9, -17), v(19, -34)},
			to = v(573, 856)
		},
		{
			template = "birds_formation_controller",
			time = 4,
			from = v(797, -73),
			names = {"decal_bird_duck"},
			offsets = {v(0, 0)},
			to = v(-200, 768)
		},
		{
			template = "birds_formation_controller",
			time = 3,
			from = v(474, -69),
			names = {"decal_bird_red", "decal_bird_red"},
			offsets = {v(0, 0), v(0, -30)},
			to = v(1234, 589)
		},
		{
			template = "crystal_arcane",
			pos = v(494, 203)
		},
		{
			template = "crystal_arcane",
			pos = v(499, 513)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage13_0001",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 660,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage13_0003",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 470,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage13_0002",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(373, 77)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(46, 370)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(292, 51)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(439, 51)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(22, 307)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(22, 424)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0013",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0022",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0020",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0005",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0019",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0009",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0024",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0023",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0007",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0027",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0018",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0021",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0028",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0026",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0016",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0010",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0025",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0006",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0014",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0015",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0017",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0030",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0012",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0011",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0008",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage13_0029",
			pos = v(512, 384)
		},
		{
			["editor.tag"] = 51,
			template = "decal_metropolis_portal",
			detection_tags = {51, 42},
			pos = v(631, 114)
		},
		{
			["editor.tag"] = 71,
			template = "decal_metropolis_portal",
			detection_tags = {71, 32},
			pos = v(120, 143)
		},
		{
			["editor.tag"] = 32,
			template = "decal_metropolis_portal",
			detection_tags = {32},
			pos = v(736, 185)
		},
		{
			["editor.tag"] = 22,
			template = "decal_metropolis_portal",
			detection_tags = {22},
			pos = v(801, 319)
		},
		{
			["editor.tag"] = 61,
			template = "decal_metropolis_portal",
			detection_tags = {61, 22},
			pos = v(466, 389)
		},
		{
			["editor.tag"] = 12,
			template = "decal_metropolis_portal",
			detection_tags = {12},
			pos = v(890, 516)
		},
		{
			["editor.tag"] = 42,
			template = "decal_metropolis_portal",
			detection_tags = {42},
			pos = v(725, 532)
		},
		{
			["editor.tag"] = 41,
			template = "decal_metropolis_portal",
			detection_tags = {41, 12},
			pos = v(240, 573)
		},
		{
			template = "decal_s13_relic_book",
			pos = v(741, 381)
		},
		{
			template = "decal_s13_relic_broom",
			pos = v(14, 219)
		},
		{
			template = "decal_s13_relic_hat",
			pos = v(174, 590)
		},
		{
			template = "decal_static",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "stage13_over2",
			pos = v(91, 240),
			["render.sprites[1].anchor"] = v(0.5, 0.171429),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["render.sprites[1].sort_y"] = 475,
			template = "decal_static",
			["editor.game_mode"] = 2,
			["render.sprites[1].name"] = "stage13_ironHeroicDecals_0002",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 425,
			template = "decal_static",
			["editor.game_mode"] = 3,
			["render.sprites[1].name"] = "stage13_ironHeroicDecals_0001",
			pos = v(512, 384)
		},
		{
			["editor.r"] = -0.349066,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 260,
			pos = v(978, 231)
		},
		{
			["editor.r"] = -0.349066,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 260,
			pos = v(978, 277)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 250,
			pos = v(978, 517)
		},
		{
			template = "mega_spawner",
			load_file = "level_013_spawner"
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_barrack_1",
			["editor.game_mode"] = 0,
			["barrack.rally_pos"] = v(565, 570),
			pos = v(565, 621),
			["tower.default_rally_pos"] = v(565, 570)
		},
		{
			["tower.holder_id"] = "25",
			template = "tower_black_baby_dragon",
			["editor.game_mode"] = 1,
			pos = v(790, 425),
			["tower.default_rally_pos"] = v(840, 475)
		},
		{
			["tower.holder_id"] = "25",
			template = "tower_black_baby_dragon",
			["editor.game_mode"] = 3,
			pos = v(790, 425),
			["tower.default_rally_pos"] = v(840, 475)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(304, 116),
			["tower.default_rally_pos"] = v(385, 86)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(868, 152),
			["tower.default_rally_pos"] = v(862, 247)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(395, 175),
			["tower.default_rally_pos"] = v(453, 131)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(202, 236),
			["tower.default_rally_pos"] = v(210, 329)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(732, 252),
			["tower.default_rally_pos"] = v(811, 221)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(915, 294),
			["tower.default_rally_pos"] = v(929, 248)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(400, 318),
			["tower.default_rally_pos"] = v(396, 264)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(286, 370),
			["tower.default_rally_pos"] = v(272, 301)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(141, 398),
			["tower.default_rally_pos"] = v(135, 347)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(331, 499),
			["tower.default_rally_pos"] = v(346, 589)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(689, 589),
			["tower.default_rally_pos"] = v(631, 556)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(418, 624),
			["tower.default_rally_pos"] = v(428, 565)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_baby_ashbite",
			["editor.game_mode"] = 1,
			pos = v(615, 382),
			["tower.default_rally_pos"] = v(615, 382)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_baby_ashbite",
			["editor.game_mode"] = 2,
			pos = v(615, 382),
			["tower.default_rally_pos"] = v(615, 382)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		locked_towers = {"tower_build_archer", "tower_build_engineer"}
	}},
	unlock_towers = {"tower_baby_ashbite"},
	nav_mesh = {
		{5, 12, nil, 10},
		{25, nil, 11, 14},
		{4, 14, 8, 6},
		{nil, 25, 3, 6},
		{9, 12, 1, 10},
		{4, 4, 3},
		{11, nil, 12, 12},
		{3, 9, 13, 13},
		{14, 12, 5, 8},
		{9, 5, 1, 13},
		[11] = {2, nil, 7, 14},
		[12] = {14, 7, 1, 5},
		[13] = {8, 10, 10},
		[14] = {25, 2, 9, 3},
		[25] = {nil, 2, 14, 4}
	},
	required_sounds = {
		"music_stage61",
		"MetropolisAmbienceSounds",
		"ElvesLevelThirteen",
		"ElvesCrystalPlant",
		"ElvesCreepArachnomancerSpiderSpawn",
		"ElvesCreepAvenger",
		"ElvesCreepEvoker",
		"ElvesCreepGolem",
		"ElvesCreepRazorboar",
		"ElvesCreepSonOfMactans",
		"ElvesScourger"
	},
	required_textures = {"go_enemies_ancient_metropolis", "go_stage61", "go_stage61_bg", "go_stages_ancient_metropolis"}
}
