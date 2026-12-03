local common = require("kr1.generations.common")

return common.standard({
	name = "kr4",
	resource_root = "kr1/generations/kr4",
	label_key = "MAP_UI_GEN_4",
	hotkey = "4",
	background = "map_background_kr4",
	music = "MusicMap4",
	points = require("kr1.generations.kr4.data.map_points"),
	level_data = require("kr1.generations.kr4.data.level_data"),
	encyclopedia_entries = require("kr1.generations.kr4.encyclopedia_entries"),
	notifications = require("kr1.generations.kr4.notifications"),
	ranges = {{1}},
	battle_music = function()
		return "MusicBattle_kr4_001"
	end,
	prep_music = function()
		return "MusicBattlePrep_kr4_001"
	end,
	required_textures = {"MapBackground_kr4", "kr4_level_thumbs"},
	required_sounds = {"music_screen_map_kr4"}
})
