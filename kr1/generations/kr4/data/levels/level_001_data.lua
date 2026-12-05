return {
	level_terrain_style = TERRAIN_STYLE_KR4_WASTELAND,
	required_templates = {"kr1.generations.kr4.templates.level_001_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_001",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(396, 199),
			["tower.default_rally_pos"] = v(386, 290),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(337, 355),
			["tower.default_rally_pos"] = v(320, 448),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(590, 199),
			["tower.default_rally_pos"] = v(585, 296),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(494, 199),
			["tower.default_rally_pos"] = v(486, 290),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(691, 199),
			["tower.default_rally_pos"] = v(606, 302),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(430, 355),
			["tower.default_rally_pos"] = v(429, 448),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(527, 355),
			["tower.default_rally_pos"] = v(541, 448),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			["editor.r"] = -0.01694752980640491,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(316, 608)
		},
		{
			template = "decal_defense_flag",
			pos = v(58, 327),
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(58, 229),
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.exit_id"] = 1,
			pos = v(58, 284)
		},
		{
			template = "decal",
			pos = v(352, 554),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.294,
			["render.sprites[1].name"] = "stage_kr4_001_door",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(279, 183),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.173,
			["render.sprites[1].name"] = "stage_kr4_001_signal",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(420.5, 750.4),
			["render.sprites[1].name"] = "stage_kr4_001_light_0003"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(437.6, 704.5),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(412.0, 666.5),
			["render.sprites[1].name"] = "stage_kr4_001_light_0002"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(430.2, 619.6),
			["render.sprites[1].name"] = "stage_kr4_001_light_0004"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(402.0, 602.9),
			["render.sprites[1].name"] = "stage_kr4_001_light_0003"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(407.9, 556.1),
			["render.sprites[1].name"] = "stage_kr4_001_light_0003"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(612.1, 745.7),
			["render.sprites[1].name"] = "stage_kr4_001_light_0002"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(596.9, 706.3),
			["render.sprites[1].name"] = "stage_kr4_001_light_0004"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(619.1, 666.0),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(626.2, 621.5),
			["render.sprites[1].name"] = "stage_kr4_001_light_0003"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(613.4, 570.0),
			["render.sprites[1].name"] = "stage_kr4_001_light_0002"
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(950.7, 759.0),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.54, 0.54)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(943.3, 742.6),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.58, 0.58)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(940.0, 732.8),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(927.7, 724.2),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.60, 0.60)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(993.6, 751.8),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.52, 0.52)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(999.8, 744.6),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.58, 0.58)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(984.9, 721.2),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.53, 0.53)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(1026.3, 707.6),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.58, 0.58)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(991.8, 630.8),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.54, 0.54)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(995.9, 623.2),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.58, 0.58)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(999.6, 330.0),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.51, 0.51)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(1008.9, 324.4),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.54, 0.54)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(1021.3, 316.8),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.60, 0.60)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(930.2, 277.4),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.59, 0.59)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(931.0, 213.9),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.55, 0.55)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(922.0, 203.4),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.57, 0.57)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(989.6, 215.7),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.52, 0.52)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(997.7, 211.6),
			["render.sprites[1].name"] = "stage_kr4_001_light_0001",
			["render.sprites[1].scale"] = v(0.56, 0.56)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(961.6, 194.5),
			["render.sprites[1].name"] = "stage_kr4_001_light_0003",
			["render.sprites[1].scale"] = v(0.63, 0.63)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(974.9, 190.2),
			["render.sprites[1].name"] = "stage_kr4_001_light_0003",
			["render.sprites[1].scale"] = v(0.59, 0.59)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(1014.2, 164.3),
			["render.sprites[1].name"] = "stage_kr4_001_light_0003",
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			template = "decal_stage_kr4_001_light",
			pos = v(1016.3, 146.4),
			["render.sprites[1].name"] = "stage_kr4_001_light_0003",
			["render.sprites[1].scale"] = v(0.66, 0.66)
		}
	},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {true, true},
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}, {
		max_upgrade_level = 6,
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}, {
		max_upgrade_level = 6,
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}},
	invalid_path_ranges = {},
	nav_mesh = {{4, 6, nil, nil}, {6, nil, nil, 1}, {5, 7, 4, nil}, {3, 7, 1, nil}, {nil, nil, 3, nil}, {7, nil, 2, 1}, {5, nil, 6, 4}},
	required_sounds = {"sounds_stage_kr4_001"},
	required_textures = {"go_stage_kr4_001", "kr4_humans"}
}
