return {
	required_templates = {"kr1.generations.kr1.templates.level_003_templates", "kr1.template_groups.decal_sheep", "kr1.template_groups.decal_mill", "kr1.template_groups.decal_fish", "kr1.template_groups.decal_water"},
	locked_hero = false,
	level_terrain_style = "tower_holder_grass",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_3",
			pos = v(512, 384)
		},
		{
			template = "decal_boat_big",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_boat_big_idle",
			pos = v(345, 77),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_boat_small",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_boat_small_idle",
			pos = v(327, 65),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(53, 301)
		},
		{
			template = "decal_fish",
			["render.sprites[1].r"] = 0,
			pos = v(76, 105),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_fish",
			["render.sprites[1].r"] = 0,
			pos = v(207, 106),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_mill_big",
			pos = v(814, 683)
		},
		{
			template = "decal_mill_small",
			pos = v(865, 698)
		},
		{
			template = "decal_sheep_big",
			pos = v(648, 60)
		},
		{
			template = "decal_sheep_big",
			pos = v(664, 93)
		},
		{
			template = "decal_sheep_big",
			pos = v(620, 103)
		},
		{
			template = "decal_sheep_big",
			pos = v(659, 668)
		},
		{
			template = "decal_sheep_small",
			pos = v(689, 67)
		},
		{
			template = "decal_sheep_small",
			pos = v(599, 76)
		},
		{
			template = "decal_sheep_small",
			pos = v(682, 655)
		},
		{
			template = "decal_water_spark",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_spark_play",
			pos = v(-115, 23),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_spark",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_spark_play",
			pos = v(11, 35),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_spark",
			["render.sprites[1].r"] = 2.081668e-17,
			["render.sprites[1].name"] = "decal_water_spark_play",
			pos = v(377, 43),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_spark",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_spark_play",
			pos = v(181, 45),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_spark",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_spark_play",
			pos = v(82, 57),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_spark",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_spark_play",
			pos = v(-29, 59),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_spark",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_spark_play",
			pos = v(33, 90),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_spark",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_spark_play",
			pos = v(226, 93),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_spark",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_spark_play",
			pos = v(91, 99),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_spark",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_spark_play",
			pos = v(163, 102),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = 0.174533,
			template = "decal_water_wave",
			["delayed_play.max_delay"] = 3,
			pos = v(-157, 34),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = 0.71384,
			template = "decal_water_wave",
			["delayed_play.max_delay"] = 3,
			pos = v(-47, 88),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = 0,
			template = "decal_water_wave",
			["delayed_play.max_delay"] = 3,
			pos = v(118, 129),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = 0,
			template = "decal_water_wave",
			["delayed_play.max_delay"] = 3,
			pos = v(213, 129),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 267,
			pos = v(991, 404)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 261,
			pos = v(994, 575)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(423, 153),
			["tower.default_rally_pos"] = v(458, 240)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(798, 164),
			["tower.default_rally_pos"] = v(728, 244)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(325, 190),
			["tower.default_rally_pos"] = v(329, 294)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(619, 258),
			["tower.default_rally_pos"] = v(618, 207)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(517, 288),
			["tower.default_rally_pos"] = v(521, 229)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(410, 331),
			["tower.default_rally_pos"] = v(329, 294)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(655, 395),
			["tower.default_rally_pos"] = v(655, 348)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(487, 496),
			["tower.default_rally_pos"] = v(532, 439)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(595, 521),
			["tower.default_rally_pos"] = v(596, 471)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(710, 523),
			["tower.default_rally_pos"] = v(707, 469)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(404, 615),
			["tower.default_rally_pos"] = v(408, 557)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_grass",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(500, 638),
			["tower.default_rally_pos"] = v(502, 593)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_mage_3", "tower_engineer_3"}
	}, {
		locked_hero = true,
		max_upgrade_level = 3,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_mage_3", "tower_engineer_3"}
	}, {
		locked_hero = true,
		max_upgrade_level = 3,
		locked_towers = {"tower_archer_3", "tower_barrack_3", "tower_mage_3", "tower_build_engineer"}
	}},
	nav_mesh = {
		{nil, 8, 3, 4},
		{3, 8, 9, 6},
		{1, 8, 2, 4},
		{nil, 3, 6, 5},
		{7, 4, 6, 11},
		{5, 2, 12, 11},
		{nil, 4, 5},
		{3, nil, 9, 2},
		{8, nil, nil, 2},
		{11, 12, nil, 11},
		{5, 6, 10},
		{6, 2, nil, 10}
	},
	required_sounds = {"music_stage03"},
	required_textures = {"go_enemies_grass", "go_stages_grass", "go_stage03_bg"}
}
