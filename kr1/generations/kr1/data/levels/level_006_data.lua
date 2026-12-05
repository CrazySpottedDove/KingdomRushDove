return {
	locked_hero = false,
	level_terrain_style = "tower_holder_grass",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_6",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y"] = 100,
			["render.sprites[1].z"] = 1000,
			template = "decal_background",
			["editor.game_mode"] = 2,
			["render.sprites[1].name"] = "stage6_boss_corpse",
			pos = v(810, 675)
		},
		{
			["render.sprites[1].sort_y"] = 100,
			["render.sprites[1].z"] = 1000,
			template = "decal_background",
			["editor.game_mode"] = 3,
			["render.sprites[1].name"] = "stage6_boss_corpse",
			pos = v(810, 675)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(510, 673)
		},
		{
			["editor.r"] = -1.577778,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(489, 59)
		},
		{
			["editor.r"] = -1.577778,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(534, 59)
		},
		{
			["editor.r"] = -0.216421,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(996, 221)
		},
		{
			["editor.r"] = -2.921681,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(56, 255)
		},
		{
			["editor.r"] = -0.356047,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(996, 268)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 1,
			["nav_rally.center"] = v(290, 390),
			["nav_rally.pos"] = v(290, 390),
			pos = v(290, 390)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 2,
			["nav_rally.center"] = v(290, 390),
			["nav_rally.pos"] = v(290, 390),
			pos = v(290, 390)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 1,
			["nav_rally.center"] = v(340, 390),
			["nav_rally.pos"] = v(340, 390),
			pos = v(340, 390)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 2,
			["nav_rally.center"] = v(340, 390),
			["nav_rally.pos"] = v(340, 390),
			pos = v(340, 390)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 1,
			["nav_rally.center"] = v(690, 390),
			["nav_rally.pos"] = v(690, 390),
			pos = v(690, 390)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 2,
			["nav_rally.center"] = v(690, 390),
			["nav_rally.pos"] = v(690, 390),
			pos = v(690, 390)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 1,
			["nav_rally.center"] = v(740, 390),
			["nav_rally.pos"] = v(740, 390),
			pos = v(740, 390)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 2,
			["nav_rally.center"] = v(740, 390),
			["nav_rally.pos"] = v(740, 390),
			pos = v(740, 390)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 1,
			["nav_rally.center"] = v(472, 580),
			["nav_rally.pos"] = v(472, 580),
			pos = v(472, 580)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 2,
			["nav_rally.center"] = v(472, 580),
			["nav_rally.pos"] = v(472, 580),
			pos = v(472, 580)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 1,
			["nav_rally.center"] = v(512, 580),
			["nav_rally.pos"] = v(512, 580),
			pos = v(512, 580)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 2,
			["nav_rally.center"] = v(512, 580),
			["nav_rally.pos"] = v(512, 580),
			pos = v(512, 580)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 1,
			["nav_rally.center"] = v(552, 580),
			["nav_rally.pos"] = v(552, 580),
			pos = v(552, 580)
		},
		{
			template = "soldier_s6_imperial_guard",
			["editor.game_mode"] = 2,
			["nav_rally.center"] = v(552, 580),
			["nav_rally.pos"] = v(552, 580),
			pos = v(552, 580)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(391, 161),
			["tower.default_rally_pos"] = v(481, 210)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "1",
			pos = v(391, 161),
			["tower.default_rally_pos"] = v(481, 210)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "1",
			pos = v(391, 161),
			["tower.default_rally_pos"] = v(481, 210)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(629, 161),
			["tower.default_rally_pos"] = v(544, 213)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(629, 161),
			["tower.default_rally_pos"] = v(544, 213)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(629, 161),
			["tower.default_rally_pos"] = v(544, 213)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(209, 310),
			["tower.default_rally_pos"] = v(212, 262)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "3",
			pos = v(209, 310),
			["tower.default_rally_pos"] = v(212, 262)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "3",
			pos = v(209, 310),
			["tower.default_rally_pos"] = v(212, 262)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(408, 316),
			["tower.default_rally_pos"] = v(406, 267)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(408, 316),
			["tower.default_rally_pos"] = v(406, 267)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "4",
			pos = v(408, 316),
			["tower.default_rally_pos"] = v(406, 267)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(609, 316),
			["tower.default_rally_pos"] = v(607, 274)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "6",
			pos = v(609, 316),
			["tower.default_rally_pos"] = v(607, 274)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "6",
			pos = v(609, 316),
			["tower.default_rally_pos"] = v(607, 274)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(510, 318),
			["tower.default_rally_pos"] = v(508, 272)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(510, 318),
			["tower.default_rally_pos"] = v(508, 272)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(510, 318),
			["tower.default_rally_pos"] = v(508, 272)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(806, 318),
			["tower.default_rally_pos"] = v(803, 262)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(806, 318),
			["tower.default_rally_pos"] = v(803, 262)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(806, 318),
			["tower.default_rally_pos"] = v(803, 262)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(302, 454),
			["tower.default_rally_pos"] = v(298, 405)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "8",
			pos = v(302, 454),
			["tower.default_rally_pos"] = v(298, 405)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(403, 454),
			["tower.default_rally_pos"] = v(400, 402)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(403, 454),
			["tower.default_rally_pos"] = v(400, 402)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(403, 454),
			["tower.default_rally_pos"] = v(400, 402)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(619, 454),
			["tower.default_rally_pos"] = v(611, 405)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "10",
			pos = v(619, 454),
			["tower.default_rally_pos"] = v(611, 405)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "10",
			pos = v(619, 454),
			["tower.default_rally_pos"] = v(611, 405)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(719, 454),
			["tower.default_rally_pos"] = v(707, 411)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "11",
			pos = v(719, 454),
			["tower.default_rally_pos"] = v(707, 411)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(623, 593),
			["tower.default_rally_pos"] = v(615, 548)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "12",
			pos = v(623, 593),
			["tower.default_rally_pos"] = v(615, 548)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "12",
			pos = v(623, 593),
			["tower.default_rally_pos"] = v(615, 548)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "15",
			pos = v(289, 595),
			["tower.default_rally_pos"] = v(289, 543)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "15",
			pos = v(289, 595),
			["tower.default_rally_pos"] = v(289, 543)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "15",
			pos = v(289, 595),
			["tower.default_rally_pos"] = v(289, 543)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "14",
			pos = v(391, 595),
			["tower.default_rally_pos"] = v(384, 543)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "14",
			pos = v(391, 595),
			["tower.default_rally_pos"] = v(384, 543)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "14",
			pos = v(391, 595),
			["tower.default_rally_pos"] = v(384, 543)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_grass",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(720, 596),
			["tower.default_rally_pos"] = v(720, 548)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_grass",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "13",
			pos = v(720, 596),
			["tower.default_rally_pos"] = v(720, 548)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_grass",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "13",
			pos = v(720, 596),
			["tower.default_rally_pos"] = v(720, 548)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_mage_3",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "8",
			pos = v(302, 454),
			["tower.default_rally_pos"] = v(298, 405)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_mage_3",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "11",
			pos = v(719, 454),
			["tower.default_rally_pos"] = v(707, 411)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {}
	}, {
		locked_hero = true,
		max_upgrade_level = 4,
		locked_towers = {}
	}, {
		locked_hero = true,
		max_upgrade_level = 4,
		locked_towers = {"tower_build_archer", "tower_build_mage", "tower_build_engineer"}
	}},
	unlock_towers = {"tower_arcane_wizard", "tower_paladin"},
	nav_mesh = {
		{2, 4, 3},
		{7, 6, 1},
		{4, 8, nil, 1},
		{5, 9, 3, 1},
		{6, 9, 4, 2},
		{7, 10, 5, 2},
		{nil, 11, 6, 2},
		{9, 15, 3, 3},
		{10, 14, 8, 4},
		{11, 12, 9, 6},
		{7, 13, 10, 7},
		{13, nil, 14, 10},
		{nil, nil, 12, 11},
		{12, nil, 15, 9},
		{14, nil, nil, 8}
	},
	required_sounds = {"music_stage06"},
	required_textures = {"go_enemies_grass", "go_stages_grass", "go_stage06", "go_stage06_bg"}
}
