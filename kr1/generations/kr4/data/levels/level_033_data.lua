return {
	required_sounds = {"sounds_stage_kr4_033", "enemies_terrain_8"},
	required_templates = {"kr1.generations.kr4.templates.sandstorm_templates", "kr1.generations.kr4.templates.level_033_templates"},
	required_textures = {"go_stage_kr4_033", "go_stage_kr4_033_decor", "kr4_sandstorm", "kr4_sandstorm_aux", "kr4_sandstorm_malagar"},
	level_terrain_style = TERRAIN_STYLE_KR4_SANDSTORM,
	locked_hero = false,
	max_upgrade_level = 6,
	unlock_towers = {"tower_sandworm"},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(75, 330)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_033",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(420, 309),
			["tower.default_rally_pos"] = v(415, 261),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(250, 337),
			["tower.default_rally_pos"] = v(271, 282),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(530, 198),
			["tower.default_rally_pos"] = v(549, 276),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(322, 209),
			["tower.default_rally_pos"] = v(322, 287),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(689, 413),
			["tower.default_rally_pos"] = v(656, 486),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(519, 390),
			["tower.default_rally_pos"] = v(499, 470),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(645, 292),
			["tower.default_rally_pos"] = v(661, 250),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(769, 205),
			["tower.default_rally_pos"] = v(848, 245),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(818, 323),
			["tower.default_rally_pos"] = v(756, 281),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_sandstorm",
			pos = v(843, 488),
			["tower.default_rally_pos"] = v(850, 567),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			["editor.r"] = 0.6385342622197835,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1148, 493)
		},
		{
			["editor.r"] = 0.0582673029695334,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(1138, 216)
		},
		{
			["editor.r"] = 1.6041173226731438,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(496, 713)
		},
		{
			template = "decal_defense_flag",
			pos = v(75, 378),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(75, 258),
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
			pos = v(75, 330)
		},
		{
			template = "decal",
			pos = v(58, 171),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(283, 67),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(200, 34),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(285, 15),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(137, 1),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(116, 46),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(98, 93),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(31, 62),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(46, 7),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(159, 103),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(86, 440),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(156, 609),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(60, 717),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(47, 121),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(-36, 720),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(-126, 714),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(-119, 553),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(-156, 645),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(-30, 136),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(-114, 88),
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "kr4_hh_water_sparks_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(79, 637),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_boat_sail_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(131, 256),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_stage32_camp_flag_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(629, 94),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_stage32_camp_flag_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(125, 184),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_stage32_ships_flag_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(211, 142),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_stage32_ships_flag_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(477, 117),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_stage32_firepit_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(594, 42),
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "kr4_hh_blacksmith_achievement_worker_run",
			["render.sprites[1].animated"] = true
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}}
}
