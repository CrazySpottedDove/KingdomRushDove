return {
	required_templates = {"kr1.generations.kr3.templates.level_018_templates", "kr1.template_groups.decal_hr_crystal_skull"},
	custom_spawn_pos = v(180, 356),
	entities_list = {
		{
			sounds = {"ElvenWoodsAmbienceSound"},
			template = "background_sounds"
		},
		{
			pos = v(836, 460),
			template = "crystal_unstable"
		},
		{
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage18_0002",
			["render.sprites[1].sort_y"] = 676,
			["render.sprites[1].z"] = 3000,
			template = "decal_background"
		},
		{
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage18_0003",
			["render.sprites[1].sort_y"] = 455,
			["render.sprites[1].z"] = 3000,
			template = "decal_background"
		},
		{
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage18_0001",
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		{
			["editor.exit_id"] = 1,
			pos = v(719, 73),
			template = "decal_defend_point"
		},
		{
			["editor.exit_id"] = 3,
			pos = v(501, 75),
			template = "decal_defend_point"
		},
		{
			["editor.exit_id"] = 2,
			pos = v(48, 173),
			template = "decal_defend_point"
		},
		{
			["editor.tag"] = 0,
			pos = v(419, 53),
			template = "decal_defense_flag"
		},
		{
			["editor.tag"] = 0,
			pos = v(581, 53),
			template = "decal_defense_flag"
		},
		{
			["editor.tag"] = 0,
			pos = v(644, 53),
			template = "decal_defense_flag"
		},
		{
			["editor.tag"] = 0,
			pos = v(798, 53),
			template = "decal_defense_flag"
		},
		{
			["editor.tag"] = 0,
			pos = v(33, 99),
			template = "decal_defense_flag"
		},
		{
			["editor.tag"] = 0,
			pos = v(33, 224),
			template = "decal_defense_flag"
		},
		{
			["delayed_play.achievement_flag"] = {"MITCHELL_HEDGES", 4},
			pos = v(757, 578),
			["render.sprites[1].flip_x"] = true,
			template = "decal_hr_crystal_skull"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(718, 608),
			template = "decal_s18_boss_head"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(718, 608),
			template = "decal_s18_boss_head"
		},
		{
			pos = v(816, 616),
			template = "decal_s18_flag_head"
		},
		{
			pos = v(461, 470),
			template = "decal_s18_roadrunner_bush"
		},
		{
			pos = v(73, 295),
			template = "decal_s18_statue"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 5,
			["editor.r"] = 0.10472,
			pos = v(982, 494),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 2,
			["editor.r"] = 1.570796,
			pos = v(316, 633),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 1,
			["editor.r"] = 1.570796,
			pos = v(286, 675),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 3,
			["editor.r"] = 1.570796,
			pos = v(345, 675),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 6,
			["editor.r"] = 1.570796,
			pos = v(527, 717),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 4,
			["editor.r"] = 1.570796,
			pos = v(576, 717),
			template = "editor_wave_flag"
		},
		{
			pos = v(110, 365),
			["render.sprites[1].anchor"] = v(0.5, 0.142857),
			["render.sprites[1].name"] = "stage_18_bushes2",
			spawn_node_offset = 3,
			["spawner.name"] = "trail0",
			["spawner.pi"] = 9,
			["spawner.pos_offset"] = v(-40, 15),
			template = "gnoll_bush_spawner"
		},
		{
			pos = v(463, 483),
			["render.sprites[1].anchor"] = v(0.5, 0.378378),
			["render.sprites[1].name"] = "stage_18_bushes1",
			spawn_node_offset = 3,
			["spawner.name"] = "trail1",
			["spawner.pi"] = 8,
			template = "gnoll_bush_spawner"
		},
		{
			load_file = "level_018_spawner",
			template = "mega_spawner"
		},
		{
			["editor.game_mode"] = 3,
			template = "taunts_s18_defeated_controller"
		},
		{
			["editor.game_mode"] = 2,
			template = "taunts_s18_defeated_controller"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(521, 181),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(612, 218),
			["tower.holder_id"] = "02",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "02"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(904, 181),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(818, 218),
			["tower.holder_id"] = "09",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "09"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(363, 183),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(309, 137),
			["tower.holder_id"] = "08",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "08"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(716, 230),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(717, 171),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(157, 269),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(170, 216),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(367, 283),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(273, 302),
			["tower.holder_id"] = "07",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "07"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(775, 317),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(870, 322),
			["tower.holder_id"] = "05",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "05"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(574, 337),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(513, 289),
			["tower.holder_id"] = "06",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "06"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(205, 364),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(309, 408),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(409, 425),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(406, 366),
			["tower.holder_id"] = "03",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "03"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(337, 508),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(239, 520),
			["tower.holder_id"] = "04",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "04"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(439, 532),
			template = "tower_holder_hulking_rage",
			["tower.default_rally_pos"] = v(540, 543),
			["tower.holder_id"] = "01",
			["tower.terrain_style"] = "tower_holder_hulking_rage",
			["ui.nav_mesh_id"] = "01"
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{}, {}, {
		locked_towers = {"tower_build_engineer", "tower_build_mage"}
	}},
	level_terrain_style = "tower_holder_hulking_rage",
	locked_hero = false,
	max_upgrade_level = 6,
	nav_mesh = {
		{
			[1] = 5,
			[3] = 4,
			[4] = 3
		},
		{10, 6, 8},
		{6, 4, 12, 7},
		{
			[1] = 1,
			[3] = 12,
			[4] = 3
		},
		{
			[1] = 9,
			[3] = 6,
			[4] = 10
		},
		{5, 1, 3, 2},
		{6, 3, 12, 8},
		{2, 7, 11},
		{
			[2] = 5,
			[3] = 10
		},
		{9, 5, 2},
		{8, 12},
		{
			[1] = 7,
			[2] = 4,
			[4] = 11
		}
	},
	required_sounds = {"music_stage66", "ElvesLevelHRSounds", "ElvesUnstableCrystalSounds", "ElvenWoodsAmbienceSounds", "ElvesRoadRunnerSpecialSounds", "ElvesCreepHyena", "ElvesBossBramSounds"},
	required_textures = {"go_enemies_elven_woods", "go_enemies_hulking_rage", "go_stage66", "go_stage66_bg", "go_stages_hulking_rage"}
}
