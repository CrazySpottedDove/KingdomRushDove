return {
	required_templates = {"kr1.generations.kr6.templates.level_003_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_terrain_3_1",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(-68, 331)
	}, {
		pos = v(464, 685)
	}, {
		pos = v(328, 324)
	}, {
		pos = v(474, 306)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(400, 450)
	},
	entities_list = {
		{
			min_delay = 7,
			template = "background_sounds",
			max_delay = 13,
			only_on_preparation = true,
			sounds = {"Terrain1AmbienceSoundBirds", "Terrain1AmbienceSoundWind", "Terrain1AmbienceSoundCicadas"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage203_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(-68, 331)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 9,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(464, 684)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 261)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(-68, 398)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(397, 684)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(535, 684)
		},
		{
			template = "decal_stage_203_cow",
			pos = v(166, 156)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_203_fish",
			pos = v(1016, 578)
		},
		{
			["editor.flip"] = 1,
			template = "decal_stage_203_fish",
			pos = v(789, 673)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_203_fish",
			pos = v(656, 719)
		},
		{
			template = "decal_stage_203_fisherman",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_203_jenkins",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_203_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_203_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_203_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_203_mask_4",
			pos = v(512, 383)
		},
		{
			template = "decal_stage_203_mask_5",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_203_mask_6",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_203_sheep",
			pos = v(398, 46)
		},
		{
			["editor.flip"] = 1,
			template = "decal_stage_203_sheep",
			pos = v(404, 95)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_203_sheep",
			pos = v(462, 106)
		},
		{
			["editor.flip"] = 1,
			template = "decal_stage_203_sheep",
			pos = v(133, 190)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_203_sheep",
			pos = v(-75, 209)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_203_sheep",
			pos = v(223, 562)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_203_sheep",
			pos = v(326, 685)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_203_sheep_small",
			pos = v(440, 66)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_203_sheep_small",
			pos = v(346, 108)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_203_sheep_small",
			pos = v(91, 181)
		},
		{
			["editor.flip"] = 1,
			template = "decal_stage_203_sheep_small",
			pos = v(273, 575)
		},
		{
			template = "decal_stage_203_water_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_203_water_2",
			pos = v(512, 384)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1070, 202)
		},
		{
			["editor.r"] = 0.017453,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1070, 250)
		},
		{
			["editor.r"] = -0.017453,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1070, 475)
		},
		{
			["editor.r"] = -0.017453,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(1070, 520)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(747, 161),
			["tower.default_rally_pos"] = v(763, 247)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(384, 227),
			["tower.default_rally_pos"] = v(385, 320)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(617, 279),
			["tower.default_rally_pos"] = v(589, 217)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 1,
			["ui.nav_mesh_id"] = "9",
			pos = v(704, 322),
			["tower.default_rally_pos"] = v(679, 237)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 5,
			["ui.nav_mesh_id"] = "9",
			pos = v(704, 322),
			["tower.default_rally_pos"] = v(679, 237)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_barrack_1",
			["editor.game_mode"] = 3,
			["ui.nav_mesh_id"] = "9",
			pos = v(704, 322),
			["tower.default_rally_pos"] = v(679, 237)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 4,
			["ui.nav_mesh_id"] = "9",
			pos = v(704, 322),
			["tower.default_rally_pos"] = v(679, 237)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 2,
			["ui.nav_mesh_id"] = "9",
			pos = v(704, 322),
			["tower.default_rally_pos"] = v(679, 237)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 6,
			["ui.nav_mesh_id"] = "9",
			pos = v(704, 322),
			["tower.default_rally_pos"] = v(679, 237)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 7,
			["ui.nav_mesh_id"] = "9",
			pos = v(704, 322),
			["tower.default_rally_pos"] = v(679, 237)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 8,
			["ui.nav_mesh_id"] = "9",
			pos = v(704, 322),
			["tower.default_rally_pos"] = v(679, 237)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(103, 349),
			["tower.default_rally_pos"] = v(75, 288)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(223, 351),
			["tower.default_rally_pos"] = v(256, 285)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(436, 386),
			["tower.default_rally_pos"] = v(462, 322)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(812, 393),
			["tower.default_rally_pos"] = v(803, 483)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(541, 443),
			["tower.default_rally_pos"] = v(595, 383)
		},
		{
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(671, 506),
			["tower.default_rally_pos"] = v(723, 452)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_1,
			template = "tower_holder_terrain_3_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(346, 526),
			["tower.default_rally_pos"] = v(437, 501)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		{
			locked_towers = {}
		},
		{
			locked_towers = {}
		},
		{
			available_towers = {"tower_build_mage", "tower_build_engineer"},
			locked_towers = {}
		},
		[5] = {
			comment = "SPELL RUSH MODE"
		},
		[6] = {
			comment = "HERO PARTY MODE"
		},
		[7] = {
			comment = "BLITZ MODE"
		},
		[8] = {
			comment = "KR1 MODE",
			max_upgrade_level = 1
		}
	},
	nav_mesh = {
		{2},
		{5, 3, 1, 4},
		{5, nil, 2, 4},
		{7, 5, 2},
		{6, 3, 2, 4},
		{8, nil, 5, 7},
		{9, 6, 4},
		{11, nil, 6, 9},
		{11, 8, 7, 10},
		{11, 9},
		{nil, 8, 9, 10}
	},
	required_exoskeletons = {
		"stage_203_jenkinsDef",
		"stage_203_jenkins_runDef",
		"stage_203_jenkins_hitDef",
		"stage_203_sheep_01Def",
		"stage_203_sheep_02Def",
		"stage_203_sheep_03Def",
		"stage_203_sheep_04Def",
		"stage_203_sheep_05Def",
		"stage_203_sheep_06Def",
		"stage_203_sheep_small_01Def",
		"stage_203_sheep_small_02Def",
		"stage_203_sheep_small_03Def",
		"stage_203_water_1Def",
		"stage_203_water_2Def",
		"stage_203_fishDef",
		"stage_203_fish_tapDef",
		"stage_203_fishermanDef",
		"stage_203_fisherman_bubbleDef",
		"stage203_easter_egg_cowDef"
	},
	required_sounds = {"music_stage203", "enemies_T1", "stage_203", "terrain_1_common", "terrain_1_common_kr6"},
	required_textures = {"go_stage203_bg", "go_stage203", "go_enemies_T1"}
}
