local function faerie_dragon_preset(this)
	this.powers.more_dragons.level = 0
	this.powers.more_dragons.changed = nil
end
return {
	required_templates = {"kr1.generations.kr3.templates.level_009_templates", "kr1.template_groups.decal_water"},
	locked_hero = false,
	level_terrain_style = "tower_holder_faerie_grove",
	max_upgrade_level = 6,
	entities_list = {
		{
			template = "aura_waterfall_entrance",
			pos = v(0, 0),
			waterfall_nodes = {{
				flags = 4294967295,
				to = 18,
				from = 1,
				path_id = 1
			}, {
				flags = 4294967295,
				to = 19,
				from = 1,
				path_id = 2
			}, {
				flags = 4294967295,
				to = 19,
				from = 1,
				path_id = 8
			}}
		},
		{
			template = "background_sounds",
			sounds = {"FaerieGroveAmbienceSound"}
		},
		{
			template = "decal_background",
			["render.sprites[1].z"] = 1000,
			["render.sprites[1].name"] = "Stage09_0001",
			pos = v(512, 384)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].alpha"] = 100,
			template = "decal_crystal_water_waves2",
			["delayed_play.max_delay"] = 3,
			["render.sprites[1].r"] = -0.750492,
			pos = v(290, 421),
			["render.sprites[1].scale"] = v(0.5, 0.5)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].alpha"] = 100,
			template = "decal_crystal_water_waves2",
			["delayed_play.max_delay"] = 3,
			["render.sprites[1].r"] = -0.750492,
			pos = v(315, 464),
			["render.sprites[1].scale"] = v(0.64, 0.64)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].alpha"] = 100,
			template = "decal_crystal_water_waves2",
			["delayed_play.max_delay"] = 3,
			["render.sprites[1].r"] = 0.802851,
			pos = v(717, 499),
			["render.sprites[1].scale"] = v(0.76, 0.76)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].alpha"] = 100,
			template = "decal_crystal_water_waves2",
			["delayed_play.max_delay"] = 3,
			["render.sprites[1].r"] = -0.750492,
			pos = v(318, 541),
			["render.sprites[1].scale"] = v(0.99, 0.99)
		},
		{
			["delayed_play.min_delay"] = 1,
			["render.sprites[1].alpha"] = 100,
			template = "decal_crystal_water_waves2",
			["delayed_play.max_delay"] = 3,
			["render.sprites[1].r"] = 0.715585,
			pos = v(676, 566),
			["render.sprites[1].scale"] = v(0.76, 0.76)
		},
		{
			["editor.exit_id"] = 1,
			template = "decal_defend_point",
			pos = v(433, 75)
		},
		{
			["editor.exit_id"] = 2,
			template = "decal_defend_point",
			pos = v(755, 75)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(362, 54)
		},
		{
			["editor.tag"] = 0,
			template = "decal_defense_flag",
			pos = v(512, 54)
		},
		{
			["editor.tag"] = 2,
			template = "decal_defense_flag",
			pos = v(697, 70)
		},
		{
			["editor.tag"] = 2,
			template = "decal_defense_flag",
			pos = v(831, 73)
		},
		{
			["editor.tag"] = 2,
			template = "decal_s09_crystal_1",
			["editor.game_mode"] = 1,
			pos = v(745, 24)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s09_crystal_1",
			["editor.game_mode"] = 1,
			pos = v(25, 141)
		},
		{
			["editor.tag"] = 2,
			template = "decal_s09_crystal_1",
			["editor.game_mode"] = 1,
			pos = v(651, 145)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s09_crystal_1",
			["editor.game_mode"] = 1,
			pos = v(-156, 162)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s09_crystal_1",
			["editor.game_mode"] = 1,
			pos = v(189, 174)
		},
		{
			["editor.tag"] = 3,
			template = "decal_s09_crystal_1",
			["editor.game_mode"] = 1,
			pos = v(1072, 472)
		},
		{
			["editor.tag"] = 3,
			template = "decal_s09_crystal_1",
			["editor.game_mode"] = 1,
			pos = v(1186, 512)
		},
		{
			["editor.tag"] = 2,
			template = "decal_s09_crystal_2",
			["editor.game_mode"] = 1,
			pos = v(749, -38)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s09_crystal_2",
			["editor.game_mode"] = 1,
			pos = v(-47, 116)
		},
		{
			["editor.tag"] = 2,
			template = "decal_s09_crystal_2",
			["editor.game_mode"] = 1,
			pos = v(738, 132)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s09_crystal_2",
			["editor.game_mode"] = 1,
			pos = v(133, 145)
		},
		{
			["editor.tag"] = 3,
			template = "decal_s09_crystal_2",
			["editor.game_mode"] = 1,
			pos = v(1012, 514)
		},
		{
			["editor.tag"] = 2,
			template = "decal_s09_crystal_3",
			["editor.game_mode"] = 1,
			pos = v(773, 71)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s09_crystal_3",
			["editor.game_mode"] = 1,
			pos = v(-141, 100)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s09_crystal_3",
			["editor.game_mode"] = 1,
			pos = v(48, 177)
		},
		{
			["editor.tag"] = 3,
			template = "decal_s09_crystal_3",
			["editor.game_mode"] = 1,
			pos = v(1117, 516)
		},
		{
			["editor.tag"] = 2,
			template = "decal_s09_crystal_4",
			["editor.game_mode"] = 1,
			pos = v(684, 90)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s09_crystal_4",
			["editor.game_mode"] = 1,
			pos = v(-81, 147)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s09_crystal_4",
			["editor.game_mode"] = 1,
			pos = v(-45, 181)
		},
		{
			["editor.tag"] = 1,
			template = "decal_s09_crystal_4",
			["editor.game_mode"] = 1,
			pos = v(119, 190)
		},
		{
			["editor.tag"] = 3,
			template = "decal_s09_crystal_4",
			["editor.game_mode"] = 1,
			pos = v(1164, 466)
		},
		{
			["editor.tag"] = 3,
			template = "decal_s09_crystal_4",
			["editor.game_mode"] = 1,
			pos = v(975, 468)
		},
		{
			["render.sprites[1].z"] = 1300,
			template = "decal_s09_land_1",
			["editor.game_mode"] = 1,
			["editor.tag"] = 1,
			["render.sprites[1].name"] = "Stage09_0004",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].z"] = 1300,
			template = "decal_s09_land_2",
			["editor.game_mode"] = 1,
			["editor.tag"] = 2,
			["render.sprites[1].name"] = "Stage09_0003",
			pos = v(512, 384)
		},
		{
			["render.sprites[1].z"] = 1300,
			template = "decal_s09_land_3",
			["editor.game_mode"] = 1,
			["editor.tag"] = 3,
			["render.sprites[1].name"] = "Stage09_0002",
			pos = v(512, 384)
		},
		{
			template = "decal_s09_waterfall",
			pos = v(521, 735)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(566, 385),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(371, 411),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(349, 524),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(661, 524),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_water_sparks",
			["render.sprites[1].r"] = 0,
			["render.sprites[1].name"] = "decal_water_sparks_idle",
			pos = v(538, 541),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_1",
			pos = v(-148, 28)
		},
		{
			template = "decal_wisp_1",
			pos = v(244, 96)
		},
		{
			template = "decal_wisp_1",
			pos = v(75, 382)
		},
		{
			template = "decal_wisp_1",
			pos = v(366, 691)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_10",
			["delayed_play.max_delay"] = 6,
			pos = v(510, 594),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			template = "decal_wisp_2",
			pos = v(-161, 325)
		},
		{
			template = "decal_wisp_2",
			pos = v(934, 641)
		},
		{
			template = "decal_wisp_2",
			pos = v(-44, 737)
		},
		{
			template = "decal_wisp_3",
			pos = v(628, 68)
		},
		{
			template = "decal_wisp_3",
			pos = v(946, 122)
		},
		{
			template = "decal_wisp_3",
			pos = v(1165, 389)
		},
		{
			template = "decal_wisp_3",
			pos = v(-146, 402)
		},
		{
			template = "decal_wisp_3",
			pos = v(255, 692)
		},
		{
			template = "decal_wisp_3",
			pos = v(628, 692)
		},
		{
			template = "decal_wisp_4",
			pos = v(949, 357)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_5",
			["delayed_play.max_delay"] = 6,
			pos = v(308, 82),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_6",
			["delayed_play.max_delay"] = 6,
			pos = v(578, 103),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_6",
			["delayed_play.max_delay"] = 6,
			pos = v(-115, 663),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_7",
			["delayed_play.max_delay"] = 6,
			pos = v(865, 84),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_7",
			["delayed_play.max_delay"] = 6,
			pos = v(1117, 676),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_9",
			["delayed_play.max_delay"] = 6,
			pos = v(1137, 93),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["delayed_play.min_delay"] = 3,
			["render.sprites[1].r"] = 0,
			template = "decal_wisp_9",
			["delayed_play.max_delay"] = 6,
			pos = v(71, 325),
			["render.sprites[1].scale"] = v(1, 1)
		},
		{
			["editor.r"] = 3.193953,
			["editor.path_id"] = 6,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(46, 165)
		},
		{
			["editor.r"] = 3.531897e-15,
			["editor.path_id"] = 5,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(983, 209)
		},
		{
			["editor.r"] = 3.531897e-15,
			["editor.path_id"] = 4,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(983, 259)
		},
		{
			["editor.r"] = 0.087266,
			["editor.path_id"] = 3,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(988, 504)
		},
		{
			["editor.r"] = 2.844887,
			["editor.path_id"] = 7,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(42, 511)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 8,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(474, 720)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 2,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(568, 720)
		},
		{
			["editor.r"] = 1.570796,
			["editor.path_id"] = 1,
			template = "editor_wave_flag",
			["editor.len"] = 240,
			pos = v(520, 721)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_barrack_1",
			["editor.game_mode"] = 3,
			pos = v(134, 234),
			["tower.default_rally_pos"] = v(189, 303)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_barrack_1",
			["editor.game_mode"] = 3,
			pos = v(861, 308),
			["tower.default_rally_pos"] = v(851, 252)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_faerie_dragon",
			["editor.game_mode"] = 3,
			pos = v(343, 145),
			["tower.default_rally_pos"] = v(434, 119),
			["preset"] = faerie_dragon_preset
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_faerie_dragon",
			["editor.game_mode"] = 3,
			pos = v(716, 199),
			["tower.default_rally_pos"] = v(630, 253),
			["preset"] = faerie_dragon_preset
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_faerie_dragon",
			["editor.game_mode"] = 1,
			pos = v(327, 284),
			["tower.default_rally_pos"] = v(321, 232),
			["preset"] = faerie_dragon_preset
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_faerie_dragon",
			["editor.game_mode"] = 2,
			pos = v(327, 284),
			["tower.default_rally_pos"] = v(321, 232),
			["preset"] = faerie_dragon_preset
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_faerie_dragon",
			["editor.game_mode"] = 1,
			pos = v(706, 376),
			["tower.default_rally_pos"] = v(765, 327),
			["preset"] = faerie_dragon_preset
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_faerie_dragon",
			["editor.game_mode"] = 2,
			pos = v(706, 376),
			["tower.default_rally_pos"] = v(765, 327),
			["preset"] = faerie_dragon_preset
		},
		{
			["tower.holder_id"] = "13",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(534, 144),
			["tower.default_rally_pos"] = v(505, 223)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 1,
			pos = v(343, 145),
			["tower.default_rally_pos"] = v(434, 119)
		},
		{
			["tower.holder_id"] = "15",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 2,
			pos = v(343, 145),
			["tower.default_rally_pos"] = v(434, 119)
		},
		{
			["tower.holder_id"] = "11",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(806, 175),
			["tower.default_rally_pos"] = v(808, 262)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 1,
			pos = v(716, 199),
			["tower.default_rally_pos"] = v(630, 253)
		},
		{
			["tower.holder_id"] = "14",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 2,
			pos = v(716, 199),
			["tower.default_rally_pos"] = v(630, 253)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 1,
			pos = v(134, 234),
			["tower.default_rally_pos"] = v(189, 303)
		},
		{
			["tower.holder_id"] = "8",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 2,
			pos = v(134, 234),
			["tower.default_rally_pos"] = v(189, 303)
		},
		{
			["tower.holder_id"] = "4",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(439, 261),
			["tower.default_rally_pos"] = v(436, 209)
		},
		{
			["tower.holder_id"] = "1",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 3,
			pos = v(327, 284),
			["tower.default_rally_pos"] = v(321, 232)
		},
		{
			["tower.holder_id"] = "3",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(551, 284),
			["tower.default_rally_pos"] = v(567, 232)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 1,
			pos = v(861, 308),
			["tower.default_rally_pos"] = v(851, 252)
		},
		{
			["tower.holder_id"] = "12",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 2,
			pos = v(861, 308),
			["tower.default_rally_pos"] = v(851, 252)
		},
		{
			["tower.holder_id"] = "6",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(653, 329),
			["tower.default_rally_pos"] = v(671, 277)
		},
		{
			["tower.holder_id"] = "2",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(263, 336),
			["tower.default_rally_pos"] = v(227, 267)
		},
		{
			["tower.holder_id"] = "5",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 3,
			pos = v(706, 376),
			["tower.default_rally_pos"] = v(765, 327)
		},
		{
			["tower.holder_id"] = "10",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(796, 441),
			["tower.default_rally_pos"] = v(815, 385)
		},
		{
			["tower.holder_id"] = "7",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(221, 452),
			["tower.default_rally_pos"] = v(165, 401)
		},
		{
			["tower.holder_id"] = "9",
			template = "tower_holder_faerie_grove",
			["editor.game_mode"] = 0,
			pos = v(784, 516),
			["tower.default_rally_pos"] = v(871, 553)
		}
	},
	invalid_path_ranges = {{
		flags = 4294967295,
		to = 18,
		from = 1,
		path_id = 1
	}, {
		flags = 4294967295,
		to = 19,
		from = 1,
		path_id = 2
	}, {
		flags = 4294967295,
		to = 19,
		from = 1,
		path_id = 8
	}},
	level_mode_overrides = {{
		max_upgrade_level = 6,
		locked_towers = {}
	}, {
		max_upgrade_level = 5,
		locked_towers = {}
	}, {
		max_upgrade_level = 5,
		locked_towers = {"tower_build_barrack", "tower_build_mage"}
	}},
	unlock_towers = {"tower_high_elven", "tower_faerie_dragon"},
	nav_mesh = {
		{4, 2, 8, 15},
		{1, 7, 8, 1},
		{6, nil, 4, 13},
		{3, nil, 1, 15},
		{10, 10, 6, 6},
		{12, 5, 3, 14},
		{9, nil, 8, 2},
		{1, 7},
		{nil, nil, 7, 10},
		{nil, 9, 5, 12},
		{nil, 12, 14},
		{nil, 10, 6, 11},
		{14, 3, 15},
		{11, 6, 13},
		{13, 1, 8}
	},
	required_sounds = {"music_stage57", "ElvesLevelNineSounds", "ElvesCreepHoplite", "ElvesScourger", "ElvesCreepAvenger", "FaerieGroveAmbienceSounds"},
	required_textures = {"go_enemies_faerie_grove", "go_stage57", "go_stage57_bg", "go_stages_faerie_grove"}
}
