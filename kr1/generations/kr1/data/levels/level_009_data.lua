return {
	required_templates = {"kr1.template_groups.decal_sheep"},
	locked_hero = false,
	level_terrain_style = "tower_holder_snow",
	max_upgrade_level = 6,
	entities_list = {
		{
			["render.sprites[1].sort_y"] = 100,
			["render.sprites[1].z"] = 1000,
			template = "decal_background",
			["editor.game_mode"] = 2,
			["render.sprites[1].name"] = "stage9_boss_corpse",
			pos = v(910, 263)
		},
		{
			["render.sprites[1].sort_y"] = 100,
			["render.sprites[1].z"] = 1000,
			template = "decal_background",
			["editor.game_mode"] = 3,
			["render.sprites[1].name"] = "stage9_boss_corpse",
			pos = v(910, 263)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_9",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].name"] = "stage9_cave1",
			["render.sprites[1].anchor.y"] = 0.08,
			template = "decal_background",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].sort_y"] = 100,
			["render.sprites[1].anchor.x"] = 0.5,
			pos = v(864, 527)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(230, 398)
		},
		{
			template = "decal_goat",
			pos = v(870, 317)
		},
		{
			template = "decal_goat",
			pos = v(289, 658)
		},
		{
			["editor.r"] = -1.542871,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 110,
			pos = v(560, 55)
		},
		{
			["editor.r"] = 0.698132,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 140,
			pos = v(780, 516)
		},
		{
			["editor.r"] = 1.466077,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 60,
			pos = v(571, 732)
		},
		{
			template = "ps_stage_snow",
			pos = v(512, 768)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(454, 158),
			["tower.default_rally_pos"] = v(424, 267)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "12",
			pos = v(454, 158),
			["tower.default_rally_pos"] = v(424, 267)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_snow",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "12",
			pos = v(454, 158),
			["tower.default_rally_pos"] = v(424, 267)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(560, 160),
			["tower.default_rally_pos"] = v(553, 250)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "8",
			pos = v(560, 160),
			["tower.default_rally_pos"] = v(553, 250)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(668, 162),
			["tower.default_rally_pos"] = v(672, 106)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(668, 162),
			["tower.default_rally_pos"] = v(672, 106)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(794, 291),
			["tower.default_rally_pos"] = v(754, 224)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "13",
			pos = v(794, 291),
			["tower.default_rally_pos"] = v(754, 224)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_snow",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "13",
			pos = v(794, 291),
			["tower.default_rally_pos"] = v(754, 224)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(494, 309),
			["tower.default_rally_pos"] = v(485, 247)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(494, 309),
			["tower.default_rally_pos"] = v(485, 247)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(593, 309),
			["tower.default_rally_pos"] = v(625, 250)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(593, 309),
			["tower.default_rally_pos"] = v(625, 250)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(693, 309),
			["tower.default_rally_pos"] = v(700, 251)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "6",
			pos = v(693, 309),
			["tower.default_rally_pos"] = v(700, 251)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(780, 363),
			["tower.default_rally_pos"] = v(714, 447)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "11",
			pos = v(780, 363),
			["tower.default_rally_pos"] = v(714, 447)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_snow",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "11",
			pos = v(780, 363),
			["tower.default_rally_pos"] = v(714, 447)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(601, 460),
			["tower.default_rally_pos"] = v(604, 403)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "1",
			pos = v(601, 460),
			["tower.default_rally_pos"] = v(604, 403)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(402, 461),
			["tower.default_rally_pos"] = v(404, 398)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "3",
			pos = v(402, 461),
			["tower.default_rally_pos"] = v(404, 398)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_snow",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "3",
			pos = v(402, 461),
			["tower.default_rally_pos"] = v(404, 398)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(502, 461),
			["tower.default_rally_pos"] = v(505, 403)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(502, 461),
			["tower.default_rally_pos"] = v(505, 403)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "15",
			pos = v(313, 490),
			["tower.default_rally_pos"] = v(386, 573)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "15",
			pos = v(313, 490),
			["tower.default_rally_pos"] = v(386, 573)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_snow",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "15",
			pos = v(313, 490),
			["tower.default_rally_pos"] = v(386, 573)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "14",
			pos = v(674, 600),
			["tower.default_rally_pos"] = v(667, 546)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "14",
			pos = v(674, 600),
			["tower.default_rally_pos"] = v(667, 546)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_snow",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "14",
			pos = v(674, 600),
			["tower.default_rally_pos"] = v(667, 546)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(574, 604),
			["tower.default_rally_pos"] = v(573, 554)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "10",
			pos = v(574, 604),
			["tower.default_rally_pos"] = v(573, 554)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_snow",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(472, 608),
			["tower.default_rally_pos"] = v(470, 555)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_snow",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(472, 608),
			["tower.default_rally_pos"] = v(470, 555)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "8",
			pos = v(560, 160),
			["tower.default_rally_pos"] = v(553, 250)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(668, 162),
			["tower.default_rally_pos"] = v(672, 106)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "4",
			pos = v(494, 309),
			["tower.default_rally_pos"] = v(485, 247)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(593, 309),
			["tower.default_rally_pos"] = v(625, 250)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "6",
			pos = v(693, 309),
			["tower.default_rally_pos"] = v(700, 251)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "1",
			pos = v(601, 460),
			["tower.default_rally_pos"] = v(604, 403)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(502, 461),
			["tower.default_rally_pos"] = v(505, 403)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "10",
			pos = v(574, 604),
			["tower.default_rally_pos"] = v(573, 554)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_mage_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(472, 608),
			["tower.default_rally_pos"] = v(470, 555)
		}
	},
	invalid_path_ranges = {{
		from = 1,
		to = 15,
		path_id = 2
	}},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {}
	}, {
		locked_hero = true,
		max_upgrade_level = 5,
		locked_towers = {}
	}, {
		locked_hero = true,
		max_upgrade_level = 5,
		locked_towers = {"tower_build_archer", "tower_build_barrack", "tower_build_engineer"}
	}},
	unlock_towers = {"tower_sorcerer", "tower_sunray"},
	nav_mesh = {
		{11, 14, 2, 6},
		{1, 10, 3, 5},
		{2, 9, 15, 4},
		{5, 3, 15, 12},
		{6, 2, 4, 8},
		{13, 1, 5, 7},
		{13, 6, 8},
		{7, 5, 12},
		{10, nil, 15, 3},
		{14, nil, 9, 2},
		{nil, 14, 6, 13},
		{8, 4, 71},
		{nil, 11, 6, 7},
		{nil, nil, 10, 1},
		{3, 9, nil, 71},
		[71] = {12, 15}
	},
	required_sounds = {"music_stage09", "JtEffects", "HeroFrost"},
	required_textures = {"go_enemies_ice", "go_stages_ice", "go_stage09", "go_stage09_bg", "go_hero_elora"}
}
