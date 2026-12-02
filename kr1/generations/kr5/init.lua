local common = require("kr1.generations.common")
local V = require("lib.klua.vector")
local v = V.v

local function asset_id(local_idx)
	return 100 + local_idx
end

return common.standard({
	name = "kr5",
	resource_root = "kr1/generations/kr5",
	label_key = "MAP_UI_GEN_5",
	hotkey = "5",
	background = "map_background_kr5",
	music = "MusicMap5",
	points = require("kr1.generations.kr5.data.map_points"),
	map_animations = require("kr1.generations.kr5.data.map_animations"),
	map_decos = require("kr1.generations.kr5.data.map_decos"),
	level_data = require("kr1/generations.kr5.data.level_data"),
	encyclopedia_entries = require("kr1.generations.kr5.encyclopedia_entries"),
	notifications = require("kr1.generations.kr5.notifications"),
	ranges = {{1, 16}, {17, 19}, {20, 22}, {23, 27}, {28, 30}, {31, 35}, {36, 40}},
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
		offset = v(0, 0)
	},
	map_progress = require("kr1.generations.kr5.data.map_progress"),
	required_textures = {"screen_map_decos_kr5"},
	required_exoskeletons = {
		"AcolyteDef",
		"ArboreanBabyDef",
		"ArboreanFatDef",
		"ArboreanHeartDef",
		"ArboreanHoneyDef",
		"ArboreanTreeDef",
		"BirdsDef",
		"BlinkersDef",
		"BonfireDef",
		"ChainPendulumDef",
		"CrystalsDef",
		"CutTreeRipplesDef",
		"DLCDragons_dragon_st4Def",
		"DLCDragons_dragonshadowDef",
		"DLCDragons_fireDef",
		"DLCDragons_portal_st1Def",
		"DLCDragons_rocksDef",
		"DLCDwarfEyesDef",
		"DLCDwarfFireDef",
		"DLCDwarfSmokeDef",
		"DLCDwarfSnowDef",
		"DLCDwarfSparksDef",
		"DLCWukong__rock_ripples_turtleDef",
		"DLCWukong_eye_turtleDef",
		"DLCWukong_gold_respladorDef",
		"DLCWukong_gold_sparksDef",
		"DLCWukong_legs_turtleDef",
		"DLCWukong_rayDef",
		"DLCWukong_smokeDef",
		"DLCWukong_sparksDef",
		"DLCWukong_steamDef",
		"DLCWukong_waterDef",
		"DLCWukong_wavesDef",
		"FirefliesDef",
		"FishDef",
		"FloatingHouseDef",
		"HeartRipplesDef",
		"MantaDef",
		"MermaidsDef",
		"NoxiousHorrorDef",
		"PurpleBubblesDef",
		"RayosDef",
		"RedParticlesDef",
		"RedVaporDef",
		"RockRipplesDef",
		"SeaDef",
		"SheepsDef",
		"SmokeBonfireDef",
		"SwordDef",
		"TentacleRocksDef",
		"TowerFlashDef",
		"VaporCraterDef",
		"VeznanTowerDef",
		"WaterSparksDef",
		"WavesRiverDef",
		"clouds_mapDef",
		"overseer_mapDef",
		"rayos_t3inactiveDef"
	}
})
