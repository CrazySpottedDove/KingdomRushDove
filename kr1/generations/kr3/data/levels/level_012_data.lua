return {
	required_templates = {"kr1.generations.kr3.templates.level_012_templates", "kr1.template_groups.birds", "kr1.template_groups.decal_metropolis"},
	locked_hero = false,
	show_comic_idx = 3,
	level_terrain_style = "tower_holder_ancient_metropolis",
	max_upgrade_level = 6,
	custom_spawn_pos = v(46, 251),
	entities_list = {
		{
			template = "aura_metropolis_portal",
			pos = v(674, 283)
		},
		{
			template = "background_sounds",
			sounds = {"MetropolisAmbienceSound"}
		},
		{
			template = "birds_formation_controller",
			time = 4,
			from = v(1300, 500),
			names = {"decal_bird_red", "decal_bird_red", "decal_bird_red"},
			offsets = {v(0, 0), v(-104, 0), v(15, -77)},
			to = v(606, 903)
		},
		{
			template = "birds_formation_controller",
			time = 3,
			from = v(-150, 450),
			names = {"decal_bird_duck", "decal_bird_duck", "decal_bird_duck"},
			offsets = {v(0, 0), v(30, 6), v(18, 18)},
			to = v(420, 838)
		},
		{
			time = 5,
			template = "birds_formation_controller",
			from = v(974, -70),
			names = {"decal_bird_red"},
			to = v(168, 834)
		},
		{
			template = "crystal_arcane",
			pos = v(261, 380)
		},
		{
			template = "crystal_arcane",
			pos = v(605, 601)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage12_0001",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 474,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "Stage12_0002",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(46, 215)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(46, 496)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(31, 146)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(31, 275)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(31, 437)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(31, 554)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0021",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0008",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0020",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0009",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0015",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0010",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0011",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0007",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0018",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0012",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0017",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0019",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0013",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0014",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0016",
			pos = v(512, 384)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0005",
			pos = v(512, 385)
		},
		{
			template = "decal_metropolis_floating_rock",
			["render.sprites[1].z"] = 1400,
			["render.sprites[1].name"] = "Stage12_0006",
			pos = v(512, 385)
		},
		{
			template = "decal_metropolis_portal",
			["editor.tag"] = 2,
			detection_paths = {2, 4, 5, 6},
			detection_tags = {2},
			pos = v(674, 283)
		},
		{
			template = "decal_metropolis_portal",
			["editor.tag"] = 1,
			detection_paths = {2, 4, 5, 7, 8},
			detection_tags = {2, 1},
			pos = v(434, 287)
		},
		{
			template = "decal_metropolis_portal",
			["editor.tag"] = 3,
			detection_paths = {6, 9},
			detection_tags = {2, 3},
			pos = v(399, 672)
		},
		{
			template = "decal_s12_lemur",
			["nav_path.pi"] = 10,
			pos = v(0, 0)
		},
		{
			["editor.r"] = -0.10472,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(985, 136)
		},
		{
			["editor.r"] = -0.10472,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(985, 174)
		},
		{
			["editor.r"] = -0.10472,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(985, 211)
		},
		{
			["editor.r"] = -0.10472,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(985, 249)
		},
		{
			["editor.r"] = 0.418879,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 10,
			pos = v(921, 613)
		},
		{
			["editor.r"] = 0.418879,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 10,
			pos = v(883, 642)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(803, 163),
			["tower.default_rally_pos"] = v(871, 230)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(402, 164),
			["tower.default_rally_pos"] = v(309, 221)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(237, 257),
			["tower.default_rally_pos"] = v(239, 196)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(125, 282),
			["tower.default_rally_pos"] = v(125, 219)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(879, 304),
			["tower.default_rally_pos"] = v(822, 261)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(801, 358),
			["tower.default_rally_pos"] = v(745, 320)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(607, 397),
			["tower.default_rally_pos"] = v(702, 405)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(427, 440),
			["tower.default_rally_pos"] = v(380, 525)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(519, 460),
			["tower.default_rally_pos"] = v(565, 537)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(245, 519),
			["tower.default_rally_pos"] = v(246, 456)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(679, 536),
			["tower.default_rally_pos"] = v(682, 479)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_ancient_metropolis",
			["editor.game_mode"] = 0,
			pos = v(497, 606),
			["tower.default_rally_pos"] = v(498, 552)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		locked_towers = {"tower_build_engineer", "tower_build_mage"}
	}},
	nav_mesh = {
		{4, 2, 11, 3},
		{1, 7, 12, 11},
		{nil, 4, 6},
		{nil, 1, 1, 3},
		{6, 8, 10},
		{3, 9, 5},
		{2, nil, 8, 12},
		{9, 7, 10, 5},
		{12, 7, 8, 6},
		{5, 8},
		{1, 2, 12, 3},
		{11, 7, 9, 11}
	},
	required_sounds = {"music_stage60", "MetropolisAmbienceSounds", "ElvesCrystalPlant", "ElvesCreepArachnomancerSpiderSpawn", "ElvesCreepAvenger", "ElvesCreepEvoker", "ElvesCreepGolem", "ElvesCreepRazorboar", "ElvesCreepSonOfMactans", "ElvesScourger"},
	required_textures = {"go_enemies_ancient_metropolis", "go_stage60", "go_stage60_bg", "go_stages_ancient_metropolis"}
}
