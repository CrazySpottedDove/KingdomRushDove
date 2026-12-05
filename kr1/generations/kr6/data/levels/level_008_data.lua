return {
	required_templates = {"kr1.generations.kr6.templates.level_008_templates"},
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_1_2,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		["pos"] = v(173, 506)
	}, {
		["pos"] = v(331, 243)
	}},
	custom_start_pos = {
		["pos"] = v(650, 350),
		["zoom"] = 1.3
	},
	entities_list = {
		{
			["pos"] = v(828, 403),
			["template"] = "aura_stage_208_archers_visibility"
		},
		{
			["pos"] = v(866, 414),
			["template"] = "aura_stage_208_archers_visibility"
		},
		{
			["pos"] = v(665, 655),
			["template"] = "aura_stage_208_archers_visibility"
		},
		{
			["max_delay"] = 13,
			["min_delay"] = 7,
			["only_on_preparation"] = true,
			["sounds"] = {"Terrain1AmbienceSoundBirds", "Terrain1AmbienceSoundWind", "Terrain1AmbienceSoundCicadas"},
			["template"] = "background_sounds"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "controller_stage_208_citizens_1"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "controller_stage_208_citizens_2"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "controller_stage_208_crows"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "controller_stage_208_goblin_catapult"
		},
		{
			["editor.phase"] = 3,
			["pos"] = v(512, 384),
			["template"] = "controller_stage_208_phases"
		},
		{
			["pos"] = v(512, 384),
			["render.sprites[1].name"] = "Stage208_0001",
			["render.sprites[1].z"] = 1000,
			["template"] = "decal_background"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 9,
			["pos"] = v(836, 168),
			["template"] = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 4,
			["pos"] = v(331, 243),
			["template"] = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 9,
			["pos"] = v(1037, 411),
			["template"] = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 9,
			["pos"] = v(173, 506),
			["template"] = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 1,
			["editor.orientation"] = 9,
			["pos"] = v(559, 602),
			["template"] = "decal_defend_point"
		},
		{
			["editor.flip"] = 1,
			["pos"] = v(874, 97),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			["pos"] = v(370, 177),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["pos"] = v(800, 228),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			["pos"] = v(297, 303),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["pos"] = v(1065, 358),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			["pos"] = v(222, 435),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["pos"] = v(1010, 456),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["pos"] = v(577, 534),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			["pos"] = v(136, 558),
			["template"] = "decal_defense_flag"
		},
		{
			["editor.flip"] = 1,
			["pos"] = v(542, 649),
			["template"] = "decal_defense_flag"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_citizens_1"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_citizens_2"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_city_mask_1"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_city_mask_2"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_no_walls"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_no_walls_mask_1"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_no_walls_mask_2"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_no_walls_mask_3"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_rock_mask_1"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_torch"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_wall_1"
		},
		{
			["pos"] = v(512, 368),
			["template"] = "decal_stage_208_wall_1_broken_mask_1"
		},
		{
			["pos"] = v(512, 368),
			["template"] = "decal_stage_208_wall_1_broken_mask_2"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_wall_2"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_wall_2_broken"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_wall_2_broken_mask_1"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_wall_2_broken_mask_2"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_wall_2_broken_mask_3"
		},
		{
			["pos"] = v(512, 384),
			["template"] = "decal_stage_208_wall_2_broken_mask_5"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 2,
			["editor.r"] = -3.141593,
			["pos"] = v(-60, 321),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 7,
			["editor.r"] = -3.141593,
			["pos"] = v(-60, 322),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 4,
			["editor.r"] = -3.141593,
			["pos"] = v(-60, 322),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 6,
			["editor.r"] = -3.141593,
			["pos"] = v(-60, 371),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 3,
			["editor.r"] = -3.141593,
			["pos"] = v(-60, 420),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 5,
			["editor.r"] = -3.141593,
			["pos"] = v(-60, 420),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 1,
			["editor.r"] = -3.141593,
			["pos"] = v(-60, 420),
			["template"] = "editor_wave_flag"
		},
		{
			["editor.wall_id"] = 1,
			["pos"] = v(445, 336),
			["template"] = "soldier_stage_208_templar_archer"
		},
		{
			["editor.wall_id"] = 1,
			["pos"] = v(416, 382),
			["template"] = "soldier_stage_208_templar_archer"
		},
		{
			["editor.wall_id"] = 1,
			["pos"] = v(388, 427),
			["template"] = "soldier_stage_208_templar_archer"
		},
		{
			["editor.wall_id"] = 2,
			["pos"] = v(824, 474),
			["template"] = "soldier_stage_208_templar_archer"
		},
		{
			["editor.wall_id"] = 2,
			["pos"] = v(792, 522),
			["template"] = "soldier_stage_208_templar_archer"
		},
		{
			["editor.wall_id"] = 1,
			["pos"] = v(307, 561),
			["template"] = "soldier_stage_208_templar_archer"
		},
		{
			["editor.wall_id"] = 2,
			["pos"] = v(764, 568),
			["template"] = "soldier_stage_208_templar_archer"
		},
		{
			["editor.wall_id"] = 1,
			["pos"] = v(277, 609),
			["template"] = "soldier_stage_208_templar_archer"
		},
		{
			["editor.wall_id"] = 1,
			["pos"] = v(245, 657),
			["template"] = "soldier_stage_208_templar_archer"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(113, 298),
			["template"] = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(143, 232),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(228, 299),
			["template"] = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(254, 238),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(157, 426),
			["template"] = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(193, 506),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 1,
			["pos"] = v(554, 160),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(524, 243),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 4,
			["pos"] = v(554, 160),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(524, 243),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 2,
			["pos"] = v(554, 160),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(524, 243),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 6,
			["pos"] = v(554, 160),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(524, 243),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 7,
			["pos"] = v(554, 160),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(524, 243),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 8,
			["pos"] = v(554, 160),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(524, 243),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(741, 226),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(718, 171),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(480, 298),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(436, 240),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(595, 299),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(624, 232),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "10"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(879, 324),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(824, 395),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(987, 331),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(972, 400),
			["tower.holder_id"] = "15",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "15"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(54, 414),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(-61, 414),
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(903, 449),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(899, 398),
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "14"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(797, 450),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(759, 391),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(482, 512),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(442, 590),
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 1,
			["pos"] = v(55, 556),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(114, 506),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 4,
			["pos"] = v(55, 556),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(114, 506),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 2,
			["pos"] = v(55, 556),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(114, 506),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 6,
			["pos"] = v(55, 556),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(114, 506),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 7,
			["pos"] = v(55, 556),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(114, 506),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 8,
			["pos"] = v(55, 556),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(114, 506),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(309, 568),
			["template"] = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(359, 520),
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 3,
			["pos"] = v(554, 160),
			["template"] = "tower_barrack_1",
			["tower.default_rally_pos"] = v(524, 243),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 3,
			["pos"] = v(55, 556),
			["template"] = "tower_barrack_1",
			["tower.default_rally_pos"] = v(114, 506),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 0,
			["pos"] = v(1015, 321),
			["template"] = "tower_stage_208_catapult",
			["tower.default_rally_pos"] = v(1095, 274),
			["tower.holder_id"] = "79",
			["ui.nav_mesh_id"] = "79"
		}
	},
	ignore_walk_backwards_paths = {},
	invalid_path_ranges = {{
		["from"] = 1,
		["path_id"] = 8,
		["to"] = 44
	}, {
		["from"] = 1,
		["path_id"] = 9,
		["to"] = 44
	}},
	nav_mesh = {
		[1] = {4, 2, nil, 3},
		[2] = {6, nil, nil, 1},
		[3] = {5, 4, 1},
		[4] = {5, 2, 1, 3},
		[5] = {79, 4, 3},
		[6] = {8, nil, 2, 5},
		[7] = {10, 8, 5, 9},
		[8] = {12, nil, 6, 7},
		[9] = {10, 7, 5},
		[10] = {11, nil, 7, 9},
		[11] = {79, 12, 10},
		[12] = {14, nil, 11, 13},
		[13] = {15, 14, 11},
		[14] = {15, 13, 12},
		[15] = {nil, 14, 13},
		[79] = {
			[3] = 5
		}
	},
	level_mode_overrides = {
		[1] = {
			locked_towers = {}
		},
		[2] = {
			locked_towers = {}
		},
		[3] = {
			comment = "IRON MODE",
			available_towers = {"tower_build_archer", "tower_build_mage"},
			locked_towers = {}
		},
		[5] = {
			comment = "SPELL RUSH MODE"
		},
		[6] = {
			comment = "HERO PARTY MODE",
			custom_spawn_pos = {{
				pos = v(694, 409)
			}, {
				pos = v(760, 379)
			}}
		},
		[7] = {
			comment = "BLITZ MODE",
			custom_spawn_pos = {{
				pos = v(694, 409)
			}, {
				pos = v(760, 379)
			}}
		},
		[8] = {
			comment = "KR1 MODE",
			max_upgrade_level = 3
		}
	},
	required_exoskeletons = {
		"stage208_muro1Def",
		"stage208_muro1_2Def",
		"stage208_muro2Def",
		"stage_208_catapult_decalDef",
		"stage_208_catapult_fxDef",
		"stage_208_catapult_projDef",
		"stage_208_catapult_speech_bubbleDef",
		"stage_208_catapult_crosshairDef",
		"stage_208_catapultDef",
		"stage208_civviesoverDef",
		"stage208_civviesunderDef",
		"stage_208_goblin_catapultDef",
		"stage_208_goblin_catapult_particle1Def",
		"stage_208_goblin_catapult_particle2Def",
		"stage_208_goblin_catapult_tap_FXDef",
		"boss_stage_208Def",
		"boss_stage_208_attack_decalDef",
		"boss_stage_208_cartDef",
		"boss_stage_208_explosionsDef",
		"boss_stage_208_fly_particleDef",
		"boss_stage_208_fly_shadowDef",
		"boss_stage_208_flyDef",
		"stage208_bombDef",
		"stage208_bomb_decalDef",
		"stage208_torchesDef"
	},
	required_sounds = {"music_stage208", "enemies_T1", "stage_208", "terrain_1_common", "terrain_1_common_kr6"},
	required_textures = {"go_stage208_bg", "go_stage208", "go_enemies_T1", "go_stage131"}
}
