return {
	level_terrain_style = TERRAIN_STYLE_KR4_WASTELAND,
	required_templates = {"kr1.generations.kr4.templates.level_001_templates"},
	locked_hero = false,
	max_upgrade_level = 6,
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(-250, 284)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_150",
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
			["render.sprites[1].name"] = "stage_150_door",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(279, 183),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0.173,
			["render.sprites[1].name"] = "stage_150_signal",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal_stage_150_light",
			pos = v(421, 746),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(618, 662),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(430, 618),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(612, 741),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(438, 703),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(613, 566),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(402, 603),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(596, 703),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(408, 556),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(624, 619),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(412, 666),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(944, 753),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(937, 737),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(933, 731),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(933, 725),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(921, 719),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(987, 746),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(993, 739),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(978, 716),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(1019.0, 703),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(985, 627),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(989, 619),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(993, 329),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(1001, 324),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(1009, 322),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(1015, 315),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(924, 277),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(916, 204),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(925, 214),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(955, 195),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(968, 191),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(983, 216),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(991, 212),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(1007.0, 165),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(1010.0, 152),
			["render.sprites[1].z"] = Z_OBJECTS
		},
		{
			template = "decal_stage_150_light",
			pos = v(1009.0, 144),
			["render.sprites[1].z"] = Z_OBJECTS
		}
	},
	level_mode_overrides = {
		[3] = {
			locked_hero = false,
			locked_towers = {},
			max_upgrade_level = 6
		}
	},
	invalid_path_ranges = {},
	nav_mesh = {{4, 6, nil, nil}, {6, nil, nil, 1}, {5, 7, 4, nil}, {3, 7, 1, nil}, {nil, nil, 3, nil}, {7, nil, 2, 1}, {5, nil, 6, 4}},
	required_sounds = {"sounds_stage150"},
	required_textures = {"go_stage150", "kr4_humans"}
}
