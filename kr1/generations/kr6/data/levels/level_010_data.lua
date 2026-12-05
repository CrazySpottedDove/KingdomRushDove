return {
	required_templates = {"kr1.generations.kr6.templates.level_010_templates"},
	custom_spawn_pos = {{
		pos = v(1118, 381)
	}, {
		pos = v(1118, 239)
	}, {
		pos = v(981, 435)
	}, {
		pos = v(981, 239)
	}},
	custom_start_pos = {
		pos = v(620, 360),
		zoom = 1.3
	},
	entities_list = {
		{
			paths_involved = {},
			pid = 3,
			pos = v(196, 369),
			template = "aura_stage_210_puddle_entrance"
		},
		{
			pid = 2,
			pos = v(196, 369),
			template = "aura_stage_210_puddle_entrance"
		},
		{
			pid = 6,
			pos = v(418, 374),
			template = "aura_stage_210_puddle_entrance"
		},
		{
			pid = 6,
			pos = v(639, 197),
			template = "aura_stage_210_puddle_exit"
		},
		{
			pid = 2,
			pos = v(639, 197),
			template = "aura_stage_210_puddle_exit"
		},
		{
			pid = 3,
			pos = v(436, 436),
			template = "aura_stage_210_puddle_exit"
		},
		{
			max_delay = 13,
			min_delay = 7,
			only_on_preparation = true,
			sounds = {"Terrain2Ambience"},
			template = "background_sounds"
		},
		{
			pos = v(512, 384),
			template = "controller_stage_210_jt_icicles"
		},
		{
			pos = v(512, 384),
			template = "controller_stage_210_jt_swipe"
		},
		{
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage210_0001",
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 4,
			pos = v(1118, 239),
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 4,
			pos = v(1118, 381),
			template = "decal_defend_point"
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			pos = v(1118, 189),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			pos = v(1118, 288),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			pos = v(1118, 328),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			pos = v(1118, 434),
			template = "decal_defense_flag"
		},
		{
			pos = v(509, 377),
			["shoot_pos.pos"] = v(960, 444),
			template = "decal_stage_210_at_at"
		},
		{
			pos = v(509, 377),
			template = "decal_stage_210_sasquatch"
		},
		{
			pos = v(731, 662),
			template = "decal_stage_210_jacuzzi"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_210_jt_door"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_210_mask_1"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_210_mask_2"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_210_mask_3"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_210_mask_5"
		},
		{
			pos = v(-88, 428),
			template = "decal_stage_210_waterfall"
		},
		{
			paths = {2},
			pos = v(614, 232),
			template = "decal_stage_210_well"
		},
		{
			paths = {2, 3},
			pos = v(177, 380),
			template = "decal_stage_210_well"
		},
		{
			paths = {6},
			pos = v(424, 396),
			template = "decal_stage_210_well"
		},
		{
			["editor.len"] = 170,
			["editor.path_id"] = 1,
			["editor.r"] = -3.141593,
			pos = v(-64, 246),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 2,
			["editor.r"] = -4.014257,
			pos = v(-27, 488),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 3,
			["editor.r"] = -4.014257,
			pos = v(8, 516),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 4,
			["editor.r"] = -4.014257,
			pos = v(125, 561),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 5,
			["editor.r"] = -4.014257,
			pos = v(157, 593),
			template = "editor_wave_flag"
		},
		{
			pos = v(731, 662),
			template = "ps_stage_210_jacuzzi"
		},
		{
			pos = v(524, 769),
			template = "ps_stage_210_snow"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(367, 258),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(365, 192),
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(367, 258),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(365, 192),
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(367, 258),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(365, 192),
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(367, 258),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(365, 192),
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(367, 258),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(365, 192),
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(367, 258),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(365, 192),
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(904, 348),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(903, 460),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(904, 348),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(903, 460),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(904, 348),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(903, 460),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(904, 348),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(903, 460),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(904, 348),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(903, 460),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(904, 348),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(903, 460),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(112, 477),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(55, 440),
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(112, 477),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(55, 440),
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(112, 477),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(55, 440),
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(112, 477),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(55, 440),
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(112, 477),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(55, 440),
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(112, 477),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(55, 440),
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(496, 222),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(494, 166),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(496, 222),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(494, 166),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(496, 222),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(494, 166),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(496, 222),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(494, 166),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(496, 222),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(494, 166),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(496, 222),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(494, 166),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(757, 225),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(763, 161),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(757, 225),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(763, 161),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(757, 225),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(763, 161),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(757, 225),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(763, 161),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(757, 225),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(763, 161),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(757, 225),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(763, 161),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(242, 262),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(238, 200),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(242, 262),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(238, 200),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(242, 262),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(238, 200),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(242, 262),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(238, 200),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(242, 262),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(238, 200),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(242, 262),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(238, 200),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(126, 266),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(124, 204),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(126, 266),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(124, 204),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(126, 266),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(124, 204),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(126, 266),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(124, 204),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(126, 266),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(124, 204),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(126, 266),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(124, 204),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(633, 298),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(733, 341),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(633, 298),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(733, 341),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(633, 298),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(733, 341),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(633, 298),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(733, 341),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(633, 298),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(733, 341),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(633, 298),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(733, 341),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(975, 301),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(941, 240),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(975, 301),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(941, 240),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(975, 301),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(941, 240),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(975, 301),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(941, 240),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(975, 301),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(941, 240),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(975, 301),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(941, 240),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(798, 387),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(691, 385),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(798, 387),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(691, 385),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(798, 387),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(691, 385),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(798, 387),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(691, 385),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(798, 387),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(691, 385),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(798, 387),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(691, 385),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(562, 391),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(531, 462),
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(562, 391),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(531, 462),
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(562, 391),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(531, 462),
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(562, 391),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(531, 462),
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(562, 391),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(531, 462),
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(562, 391),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(531, 462),
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(305, 403),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(322, 485),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(305, 403),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(322, 485),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(305, 403),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(322, 485),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(305, 403),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(322, 485),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(305, 403),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(322, 485),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(305, 403),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(322, 485),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(203, 434),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(233, 502),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(203, 434),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(233, 502),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(203, 434),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(233, 502),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(203, 434),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(233, 502),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(203, 434),
			template = "tower_holder_terrain_2_2",
			["tower.default_rally_pos"] = v(233, 502),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(203, 434),
			template = "tower_holder_blocked_terrain_2_2",
			["tower.default_rally_pos"] = v(233, 502),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_2,
			["ui.nav_mesh_id"] = "3"
		}
	},
	ignore_walk_backwards_paths = {2, 3, 6},
	invalid_path_ranges = {{
		from = 54,
		path_id = 2,
		to = 128
	}, {
		from = 54,
		path_id = 3,
		to = 102
	}, {
		from = 60,
		path_id = 6,
		to = 104
	}},
	level_mode_overrides = {
		["1"] = {
			locked_towers = {}
		},
		["2"] = {
			locked_towers = {}
		},
		["3"] = {
			available_towers = {"tower_build_catapult", "tower_build_sunray_master"}
		},
		["5"] = {
			comment = "SPELL RUSH MODE"
		},
		["6"] = {
			comment = "HERO PARTY MODE"
		},
		["7"] = {
			comment = "BLITZ MODE"
		},
		["8"] = {
			comment = "KR1 MODE",
			max_upgrade_level = 3
		}
	},
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_2_2,
	level_terrain_type = 5,
	locked_hero = false,
	max_upgrade_level = 7,
	nav_mesh = {
		{
			["1"] = 3,
			["4"] = 2
		},
		{4, 1},
		{
			["1"] = 5,
			["3"] = 1,
			["4"] = 4
		},
		{6, 3, 2},
		{
			["1"] = 8,
			["3"] = 3,
			["4"] = 6
		},
		{7, 5, 4},
		{9, 8, 6},
		{
			["1"] = 9,
			["3"] = 5,
			["4"] = 7
		},
		{10, 8, 7},
		{13, 11, 9},
		{
			["1"] = 12,
			["3"] = 9,
			["4"] = 10
		},
		{
			["1"] = 13,
			["3"] = 11,
			["4"] = 13
		},
		{
			["2"] = 12,
			["3"] = 10
		}
	},
	required_exoskeletons = {
		"bubbles_jacuzzi_st10Def",
		"steam_jacuzzi_st10Def",
		"well_st10Def",
		"JT_stage10_death_debrisDef",
		"JT_stage10_houseDef",
		"JT_stage10_unitDef",
		"JT_stage10_unit_decalDef",
		"JT_stage10_unit_tower_fxDef",
		"easteregg_starwars_st10Def",
		"starwars_projectileDef",
		"animations_hitDef",
		"easteregg_sasquatchDef"
	},
	required_sounds = {"music_stage210", "enemies_T2", "stage_210", "terrain_2_common", "terrain_2_common_kr6"},
	required_textures = {"go_stage210_bg", "go_stage210", "go_enemies_T2"}
}
