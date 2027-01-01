return {
	enemy_winter_queen = {
		icon = "kr4_alert_creep_notxt_0103",
		layout = N_ENEMY
	},
	enemy_winter_lord = {
		icon = "kr4_alert_creep_notxt_0055",
		layout = N_ENEMY
	},
	enemy_ice_reaper = {
		icon = "kr4_alert_creep_notxt_0053",
		layout = N_ENEMY
	},
	enemy_frozen_soul = {
		icon = "kr4_alert_creep_notxt_0104",
		layout = N_ENEMY
	},
	enemy_frozen_heart = {
		icon = "kr4_alert_creep_notxt_0051",
		layout = N_ENEMY
	},
	enemy_snow_golem = {
		icon = "kr4_alert_creep_notxt_0105",
		layout = N_ENEMY
	},
	enemy_chaser = {
		icon = "kr4_alert_creep_notxt_0045",
		layout = N_ENEMY
	},
	enemy_infuser = {
		icon = "kr4_alert_creep_notxt_0044",
		layout = N_ENEMY
	},
	enemy_amphiptere = {
		icon = "kr4_alert_creep_notxt_0048",
		layout = N_ENEMY
	},
	enemy_warden = {
		icon = "kr4_alert_creep_notxt_0049",
		layout = N_ENEMY
	},
	enemy_bullywags_channeler = {
		icon = "kr4_alert_creep_notxt_0050",
		layout = N_ENEMY
	},
	enemy_bullywags_erudite = {
		icon = "kr4_alert_creep_notxt_0046",
		layout = N_ENEMY
	},
	enemy_bullywags_golem = {
		icon = "kr4_alert_creep_notxt_0047",
		layout = N_ENEMY
	},
	enemy_human_woodcutter = {
		icon = "kr4_alert_creep_notxt_0002",
		layout = N_ENEMY
	},
	enemy_human_worker = {
		icon = "kr4_alert_creep_notxt_0001",
		layout = N_ENEMY
	},
	enemy_bruiser = {
		icon = "kr4_alert_creep_notxt_0003",
		layout = N_ENEMY
	},
	enemy_warhammer_guard = {
		icon = "kr4_alert_creep_notxt_0004",
		layout = N_ENEMY
	},
	enemy_chomp_bot = {
		icon = "kr4_alert_creep_notxt_0005",
		layout = N_ENEMY
	},
	enemy_clockwork_spider = {
		icon = "kr4_alert_creep_notxt_0006",
		layout = N_ENEMY
	},
	enemy_tinbeard_gunman = {
		icon = "kr4_alert_creep_notxt_0007",
		layout = N_ENEMY
	},
	enemy_cyclopter_pilot = {
		icon = "kr4_alert_creep_notxt_0008",
		layout = N_ENEMY
	},
	enemy_smokebeard_engineer = {
		icon = "kr4_alert_creep_notxt_0009",
		layout = N_ENEMY
	},
	enemy_sulfur_alchemist = {
		icon = "kr4_alert_creep_notxt_0010",
		layout = N_ENEMY
	},
	enemy_quarry_worker = {
		icon = "kr4_alert_creep_notxt_0011",
		layout = N_ENEMY
	},
	enemy_stonebeard_geomancer = {
		icon = "kr4_alert_creep_notxt_0012",
		layout = N_ENEMY
	},
	enemy_mechadwarf = {
		icon = "kr4_alert_creep_notxt_0013",
		layout = N_ENEMY
	},
	TOWER_GENERATION4_FOUNDAMENTALS = {
		always = true,
		prefixes = {"TOWER_SHADOW_ARCHER", "TOWER_ORC_WARRIORS"},
		images = {"kr4_encyclopedia_towers_0007", "kr4_encyclopedia_towers_0003"},
		subs = {"TOWER_ARCHERS_SUBTITLE", "TOWER_BARRACKS_SUBTITLE"},
		layout = N_TOWER_2,
		next = "TOWER_GENERATION4_FOUNDAMENTALS2"
	},
	TOWER_GENERATION4_FOUNDAMENTALS2 = {
		always = true,
		prefixes = {"TOWER_INFERNAL_MAGE", "TOWER_ROCKET_RIDERS"},
		images = {"kr4_encyclopedia_towers_0010", "kr4_encyclopedia_towers_0005"},
		subs = {"TOWER_MAGES_SUBTITLE", "TOWER_ENGINEERS_SUBTITLE"},
		layout = N_TOWER_2
	},
	TOWER_DARK_KNIGHTS = {
		always = true,
		prefix = "TOWER_DARK_KNIGHTS",
		image = "kr4_encyclopedia_towers_0006",
		sub = "TOWER_BARRACKS_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_MELTING_FURNACE = {
		always = true,
		prefix = "TOWER_MELTING_FURNACE",
		image = "kr4_encyclopedia_towers_0015",
		sub = "TOWER_ENGINEERS_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_SPIRIT_MAUSOLEUM = {
		always = true,
		prefix = "TOWER_SPIRIT_MAUSOLEUM",
		image = "kr4_encyclopedia_towers_0012",
		sub = "TOWER_MAGES_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_GOBLIRANG = {
		always = true,
		prefix = "TOWER_GOBLIRANG",
		image = "kr4_encyclopedia_towers_0001",
		sub = "TOWER_ARCHERS_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_BONE_FLINGERS = {
		always = true,
		prefix = "TOWER_BONE_FLINGERS",
		image = "kr4_encyclopedia_towers_0011",
		sub = "TOWER_ARCHERS_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_GRIM_CEMETERY = {
		always = true,
		prefix = "TOWER_GRIM_CEMETERY",
		image = "kr4_encyclopedia_towers_0013",
		sub = "TOWER_BARRACKS_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_TWILIGHT_ELVES_BARRACK = {
		always = true,
		prefix = "TOWER_TWILIGHT_ELVES_BARRACK",
		image = "kr4_encyclopedia_towers_0008",
		sub = "TOWER_BARRACKS_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_ROTTEN_FOREST_TOWER_WICKED_SISTERS = {
		always = true,
		prefixes = {"TOWER_ROTTEN_FOREST", "TOWER_WICKED_SISTERS"},
		images = {"kr4_encyclopedia_towers_0009", "kr4_encyclopedia_towers_0017"},
		subs = {"TOWER_ENGINEERS_SUBTITLE", "TOWER_MAGES_SUBTITLE"},
		layout = N_TOWER_2
	},
	TOWER_ORC_SHAMAN_TOWER_BALLOON = {
		always = true,
		prefixes = {"TOWER_ORC_SHAMAN", "TOWER_BALLOON"},
		images = {"kr4_encyclopedia_towers_0004", "kr4_encyclopedia_towers_0002"},
		subs = {"TOWER_MAGES_SUBTITLE", "TOWER_ENGINEERS_SUBTITLE"},
		layout = N_TOWER_2
	},
	TOWER_BLAZING_WATCHER = {
		always = true,
		prefix = "TOWER_BLAZING_WATCHER",
		image = "kr4_encyclopedia_towers_0014",
		sub = "TOWER_MAGES_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_DEEP_DEVILS = {
		always = true,
		prefix = "TOWER_DEEP_DEVILS",
		image = "kr4_encyclopedia_towers_0016",
		sub = "TOWER_MAGES_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_SHAOLIN = {
		always = true,
		prefix = "TOWER_SHAOLIN",
		image = "kr4_encyclopedia_towers_0019",
		sub = "TOWER_ARCHERS_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_SWAMP_MONSTER = {
		always = true,
		prefix = "TOWER_SWAMP_MONSTER",
		image = "kr4_encyclopedia_towers_0018",
		sub = "TOWER_ARCHERS_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_IGNIS_ALTAR = {
		always = true,
		prefix = "TOWER_IGNIS_ALTAR",
		image = "kr4_encyclopedia_towers_0020",
		sub = "TOWER_ENGINEERS_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_SANDWORM = {
		always = true,
		prefix = "TOWER_SANDWORM",
		image = "kr4_encyclopedia_towers_0021",
		sub = "TOWER_ENGINEERS_SUBTITLE",
		layout = N_TOWER
	},
	TOWER_OGRE_SHIPWRECK = {
		always = true,
		prefix = "TOWER_OGRE_SHIPWRECK",
		image = "kr4_encyclopedia_towers_0022",
		sub = "TOWER_ARCHERS_SUBTITLE",
		layout = N_TOWER
	},
	enemy_northern_wildling = {
		icon = "kr4_alert_creep_notxt_0014",
		layout = N_ENEMY
	},
	enemy_northern_huntress = {
		icon = "kr4_alert_creep_notxt_0016",
		layout = N_ENEMY
	},
	enemy_blue_wyvern = {
		icon = "kr4_alert_creep_notxt_0024",
		layout = N_ENEMY
	},
	enemy_glacial_wolf = {
		icon = "kr4_alert_creep_notxt_0017",
		layout = N_ENEMY
	},
	enemy_northern_berserker = {
		icon = "kr4_alert_creep_notxt_0015",
		layout = N_ENEMY
	},
	enemy_nanoq_warbear = {
		icon = "kr4_alert_creep_notxt_0018",
		layout = N_ENEMY
	},
	enemy_ice_witch = {
		icon = "kr4_alert_creep_notxt_0019",
		layout = N_ENEMY
	},
	enemy_apex_stalker = {
		icon = "kr4_alert_creep_notxt_0020",
		layout = N_ENEMY
	},
	enemy_apex_shard = {
		icon = "kr4_alert_creep_notxt_0027",
		layout = N_ENEMY
	},
	enemy_leap_dragon = {
		icon = "kr4_alert_creep_notxt_0022",
		layout = N_ENEMY
	},
	enemy_valkyrie = {
		icon = "kr4_alert_creep_notxt_0023",
		layout = N_ENEMY
	},
	enemy_draugr_gold = {
		icon = "kr4_alert_creep_notxt_0021",
		layout = N_ENEMY
	},
	enemy_frost_giant = {
		icon = "kr4_alert_creep_notxt_0025",
		layout = N_ENEMY
	},
	enemy_svell_druid = {
		icon = "kr4_alert_creep_notxt_0026",
		layout = N_ENEMY
	},
	enemy_footman = {
		icon = "kr4_alert_creep_notxt_0028",
		layout = N_ENEMY
	},
	enemy_elite_footman = {
		icon = "kr4_alert_creep_notxt_0029",
		layout = N_ENEMY
	},
	enemy_banner_bearer = {
		icon = "kr4_alert_creep_notxt_0031",
		layout = N_ENEMY
	},
	enemy_hunting_dog = {
		icon = "kr4_alert_creep_notxt_0040",
		layout = N_ENEMY
	},
	enemy_guardian_eagle = {
		icon = "kr4_alert_creep_notxt_0041",
		layout = N_ENEMY
	},
	enemy_elven_warrior = {
		icon = "kr4_alert_creep_notxt_0042",
		layout = N_ENEMY
	},
	enemy_musketeer = {
		icon = "kr4_alert_creep_notxt_0030",
		layout = N_ENEMY
	},
	enemy_devoted_priest = {
		icon = "kr4_alert_creep_notxt_0037",
		layout = N_ENEMY
	},
	enemy_griffin_bombardier = {
		icon = "kr4_alert_creep_notxt_0035",
		layout = N_ENEMY
	},
	enemy_paladin = {
		icon = "kr4_alert_creep_notxt_0032",
		layout = N_ENEMY
	},
	enemy_knight_rider = {
		icon = "kr4_alert_creep_notxt_0033",
		layout = N_ENEMY
	},
	enemy_tower_shield_knight = {
		icon = "kr4_alert_creep_notxt_0034",
		layout = N_ENEMY
	},
	enemy_arcane_magus = {
		icon = "kr4_alert_creep_notxt_0036",
		layout = N_ENEMY
	},
	enemy_high_sorcerer = {
		icon = "kr4_alert_creep_notxt_0038",
		layout = N_ENEMY
	},
	enemy_war_wagon = {
		icon = "kr4_alert_creep_notxt_0043",
		layout = N_ENEMY
	},
	enemy_mogwai = {
		icon = "kr4_alert_creep_notxt_0056",
		layout = N_ENEMY
	},
	enemy_nian = {
		icon = "kr4_alert_creep_notxt_0057",
		layout = N_ENEMY
	},
	enemy_carnival_dragon_head = {
		icon = "kr4_alert_creep_notxt_0058",
		layout = N_ENEMY
	},
	enemy_dragon_king = {
		icon = "kr4_alert_creep_notxt_0106",
		layout = N_ENEMY
	},
	enemy_kr4_ghost = {
		icon = "kr4_alert_creep_notxt_0061",
		layout = N_ENEMY
	},
	enemy_haunted_skeleton = {
		icon = "kr4_alert_creep_notxt_0060",
		layout = N_ENEMY
	},
	enemy_werewolf_db = {
		icon = "kr4_alert_creep_notxt_0065",
		layout = N_ENEMY
	},
	enemy_bone_carrier = {
		icon = "kr4_alert_creep_notxt_0062",
		layout = N_ENEMY
	},
	enemy_corrosive_soul = {
		icon = "kr4_alert_creep_notxt_0063",
		layout = N_ENEMY
	},
	enemy_kr4_screecher_bat = {
		icon = "kr4_alert_creep_notxt_0064",
		layout = N_ENEMY
	},
	enemy_lich = {
		icon = "kr4_alert_creep_notxt_0059",
		layout = N_ENEMY
	},
	enemy_lord_of_afterlife = {
		icon = "kr4_alert_creep_notxt_0107",
		layout = N_ENEMY
	},
	enemy_charly = {
		icon = "kr4_alert_creep_notxt_0069",
		layout = N_ENEMY
	},
	enemy_velociraptor = {
		icon = "kr4_alert_creep_notxt_0067",
		layout = N_ENEMY
	},
	enemy_pterodactyl = {
		icon = "kr4_alert_creep_notxt_0068",
		layout = N_ENEMY
	},
	enemy_prehistoric_dwarf = {
		icon = "kr4_alert_creep_notxt_0066",
		layout = N_ENEMY
	},
	enemy_boss_great_t = {
		icon = "kr4_alert_creep_notxt_0108",
		layout = N_ENEMY
	},
	enemy_legionnaire = {
		icon = "kr4_alert_creep_notxt_0070",
		layout = N_ENEMY
	},
	enemy_legion_archer = {
		icon = "kr4_alert_creep_notxt_0071",
		layout = N_ENEMY
	},
	enemy_camel_rider = {
		icon = "kr4_alert_creep_notxt_0072",
		layout = N_ENEMY
	},
	enemy_legion_nomad = {
		icon = "kr4_alert_creep_notxt_0074",
		layout = N_ENEMY
	},
	enemy_djini = {
		icon = "kr4_alert_creep_notxt_0073",
		layout = N_ENEMY
	},
	enemy_magic_carpet = {
		icon = "kr4_alert_creep_notxt_0076",
		layout = N_ENEMY
	},
	enemy_falconeer = {
		icon = "kr4_alert_creep_notxt_0075",
		layout = N_ENEMY
	},
	enemy_desert_eagle = {
		icon = "kr4_alert_creep_notxt_0109",
		layout = N_ENEMY
	},
	enemy_sand_mysthic = {
		icon = "kr4_alert_creep_notxt_0077",
		layout = N_ENEMY
	},
	enemy_assassin = {
		icon = "kr4_alert_creep_notxt_0080",
		layout = N_ENEMY
	},
	enemy_war_elephant = {
		icon = "kr4_alert_creep_notxt_0079",
		layout = N_ENEMY
	},
	enemy_elephant_lancer = {
		icon = "kr4_alert_creep_notxt_0078",
		layout = N_ENEMY
	},
	enemy_mirage_path = {
		icon = "kr4_alert_creep_notxt_0110",
		layout = N_ENEMY
	},
	enemy_shatra = {
		icon = "kr4_alert_creep_notxt_0111",
		layout = N_ENEMY
	},
	enemy_alric = {
		icon = "kr4_alert_creep_notxt_0112",
		layout = N_ENEMY
	},
	enemy_malik = {
		icon = "kr4_alert_creep_notxt_0113",
		layout = N_ENEMY
	},
	enemy_bucaneer = {
		icon = "kr4_alert_creep_notxt_0082",
		layout = N_ENEMY
	},
	enemy_freebooter = {
		icon = "kr4_alert_creep_notxt_0081",
		layout = N_ENEMY
	},
	enemy_corsair = {
		icon = "kr4_alert_creep_notxt_0083",
		layout = N_ENEMY
	},
	enemy_boatswain = {
		icon = "kr4_alert_creep_notxt_0084",
		layout = N_ENEMY
	},
	enemy_bomber_parrot = {
		icon = "kr4_alert_creep_notxt_0085",
		layout = N_ENEMY
	},
	enemy_rushing_monkey = {
		icon = "kr4_alert_creep_notxt_0088",
		layout = N_ENEMY
	},
	enemy_filibusters = {
		icon = "kr4_alert_creep_notxt_0086",
		layout = N_ENEMY
	},
	enemy_boom_baboon = {
		icon = "kr4_alert_creep_notxt_0089",
		layout = N_ENEMY
	},
	enemy_great_macaw = {
		icon = "kr4_alert_creep_notxt_0091",
		layout = N_ENEMY
	},
	enemy_apemate = {
		icon = "kr4_alert_creep_notxt_0090",
		layout = N_ENEMY
	},
	enemy_tailblade = {
		icon = "kr4_alert_creep_notxt_0092",
		layout = N_ENEMY
	},
	enemy_lemonshark = {
		icon = "kr4_alert_creep_notxt_0095",
		layout = N_ENEMY
	},
	enemy_bullshark_dasher = {
		icon = "kr4_alert_creep_notxt_0097",
		layout = N_ENEMY
	},
	enemy_tigershark_rager = {
		icon = "kr4_alert_creep_notxt_0096",
		layout = N_ENEMY
	},
	enemy_hammermage = {
		icon = "kr4_alert_creep_notxt_0094",
		layout = N_ENEMY
	},
	enemy_risen_cutthroat = {
		icon = "kr4_alert_creep_notxt_0099",
		layout = N_ENEMY
	},
	enemy_corpse_recruiter = {
		icon = "kr4_alert_creep_notxt_0101",
		layout = N_ENEMY
	},
	enemy_ghostly_barge = {
		icon = "kr4_alert_creep_notxt_0098",
		layout = N_ENEMY
	},
	enemy_cursed_sailor = {
		icon = "kr4_alert_creep_notxt_0100",
		layout = N_ENEMY
	},
	enemy_hanged_captain = {
		icon = "kr4_alert_creep_notxt_0102",
		layout = N_ENEMY
	},
	enemy_megalodon = {
		icon = "kr4_alert_creep_notxt_0093",
		layout = N_ENEMY
	},
	enemy_black_corsair = {
		icon = "kr4_alert_creep_notxt_0114",
		layout = N_ENEMY
	},
	enemy_macaque = {
		icon = "kr4_alert_creep_notxt_0115",
		layout = N_ENEMY
	},
	enemy_deep_king_throne = {
		icon = "kr4_alert_creep_notxt_0116",
		layout = N_ENEMY
	},
	enemy_flying_ghost_ship = {
		icon = "kr4_alert_creep_notxt_0117",
		layout = N_ENEMY
	},
	enemy_blackthorne = {
		icon = "kr4_alert_creep_notxt_0118",
		layout = N_ENEMY
	}
}
