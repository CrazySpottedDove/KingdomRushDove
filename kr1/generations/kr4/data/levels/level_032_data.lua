return {
	required_sounds = {"sounds_stage_kr4_032", "enemies_terrain_6"},
	required_templates = {"kr1.generations.kr4.templates.dinos_templates", "kr1.generations.kr4.templates.dino_plants_templates", "kr1.generations.kr4.templates.level_032_templates"},
	required_textures = {"go_stage_kr4_032", "go_stage_kr4_032_decor", "kr4_dwarven_empire", "kr4_dinos", "kr4_dinos_boss"},
	required_exoskeletons = {
		"kr4_bush_easter_egg",
		"kr4_carnivorous_plant_def",
		"kr4_carnivorous_plant_spit_decal",
		"kr4_carnivorous_plant_spit_fx",
		"kr4_carnivorous_plant_spit_proyectile",
		"kr4_carnivorous_plant_tongue_knot",
		"kr4_carnivorous_plant_tongue_ray",
		"kr4_carnivorous_plant_venom_decal",
		"kr4_carnivorous_plant_venom_fx",
		"kr4_carnivorous_plant_venom_modifier",
		"kr4_carnivorous_plant_venom_proyectile",
		"kr4_caveman",
		"kr4_cueva_break",
		"kr4_great_t",
		"kr4_great_t_decal_instakill",
		"kr4_great_t_eaten_decal",
		"kr4_great_t_fire",
		"kr4_great_t_grietas",
		"kr4_great_t_heal",
		"kr4_great_t_hit1",
		"kr4_great_t_hit2",
		"kr4_great_t_instakill",
		"kr4_great_t_instakill_small",
		"kr4_great_t_meteor",
		"kr4_great_t_meteor_explosion",
		"kr4_great_t_meteor_shadow",
		"kr4_great_t_proyectile",
		"kr4_great_t_rugido_decal",
		"kr4_great_t_rugido_fx",
		"kr4_great_t_shaman",
		"kr4_prehistoric_dwarf",
		"kr4_prehistoric_dwarf_hit",
		"kr4_prehistoric_dwarf_warcry",
		"kr4_pterodactyl",
		"kr4_pterodactyl_with_dwarf",
		"kr4_special_moai",
		"kr4_velociraptor",
		"kr4_velociraptor_eat_big",
		"kr4_velociraptor_eat_small",
		"kr4_velociraptor_egg"
	},
	level_terrain_style = TERRAIN_STYLE_KR4_DINO,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(54, 396)
	}},
	entities_list = {
		{
			template = "controller_kr4_dinos_ambience"
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_032",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(282, 618),
			["tower.default_rally_pos"] = v(275, 545),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(380, 292),
			["tower.default_rally_pos"] = v(473, 342),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(651, 615),
			["tower.default_rally_pos"] = v(641, 546),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(365, 480),
			["tower.default_rally_pos"] = v(304, 547),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(221, 224),
			["tower.default_rally_pos"] = v(204, 169),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(467, 619),
			["tower.default_rally_pos"] = v(408, 565),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_dino",
			pos = v(430, 193),
			["tower.default_rally_pos"] = v(408, 132),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_dino",
			pos = v(430, 193),
			["tower.default_rally_pos"] = v(408, 132),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			editor_game_mode = GAME_MODE_IRON,
			template = "tower_orc_warriors",
			pos = v(430, 193),
			["tower.default_rally_pos"] = v(408, 132),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(140, 517),
			["tower.default_rally_pos"] = v(200, 583),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(131, 311),
			["tower.default_rally_pos"] = v(130, 401),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(756, 468),
			["tower.default_rally_pos"] = v(760, 399),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_dino",
			pos = v(565, 474),
			["tower.default_rally_pos"] = v(474, 530),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_dino",
			pos = v(565, 474),
			["tower.default_rally_pos"] = v(474, 530),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			editor_game_mode = GAME_MODE_IRON,
			template = "tower_orc_warriors",
			pos = v(565, 474),
			["tower.default_rally_pos"] = v(474, 530),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(580, 294),
			["tower.default_rally_pos"] = v(561, 232),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(683, 182),
			["tower.default_rally_pos"] = v(632, 240),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(793, 309),
			["tower.default_rally_pos"] = v(705, 354),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			["editor.r"] = 0.26916749278570046,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(745, 604)
		},
		{
			["editor.r"] = 0.27002561614486076,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(759, 564)
		},
		{
			["editor.r"] = -0.008333140440135918,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(860, 447)
		},
		{
			["editor.r"] = -0.008333140440135918,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(821, 416)
		},
		{
			["editor.r"] = -0.008403163547646988,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(859, 383)
		},
		{
			["editor.r"] = 0.0582673029695334,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(927, 169)
		},
		{
			["editor.r"] = 0.0,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(899, 414)
		},
		{
			template = "decal",
			pos = v(993, -96),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_FLYING_HEROES + 1,
			["render.sprites[1].name"] = "stage31_cuevas1",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(1086, 188),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.338,
			["render.sprites[1].z"] = Z_FLYING_HEROES + 1,
			["render.sprites[1].name"] = "stage31_cuevas2_pc",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(881, 400),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = -0.3,
			["render.sprites[1].z"] = Z_FLYING_HEROES + 1,
			["render.sprites[1].name"] = "stage31_cuevas3",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(866, 496),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.2,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage31_cuevas4",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(808, 410),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = -1.635,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage31_cuevas5",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(774, 700),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.462,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage31_cuevas6",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(1007, -141),
			["render.sprites[1].anchor.x"] = 0,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_FLYING_HEROES + 1,
			["render.sprites[1].name"] = "stage31_cuevas7_pc",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal_defense_flag",
			pos = v(53, 240),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(53, 107),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(53, 459),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(53, 326),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(53, 575),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(53, 693),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(54, 175)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(54, 396)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(54, 636)
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{6, nil, 8, 4},
		{12, 4, 5, 7},
		{nil, nil, 6, 11},
		{11, 1, 8, 2},
		{2, 4, 9, nil},
		{3, nil, 1, 4},
		{12, 2, 5, nil},
		{1, nil, nil, 9},
		{5, 8, nil, nil},
		{nil, 3, 11, 14},
		{10, 3, 4, 12},
		{14, 11, 7, 13},
		{nil, 12, 7, nil},
		{nil, 10, 12, 13}
	}
}
