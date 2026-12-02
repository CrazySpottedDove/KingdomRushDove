local common = require("kr1.generations.common")

local function asset_id(local_idx)
	return 26 + local_idx
end

return common.standard({
	name = "kr2",
	resource_root = "kr1/generations/kr2",
	label_key = "MAP_UI_GEN_2",
	hotkey = "2",
	background = "map_background_kr2",
	music = "MusicMap2",
	points = require("kr1.generations.kr2.data.map_points"),
	map_animations = require("kr1.generations.kr2.data.map_animations"),
	map_decos = require("kr1.generations.kr2.data.map_decos"),
	level_data = require("kr1.generations.kr2.data.level_data"),
	encyclopedia_entries = require("kr1.generations.kr2.encyclopedia_entries"),
	notifications = require("kr1.generations.kr2.notifications"),
	ranges = {{1, 15}, {16, 18}, {19, 21}, {22}},
	thumb_key = function(local_idx)
		return string.format("stage_thumbs_%04d", asset_id(local_idx))
	end,
	battle_music = function(local_idx)
		return string.format("MusicBattle_%02d", asset_id(local_idx))
	end,
	prep_music = function(local_idx)
		return string.format("MusicBattlePrep_%02d", asset_id(local_idx))
	end,
	required_textures = {"kr2_screen_map_animations"}
})
