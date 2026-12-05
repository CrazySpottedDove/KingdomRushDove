return {
	required_templates = {"kr1.generations.kr6.templates.level_001_templates"},
	locked_hero = false,
	level_terrain_style = "tower_holder_terrain_1_1",
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(324, 341)
	}, {
		pos = v(324, 371)
	}, {
		pos = v(410, 341)
	}, {
		pos = v(410, 371)
	}},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 500)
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
			["render.sprites[1].name"] = "Stage201_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 9,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(330, 352)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(283, 287)
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(299, 416)
		},
		{
			template = "decal_stage_201_cow",
			pos = v(500, 384.5)
		},
		{
			template = "decal_stage_201_hp_mask_1",
			["editor.game_mode"] = 6,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_201_king",
			["editor.game_mode"] = 1,
			pos = v(512, 384)
		},
		{
			template = "decal_stage_201_mask_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_201_mask_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_201_mask_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_201_mask_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_201_merchant",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_201_sheep",
			pos = v(1064, 356)
		},
		{
			["editor.flip"] = 1,
			template = "decal_stage_201_sheep",
			pos = v(1103, 370)
		},
		{
			["editor.flip"] = 1,
			template = "decal_stage_201_sheep",
			pos = v(1079, 606.5)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_201_sheep",
			pos = v(1030, 620.5)
		},
		{
			["editor.flip"] = 1,
			template = "decal_stage_201_sheep",
			pos = v(774, 656)
		},
		{
			["editor.flip"] = 1,
			template = "decal_stage_201_sheep_small",
			pos = v(1098, 345)
		},
		{
			["editor.flip"] = 0,
			template = "decal_stage_201_sheep_small",
			pos = v(806, 632)
		},
		{
			template = "decal_stage_201_statue",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_201_stone",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_201_water",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_201_worker_1",
			pos = v(-7, 353)
		},
		{
			template = "decal_stage_201_worker_1f",
			pos = v(144, 225)
		},
		{
			template = "decal_stage_201_worker_2",
			pos = v(396, 510)
		},
		{
			template = "decal_stage_201_worker_2f",
			pos = v(279, 534)
		},
		{
			template = "decal_stage_201_worker_3",
			pos = v(78, 328)
		},
		{
			template = "decal_stage_201_worker_3f",
			pos = v(214, 657)
		},
		{
			template = "decal_stage_201_worker_4",
			pos = v(51, 208)
		},
		{
			template = "decal_stage_201_worker_statue",
			pos = v(622, 516)
		},
		{
			["editor.r"] = 0,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(1112, 241)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(524, 659)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(602, 263),
			["tower.default_rally_pos"] = v(650, 354)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(498, 264),
			["tower.default_rally_pos"] = v(480, 354)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(389, 267),
			["tower.default_rally_pos"] = v(382, 354)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(580, 415),
			["tower.default_rally_pos"] = v(570, 354)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			template = "tower_holder_terrain_1_1",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(700, 416),
			["tower.default_rally_pos"] = v(729, 348)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			template = "tower_holder_terrain_1_2",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(829, 259),
			["tower.default_rally_pos"] = v(882, 338)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			template = "tower_holder_terrain_1_2",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(817, 415),
			["tower.default_rally_pos"] = v(811, 346)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {
		{
			comment = "CAMPAIGN MODE"
		},
		{},
		{
			comment = "IRON MODE"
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
			max_upgrade_level = 0,
			locked_towers = {"tower_archer_kr1_lvl2", "tower_mage_kr1_lvl2", "tower_barrack_kr1_lvl2", "tower_engineer_kr1_lvl2"}
		}
	},
	nav_mesh = {
		{2},
		{4, nil, 1},
		{10, nil, nil, 4},
		{6, 3, 2},
		{
			[3] = 10,
			[4] = 6
		},
		{nil, 5, 4},
		[10] = {5, nil, 3}
	},
	required_exoskeletons = {
		"stage201_dude1Def",
		"stage201_dude2Def",
		"stage201_dude3Def",
		"stage201_dude4Def",
		"stage201_cowDef",
		"stage_201_merchantDef",
		"stage_201_sheepDef",
		"stage_201_sheep_smallDef",
		"stage_201_water_dotsDef",
		"stage_201_stoneDef",
		"stage_201_old_kingDef",
		"stage201_dude1_statueDef",
		"stage201_statueDef",
		"drag_tutorialDef",
		"geraldintroDef",
		"geraldintroportalDef"
	},
	required_sounds = {"music_stage201", "enemies_T1", "stage_201", "terrain_1_common_kr6", "terrain_1_common"},
	required_textures = {"go_stage201_bg", "go_stage201", "go_enemies_T1"}
}
