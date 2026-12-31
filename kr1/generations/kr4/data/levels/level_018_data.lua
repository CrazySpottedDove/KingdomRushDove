return {
	custom_spawn_pos = {{
		pos = v(203, 415)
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
			["render.sprites[1].name"] = "stage_kr4_018",
			["render.sprites[1].z"] = 1000,
			template = "decal_background"
		},
		{
			pos = v(718, 602),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(623, 608),
			["tower.holder_id"] = "1",
			["ui.nav_mesh_id"] = "1"
		},
		{
			pos = v(494, 580),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(520, 521),
			["tower.holder_id"] = "2",
			["ui.nav_mesh_id"] = "2"
		},
		{
			pos = v(367, 297),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(321, 221),
			["tower.holder_id"] = "3",
			["ui.nav_mesh_id"] = "3"
		},
		{
			pos = v(438, 262),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(421, 192),
			["tower.holder_id"] = "4",
			["ui.nav_mesh_id"] = "4"
		},
		{
			pos = v(290, 458),
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(350, 425),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			pos = v(290, 458),
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(350, 425),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			pos = v(290, 458),
			editor_game_mode = GAME_MODE_IRON,
			template = "tower_deep_devils",
			["tower.default_rally_pos"] = v(350, 425),
			["tower.holder_id"] = "5",
			["ui.nav_mesh_id"] = "5"
		},
		{
			pos = v(533, 279),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(505, 206),
			["tower.holder_id"] = "6",
			["ui.nav_mesh_id"] = "6"
		},
		{
			pos = v(615, 455),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(606, 550),
			["tower.holder_id"] = "7",
			["ui.nav_mesh_id"] = "7"
		},
		{
			pos = v(530, 432),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(521, 510),
			["tower.holder_id"] = "8",
			["ui.nav_mesh_id"] = "8"
		},
		{
			pos = v(838, 598),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(786, 537),
			["tower.holder_id"] = "9",
			["ui.nav_mesh_id"] = "9"
		},
		{
			pos = v(622, 136),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(599, 221),
			["tower.holder_id"] = "10",
			["ui.nav_mesh_id"] = "10"
		},
		{
			pos = v(152, 252),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(251, 279),
			["tower.holder_id"] = "11",
			["ui.nav_mesh_id"] = "11"
		},
		{
			pos = v(886, 454),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(869, 533),
			["tower.holder_id"] = "12",
			["ui.nav_mesh_id"] = "12"
		},
		{
			pos = v(752, 207),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(699, 284),
			["tower.holder_id"] = "13",
			["ui.nav_mesh_id"] = "13"
		},
		{
			pos = v(862, 328),
			template = "tower_holder_kr4_sapos",
			["tower.default_rally_pos"] = v(812, 275),
			["tower.holder_id"] = "14",
			["ui.nav_mesh_id"] = "14"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 1,
			["editor.r"] = 0.11909188524916606,
			pos = v(911, 571),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 2,
			["editor.r"] = 1.0303768265243125,
			pos = v(659, 663),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 3,
			["editor.r"] = 0.05978781409342951,
			pos = v(911, 249),
			template = "editor_wave_flag"
		},
		{
			["editor.len"] = 200,
			["editor.path_id"] = 4,
			["editor.r"] = 0.11909188524916606,
			pos = v(911, 526),
			template = "editor_wave_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(409, 561),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(328, 502),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(242, 434),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.flip"] = 0,
			["editor.tag"] = 0,
			pos = v(160, 375),
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_defense_flag"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(363, 540),
			template = "decal_defend_point"
		},
		{
			["editor.alpha"] = 10,
			["editor.exit_id"] = 1,
			["editor.flip"] = 0,
			["editor.orientation"] = 1,
			pos = v(201, 414),
			template = "decal_defend_point"
		},
		{
			pos = v(-143, 304),
			["render.sprites[1].anchor"] = v(0.629, 0.797),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_waterfall_lake_drops_run",
			["render.sprites[1].scale"] = v(1.19, 1.19),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-10, 314),
			["render.sprites[1].anchor"] = v(0.629, 0.797),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_waterfall_lake_drops_run",
			["render.sprites[1].scale"] = v(1.19, 1.19),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-89, 343),
			["render.sprites[1].anchor"] = v(0.427, 0.411),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_waterfall_lake_waves_run",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(964, 8),
			["render.sprites[1].anchor"] = v(0.443, 0.437),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_waterfall_lines_right_run",
			["render.sprites[1].scale"] = v(-0.78, 0.562),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(177, 426),
			["render.sprites[1].anchor"] = v(0.474, -0.055),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_ship_door_chain",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_static"
		},
		{
			pos = v(131, 397),
			["render.sprites[1].anchor"] = v(0.474, -0.055),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_ship_door_chain",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_static"
		},
		{
			pos = v(334, 559),
			["render.sprites[1].anchor"] = v(0.474, -0.055),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_ship_door_chain",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_static"
		},
		{
			pos = v(291, 523),
			["render.sprites[1].anchor"] = v(0.474, -0.055),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_ship_door_chain",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_static"
		},
		{
			pos = v(301, 569),
			["render.sprites[1].anchor"] = v(0.645, 0.378),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_ship_door_shade",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_static"
		},
		{
			pos = v(135, 445),
			["render.sprites[1].anchor"] = v(0.645, 0.378),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_ship_door_shade",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal_static"
		},
		{
			pos = v(-66, 11),
			["render.sprites[1].anchor"] = v(0.341, 0.422),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_foam_down_run",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-60, 316),
			["render.sprites[1].anchor"] = v(0.357, 0.381),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_foam_small_run",
			["render.sprites[1].scale"] = v(-1.844, 1.844),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-80, 126),
			["render.sprites[1].anchor"] = v(0.52, 0.547),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_foam_mid_run",
			["render.sprites[1].scale"] = v(0.794, 0.794),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-25, 283),
			["render.sprites[1].anchor"] = v(0.356, 0.38),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_foam_small_run",
			["render.sprites[1].scale"] = v(-1.376, 1.376),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-109, 191),
			["render.sprites[1].anchor"] = v(0.356, 0.38),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_foam_small_run",
			["render.sprites[1].scale"] = v(-1.376, 1.376),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-48, 226),
			["render.sprites[1].anchor"] = v(0.357, 0.381),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_foam_small_run",
			["render.sprites[1].scale"] = v(1.067, 1.067),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-74, 197),
			["render.sprites[1].anchor"] = v(0.486, 0.512),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_waterfall_shine_mid_run",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-132, 286),
			["render.sprites[1].anchor"] = v(0.732, 0.585),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_waterfall_shine_top_left_run",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-20, 293),
			["render.sprites[1].anchor"] = v(0.398, 0.445),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_waterfall_shine_top_right_run",
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-132, 278),
			["render.sprites[1].anchor"] = v(0.356, 0.38),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_foam_small_run",
			["render.sprites[1].scale"] = v(1.376, 1.376),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-15, 165),
			["render.sprites[1].anchor"] = v(0.443, 0.437),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_waterfall_lines_right_run",
			["render.sprites[1].scale"] = v(-1.754, 1.262),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-122, 303),
			["render.sprites[1].anchor"] = v(0.357, 0.381),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_foam_small_run",
			["render.sprites[1].scale"] = v(1.067, 1.067),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-52, 295),
			["render.sprites[1].anchor"] = v(0.356, 0.38),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_foam_small_run",
			["render.sprites[1].scale"] = v(1.376, 1.376),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-132, 176),
			["render.sprites[1].anchor"] = v(0.5, 0.5),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_waterfall_lines_left_run",
			["render.sprites[1].scale"] = v(-1.753, 1.263),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(-50, 189),
			["render.sprites[1].anchor"] = v(0.357, 0.381),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_foam_small_run",
			["render.sprites[1].scale"] = v(-1.067, 1.067),
			["render.sprites[1].z"] = Z_DECALS,
			template = "decal"
		},
		{
			pos = v(1009.02, 223.39),
			["render.sprites[1].anchor"] = v(0.388, 0.084),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_mask_4",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(1009.54, 514.16),
			["render.sprites[1].anchor"] = v(0.368, 0.082),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_mask_3",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(676.49, 687.94),
			["render.sprites[1].anchor"] = v(0.321, 0.084),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_mask_2",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(230.1, 539.97),
			["render.sprites[1].anchor"] = v(0.42, 0.123),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_mask_1",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(64.47, 411.51),
			["render.sprites[1].anchor"] = v(0.5, 0.2),
			["render.sprites[1].name"] = "stage_kr4_018_Stage_17_mask_0",
			["render.sprites[1].z"] = Z_OBJECTS,
			template = "decal_static"
		},
		{
			pos = v(135, 335),
			template = "decal_kr4_018_kermit"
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
		{9, nil, 2, 7},
		{1, nil, 5, 8},
		{4, 5, 11},
		{6, 8, 3},
		{2, nil, nil, 3},
		{13, 8, 4, 10},
		{9, 2, 8, 6},
		{7, 2, 3, 6},
		{nil, nil, 1, 12},
		{13, 6, 4},
		{3, 5},
		{nil, 9, 1, 14},
		{nil, 14, 10},
		{nil, 12, 7, 13}
	},
	unlock_towers = {"tower_deep_devils"},
	required_sounds = {"sounds_stage_kr4_018"},
	required_templates = {"kr1.generations.kr4.templates.sapos_templates", "kr1.generations.kr4.templates.level_018_templates"},
	required_textures = {"go_stage_kr4_018", "go_stage_kr4_018_decor", "kr4_sapos", "kr4_sapos_spawner"}
}
