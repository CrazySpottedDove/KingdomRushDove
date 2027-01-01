return {
	required_sounds = {"sounds_stage_kr4_027"},
	required_templates = {"kr1.generations.kr4.templates.halloween_templates", "kr1.generations.kr4.templates.level_027_templates"},
	required_textures = {"go_stage_kr4_027", "go_stage_kr4_027_decor", "kr4_halloween", "kr4_halloween_decor"},
	level_terrain_style = TERRAIN_STYLE_KR4_WASTELAND,
	locked_hero = false,
	max_upgrade_level = 6,
	unlock_towers = {"tower_swamp_monster"},
	custom_start_pos = {
		zoom = 1.3,
		pos = v(512, 384)
	},
	custom_spawn_pos = {{
		pos = v(950, 438)
	}, {
		pos = v(950, 212)
	}},
	entities_list = {
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "stage_kr4_027",
			pos = v(512, 384)
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(860, 510),
			["tower.default_rally_pos"] = v(764, 486),
			["ui.nav_mesh_id"] = "1",
			["tower.holder_id"] = "1"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(590, 622),
			["tower.default_rally_pos"] = v(556, 555),
			["ui.nav_mesh_id"] = "2",
			["tower.holder_id"] = "2"
		},
		{
			editor_game_mode = GAME_MODE_CAMPAIGN,
			template = "tower_holder_kr4_wasteland",
			pos = v(615, 457),
			["tower.default_rally_pos"] = v(657, 542),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			editor_game_mode = GAME_MODE_HEROIC,
			template = "tower_holder_kr4_wasteland",
			pos = v(615, 457),
			["tower.default_rally_pos"] = v(657, 542),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			editor_game_mode = GAME_MODE_IRON,
			template = "tower_archer_1",
			pos = v(615, 457),
			["tower.default_rally_pos"] = v(657, 542),
			["ui.nav_mesh_id"] = "3",
			["tower.holder_id"] = "3"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(486, 462),
			["tower.default_rally_pos"] = v(467, 555),
			["ui.nav_mesh_id"] = "4",
			["tower.holder_id"] = "4"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(124, 352),
			["tower.default_rally_pos"] = v(119, 438),
			["ui.nav_mesh_id"] = "5",
			["tower.holder_id"] = "5"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(815, 357),
			["tower.default_rally_pos"] = v(848, 449),
			["ui.nav_mesh_id"] = "6",
			["tower.holder_id"] = "6"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(435, 617),
			["tower.default_rally_pos"] = v(337, 594),
			["ui.nav_mesh_id"] = "7",
			["tower.holder_id"] = "7"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(256, 552),
			["tower.default_rally_pos"] = v(311, 507),
			["ui.nav_mesh_id"] = "8",
			["tower.holder_id"] = "8"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(700, 219),
			["tower.default_rally_pos"] = v(753, 167),
			["ui.nav_mesh_id"] = "9",
			["tower.holder_id"] = "9"
		},
		{
			template = "holder_roots_lands_blocked",
			pos = v(609, 197),
			["tower.default_rally_pos"] = v(600, 127),
			["ui.nav_mesh_id"] = "10",
			["tower.holder_id"] = "10"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(167, 195),
			["tower.default_rally_pos"] = v(166, 298),
			["ui.nav_mesh_id"] = "11",
			["tower.holder_id"] = "11"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(818, 270),
			["tower.default_rally_pos"] = v(850, 212),
			["ui.nav_mesh_id"] = "12",
			["tower.holder_id"] = "12"
		},
		{
			template = "tower_holder_kr4_wasteland",
			pos = v(280, 187),
			["tower.default_rally_pos"] = v(284, 292),
			["ui.nav_mesh_id"] = "13",
			["tower.holder_id"] = "13"
		},
		{
			["editor.r"] = 1.5791294672350324,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(284, 715)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-116, 462)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-116, 419)
		},
		{
			["editor.r"] = 3.141592653589793,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 200,
			pos = v(-116, 283)
		},
		{
			template = "decal_delayed_play",
			pos = v(-155, 735),
			["render.sprites[1].anchor.x"] = 0.47,
			["render.sprites[1].anchor.y"] = 0.242,
			["render.sprites[1].scale"] = v(1.16, 1.942),
			["render.sprites[1].name"] = "swamp_bubble_run",
			["render.sprites[1].z"] = Z_DECALS,
			["delayed_play.play_animation"] = "swamp_bubble_run",
			["delayed_play.idle_animation"] = false,
			["delayed_play.max_delay"] = 10,
			["delayed_play.min_delay"] = 0
		},
		{
			template = "decal_delayed_play",
			pos = v(1124, 750),
			["render.sprites[1].anchor.x"] = 0.47,
			["render.sprites[1].anchor.y"] = 0.242,
			["render.sprites[1].scale"] = v(1.16, 1.942),
			["render.sprites[1].name"] = "swamp_bubble_run",
			["render.sprites[1].z"] = Z_DECALS,
			["delayed_play.play_animation"] = "swamp_bubble_run",
			["delayed_play.idle_animation"] = false,
			["delayed_play.max_delay"] = 10,
			["delayed_play.min_delay"] = 0
		},
		{
			template = "decal_delayed_play",
			pos = v(1070, 716),
			["render.sprites[1].anchor.x"] = 0.47,
			["render.sprites[1].anchor.y"] = 0.242,
			["render.sprites[1].scale"] = v(1.16, 1.942),
			["render.sprites[1].name"] = "swamp_bubble_run",
			["render.sprites[1].z"] = Z_DECALS,
			["delayed_play.play_animation"] = "swamp_bubble_run",
			["delayed_play.idle_animation"] = false,
			["delayed_play.max_delay"] = 10,
			["delayed_play.min_delay"] = 0
		},
		{
			template = "decal_delayed_play",
			pos = v(1100, 741),
			["render.sprites[1].anchor.x"] = 0.47,
			["render.sprites[1].anchor.y"] = 0.242,
			["render.sprites[1].scale"] = v(1.16, 1.942),
			["render.sprites[1].name"] = "swamp_bubble_run",
			["render.sprites[1].z"] = Z_DECALS,
			["delayed_play.play_animation"] = "swamp_bubble_run",
			["delayed_play.idle_animation"] = false,
			["delayed_play.max_delay"] = 10,
			["delayed_play.min_delay"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 497),
			["render.sprites[1].z"] = Z_DECALS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 366),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 273),
			["render.sprites[1].z"] = Z_OBJECTS,
			["editor.flip"] = 0,
			["editor.tag"] = 0
		},
		{
			template = "decal_defense_flag",
			pos = v(960, 151),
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
			pos = v(950, 438)
		},
		{
			template = "decal_defend_point",
			["editor.flip"] = 0,
			["editor.exit_id"] = 1,
			["editor.alpha"] = 10,
			["editor.orientation"] = 1,
			pos = v(950, 212)
		},
		{
			template = "veznan_crystal",
			pos = v(350, 177)
		},
		{
			template = "veznan_crystal",
			pos = v(838, 118)
		},
		{
			template = "veznan_crystal",
			pos = v(686, 595)
		},
		{
			template = "veznan_crystal",
			pos = v(764, 404)
		},
		{
			template = "decal",
			pos = v(323.13, 319.78),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].name"] = "Stage_26_mask_1_1",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(399.74, 301.07),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].name"] = "Stage_26_mask_1",
			["render.sprites[1].animated"] = false
		},
		{
			template = "decal",
			pos = v(521.36, 231.79),
			["render.sprites[1].anchor.x"] = 0.5,
			["render.sprites[1].anchor.y"] = 0,
			["render.sprites[1].name"] = "Stage_26_mask_2",
			["render.sprites[1].animated"] = false
		}
	},
	nav_mesh = {
		{nil, nil, 3, 6},
		{1, nil, 7, 3},
		{6, 2, 4, 9},
		{3, 7, 8, 10},
		{4, 8, nil, 11},
		{nil, 1, 3, 12},
		{2, nil, 8, 4},
		{7, nil, nil, 5},
		{12, 6, 10, nil},
		{9, 3, 13, nil},
		{13, 5, nil, nil},
		{nil, 6, 9, nil},
		{10, 5, 11, nil}
	},
	invalid_path_ranges = {{
		from = 97,
		to = 114,
		path_id = 3
	}},
	level_mode_overrides = {nil, nil, {
		locked_towers = {}
	}}
}
