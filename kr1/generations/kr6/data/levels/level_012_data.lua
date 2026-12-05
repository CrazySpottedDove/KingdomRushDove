return {
	required_templates = {"kr1.generations.kr6.templates.level_012_templates"},
	locked_hero = false,
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_2_4,
	level_terrain_type = 5,
	max_upgrade_level = 7,
	custom_spawn_pos = {{
		pos = v(502, 51)
	}, {
		pos = v(699, 51)
	}, {
		pos = v(504, 192)
	}, {
		pos = v(718, 192)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(510, 320)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain2Ambience"}
		},
		{
			template = "controller_stage_212_elevator",
			pos = v(0, 0)
		},
		{
			flip_spawns = true,
			template = "controller_stage_212_troll_rappel_spawner",
			spawner_id = 2,
			pos = v(811, 246)
		},
		{
			template = "controller_stage_212_troll_rappel_spawner",
			spawner_id = 1,
			pos = v(453, 266)
		},
		{
			template = "controller_stage_212_troll_rappel_spawning",
			pos = v(289, 620)
		},
		{
			template = "controller_stage_212_wreak_havoc_achievement"
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage212_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = -1,
			["editor.orientation"] = 6,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(502, 51)
		},
		{
			["editor.flip"] = -1,
			["editor.orientation"] = 6,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(699, 51)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(437, 51)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(579, 51)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(622, 51)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(762, 51)
		},
		{
			template = "decal_stage_212_campfire",
			pos = v(511, 383)
		},
		{
			template = "decal_stage_212_elevator",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_mask_10",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_mask_11",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_mask_12",
			pos = v(512, 290)
		},
		{
			template = "decal_stage_212_mask_13",
			pos = v(512, 575)
		},
		{
			template = "decal_stage_212_mask_14",
			pos = v(512, 320)
		},
		{
			template = "decal_stage_212_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_mask_4",
			pos = v(29, 583)
		},
		{
			template = "decal_stage_212_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_mask_6",
			pos = v(512, 320)
		},
		{
			template = "decal_stage_212_mask_7",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_mask_8",
			pos = v(512, 290)
		},
		{
			template = "decal_stage_212_mask_9",
			pos = v(512, 452)
		},
		{
			template = "decal_stage_212_torch",
			pos = v(358, 11)
		},
		{
			template = "decal_stage_212_torch",
			["render.sprites[1].flip_x"] = true,
			pos = v(549, 311)
		},
		{
			template = "decal_stage_212_torch",
			pos = v(823, 323)
		},
		{
			template = "decal_stage_212_torch",
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].z"] = 3101,
			pos = v(-95, 464)
		},
		{
			template = "decal_stage_212_torch",
			pos = v(28, 505)
		},
		{
			template = "decal_stage_212_torch",
			["render.sprites[1].flip_x"] = true,
			pos = v(658, 554)
		},
		{
			template = "decal_stage_212_torch",
			["render.sprites[1].flip_x"] = true,
			pos = v(1157, 576)
		},
		{
			template = "decal_stage_212_trollcito",
			pos = v(511, 383)
		},
		{
			template = "decal_stage_212_vase_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_vase_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_vase_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_vase_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_vase_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_vase_6",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_212_vase_7",
			pos = v(511, 388)
		},
		{
			template = "decal_stage_212_vase_8",
			pos = v(511, 388)
		},
		{
			["editor.r"] = -2.96706,
			["editor.path_id"] = 10,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-33, 242)
		},
		{
			["editor.r"] = -7.853982,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1080, 277)
		},
		{
			["editor.r"] = -4.886922,
			["editor.path_id"] = 9,
			template = "editor_wave_flag",
			["editor.len"] = 60,
			pos = v(658, 280)
		},
		{
			["editor.r"] = -4.537856,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 60,
			pos = v(719, 280)
		},
		{
			["editor.r"] = -3.490659,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(-33, 282)
		},
		{
			["editor.r"] = -4.537856,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 60,
			pos = v(421, 322)
		},
		{
			["editor.r"] = -6.283185,
			["editor.path_id"] = 11,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1080, 324)
		},
		{
			["editor.r"] = -4.712389,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(930, 361)
		},
		{
			["editor.r"] = -3.839724,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 50,
			pos = v(-42, 397)
		},
		{
			["editor.r"] = -4.712389,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(312, 568)
		},
		{
			["editor.r"] = -4.712389,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(369, 568)
		},
		{
			template = "ps_stage_212_snow",
			pos = v(867, 769)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_engineer_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(337, 463),
			["tower.default_rally_pos"] = v(256, 513)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(602, 121),
			["tower.default_rally_pos"] = v(522, 107)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "10",
			pos = v(602, 121),
			["tower.default_rally_pos"] = v(522, 107)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "10",
			pos = v(602, 121),
			["tower.default_rally_pos"] = v(522, 107)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "10",
			pos = v(602, 121),
			["tower.default_rally_pos"] = v(522, 107)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "10",
			pos = v(602, 121),
			["tower.default_rally_pos"] = v(522, 107)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "10",
			pos = v(602, 121),
			["tower.default_rally_pos"] = v(522, 107)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(795, 132),
			["tower.default_rally_pos"] = v(756, 199)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(197, 154),
			["tower.default_rally_pos"] = v(255, 227)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "3",
			pos = v(197, 154),
			["tower.default_rally_pos"] = v(255, 227)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "3",
			pos = v(197, 154),
			["tower.default_rally_pos"] = v(255, 227)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "3",
			pos = v(197, 154),
			["tower.default_rally_pos"] = v(255, 227)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "3",
			pos = v(197, 154),
			["tower.default_rally_pos"] = v(255, 227)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "3",
			pos = v(197, 154),
			["tower.default_rally_pos"] = v(255, 227)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(397, 174),
			["tower.default_rally_pos"] = v(492, 242)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(898, 197),
			["tower.default_rally_pos"] = v(853, 262)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "12",
			pos = v(898, 197),
			["tower.default_rally_pos"] = v(853, 262)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "12",
			pos = v(898, 197),
			["tower.default_rally_pos"] = v(853, 262)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "12",
			pos = v(898, 197),
			["tower.default_rally_pos"] = v(853, 262)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "12",
			pos = v(898, 197),
			["tower.default_rally_pos"] = v(853, 262)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "12",
			pos = v(898, 197),
			["tower.default_rally_pos"] = v(853, 262)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(613, 201),
			["tower.default_rally_pos"] = v(706, 120)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(613, 201),
			["tower.default_rally_pos"] = v(706, 120)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(613, 201),
			["tower.default_rally_pos"] = v(706, 120)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "9",
			pos = v(613, 201),
			["tower.default_rally_pos"] = v(706, 120)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "9",
			pos = v(613, 201),
			["tower.default_rally_pos"] = v(706, 120)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "9",
			pos = v(613, 201),
			["tower.default_rally_pos"] = v(706, 120)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(283, 288),
			["tower.default_rally_pos"] = v(366, 239)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "4",
			pos = v(283, 288),
			["tower.default_rally_pos"] = v(366, 239)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(283, 288),
			["tower.default_rally_pos"] = v(366, 239)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "4",
			pos = v(283, 288),
			["tower.default_rally_pos"] = v(366, 239)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "4",
			pos = v(283, 288),
			["tower.default_rally_pos"] = v(366, 239)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "4",
			pos = v(283, 288),
			["tower.default_rally_pos"] = v(366, 239)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(143, 294),
			["tower.default_rally_pos"] = v(161, 225)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "1",
			pos = v(143, 294),
			["tower.default_rally_pos"] = v(161, 225)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "1",
			pos = v(143, 294),
			["tower.default_rally_pos"] = v(161, 225)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "1",
			pos = v(143, 294),
			["tower.default_rally_pos"] = v(161, 225)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "1",
			pos = v(143, 294),
			["tower.default_rally_pos"] = v(161, 225)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "1",
			pos = v(143, 294),
			["tower.default_rally_pos"] = v(161, 225)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(337, 463),
			["tower.default_rally_pos"] = v(256, 513)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(337, 463),
			["tower.default_rally_pos"] = v(256, 513)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "5",
			pos = v(337, 463),
			["tower.default_rally_pos"] = v(256, 513)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "5",
			pos = v(337, 463),
			["tower.default_rally_pos"] = v(256, 513)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "5",
			pos = v(337, 463),
			["tower.default_rally_pos"] = v(256, 513)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(190, 552),
			["tower.default_rally_pos"] = v(161, 488)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(190, 552),
			["tower.default_rally_pos"] = v(161, 488)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(190, 552),
			["tower.default_rally_pos"] = v(161, 488)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "2",
			pos = v(190, 552),
			["tower.default_rally_pos"] = v(161, 488)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "2",
			pos = v(190, 552),
			["tower.default_rally_pos"] = v(161, 488)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "2",
			pos = v(190, 552),
			["tower.default_rally_pos"] = v(161, 488)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(486, 556),
			["tower.default_rally_pos"] = v(468, 498)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(486, 556),
			["tower.default_rally_pos"] = v(468, 498)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(486, 556),
			["tower.default_rally_pos"] = v(468, 498)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "7",
			pos = v(486, 556),
			["tower.default_rally_pos"] = v(468, 498)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "7",
			pos = v(486, 556),
			["tower.default_rally_pos"] = v(468, 498)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "7",
			pos = v(486, 556),
			["tower.default_rally_pos"] = v(468, 498)
		},
		{
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_2_4,
			template = "tower_holder_terrain_2_4",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(578, 562),
			["tower.default_rally_pos"] = v(634, 504)
		},
		{
			["tunnel.name"] = "1",
			["tunnel.place_pi"] = 3,
			template = "tunnel_KR5",
			untargetable_distance = 3,
			["tunnel.pick_pi"] = 2,
			pos = v(377, 428)
		},
		{
			["tunnel.name"] = "1",
			["tunnel.place_pi"] = 6,
			template = "tunnel_KR5",
			untargetable_distance = 3,
			["tunnel.pick_pi"] = 1,
			pos = v(377, 428)
		},
		{
			["tunnel.name"] = "2",
			["tunnel.place_pi"] = 4,
			template = "tunnel_KR5",
			untargetable_distance = 3,
			["tunnel.pick_pi"] = 6,
			pos = v(377, 428)
		}
	},
	ignore_walk_backwards_paths = {5, 6, 7, 8, 9, 10, 11, 12, 13},
	invalid_path_ranges = {{
		flags = 1048576,
		to = 53,
		from = 0,
		path_id = 5
	}, {
		from = 0,
		to = 80,
		path_id = 6
	}, {
		flags = 1048576,
		to = 15,
		from = 0,
		path_id = 8
	}, {
		flags = 1048576,
		to = 15,
		from = 0,
		path_id = 9
	}, {
		flags = 1048576,
		to = 53,
		from = 0,
		path_id = 10
	}},
	level_mode_overrides = {{
		locked_towers = {}
	}, {
		locked_towers = {}
	}, {
		available_towers = {"tower_build_knights", "tower_build_ranger"}
	}},
	nav_mesh = {
		{4, 2, nil, 3},
		{5, nil, nil, 1},
		{6, 1},
		{6, 5, 1, 3},
		{7, nil, 2, 4},
		{10, 5, 3},
		{8, nil, 5, 6},
		{
			[3] = 7,
			[4] = 9
		},
		{11, 8, 6, 10},
		{11, 9, 6},
		{12, 9, 10},
		{
			[3] = 11
		}
	},
	required_exoskeletons = {
		"stage12_elevatorDef",
		"stage12torchDef",
		"easteregg_trollcitoDef",
		"easteregg_trollsfogataDef",
		"easteregg_jarronroto_1Def",
		"easteregg_jarronroto_2Def",
		"easteregg_jarronroto_3Def",
		"easteregg_jarronroto_4Def",
		"easteregg_jarronroto_5Def",
		"easteregg_jarronroto_6Def",
		"easteregg_jarronroto_7Def",
		"easteregg_jarronroto_8Def"
	},
	required_sounds = {"music_stage212", "enemies_T2", "stage_212", "terrain_2_common", "terrain_2_common_kr6"},
	required_textures = {"go_stage212", "go_stage212_bg", "go_enemies_T2"}
}
