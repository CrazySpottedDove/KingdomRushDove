return {
	required_templates = {"kr1.template_groups.decal_terrain_3", "kr1.generations.kr5.templates.level_013_templates", "kr1.template_groups.terrain_3_spores"},
	locked_hero = false,
	level_terrain_style = "tower_holder_rotten",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-68, 317)
	}, {
		pos = v(267, 668)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(400, 450)
	},
	entities_list = {
		{
			template = "controller_terrain_3_floating_elements",
			pos = v(512, 384)
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 1,
			decal_ground = "decal_stage_13_glare",
			pos = v(386, 362),
			waves = {{3, 20, 25}, {6, 30, 25}, {8, 16, 25}, {11, 22, 25}, {14, 22, 25}, {15, 24, 35}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 2,
			decal_ground = "decal_stage_13_glare",
			pos = v(386, 362),
			waves = {{2, 15, 25}, {3, 20, 25}, {5, 30, 25}, {6, 20, 40}}
		},
		{
			template = "controller_terrain_3_local_glare",
			["editor.game_mode"] = 3,
			decal_ground = "decal_stage_13_glare",
			pos = v(386, 362),
			waves = {{1, 55, 25}, {1, 160, 25}, {1, 230, 40}}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage13_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 317)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 1,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(267, 668)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 248)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 378)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(346, 658)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(188, 664)
		},
		{
			template = "decal_stage_13_mask_1",
			pos = v(1041, 264)
		},
		{
			template = "decal_stage_13_mask_2",
			pos = v(657, 612)
		},
		{
			template = "decal_stage_13_mask_3",
			pos = v(-126, 705)
		},
		{
			template = "decal_stage_13_mask_4",
			pos = v(-96, 32)
		},
		{
			template = "decal_stage_13_tentacles",
			pos = v(512, 384)
		},
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain3AmbienceSoundGutural"}
		},
		{
			["render.sprites[1].sort_y_offset"] = 16,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_10",
			pos = v(269.32, 17.15),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			["render.sprites[1].sort_y_offset"] = 17,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(226.38, 17.75),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			["render.sprites[1].sort_y_offset"] = 26,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_05",
			pos = v(252.88, 29.3),
			["render.sprites[1].scale"] = v(0.62, 0.75)
		},
		{
			["render.sprites[1].sort_y_offset"] = 10,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(803.8, 31.4),
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			["render.sprites[1].sort_y_offset"] = 20,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(94.2, 50.75),
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			["render.sprites[1].sort_y_offset"] = 21,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_05",
			pos = v(79.1, 61.18),
			["render.sprites[1].scale"] = v(0.69, 0.69)
		},
		{
			["render.sprites[1].sort_y_offset"] = 13,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_10",
			pos = v(434.52, 65.05),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			["render.sprites[1].sort_y_offset"] = 7,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_05",
			pos = v(1208.8, 70.08),
			["render.sprites[1].scale"] = v(0.93, 0.93)
		},
		{
			["render.sprites[1].sort_y_offset"] = 19,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_10",
			pos = v(113.47, 70.6),
			["render.sprites[1].scale"] = v(0.88, 0.88)
		},
		{
			["render.sprites[1].sort_y_offset"] = 12,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(453.77, 81),
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			["render.sprites[1].sort_y_offset"] = 14,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(421.5, 87.45),
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			["render.sprites[1].sort_y_offset"] = 18,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_10",
			pos = v(223.97, 92.6),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			["render.sprites[1].sort_y_offset"] = 15,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(370.5, 110.9),
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			["render.sprites[1].sort_y_offset"] = 24,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(-68.27, 119.1),
			["render.sprites[1].scale"] = v(0.91, 0.91)
		},
		{
			["render.sprites[1].sort_y_offset"] = 9,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(847.17, 123.3),
			["render.sprites[1].scale"] = v(0.93, 0.93)
		},
		{
			["render.sprites[1].sort_y_offset"] = 11,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(804.8, 131.3),
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			["render.sprites[1].sort_y_offset"] = 8,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(1037.17, 135.43),
			["render.sprites[1].scale"] = v(0.73, 0.73)
		},
		{
			["render.sprites[1].sort_y_offset"] = 22,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_10",
			pos = v(-131.92, 144.55),
			["render.sprites[1].scale"] = v(0.88, 0.88)
		},
		{
			["render.sprites[1].sort_y_offset"] = 23,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(-11.2, 152.75),
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			["render.sprites[1].sort_y_offset"] = 25,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0.11,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_10",
			pos = v(-164.38, 213.7),
			["render.sprites[1].scale"] = v(1.19, 1.02)
		},
		{
			["render.sprites[1].sort_y_offset"] = 1,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_10",
			pos = v(-53.42, 472.85),
			["render.sprites[1].scale"] = v(0.88, 0.88)
		},
		{
			["render.sprites[1].sort_y_offset"] = 6,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(970.63, 492.85),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			["render.sprites[1].sort_y_offset"] = 27,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(987.35, 493.2),
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			["render.sprites[1].sort_y_offset"] = 0,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "terrain_3_floating_statue_1",
			pos = v(1022, 538),
			["render.sprites[1].scale"] = v(0.84, 0.84)
		},
		{
			["render.sprites[1].sort_y_offset"] = 2,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(-38.35, 621.65),
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			["render.sprites[1].sort_y_offset"] = 3,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(-7.98, 628.5),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			["render.sprites[1].sort_y_offset"] = 4,
			["render.sprites[1].flip_x"] = false,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_02",
			pos = v(416.4, 643.05),
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			["render.sprites[1].sort_y_offset"] = 5,
			["render.sprites[1].flip_x"] = true,
			["render.sprites[1].r"] = 0,
			["render.sprites[1].z"] = 3000,
			template = "decal_terrain_3_floating_rock",
			["render.sprites[1].draw_order"] = 2,
			["render.sprites[1].name"] = "T3_Stage_12_floating_01",
			pos = v(396.82, 666.2),
			["render.sprites[1].scale"] = v(0.6, 0.6)
		},
		{
			["editor.r"] = 0.698132,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 150,
			pos = v(959, 263)
		},
		{
			["editor.r"] = 0.907571,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 120,
			pos = v(591, 607)
		},
		{
			["editor.r"] = 0.698132,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1013, 626)
		},
		{
			["editor.r"] = 0.698132,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(982, 659)
		},
		{
			["editor.r"] = 0.698132,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1026, 671)
		},
		{
			template = "ps_terrain_3_spores_1",
			pos = v(512, 0)
		},
		{
			template = "ps_terrain_3_spores_2",
			pos = v(512, 0)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "5",
			pos = v(430, 189),
			["tower.default_rally_pos"] = v(410, 279)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "5",
			pos = v(430, 189),
			["tower.default_rally_pos"] = v(410, 279)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "5",
			pos = v(430, 189),
			["tower.default_rally_pos"] = v(410, 279)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "12",
			pos = v(800, 419),
			["tower.default_rally_pos"] = v(653, 392)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "12",
			pos = v(800, 419),
			["tower.default_rally_pos"] = v(653, 392)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "12",
			pos = v(800, 419),
			["tower.default_rally_pos"] = v(653, 392)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "4",
			pos = v(330, 550),
			["tower.default_rally_pos"] = v(387, 491)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "4",
			pos = v(330, 550),
			["tower.default_rally_pos"] = v(387, 491)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_blocked_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "4",
			pos = v(330, 550),
			["tower.default_rally_pos"] = v(387, 491)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "3",
			pos = v(313, 189),
			["tower.default_rally_pos"] = v(296, 274)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "3",
			pos = v(313, 189),
			["tower.default_rally_pos"] = v(296, 274)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "3",
			pos = v(313, 189),
			["tower.default_rally_pos"] = v(296, 274)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "8",
			pos = v(550, 189),
			["tower.default_rally_pos"] = v(578, 280)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "8",
			pos = v(550, 189),
			["tower.default_rally_pos"] = v(578, 280)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "8",
			pos = v(550, 189),
			["tower.default_rally_pos"] = v(578, 280)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "13",
			pos = v(822, 288),
			["tower.default_rally_pos"] = v(795, 228)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "13",
			pos = v(822, 288),
			["tower.default_rally_pos"] = v(795, 228)
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "13",
			pos = v(822, 288),
			["tower.default_rally_pos"] = v(795, 228)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "10",
			pos = v(708, 293),
			["tower.default_rally_pos"] = v(674, 231)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "10",
			pos = v(708, 293),
			["tower.default_rally_pos"] = v(674, 231)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "10",
			pos = v(708, 293),
			["tower.default_rally_pos"] = v(674, 231)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "1",
			pos = v(205, 327),
			["tower.default_rally_pos"] = v(250, 408)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "1",
			pos = v(205, 327),
			["tower.default_rally_pos"] = v(250, 408)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "1",
			pos = v(205, 327),
			["tower.default_rally_pos"] = v(250, 408)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "7",
			pos = v(494, 341),
			["tower.default_rally_pos"] = v(507, 278)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "7",
			pos = v(494, 341),
			["tower.default_rally_pos"] = v(507, 278)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "7",
			pos = v(494, 341),
			["tower.default_rally_pos"] = v(507, 278)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "6",
			pos = v(486, 451),
			["tower.default_rally_pos"] = v(463, 539)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "6",
			pos = v(486, 451),
			["tower.default_rally_pos"] = v(463, 539)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(589, 451),
			["tower.default_rally_pos"] = v(607, 532)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(589, 451),
			["tower.default_rally_pos"] = v(607, 532)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "2",
			pos = v(271, 480),
			["tower.default_rally_pos"] = v(187, 503)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "2",
			pos = v(271, 480),
			["tower.default_rally_pos"] = v(187, 503)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "2",
			pos = v(271, 480),
			["tower.default_rally_pos"] = v(187, 503)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "11",
			pos = v(752, 576),
			["tower.default_rally_pos"] = v(721, 504)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "11",
			pos = v(752, 576),
			["tower.default_rally_pos"] = v(721, 504)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_rotten",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "11",
			pos = v(752, 576),
			["tower.default_rally_pos"] = v(721, 504)
		},
		{
			["tower.holder_id"] = "72",
			["ui.nav_mesh_id"] = "72",
			template = "tower_stage_13_sunray",
			["editor.game_mode"] = 0,
			pos = v(97, 396),
			["tower.default_rally_pos"] = v(55, 314)
		},
		{
			["tower.holder_id"] = "78",
			["ui.nav_mesh_id"] = "78",
			template = "tower_stage_13_sunray",
			["editor.game_mode"] = 3,
			pos = v(528, 446),
			["tower.default_rally_pos"] = v(511, 549)
		}
	},
	ignore_walk_backwards_paths = {5, 6},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {},
		locked_towers = {}
	}, {}, {
		available_towers = {"tower_build_ballista", "tower_build_demon_pit"},
		locked_towers = {"tower_build_royal_archers", "tower_build_arcane_wizard", "tower_build_paladin_covenant", "tower_build_tricannon", "tower_build_arborean_emissary", "tower_build_elven_stargazers", "tower_build_rocket_gunners", "tower_build_necromancer", "tower_build_sand"},
		nav_mesh = {
			{7, 2, 72, 3},
			{78, 4, 72, 1},
			{5, nil, 1},
			{78, nil, 2},
			{8, 7, 3},
			[7] = {10, 78, 1, 5},
			[8] = {10, 7, 5},
			[10] = {13, 12, 8},
			[11] = {
				[3] = 78,
				[4] = 12
			},
			[12] = {nil, 11, 78, 13},
			[13] = {nil, 12, 10},
			[72] = {1},
			[78] = {12, nil, 2, 7}
		}
	}},
	nav_mesh = {
		{7, 2, 72, 3},
		{6, 4, 72, 1},
		{5, 1, 1},
		{6, nil, 2, 2},
		{8, 7, 3},
		{9, nil, 2, 7},
		{10, 6, 1, 5},
		{10, 7, 5},
		{12, nil, 6, 7},
		{13, 12, 8},
		{
			[3] = 9,
			[4] = 12
		},
		{nil, 11, 9, 13},
		{nil, 12, 10},
		[72] = {1}
	},
	required_exoskeletons = {"BKtentacle13Def", "sunraytowerDef", "sunraytower_decal1Def", "sunraytower_decal2Def", "sunraytower_hitDef", "stage_13_glareDef"},
	required_sounds = {"stage_13", "music_stage113", "terrain_3_common", "enemies_terrain_3", "glareling_spawn"},
	required_textures = {"go_enemies_terrain_3", "go_stage113_bg", "go_stage113", "go_stages_terrain3"}
}
