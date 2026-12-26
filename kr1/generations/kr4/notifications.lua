return {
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
	}
}
