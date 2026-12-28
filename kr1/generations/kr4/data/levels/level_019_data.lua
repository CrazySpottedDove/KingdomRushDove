return {
	custom_spawn_pos = {{
		pos = v(80, 574)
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
			["render.sprites[1].name"] = "stage_kr4_019",
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		{
			pos = v(527, 515),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(532, 593),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		},
		{
			pos = v(337, 597),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(393, 537),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			pos = v(357, 436),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(257, 422),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3"
		},
		{
			pos = v(152, 490),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(233, 544),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			pos = v(520, 168),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(417, 171),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			pos = v(670, 616),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(631, 557),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			pos = v(699, 461),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(739, 537),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			pos = v(646, 102),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(556, 81),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			pos = v(179, 207),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(270, 264),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			pos = v(892, 476),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(816, 442),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			pos = v(732, 148),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(743, 234),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			pos = v(764, 300),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(853, 299),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		},
		{
			pos = v(657, 334),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(644, 265),
			["tower.holder_id"] = "13",
			["ui.nav_mesh_id"] = "13"
		},
		{
			pos = v(472, 332),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(502, 266),
			["tower.holder_id"] = "14",
			["ui.nav_mesh_id"] = "14"
		},
		{
			pos = v(368, 290),
			template = "kr4_overcharge_crystal"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 1,
			["editor.r"] = 1.5791294672350324,
			pos = v(405, 712),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 2,
			["editor.r"] = 1.5791294672350324,
			pos = v(458, 712),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 3,
			["editor.r"] = -1.5430256902014756,
			pos = v(613, 61),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 4,
			["editor.r"] = -1.5707963267948966,
			pos = v(553, 60),
			template = "editor_wave_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(955, 470),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(955, 340),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(81, 512),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(81, 639),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_defense_flag"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(954, 406),
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(80, 574),
			template = "decal_defend_point"
		},
		{
			pos = v(455, 452),
			template = "kr4_bubble_crystal"
		},
		{
			pos = v(751, 353),
			template = "kr4_bubble_crystal"
		},
		{
			pos = v(109, 163),
			["render.sprites[1].anchor"] = v(0.0, 1.366),
			["render.sprites[1].name"] = "stage_kr4_019_Stage_18_wf_lines_run",
			["render.sprites[1].scale"] = v(0.478, 1.0),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(124, 107),
			["render.sprites[1].anchor"] = v(0.341, -0.165),
			["render.sprites[1].name"] = "stage_kr4_019_Stage_18_wf_top_run",
			["render.sprites[1].scale"] = v(0.85, 0.85),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(213, -96),
			["render.sprites[1].anchor"] = v(2.109, -3.258),
			["render.sprites[1].name"] = "stage_kr4_019_Stage_18_wf_foam_run",
			["render.sprites[1].scale"] = v(0.99, 0.99),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(1129, 4),
			["render.sprites[1].anchor"] = v(0.515, 0.45),
			["render.sprites[1].name"] = "stage_kr4_019_Stage_18_water_sparks_run",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(1171, 41),
			["render.sprites[1].anchor"] = v(0.515, 0.45),
			["render.sprites[1].name"] = "stage_kr4_019_Stage_18_water_sparks_run",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(1082, 25),
			["render.sprites[1].anchor"] = v(0.515, 0.45),
			["render.sprites[1].name"] = "stage_kr4_019_Stage_18_water_sparks_run",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(562, 375),
			template = "decal_kr4_019_hypnotoad"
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
		{6, nil, 3, 14},
		{1, nil, 4, 3},
		{14, 2, 4, 15},
		{3, nil, nil, 9},
		{8, 14, 15},
		{10, nil, 1, 7},
		{10, 6, 1, 13},
		{11, 12, 5},
		{15, 4},
		{nil, nil, 7, 12},
		{nil, 12, 8},
		{nil, 7, 13, 11},
		{12, 7, 14, 11},
		{13, 1, 15, 5},
		{14, 3, 9}
	},
	required_sounds = {"sounds_stage_kr4_019"},
	required_templates = {"kr1.generations.kr4.templates.sapos_templates", "kr1.generations.kr4.templates.level_019_templates"},
	required_textures = {"go_stage_kr4_019", "go_stage_kr4_019_decor", "kr4_sapos", "kr4_sapos_spawner", "kr4_sapos_crystals"}
}
