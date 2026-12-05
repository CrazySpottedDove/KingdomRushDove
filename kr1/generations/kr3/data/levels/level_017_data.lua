return {
	required_templates = {"kr1.generations.kr3.templates.level_017_templates", "kr1.template_groups.decal_hr_crystal_skull"},
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"HulkingRageAmbienceSound"}
		},
		{
			template = "crystal_unstable",
			pos = v(290, 455)
		},
		{
			template = "crystal_unstable",
			pos = v(861, 544)
		},
		{
			template = "decal_background",
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage17_0002",
			["render.sprites[1].sort_y"] = 620,
			["render.sprites[1].z"] = 3000
		},
		{
			template = "decal_background",
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage17_0001",
			["render.sprites[1].z"] = 1000
		},
		{
			template = "decal_defend_point",
			["editor.exit_id"] = 2,
			pos = v(334, 60)
		},
		{
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			pos = v(535, 60)
		},
		{
			template = "decal_defend_point",
			["editor.exit_id"] = 3,
			pos = v(810, 60)
		},
		{
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(265, 60)
		},
		{
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(391, 60)
		},
		{
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(470, 60)
		},
		{
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(605, 60)
		},
		{
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(743, 60)
		},
		{
			template = "decal_defense_flag",
			["editor.tag"] = 0,
			pos = v(882, 60)
		},
		{
			template = "decal_hr_cart",
			pos = v(644, 622)
		},
		{
			template = "decal_hr_crystal_skull",
			["delayed_play.achievement_flag"] = {"MITCHELL_HEDGES", 2},
			pos = v(980, 339)
		},
		{
			template = "decal_hr_worker_a",
			pos = v(186, 619)
		},
		{
			template = "decal_hr_worker_a",
			pos = v(684, 659)
		},
		{
			template = "decal_hr_worker_b",
			pos = v(649, 662)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 240,
			["editor.path_id"] = 5,
			["editor.r"] = 2.9147,
			pos = v(32, 455)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 240,
			["editor.path_id"] = 4,
			["editor.r"] = -0.279253,
			pos = v(986, 537)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 240,
			["editor.path_id"] = 2,
			["editor.r"] = 1.570796,
			pos = v(357, 682)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 240,
			["editor.path_id"] = 1,
			["editor.r"] = 1.570796,
			pos = v(328, 720)
		},
		{
			template = "editor_wave_flag",
			["editor.len"] = 240,
			["editor.path_id"] = 3,
			["editor.r"] = 1.570796,
			pos = v(387, 720)
		},
		{
			template = "gnoll_bush_spawner",
			pos = v(980, 246),
			spawn_node_offset = 3,
			["spawner.name"] = "trail0",
			["spawner.pi"] = 6
		},
		{
			template = "malik_slave_controller",
			["editor.game_mode"] = 1,
			pos = v(0, 0)
		},
		{
			template = "mega_spawner",
			load_file = "level_017_spawner"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(463, 205),
			["tower.default_rally_pos"] = v(540, 282),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(685, 223),
			["tower.default_rally_pos"] = v(570, 221),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(348, 233),
			["tower.default_rally_pos"] = v(310, 180),
			["tower.holder_id"] = "13",
			["ui.nav_mesh_id"] = "13"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(887, 233),
			["tower.default_rally_pos"] = v(782, 238),
			["tower.holder_id"] = "08",
			["ui.nav_mesh_id"] = "08"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(141, 243),
			["tower.default_rally_pos"] = v(247, 256),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(395, 309),
			["tower.default_rally_pos"] = v(392, 402),
			["tower.holder_id"] = "04",
			["ui.nav_mesh_id"] = "04"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(629, 323),
			["tower.default_rally_pos"] = v(695, 395),
			["tower.holder_id"] = "09",
			["ui.nav_mesh_id"] = "09"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(157, 349),
			["tower.default_rally_pos"] = v(260, 366),
			["tower.holder_id"] = "05",
			["ui.nav_mesh_id"] = "05"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(559, 423),
			["tower.default_rally_pos"] = v(639, 476),
			["tower.holder_id"] = "02",
			["ui.nav_mesh_id"] = "02"
		},
		{
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(211, 501),
			["tower.default_rally_pos"] = v(166, 450),
			["tower.holder_id"] = "07",
			["ui.nav_mesh_id"] = "07"
		},
		{
			template = "tower_holder_hulking_rage",
			["editor.game_mode"] = 0,
			pos = v(774, 452),
			["tower.default_rally_pos"] = v(833, 400),
			["tower.holder_id"] = "03",
			["ui.nav_mesh_id"] = "03"
		},
		{
			template = "tower_holder_hulking_rage",
			["editor.game_mode"] = 0,
			pos = v(688, 542),
			["tower.default_rally_pos"] = v(591, 539),
			["tower.holder_id"] = "01",
			["ui.nav_mesh_id"] = "01"
		},
		{
			template = "tower_holder_hulking_rage",
			["editor.game_mode"] = 0,
			pos = v(429, 571),
			["tower.default_rally_pos"] = v(338, 554),
			["tower.holder_id"] = "06",
			["ui.nav_mesh_id"] = "06"
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		locked_towers = {"tower_build_archer", "tower_build_mage"}
	}},
	level_terrain_style = "tower_holder_hulking_rage",
	locked_hero = false,
	max_upgrade_level = 6,
	nav_mesh = {
		{3, nil, 6, 3},
		{3, 6, 4, 9},
		{nil, 1, 2, 8},
		{9, 2, 5, 13},
		{4, 7, nil, 12},
		{1, nil, 7, 2},
		{6, 6, nil, 5},
		{nil, 3, 11},
		{3, 2, 4, 11},
		{11, 4, 13},
		{8, 9, 10},
		{13, 5},
		{10, 4, 12}
	},
	required_sounds = {"music_stage65", "ElvesLevelHRSounds", "ElvesHeroBabyMalik", "ElvesUnstableCrystalSounds", "ElvenWoodsAmbienceSounds", "ElvesCreepHyena", "ElvesMalikSpecialSounds"},
	required_textures = {"go_enemies_elven_woods", "go_enemies_hulking_rage", "go_stage65", "go_stage65_bg", "go_hero_baby_malik", "go_stages_hulking_rage"}
}
