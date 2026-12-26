local common = require("kr1.generations.common")
local V = require("lib.klua.vector")
local v = V.v
local battle_music = {"MusicBattle_kr4_001", "MusicBattle_kr4_002", "MusicBattle_kr4_003", "MusicBattle_kr4_004", "MusicBattle_kr4_005"}
local prep_music = {"MusicBattlePrep_kr4_001", "MusicBattlePrep_kr4_002", "MusicBattlePrep_kr4_003", "MusicBattlePrep_kr4_004", "MusicBattlePrep_kr4_005"}

return common.standard({
	name = "kr4",
	resource_root = "kr1/generations/kr4",
	label_key = "MAP_UI_GEN_4",
	hotkey = "4",
	background = "map_background_kr4",
	music = "MusicMap4",
	points = require("kr1.generations.kr4.data.map_points"),
	map_animations = require("kr1.generations.kr4.data.map_animations"),
	map_animation_transform = {
		flip_y = 1630,
		offset = v(1, 50.5)
	},
	level_data = require("kr1.generations.kr4.data.level_data"),
	encyclopedia_entries = require("kr1.generations.kr4.encyclopedia_entries"),
	notifications = require("kr1.generations.kr4.notifications"),
	ranges = {{1, 5}},
	thumb_key = function(local_idx)
		return string.format("stage_thumbs_kr4_%04d", local_idx)
	end,
	battle_music = function(local_idx)
		return battle_music[local_idx]
	end,
	prep_music = function(local_idx)
		return prep_music[local_idx]
	end,
	required_textures = {"MapBackground_kr4", "kr4_level_thumbs", "kr4_map_decos", "kr4_map_decos_2", "kr4_map_decos_pc"},
	required_sounds = {"music_screen_map_kr4"}
})
