return {
	required_sounds = {"sounds_stage_kr4_031", "enemies_terrain_6"},
	required_templates = {"kr1.generations.kr4.templates.dinos_templates", "kr1.generations.kr4.templates.dino_plants_templates", "kr1.generations.kr4.templates.level_031_templates"},
	required_textures = {"go_stage_kr4_031", "go_stage_kr4_031_decor", "kr4_dwarven_empire", "kr4_dinos"},
	required_exoskeletons = {
		"kr4_ambar_dino",
		"kr4_dino_nest_bottom",
		"kr4_dino_nest_egg_explosion",
		"kr4_dino_nest_top",
		"kr4_stage30_miner_1",
		"kr4_stage30_miner_2",
		"kr4_stage30_special_shine",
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
		"kr4_prehistoric_dwarf",
		"kr4_prehistoric_dwarf_hit",
		"kr4_prehistoric_dwarf_warcry",
		"kr4_pterodactyl",
		"kr4_pterodactyl_with_dwarf",
		"kr4_velociraptor",
		"kr4_velociraptor_eat_big",
		"kr4_velociraptor_eat_small",
		"kr4_velociraptor_egg",
		"kr4_demogorgon"
	},
	level_terrain_style = TERRAIN_STYLE_KR4_DINO,
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(73, 297)
	}},
	entities_list = {
		{
			template = "controller_kr4_dinos_ambience"
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_031",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(265, 274),
			["tower.default_rally_pos"] = v(249, 217),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(387, 490),
			["tower.default_rally_pos"] = v(308, 440),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(372, 302),
			["tower.default_rally_pos"] = v(379, 414),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(411, 128),
			["tower.default_rally_pos"] = v(380, 214),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(451, 550),
			["tower.default_rally_pos"] = v(348, 595),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(521, 172),
			["tower.default_rally_pos"] = v(476, 247),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(216, 388),
			["tower.default_rally_pos"] = v(218, 479),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(160, 325),
			["tower.default_rally_pos"] = v(135, 266),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(661, 375),
			["tower.default_rally_pos"] = v(700, 469),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(565, 418),
			["tower.default_rally_pos"] = v(476, 457),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(629, 217),
			["tower.default_rally_pos"] = v(612, 300),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(778, 203),
			["tower.default_rally_pos"] = v(856, 170),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(863, 363),
			["tower.default_rally_pos"] = v(865, 288),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(197, 534),
			["tower.default_rally_pos"] = v(296, 528),
			["ui.nav_mesh_id"] = "14",
			["tower.holder_id"] = "14"
		},
		{
			["editor.r"] = 0.0,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1129, 279)
		},
		{
			["editor.r"] = -0.016665123713940747,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1129, 332)
		},
		{
			["editor.r"] = -0.008333140440135918,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(902, 462)
		},
		{
			["editor.r"] = 1.5625320521352455,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(346, 666)
		},
		{
			template = "decal",
			pos = v(685.75, -57),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage30_cave2",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(367, 649),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.15,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "stage30_cave1_pc",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(-47, 427),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.2,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "Stage30_tunel1_pc",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(1052, 405),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.2,
			["render.sprites[1].z"] = Z_FLYING_HEROES + 1,
			["render.sprites[1].name"] = "Stage30_tunel2_pc",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal_defense_flag",
			pos = v(94, 395),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(120, 522),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(58, 232),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(84, 354),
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
			pos = v(73, 297)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(110, 467)
		}
	},
	invalid_path_ranges = {{
		from = 101,
		to = 216,
		path_id = 1
	}},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}}
}
