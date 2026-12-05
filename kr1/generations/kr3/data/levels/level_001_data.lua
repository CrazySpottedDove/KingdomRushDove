return {
	required_templates = {"kr1.generations.kr3.templates.level_001_templates", "kr1.template_groups.decal_water", "kr1.template_groups.birds"},
	level_terrain_style = "tower_holder_elven_woods",
	locked_hero = false,
	show_comic_idx = 1,
	max_upgrade_level = 6,
	custom_spawn_pos = v(170, 371),
	entities_list = {
		{
			template = "background_sounds",
			sounds = {"ElvenWoodsAmbienceSound"}
		},
		{
			template = "birds_controller",
			destinations = {v(1038, 436), v(1044, 413), v(649, 832), v(615, 827), v(641, 832), v(608, 827)},
			origins = {v(521, -54), v(528, -77), v(1043, 482), v(1044, 459), v(-160, 382), v(-160, 359)}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage01_0001",
			pos = v(512, 384)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(41, 369)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_jumping_fish",
			["delayed_play.max_delay"] = 10,
			pos = v(514, 617),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_jumping_fish",
			["delayed_play.max_delay"] = 10,
			pos = v(354, 717),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_jumping_fish",
			["delayed_play.max_delay"] = 10,
			pos = v(569, 731),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_jumping_fish",
			["delayed_play.max_delay"] = 10,
			pos = v(230, 741),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 5,
			["render.sprites[1].r"] = 0,
			template = "decal_stage01_gandalf",
			["delayed_play.max_delay"] = 15,
			pos = v(269, 522),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(522, 590),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(596, 637),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(494, 659),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(260, 666),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(371, 702),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(569, 712),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(261, 741),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(342, 775),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(178, 780),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(593, 787),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(715, 807),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = 2.96706,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			pos = v(407, 521),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = 3.316126,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			pos = v(513, 521),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 0,
			["render.sprites[1].r"] = 0.10472,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 1,
			pos = v(420, 540),
			["render.sprites[1].scale"] = v(0.54, 0.54)
		},
		{
			["delayed_play.min_delay"] = 0,
			["render.sprites[1].r"] = -0.349066,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 1,
			pos = v(379, 545),
			["render.sprites[1].scale"] = v(0.54, 0.54)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = 2.408554,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			pos = v(262, 583),
			["render.sprites[1].scale"] = v(0.54, 0.54)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = -0.785398,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			pos = v(298, 589),
			["render.sprites[1].scale"] = v(0.54, 0.54)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = -2.146755,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			pos = v(625, 589),
			["render.sprites[1].scale"] = v(0.54, 0.54)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = -0.628319,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			pos = v(675, 687),
			["render.sprites[1].scale"] = v(0.4, 0.4)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].r"] = -2.199115,
			template = "decal_water_wave_delayed_2",
			["delayed_play.max_delay"] = 3,
			pos = v(750, 783),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = -3.046174e-15,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(985, 165)
		},
		{
			["editor.r"] = -2.289835e-16,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(987, 615)
		},
		{
			["tower.holder_id"] = "31",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(619, 190),
			["tower.default_rally_pos"] = v(657, 270)
		},
		{
			["tower.holder_id"] = "45",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(849, 208),
			["tower.default_rally_pos"] = v(806, 160)
		},
		{
			["tower.holder_id"] = "35",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(281, 260),
			["tower.default_rally_pos"] = v(347, 325)
		},
		{
			["tower.holder_id"] = "41",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(781, 276),
			["tower.default_rally_pos"] = v(712, 240)
		},
		{
			["tower.holder_id"] = 29,
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(181, 329),
			["tower.default_rally_pos"] = v(154, 406)
		},
		{
			["tower.holder_id"] = "39",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(597, 334),
			["tower.default_rally_pos"] = v(548, 274)
		},
		{
			["tower.holder_id"] = "37",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(443, 337),
			["tower.default_rally_pos"] = v(426, 260)
		},
		{
			["tower.holder_id"] = "33",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(325, 431),
			["tower.default_rally_pos"] = v(271, 377)
		},
		{
			["tower.holder_id"] = "43",
			template = "tower_holder_elven_woods",
			["editor.game_mode"] = 0,
			pos = v(857, 536),
			["tower.default_rally_pos"] = v(858, 618)
		}
	},
	invalid_path_ranges = {},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_powers = {true, true, true},
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}, {
		max_upgrade_level = 2,
		locked_powers = {
			[3] = true
		},
		locked_towers = {"tower_archer_2", "tower_barrack_2", "tower_engineer_2", "tower_mage_2"}
	}, {
		max_upgrade_level = 2,
		locked_powers = {
			[3] = true
		},
		locked_towers = {"tower_build_archer", "tower_barrack_2", "tower_build_mage", "tower_engineer_2"}
	}},
	nav_mesh = {
		[29] = {37, 33, nil, 35},
		[31] = {45, 39, 37},
		[33] = {37, nil, 29, 35},
		[35] = {37, 33, 29},
		[37] = {39, 33, 29, 35},
		[39] = {41, 43, 37, 31},
		[41] = {45, 43, 39, 45},
		[43] = {nil, nil, 39, 41},
		[45] = {nil, 41, 31}
	},
	required_sounds = {"music_stage49", "ElvenWoodsAmbienceSounds"},
	required_textures = {"go_enemies_elven_woods", "go_stage49", "go_stage49_bg", "go_stages_elven_woods", "gui_tutorial"}
}
