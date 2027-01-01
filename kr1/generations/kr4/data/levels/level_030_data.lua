return {
	required_sounds = {"sounds_stage_kr4_030", "enemies_terrain_6"},
	required_templates = {"kr1.generations.kr4.templates.dinos_templates", "kr1.generations.kr4.templates.level_030_templates"},
	required_textures = {"go_stage_kr4_030", "go_stage_kr4_030_decor", "kr4_dwarven_empire", "kr4_dinos"},
	required_exoskeletons = {
		"kr4_dino_egg",
		"kr4_incredibles",
		"kr4_dino_nest_bottom",
		"kr4_dino_nest_egg_explosion",
		"kr4_dino_nest_top",
		"kr4_caveman",
		"kr4_prehistoric_dwarf",
		"kr4_prehistoric_dwarf_hit",
		"kr4_prehistoric_dwarf_warcry",
		"kr4_pterodactyl",
		"kr4_pterodactyl_with_dwarf",
		"kr4_velociraptor",
		"kr4_velociraptor_eat_big",
		"kr4_velociraptor_eat_small",
		"kr4_velociraptor_egg"
	},
	level_terrain_style = TERRAIN_STYLE_KR4_DINO,
	locked_hero = false,
	max_upgrade_level = 6,
	unlock_towers = {"tower_ignis_altar"},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(79, 310)
	}},
	entities_list = {
		{
			template = "controller_kr4_dinos_ambience"
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_030",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(350, 237),
			["tower.default_rally_pos"] = v(342, 330),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(326, 541),
			["tower.default_rally_pos"] = v(385, 499),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(431, 391),
			["tower.default_rally_pos"] = v(341, 401),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(384, 159),
			["tower.default_rally_pos"] = v(461, 128),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(568, 600),
			["tower.default_rally_pos"] = v(480, 539),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_cave",
			pos = v(464, 229),
			["tower.default_rally_pos"] = v(572, 233),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_cave",
			pos = v(464, 229),
			["tower.default_rally_pos"] = v(572, 233),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			editor_game_mode = GAME_MODE_IRON,
			["tower.terrain_style"] = TERRAIN_STYLE_KR4_CAVE,
			["render.sprites[1].name"] = TERRAIN_STYLE_SPRITE_DICT[TERRAIN_STYLE_KR4_CAVE],
			template = "tower_ignis_altar",
			pos = v(464, 229),
			["tower.default_rally_pos"] = v(572, 233),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(248, 370),
			["tower.default_rally_pos"] = v(249, 316),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(196, 225),
			["tower.default_rally_pos"] = v(157, 317),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(630, 394),
			["tower.default_rally_pos"] = v(727, 409),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(516, 454),
			["tower.default_rally_pos"] = v(590, 531),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(578, 111),
			["tower.default_rally_pos"] = v(518, 179),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(647, 294),
			["tower.default_rally_pos"] = v(694, 244),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_dino",
			pos = v(837, 327),
			["tower.default_rally_pos"] = v(740, 322),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = 0.9780989220598338,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(710, 618)
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(371, 702)
		},
		{
			["editor.r"] = 1.577692769183245,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(419, 677)
		},
		{
			["editor.r"] = 0.9804895798595247,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(672, 644)
		},
		{
			["editor.r"] = 0.7736340002476896,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(850, 470)
		},
		{
			["editor.r"] = 0.24497866312686414,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(463, 321)
		},
		{
			template = "decal_defense_flag",
			pos = v(78, 236),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(78, 368),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(362, 65),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(525, 65),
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
			pos = v(441, 70)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(79, 310)
		},
		{
			template = "decal",
			pos = v(822, 414),
			["render.sprites[1].anchor.x"] = 0,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].name"] = "Stage29_DwarfTunnelMask",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(616, 557),
			["render.sprites[1].anchor.x"] = 0,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].name"] = "Stage29_CaveMask",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(1015, 350),
			["render.sprites[1].anchor.x"] = 0,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].name"] = "Stage29_DwarfTunnelMaskExtraPC",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(128, 379),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.156,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage2_firepit_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(490, 665),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.156,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage2_firepit_run",
			["render.sprites[1].animated"] = true
		},
		{
			template = "decal",
			pos = v(738, 139),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.156,
			["render.sprites[1].z"] = Z_DECALS,
			["render.sprites[1].name"] = "stage2_firepit_run",
			["render.sprites[1].animated"] = true
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}},
	nav_mesh = {
		{6, 7, 8, 4},
		{10, nil, nil, 3},
		{10, 2, 7, 6},
		{6, 1, 8, nil},
		{nil, nil, 2, 10},
		{12, 3, 4, 11},
		{3, 2, nil, 8},
		{1, 7, nil, nil},
		{13, 5, 10, 12},
		{9, 5, 3, 12},
		{13, 6, 4, nil},
		{13, 9, 6, 11},
		{nil, 5, 12, nil}
	}
}
