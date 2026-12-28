return {
	custom_spawn_pos = {{
		pos = v(962, 402)
	}},
	custom_start_pos = {
		pos = v(512, 384),
		zoom = 1.3
	},
	entities_list = {
		{
			template = "controller_kr4_sapos_ambience",
			min_delay = 11,
			max_delay = 19,
			sounds = {"bubbles"}
		},
		{
			template = "controller_kr4_sapos_ambience",
			min_delay = 11,
			max_delay = 19,
			sounds = {"crickets", "flies"}
		},
		{
			template = "controller_kr4_sapos_ambience",
			min_delay = 8,
			max_delay = 12,
			sounds = {"frog_croaks"}
		},
		{
			pos = v(512, 384),
			["render.sprites[1].name"] = "stage_kr4_020",
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		{
			pos = v(475, 588),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(555, 601),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		},
		{
			pos = v(308, 585),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(295, 527),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			pos = v(357, 447),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(386, 529),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3"
		},
		{
			pos = v(400, 250),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(485, 229),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			pos = v(669, 586),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(628, 534),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			pos = v(892, 531),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(849, 606),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			pos = v(569, 178),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(479, 149),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			pos = v(284, 225),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(241, 298),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			pos = v(845, 466),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(853, 411),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			pos = v(722, 264),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(717, 207),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			pos = v(878, 255),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(890, 198),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			pos = v(496, 377),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(465, 320),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		},
		{
			pos = v(645, 437),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(729, 490),
			["tower.holder_id"] = "13",
			["ui.nav_mesh_id"] = "13"
		},
		{
			pos = v(707, 122),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(736, 190),
			["tower.holder_id"] = "14",
			["ui.nav_mesh_id"] = "14"
		},
		{
			pos = v(287, 407),
			template = "kr4_overcharge_crystal"
		},
		{
			pos = v(575, 447),
			template = "kr4_overcharge_crystal"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 1,
			["editor.r"] = 1.5707963267948966,
			pos = v(440, 716),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 2,
			["editor.r"] = 3.141592653589793,
			pos = v(-116, 627),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 3,
			["editor.r"] = 3.141592653589793,
			pos = v(-116, 564),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 4,
			["editor.r"] = 3.141592653589793,
			pos = v(-115, 257),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 5,
			["editor.r"] = -1.5707963267948966,
			pos = v(571, 60),
			template = "editor_wave_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(957, 266),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(957, 135),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(957, 550),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(957, 677),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(957, 463),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(957, 332),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(962, 402),
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(962, 614),
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(962, 199),
			template = "decal_defend_point"
		},
		{
			pos = v(618, 335),
			template = "kr4_bubble_crystal"
		},
		{
			pos = v(90, 179.7),
			["render.sprites[1].anchor"] = v(0.5, 0),
			["render.sprites[1].name"] = "stage_kr4_020_stage_19_mask_1",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(814, 125),
			template = "decal_kr4_020_frogger"
		}
	},
	level_mode_overrides = {nil, nil, {
		locked_hero = false,
		locked_towers = {},
		max_upgrade_level = 6
	}},
	level_terrain_style = TERRAIN_STYLE_KR4_SAPOS,
	locked_hero = false,
	max_upgrade_level = 6,
	nav_mesh = {
		{5, nil, 2, 16},
		{1, nil, nil, 3},
		{12, 2, 15, 4},
		{7, 12, 8},
		{9, nil, 1, 13},
		{nil, nil, 5, 9},
		{14, 12, 4},
		{4, 15},
		{nil, 6, 13, 11},
		{11, 13, 7, 14},
		{nil, 9, 10},
		{16, 1, 3, 4},
		{9, 5, 16, 10},
		{11, 10, 7},
		{3, 2, nil, 8},
		{13, 5, 12, 10}
	},
	required_exoskeletons = {"kr4_020_polyx"},
	required_sounds = {"sounds_stage_kr4_020"},
	required_templates = {"kr1.generations.kr4.templates.sapos_templates", "kr1.generations.kr4.templates.level_019_templates", "kr1.generations.kr4.templates.level_020_templates"},
	required_textures = {"go_stage_kr4_020", "go_stage_kr4_020_decor", "kr4_sapos", "kr4_sapos_crystals", "kr4_sapos_boss"}
}
