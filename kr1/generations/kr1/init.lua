local common = require("kr1.generations.common")

local function asset_id(local_idx)
	return local_idx == 27 and 1000 or local_idx
end

return common.standard({
	name = "kr1",
	resource_root = "kr1/generations/kr1",
	label_key = "MAP_UI_GEN_1",
	hotkey = "1",
	background = "map_background_kr1",
	music = "MusicMap1",
	points = require("kr1.generations.kr1.data.map_points"),
	map_animations = require("kr1.generations.kr1.data.map_animations"),
	map_decos = require("kr1.generations.kr1.data.map_decos"),
	level_data = require("kr1.generations.kr1.data.level_data"),
	encyclopedia_entries = require("kr1.generations.kr1.encyclopedia_entries"),
	notifications = require("kr1.generations.kr1.notifications"),
	ranges = {{1, 12}, {13}, {14}, {15}, {16, 17}, {18, 19}, {20, 21}, {22}, {23, 26}, {27}},
	thumb_key = function(local_idx)
		return string.format("stage_thumbs_%04d", asset_id(local_idx))
	end,
	battle_music = function(local_idx)
		return string.format("MusicBattle_%02d", asset_id(local_idx))
	end,
	prep_music = function(local_idx)
		return string.format("MusicBattlePrep_%02d", asset_id(local_idx))
	end,
	required_textures = {"screen_map_animations"}
})
