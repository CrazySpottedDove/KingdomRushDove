return {
	required_templates = {"kr1.generations.kr6.templates.level_018_templates"},
	locked_hero = false,
	level_terrain_type = 5,
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_3_8,
	max_upgrade_level = 6,
	custom_spawn_pos = {{
		pos = v(202, 238)
	}, {
		pos = v(817, 245)
	}, {
		pos = v(202, 358)
	}, {
		pos = v(817, 358)
	}},
	custom_start_pos = {
		zoom = 1,
		pos = v(512, 450)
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
			template = "controller_stage_218_moloch",
			pos = v(512, 384)
		},
		{
			template = "controller_stage_218_veznan",
			pos = v(518, 677)
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage218_0001",
			pos = v(512, 384)
		},
		{
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1, 204)
		},
		{
			["editor.flip"] = 1,
			["editor.orientation"] = 4,
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			pos = v(1017, 204)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(45, 144)
		},
		{
			["editor.flip"] = 1,
			template = "decal_defense_flag",
			pos = v(975, 144)
		},
		{
			["editor.flip"] = 1,
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(1062, 259)
		},
		{
			["editor.flip"] = 0,
			template = "decal_defense_flag",
			pos = v(-33, 260)
		},
		{
			["render.sprites[1].sort_y_offset"] = 116,
			template = "decal_nightfall_overlay",
			["render.sprites[1].z"] = 3000,
			hide_from = "decal_stage_218_balcon_layer",
			["render.sprites[1].name"] = "stage_218_balcon_layer_02",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y_offset"] = 125,
			template = "decal_nightfall_overlay",
			["render.sprites[1].z"] = 3000,
			["render.sprites[1].name"] = "stage_218_18_puerta_terreno_2",
			pos = v(512, 384)
		},
		{
			template = "decal_nightfall_overlay",
			["render.sprites[1].z"] = 3100,
			hide_from = "decal_stage_218_mask_arbol_2",
			["render.sprites[1].name"] = "stage_218_16_terreno_2_arbol_2",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].sort_y_offset"] = 128,
			template = "decal_nightfall_overlay",
			["render.sprites[1].z"] = 3000,
			hide_from = "decal_stage_218_spawner",
			["render.sprites[1].name"] = "stage218_1_spawner_noche",
			pos = v(512, 384)
		},
		{
			template = "decal_nightfall_overlay",
			["render.sprites[1].z"] = 3100,
			hide_from = "decal_stage_218_mask_ciudad_2",
			["render.sprites[1].name"] = "stage_218_14_terreno_2_ciudad_2",
			pos = v(512, 384)
		},
		{
			template = "decal_nightfall_overlay",
			["render.sprites[1].z"] = 3100,
			hide_from = "decal_stage_218_mask_arbol_1",
			["render.sprites[1].name"] = "stage_218_15_terreno_2_arbol_1",
			pos = v(512, 384)
		},
		{
			template = "decal_nightfall_overlay",
			["render.sprites[1].z"] = 3100,
			hide_from = "decal_stage_218_mask_ciudad_1",
			["render.sprites[1].name"] = "stage_218_13_terreno_2_ciudad_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_balcon_layer",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_mask_arbol_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_mask_arbol_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_mask_ciudad_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_mask_ciudad_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_nightfall",
			cut_list = {"fx_stage_218_explosion_entrada_denas"},
			notify_list = {},
			pos = v(512, 384),
			swap_list = {{
				from = "tower_holder_terrain_3_8",
				to = "tower_holder_terrain_3_10"
			}, {
				from = "decal_stage_218_statue_mask",
				to = "decal_stage_218_statue_mask_noche"
			}}
		},
		{
			template = "decal_stage_218_portal_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_portal_2",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_portal_3",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_portal_4",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_portal_back",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_puerta",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_spawner",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_statue_mask",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_veznan_body",
			pos = v(518, 635)
		},
		{
			template = "decal_stage_218_water_1",
			pos = v(512, 384)
		},
		{
			template = "decal_stage_218_water_2",
			pos = v(512, 384)
		},
		{
			["editor.r"] = -4.694936,
			["editor.path_id"] = 9,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(483, 489)
		},
		{
			["editor.r"] = -4.694936,
			["editor.path_id"] = 10,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(544, 490)
		},
		{
			["editor.r"] = -4.694936,
			["editor.path_id"] = 22,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(500, 511)
		},
		{
			["editor.r"] = -4.694936,
			["editor.path_id"] = 21,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(527, 511)
		},
		{
			["editor.r"] = 6.517059,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(273, 600)
		},
		{
			["editor.r"] = 9.1176,
			["editor.path_id"] = 11,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(752, 600)
		},
		{
			["editor.r"] = 9.292133,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(752, 601)
		},
		{
			["editor.r"] = 6.517059,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(226, 616)
		},
		{
			["editor.r"] = 9.1176,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(799, 616)
		},
		{
			["editor.r"] = 6.517059,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(315, 637)
		},
		{
			["editor.r"] = 9.1176,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(710, 637)
		},
		{
			["editor.r"] = 6.517059,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(263, 651)
		},
		{
			["editor.r"] = 9.22232,
			["editor.path_id"] = 12,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(762, 651)
		},
		{
			["editor.r"] = 9.292133,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 130,
			pos = v(762, 651)
		},
		{
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "12",
			pos = v(742, 164),
			["tower.default_rally_pos"] = v(829, 221)
		},
		{
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "7",
			pos = v(407, 198),
			["tower.default_rally_pos"] = v(505, 257)
		},
		{
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "8",
			pos = v(622, 201),
			["tower.default_rally_pos"] = v(511, 202)
		},
		{
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "14",
			pos = v(1014, 271),
			["tower.default_rally_pos"] = v(964, 206)
		},
		{
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "13",
			pos = v(911, 272),
			["tower.default_rally_pos"] = v(894, 360)
		},
		{
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "2",
			pos = v(112, 274),
			["tower.default_rally_pos"] = v(110, 202)
		},
		{
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "6",
			pos = v(298, 279),
			["tower.default_rally_pos"] = v(218, 275)
		},
		{
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "11",
			pos = v(725, 280),
			["tower.default_rally_pos"] = v(639, 319)
		},
		{
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "3",
			pos = v(170, 423),
			["tower.default_rally_pos"] = v(172, 357)
		},
		{
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "10",
			pos = v(736, 425),
			["tower.default_rally_pos"] = v(739, 363)
		},
		{
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "5",
			pos = v(289, 430),
			["tower.default_rally_pos"] = v(361, 381)
		},
		{
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "1",
			pos = v(113, 492),
			["tower.default_rally_pos"] = v(85, 569)
		},
		{
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "4",
			pos = v(276, 527),
			["tower.default_rally_pos"] = v(210, 593)
		},
		{
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_3_8,
			template = "tower_holder_terrain_3_8",
			["editor.game_mode"] = 0,
			["ui.nav_mesh_id"] = "9",
			pos = v(741, 527),
			["tower.default_rally_pos"] = v(815, 595)
		},
		{
			["tunnel.pick_fx"] = "fx_stage_218_portal_efecto_flip",
			["tunnel.name"] = "1",
			template = "tunnel_stage_218",
			["tunnel.place_pi"] = 17,
			untargetable_distance = 3,
			["tunnel.place_fx"] = "fx_stage_218_portal_efecto_flip",
			["tunnel.pick_pi"] = 1,
			pos = v(-13, 556)
		},
		{
			["tunnel.pick_fx"] = "fx_stage_218_portal_efecto_flip",
			["tunnel.name"] = "2",
			template = "tunnel_stage_218",
			["tunnel.place_pi"] = 18,
			untargetable_distance = 3,
			["tunnel.pick_pi"] = 2,
			pos = v(-13, 556)
		},
		{
			["tunnel.pick_fx"] = "fx_stage_218_portal_efecto_flip",
			["tunnel.name"] = "3",
			template = "tunnel_stage_218",
			["tunnel.place_pi"] = 19,
			untargetable_distance = 3,
			["tunnel.pick_pi"] = 3,
			pos = v(-13, 556)
		},
		{
			["tunnel.pick_fx"] = "fx_stage_218_portal_efecto_flip",
			["tunnel.name"] = "4",
			template = "tunnel_stage_218",
			["tunnel.place_pi"] = 20,
			untargetable_distance = 3,
			["tunnel.place_fx"] = "fx_stage_218_portal_efecto",
			["tunnel.pick_pi"] = 4,
			pos = v(-13, 556)
		},
		{
			["tunnel.pick_fx"] = "fx_stage_218_portal_efecto",
			["tunnel.name"] = "5",
			template = "tunnel_stage_218",
			["tunnel.place_pi"] = 17,
			untargetable_distance = 3,
			["tunnel.place_fx"] = "fx_stage_218_portal_efecto_flip",
			["tunnel.pick_pi"] = 5,
			pos = v(1031, 597)
		},
		{
			["tunnel.pick_fx"] = "fx_stage_218_portal_efecto",
			["tunnel.name"] = "6",
			template = "tunnel_stage_218",
			["tunnel.place_pi"] = 18,
			untargetable_distance = 3,
			["tunnel.pick_pi"] = 6,
			pos = v(1027, 599)
		},
		{
			["tunnel.pick_fx"] = "fx_stage_218_portal_efecto",
			["tunnel.name"] = "7",
			template = "tunnel_stage_218",
			["tunnel.place_pi"] = 19,
			untargetable_distance = 3,
			["tunnel.pick_pi"] = 7,
			pos = v(1027, 599)
		},
		{
			["tunnel.pick_fx"] = "fx_stage_218_portal_efecto",
			["tunnel.name"] = "8",
			template = "tunnel_stage_218",
			["tunnel.place_pi"] = 20,
			untargetable_distance = 3,
			["tunnel.place_fx"] = "fx_stage_218_portal_efecto",
			["tunnel.pick_pi"] = 8,
			pos = v(1027, 599)
		}
	},
	invalid_path_ranges = {
		{
			from = 0,
			to = 5,
			path_id = 1
		},
		{
			from = 0,
			to = 5,
			path_id = 2
		},
		{
			from = 0,
			to = 5,
			path_id = 3
		},
		{
			from = 0,
			to = 5,
			path_id = 4
		},
		{
			from = 0,
			to = 5,
			path_id = 5
		},
		{
			from = 0,
			to = 5,
			path_id = 6
		},
		{
			from = 0,
			to = 5,
			path_id = 7
		},
		{
			from = 0,
			to = 5,
			path_id = 8
		},
		{
			from = 0,
			to = 5,
			path_id = 13
		},
		{
			from = 0,
			to = 5,
			path_id = 14
		},
		{
			from = 0,
			to = 5,
			path_id = 15
		},
		{
			from = 0,
			to = 5,
			path_id = 16
		}
	},
	level_mode_overrides = {
		{
			locked_towers = {}
		},
		{
			locked_towers = {}
		},
		{
			available_towers = {"tower_build_knights", "tower_build_ranger"},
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
			max_upgrade_level = 5
		}
	},
	nav_mesh = {
		{4, nil, nil, 3},
		{6, 3},
		{5, 1, nil, 2},
		{9, nil, 1, 5},
		{10, 4, 3, 6},
		{7, 5, 2},
		{8, nil, 6},
		{12, 11, 7},
		{
			[3] = 4,
			[4] = 10
		},
		{nil, 9, 5, 11},
		{13, 10, 8, 12},
		{13, 11, 8},
		{14, nil, 11},
		{
			[3] = 13
		}
	},
	required_exoskeletons = {
		"MolochProyectileExplosionDef",
		"molochDef",
		"animations_denasDef",
		"animations_proyectilDef",
		"decal_piso_catapultaDef",
		"decal_piso_catapulta_terreno_1Def",
		"explosion_catapulta_terreno_1Def",
		"explosion_catapulta_terreno_2Def",
		"marker_piso_catapultaDef",
		"st_218_animations_portal_1Def",
		"st_218_animations_portal_2Def",
		"st_218_animations_portal_3Def",
		"st_218_animations_portal_4Def",
		"st_218_animations_portal_backDef",
		"stage_218_portal_efectoDef",
		"moloch_bottomDef",
		"veznan_fase1Def",
		"veznan_fase2Def",
		"veznan_fase2_balconDef",
		"veznan_stuntowerDef",
		"st_218_explosion_entrada_denasDef",
		"explosion_estatuaDef",
		"heal_decalDef",
		"healpump_decalDef",
		"teleportDef",
		"auraDef",
		"aura_bossDef",
		"aura_rayDef",
		"demon_circleDef",
		"st_218_terreno_2_animations_portal_1Def",
		"st_218_terreno_2_animations_portal_2Def",
		"st_218_terreno_2_animations_portal_3Def",
		"st_218_terreno_2_animations_portal_4Def",
		"st_218_terreno_2_portal_efectoDef",
		"MolochSmashDecalDef",
		"moloch_towerstunDef",
		"molochtargetDef",
		"animations_puerta_st_218_terreno_1Def",
		"animations_puerta_st_218_terreno_2Def",
		"moloch_handDef",
		"campanaDef",
		"grietaDef",
		"healDef",
		"shockwaveDef",
		"st_218_anims_agua_1Def",
		"st_218_anims_agua_2Def"
	},
	required_sounds = {"music_stage218", "enemies_T3", "stage_218", "terrain_3_common", "terrain_3_common_kr6", "terrain_1_common", "terrain_1_common_kr6"},
	required_textures = {"go_stage218_bg", "go_stage218", "go_stage218_moloch", "go_stage218_veznan", "go_stage218_denas", "go_enemies_T3", "go_enemies_T3_demons", "go_enemies_wastelands", "go_enemies_T1"},
	unlock_towers = {"tower_forger"}
}
