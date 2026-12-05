return {
	custom_spawn_pos = {{
		pos = v(50, 485)
	}, {
		pos = v(50, 310)
	}, {
		pos = v(390, 400)
	}, {
		pos = v(460, 400)
	}},
	custom_start_pos = {
		pos = v(400, 450),
		zoom = 1
	},
	entities_list = {
		{
			max_delay = 13,
			min_delay = 7,
			only_on_preparation = true,
			sounds = {"Terrain1AmbienceSoundBirds", "Terrain1AmbienceSoundWind", "Terrain1AmbienceSoundCicadas", "Update1AmbienceSoundGrizzlyRoar", "Update1AmbienceSoundHushOwl"},
			template = "background_sounds_kr5"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(704, 364),
			template = "bandit_princess_bandit"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(704, 364),
			template = "bandit_princess_bandit"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(681, 334),
			template = "bandit_princess_blackguard_stage_221"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(681, 334),
			template = "bandit_princess_blackguard_stage_221"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(737, 404),
			template = "bandit_princess_trickster"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(737, 404),
			template = "bandit_princess_trickster"
		},
		{
			template = "controller_stage_221"
		},
		{
			pos = v(512, 384),
			["render.sprites[1].name"] = "Stage221_0001",
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 4,
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			pos = v(639, 52),
			show_at_wave = 6,
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			pos = v(-111, 384),
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 2,
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			pos = v(-111, 556),
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 3,
			["editor.flip"] = 0,
			["editor.orientation"] = 4,
			pos = v(346, 690),
			template = "decal_defend_point"
		},
		{
			["editor.flip"] = 0,
			pos = v(710, 43),
			show_at_wave = 6,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			pos = v(563, 55),
			show_at_wave = 6,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			pos = v(-112, 317),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			pos = v(-112, 455),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(-111, 492),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			pos = v(-110, 617),
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			pos = v(277, 670),
			show_at_wave = 1,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			pos = v(413, 670),
			show_at_wave = 1,
			template = "decal_defense_flag"
		},
		{
			pos = v(512, 384),
			template = "decal_stage221_7_camino_boss"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_10"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_11_spawner_3"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_12_spawner_4"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_13_spawner_5"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_14_spawner_6"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_15"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_16_spawner_7"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_1_medio_camp_2"
		},
		{
			hide_at_wave = 1,
			pos = v(512, 384),
			template = "decal_stage_221_2_puerta"
		},
		{
			pos = v(512, 384),
			show_at_wave = 1,
			template = "decal_stage_221_3"
		},
		{
			hide_at_wave = 1,
			pos = v(512, 384),
			template = "decal_stage_221_3_campamento"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_4"
		},
		{
			hide_at_wave = 1,
			pos = v(512, 384),
			template = "decal_stage_221_4_campamento"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_5"
		},
		{
			hide_at_wave = 1,
			pos = v(512, 384),
			template = "decal_stage_221_6"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_8_spawner_2"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_9"
		},
		{
			hide_at_wave = 1,
			pos = v(512, 384),
			template = "decal_stage_221_bandit_fire_1"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_bandit_fire_2"
		},
		{
			hide_at_wave = 1,
			pos = v(512, 384),
			template = "decal_stage_221_bandit_horse"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_bandit_recostado"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_boss_throne"
		},
		{
			hide_at_wave = 1,
			pos = v(512, 384),
			template = "decal_stage_221_cuerdaropa_bandit"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_esclavos"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_fortaleza"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_horse_1"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_horse_2"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_jarron_boss_1"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_jarron_boss_2"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_kingpin_throne_mask"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_medio_camp"
		},
		{
			hide_at_wave = 6,
			pos = v(512, 384),
			template = "decal_stage_221_shadowblade_blackguard"
		},
		{
			hide_at_wave = 1,
			pos = v(512, 384),
			template = "decal_stage_221_shadowblade_sitting"
		},
		{
			pos = v(512, 384),
			template = "decal_stage_221_spawner"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 17,
			["editor.r"] = 0,
			pos = v(843, 220),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 12,
			["editor.r"] = 0,
			pos = v(652, 237),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 7,
			["editor.r"] = 0,
			pos = v(284, 277),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 15,
			["editor.r"] = 0,
			pos = v(833, 278),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 5,
			["editor.r"] = 0.19198621771934,
			pos = v(1102, 305),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 10,
			["editor.r"] = 0,
			pos = v(459, 329),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 20,
			["editor.r"] = 0.12217304763957,
			pos = v(1081, 343),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 6,
			["editor.r"] = 0.12217304763957,
			pos = v(1121, 343),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 18,
			["editor.r"] = 0,
			pos = v(907, 358),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 2,
			["editor.r"] = -5.829399701661,
			pos = v(497, 374),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 1,
			["editor.r"] = -0.052359877559866,
			pos = v(488, 431),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 8,
			["editor.r"] = 0,
			pos = v(196, 443),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 21,
			["editor.r"] = 0.89011791851709,
			pos = v(778, 450),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 22,
			["editor.r"] = 0.89011791851709,
			pos = v(742, 473),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 19,
			["editor.r"] = 0.89011791851709,
			pos = v(742, 473),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 3,
			["editor.r"] = -0.99483767363681,
			pos = v(541, 481),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 4,
			["editor.r"] = 0.89011791851709,
			pos = v(813, 503),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 130,
			["editor.path_id"] = 23,
			["editor.r"] = 0.89011791851709,
			pos = v(777, 521),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 11,
			["editor.r"] = 0,
			pos = v(628, 524),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 14,
			["editor.r"] = 0,
			pos = v(405, 545),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 13,
			["editor.r"] = 0,
			pos = v(511, 582),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 9,
			["editor.r"] = 0,
			pos = v(115, 607),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 240,
			["editor.path_id"] = 16,
			["editor.r"] = 0,
			pos = v(463, 649),
			template = "editor_wave_flag"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(915, 203),
			show_at_wave = 6,
			template = "tower_mage_1",
			["tower.default_rally_pos"] = v(868, 291),
			["tower.holder_id"] = "14",
			["ui.nav_mesh_id"] = "14"
		},
		{
			["editor.game_mode"] = 3,
			pos = v(299, 383),
			show_at_wave = 1,
			template = "tower_mage_1",
			["tower.default_rally_pos"] = v(403, 413),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(52, 224),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(48, 314),
			["tower.holder_id"] = "2",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "2"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(96, 379),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(48, 314),
			["tower.holder_id"] = "3",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "3"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(12, 403),
			template = "tower_holder_terrain_1_1",
			["tower.default_rally_pos"] = v(92, 467),
			["tower.holder_id"] = "1",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_1,
			["ui.nav_mesh_id"] = "1"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(915, 203),
			show_at_wave = 6,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(868, 291),
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "14"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(915, 203),
			show_at_wave = 6,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(868, 291),
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "14"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(915, 203),
			show_at_wave = 6,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(868, 291),
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "14"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(915, 203),
			show_at_wave = 6,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(868, 291),
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "14"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(915, 203),
			show_at_wave = 6,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(868, 291),
			["tower.holder_id"] = "14",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "14"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(753, 204),
			show_at_wave = 6,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(756, 294),
			["tower.holder_id"] = "12",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "12"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(539, 229),
			show_at_wave = 6,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(637, 220),
			["tower.holder_id"] = "9",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "9"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(472, 288),
			show_at_wave = 6,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(365, 333),
			["tower.holder_id"] = "8",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "8"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(579, 306),
			show_at_wave = 6,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(674, 269),
			["tower.holder_id"] = "11",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "11"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(844, 363),
			show_at_wave = 6,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(731, 353),
			["tower.holder_id"] = "13",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "13"
		},
		{
			["editor.game_mode"] = 1,
			pos = v(299, 383),
			show_at_wave = 1,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(403, 413),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 2,
			pos = v(299, 383),
			show_at_wave = 1,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(403, 413),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 6,
			pos = v(299, 383),
			show_at_wave = 1,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(403, 413),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 7,
			pos = v(299, 383),
			show_at_wave = 1,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(403, 413),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 8,
			pos = v(299, 383),
			show_at_wave = 1,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(403, 413),
			["tower.holder_id"] = "5",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "5"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(405, 505),
			show_at_wave = 1,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(325, 464),
			["tower.holder_id"] = "7",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "7"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(102, 538),
			show_at_wave = 1,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(31, 484),
			["tower.holder_id"] = "4",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "4"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(311, 547),
			show_at_wave = 1,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(394, 600),
			["tower.holder_id"] = "6",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "6"
		},
		{
			["editor.game_mode"] = 0,
			pos = v(559, 605),
			show_at_wave = 1,
			template = "tower_holder_terrain_1_2",
			["tower.default_rally_pos"] = v(477, 573),
			["tower.holder_id"] = "10",
			["tower.terrain_style"] = TERRAIN_STYLE_KR6_TERRAIN_1_2,
			["ui.nav_mesh_id"] = "10"
		}
	},
	invalid_path_ranges = {
		{
			from = 1,
			path_id = 1,
			to = 8
		},
		{
			from = 1,
			path_id = 2,
			to = 5
		},
		{
			from = 1,
			path_id = 3,
			to = 8
		},
		{
			from = 1,
			path_id = 4,
			to = 10
		},
		{
			from = 1,
			path_id = 12,
			to = 39
		},
		{
			from = 1,
			path_id = 13,
			to = 62
		},
		{
			from = 1,
			path_id = 14,
			to = 17
		},
		{
			from = 1,
			path_id = 15,
			to = 11
		},
		{
			from = 1,
			path_id = 16,
			to = 5
		},
		{
			from = 1,
			path_id = 17,
			to = 4
		},
		{
			from = 1,
			path_id = 18,
			to = 4
		}
	},
	level_mode_overrides = {{
		locked_towers = {}
	}, {
		locked_towers = {
			"tower_royal_archers_lvl4",
			"tower_paladin_covenant_lvl4",
			"tower_arcane_wizard_lvl4",
			"tower_tricannon_lvl4",
			"tower_arborean_emissary_lvl4",
			"tower_demon_pit_lvl4",
			"tower_elven_stargazers_lvl4",
			"tower_rocket_gunners_lvl4",
			"tower_necromancer_lvl4",
			"tower_ballista_lvl4",
			"tower_flamespitter_lvl4",
			"tower_barrel_lvl4",
			"tower_sand_lvl4",
			"tower_ghost_lvl4",
			"tower_ray_lvl4",
			"tower_dark_elf_lvl4",
			"tower_dwarf_lvl4",
			"tower_hermit_toad_lvl4",
			"tower_sparking_geode_lvl4"
		}
	}, {
		available_towers = {"tower_build_owl", "tower_build_wildcat"},
		locked_towers = {}
	}},
	level_terrain_style = TERRAIN_STYLE_KR6_TERRAIN_1_2,
	level_terrain_type = 5,
	locked_hero = false,
	nav_mesh = {
		{
			[1] = 3,
			[2] = 4,
			[4] = 2
		},
		{5, 3, 1},
		{5, 4, 1, 2},
		{
			[1] = 6,
			[3] = 1,
			[4] = 3
		},
		{8, 6, 3},
		{
			[1] = 7,
			[3] = 4,
			[4] = 5
		},
		{
			[1] = 10,
			[3] = 6,
			[4] = 8
		},
		{11, 7, 5, 9},
		{12, 11, 8},
		{
			[3] = 7,
			[4] = 11
		},
		{13, 10, 8, 9},
		{
			[1] = 14,
			[3] = 9
		},
		{
			[3] = 11,
			[4] = 14
		},
		{
			[2] = 13,
			[3] = 12
		}
	},
	required_exoskeletons = {
		"stage_3_bandit_fire_1Def",
		"stage_3_bandit_fire_2Def",
		"stage_3_bandit_horseDef",
		"stage_3_bandit_recostadoDef",
		"stage_3_cuerdaropa_banditDef",
		"stage_3_esclavosDef",
		"stage_3_horse_1Def",
		"stage_3_horse_2Def",
		"stage_3_jarron_boss_1Def",
		"stage_3_jarron_boss_2Def",
		"stage_3_shadowblade_blackguardDef",
		"stage_3_shadowblade_sittingDef",
		"kingpin_boss_throneDef",
		"kingpin_boss_walkDef",
		"kingpin_boss_carroDef",
		"kingpin_carro_baseDef",
		"kingpin_bombDef",
		"kingpin_destroy_campDef",
		"kingpin_explosion_polvoDef",
		"kingpin_barril_bossDef",
		"kingpin_barril_markerDef",
		"kingpin_decal_rotura_piso_barrilDef",
		"kingpin_modifierDef",
		"kingpin_tierra_trickster_1Def",
		"kingpin_tierra_trickster_2Def",
		"kingpin_explosion_area_attackDef",
		"kingpin_explosion_area_circleDef",
		"stage_221_cine_explosion_introDef",
		"stage_221_cine_explosion_wave6Def",
		"stage_221_cine_pipDef"
	},
	required_sounds = {"music_stage221", "enemies_kr6_bandits", "enemies_T1", "stage_220", "stage_221", "terrain_1_common", "terrain_1_common_kr6", "update_1_common"},
	required_templates = {"kr1.generations.kr6.templates.level_019_templates", "kr1.generations.kr6.templates.level_020_templates", "kr1.generations.kr6.templates.level_021_templates"},
	required_textures = {"go_stage221_bg", "go_stage221", "go_stage221_kingpin", "go_stage221_cinematic", "go_enemies_T1", "go_enemies_kr6_bandits"}
}
