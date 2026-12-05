return {
	level_terrain_style = TERRAIN_STYLE_KR4_CAVE,
	required_templates = {"kr1.generations.kr4.templates.level_002_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(57, 343)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_002",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(518, 156),
			["tower.default_rally_pos"] = v(504, 235),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(350, 189),
			["tower.default_rally_pos"] = v(423, 240),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(728, 208),
			["tower.default_rally_pos"] = v(654, 268),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(560, 286),
			["tower.default_rally_pos"] = v(589, 235),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(161, 253),
			["tower.default_rally_pos"] = v(184, 337),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(136, 395),
			["tower.default_rally_pos"] = v(105, 337),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(290, 305),
			["tower.default_rally_pos"] = v(254, 377),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "tower_holder_kr4_cave",
			pos = v(478, 288),
			["tower.default_rally_pos"] = v(383, 299),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			["editor.r"] = 0.9660976866767411,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(868, 491)
		},
		{
			template = "decal_defense_flag",
			pos = v(57, 285),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(57, 393),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(57, 343)
		},
		{
			template = "decal",
			pos = v(859, 487),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.232,
			["render.sprites[1].name"] = "Stage1_PortalShadow",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(605, 390),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.196,
			["render.sprites[1].name"] = "Stage1_firepit",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(802, 301),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.196,
			["render.sprites[1].name"] = "Stage1_firepit",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(871, 261),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.2,
			["render.sprites[1].name"] = "Stage1_statue",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(928.5, 441),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.375,
			["render.sprites[1].z"] = Z_OBJECTS,
			["render.sprites[1].name"] = "Stage1_portalMask",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(295, 639),
			["render.sprites[1].name"] = "stage_1_sky",
			["render.sprites[1].animated"] = false,
			["render.sprites[1].z"] = 998
		},
		{
			template = "decal_stage_kr4_002_bilbo",
			pos = v(601, 562)
		},
		{
			template = "decal_stage_kr4_002_gate",
			pos = v(762, 390)
		},
		{
			template = "decal_stage_kr4_002_cloud",
			pos = v(0, 639)
		}
	},
	level_mode_overrides = {{
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}, {
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}, {
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}},
	invalid_path_ranges = {},
	nav_mesh = {{3, 4, 2, nil}, {8, 7, 5, nil}, {nil, nil, 4, nil}, {3, nil, 8, 1}, {7, 6, nil, nil}, {7, nil, nil, 5}, {8, nil, 5, 2}, {4, nil, 2, 1}},
	required_sounds = {"sounds_stage_kr4_002", "enemies_terrain_6"},
	required_textures = {"go_stage_kr4_002", "kr4_dwarven_empire"}
}
