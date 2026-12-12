local common = require("kr1.generations.common")
local V = require("lib.klua.vector")
local v = V.v

local function asset_id(local_idx)
	return 200 + local_idx
end

return common.standard({
	name = "kr6",
	resource_root = "kr1/generations/kr6",
	label_key = "MAP_UI_GEN_6",
	hotkey = "6",
	background = "map_background_kr6",
	music = "MusicMap6",
	points = require("kr1.generations.kr6.data.map_points"),
	map_animations = require("kr1.generations.kr6.data.map_animations"),
	map_decos = require("kr1.generations.kr6.data.map_decos"),
	level_data = require("kr1.generations.kr6.data.level_data"),
	encyclopedia_entries = require("kr1.generations.kr6.encyclopedia_entries"),
	notifications = require("kr1.generations.kr6.notifications"),
	ranges = {{1, 18}, {19, 21}, {22, 23}},
	thumb_key = function(local_idx)
		return string.format("stage_thumbs_%04d", asset_id(local_idx))
	end,
	battle_music = function(local_idx)
		return string.format("MusicBattle_%02d", asset_id(local_idx))
	end,
	prep_music = function(local_idx)
		return string.format("MusicBattlePrep_%02d", asset_id(local_idx))
	end,
	map_animation_transform = {
		scale = v(3496 / 2486, 1955 / 1390)
	},
	map_progress = require("kr1.generations.kr6.data.map_progress"),
	required_textures = {"kr6_screen_map_decos"},
	required_exoskeletons = {
		"bandits_crowsDef",
		"bandits_crows_1Def",
		"bandits_fireDef",
		"bandits_maskDef",
		"bandits_tentDef",
		"bandits_treeDef",
		"bandits_woodsmanDef",
		"clash_st17Def",
		"crane_mapDef",
		"dead_trees_st16Def",
		"desert_boat_aDef",
		"desert_boat_bDef",
		"elf_maskDef",
		"elfos_forest_mapDef",
		"firetown_mapDef",
		"fishing_mapDef",
		"horse1_mapDef",
		"horse_st17Def",
		"mage_mapDef",
		"map_stage18Def",
		"map_twiligts_faroDef",
		"map_twiligts_st1Def",
		"map_twiligts_st2Def",
		"map_twiligts_st3Def",
		"mountain_boom_st1Def",
		"mountain_boom_st3Def",
		"mountain_boom_st4Def",
		"mountain_ski_monkDef",
		"mountains_hidden_monkDef",
		"mountains_jtDef",
		"mountains_jumping_monkDef",
		"mountains_monk_sunbathingDef",
		"mountains_snow_monkDef",
		"mountains_spiderDef",
		"mountains_spidereyesDef",
		"mountains_sunraytowerDef",
		"mountains_torchs_trollsDef",
		"nivus_mapDef",
		"s4_wall_map_kr6Def",
		"s5_tree_map_kr6Def",
		"s8_wall_map_kr6Def",
		"sheep_mapDef",
		"swamp_st15Def",
		"templars_mapDef",
		"tree_tops_mapDef",
		"water_river_map1Def",
		"water_river_map2Def",
		"water_rocksripples_mapDef",
		"water_sea_mapDef",
		"water_seawaves_mapDef",
		"workers_mapDef"
	},
	flag_anchor = {
		mode = "insertion",
		px = 43.95,
		py = 106.55,
		src_w = 96,
		src_h = 132
	}
})
