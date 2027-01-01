local i18n = require("i18n")

require("all.constants")

local anchor_x = 0
local anchor_y = 0
local image_x = 0
local image_y = 0
local tt = nil
local scripts = require("game_scripts")

require("templates")

local function adx(v)
	return v - anchor_x * image_x
end

local function ady(v)
	return v - anchor_y * image_y
end

require("game_templates_utils")

local v = vec_2
local vv = vec_1

-- 毁灭者
tt = RT("eb_juggernaut", "boss")
AC(tt, "melee", "timed_attacks")
anchor_y = 0.08
anchor_x = 0.5
image_y = 128
image_x = 144
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(40, 0)
tt.health.dead_lifetime = 10
tt.health.hp_max = 10000
tt.health.armor = 0.6
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.health_bar.offset = vec_2(0, ady(120))
tt.info.portrait = "info_portraits_enemies_0017"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_juggernaut.update
tt.motion.max_speed = 0.4 * FPS
tt.render.sprites[1].anchor = vec_2(0.5, 0.08)
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.render.sprites[1].prefix = "eb_juggernaut"
tt.sound_events.death = "DeathJuggernaut"
tt.sound_events.insert = "MusicBossFight"
tt.ui.click_rect = r(-35, 0, 70, 80)
tt.unit.blood_color = BLOOD_GRAY
tt.unit.hit_offset = vec_2(0, ady(50))
tt.unit.mod_offset = vec_2(adx(70), ady(50))
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_max = 175
tt.melee.attacks[1].damage_min = 100
tt.melee.attacks[1].damage_radius = 45
tt.melee.attacks[1].count = 10
tt.melee.attacks[1].hit_time = fts(15)
tt.melee.attacks[1].hit_offset = tt.enemy.melee_slot
tt.melee.attacks[1].hit_fx = "fx_juggernaut_smoke"
tt.melee.attacks[1].sound_hit = "juggernaut_punch"
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].animation = "shoot"
tt.timed_attacks.list[1].bullet = "missile_juggernaut"
tt.timed_attacks.list[1].bullet_start_offset = vec_2(-30, 82)
tt.timed_attacks.list[1].cooldown = 11
tt.timed_attacks.list[1].launch_vector = vec_2(12, 170)
tt.timed_attacks.list[1].max_range = math.huge
tt.timed_attacks.list[1].min_range = 100
tt.timed_attacks.list[1].shoot_time = fts(24)
tt.timed_attacks.list[1].vis_flags = F_RANGED
tt.timed_attacks.list[2] = table.deepclone(tt.timed_attacks.list[1])
tt.timed_attacks.list[2].bullet = "bomb_juggernaut"
tt.timed_attacks.list[2].cooldown = 4

tt = RT("bomb_juggernaut", "bomb")
tt.bullet.damage_bans = F_ALL
tt.bullet.damage_flags = 0
tt.bullet.damage_max = 0
tt.bullet.damage_min = 0
tt.bullet.damage_radius = 1
tt.bullet.flight_time_base = fts(45)
tt.bullet.flight_time_factor = fts(0.025)
tt.bullet.pop = nil
tt.bullet.hit_payload = "juggernaut_bomb_spawner"
tt.main_script.insert = scripts.enemy_bomb.insert
tt.main_script.update = scripts.enemy_bomb.update
tt.bullet.hit_fx = nil
tt.render.sprites[1].name = "bossJuggernaut_bomb_"
tt.sound_events.hit = "BombExplosionSound"

tt = RT("juggernaut_bomb_spawner", "decal_scripted")
AC(tt, "spawner", "tween")
tt.main_script.update = scripts.enemies_spawner.update
tt.render.sprites[1].anchor.y = 0.22
tt.render.sprites[1].prefix = "bomb_juggernaut_spawner"
tt.render.sprites[1].loop = false
tt.spawner.animation_concurrent = "open"
tt.spawner.count = 5
tt.spawner.count_inc = 1
tt.spawner.cycle_time = fts(6)
tt.spawner.entity = "enemy_golem_head"
tt.spawner.keep_gold = true
tt.spawner.node_offset = 2
tt.spawner.allowed_subpaths = {1, 2, 3}
tt.spawner.random_subpath = false
tt.tween.disabled = true
tt.tween.props[1].keys = {{0, 255}, {4, 0}}
tt.total_gold = 70

tt = RT("enemy_golem_head", "enemy")
AC(tt, "melee")
anchor_y = 0.20588235294117646
anchor_x = 0.5
image_y = 34
image_x = 40
tt.enemy.gold = 10
tt.enemy.melee_slot = vec_2(20, 0)
tt.health.hp_max = 90
tt.health.armor = 0.6
tt.health_bar.offset = vec_2(0, 23)
tt.info.portrait = "info_portraits_enemies_0018"
tt.melee.attacks[1].cooldown = 1 + fts(20)
tt.melee.attacks[1].damage_max = 20
tt.melee.attacks[1].damage_min = 10
tt.melee.attacks[1].hit_time = fts(8)
tt.motion.max_speed = 0.7 * FPS
tt.render.sprites[1].anchor = vec_2(anchor_x, anchor_y)
tt.render.sprites[1].prefix = "enemy_golem_head"
tt.sound_events.death = "DeathPuff"
tt.unit.blood_color = BLOOD_GRAY
tt.unit.can_explode = false
tt.unit.hide_after_death = true
tt.unit.hit_offset = vec_2(0, 8)
tt.unit.mod_offset = vec_2(adx(22), ady(15))
tt.unit.show_blood_pool = false

tt = RT("missile_juggernaut", "bullet")
tt.bullet.acceleration_factor = 0.1
tt.bullet.damage_bans = bor(F_ENEMY, F_BOSS)
tt.bullet.damage_flags = F_AREA
tt.bullet.damage_max = 250
tt.bullet.damage_min = 150
tt.bullet.damage_radius = 41.25
tt.bullet.hit_fx = "fx_explosion_air"
tt.bullet.hit_fx_air = "fx_explosion_air"
tt.bullet.max_speed = 450
tt.bullet.min_speed = 300
tt.bullet.particles_name = "ps_missile"
tt.bullet.retarget_range = math.huge
tt.bullet.rot_dir_from_long_angle = true
tt.bullet.turn_speed = 10 * math.pi / 180 * 30
tt.bullet.vis_bans = bor(F_ENEMY)
tt.main_script.update = scripts.enemy_missile.update
tt.render.sprites[1].prefix = "missile_bfg"
tt.render.sprites[1].name = "flying"
tt.sound_events.insert = "RocketLaunchSound"
tt.sound_events.hit = "BombExplosionSound"

-- 大雪怪
tt = RT("eb_jt", "boss")
AC(tt, "melee", "timed_attacks", "auras")
anchor_y = 0.19
anchor_x = 0.5
image_y = 200
image_x = 260
tt.auras.list[1] = CC("aura_attack")
tt.auras.list[1].name = "jt_spawner_aura"
tt.auras.list[1].cooldown = 0
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(55, 0)
tt.health.dead_lifetime = 8
tt.health.hp_max = 12000
tt.health.on_damage = scripts.eb_jt.on_damage
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.health_bar.offset = vec_2(0, ady(172))
tt.info.portrait = "info_portraits_enemies_0026"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_jt.update
tt.motion.max_speed = 0.3 * FPS
tt.render.sprites[1].anchor = vec_2(0.5, 0.08)
tt.render.sprites[1].anchor.y = anchor_y
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.render.sprites[1].prefix = "eb_jt"
tt.tap_decal = "decal_jt_tap"
tt.tap_timeout = 1.5
tt.sound_events.death = "JtDeath"
tt.sound_events.death_explode = "JtExplode"
tt.sound_events.insert = "MusicBossFight"
tt.ui.click_rect = r(-38, 0, 76, 95)
tt.unit.hit_offset = vec_2(0, 60)
tt.unit.marker_hidden = true
tt.unit.mod_offset = vec_2(adx(130), ady(90))
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].count = 5
tt.melee.attacks[1].damage_max = 200
tt.melee.attacks[1].damage_min = 150
tt.melee.attacks[1].damage_radius = 45
tt.melee.attacks[1].damage_type = DAMAGE_EAT
tt.melee.attacks[1].hit_offset = tt.enemy.melee_slot
tt.melee.attacks[1].hit_time = fts(15)
tt.melee.attacks[1].sound = "JtEat"
tt.melee.attacks[1].sound_args = {
	delay = fts(6)
}
tt.melee.attacks[1].side_effect = scripts.eb_jt.heal
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].cooldown = 10 + fts(29)
tt.timed_attacks.list[1].count = 4
tt.timed_attacks.list[1].exhausted_duration = 2
tt.timed_attacks.list[1].exhausted_sound = "JtRest"
tt.timed_attacks.list[1].exhausted_sound_args = {
	delay = fts(34)
}
tt.timed_attacks.list[1].hit_decal = "decal_jt_ground_hit"
tt.timed_attacks.list[1].hit_offset = vec_2(80, -10)
tt.timed_attacks.list[1].hit_time = fts(16)
tt.timed_attacks.list[1].max_range = 192
tt.timed_attacks.list[1].min_range = 0
tt.timed_attacks.list[1].mod = "mod_jt_tower"
tt.timed_attacks.list[1].sound = "JtAttack"
tt.timed_attacks.list[1].sound_args = {
	delay = fts(6)
}

-- 维兹南
tt = RT("eb_veznan", "boss")
AC(tt, "melee", "timed_attacks", "taunts")
anchor_y = 0.17010309278350516
anchor_x = 0.5
image_y = 194
image_x = 214
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(20, 0)
tt.health.hp_max = {6666, 7999, 9666, 11666}
tt.health.on_damage = scripts.eb_veznan.on_damage
tt.health.ignore_damage = true
tt.health_bar.hidden = true
tt.health_bar.offset = vec_2(0, 43)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_MEDIUM
tt.health.magic_armor = 0.4
tt.info.portrait = "info_portraits_enemies_0035"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_veznan.update
tt.motion.max_speed = 0.35 * FPS
tt.render.sprites[1].anchor = vec_2(anchor_x, anchor_y)
tt.render.sprites[1].prefix = "eb_veznan"
tt.render.sprites[1].name = "idleDown"
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.sound_events.death = "VeznanDeath"
tt.ui.click_rect = r(-11, -2, 22, 38)
tt.unit.hit_offset = vec_2(0, 14)
tt.unit.mod_offset = vec_2(0, 12)
tt.vis.bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH, F_ALL)
tt.pos_castle = vec_2(518, 677)
tt.souls_aura = "veznan_souls_aura"
tt.white_circle = "decal_eb_veznan_white_circle"
tt.taunts.delay_min = fts(400)
tt.taunts.delay_max = fts(700)
tt.taunts.world = {
	shape = {
		width = 548,
		height = 197,
		border = {140, 101, 165},
		fill = {27, 24, 30},
		x = 137,
		y = 33,
		w = 265,
		h = 113,
		tail = "top",
		base = 151,
		length = 29,
		lean = -15
	},
	offset = vec_2(-3, 6),
	size = vec_2(164, 70),
	font_size = 24,
	text_color = {233, 189, 255},
	line_height = 1
}
tt.taunts.pos = vec_2(525, 608)
tt.taunts.sets.welcome = CC("taunt_set")
tt.taunts.sets.welcome.format = "VEZNAN_TAUNT_%04d"
tt.taunts.sets.welcome.end_idx = 5
tt.taunts.sets.welcome.delays = {fts(60), fts(140), fts(450), fts(250)}
tt.taunts.sets.castle = CC("taunt_set")
tt.taunts.sets.castle.format = "VEZNAN_TAUNT_%04d"
tt.taunts.sets.castle.start_idx = 6
tt.taunts.sets.castle.end_idx = 25
tt.taunts.sets.damage = CC("taunt_set")
tt.taunts.sets.damage.format = "VEZNAN_TAUNT_%04d"
tt.taunts.sets.damage.start_idx = 26
tt.taunts.sets.damage.end_idx = 29
tt.taunts.sets.pre_battle = CC("taunt_set")
tt.taunts.sets.pre_battle.format = "VEZNAN_TAUNT_%04d"
tt.taunts.sets.pre_battle.start_idx = 30
tt.taunts.sets.pre_battle.end_idx = 30
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].count = 8
tt.melee.attacks[1].damage_min = 666
tt.melee.attacks[1].damage_max = 999
tt.melee.attacks[1].damage_radius = 75
tt.melee.attacks[1].damage_type = DAMAGE_MAGICAL
tt.melee.attacks[1].hit_offset = vec_2(-10, -2)
tt.melee.attacks[1].hit_time = fts(17)
tt.melee.attacks[1].hit_decal = "decal_veznan_strike"
tt.melee.attacks[1].sound_hit = "VeznanAttack"
tt.melee.attacks[2] = table.deepclone(tt.melee.attacks[1])
tt.melee.attacks[2].cooldown = 2.5
tt.melee.attacks[2].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[2].disabled = true
tt.melee.attacks[2].hit_decal = nil
tt.melee.attacks[2].hit_fx = "fx_veznan_demon_fire"
tt.melee.attacks[2].hit_fx_offset = vec_2(20, 9)
tt.melee.attacks[2].hit_fx_once = true
tt.melee.attacks[2].hit_fx_flip = true
tt.melee.attacks[2].hit_times = {fts(20), fts(24), fts(28), fts(32), fts(36), fts(38), fts(42), fts(44)}
tt.melee.attacks[2].hit_offset = vec_2(40, 0)
tt.melee.attacks[2].sound_hit = nil
tt.melee.attacks[2].sound = "VeznanDemonFire"
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].cooldown = 13
tt.timed_attacks.list[1].animation = "spellDown"
tt.timed_attacks.list[1].hit_time = fts(14)
tt.timed_attacks.list[1].mod = "mod_veznan_tower"
tt.timed_attacks.list[1].sound = "VeznanHoldCast"
tt.timed_attacks.list[1].attack_duration = fts(28)
tt.timed_attacks.list[1].data = {
	[9] = {13, 2},
	[10] = {13, 3},
	[11] = {14, 4},
	[12] = {14, 5},
	[13] = {16, 6},
	[14] = {16, 7},
	[15] = {18, 8}
}
tt.timed_attacks.list[2] = CC("custom_attack")
tt.timed_attacks.list[2].animation = "spellDown"
tt.timed_attacks.list[2].cooldown = 15
tt.timed_attacks.list[2].hit_time = fts(14)
tt.timed_attacks.list[2].portal_name = "veznan_portal"
tt.timed_attacks.list[2].sound = "VeznanPortalSummon"
tt.timed_attacks.list[2].attack_duration = fts(28)
tt.timed_attacks.list[2].data = {
	[6] = {15, 3, {1, 0, 0}},
	[7] = {10, 2, {1, 0, 0}},
	[8] = {20, 3, {0, 1, 0}},
	[9] = {15, 3, {1, 0, 0}},
	[10] = {20, 3, {1, 1, 0}},
	[11] = {15, 3, {1, 1, 0}},
	[12] = {15, 3, {1, 1, 0}},
	[13] = {15, 3, {0, 0, 1}},
	[14] = {15, 3, {1, 1, 1}},
	[15] = {15, 3, {1, 1, 1}}
}
-- 魂吸
tt.timed_attacks.list[3] = CC("custom_attack")
tt.timed_attacks.list[3].animation = "soulDrain"
tt.timed_attacks.list[3].animation_start = "soulDrainStart"
tt.timed_attacks.list[3].animation_hold = "soulDrainHold"
tt.timed_attacks.list[3].animation_end = "soulDrainEnd"
tt.timed_attacks.list[3].cooldown = 8
tt.timed_attacks.list[3].range = 150
tt.timed_attacks.list[3].sound = "VeznanSoulDrain"
tt.timed_attacks.list[3].soul_effect = "veznan_soul"
tt.timed_attacks.list[3].soul_hand_offset = vec_2(16, 20)
tt.timed_attacks.list[3].soul_speed = 10 * FPS
tt.timed_attacks.list[3].heal_hp_factor = 0.035
tt.timed_attacks.list[3].kill_start_time = fts(9)
tt.timed_attacks.list[3].kill_end_time = fts(23)
tt.timed_attacks.list[3].loop_start_time = fts(11)
tt.timed_attacks.list[3].attack_duration = fts(24)
tt.timed_attacks.list[3].vis_flags = bor(F_RANGED)
tt.battle = {
	ba_animation = "spell",
	pa_animation = "spell",
	pa_cooldown = 10,
	pa_max_count = 40
}
tt.demon = {
	health_bar_offset = vec_2(0, 118),
	health_bar_scale = 1.8,
	melee_slot = vec_2(50, 0),
	speed = 0.6 * FPS,
	sprites_prefix = "eb_veznan_demon",
	transform_sound = "VeznanToDemon",
	ui_click_rect = r(-25, -5, 50, 110),
	unit_hit_offset = vec_2(0, 55),
	unit_mod_offset = vec_2(0, 45),
	unit_size = UNIT_SIZE_LARGE,
	info_portrait = "info_portraits_enemies_0072"
}

-- 萨雷格兹
tt = RT("eb_sarelgaz", "boss")
AC(tt, "melee", "timed_attacks")
anchor_y = 0.1484375
anchor_x = 0.5
image_y = 128
image_x = 220
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(80, 0)
tt.health.dead_lifetime = 8
tt.health.hp_max = 17000
tt.health.magic_armor = 0.4
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.health_bar.offset = vec_2(0, 108)
tt.info.portrait = "info_portraits_enemies_0036"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_spider_big.update
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_max = 500
tt.melee.attacks[1].damage_min = 300
tt.melee.attacks[1].hit_time = fts(15)
tt.melee.attacks[1].damage_type = DAMAGE_EAT
tt.melee.attacks[1].sound = "SpiderAttack"
tt.timed_attacks.list[1] = CC("bullet_attack")
tt.timed_attacks.list[1].bullet = "enemy_sarelgaz_egg"
tt.timed_attacks.list[1].max_cooldown = 12
tt.timed_attacks.list[1].max_count = 100
tt.timed_attacks.list[1].min_cooldown = 10
tt.motion.max_speed = 0.34 * FPS
tt.render.sprites[1].anchor = vec_2(anchor_x, anchor_y)
tt.render.sprites[1].prefix = "eb_sarelgaz"
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.sound_events.death = "DeathEplosion"
tt.sound_events.insert = "MusicBossFight"
tt.ui.click_rect = r(-45, 0, 90, 80)
tt.unit.blood_color = BLOOD_GREEN
tt.unit.can_explode = false
tt.unit.can_disintegrate = false
tt.unit.fade_time_after_death = 2
tt.unit.hit_offset = vec_2(0, 45)
tt.unit.marker_hidden = true
tt.unit.mod_offset = vec_2(0, 45)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH)
tt.health_judger = true

tt = RT("enemy_sarelgaz_egg", "decal_scripted")
AC(tt, "spawner", "tween")
tt.main_script.update = scripts.enemies_spawner.update
tt.render.sprites[1].anchor.y = 0.22
tt.render.sprites[1].scale = vec_2(2, 2)
tt.render.sprites[1].prefix = "enemy_spider_egg"
tt.render.sprites[1].loop = false
tt.render.sprites[1].color = {0, 80, 255}
tt.spawner.count = 3
tt.spawner.cycle_time = fts(6)
tt.spawner.entity = "enemy_sarelgaz_small"
tt.spawner.node_offset = 5
tt.spawner.pos_offset = vec_2(0, 1)
tt.spawner.allowed_subpaths = {1, 2, 3}
tt.spawner.random_subpath = false
tt.spawner.animation_start = "start"
tt.tween.disabled = true
tt.tween.props[1].keys = {{0, 255}, {4, 0}}

-- 古拉克
tt = RT("eb_gulthak", "boss")
AC(tt, "melee", "timed_attacks")
anchor_y = 0.11
anchor_x = 0.5
tt.enemy.gold = 250
image_y = 196
image_x = 340
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(60, 0)
tt.health.dead_lifetime = 8
tt.health.hp_max = 12000
tt.health_bar.offset = vec_2(0, 95)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.health.magic_armor = 0.1
tt.info.portrait = "info_portraits_enemies_0042"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_shaman.update
tt.melee.attacks[1].cooldown = 1 + fts(20)
tt.melee.attacks[1].damage_max = 600
tt.melee.attacks[1].damage_min = 200
tt.melee.attacks[1].hit_time = fts(11)
tt.motion.max_speed = 0.4 * FPS
tt.render.sprites[1].anchor = vec_2(anchor_x, anchor_y)
tt.render.sprites[1].prefix = "eb_gulthak"
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles_flip_vertical = {
	walk = true
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.sound_events.death = "DeathBig"
tt.sound_events.insert = "MusicBossFight"
tt.ui.click_rect = r(-50, 0, 90, 60)
tt.unit.can_explode = false
tt.unit.can_disintegrate = false
tt.unit.fade_time_after_death = 2
tt.unit.hit_offset = vec_2(0, 30)
tt.unit.mod_offset = vec_2(0, 27)
tt.unit.marker_hidden = true
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH)
tt.timed_attacks.list[1] = CC("mod_attack")
tt.timed_attacks.list[1].animation = "heal"
tt.timed_attacks.list[1].cast_time = fts(14)
tt.timed_attacks.list[1].cooldown = 8
tt.timed_attacks.list[1].max_count = 20
tt.timed_attacks.list[1].max_range = 320
tt.timed_attacks.list[1].mod = "mod_gulthak_heal"
tt.timed_attacks.list[1].sound = "EnemyHealing"
tt.timed_attacks.list[1].vis_flags = bor(F_MOD)

-- 绿泥树怪
tt = RT("eb_greenmuck", "boss")
AC(tt, "melee", "timed_attacks")
anchor_y = 0.1402439024390244
anchor_x = 0.5
image_y = 232
image_x = 244
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(40, 0)
tt.health.dead_lifetime = 8
tt.health.hp_max = 8000
tt.health.armor = 0.8
tt.health_bar.offset = vec_2(0, 135)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "info_portraits_enemies_0048"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_greenmuck.update
tt.motion.max_speed = 0.3 * FPS
tt.render.sprites[1].anchor = vec_2(anchor_x, anchor_y)
tt.render.sprites[1].prefix = "eb_greenmuck"
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.sound_events.insert = "MusicBossFight"
tt.ui.click_rect = r(-30, 0, 60, 110)
tt.unit.blood_color = BLOOD_GRAY
tt.unit.fade_time_after_death = 2
tt.unit.hit_offset = vec_2(0, 37)
tt.unit.marker_offset = vec_2(0, -10)
tt.unit.marker_hidden = true
tt.unit.mod_offset = vec_2(0, 37)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_max = 250
tt.melee.attacks[1].damage_min = 150
tt.melee.attacks[1].damage_radius = 60
tt.melee.attacks[1].count = 10
tt.melee.attacks[1].hit_time = fts(10)
tt.melee.attacks[1].hit_offset = tt.enemy.melee_slot
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].animation = "shoot"
tt.timed_attacks.list[1].bullet = "bomb_greenmuck"
tt.timed_attacks.list[1].count = 7
tt.timed_attacks.list[1].bullet_start_offset = vec_2(0, 120)
tt.timed_attacks.list[1].cooldown = 6
tt.timed_attacks.list[1].shoot_time = fts(13)
tt.timed_attacks.list[1].vis_flags = F_RANGED
tt.timed_attacks.list[1].vis_bans = F_ENEMY

-- 金并
tt = RT("eb_kingpin", "enemy")
AC(tt, "melee", "timed_attacks", "auras")
anchor_y = 0.13
anchor_x = 0.5
image_y = 204
image_x = 218
tt.auras.list[1] = CC("aura_attack")
tt.auras.list[1].name = "kingpin_damage_aura"
tt.auras.list[1].cooldown = 0
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(60, 0)
tt.health.dead_lifetime = 12
tt.health.hp_max = 12000
tt.health_bar.offset = vec_2(0, 125)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "info_portraits_enemies_0051"
tt.main_script.update = scripts.eb_kingpin.update
tt.motion.max_speed = 0.35 * FPS
tt.render.sprites[1].anchor = vec_2(0.5, 0.13)
tt.render.sprites[1].prefix = "eb_kingpin"
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.sound_events.death = "DeathJuggernaut"
tt.sound_events.insert = "MusicBossFight"
tt.stop_time = 5
tt.stop_cooldown = 5
tt.stop_wait = fts(20)
tt.ui.click_rect = r(-50, 0, 100, 75)
tt.unit.fade_time_after_death = 2
tt.unit.hit_offset = vec_2(0, 80)
tt.unit.mod_offset = vec_2(0, 82)
tt.unit.size = UNIT_SIZE_MEDIUM
tt.vis.bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH, F_BLOCK)
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 1 + fts(20)
tt.melee.attacks[1].damage_max = 100
tt.melee.attacks[1].damage_min = 100
tt.melee.attacks[1].damage_radius = 65
tt.melee.attacks[1].count = 10
tt.melee.attacks[1].hit_time = fts(15)
tt.melee.attacks[1].hit_offset = tt.enemy.melee_slot
tt.melee.attacks[1].hit_fx = "fx_juggernaut_smoke"
tt.timed_attacks.list[1] = CC("mod_attack")
tt.timed_attacks.list[1].animation = "eat"
tt.timed_attacks.list[1].cast_time = fts(14)
tt.timed_attacks.list[1].cooldown = 5
tt.timed_attacks.list[1].max_count = 1
tt.timed_attacks.list[1].max_range = 320
tt.timed_attacks.list[1].mod = "mod_kingpin_heal_self"
tt.timed_attacks.list[1].sound = "EnemyHealing"
tt.timed_attacks.list[1].vis_flags = bor(F_MOD)
tt.timed_attacks.list[2] = table.deepclone(tt.timed_attacks.list[1])
tt.timed_attacks.list[2].animation = "heal"
tt.timed_attacks.list[2].max_count = 9999
tt.timed_attacks.list[2].max_range = 100
tt.timed_attacks.list[2].mod = "mod_kingpin_heal_others"

-- 阿古克汗
tt = RT("eb_ulgukhai", "boss")
AC(tt, "melee", "auras")
anchor_y = 0.1792452830188679
anchor_x = 0.5
image_y = 150
image_x = 240
tt.auras.list[1] = CC("aura_attack")
tt.auras.list[1].name = "aura_ulgukhai_regen"
tt.auras.list[1].cooldown = 0
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(40, 0)
tt.health.dead_lifetime = 12
tt.health.hp_max = 9000
tt.health.armor = 0.55
tt.health_bar.offset = vec_2(0, 90)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "info_portraits_enemies_0054"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_ulgukhai.update
tt.motion.max_speed = 0.3 * FPS
tt.render.sprites[1].anchor = vec_2(anchor_x, anchor_y)
tt.render.sprites[1].prefix = "eb_ulgukhai"
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.sound_events.death = "DeathBig"
tt.sound_events.insert = "MusicBossFight"
tt.unit.blood_color = BLOOD_GRAY
tt.ui.click_rect = r(-25, 5, 50, 65)
tt.unit.fade_time_after_death = 2
tt.unit.hit_offset = vec_2(0, 30)
tt.unit.mod_offset = vec_2(0, 26)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH)
tt.shielded_extra_vis_bans = bor(F_MOD, F_POISON)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 3
tt.melee.attacks[1].damage_max = 350
tt.melee.attacks[1].damage_min = 150
tt.melee.attacks[1].damage_radius = 57.6
tt.melee.attacks[1].count = 10
tt.melee.attacks[1].hit_time = fts(16)
tt.melee.attacks[1].hit_offset = vec_2(60, 0)
tt.melee.attacks[1].hit_decal = "decal_ground_hit"
tt.melee.attacks[1].hit_fx = "fx_ground_hit"
tt.melee.attacks[1].sound_hit = "AreaAttack"

-- 摩洛克
tt = RT("eb_moloch", "boss")
AC(tt, "melee", "timed_attacks")
anchor_y = 0.105
anchor_x = 0.5
image_y = 282
image_x = 282
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(33, 0)
tt.health.dead_lifetime = 10
tt.health.ignore_damage = true
tt.health.hp_max = {11111, 13333, 15555, 18888}
tt.health.magic_armor = 0.5
tt.health_bar.offset = vec_2(0, 125)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "info_portraits_enemies_0059"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_moloch.update
tt.motion.max_speed = 0.6 * FPS
tt.render.sprites[1].anchor = vec_2(anchor_x, anchor_y)
tt.render.sprites[1].prefix = "eb_moloch"
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.sound_events.death = "EnemyInfernoBossDeath"
tt.ui.click_rect = r(-25, 0, 50, 100)
tt.unit.hit_offset = vec_2(0, 60)
tt.unit.mod_offset = vec_2(0, 45)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_ALL)
tt.stand_up_wait_time = fts(14)
tt.stand_up_sound = "MusicBossFight"
tt.pos_sitting = vec_2(526, 614)
tt.nav_path.pi = 2
tt.wave_active = 16
tt.active_vis_bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 1.5 + fts(25)
tt.melee.attacks[1].damage_max = 120
tt.melee.attacks[1].damage_min = 80
tt.melee.attacks[1].damage_radius = 40
tt.melee.attacks[1].hit_time = fts(15)
tt.melee.attacks[1].hit_offset = tt.enemy.melee_slot
tt.melee.attacks[1].hit_fx = "fx_moloch_ring"
tt.melee.attacks[1].sound_hit = "EnemyInfernoStomp"
tt.timed_attacks.list[1] = CC("area_attack")
tt.timed_attacks.list[1].cooldown = 7
tt.timed_attacks.list[1].animation = "horn_attack"
tt.timed_attacks.list[1].damage_radius = 100
tt.timed_attacks.list[1].damage_type = DAMAGE_INSTAKILL
tt.timed_attacks.list[1].hit_time = fts(15)
tt.timed_attacks.list[1].min_targets = 2
tt.timed_attacks.list[1].fx_list = {{"fx_moloch_rocks", {{36, -30}, {1, -10}, {90, -23}, {87, 5}, {49, -3}, {54, 17}}}, {"fx_moloch_ring", {{45, 0}}}}
tt.timed_attacks.list[1].hit_offset = vec_2(20, 0)
tt.timed_attacks.list[1].sound = "EnemyInfernoHorns"
tt.timed_attacks.list[1].sound_args = {
	delay = fts(5)
}
tt.is_demon = true

-- 蘑菇人
tt = RT("eb_myconid", "boss")
AC(tt, "melee", "timed_attacks")
anchor_y = 0.16428571428571428
anchor_x = 0.5
image_y = 140
image_x = 174
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(40, 0)
tt.health.dead_lifetime = 12
tt.health.hp_max = 4500
tt.health_bar.offset = vec_2(0, 100)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "info_portraits_enemies_0061"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_myconid.update
tt.motion.max_speed = 0.65 * FPS
tt.render.sprites[1].anchor = vec_2(anchor_x, anchor_y)
tt.render.sprites[1].prefix = "eb_myconid"
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.sound_events.death = "EnemyMushroomBossDeath"
tt.sound_events.insert = "MusicBossFight"
tt.ui.click_rect = r(-25, 0, 50, 80)
tt.unit.fade_time_after_death = 4
tt.unit.blood_color = BLOOD_VIOLET
tt.unit.hit_offset = vec_2(0, 33)
tt.unit.mod_offset = vec_2(0, 33)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH)
tt.spawner_entity = "myconid_spawner"
tt.on_death_spawn_count = 12
tt.on_death_spawn_wait = fts(40)
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_max = 350
tt.melee.attacks[1].damage_min = 150
tt.melee.attacks[1].hit_time = fts(9)
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].animation = "spores"
tt.timed_attacks.list[1].cooldown = 5
tt.timed_attacks.list[1].final_wait = fts(20)
tt.timed_attacks.list[1].fx = "fx_myconid_spores"
tt.timed_attacks.list[1].fx_offset = vec_2(0, 40)
tt.timed_attacks.list[1].min_nodes = 25
tt.timed_attacks.list[1].mod = "mod_myconid_poison"
tt.timed_attacks.list[1].radius = 110
tt.timed_attacks.list[1].sound = "EnemyMushroomGas"
tt.timed_attacks.list[1].summon_counts = {2, 3, 3, 4, 4, 4, 3, 2}
tt.timed_attacks.list[1].vis_bans = F_ENEMY
tt.timed_attacks.list[1].vis_flags = bor(F_MOD, F_POISON)
tt.timed_attacks.list[1].wait_times = {fts(15), fts(3), fts(6)}

-- 布莱克本
tt = RT("eb_blackburn", "boss")
AC(tt, "melee", "timed_attacks", "auras")
anchor_y = 0.16993464052287582
anchor_x = 0.5
image_y = 308
image_x = 314
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(40, 0)
tt.health.dead_lifetime = 10
tt.health.armor = 0.95
tt.health.hp_max = 11000
tt.health_bar.offset = vec_2(0, 125)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "info_portraits_enemies_0071"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_blackburn.update
tt.motion.max_speed = 0.5 * FPS
tt.render.sprites[1].anchor = vec_2(anchor_x, anchor_y)
tt.render.sprites[1].prefix = "eb_blackburn"
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {
	walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
}
tt.sound_events.death = "EnemyBlackburnBossDeath"
tt.sound_events.insert = "MusicBossFight"
tt.ui.click_rect.pos.y = 9
tt.unit.hit_offset = vec_2(adx(150), ady(115))
tt.unit.marker_offset = vec_2(0, 11)
tt.unit.mod_offset = vec_2(0, ady(115))
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_TELEPORT, F_THORN, F_POLYMORPH)
tt.auras.list[1] = CC("aura_attack")
tt.auras.list[1].name = "blackburn_aura"
tt.auras.list[1].cooldown = 0
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 1.3 + fts(40)
tt.melee.attacks[1].damage_max = 200
tt.melee.attacks[1].damage_min = 100
tt.melee.attacks[1].damage_radius = 63.829787234042556
tt.melee.attacks[1].dodge_time = fts(13)
tt.melee.attacks[1].hit_time = fts(15)
tt.melee.attacks[1].sound_hit = "EnemyBlackburnBossSwing"
tt.melee.attacks[1].vis_bans = bor(F_STUN)
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].after_hit_wait = fts(20)
tt.timed_attacks.list[1].animation = "smash"
tt.timed_attacks.list[1].aura_shake = "aura_screen_shake"
tt.timed_attacks.list[1].cooldown = fts(300)
tt.timed_attacks.list[1].after_cooldown = fts(150)
tt.timed_attacks.list[1].damage_max = 5
tt.timed_attacks.list[1].damage_min = 1
tt.timed_attacks.list[1].damage_type = DAMAGE_TRUE
tt.timed_attacks.list[1].damage_radius = 106.38297872340426
tt.timed_attacks.list[1].fx = "fx_blackburn_smash"
tt.timed_attacks.list[1].fx_offset = vec_2(26, 7)
tt.timed_attacks.list[1].hit_decal = "decal_blackburn_smash_ground"
tt.timed_attacks.list[1].hit_time = fts(24)
tt.timed_attacks.list[1].min_range = 0
tt.timed_attacks.list[1].max_range = 283.68794326241135
tt.timed_attacks.list[1].mod = "mod_blackburn_stun"
tt.timed_attacks.list[1].mod_towers = "mod_blackburn_tower"
tt.timed_attacks.list[1].sound = "EnemyBlackburnBossSpecialStomp"
tt.timed_attacks.list[1].sound_args = {
	delay = fts(13)
}
tt.timed_attacks.list[1].vis_flags = bor(F_MOD)

-- 纳泽鲁
tt = RT("eb_efreeti", "boss")
AC(tt, "attacks", "tween")
anchor_y = 0.1
image_y = 198
tt.attacks.cooldown = 7
tt.attacks.list[1] = CC("custom_attack")
tt.attacks.list[1].animation = "attack"
tt.attacks.list[1].chance = 0.2
tt.attacks.list[1].hit_time = fts(13)
tt.attacks.list[1].max_count = 3
tt.attacks.list[1].max_range = 320
tt.attacks.list[1].min_range = 76.8
tt.attacks.list[2] = CC("custom_attack")
tt.attacks.list[2].animation = "attack"
tt.attacks.list[2].hit_time = fts(13)
tt.attacks.list[2].max_count = 10
tt.attacks.list[2].max_range = 96
tt.attacks.list[2].min_range = 0
tt.attacks.list[3] = CC("mod_attack")
tt.attacks.list[3].animation = "attack_sand"
tt.attacks.list[3].chance = 0.3
tt.attacks.list[3].max_count = 3
tt.attacks.list[3].max_range = 192
tt.attacks.list[3].mod = "mod_efreeti"
tt.attacks.list[3].shoot_time = fts(19)
tt.attacks.list[4] = CC("spawn_attack")
tt.attacks.list[4].animation = "attack"
tt.attacks.list[4].coords = {vec_2(816, 430), vec_2(415, 490), vec_2(270, 340), vec_2(690, 290)}
tt.attacks.list[4].entity = "enemy_efreeti_small"
tt.attacks.list[4].health_threshold = 3000
tt.attacks.list[4].max_count = 2
tt.attacks.list[4].spawn_time = fts(13)
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(50, 0)
tt.health.dead_lifetime = fts(200)
tt.health.hp_max = 9000
tt.health_bar.offset = vec_2(0, ady(195))
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.fn = scripts.eb_efreeti.get_info
tt.info.portrait = "kr2_info_portraits_enemies_0015"
tt.main_script.insert = scripts.eb_efreeti.insert
tt.main_script.update = scripts.eb_efreeti.update
tt.motion.max_speed = 0.375 * FPS
tt.render.sprites[1] = CC("sprite")
tt.render.sprites[1].anchor.y = anchor_y
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
tt.render.sprites[1].loop_forced = true
tt.render.sprites[1].prefix = "eb_efreeti_legs"
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].anchor.y = anchor_y
tt.render.sprites[2].angles = {}
tt.render.sprites[2].angles.walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
tt.render.sprites[2].prefix = "eb_efreeti"
tt.render.sprites[3] = CC("sprite")
tt.render.sprites[3].anchor.y = anchor_y
tt.render.sprites[3].angles = {}
tt.render.sprites[3].angles.walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
tt.render.sprites[3].loop_forced = true
tt.render.sprites[3].prefix = "eb_efreeti_belt"
tt.tween.props[1].keys = {{0, 0}, {1.5, 255}}
tt.tween.props[2] = CC("tween_prop")
tt.tween.props[2].keys = {{0, 0}, {1.5, 255}}
tt.tween.props[2].sprite_id = 2
tt.tween.props[3] = CC("tween_prop")
tt.tween.props[3].keys = {{0, 0}, {1.5, 255}}
tt.tween.props[3].sprite_id = 3
tt.tween.remove = false
tt.ui.click_rect = r(-40, -5, 80, 160)
tt.unit.hide_after_death = true
tt.unit.hit_offset = vec_2(0, 103)
tt.unit.marker_hidden = true
tt.unit.mod_offset = vec_2(0, ady(104))
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = F_ALL
tt.vis.bans_in_battlefield = bor(F_SKELETON)
tt.sound_events.insert = "MusicBossFight"
tt.sound_events.laugh = "BossEfreetiLaugh"
tt.sound_events.death = "BossEfreetiDeath"
tt.sound_events.desintegrate = "BossEfreetiSnap"
tt.sound_events.polymorph = "BossEfreetiSnap"
tt.sound_events.spawn = "BossEfreetiSnap"
tt.sound_events.sand = "BossEfreetiClap"

tt = RT("mod_efreeti", "modifier")
AC(tt, "render")
tt.main_script.update = scripts.mod_tower_block.update
tt.modifier.duration = 10
tt.modifier.hide_tower = true
tt.render.sprites[1].anchor.y = 0.17
tt.render.sprites[1].draw_order = 10
tt.render.sprites[1].name = "start"
tt.render.sprites[1].prefix = "efreeti_sandblock_tower"
tt.sound_events.finish = "BossEfreetiTowerReleased"

tt = RT("eb_gorilla", "boss")
AC(tt, "melee", "attacks", "idle_flip")
anchor_y = 0.21
image_y = 172
tt.jump_down_advance_nodes = 10
tt.nodes_limit = 30
tt.on_tower_time = 9
tt.attacks.list[1] = CC("spawn_attack")
tt.attacks.list[1].animation = "call"
tt.attacks.list[1].cooldown = 8
tt.attacks.list[1].entity = "gorilla_small_liana"
tt.attacks.list[1].max_count = 8
tt.attacks.list[1].sound = "BossMonkeyChestPounding"
tt.attacks.list[1].spawn_node_ranges = {{{62, 113}, {130, 150}}, {{60, 105}, {120, 140}}}
tt.attacks.list[2] = CC("custom_attack")
tt.attacks.list[2].cooldown = 10
tt.attacks.list[2].points = 500
tt.attacks.list[2].sound = "EnemyHealing"
tt.attacks.list[3] = CC("bullet_attack")
tt.attacks.list[3].animation = "throw_barrel"
tt.attacks.list[3].bullet = "gorilla_boss_barrel"
tt.attacks.list[3].bullet_start_offset = {vec_2(60, 70)}
tt.attacks.list[3].cooldown = 2
tt.attacks.list[3].max_range = 448
tt.attacks.list[3].min_range = 50
tt.attacks.list[3].shoot_time = fts(9)
tt.attacks.list[3].vis_bans = bor(F_FLYING, F_ENEMY)
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(50, 0)
tt.health.dead_lifetime = fts(300)
tt.health.hp_max = 8000
tt.health_bar.offset = vec_2(0, ady(160))
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.idle_flip.chance = 1
tt.info.portrait = "kr2_info_portraits_enemies_0039"
tt.main_script.insert = scripts.eb_gorilla.insert
tt.main_script.update = scripts.eb_gorilla.update
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].count = 10
tt.melee.attacks[1].damage_max = 500
tt.melee.attacks[1].damage_min = 200
tt.melee.attacks[1].damage_radius = 44.800000000000004
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].hit_decal = "decal_ground_hit"
tt.melee.attacks[1].hit_fx = "fx_ground_hit"
tt.melee.attacks[1].hit_offset = vec_2(50, 0)
tt.melee.attacks[1].hit_time = fts(17)
tt.melee.attacks[1].sound = "BossMonkeySmashGround"
tt.motion.max_speed = 0.534 * FPS
tt.render.sprites[1] = CC("sprite")
tt.render.sprites[1].anchor.y = anchor_y
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
tt.render.sprites[1].prefix = "eb_gorilla"
tt.sound_events.death = "BossMonkeyDeath"
tt.sound_events.insert = "MusicBossFight"
tt.sound_events.jump_to_tower = "BossMonkeyJumpToTotem"
tt.sound_events.drop_from_sky = "BossMonkeyFallSpawn"
tt.unit.hit_offset = vec_2(0, 45)
tt.unit.marker_hidden = true
tt.unit.mod_offset = vec_2(0, ady(73))
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_SKELETON, F_BLOOD)

tt = RT("fx_gorilla_boss_heal", "fx")
tt.render.sprites[1].name = "fx_gorilla_boss_heal"
tt.render.sprites[1].anchor.y = 0.21

tt = RT("fx_gorilla_boss_jump_smoke", "fx")
tt.render.sprites[1].name = "fx_gorilla_boss_jump_smoke"
tt.render.sprites[1].anchor.y = 0.12

tt = RT("gorilla_boss_barrel", "bomb")
tt.bullet.flight_time_base = fts(30)
tt.bullet.flight_time_factor = fts(0.025)
tt.bullet.g = -0.85 / (fts(1) * fts(1))
tt.bullet.warp_time = 2
tt.bullet.damage_min = 100
tt.bullet.damage_max = 150
tt.bullet.damage_radius = 51.2
tt.bullet.damage_bans = F_ENEMY
tt.bullet.damage_decay_random = true
tt.bullet.pop = nil
tt.render.sprites[1].name = "CanibalBoos_Proy"
tt.main_script.insert = scripts.enemy_bomb.insert
tt.main_script.update = scripts.enemy_bomb.update

tt = RT("enemy_gorilla_small", "enemy")
AC(tt, "melee")
anchor_y = 0.21
image_y = 68
tt.enemy.gold = 50
tt.enemy.lives_cost = 2
tt.enemy.melee_slot = vec_2(26, 0)
tt.health.hp_max = 1200
tt.health_bar.offset = vec_2(0, ady(64))
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.info.portrait = "kr2_info_portraits_enemies_0038"
tt.main_script.insert = scripts.enemy_gorilla_small.insert
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_max = 100
tt.melee.attacks[1].damage_min = 50
tt.melee.attacks[1].hit_time = fts(12)
tt.motion.max_speed = 1.067 * FPS
tt.render.sprites[1].anchor.y = anchor_y
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].prefix = "enemy_gorilla_small"
tt.render.sprites[1].angles_flip_vertical = {
	walk = true
}
tt.unit.hit_offset = vec_2(0, 14)
tt.unit.marker_offset = vec_2(0, ady(13))
tt.unit.mod_offset = vec_2(0, ady(28))
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_MEDIUM
tt.sound_events.death = "DeathBig"

tt = RT("gorilla_small_liana", "decal_scripted")
AC(tt, "sound_events")
tt.main_script.update = scripts.gorilla_small_liana.update
tt.render.sprites[1].flip_x = true
tt.render.sprites[1].name = "gorilla_small_liana"
tt.spawn_name = "gorilla_small_falling"
tt.spawn_offset = {vec_2(-130, 38), vec_2(130, 38)}
tt.spawn_time = fts(8)
tt.sound_events.insert = "BossMonkeyMonkeysScreams"

tt = RT("gorilla_small_falling", "bomb")
tt.render.sprites[1].name = "CanibalBoos_Offspring_0030"
tt.bullet.flight_time = fts(27)
tt.bullet.vis_bans = F_ALL
tt.bullet.hit_fx = "enemy_gorilla_small"
tt.bullet.hit_decal = nil
tt.bullet.pop = nil
tt.bullet.hide_radius = nil
tt.bullet.rotation_speed = nil
tt.sound_events.insert = nil
tt.sound_events.hit = nil
tt.sound_events.hit_water = nil

tt = RT("eb_umbra", "boss")
AC(tt, "melee", "attacks")
anchor_y = 0.18
image_y = 176
tt.attacks.list[1] = CC("spawn_attack")
tt.attacks.list[1].animation = "open_portals"
tt.attacks.list[1].cooldowns = {}
tt.attacks.list[1].cooldowns.at_home = {3, 3, 1, 1, 0, 0, 0, 2, 2, 2}
tt.attacks.list[1].cooldowns.on_battlefield = {0, 0, 0, 0, 3, 3, 3, 3, 3, 3}
tt.attacks.list[1].entity = "umbra_portal"
tt.attacks.list[1].nodes_left = {{np(1, 1, 53), np(2, 1, 53)}, {np(1, 1, 85), np(2, 1, 85)}}
tt.attacks.list[1].nodes_right = {{np(3, 1, 26), np(4, 1, 24)}, {np(3, 1, 68), np(4, 1, 69)}}
tt.attacks.list[1].count_min = 3
tt.attacks.list[1].add_per_missing_piece = 0.4
tt.attacks.list[2] = CC("custom_attack")
tt.attacks.list[2].cooldowns = {}
tt.attacks.list[2].cooldowns.at_home = {7, 7, 7, 7, 8, 8, 8, 8, 8, 8}
tt.attacks.list[2].cooldowns.on_battlefield = {6, 6, 6, 6, 8, 8, 8, 8, 8, 8}
tt.attacks.list[2].max_side_jumps = 3
tt.attacks.list[2].nodes_battlefield = {np(5, 1, 48), np(2, 1, 69), np(3, 1, 51)}
tt.attacks.list[3] = CC("bullet_attack")
tt.attacks.list[3].animation = "eyes"
tt.attacks.list[3].bullet = "ray_umbra"
tt.attacks.list[3].bullet_start_offset = {vec_2(-9, ady(109)), vec_2(9, ady(109))}
tt.attacks.list[3].cooldown = 2.5
tt.attacks.list[3].max_range = 192
tt.attacks.list[3].shoot_time = fts(17)
tt.attacks.list[3].vis_bans = bor(F_FLYING, F_ENEMY)
tt.attacks.list[3].sound = "FrontiersFinalBossRay"
tt.attacks.list[4] = table.deepclone(tt.attacks.list[3])
tt.attacks.list[4].inner_towers = {"3", "4", "5", "8", "11", "13"}
tt.attacks.list[4].lower_towers = {"7", "9", "15", "16"}
tt.attacks.list[4].cooldowns = {}
tt.attacks.list[4].cooldowns.at_home = {2, 2, 0, 0, 1, 1, 1, 0, 0, 0}
tt.attacks.list[4].cooldowns.on_battlefield = {1, 2, 2, 2, 0, 0, 0, 0, 0, 0}
tt.attacks.list[4].bullet = "ray_umbra_tower"
tt.attacks.list[4].sound = "FrontiersFinalBossRayTower"
tt.attacks.list[5] = CC("spawn_attack")
tt.attacks.list[5].entity = "enemy_umbra_piece_flying"
tt.attacks.list[5].payload_entity = "enemy_umbra_piece"
tt.attacks.list[5].start_offset_x = {-20, 20}
tt.attacks.list[5].start_offset_y = {60, 80}
tt.attacks.list[5].dest_pi = {5, 6, 7, 8, 9}
tt.attacks.list[5].initial_ni = 20
tt.attacks.list[5].limit_ni = 50
tt.attacks.list[5].cooldown = 30
tt.attacks.list[5].callback_pieces = {7, 4, 2}
tt.attacks.list[5].min_pieces_to_respawn = 3
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(25, 0)
tt.health.dead_lifetime = fts(1000)
tt.health.hp_max = {7000, 9000, 9999, 11111}
tt.health_bar.offset = vec_2(0, ady(166))
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.health_bar.hidden = true
tt.info.fn = scripts.eb_umbra.get_info
tt.info.portrait = "kr2_info_portraits_enemies_0040"
tt.main_script.insert = scripts.eb_umbra.insert
tt.main_script.update = scripts.eb_umbra.update
tt.motion.max_speed = 0.534 * FPS
tt.render.sprites[1] = CC("sprite")
tt.render.sprites[1].anchor.y = anchor_y
tt.render.sprites[1].prefix = "eb_umbra"
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].prefix = "eb_umbra"
tt.render.sprites[2].name = "eyes"
tt.render.sprites[2].hidden = true
tt.render.sprites[2].anchor.y = anchor_y
tt.taunt = {}
tt.taunt.cooldown = 4
tt.taunt.format = "FINAL_BOSS_TAUNT_%04d"
tt.taunt.world = {
	shape = {
		width = 332,
		height = 110,
		border = {74, 163, 170},
		fill = {33, 37, 44},
		x = 62,
		y = 5,
		w = 265,
		h = 99,
		tail = "side-left",
		base = 42,
		length = 59,
		lean = -14
	},
	offset = vec_2(20, 2),
	size = vec_2(176, 70),
	font_size = 24,
	text_color = {94, 217, 229},
	line_height = 0.8,
	font = "body_bold",
	timed = true
}
tt.taunt.start_idx = 3
tt.taunt.end_idx = 25
tt.taunt.left_pos = vec_2(331, 677)
tt.taunt.right_pos = vec_2(696, 677)
tt.taunt.duration = 4
tt.taunt.ts = 0
tt.unit.blood_color = BLOOD_GRAY
tt.unit.hit_offset = vec_2(0, 55)
tt.unit.marker_hidden = true
tt.unit.mod_offset = vec_2(0, ady(80))
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans_at_home = bor(F_RANGED, F_SKELETON, F_MOD, F_BLOCK, F_LETHAL, F_FREEZE)
tt.vis.bans_in_battlefield = bor(F_SKELETON, F_POISON, F_LETHAL, F_FREEZE)
tt.vis.bans_in_pieces = F_ALL
tt.vis.bans = tt.vis.bans_at_home

tt = RT("ray_umbra", "bullet")
tt.image_width = 190
tt.main_script.update = scripts.ray_enemy.update
tt.render.sprites[1].name = "ray_umbra"
tt.render.sprites[1].loop = false
tt.render.sprites[1].anchor = vec_2(0, 0.5)
tt.bullet.damage_type = DAMAGE_TRUE
tt.bullet.damage_min = 100
tt.bullet.damage_max = 150
tt.bullet.damage_radius = 64
tt.bullet.max_track_distance = 50
tt.bullet.vis_bans = bor(F_ENEMY, F_FLYING)
tt.bullet.hit_time = fts(7)
tt.bullet.hit_fx = "fx_ray_umbra_explosion"

tt = RT("ray_umbra_tower", "ray_umbra")
tt.bullet.damage_radius = 0
tt.bullet.damage_type = DAMAGE_NONE
tt.bullet.hit_fx = nil
tt.bullet.mod = "mod_umbra"

tt = RT("fx_ray_umbra_explosion", "fx")
tt.render.sprites[1].name = "ray_umbra_explosion"

tt = RT("fx_ray_umbra_explosion_smoke", "fx")
tt.render.sprites[1].name = "ray_umbra_explosion_smoke"

tt = RT("fx_umbra_death_blast", "fx")
tt.render.sprites[1].prefix = "umbra_death_blast"
tt.render.sprites[1].name = "short"
tt.render.sprites[1].anchor.y = 0.18

tt = RT("mod_umbra", "modifier")
AC(tt, "render")
tt.main_script.update = scripts.mod_tower_remove.update
tt.modifier.hide_time = fts(22)
tt.render.sprites[1].anchor.y = 0.19
tt.render.sprites[1].z = Z_OBJECTS + 1
tt.render.sprites[1].name = "umbra_tower_remove"

tt = RT("umbra_portal", "decal_scripted")
AC(tt, "spawner")
tt.main_script.update = scripts.umbra_portal.update
tt.render.sprites[1].prefix = "umbra_portal"
tt.render.sprites[1].z = Z_DECALS
tt.spawner.cycle_time = fts(6)
tt.spawner.entity = "enemy_umbra_minion"
tt.spawner.animation_start = "start"
tt.spawner.animation_loop = "loop"
tt.spawner.animation_end = "end"
tt.spawner.ni_var = 3
tt.spawner.spawn_fx = "fx_umbra_minion_spawn"

tt = RT("fx_umbra_minion_spawn", "fx")
tt.render.sprites[1].name = "umbra_minion_spawn"
tt.render.sprites[1].anchor.y = 0.19

tt = RT("enemy_umbra_minion", "enemy")
AC(tt, "melee")
anchor_y = 0.19
image_y = 66
tt.enemy.gold = 6
tt.enemy.melee_slot = vec_2(26, 0)
tt.health.hp_max = 430
tt.health_bar.offset = vec_2(0, ady(62))
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.info.portrait = "kr2_info_portraits_enemies_0055"
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_max = 170
tt.melee.attacks[1].damage_min = 120
tt.melee.attacks[1].hit_time = fts(12)
tt.motion.max_speed = 0.967 * FPS
tt.render.sprites[1].anchor.y = anchor_y
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].prefix = "enemy_umbra_minion"
tt.sound_events.death = "DeathPuff"
tt.unit.can_explode = false
tt.unit.blood_color = BLOOD_GRAY
tt.unit.hit_offset = vec_2(0, 16)
tt.unit.marker_offset = vec_2(0, ady(13))
tt.unit.mod_offset = vec_2(0, ady(30))
tt.unit.show_blood_pool = false
tt.unit.hide_after_death = true
tt.unit.size = UNIT_SIZE_MEDIUM
tt.vis.bans = bor(F_SKELETON)

tt = RT("enemy_umbra_piece", "enemy")
AC(tt, "melee")
anchor_y = 0.21
image_y = 70
tt.enemy.gold = 90
tt.enemy.melee_slot = vec_2(30, 0)
tt.health.hp_max = 1000
tt.health_bar.offset = vec_2(0, ady(59))
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.info.portrait = "kr2_info_portraits_enemies_0056"
tt.main_script.update = scripts.enemy_umbra_piece.update
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_max = 50
tt.melee.attacks[1].damage_min = 30
tt.melee.attacks[1].hit_time = fts(12)
tt.motion.max_speed = 1.067 * FPS
tt.motion.max_speed_called = 6.656000000000001 * FPS
tt.render.sprites[1].anchor.y = anchor_y
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].prefix = "enemy_umbra_piece"
tt.sound_events.death = "DeathPuff"
tt.sound_events.raise = "FrontiersFinalBossPiecesRespawn"
tt.ui.click_rect = r(-20, -5, 40, 50)
tt.unit.blood_color = BLOOD_GRAY
tt.unit.can_explode = false
tt.unit.hit_offset = vec_2(0, 24)
tt.unit.marker_offset = vec_2(0, ady(14))
tt.unit.mod_offset = vec_2(0, ady(33))
tt.unit.show_blood_pool = false
tt.unit.hide_after_death = true
tt.unit.size = UNIT_SIZE_MEDIUM
tt.vis.bans = F_ALL
tt.vis.bans_walking = bor(F_SKELETON, F_EAT, F_POISON, F_TWISTER, F_POLYMORPH, F_TELEPORT)
-- 对象特殊，使用 BOSS 标签做保护
tt.vis.flags = bor(tt.vis.flags, F_BOSS)
tt.piece_respawn_delay = fts(35) + 3
tt.piece_respawn_delay_repeating = fts(35)

tt = RT("enemy_umbra_piece_flying", "bomb")
tt.render.sprites[1].name = "enemy_umbra_piece_flying"
tt.render.sprites[1].animated = true
tt.render.sprites[1].loop = false
tt.bullet.flight_time = fts(20)
tt.bullet.vis_bans = F_ALL
tt.bullet.hit_fx = nil
tt.bullet.hit_decal = nil
tt.bullet.pop = nil
tt.bullet.rotation_speed = nil
tt.bullet.hide_radius = nil
tt.bullet.align_with_trajectory = true
tt.sound_events.insert = nil
tt.sound_events.hit = nil
tt.sound_events.hit_water = nil

tt = RT("fx_umbra_white_circle", "decal_tween")
tt.render.sprites[1].name = "white_explosion"
tt.render.sprites[1].animated = false
tt.render.sprites[1].loop = false
tt.render.sprites[1].z = Z_GUI - 2
tt.tween.remove = false
tt.tween.props[1].name = "scale"
tt.tween.props[1].keys = {{0, vec_2(0.3, 0.3)}, {0.6, vec_2(20, 20)}}

tt = RT("umbra_crystals", "decal_scripted")
tt.render.sprites[1].prefix = "umbra_crystals"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].loop = false
tt.render.sprites[1].z = Z_OBJECTS - 1
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].name = "umbra_crystals_crack1"
tt.render.sprites[2].hidden = true
tt.render.sprites[2].loop = false
tt.render.sprites[3] = table.deepclone(tt.render.sprites[2])
tt.render.sprites[3].name = "umbra_crystals_crack2"
tt.render.sprites[4] = table.deepclone(tt.render.sprites[2])
tt.render.sprites[4].name = "umbra_crystals_crack3"
tt.main_script.update = scripts.decal_umbra_crystals.update

tt = RT("umbra_crystals_broken", "decal")
tt.render.sprites[1].name = "finalBoss_spawn_0108"
tt.render.sprites[1].animated = false

tt = RT("umbra_crystals_piece", "decal_tween")
tt.render.sprites[1].name = "umbra_crystals_piece"
tt.render.sprites[1].loop = false
tt.tween.props[1].name = "alpha"
tt.tween.props[1].keys = {{0, 255}, {fts(21), 255}, {fts(21) + 1, 0}}

tt = RT("umbra_guy", "decal_scripted")
AC(tt, "attacks")
tt.main_script.update = scripts.umbra_guy.update
tt.render.sprites[1].prefix = "umbra_guy"
tt.attacks.list[1] = CC("bullet_attack")
tt.attacks.list[1].bullet = "ray_umbra_guy"
tt.attacks.list[1].cooldown = 40
tt.attacks.list[1].vis_bans = bor(F_FLYING, F_ENEMY)
tt.attacks.list[1].shoot_time = fts(19)
tt.attacks.list[1].max_range = 300.16
tt.attacks.list[1].bullet_start_offset = vec_2(-17, 41)
tt.taunt = {}
tt.taunt.cooldown = 20
tt.taunt.format = "FINAL_BOSS_GUY_TAUNT_%04d"
tt.taunt.normal_idx = {3, 25}
tt.taunt.attack_idx = {30, 34}
tt.taunt.lost_life_idx = {26, 29}
tt.taunt.normal_pos = vec_2(579, 655)
tt.taunt.death_pos = vec_2(656, 610)
tt.taunt.duration = 4
tt.taunt.attack_duration = 1.25
tt.taunt.world = {
	shape = {
		width = 295,
		height = 141,
		border = {198, 89, 60},
		fill = {33, 37, 44},
		x = 26,
		y = 4,
		w = 263,
		h = 100,
		tail = "bottom",
		base = 58,
		length = 33,
		lean = -16
	},
	offset = vec_2(7, 15),
	size = vec_2(168, 60),
	font_size = 20,
	text_color = {255, 145, 114},
	line_height = 0.8,
	font = "body_bold",
	timed = true
}
tt.taunt.ts = 0

tt = RT("umbra_guy_force_field", "decal_tween")
tt.render.sprites[1].name = "finalBoss_guy_forceShield_0013"
tt.render.sprites[1].animated = false
tt.tween.remove = false
tt.tween.props[1].name = "scale"
tt.tween.props[1].keys = {{0, vec_2(1, 1)}, {0.25, vec_2(0.92, 0.92)}, {0.5, vec_2(1, 1)}}
tt.tween.props[1].loop = true

tt = RT("ray_umbra_guy", "bullet")
tt.image_width = 238
tt.main_script.update = scripts.ray_enemy.update
tt.render.sprites[1].name = "ray_umbra_guy"
tt.render.sprites[1].loop = false
tt.render.sprites[1].anchor = vec_2(0, 0.5)
tt.bullet.damage_type = DAMAGE_TRUE
tt.bullet.damage_min = 200
tt.bullet.damage_max = 400
tt.bullet.damage_radius = 60.160000000000004
tt.bullet.max_track_distance = 50
tt.bullet.vis_bans = bor(F_ENEMY, F_FLYING)
tt.bullet.hit_time = fts(7)
tt.bullet.hit_fx = "fx_ray_umbra_guy_explosion"
tt.sound_events.insert = "TeslaAttack"

tt = RT("fx_ray_umbra_guy_explosion", "fx")
tt.render.sprites[1].name = "ray_umbra_guy_explosion"

tt = RT("eb_leviathan", "boss")
AC(tt, "attacks")
anchor_y = 0.15254237288135594
image_y = 118
tt.attacks.list[1] = CC("custom_attack")
tt.attacks.list[1].cooldown = 12
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(50, 0)
tt.health.dead_lifetime = fts(200)
tt.health.hp_max = 8500
tt.health_bar.offset = vec_2(0, ady(120))
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.fn = scripts.eb_leviathan.get_info
tt.info.portrait = "kr2_info_portraits_enemies_0060"
tt.main_script.insert = scripts.eb_leviathan.insert
tt.main_script.update = scripts.eb_leviathan.update
tt.motion.max_speed = 0.384 * FPS
tt.render.sprites[1] = CC("sprite")
tt.render.sprites[1].anchor.y = anchor_y
tt.render.sprites[1].prefix = "eb_leviathan_water"
tt.render.sprites[1].name = "spawn"
tt.render.sprites[1].loop_forced = true
tt.render.sprites[1].hidden = true
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].anchor.y = anchor_y
tt.render.sprites[2].prefix = "eb_leviathan"
tt.render.sprites[2].name = "spawn"
tt.ui.click_rect = r(-50, 0, 100, 80)
tt.unit.blood_color = BLOOD_GREEN
tt.unit.hide_after_death = true
tt.unit.hit_offset = vec_2(0, ady(47))
tt.unit.marker_hidden = true
tt.unit.mod_offset = vec_2(0, ady(65))
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.unit.hit_rect = r(-58, 0, 116, 78)
tt.vis.bans = F_ALL
tt.vis.bans_in_battlefield = bor(F_STUN, F_BLOOD, F_DRILL, F_LETHAL, F_SKELETON, F_POLYMORPH, F_TELEPORT, F_BLOCK)
tt.sound_events.spawn = "RTBossSpawn"
tt.sound_events.death = "RTBossDeath"

tt = RT("leviathan_head", "decal")
tt.render.sprites[1].prefix = "leviathan_head"
tt.render.sprites[1].name = "show"
tt.render.sprites[1].anchor.y = 0.4830508474576271

tt = RT("leviathan_tentacle", "decal_scripted")
tt.render.sprites[1].prefix = "leviathan_tentacle"
tt.render.sprites[1].name = "show"
tt.render.sprites[1].anchor.y = 0.23076923076923078
tt.main_script.update = scripts.leviathan_tentacle.update
tt.tower_bans = {"tower_mech"}
tt.range = 50
tt.search_off_x = 90
tt.duration = 8

tt = RT("fx_leviathan_incoming", "decal_tween")
tt.tween.props[1].name = "alpha"
tt.tween.props[1].keys = {{0, 0}, {1, 255}, {3, 255}}
tt.tween.props[2] = CC("tween_prop")
tt.tween.props[2].name = "scale"
tt.tween.props[2].keys = {{0, vec_2(0.35, 0.35)}, {3, vec_2(1, 1)}}
tt.render.sprites[1].name = "fx_leviathan_bubbles"
tt.render.sprites[1].z = Z_DECALS + 2
tt.render.sprites[1].anchor.y = 0.15254237288135594

tt = RT("eb_dracula", "boss")
tt.world = {
	shape = {
		width = 278,
		height = 141,
		border = {198, 56, 74},
		fill = {33, 37, 44},
		x = 7,
		y = 36,
		w = 264,
		h = 99,
		tail = "top",
		base = 166,
		length = 32,
		lean = -14
	},
	offset = vec_2(0, -9),
	size = vec_2(172, 62),
	font_size = 20,
	text_color = {255, 114, 114},
	line_height = i18n:cjk(0.8, nil, 1.1, 0.7),
	font = "body_bold",
	timed = true
}
AC(tt, "melee")
image_y = 80
anchor_y = 0.1375
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(15, 0)
tt.health.dead_lifetime = fts(1000)
tt.health.hp_max = 8475
tt.health_bar.offset = vec_2(0, 60)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.info.portrait = "kr2_info_portraits_enemies_0067"
tt.main_script.insert = scripts.eb_dracula.insert
tt.main_script.update = scripts.eb_dracula.update
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_max = 200
tt.melee.attacks[1].damage_min = 150
tt.melee.attacks[1].hit_time = fts(19)
tt.melee.attacks[2] = CC("melee_attack")
tt.melee.attacks[2].mod = "mod_dracula_lifesteal"
tt.melee.attacks[2].cooldown = 5
tt.melee.attacks[2].animation = "lifesteal"
tt.melee.attacks[2].hit_time = fts(6)
tt.melee.attacks[2].fn_can = scripts.eb_dracula.can_lifesteal
tt.motion.max_speed = 0.427 * FPS
tt.motion.max_speed_bat = 2.56 * FPS
tt.motion.max_speed_default = 0.427 * FPS
tt.motion.max_speed_angry = 0.747 * FPS
tt.render.sprites[1] = CC("sprite")
tt.render.sprites[1].anchor.y = anchor_y
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
tt.render.sprites[1].prefix = "eb_dracula"
tt.ui.click_rect = r(-20, -5, 40, 65)
tt.unit.can_explode = false
tt.unit.hit_offset = vec_2(0, 33)
tt.unit.mod_offset = vec_2(0, ady(33))
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_MEDIUM
tt.vis.bans = bor(F_SKELETON)
tt.sound_events.insert = "MusicBossFight"
tt.sound_events.death = "HWBossVampireDeath"

tt = RT("mod_dracula_lifesteal", "modifier")
tt.modifier.duration = fts(50)
tt.cycle_time = fts(2)
tt.heal_hp = 25
tt.damage = 150
tt.main_script.update = scripts.mod_dracula_lifesteal.update
tt.sound_events.insert = "HWBossVampireLifesteal"

tt = RT("dracula_damage_aura", "aura")
AC(tt, "render")
tt.aura.cycle_time = fts(2)
tt.aura.duration = -1
tt.aura.radius = 128
tt.aura.dist_factor_min_radius = 38.4
tt.aura.vis_bans = bor(F_ENEMY, F_BOSS)
tt.aura.vis_flags = F_MOD
tt.aura.dps_min = 3 * FPS
tt.aura.dps_max = 18 * FPS
tt.aura.damage_type = DAMAGE_TRUE
tt.aura.hero_damage_factor = 0.5555555555555556
tt.main_script.update = scripts.dracula_damage_aura.update
tt.render.sprites[1].name = "dracula_damage_aura"
tt.render.sprites[1].anchor = vec_2(0.5289855072463768, 0.48484848484848486)
tt.render.sprites[1].z = Z_DECALS

tt = RT("eb_saurian_king", "boss")
AC(tt, "melee", "timed_attacks")
image_y = 150
anchor_y = 0.16666666666666666
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(25, 0)
tt.health.armor = 0.5
tt.health.dead_lifetime = fts(200)
tt.health.hp_max = 11000
tt.health_bar.offset = vec_2(0, 103)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.fn = scripts.eb_saurian_king.get_info
tt.info.portrait = "kr2_info_portraits_enemies_0042"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_saurian_king.update
tt.motion.max_speed = 1.494 * FPS
tt.render.sprites[1] = CC("sprite")
tt.render.sprites[1].anchor.y = anchor_y
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
tt.render.sprites[1].prefix = "eb_saurian_king"
tt.ui.click_rect = r(-35, 0, 70, 80)
tt.unit.can_explode = false
tt.unit.hit_offset = vec_2(0, 45)
tt.unit.mod_offset = vec_2(0, 45)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_SKELETON)
tt.sound_events.insert = "MusicBossFight"
tt.sound_events.death = "SaurianKingBossDeath"
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_radius = 25
tt.melee.attacks[1].hit_time = fts(6)
tt.melee.attacks[1].hit_offset = tt.enemy.melee_slot
tt.melee.attacks[1].mod = "mod_saurian_king_tongue"
tt.melee.attacks[1].sound = "SaurianKingBossTongue"
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].animations = {"hammer_start", "hammer_loop"}
tt.timed_attacks.list[1].cooldown = 5
tt.timed_attacks.list[1].damage_radius = 500
tt.timed_attacks.list[1].damage_type = DAMAGE_EXPLOSION
tt.timed_attacks.list[1].hit_times = {fts(11), fts(18)}
tt.timed_attacks.list[1].max_damage_radius = 50
tt.timed_attacks.list[1].max_damages = {10, 15, 25, 40, 65, 100, 145, 200}
tt.timed_attacks.list[1].vis_bans = bor(F_FLYING)
tt.timed_attacks.list[1].min_damages = {5, 7, 12, 20, 30, 50, 70, 100}
tt.timed_attacks.list[1].sound = "SaurianKingBossHammer"
tt.timed_attacks.list[1].vis_flags = F_RANGED
tt.timed_attacks.list[1].fx_offsets = {vec_2(48, -11), vec_2(62, 1)}

tt = RT("decal_saurian_king_hammer", "fx")
tt.render.sprites[1].name = "decal_saurian_king_hammer"
tt.render.sprites[1].z = Z_DECALS

tt = RT("mod_saurian_king_tongue", "modifier")
tt.main_script.insert = scripts.mod_saurian_king_tongue.insert
tt.modifier.damage_radius = 25
tt.modifier.damage_max = 150
tt.modifier.damage_min = 100
tt.modifier.vis_flags = F_MOD
tt.modifier.vis_bans = bor(F_ENEMY, F_FLYING)

tt = RT("eb_gnoll", "boss")
AC(tt, "melee", "timed_attacks", "auras")
tt.auras.list[1] = CC("aura_attack")
tt.auras.list[1].name = "gnoll_boss_aura"
tt.auras.list[1].cooldown = 0
tt.enemy.gold = 1
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(40, 0)
tt.health.armor = 0.6
tt.health.dead_lifetime = 50
tt.health.hp_max = 8000
tt.health_bar.offset = vec_2(0, 100)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "kr3_info_portraits_enemies_0010"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_gnoll.update
tt.motion.max_speed = 0.83 * FPS
tt.render.sprites[1].anchor = vec_2(0.5, 0.2948717948717949)
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
tt.render.sprites[1].prefix = "eb_gnoll"
tt.sound_events.death = "ElvesHyenaDeath"
tt.ui.click_rect = r(-35, 0, 70, 80)
tt.unit.can_explode = false
tt.unit.hit_offset = vec_2(0, 50)
tt.unit.mod_offset = vec_2(0, 40)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_SKELETON, F_POLYMORPH)
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_max = 90
tt.melee.attacks[1].damage_min = 70
tt.melee.attacks[1].hit_time = fts(22)
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].cooldown = {7, 7, 7, 5}
tt.timed_attacks.list[1].hit_time = fts(55)
tt.timed_attacks.list[1].animation = "specialAttack"
tt.timed_attacks.list[1].min_range = 0
tt.timed_attacks.list[1].max_range = 9e+99
tt.timed_attacks.list[1].damage_max = {180, 180, 180, 1000}
tt.timed_attacks.list[1].damage_min = 150
tt.timed_attacks.list[1].damage_max_hero = 120
tt.timed_attacks.list[1].damage_min_hero = 100
tt.timed_attacks.list[1].damage_type = bor(DAMAGE_PHYSICAL, DAMAGE_NO_DODGE)
tt.timed_attacks.list[1].vis_bans = F_FLYING
tt.timed_attacks.list[1].sound = "ElvesHyenaStomp"
tt.timed_attacks.list[2] = CC("custom_attack")
tt.timed_attacks.list[2].animation = "scream"
tt.timed_attacks.list[2].nis = {85, 135, 180}
tt.timed_attacks.list[2].wave_names = {"Boss_Path_1", "Boss_Path_2", "Boss_Path_3", "Boss_Path_4"}
tt.timed_attacks.list[2].hit_time = fts(8)
tt.timed_attacks.list[2].sound = "ElvesHyenaGrowl"

tt = RT("gnoll_boss_aura", "aura")
AC(tt, "render", "tween")
tt.aura.cycle_time = fts(5)
tt.aura.duration = -1
tt.aura.filter_source = true
tt.aura.mod = "mod_gnoll_boss"
tt.aura.radius = 150
tt.aura.track_source = true
tt.aura.vis_bans = bor(F_FRIEND)
tt.aura.vis_flags = F_MOD
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod.update
tt.render.sprites[1].name = "bossHiena_aura_base"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_DECALS
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].name = "bossHiena_aura_ring"
tt.render.sprites[2].animated = false
tt.render.sprites[2].z = Z_DECALS
tt.tween.remove = false
tt.tween.props[1].keys = {{0, 102}, {fts(9), 173}, {fts(21), 20}, {fts(30), 20}}
tt.tween.props[1].sprite_id = 2
tt.tween.props[1].loop = true
tt.tween.props[2] = CC("tween_prop")
tt.tween.props[2].keys = {{0, vec_2(0.65, 0.65)}, {fts(30), vec_2(1.57, 1.57)}}
tt.tween.props[2].name = "scale"
tt.tween.props[2].sprite_id = 2
tt.tween.props[2].loop = true

tt = RT("mod_gnoll_boss", "modifier")
AC(tt, "render")
tt.render.sprites[1].name = "bossHiena_creepFx"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_DECALS
tt.main_script.insert = scripts.mod_gnoll_boss.insert
tt.main_script.remove = scripts.mod_gnoll_boss.remove
tt.main_script.update = scripts.mod_track_target.update
tt.modifier.duration = fts(6)
tt.modifier.use_mod_offset = false
tt.extra_health_factor = 0.5
tt.inflicted_damage_factor = 1.5

tt = RT("eb_drow_queen", "boss")
AC(tt, "melee", "taunts", "tween")
tt.info.portrait = "kr3_info_portraits_enemies_0040"
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(25, 0)
tt.health.hp_max = {6000, 9000, 12000, 13500}
tt.health.hp_max_rounds = {{6000, 4000, 2000}, {9000, 6000, 3000}, {12000, 9000, 5000}, {13500, 10000, 5500}}
tt.health.on_damage = scripts.eb_drow_queen.on_damage
tt.health.dead_lifetime = 50
tt.health_bar.hidden = true
tt.health_bar.offset = vec_2(0, 49)
tt.health_bar.sort_y_offset = -2
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.main_script.update = scripts.eb_drow_queen.update
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 1.2
tt.melee.attacks[1].damage_radius = 30
tt.melee.attacks[1].damage_max = {120, 120, 120, 500}
tt.melee.attacks[1].damage_min = 120
tt.melee.attacks[1].damage_type = bor(DAMAGE_MAGICAL, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_offset = vec_2(29, 0)
tt.melee.attacks[1].hit_time = fts(24)
tt.motion.max_speed = 0.913 * FPS
tt.render.sprites[1].anchor = vec_2(0.5, 0.15384615384615385)
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk"}
tt.render.sprites[1].prefix = "s11_malicia"
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "malicia_glow_0001"
tt.render.sprites[2].anchor.y = 0.058823529411764705
tt.render.sprites[2].draw_order = 2
tt.render.sprites[2].alpha = 0
tt.render.sprites[3] = CC("sprite")
tt.render.sprites[3].animated = false
tt.render.sprites[3].name = "malicia_glow_0002"
tt.render.sprites[3].anchor.y = 0.058823529411764705
tt.render.sprites[3].draw_order = -2
tt.render.sprites[3].alpha = 0
tt.sound_events.death = "ElvesMaliciaDeath"
tt.tween.remove = false
tt.tween.disabled = true
tt.tween.props[1].keys = {{0, 255}, {fts(16), 0}}
tt.tween.props[1].disabled = true
tt.tween.props[2] = CC("tween_prop")
tt.tween.props[2].keys = {{0, 255}, {0.3, 0}}
tt.tween.props[2].sprite_id = 2
tt.tween.props[3] = table.deepclone(tt.tween.props[2])
tt.tween.props[3].sprite_id = 3
tt.ui.click_rect = r(-20, 0, 40, 50)
tt.ui.click_rect_default = r(-20, 0, 40, 50)
tt.ui.click_rect_sitting = r(20, 0, 40, 50)
tt.unit.hit_offset = vec_2(0, 17)
tt.unit.mod_offset = vec_2(0, 17)
tt.vis.flags = bor(tt.vis.flags, F_DARK_ELF)
tt.vis.bans = bor(F_BLOCK, F_RANGED, F_MOD, F_TELEPORT)
tt.fly_speed_normal = 5 * FPS
tt.fly_speed_fight = 3 * FPS
tt.fly_speed_return = 7 * FPS
tt.fly_speed_return_die = 9 * FPS
tt.fly_loop_time = 7 / FPS
tt.fly_offset_y = 26
tt.pos_fighting = vec_2(347, 396)
tt.pos_casting = vec_2(684, 404)
tt.pos_sitting = vec_2(924, 416)
tt.tower_block_sets = {{"12", "13", "14"}, {"12", "13", "14", "6"}, {"12", "13", "14", "6", "9", "5"}, {"12", "13", "14", "6", "9", "5"}}
tt.power_block_duration = {8, 8, 8, 15}
tt.taunts.sets = {
	welcome = {},
	prebattle = {},
	casting = {},
	sitting = {}
}
tt.taunts.sets.welcome.format = "EB_DROW_QUEEN_TAUNT_KIND_WELCOME_%04d"
tt.taunts.sets.welcome.start_idx = 1
tt.taunts.sets.welcome.end_idx = 2
tt.taunts.sets.prebattle.format = "EB_DROW_QUEEN_TAUNT_KIND_PREBATTLE_%04d"
tt.taunts.sets.prebattle.start_idx = 1
tt.taunts.sets.prebattle.end_idx = 3
tt.taunts.sets.casting.format = "EB_DROW_QUEEN_TAUNT_KIND_CASTING_%04d"
tt.taunts.sets.casting.start_idx = 1
tt.taunts.sets.casting.end_idx = 4
tt.taunts.sets.casting.pos = vec_2(791, 348)
tt.taunts.sets.sitting.format = "EB_DROW_QUEEN_TAUNT_KIND_SITTING_%04d"
tt.taunts.sets.sitting.start_idx = 1
tt.taunts.sets.sitting.end_idx = 5
tt.taunts.world = {
	shape = {
		width = 287,
		height = 174,
		border = {140, 93, 172},
		fill = {29, 27, 29},
		x = 6,
		y = 39,
		w = 274,
		h = 96,
		tail = "top",
		base = 216,
		length = 34,
		lean = 31
	},
	offset = vec_2(0, 1),
	size = vec_2(180, 58),
	font_size = 20,
	text_color = {233, 189, 255},
	line_height = i18n:cjk(0.8, 0.9, 1.1, 0.7)
}
tt.taunts.sets.casting.world = table.deepclone(tt.taunts.world)
tt.taunts.sets.casting.world.shape.base = 48
tt.taunts.sets.casting.world.shape.lean = -31
tt.taunts.pos = vec_2(870, 376)

tt = RT("decal_drow_queen_flying", "decal")
tt.render.sprites[1].name = "s11_malicia_teleportLoop"
tt.render.sprites[1].anchor.y = 0.35384615384615387
tt.render.sprites[1].hidden = true
tt.render.sprites[1].sort_y_offset = -24

tt = RT("decal_drow_queen_shield", "decal_scripted")
AC(tt, "tween", "health_bar", "health")
tt.health.hp = 0
tt.health_bar.hidden = true
tt.health_bar.offset = vec_2(0, 52)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.health_bar.colors = {}
tt.health_bar.colors.fg = {255, 65, 240, 255}
tt.health_bar.colors.bg = {51, 18, 53, 255}
tt.health_bar.sort_y_offset = -2
tt.health.ignore_damage = true
tt.main_script.update = scripts.decal_drow_queen_shield.update
tt.render.sprites[1].name = "s11_malicia_shield_idle"
tt.render.sprites[1].anchor.y = 0.15384615384615385
tt.render.sprites[1].offset = vec_2(-5, 0)
tt.render.sprites[1].alpha = 0
tt.render.sprites[1].sort_y_offset = -1
tt.tween.remove = false
tt.tween.disabled = true
tt.tween.props[1].name = "scale"
tt.tween.props[1].keys = {{0, vec_1(1)}, {fts(10), vec_1(1.1)}, {fts(20), vec_1(1)}}
tt.tween.props[1].loop = true
tt.tween.props[1].ignore_reverse = true
tt.tween.props[2] = CC("tween_prop")
tt.tween.props[2].keys = {{0, 0}, {fts(11), 153}}
tt.shield_hp = 0

tt = RT("fx_drow_queen_shield_break", "fx")
AC(tt, "sound_events")
tt.render.sprites[1].name = "s11_malicia_shield_break"
tt.render.sprites[1].anchor.y = 0.15384615384615385
tt.render.sprites[1].offset.x = -5
tt.sound_events.insert = "ElvesMaliciaShieldBreak"

tt = RT("fx_drow_queen_cast", "fx")
tt.render.sprites[1].name = "s11_malicia_castFx"
tt.render.sprites[1].anchor.y = 0.15384615384615385

tt = RT("mod_drow_queen_tower_block", "modifier")
AC(tt, "render", "tween")
tt.main_script.update = scripts.mod_tower_block.update
tt.modifier.duration = 8
tt.render.sprites[1].anchor.y = 0.2
tt.render.sprites[1].draw_order = 10
tt.render.sprites[1].sort_y_offset = -2
tt.render.sprites[1].name = "start"
tt.render.sprites[1].prefix = "malicia_tower_block"
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].name = "malicia_towerNet_decal"
tt.render.sprites[2].animated = false
tt.render.sprites[2].z = Z_DECALS
tt.tween.remove = false
tt.tween.props[1].keys = {{0, 255}, {fts(8), 204}, {fts(16), 255}}
tt.tween.props[1].loop = true
tt.tween.props[2] = table.deepclone(tt.tween.props[1])
tt.tween.props[2].name = "scale"
tt.tween.props[2].keys = {{0, vec_1(1)}, {fts(8), vec_1(1.015)}, {fts(16), vec_1(1)}}
tt.tween.props[3] = table.deepclone(tt.tween.props[1])
tt.tween.props[3].sprite_id = 2
tt.tween.props[4] = table.deepclone(tt.tween.props[2])
tt.tween.props[4].sprite_id = 2

tt = RT("eb_spider", "boss")
AC(tt, "ranged", "timed_attacks", "taunts")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(53, 0)
tt.health.dead_lifetime = 50
tt.health.hp_max = {12000, 15000, 19000, 21000}
tt.health.hp_max_rounds = {{12000, 9000, 6000, 3000}, {15000, 11000, 7000, 3000}, {19000, 14000, 10000, 6000}, {21000, 16000, 12000, 7000}}
tt.health.magic_armor = 0.5
tt.health_bar.offset = vec_2(0, 106)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "kr3_info_portraits_enemies_0042"
tt.main_script.update = scripts.eb_spider.update
tt.motion.max_speed = 0.83 * FPS

for i = 1, 6 do
	local s = CC("sprite")

	s.prefix = "eb_spider_layer" .. i
	s.name = "idle"
	s.anchor.y = 0.3
	s.angles = {}
	s.angles.walk = {"walkingRightLeft", "walkingDown", "walkingDown"}
	tt.render.sprites[i] = s
end

tt.sound_events.death = "ElvesFinalBossDeath"
tt.ui.click_rect = r(-40, 0, 80, 80)
tt.unit.hit_offset = vec_2(0, 38)
tt.unit.mod_offset = vec_2(0, 38)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.flags = bor(tt.vis.flags, F_DARK_ELF)
tt.vis.bans = bor(tt.vis.bans, F_STUN)
tt.taunts.world = {
	shape = {
		width = 290,
		height = 143,
		border = {132, 97, 161},
		fill = {27, 24, 30},
		x = 43,
		y = 44,
		w = 241,
		h = 94,
		tail = "side-left",
		base = 55,
		length = 39,
		lean = 35
	},
	offset = vec_2(13, -13),
	size = vec_2(158, 56),
	font_size = i18n:cjk(28, nil, 22, nil),
	text_color = {233, 189, 255},
	line_height = i18n:cjk(0.8, 0.9, 1.1, 0.7)
}
tt.taunts.duration = 2
tt.taunts.offset = vec_2(130, 120)
tt.taunts.sets = {
	intro = CC("taunt_set"),
	death = CC("taunt_set")
}
tt.taunts.sets.intro.format = "EB_SPIDER_TAUNT_KIND_OURS"
tt.taunts.sets.death.format = "EB_SPIDER_DEATH_TAUNT"
tt.ranged.attacks[1].bullet = "ray_eb_spider"
tt.ranged.attacks[1].cooldown = 0.5 + fts(29)
tt.ranged.attacks[1].animation = "attack"
tt.ranged.attacks[1].shoot_time = fts(13)
tt.ranged.attacks[1].bullet_start_offset = {vec_2(24, 101)}
tt.ranged.attacks[1].ignore_hit_offset = true
tt.timed_attacks.list[1] = table.deepclone(tt.ranged.attacks[1])
tt.timed_attacks.list[1].cooldown = {7, 7, 6}
tt.timed_attacks.list[1].min_range = 30
tt.timed_attacks.list[1].max_range = 225
tt.timed_attacks.list[2] = CC("custom_attack")
tt.timed_attacks.list[2].cooldown = {8, 8, 7}
tt.timed_attacks.list[2].animation = "blockTower"
tt.timed_attacks.list[2].hit_time = fts(13)
tt.timed_attacks.list[2].power_block_duration = 5
tt.timed_attacks.list[2].hit_sound = "ElvesFinalBossCastSpell"
tt.timed_attacks.list[2].tower_count = {1, 2, 3, 3}
tt.timed_attacks.list[2].mod = "mod_eb_spider_tower_block"
tt.timed_attacks.list[3] = CC("bullet_attack")
tt.timed_attacks.list[3].bullet = "ray_eb_spider_tower"
tt.timed_attacks.list[3].max_range = 200
tt.timed_attacks.list[3].excluded_templates = {"tower_drow"}
tt.timed_attacks.list[3].shoot_time = fts(8)
tt.timed_attacks.list[3].animations = {"shootTower_start", "shootTower_loop", "shootTower_end"}
tt.timed_attacks.list[3].sound = "ElvesFinalBossSpiderSuperrayCharge"
tt.timed_attacks.list[3].bullet_start_offset = {vec_2(19, 42)}

tt = RT("ray_eb_spider", "bullet")
tt.bullet.damage_max = 120
tt.bullet.damage_min = 80
tt.bullet.damage_radius = 45
tt.bullet.damage_type = bor(DAMAGE_TRUE, DAMAGE_NO_DODGE)
tt.bullet.hit_fx = "fx_ray_eb_spider_explosion"
tt.bullet.hit_time = fts(5)
tt.bullet.ignore_hit_offset = true
tt.bullet.vis_bans = bor(F_ENEMY)
tt.image_width = 248
tt.main_script.update = scripts.ray_enemy.update
tt.render.sprites[1].anchor = vec_2(0, 0.5)
tt.render.sprites[1].loop = false
tt.render.sprites[1].name = "ray_eb_spider"
tt.sound_events.insert = "ElvesFinalBosskillray"

tt = RT("ray_eb_spider_tower", "ray_eb_spider")
tt.bullet.damage_radius = 0
tt.bullet.damage_type = DAMAGE_NONE
tt.bullet.hit_fx = nil
tt.bullet.mod = "mod_eb_spider_tower_remove"
tt.image_width = 230
tt.render.sprites[1].name = "ray_eb_spider_tower"
tt.sound_events.insert = "ElvesFinalBossSpiderSuperrayDischarge"

tt = RT("mod_eb_spider_tower_block", "mod_drow_queen_tower_block")
tt.modifier.duration = 5
tt.render.sprites[1].prefix = "eb_spider_tower_block"
tt.render.sprites[2].name = "spiderQueen_towerNet_decal"

tt = RT("mod_eb_spider_tower_remove", "modifier")
AC(tt, "render", "tween")
tt.main_script.update = scripts.mod_tower_remove.update
tt.modifier.hide_time = fts(27)
tt.render.sprites[1].name = "mod_eb_spider_tower_remove_explosion"
tt.render.sprites[1].anchor.y = 0.375
tt.render.sprites[1].z = Z_OBJECTS + 1
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].name = "spiderQueen_towerExplosion_ring"
tt.render.sprites[2].animated = false
tt.render.sprites[2].z = Z_DECALS
tt.tween.remove = false
tt.tween.props[1].keys = {{fts(23), 0}, {fts(24), 255}, {fts(28), 255}, {fts(35), 0}}
tt.tween.props[1].sprite_id = 2
tt.tween.props[2] = CC("tween_prop")
tt.tween.props[2].name = "scale"
tt.tween.props[2].keys = {{fts(24), vec_1(0.24)}, {fts(28), vec_1(1)}, {fts(35), vec_1(1.2)}}
tt.tween.props[2].sprite_id = 2

tt = RT("fx_ray_eb_spider_explosion", "fx")
tt.render.sprites[1].name = "fx_ray_eb_spider_explosion"
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].name = "fx_ray_eb_spider_decal"
tt.render.sprites[2].loop = false
tt.render.sprites[2].z = Z_DECALS

tt = RT("fx_eb_spider_spawn", "decal_tween")
tt.render.sprites[1].name = "fx_eb_spider_spawn"
tt.render.sprites[1].offset.y = 43
tt.tween.disabled = true
tt.tween.props[1].keys = {{fts(0), 255}, {fts(5), 0}}

tt = RT("fx_eb_spider_jump_smoke", "fx")
tt.render.sprites[1].name = "fx_eb_spider_jump_smoke"
tt.render.sprites[1].anchor.y = 0.12

tt = RT("decal_shadow_eb_spider", "decal_tween")
tt.render.sprites[1].name = "spiderQueen_shadow"
tt.render.sprites[1].animated = false
tt.render.sprites[1].anchor.y = 0.31153846153846154
tt.tween.remove = false
tt.tween.props[1].keys = {{0, 0}, {0.55, 255}, {0.6, 255}}
tt.tween.props[2] = CC("tween_prop")
tt.tween.props[2].keys = {{0, vec_1(0)}, {0.55, vec_1(1)}, {0.6, vec_1(1)}}
tt.tween.props[2].name = "scale"

tt = RT("decal_eb_spider_death_second_rays", "decal_tween")
tt.tween.remove = false

local angles = {32, -48, 118, -128}

for i = 1, 4 do
	tt.render.sprites[i] = CC("sprite")
	tt.render.sprites[i].name = "spiderQueen_deathShapes_0001"
	tt.render.sprites[i].animated = false
	tt.render.sprites[i].r = d2r(angles[i])
	tt.render.sprites[i].z = Z_OBJECTS + 1

	local d = (i - 1) * 9 + (i == 4 and 2 or 0)

	tt.tween.props[2 * i - 1] = CC("tween_prop")
	tt.tween.props[2 * i - 1].name = "scale"
	tt.tween.props[2 * i - 1].keys = {{fts(0), vec_2(1, 1.25)}, {fts(2), vec_1(0.75)}, {fts(4), vec_2(1, 1.25)}}
	tt.tween.props[2 * i - 1].sprite_id = i
	tt.tween.props[2 * i - 1].time_offset = fts(i - 1)
	tt.tween.props[2 * i - 1].loop = true
	tt.tween.props[2 * i] = CC("tween_prop")
	tt.tween.props[2 * i].name = "scale"
	tt.tween.props[2 * i].keys = {{fts(d), vec_1(0)}, {fts(d + 2), vec_1(0.4)}, {fts(d + 3), vec_1(1)}}
	tt.tween.props[2 * i].sprite_id = i
	tt.tween.props[2 * i].multiply = true
end

tt.render.sprites[5] = CC("sprite")
tt.render.sprites[5].name = "spiderQueen_deathShapes_0002"
tt.render.sprites[5].animated = false
tt.render.sprites[5].z = Z_OBJECTS + 1
tt.tween.props[9] = CC("tween_prop")
tt.tween.props[9].name = "scale"
tt.tween.props[9].keys = {{0, vec_1(0.8)}, {fts(2), vec_1(1)}, {fts(4), vec_1(0.8)}}
tt.tween.props[9].loop = true
tt.tween.props[9].sprite_id = 5

tt = RT("decal_eb_spider_death_white_circle", "decal_tween")
tt.render.sprites[1].name = "spiderQueen_deathShapes_0002"
tt.render.sprites[1].animated = false
tt.render.sprites[1].loop = false
tt.render.sprites[1].z = Z_GUI - 2
tt.tween.remove = false
tt.tween.props[1].name = "scale"
tt.tween.props[1].keys = {{0, vec_1(1.5)}, {fts(7), vec_1(60)}}

tt = RT("eb_bram", "boss")
AC(tt, "melee", "timed_attacks", "taunts")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(40, 0)
tt.health.dead_lifetime = 50
tt.health.hp_max = 11000
tt.health_bar.offset = vec_2(0, 98)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_LARGE
tt.health_bar.hidden = true
tt.info.portrait = "kr3_info_portraits_enemies_0045"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_bram.update
tt.motion.max_speed = 1 * FPS
tt.render.sprites[1].anchor = vec_2(0.5, 0.24691358024691357)
tt.render.sprites[1].prefix = "eb_bram"
tt.render.sprites[1].name = "sitting"
tt.render.sprites[1].flip_x = true
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walkingRightLeft", "walkingDown", "walkingDown"}
tt.render.sprites[1].angles_custom = {
	walk = {45, 120, 240, 315}
}
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.sound_events.death = "ElvesBossBramDeath"
tt.unit.click_rect = r(-35, 0, 70, 65)
tt.unit.hit_offset = vec_2(0, 50)
tt.unit.mod_offset = vec_2(0, 45)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_SKELETON, F_POLYMORPH, F_MOD, F_RANGED, F_TELEPORT, F_BLOCK)
tt.pos_sitting = vec_2(716, 584)
tt.nav_path.pi = 7
tt.spawn_at_nodes = {15, 40, 70}
tt.spawn_wave_names = {"Boss_Path_1", "Boss_Path_2", "Boss_Path_3", "Boss_Path_4"}
tt.melee.cooldown = 1.5
tt.melee.attacks[1].animation = "attack"
tt.melee.attacks[1].damage_max = {150, 150, 150, 250}
tt.melee.attacks[1].damage_min = {100, 100, 100, 200}
tt.melee.attacks[1].hit_time = fts(11)
tt.melee.attacks[1].shared_cooldown = true
tt.melee.attacks[1].fn_can = function(t, s, a, target)
	return band(target.vis.flags, F_HERO) ~= 0
end
tt.melee.attacks[2] = CC("melee_attack")
tt.melee.attacks[2].animation = "attack"
tt.melee.attacks[2].damage_type = bor(DAMAGE_NONE, DAMAGE_NO_DODGE)
tt.melee.attacks[2].hit_time = fts(11)
tt.melee.attacks[2].mod = "mod_bram_slap"
tt.melee.attacks[2].shared_cooldown = true
tt.melee.attacks[2].sound_hit = "ElvesBossBramSlap"
tt.melee.attacks[2].fn_can = function(t, s, a, target)
	return band(target.vis.flags, F_HERO) == 0
end
tt.melee.attacks[2].vis_flags = bor(F_BLOCK, F_EAT, F_INSTAKILL)
tt.timed_attacks.list[1] = CC("mod_attack")
tt.timed_attacks.list[1].allowed_templates = {"enemy_gnoll_burner", "enemy_gnoll_reaver"}
tt.timed_attacks.list[1].mod = "mod_bloodsydian_warlock"
tt.timed_attacks.list[1].animation = "special"
tt.timed_attacks.list[1].cast_time = fts(18)
tt.timed_attacks.list[1].hit_decal = "decal_bloodsydian_warlock"
tt.timed_attacks.list[1].cooldown = {7, 7, 7, 5}
tt.timed_attacks.list[1].max_range = 150
tt.timed_attacks.list[1].max_count = 10
tt.timed_attacks.list[1].min_count = 3
tt.timed_attacks.list[1].nodes_limit = 0
tt.timed_attacks.list[1].vis_flags = bor(F_RANGED, F_MOD)
tt.timed_attacks.list[1].sound = "ElvesBossBramGroundStomp"
tt.taunts.duration = 3.7
tt.taunts.world = {
	shape = {
		width = 287,
		height = 174,
		border = {167, 65, 65},
		fill = {27, 24, 30},
		x = 6,
		y = 39,
		w = 274,
		h = 96,
		tail = "bottom",
		base = 95,
		length = 33,
		lean = 28
	},
	offset = vec_2(0, 1),
	size = vec_2(180, 58),
	font_size = 22,
	text_color = {229, 86, 86},
	line_height = i18n:cjk(0.8, 0.9, 1.1, 0.7)
}
tt.taunts.pos = vec_2(736, 719)
tt.taunts.sets.welcome = CC("taunt_set")
tt.taunts.sets.welcome.format = "BOSS_BRAM_TAUNT_WELCOME_%04d"
tt.taunts.sets.welcome.end_idx = 2
tt.taunts.sets.sitting = CC("taunt_set")
tt.taunts.sets.sitting.format = "BOSS_BRAM_TAUNT_GENERIC_%04d"
tt.taunts.sets.sitting.end_idx = 5
tt.taunts.sets.prebattle = CC("taunt_set")
tt.taunts.sets.prebattle.format = "BOSS_BRAM_TAUNT_PREBATTLE_%04d"
tt.taunts.sets.prebattle.end_idx = 3

tt = RT("mod_bram_slap", "modifier")
tt.main_script.insert = scripts.mod_bram_slap.insert
tt.main_script.update = scripts.mod_bram_slap.update
tt.custom_anchors = {}
tt.custom_anchors.default = vec_2(0.5, 0.45)

tt = RT("eb_bajnimen", "boss")
AC(tt, "melee", "ranged", "timed_attacks")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(60, 0)
tt.health.dead_lifetime = 50
tt.health.armor = 0.2
tt.health.magic_armor = {0, 0, 0.5, 0.5}
tt.health.hp_max = 10000
tt.health.on_damage = scripts.eb_bajnimen.on_damage
tt.health_bar.offset = vec_2(-15, 145)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "kr3_info_portraits_enemies_0049"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_bajnimen.update
tt.motion.max_speed = 0.996 * FPS
tt.render.sprites[1].anchor = vec_2(0.5, 0.1336206896551724)
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
tt.render.sprites[1].prefix = "eb_bajnimen"
tt.sound_events.death = "ElvesBajNimenBossDeath"
tt.ui.click_rect = r(-35, 0, 70, 130)
tt.unit.can_explode = false
tt.unit.hit_offset = vec_2(-17, 86)
tt.unit.mod_offset = vec_2(17, 75)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_SKELETON, F_POLYMORPH)
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_max = {150, 150, 250}
tt.melee.attacks[1].damage_min = {120, 120, 200}
tt.melee.attacks[1].hit_time = fts(20)
tt.melee.attacks[1].sound = "ElvesBajNimenBossTail"
tt.melee.attacks[1].sound_args = {
	delay = fts(5)
}
tt.ranged.attacks[1].bullet = "bolt_bajnimen"
tt.ranged.attacks[1].cooldown = 1.5
tt.ranged.attacks[1].shoot_time = fts(7)
tt.ranged.attacks[1].max_range = 125
tt.ranged.attacks[1].min_range = 20
tt.ranged.attacks[1].bullet_start_offset = {vec_2(30, 135)}
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].animations = {"shadowStorm_start", "shadowStorm_loop", "shadowStorm_end"}
tt.timed_attacks.list[1].vis_bans = bor(F_ENEMY, F_BOSS)
tt.timed_attacks.list[1].vis_flags = bor(F_RANGED)
tt.timed_attacks.list[1].sound = "ElvesBajNimenBossShadowCast"
tt.timed_attacks.list[1].spread = 5
tt.timed_attacks.list[1].cooldown = 4
tt.timed_attacks.list[1].max_range = 9e+99
tt.timed_attacks.list[1].bullet = "meteor_bajnimen"
tt.timed_attacks.list[2] = CC("custom_attack")
tt.timed_attacks.list[2].animations = {"charge_start", "charge_loop", "charge_end"}
tt.timed_attacks.list[2].current_step = 1
tt.timed_attacks.list[2].active = false
tt.timed_attacks.list[2].steps = {{}, {}, {}}
tt.timed_attacks.list[2].steps[1].hp_threshold = 0.8
tt.timed_attacks.list[2].steps[1].hp_heal = 30
tt.timed_attacks.list[2].steps[2].hp_threshold = 0.5
tt.timed_attacks.list[2].steps[2].hp_heal = 40
tt.timed_attacks.list[2].steps[3].hp_threshold = 0.2
tt.timed_attacks.list[2].steps[3].hp_heal = 50
tt.timed_attacks.list[2].heal_every = fts(3)
tt.timed_attacks.list[2].duration = 3
tt.timed_attacks.list[2].sound = "ElvesBajNimenBossHeal"
tt.timed_attacks.list[2].hit_offset = vec_2(0, 40)
tt.timed_attacks.list[2].mod_offset = vec_2(0, 35)

tt = RT("meteor_bajnimen", "arrow_hero_elves_archer_ultimate")
tt.bullet.arrive_decal = "decal_bomb_crater"
tt.bullet.hit_fx = "fx_meteor_bajnimen_explosion"
tt.bullet.max_speed = 750
tt.bullet.mod = nil
tt.bullet.damage_bans = F_ENEMY
tt.bullet.damage_type = DAMAGE_PHYSICAL
tt.bullet.damage_max = {80, 80, 200}
tt.bullet.damage_min = {80, 80, 120}
tt.render.sprites[1].name = "bajnimen_boss_storm_meteor"
tt.sound_events.insert = "ElvesBajNimenBossShadowTravel"

tt = RT("fx_meteor_bajnimen_explosion", "fx")
AC(tt, "sound_events")
tt.render.sprites[1].name = "fx_meteor_bajnimen_explosion"
tt.render.sprites[1].z = Z_OBJECTS
tt.sound_events.insert = "ElvesBajNimenBossShadowImpact"

tt = RT("bolt_bajnimen", "bolt_enemy")
tt.bullet.damage_min = {72, 72, 72, 200}
tt.bullet.damage_max = {96, 96, 96, 300}
tt.bullet.hit_fx = "fx_bolt_bajnimen_hit"
tt.bullet.max_speed = 360
tt.render.sprites[1].prefix = "bolt_bajnimen"
tt.sound_events.insert = "BoltSorcererSound"

tt = RT("fx_bolt_bajnimen_hit", "fx")
AC(tt, "sound_events")
tt.sound_events.insert = "ElvesBajNimenBossRangedAttack"
tt.render.sprites[1].name = "fx_bolt_bajnimen_hit"
tt.render.sprites[1].anchor.y = 0.16666666666666666

tt = RT("eb_balrog", "boss")
AC(tt, "melee", "timed_attacks")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = vec_2(60, 0)
tt.health.dead_lifetime = 50
tt.health.hp_max = 11000
tt.health.armor = 0.7
tt.health_bar.offset = vec_2(0, 100)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_LARGE
tt.info.portrait = "kr3_info_portraits_enemies_0056"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.eb_balrog.update
tt.motion.max_speed = 0.664 * FPS
tt.render.sprites[1].anchor = vec_2(0.5, 0.13)
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walkingRightLeft", "walkingUp", "walkingDown"}
tt.render.sprites[1].prefix = "eb_balrog"
tt.sound_events.death = "ElvesBalrogDeath"
tt.ui.click_rect = r(-35, 0, 70, 80)
tt.unit.blood_color = BLOOD_ORANGE
tt.unit.can_explode = false
tt.unit.hit_offset = vec_2(0, 40)
tt.unit.mod_offset = vec_2(0, 45)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_SKELETON, F_POLYMORPH)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_max = 250
tt.melee.attacks[1].damage_min = 200
tt.melee.attacks[1].damage_radius = 45
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].count = 10
tt.melee.attacks[1].hit_time = fts(14)
tt.melee.attacks[1].hit_offset = vec_2(60, -2)
tt.melee.attacks[1].sound = "ElvesBalrogAttack"
tt.timed_attacks.list[1] = CC("bullet_attack")
tt.timed_attacks.list[1].bullet = "bullet_balrog"
tt.timed_attacks.list[1].animation = "spit"
tt.timed_attacks.list[1].cooldown = {10, 10, 10, 9}
tt.timed_attacks.list[1].shoot_time = fts(9)
tt.timed_attacks.list[1].max_range = 1e+99
tt.timed_attacks.list[1].bullet_start_offset = {vec_2(23, 82)}
tt.timed_attacks.list[1].sound = "ElvesBalrogSpit"
tt.timed_attacks.list[1].vis_bans = bor(F_ENEMY, F_FLYING)
tt.timed_attacks.list[1].vis_flag = F_RANGED

tt = E:register_t("boss_pig", "boss")
E:add_comps(tt, "melee", "auras")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(40, 0)
tt.health.armor = 0.25
tt.health.dead_lifetime = 100
tt.health.hp_max = 6400
tt.health_bar.offset = v(0, 100)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.vis.bans = bor(tt.vis.bans, F_STUN, F_FREEZE)
tt.info.portrait = "kr5_info_portraits_enemies_0010"
tt.info.portrait_boss = "boss_health_bar_icon_0001"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_pig.update
tt.motion.max_speed = 16
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "GoregrindDef"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk1", "walk2", "walk2"}
tt.ui.click_rect = r(-35, 0, 70, 80)
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 40)
tt.unit.mod_offset = v(0, 30)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
-- tt.vis.bans = bor(F_RANGED)
tt.vis.bans_jumping = bor(F_RANGED, F_BLOCK, F_MOD)
tt.vis.bans_normal = 0
tt.melee.attacks[1] = E:clone_c("area_attack")
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_max = 200
tt.melee.attacks[1].damage_min = 120
tt.melee.attacks[1].hit_time = fts(22)
tt.melee.attacks[1].damage_radius = 60
tt.melee.attacks[1].damage_type = bor(DAMAGE_PHYSICAL, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_decal = "decal_boss_pig_ground_attack"
-- tt.melee.attacks[1].hit_fx = "decal_boss_pig_attack_dust"
tt.melee.attacks[1].hit_time = fts(14)
tt.melee.attacks[1].hit_offset = v(50, 0)
tt.melee.attacks[1].sound = "Stage06BossPigAttack"
tt.aura_damage_on_fall = "aura_boss_pig_damage_on_fall"
tt.shadow = "decal_werebeast_boss_shadow"
tt.sound_jump = "Stage06BossPigJump"
tt.sound_land = "Stage06BossPigLand"
tt.sound_falling = "Stage06BossPigFalling"
tt.sound_events.death = "Stage06BossPigDeath"

tt = E:register_t("decal_boss_pig_flying", "decal")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "GoregrindFlying_asst_goregrind_flying"
tt.render.sprites[1].hidden = true
tt.render.sprites[1].z = Z_FLYING_HEROES

tt = E:register_t("decal_boss_pig_smoke", "decal_tween")
tt.render.sprites[1].prefix = "werebeast_boss_death_and_fall_dust"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].loop = false
tt.tween.props[1].keys = {{1, 255}, {2.5, 0}}

-- tt = E:register_t("decal_boss_pig_attack_dust", "decal_tween")
-- tt.render.sprites[1].animated = true
-- tt.render.sprites[1].name = "werebeast_boss_attack_dust"
-- tt.render.sprites[1].loop = false
-- tt.tween.props[1].keys = {{1, 255}, {2.5, 0}}
-- tt.render.sprites[1].scale = v(0.5, 0.5)
tt = E:register_t("decal_boss_pig_ground_fall", "decal_tween")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "werebeast_boss_decal"
tt.render.sprites[1].z = Z_DECALS
tt.tween.props[1].keys = {{0, 255}, {fts(22), 255}, {fts(22) + fts(5), 0}}

tt = E:register_t("decal_boss_pig_ground_attack", "decal_boss_pig_ground_fall")
tt.tween.props[1].keys = {{0, 255}, {fts(18), 255}, {fts(18) + fts(5), 0}}

tt = E:register_t("aura_boss_pig_damage_on_fall", "aura")
tt.aura.cycles = 1
tt.aura.cycle_time = 0.3
tt.aura.damage_min = 800
tt.aura.damage_max = 625
tt.aura.damage_type = DAMAGE_PHYSICAL
tt.aura.track_source = true
tt.aura.radius = 100
tt.aura.vis_bans = F_BOSS
tt.main_script.update = scripts.aura_apply_damage.update

tt = E:register_t("boss_corrupted_denas", "boss")
E:add_comps(tt, "melee", "timed_attacks")
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_corrupted_denas.update
tt.motion.max_speed = 16
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(40, 0)
tt.enemy.gold = 250
tt.vis.bans = bor(tt.vis.bans, F_STUN, F_FREEZE)
tt.health.armor = 0.5
tt.health.magic_armor = 0.5
tt.health.dead_lifetime = 100
tt.health.hp_max = 8000
tt.health_bar.offset = v(0, 100)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.render.sprites[1].prefix = "denas_character"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk", "walk", "walk_down"}
tt.info.portrait_boss = "boss_health_bar_icon_0002"
tt.info.portrait = "kr5_info_portraits_enemies_0027"
tt.melee.attacks[1] = E:clone_c("area_attack")
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_max = 400
tt.melee.attacks[1].damage_min = 180
tt.melee.attacks[1].hit_time = fts(17)
tt.melee.attacks[1].damage_radius = 60
tt.melee.attacks[1].damage_type = bor(DAMAGE_PHYSICAL, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_fx_offset = v(20, -20)
tt.melee.attacks[1].hit_fx = "decal_boss_corrupted_denas_hit"
tt.melee.attacks[1].sound = "Stage11BossCorruptedDenasAttack"
tt.timed_attacks.list[1] = E:clone_c("custom_attack")
tt.timed_attacks.list[1].animation = "spawn_glareling"
tt.timed_attacks.list[1].cooldown = 10
tt.timed_attacks.list[1].min_range = 60
tt.timed_attacks.list[1].max_range = 120
tt.timed_attacks.list[1].distance_between_entities = 40
tt.timed_attacks.list[1].entities_amount = 3
tt.timed_attacks.list[1].delay_between = fts(5)
tt.timed_attacks.list[1].idle_time = fts(6)
tt.timed_attacks.list[1].bullet_start_offset = v(0, 65)
tt.timed_attacks.list[1].bullet = "bullet_boss_corrupted_denas_spawn_entities"
tt.life_threshold_stun = {
	stun_duration = 5,
	life_percentage = {50, 25}
}
tt.cult_leader_template_name = "decal_stage_11_cult_leader"
tt.ui.click_rect = r(-35, 0, 70, 80)
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 40)
tt.unit.mod_offset = v(0, 30)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.sound_transform_in = "Stage11BossCorruptedDenasTransformationIn"
tt.sound_transform_out = "Stage11BossCorruptedDenasTransformationOut"

tt = E:register_t("bullet_boss_corrupted_denas_spawn_entities", "bomb")
tt.bullet.flight_time = fts(30)
tt.bullet.align_with_trajectory = false
tt.bullet.ignore_hit_offset = true
tt.bullet.pop = nil
tt.bullet.rotation_speed = nil
tt.bullet.hit_payload = "enemy_glareling"
tt.bullet.particles_name = "ps_bullet_boss_corrupted_denas_spawn_entities"
tt.sound_events.insert = "Stage11BossCorruptedDenasGlarelingSpawn"
tt.sound_events.hit = nil
tt.render.sprites[1].name = "glearling_flying"
tt.bullet.rotation_speed = 10
tt.bullet.hit_decal = nil
tt.bullet.hit_fx = nil
tt.bullet.damage_min = 0
tt.bullet.damage_max = 0
tt.bullet.g = -0.8 / (fts(1) * fts(1))
tt.main_script.update = scripts.bullet_boss_corrupted_denas_spawn_entities.update

tt = E:register_t("boss_cult_leader", "boss")
E:add_comps(tt, "melee", "glare_kr5")
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_cult_leader.update
tt.motion.max_speed = 16
tt.vis.bans = bor(tt.vis.bans, F_STUN, F_FREEZE)
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(40, 0)
tt.enemy.gold = 250
tt.health.armor = 0.9
tt.health.magic_armor = 0.9
tt.health.dead_lifetime = 100
tt.health.hp_max = 12000
tt.health_bar.offset = v(0, 100)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.render.sprites[1].prefix = "mutamydriasDef"
tt.render.sprites[1].exo = true
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.idle = {"walk", "walk", "walk"}
tt.info.portrait_boss = "boss_health_bar_icon_0003"
tt.info.portrait = "kr5_info_portraits_enemies_0040"
tt.melee.attacks[1] = E:clone_c("melee_attack")
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_max = 300
tt.melee.attacks[1].damage_min = 160
tt.melee.attacks[1].hit_time = fts(17)
tt.melee.attacks[1].damage_radius = 10
tt.melee.attacks[1].damage_type = bor(DAMAGE_PHYSICAL, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_fx_offset = v(20, -20)
tt.melee.attacks[2] = E:clone_c("area_attack")
tt.melee.attacks[2].animation = "areaattack"
tt.melee.attacks[2].cooldown = 4
tt.melee.attacks[2].damage_max = 400
tt.melee.attacks[2].damage_min = 320
tt.melee.attacks[2].hit_time = fts(17)
tt.melee.attacks[2].damage_radius = 80
tt.melee.attacks[2].damage_type = bor(DAMAGE_MAGICAL, DAMAGE_NO_DODGE)
tt.melee.attacks[2].min_count = 2
tt.melee.attacks[2].hit_fx = "fx_stage_15_boss_cult_leader_ray"
tt.melee.attacks[2].hit_decal = "decal_stage_15_boss_cult_leader_ray"
tt.melee.attacks[2].hit_decal_offset = v(80, 0)
tt.melee.attacks[2].sound = "Stage15MydriasRay"
tt.life_threshold_teleport = {
	away_duration = 8,
	life_percentage = {66.67, 33.33}
}
tt.teleport_away_duration = 8
tt.teleport_pos = {v(746, 444), v(695, 290), v(460, 350)}
tt.teleport_path = {2, 4, 3}
tt.cult_leader_template_name = "controller_stage_15_cult_leader_tower"
tt.glare_template_name = "controller_terrain_3_stage_15_glare"
tt.ui.click_rect = r(-35, 0, 70, 80)
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 40)
tt.unit.mod_offset = v(0, 30)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.sound_transform_in = "Stage11BossCorruptedDenasTransformationIn"
tt.sound_transform_out = "Stage11BossCorruptedDenasTransformationOut"
tt.sound_burrow_in = "Stage15MydriasBurrowIn"
tt.sound_burrow_out = "Stage15MydriasBurrowOut"
tt.sound_uncloak = "Stage15MydriasUncloak"
tt.block_attack = {}
tt.block_attack.delay = fts(20)
tt.block_attack.damage_min = 0
tt.block_attack.damage_max = 0
tt.block_attack.damage_type = DAMAGE_PHYSICAL
tt.block_attack.radius = 100
tt.block_attack.vis = 0
tt.block_attack.bans = bor(F_FLYING)
tt.block_attack.min_targets = 1
tt.open_armor = 0
tt.close_armor = 0.9
tt.open_magic_armor = 0
tt.close_magic_armor = 0.9
tt.time_death = 3
tt.glare_kr5.regen_hp = 50
tt.denas_ray_resistance = 0.5

tt = E:register_t("boss_navira", "boss")
E:add_comps(tt, "melee", "corruption_kr5", "tween")
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_navira.update
tt.motion.max_speed = 16
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(40, 0)
tt.enemy.gold = 250
tt.health.armor = 0
tt.health.magic_armor = 0
tt.health.dead_lifetime = 100
tt.health.hp_max = 12800
tt.health_bar.offset = v(0, 70)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_LARGE
tt.render.sprites[1].prefix = "navira_navira"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.idle = {"idle", "idle"}
tt.render.sprites[1].angles.walk = {"idle", "idle"}
tt.render.sprites[1].flip_x = true
tt.render.sprites[1].z = Z_OBJECTS_COVERS + 1
tt.info.portrait_boss = "boss_health_bar_icon_0005"
tt.info.portrait = "kr5_info_portraits_enemies_0054"
tt.melee.attacks[1] = E:clone_c("area_attack")
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_max = 350
tt.melee.attacks[1].damage_min = 192
tt.melee.attacks[1].damage_radius = 60
tt.melee.attacks[1].hit_time = fts(20)
tt.melee.attacks[1].damage_type = bor(DAMAGE_PHYSICAL, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_fx_offset = v(15, -10)
tt.melee.attacks[1].animation = "attack"
tt.ui.click_rect = r(-35, 0, 70, 80)
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 40)
tt.unit.mod_offset = v(0, 30)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_STUN, F_FREEZE)
tt.tornado_hp_trigger = {0.9, 0.6, 0.15}
tt.tornado_duration = 6
tt.tornado_speed_mult = 1.25
tt.tornado_balls_count = {3, 3, 3}
tt.tornado_aura_t = "aura_boss_navira_tornado"
tt.fire_ball_bullet_t = "bullet_stage_19_navira_fire_ball_ray"
tt.corruption_kr5.enabled = false
tt.corruption_kr5.cooldown = 10
tt.corruption_kr5.hp = 256
tt.corruption_kr5.on_corrupt = scripts.boss_navira.on_corrupt
tt.tween.remove = false
tt.tween.props[1].name = "offset"
tt.tween.props[1].interp = "sine"
tt.tween.props[1].keys = {{0, v(43, 60)}, {fts(30), v(0, 0)}}
tt.mod_heal = "mod_bullet_stage_19_navira_heal"
tt.sound_transform_in = "Stage19NaviraTornadoIn"
tt.sound_transform_out = "Stage19NaviraTornadoOut"
tt.sound_death = "Stage19NaviraDeath"

tt = E:register_t("aura_boss_navira_tornado", "aura")
tt.aura.damage_min = 15
tt.aura.damage_max = 15
tt.aura.damage_type = DAMAGE_MAGICAL
tt.aura.radius = 40
tt.aura.vis_flags = bor(F_AREA)
tt.aura.vis_bans = bor(F_FLYING, F_ENEMY)
tt.aura.cycle_time = 0.25
tt.aura.duration = 1e+99
tt.aura.track_source = true
tt.main_script.update = scripts.aura_apply_damage.update

tt = E:register_t("boss_machinist", "boss")
E:add_comps(tt, "ranged", "tween")
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_machinist.update
tt.motion.max_speed = 16
tt.enemy.lives_cost = 20
tt.enemy.gold = 250
tt.health.armor = 0
tt.health.magic_armor = 0
tt.health.dead_lifetime = 100
tt.health.hp_max = 8000
tt.health_bar.offset = v(0, 150)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_LARGE
tt.flight_height = 80
tt.render.sprites[1].prefix = "dlcdwarfbossstage02Def"
tt.render.sprites[1].exo = true
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.idle = {"run", "run"}
tt.render.sprites[1].angles.walk = {"run", "run"}
tt.render.sprites[1].z = Z_FLYING_HEROES
tt.render.sprites[1].offset = v(0, 500)
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "decal_flying_shadow"
tt.render.sprites[2].z = Z_DECALS + 1
tt.descend_duration = 2
tt.tween.remove = false
tt.tween.props[1].keys = {{0, v(0, 500)}, {tt.descend_duration, v(0, -tt.flight_height)}}
tt.tween.props[1].name = "offset"
tt.tween.props[1].interp = "sine"
tt.tween.props[2] = E:clone_c("tween_prop")
tt.tween.props[2].keys = {{0, vv(3)}, {tt.descend_duration, vv(1)}}
tt.tween.props[2].name = "scale"
tt.tween.props[2].sprite_id = 2
tt.tween.props[2].interp = "sine"
tt.tween.props[3] = E:clone_c("tween_prop")
tt.tween.props[3].keys = {{0, 0.1}, {tt.descend_duration, 255}}
tt.tween.props[3].name = "alpha"
tt.tween.props[3].sprite_id = 2
tt.tween.props[3].interp = "sine"
tt.info.portrait_boss = "boss_health_bar_icon_0006"
tt.info.portrait = "kr5_info_portraits_enemies_0086"
tt.ranged.attacks[1] = E:clone_c("bullet_attack")
tt.ranged.attacks[1].cooldown = 0
tt.ranged.attacks[1].bullet = "bullet_boss_machinist"
tt.ranged.attacks[1].animation = "attackloop"
tt.ranged.attacks[1].min_range = 120
tt.ranged.attacks[1].max_range = 300
tt.ranged.attacks[1].vis_flags = bor(F_RANGED, F_AREA)
tt.ranged.attacks[1].vis_bans = bor(F_FLYING, F_ENEMY)
tt.ranged.attacks[1].bullet_start_offset = {v(0, tt.flight_height + 40), v(0, tt.flight_height + 40)}
tt.ui.click_rect = r(-35, tt.flight_height - 20, 70, 70)
tt.unit.can_explode = false
tt.unit.hit_offset = v(8, tt.flight_height + 25)
tt.unit.mod_offset = v(0, tt.flight_height + 20)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.flags = bor(F_ENEMY, F_BOSS, F_FLYING)
tt.vis.bans = bor(F_BLOCK, F_STUN)
tt.sound_death = "Stage24Outro"
tt.stop_cooldown = 5
tt.attacks_count = 1
tt.burn_aura_t = "aura_boss_machinist_burn"
tt.death_smoke_fx = "fx_boss_machinist_death_smoke"
tt.death_particle_fx = "fx_boss_machinist_death_particle"

tt = E:register_t("boss_deformed_grymbeard", "boss")
tt.render = nil
tt.enemy.lives_cost = 20
tt.health.immune_to = DAMAGE_ALL
tt.clones_to_die = 15
tt.main_script.update = scripts.boss_deformed_grymbeard.update
tt.on_clone_death_f = scripts.boss_deformed_grymbeard.on_clone_death
tt.info.portrait = "kr5_info_portraits_enemies_0087"
tt.ui.click_rect = r(0, 0, 0, 0)
tt.ui.can_click = false
tt.vis.bans = bor(F_ALL)
tt.sound_damage = "Stage26BFGrymbeardDamaged"
tt.sound_death = "Stage19NaviraDeath"
tt.boss_decal_t = "decal_stage_26_boss"

tt = E:register_t("boss_grymbeard", "boss")
E:add_comps(tt, "melee", "ranged")
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_grymbeard.update
tt.motion.max_speed = 12
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(40, 0)
tt.enemy.gold = 250
tt.health.armor = 0.6
tt.health.magic_armor = 0
tt.health.dead_lifetime = 100
tt.health.hp_max = 12000
tt.health_bar.offset = v(0, 110)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_LARGE
tt.render.sprites[1].prefix = "dclenanos_stage05_grymbossDef"
tt.render.sprites[1].exo = true
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.idle = {"idle", "idle"}
tt.render.sprites[1].angles.walk = {"walkside", "walkdown", "walkdown"}
tt.render.sprites[1].flip_x = true
tt.info.portrait_boss = "boss_health_bar_icon_0009"
tt.info.portrait = "kr5_info_portraits_enemies_0088"
tt.melee.attacks[1] = E:clone_c("area_attack")
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_max = 375
tt.melee.attacks[1].damage_min = 200
tt.melee.attacks[1].damage_radius = 45
tt.melee.attacks[1].hit_time = fts(27)
tt.melee.attacks[1].damage_type = bor(DAMAGE_PHYSICAL, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_fx_offset = v(15, -10)
tt.melee.attacks[1].animation = "melee"
tt.melee.attacks[1].hit_decal = "decal_boss_grymbeard_area_attack"
tt.melee.attacks[1].hit_offset = v(60, 0)
tt.melee.attacks[1].sound = "Stage27BFGrymbeardMeleeAttack"
tt.ranged.attacks[1] = E:clone_c("bullet_attack")
tt.ranged.attacks[1].cooldown = 5
tt.ranged.attacks[1].shoot_time = fts(25)
tt.ranged.attacks[1].bullet = "bullet_boss_grymbeard"
tt.ranged.attacks[1].animation = "ranged"
tt.ranged.attacks[1].min_range = 80
tt.ranged.attacks[1].max_range = 300
tt.ranged.attacks[1].vis_flags = bor(F_RANGED, F_AREA)
tt.ranged.attacks[1].vis_bans = bor(F_FLYING, F_ENEMY)
tt.ranged.attacks[1].bullet_start_offset = {v(-35, 125), v(35, 125)}
tt.ui.click_rect = r(-40, 0, 80, 85)
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 30)
tt.unit.mod_offset = v(0, 60)
tt.unit.blood_color = BLOOD_GRAY
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_STUN)
tt.death_bullet_clone = "bullet_boss_grymbeard_death_clone"
tt.death_bullet_boss = "bullet_boss_grymbeard_death_boss"
tt.death_bullet_scrap = "bullet_boss_grymbeard_death_scrap_"
tt.sound_death = "Stage27BFGrymbeardDeath"

tt = E:register_t("controller_stage_16_overseer")
E:add_comps(tt, "editor", "pos", "main_script", "render", "health", "info", "ui")
tt.main_script.update = scripts.controller_stage_16_overseer.update
tt.render.sprites[1] = E:clone_c("sprite")
tt.render.sprites[1].prefix = "overseerDef"
tt.render.sprites[1].name = "idle1_1"
tt.render.sprites[1].exo = true
tt.render.sprites[1].sort_y_offset = 2
tt.render.sprites[1].exo_hide_prefix = {"hurt2", "hurt1"}
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].prefix = "overseer_backDef"
tt.render.sprites[2].name = "loop"
tt.render.sprites[2].exo = true
tt.render.sprites[2].sort_y_offset = 3
tt.render.sprites[2].offset = v(20, 620)
tt.hit_point_template = "enemy_overseer_hit_point"
tt.hit_point_pos = {v(415, 425), v(520, 400), v(625, 425)}
tt.health.hp_max = 40000
tt.health.ignore_delete_after = true
tt.info.portrait_boss = "boss_health_bar_icon_0004"
tt.phase_per_hp_threshold = {100, 90, 80, 70, 50, 20}
tt.phase_per_time = {30, 75, 90, 120, 100000000}
tt.change_tower_cooldown = {nil, 60, 60, 45, 30}
tt.change_tower_amount = {nil, 1, 1, 2, 3}
tt.glare_cooldown = {nil, nil, nil, 36, 33, 30}
tt.glare_duration = {nil, nil, nil, 4, 5, 6}
tt.heal_cooldown = {nil, nil, nil, 30, 30, 15}
tt.heal_duration = {nil, nil, nil, 6, 8, 10}
tt.heal_per_second = {nil, nil, nil, 150, 450, 200}
tt.downgrade_cooldown = {nil, nil, 60, 55, 45, 40}
tt.downgrade_count = {nil, nil, 1, 2, 2, 2}
tt.slow_cooldown = {nil, 50, 50, 45, 40, 35}
tt.slow_count = {nil, 1, 2, 3, 3, 2}
tt.holders_close = {"6", "16", "7", "8", "9", "10"}
tt.swap_delay = fts(60)
tt.destroy_holder_cooldown = {nil, nil, nil, nil, nil, 20}
tt.holders_to_destroy = {
	"1",
	"13",
	"10",
	"2",
	"12",
	"4",
	"9",
	"5",
	"14",
	"3",
	"11",
	"16",
	"6",
	"8",
	"15",
	"7"
}
tt.nav_mesh_patches = {
	["1"] = {
		[2] = {3, 4}
	},
	["13"] = {
		[11] = {nil, 12, 10, 14},
		[14] = {nil, 10, 15}
	},
	["10"] = {
		[9] = {11, nil, 8, 14},
		[11] = {nil, 12, 9, 14},
		[14] = {nil, 11, 15}
	},
	["2"] = {
		[3] = {15, 6},
		[4] = {6, 5, nil, 3}
	},
	["12"] = {
		[11] = {nil, nil, 9, 14},
		[5] = {6, nil, nil, 4}
	},
	["4"] = {
		[5] = {6, nil, nil, 3},
		[6] = {16, nil, 5, 3}
	},
	["9"] = {
		[8] = {11, nil, 7, 15},
		[11] = {nil, nil, 8, 14},
		[14] = {nil, 11, 15}
	},
	["5"] = {
		[6] = {16, nil, nil, 3},
		[3] = {15, 6}
	},
	["14"] = {
		[11] = {nil, nil, 8},
		[15] = {nil, 8, 3}
	},
	["3"] = {
		[6] = {16},
		[15] = {nil, 8}
	},
	["11"] = {
		[8] = {nil, nil, 7, 15}
	},
	["16"] = {
		[6] = {7},
		[7] = {8, nil, 6, 15}
	},
	["6"] = {
		[7] = {8, nil, nil, 15}
	},
	["8"] = {
		[7] = {nil, nil, nil, 15},
		[15] = {nil, 7}
	},
	["15"] = {
		[7] = {}
	},
	["7"] = {}
}
tt.idle_cooldown_min = 2
tt.idle_cooldown_max = 6
tt.idle_start_anims = {"startidle2", "startidle1"}
tt.idle_fight_anims = {"idle1", "idle2", "idle4", "idle5", "idle6"}
tt.first_time_cooldown = 5
tt.life_hurt_threshold = {33, 66}
tt.destroy_holders_template = "decal_stage_16_holder_destroy_fx"
tt.destroy_holders_crater_template = "decal_stage_16_holder_destroy_crater"
tt.destroy_holders_bullet = "bullet_stage_16_overseer_destroy_holders"
tt.change_towers_template = "decal_stage_16_tower_change_fx"
tt.ui.click_rect = r(-120, -30, 240, 180)
tt.info.fn = scripts.controller_stage_16_overseer.get_info
tt.info.portrait = "kr5_info_portraits_enemies_0043"
tt.phase = 1
tt.sound_rumble = "Stage16OverseerRumble"
tt.sound_unchain_center = "Stage16OverseerUnchainCenter"
tt.sound_teleport_charge = "Stage16OverseerTeleportCharge"
tt.sound_teleport = "Stage16OverseerTeleport"
tt.sound_destroy_charge = "Stage16OverseerDestroyCharge"
tt.sound_destroy_ray = "Stage16OverseerDestroyRay"
tt.sound_destroy_explosion = "Stage16OverseerDestroyExplosion"
tt.sound_hurt = "Stage16OverseerHurt"
tt.sound_death = "Stage16OverseerDeath"

tt = E:register_t("boss_spider_queen", "boss")
E:add_comps(tt, "melee", "ranged", "timed_attacks")
tt.vis.flags_jumping = bor(F_ENEMY, F_BOSS)
tt.vis.bans_jumping = bor(F_RANGED, F_BLOCK, F_MOD)
tt.vis.flags_normal = bor(F_ENEMY, F_BOSS)
tt.vis.bans_normal = 0
tt.reach_nodes = {76}
tt.jump_paths = {8}
tt.jump_nodes = {65}
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(45, 0)
tt.health.hp_max = 16000
tt.health.magic_armor = {0.3, 0.3, 0.3, 0.6}
tt.health.armor = 0.2
tt.health.dead_lifetime = 1e+99
tt.health_bar.offset = v(0, 110)
tt.unit.hit_offset = v(0, 53)
tt.unit.head_offset = v(0, 53)
tt.unit.mod_offset = v(0, 51)
tt.unit.show_blood_pool = false
tt.ui.click_rect = r(-27, 25, 54, 45)
tt.unit.size = UNIT_SIZE_LARGE
tt.unit.blood_color = BLOOD_GREEN
tt.motion.max_speed = 13
tt.info.portrait = "kr5_info_portraits_enemies_0097"
tt.info.portrait_boss = "boss_health_bar_icon_0010"
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "spider_queen_animationsDef"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk_side", "walk_up", "walk_down"}
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].prefix = "boss_effects_circle_drain"
tt.render.sprites[2].name = "loop"
tt.render.sprites[2].z = Z_DECALS
tt.render.sprites[2].hidden = true
tt.render.sprites[2].scale = vv(2.4)
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_spider_queen.update
tt.melee.attacks[1] = E:clone_c("area_attack")
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_max = 465
tt.melee.attacks[1].damage_min = 258
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].damage_radius = 110
tt.melee.attacks[1].animation = "attack_melee"
tt.melee.attacks[1].hit_time = fts(14)
tt.melee.attacks[1].hit_fx = "fx_boss_spider_queen_melee_hit"
tt.melee.attacks[1].hit_fx_offset = v(55, 10)
tt.melee.attacks[1].hit_decal = "fx_boss_spider_queen_melee_hit_decal"
tt.ranged.attacks[1].bullet = "boss_queen_spider_bolt"
tt.ranged.attacks[1].bullet_start_offset = {v(23, 125)}
tt.ranged.attacks[1].cooldown = 3
tt.ranged.attacks[1].max_range = 200
tt.ranged.attacks[1].animation = "attack_range_1"
tt.ranged.attacks[1].shoot_time = fts(35)
tt.ranged.attacks[1].hold_advance = false
tt.timed_attacks.list[1] = E:clone_c("mod_attack")
tt.timed_attacks.list[1].animation_start = "attack_tower"
tt.timed_attacks.list[1].animation_end = "call"
tt.timed_attacks.list[1].cooldown = 22
tt.timed_attacks.list[1].nodes_limit = 30
tt.timed_attacks.list[1].min_targets = 3
tt.timed_attacks.list[1].max_targets = 4
tt.timed_attacks.list[1].max_range = 200
tt.timed_attacks.list[1].min_range = 0
tt.timed_attacks.list[1].bullet = "bullet_boss_spider_queen_tower_stun"
tt.timed_attacks.list[1].bullet_start_offset = {v(5, 100)}
tt.timed_attacks.list[1].shoot_time = fts(41)
tt.timed_attacks.list[1].vis_flags = bor(F_STUN)
tt.timed_attacks.list[2] = E:clone_c("custom_attack")
tt.timed_attacks.list[2].animation = "attack_screen"
tt.timed_attacks.list[2].cast_time = fts(41)
tt.timed_attacks.list[2].cooldown = 45
tt.timed_attacks.list[2].first_cooldown = 10
tt.timed_attacks.list[2].nodes_limit = 30
tt.timed_attacks.list[2].decal = "decal_boss_spider_queen_webspit_screen"
tt.timed_attacks.list[3] = E:clone_c("area_attack")
tt.timed_attacks.list[3].min_targets = 1
tt.timed_attacks.list[3].max_targets = 1e+99
tt.timed_attacks.list[3].max_range = 106
tt.timed_attacks.list[3].drain_center_offset = v(5, 85)
tt.timed_attacks.list[3].animation_start = "heal_in"
tt.timed_attacks.list[3].animation_loop = "heal_loop"
tt.timed_attacks.list[3].animation_end_success = "heal_out_1"
tt.timed_attacks.list[3].animation_end_fail = "heal_out_2"
tt.timed_attacks.list[3].loop_duration = 5
tt.timed_attacks.list[3].cooldown = 21
tt.timed_attacks.list[3].cooldown_init = 30
tt.timed_attacks.list[3].nodes_limit = 50
tt.timed_attacks.list[3].bullet = "bullet_boss_spider_queen_lifesteal"
tt.timed_attacks.list[3].fx_end_units = "fx_boss_spider_queen_lifesteal_bleeding"
tt.timed_attacks.list[3].mod_end = "mod_boss_spider_queen_area_lifesteal_end"
tt.timed_attacks.list[3].mod_loop = "mod_boss_spider_queen_area_lifesteal_loop"
tt.timed_attacks.list[3].mod_loop_every = 0.3
tt.timed_attacks.list[3].vis_bans = 0
tt.timed_attacks.list[3].damage_bans = 0
tt.timed_attacks.list[4] = E:clone_c("custom_attack")
tt.timed_attacks.list[4].animation = "spawn_units"
tt.timed_attacks.list[4].cast_time = fts(14)
tt.timed_attacks.list[4].amount = 3
tt.timed_attacks.list[4].nodes_spread_start = 3
tt.timed_attacks.list[4].nodes_offset = 8
tt.timed_attacks.list[4].nodes_spread = 6
tt.timed_attacks.list[4].cooldown = 40
tt.timed_attacks.list[4].nodes_limit = 20
tt.timed_attacks.list[4].nodes_limit_reverse = 60
tt.timed_attacks.list[4].first_cooldown = 15
tt.timed_attacks.list[4].object = "decal_boss_spider_queen_spawns"
tt.timed_attacks.list[4].use_custom_formation = false
tt.timed_attacks.list[4].custom_formation = {{{
	spi = 2,
	n = 5
}, {
	spi = 3,
	n = 5
}}, {{
	spi = 2,
	n = 5
}, {
	spi = 3,
	n = 5
}}, {{
	spi = 2,
	n = 5
}, {
	spi = 3,
	n = 5
}}}
tt.sound_death = "Stage30BossfightDead"

tt = E:register_t("decal_boss_spider_queen_flying", "decal")
tt.render.sprites[1].animated = false
tt.render.sprites[1].name = "asst_spider_queen_jump"
tt.render.sprites[1].hidden = true
tt.render.sprites[1].z = Z_FLYING_HEROES
tt.render.sprites[1].anchor = v(0.5, 0.1)

tt = E:register_t("decal_boss_spider_queen_webspit_screen", "decal_tween")
tt.render.sprites[1].z = Z_SCREEN_FIXED
tt.render.sprites[1].name = "spider_queen_web_screen"
tt.render.sprites[1].animated = false
tt.duration = 2
local opacity = 255
local alpha_transition = 0.1
local scale_transition = 0.2
local scale_total = 3
tt.tween.props[1].keys = {{0, 0}, {alpha_transition, opacity}, {tt.duration - alpha_transition, opacity}, {tt.duration, 0}}
tt.tween.props[2] = E:clone_c("tween_prop")
tt.tween.props[2].name = "scale"
tt.tween.props[2].keys = {{0, vv(scale_total * 0.5)}, {scale_transition, vv(scale_total * 1.05)}, {scale_transition + 0.05, vv(scale_total)}, {tt.duration - scale_transition, vv(scale_total)}, {tt.duration, vv(scale_total * 0.9)}}
tt.tween.disabled = false

tt = E:register_t("decal_boss_spider_queen_spawns", "decal_scripted")
E:add_comps(tt, "tween")
tt.main_script.update = scripts.decal_boss_spider_queen_spawns.update
tt.render.sprites[1].prefix = "boss_effects_egg"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].sort_y_offset = -10
tt.render.sprites[2] = table.deepclone(tt.render.sprites[1])
tt.render.sprites[2].name = "effect_run"
tt.object = "enemy_drainbrood"
tt.tween.props[1].keys = {{0, 255}, {fts(8), 0}}
tt.tween.props[1].sprite_id = 2
tt.tween.disabled = true

-- 红孩儿
tt = E:register_t("boss_redboy_teen", "boss")
E:add_comps(tt, "melee", "timed_attacks")
tt.scale = 0.8
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(45 * tt.scale, 0)
tt.enemy.gold = 250
tt.health.hp_max = 15200
tt.health.magic_armor = 0.15
tt.health.armor = 0.15
tt.health.dead_lifetime = 1e+99
tt.health_bar.offset = v(0, 130 * tt.scale)
tt.unit.hit_offset = v(0, 40 * tt.scale)
tt.unit.head_offset = v(0, 110 * tt.scale)
tt.unit.mod_offset = v(0, 40 * tt.scale)
tt.unit.show_blood_pool = false
tt.ui.click_rect = r(-27 * tt.scale, 0, 50 * tt.scale, 100 * tt.scale)
tt.unit.size = UNIT_SIZE_LARGE
tt.unit.blood_color = BLOOD_GREEN
tt.motion.max_speed = 11
tt.info.portrait = "kr5_info_portraits_enemies_0114"
tt.info.portrait_boss = "boss_health_bar_icon_0011"
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.exo_anim_map = {
	Stun_in = "teen_redboy_ADef",
	jump_fly_down = "teen_redboy_BDef",
	idle = "teen_redboy_ADef",
	attack_basic_c = "teen_redboy_ADef",
	jump_in = "teen_redboy_BDef",
	attack_basic_b = "teen_redboy_ADef",
	attack_basic_a = "teen_redboy_ADef",
	screen_block = "teen_redboy_ADef",
	Stun_loop = "teen_redboy_ADef",
	death_in = "teen_redboy_BDef",
	samadhi_loop = "teen_redboy_BDef",
	samadhi_out = "teen_redboy_BDef",
	jump_end = "teen_redboy_BDef",
	baculo = "teen_redboy_BDef",
	death_hit = "teen_redboy_BDef",
	talk_02 = "teen_redboy_BDef",
	jump_in_02 = "teen_redboy_BDef",
	Stun_end = "teen_redboy_ADef",
	jump_fly_up_02 = "teen_redboy_BDef",
	jump_fly_up = "teen_redboy_BDef",
	jump_fly_down_02 = "teen_redboy_BDef",
	summon = "teen_redboy_ADef",
	samadhi = "teen_redboy_BDef",
	walk = "teen_redboy_ADef",
	walk_down = "teen_redboy_ADef",
	talk = "teen_redboy_BDef",
	jump_out = "teen_redboy_BDef",
	fireabsorb = "teen_redboy_BDef",
	jump_end_2 = "teen_redboy_BDef"
}
tt.render.sprites[1].exo = true
tt.render.sprites[1].prefix = "teen_redboy_ADef"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk", "walk_up", "walk_down"}
tt.render.sprites[1].scale = vv(tt.scale)
tt.render.sid_debug_circle = 2
tt.render.sprites[tt.render.sid_debug_circle] = E:clone_c("sprite")
tt.render.sprites[tt.render.sid_debug_circle].z = Z_DECALS
tt.render.sprites[tt.render.sid_debug_circle].animated = false
tt.render.sprites[tt.render.sid_debug_circle].name = "decal_tower_hover_default_0009"
tt.render.sprites[tt.render.sid_debug_circle].scale = vv(1)
tt.render.sprites[tt.render.sid_debug_circle].scale_mult = 0.7142857142857143
tt.render.sprites[tt.render.sid_debug_circle].hidden = true
tt.render.sprites[tt.render.sid_debug_circle].color = {255, 0, 0}
tt.spawn_pos = {
	path = 2,
	node_pos = v(137, 413)
}
tt.main_script.insert = scripts.boss_redboy_teen.insert
tt.main_script.update = scripts.boss_redboy_teen.update
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_max = 500
tt.melee.attacks[1].damage_min = 300
tt.melee.attacks[1].animation = "attack_basic_b"
tt.melee.attacks[1].hit_time = fts(23)
tt.melee.attacks[1].hit_fx = "fx_redboy_teen_hit"
tt.melee.attacks[1].hit_offset = v(55 * tt.scale, 5)
tt.melee.attacks[2] = table.deepclone(tt.melee.attacks[1])
tt.melee.attacks[2].animation = "attack_basic_c"
tt.melee.attacks[2].chance = 0.2
tt.melee.attacks[2].hit_time = fts(20)
tt.melee.attacks[1].hit_fx = "fx_redboy_teen_hit"
tt.melee.attacks[3] = E:clone_c("area_attack")
tt.melee.attacks[3].cooldown = 5
tt.melee.attacks[3].damage_max = 625
tt.melee.attacks[3].damage_min = 400
tt.melee.attacks[3].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[3].include_blocked = true
tt.melee.attacks[3].hit_offset = v(55 * tt.scale, 5)
tt.melee.attacks[3].damage_radius = 50
tt.melee.attacks[3].animation = "attack_basic_a"
tt.melee.attacks[3].vis_flags = F_BLOCK
tt.melee.attacks[3].hit_time = fts(19)
tt.melee.attacks[3].hit_fx = "fx_nine_tailed_fox_tp_stun_decal"
tt.melee.attacks[3].sound = "EnemyCrocBasicMelee"
tt.melee.attacks[3].chance = 0.4
tt.timed_attacks.list[1] = E:clone_c("custom_attack")
tt.timed_attacks.list[1].animation = "summon"
tt.timed_attacks.list[1].first_cooldown = 5000
tt.timed_attacks.list[1].cooldown = 14
tt.timed_attacks.list[1].cast_time = fts(20)
tt.timed_attacks.list[1].entity = "decal_redboy_teen_skyrock"
tt.timed_attacks.list[1].decal = "fx_redboy_teen_floor_fire_decal"
tt.timed_attacks.list[1].decal_offset = v(20 * tt.scale, 0)
tt.timed_attacks.list[1].nodes_limit = 50
tt.timed_attacks.list[2] = E:clone_c("custom_attack")
tt.timed_attacks.list[2].animation = "screen_block"
tt.timed_attacks.list[2].first_cooldown = 5000
tt.timed_attacks.list[2].cooldown = 20
tt.timed_attacks.list[2].cast_time = fts(44)
tt.timed_attacks.list[2].fx_time = fts(20)
tt.timed_attacks.list[2].duration = 5
tt.timed_attacks.list[2].nodes_limit = 40
tt.timed_attacks.list[2].hand_fx = "fx_redboy_teen_hand"
tt.timed_attacks.list[2].hand_fx_offset = v(-20 * tt.scale, 70 * tt.scale)
tt.timed_attacks.list[3] = E:clone_c("custom_attack")
tt.timed_attacks.list[3].animation_start = "samadhi"
tt.timed_attacks.list[3].animation_loop = "samadhi_loop"
tt.timed_attacks.list[3].animation_end = "samadhi_out"
tt.timed_attacks.list[3].activate_on_positions = {}
tt.timed_attacks.list[3].cast_time = fts(55)
tt.timed_attacks.list[4] = E:clone_c("area_attack")
tt.timed_attacks.list[4].animation = "fireabsorb"
tt.timed_attacks.list[4].absorb_time = fts(25)
tt.timed_attacks.list[4].cast_time = fts(46)
tt.timed_attacks.list[4].damage_max = 875
tt.timed_attacks.list[4].damage_min = 600
tt.timed_attacks.list[4].damage_type = DAMAGE_MAGICAL
tt.timed_attacks.list[4].damage_radius = 75
tt.timed_attacks.list[4].minimum_fires = 1
tt.timed_attacks.list[4].absorb_radius = 100
tt.timed_attacks.list[4].nodes_limit = 20
tt.timed_attacks.list[4].cooldown = 14
tt.timed_attacks.list[4].first_cooldown = 10
tt.timed_attacks.list[4].vis_flags = bor(F_AREA)
tt.timed_attacks.list[4].decal = "fx_redboy_fireabsorb_decal"
tt.timed_attacks.list[5] = E:clone_c("custom_attack")
tt.timed_attacks.list[5].animation_start = "Stun_in"
tt.timed_attacks.list[5].animation_loop = "Stun_loop"
tt.timed_attacks.list[5].animation_end = "Stun_end"
tt.timed_attacks.list[5].nodes_limit = 40
tt.timed_attacks.list[5].cooldown = 20
tt.timed_attacks.list[5].first_cooldown = 5
tt.timed_attacks.list[5].side = "boss_jump"
tt.timed_attacks.list[5].disabled = true
tt.change_path_node_start_pos = v(155, 225)
tt.change_path_target = {
	path = 3,
	node_pos = v(906, 341)
}
tt.change_path_meteorite_side = "right"
tt.vis.flags_jumping = bor(F_ENEMY, F_BOSS)
tt.vis.bans_jumping = bor(F_RANGED, F_BLOCK, F_MOD)
tt.vis.flags_normal = bor(F_ENEMY, F_BOSS)
tt.vis.bans_normal = 0

tt = E:register_t("decal_redboy_teen_skyrock", "decal_scripted")
tt.main_script.update = scripts.decal_redboy_teen_skyrock.update
tt.render.sprites[1].prefix = "teen_redboy_skyrockDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.entity = "enemy_ash_spirit"

tt = E:register_t("fx_redboy_teen_floor_fire_decal", "fx")
tt.render.sprites[1].prefix = "teen_redboy_decalDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("fx_redboy_teen_hand", "fx")
tt.render.sprites[1].prefix = "teen_redboy_uiexploDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true

tt = E:register_t("fx_redboy_teen_hit", "fx")
tt.render.sprites[1].prefix = "teen_redboy_hitDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].exo = true

tt = E:register_t("fx_redboy_screen", "fx")
tt.render.sprites[1].prefix = "dragon_redboy_screenDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_SCREEN_FIXED

tt = E:register_t("fx_redboy_teen_smoke", "fx")
tt.render.sprites[1].prefix = "teen_redboy_smokeDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS

tt = E:register_t("fx_redboy_fireabsorb_decal", "fx")
tt.render.sprites[1].prefix = "teen_redboy_decal_fireabsorbDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_DECALS

-- 牛魔王
tt = E:register_t("boss_bull_king", "boss")
E:add_comps(tt, "melee", "timed_attacks")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(80, 0)
tt.health.hp_max = 11200
tt.health.magic_armor = 0.75
tt.health.armor = 0.75
tt.health.dead_lifetime = 1e+99
tt.health_bar.offset = v(0, 127)
tt.unit.hit_offset = v(-5, 30)
tt.unit.head_offset = v(-2, 67)
tt.unit.mod_offset = v(-5, 30)
tt.unit.show_blood_pool = false
tt.ui.click_rect = r(-45, 0, 90, 90)
tt.unit.size = UNIT_SIZE_LARGE
tt.motion.max_speed = 15
tt.info.portrait = "kr5_info_portraits_enemies_0124"
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait_boss = "boss_health_bar_icon_0013"
tt.render.sid_unit = 1
tt.render.sprites[tt.render.sid_unit].prefix = "stage_35_boss_bull_2Def"
tt.render.sprites[tt.render.sid_unit].name = "idle"
tt.render.sprites[tt.render.sid_unit].exo = true
tt.render.sprites[tt.render.sid_unit].angles = {}
tt.render.sprites[tt.render.sid_unit].angles.walk = {"walk", "walk", "walk"}
tt.spawn_pos = {
	path = 12,
	node_pos = v(80, 275)
}
tt.spawn_fx = "fx_boss_bull_king_spawn"
tt.second_manual_wave_pos = v(455, 290)
tt.main_script.insert = scripts.boss_bull_king.insert
tt.main_script.update = scripts.boss_bull_king.update
tt.melee.attacks[1].cooldown = 2.75
tt.melee.attacks[1].damage_max = 562.5
tt.melee.attacks[1].damage_min = 350
tt.melee.attacks[1].animation = "attack_melee"
tt.melee.attacks[1].hit_time = fts(20)
tt.melee.attacks[1].hit_fx = "fx_boss_bull_king_hit"
tt.melee.attacks[1].hit_fx_offset = v(80, 10)
tt.melee.attacks[1].sound_hit = "Stage35BossBullKingMeleeVar1"
tt.melee.attacks[2] = E:clone_c("area_attack")
tt.melee.attacks[2].cooldown = 6
tt.melee.attacks[2].damage_max = 375
tt.melee.attacks[2].damage_min = 200
tt.melee.attacks[2].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[2].damage_radius = 120
tt.melee.attacks[2].animation = "attack_melee_area"
tt.melee.attacks[2].hit_time = fts(35)
tt.melee.attacks[2].hit_fx = "fx_boss_bull_king_hit_area"
tt.melee.attacks[2].hit_fx_offset = v(50, 0)
tt.melee.attacks[2].hit_offset = v(50, 0)
tt.melee.attacks[2].sound_hit = "Stage35BossBullKingMeleeArea"
tt.timed_attacks.list[1] = E:clone_c("custom_attack")
tt.timed_attacks.list[1].animation_in = "skill_area_kill_in"
tt.timed_attacks.list[1].animation_loop = "skill_area_kill_loop"
tt.timed_attacks.list[1].animation_end = "skill_area_kill_out"
tt.timed_attacks.list[1].loops_amount = 3
tt.timed_attacks.list[1].dome_fx = "fx_boss_bull_king_domo"
tt.timed_attacks.list[1].anime_fx = "fx_boss_bull_king_anime"
tt.timed_attacks.list[1].anime_fx_back_black = "fx_boss_bull_king_anime_black"
tt.timed_attacks.list[1].anime_fx_back_white = "fx_boss_bull_king_anime_white"
tt.timed_attacks.list[1].first_cooldown = 10
tt.timed_attacks.list[1].cooldown = {25, 23.5, 22, 20}
tt.timed_attacks.list[1].damage_type = DAMAGE_PHYSICAL
tt.timed_attacks.list[1].damage_max = 100
tt.timed_attacks.list[1].damage_min = 50
tt.timed_attacks.list[1].damage_radius = 450
tt.timed_attacks.list[1].nodes_limit = 20
tt.timed_attacks.list[1].mod_tower_debuff = "mod_bull_king_tower_debuff"
tt.timed_attacks.list[1].max_towers_block = 5
tt.timed_attacks.list[1].max_range = 450
tt.timed_attacks.list[1].min_range = 0
tt.timed_attacks.list[1].mod_stun = "mod_bull_king_stun"
tt.timed_attacks.list[1].vis_flags = bor(F_AREA)
tt.timed_attacks.list[1].vis_flags_stun = bor(F_AREA)
tt.timed_attacks.list[1].vis_bans_stun = bor(F_FLYING)
tt.sound_death = "Stage35BossBullKingDeath"

tt = E:register_t("mod_bull_king_tower_debuff", "mod_hide_tower")
E:add_comps(tt, "render")
tt.main_script.update = scripts.mod_bull_king_tower_debuff.update
tt.main_script.remove = nil
tt.modifier.duration = {4, 4.5, 5, 5.5}
tt.modifier.vis_flags = F_CUSTOM
tt.modifier.handle_stun = true
tt.render.sprites[1].prefix = "stage_35_stun_towerDef"
tt.render.sprites[1].exo = true
tt.render.sprites[1].offset.y = 5
tt.render.sprites[1].draw_order = 20
tt.render.sprites[1].sort_y_offset = -5
tt.offset_y_per_tower = {
	hermit_toad = 4
}

tt = RT("mod_bull_king_stun", "mod_stun")
tt.modifier.duration = {7, 8.5, 10, 11}
tt.main_script.insert = scripts.mod_bull_king_stun.insert
tt.main_script.remove = scripts.mod_bull_king_stun.remove
tt.render.sprites[1].prefix = "stage_35_stun_unitDef"
tt.render.sprites[1].exo = true
tt.render.sprites[1].sort_y_offset = -5
tt.modifier.animation_phases = true
tt.modifier.hide_target_delay = fts(3)
tt.modifier.use_mod_offset = false

tt = E:register_t("fx_boss_bull_king_spawn", "decal_scripted")
tt.main_script.update = scripts.fx_boss_bull_king_spawn.update
tt.render.sprites[1].prefix = "stage_35_stun_towerDef"
tt.render.sprites[1].name = "start"
tt.render.sprites[1].exo = true
tt.render.sprites[1].hidden = true
tt.render.sprites[1].sort_y_offset = -20

tt = E:register_t("fx_boss_bull_king_hit", "fx")
tt.render.sprites[1].prefix = "stage_35_hitDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].exo = true
tt.render.sprites[1].scale = vv(2)

tt = E:register_t("fx_boss_bull_king_hit_area", "fx")
tt.render.sprites[1].prefix = "stage_35_areaattackDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_DECALS

tt = E:register_t("fx_boss_bull_king_domo", "decal_scripted")
tt.main_script.update = scripts.multi_sprite_fx.update
tt.render.sprites[1].prefix = "stage_35_domoDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].exo = true
tt.render.sprites[1].scale = vv(2)
tt.render.sprites[1].z = Z_EFFECTS
tt.render.sprites[1].sort_y_offset = -10
tt.render.sprites[1].hidden = true
tt.render.sprites[1].delay_start = fts(11)

tt = E:register_t("fx_boss_bull_king_anime", "decal_scripted")
tt.main_script.update = scripts.multi_sprite_fx.update
tt.render.sprites[1].prefix = "stage_35_fx_animeDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].exo = true
tt.render.sprites[1].scale = vv(2)
tt.render.sprites[1].z = Z_OBJECTS_SKY
tt.render.sprites[1].hidden = true
tt.render.sprites[1].delay_start = 1

tt = E:register_t("fx_boss_bull_king_anime_white", "decal_scripted")
tt.main_script.update = scripts.fx_boss_bull_king_anime_color.update
tt.render.sprites[1].name = "stage_35_box_asst_box1"
tt.render.sprites[1].scale = vv(200)
tt.render.sprites[1].z = Z_OBJECTS_SKY - 1
tt.render.sprites[1].sort_y_offset = 10
tt.render.sprites[1].animated = false
tt.render.sprites[1].hidden = true
tt.delay_start = 1.15

tt = E:register_t("fx_boss_bull_king_anime_black", "fx_boss_bull_king_anime_white")
tt.render.sprites[1].name = "stage_35_box_asst_box2"
tt.delay_start = 1.05

tt = E:register_t("fx_boss_bull_king_explosion", "decal_scripted")
tt.main_script.update = scripts.multi_sprite_fx.update
tt.render.sprites[1].prefix = "stage_35_explosion_pathDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].sort_y_offset = 20

-- 墨尔古伦
tt = RT("boss_murglum", "boss")
E:add_comps(tt, "ranged", "timed_attacks", "tween")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(40, 0)
tt.flight_height = 80
tt.fly_strenght = 5
tt.fly_frequency = 13
tt.spawn_node = 50
tt.health.armor = 0
tt.health.magic_armor = 0
tt.health.dead_lifetime = 100
tt.health.hp_max = 10400
tt.health_bar.offset = v(0, 100 + tt.flight_height)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "kr5_info_portraits_enemies_0143"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_murglum.update
tt.motion.max_speed = 27
tt.render.sprites[1].prefix = "boss_murglun_boss"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.idle = {"walk", "walk", "walk"}
tt.render.sprites[1].angles.walk = {"walk", "walk", "walk"}
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "decal_flying_shadow_hard"
tt.render.sprites[2].hidden = false
tt.render.sprites[2].scale = vv(2)
tt.render.sprites[2].z = Z_DECALS
tt.ui.click_rect = r(-42, -10 + tt.flight_height, 84, 80)
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 40 + tt.flight_height)
tt.unit.mod_offset = v(0, 30 + tt.flight_height)
tt.unit.show_blood_pool = false
tt.vis.flags = bor(tt.vis.flags, F_FLYING)
tt.vis.bans = bor(tt.vis.bans, F_BLOCK)
tt.unit.size = UNIT_SIZE_LARGE
tt.ranged.attacks[1].animation = "attack_basic_full"
tt.ranged.attacks[1].shoot_time = fts(20)
tt.ranged.attacks[1].bullet = "bolt_boss_murglum"
tt.ranged.attacks[1].bullet_start_offset = {v(50, -10 + tt.flight_height), v(-50, -10 + tt.flight_height)}
tt.ranged.attacks[1].cooldown = 1.3
tt.ranged.attacks[1].max_range = 150
tt.ranged.attacks[1].min_range = 50
tt.ranged.attacks[1].only_foward = true
tt.ranged.attacks[1].only_foward_range = 50
tt.ranged.attacks[1].hold_advance = true
tt.timed_attacks.list[1] = E:clone_c("custom_attack")
tt.timed_attacks.list[1].first_cooldown = 10
tt.timed_attacks.list[1].cooldown = 5
tt.timed_attacks.list[1].animation = "tower_stun"
tt.timed_attacks.list[1].duration = 10
tt.timed_attacks.list[1].max_range = 250
tt.timed_attacks.list[1].min_range = 100
tt.timed_attacks.list[1].max_towers_blocked = 1
tt.timed_attacks.list[1].vis_flags = bor(F_MOD)
tt.timed_attacks.list[1].cast_time = fts(42)
tt.timed_attacks.list[1].bullet_mod = "boss_murglun_proyectil_tower_stun"
tt.timed_attacks.list[1].nodes_limit = 30
tt.timed_attacks.list[1].repair_cost = 100
tt.timed_attacks.list[2] = E:clone_c("custom_attack")
tt.timed_attacks.list[2].first_cooldown = 10
tt.timed_attacks.list[2].cooldown = 13
tt.timed_attacks.list[2].animation_in = "attack_basic_in"
tt.timed_attacks.list[2].animation_loop = "attack_basic_loop"
tt.timed_attacks.list[2].animation_out = "attack_basic_out"
tt.timed_attacks.list[2].geisers_amount = 7
tt.timed_attacks.list[2].geiser_bullet = "bullet_boss_stage_37_geisers_bossfight"
tt.timed_attacks.list[2].decal_bullets_offset = v(50, -10 + tt.flight_height)
tt.timed_attacks.list[2].nodes_limit = 30
tt.timed_attacks.list[2].only_foward = true
tt.timed_attacks.list[3] = E:clone_c("area_attack")
tt.timed_attacks.list[3].first_cooldown = 10
tt.timed_attacks.list[3].cooldown = 5
tt.timed_attacks.list[3].animation = "ataque_bite"
tt.timed_attacks.list[3].hit_time = fts(23)
tt.timed_attacks.list[3].nodes_limit = 30
tt.timed_attacks.list[3].min_damage = 300
tt.timed_attacks.list[3].max_damage = 500
tt.timed_attacks.list[3].damage_type = DAMAGE_PHYSICAL
tt.timed_attacks.list[3].damage_radius = 50
tt.timed_attacks.list[3].vis_flags = bor(F_AREA)
tt.tween.remove = false
tt.tween.props[1].name = "offset"
tt.tween.props[1].interp = "sine"
tt.tween.props[1].keys = {{fts(0), v(0, tt.flight_height)}, {fts(tt.fly_frequency), v(0, tt.flight_height - tt.fly_strenght)}, {fts(tt.fly_frequency * 2), v(0, tt.flight_height)}}
tt.tween.props[1].loop = true
tt.tween.props[2] = E:clone_c("tween_prop")
tt.tween.props[2].name = "offset"
tt.tween.props[2].interp = "sine"
tt.tween.props[2].keys = {{fts(9), v(0, 0)}, {fts(14), v(0, tt.flight_height + 50)}, {fts(20), v(0, tt.flight_height + 50)}, {fts(23), v(0, 50)}, {fts(30), v(0, 50)}, {fts(45), v(0, tt.flight_height)}}
tt.tween.props[2].loop = true
tt.tween.props[2].disabled = true
tt.death_decal = "decal_boss_murglum_death"
tt.sound_death = "Stage37MurglunDeath"
tt.sound_death_args = {
	delay = fts(7)
}

-- 魔龙人之母
tt = RT("controller_stage_39_boss")
E:add_comps(tt, "editor", "pos", "main_script", "render", "health", "info", "ui")
tt.main_script.update = scripts.controller_stage_39_boss.update
tt.info.fn = scripts.controller_stage_39_boss.get_info
tt.miniboss_died = scripts.controller_stage_39_boss.miniboss_died
tt.render.sprites[1] = E:clone_c("sprite")
tt.render.sprites[1].prefix = "boss_stage_39Def"
tt.render.sprites[1].name = "idle_sleep"
tt.render.sprites[1].exo = true
tt.render.sprites[1].sort_y_offset = 2
tt.health.armor = 1
tt.health.magic_armor = 1
tt.health.hp_max = 9000
tt.health.ignore_delete_after = true
tt.info.portrait_boss = "boss_health_bar_icon_new0015"
tt.ui.click_rect = r(-100, -45, 200, 120)
tt.ui.can_click = false
tt.info.portrait = "kr5_info_portraits_enemies_0145"
tt.get_hit_mod = "mod_boss_stage_39_get_hit_dps"
tt.minibosses_dead = 0

-- 提兰索尔
tt = RT("controller_stage_40_boss")
E:add_comps(tt, "editor", "pos", "main_script", "render", "health", "info", "ui", "timed_attacks")
tt.main_script.update = scripts.controller_stage_40_boss.update
tt.get_hit_by_ballista_fn = scripts.controller_stage_40_boss.get_hit_by_ballista_fn
tt.percentage_to_death = 0.1
tt.render.sprites[1] = E:clone_c("sprite")
tt.render.sprites[1].prefix = "stage_40_bossDef"
tt.render.sprites[1].name = "intro"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS_SKY
tt.render.sprites[1].sort_y_offset = -2000
tt.ignore_damage_sources_list = {}
tt.hit_points = {}
tt.hit_point_template = "enemy_stage_40_boss_hit_point"
tt.hit_point_offsets = {v(-150, 25), v(-100, 50), v(-50, 100), v(-50, 50), v(-50, 0), v(0, 180), v(0, 130), v(0, 80), v(0, 50), v(0, 0)}
tt.hit_points_feet = {}
tt.hit_point_feet_template = "enemy_stage_40_boss_hit_point_feet"
tt.hit_point_feet_offsets = {v(100, -100), v(150, -120), v(200, -100)}
tt.health.armor = 0.25
tt.health.magic_armor = 0.25
tt.health.hp_max = 24000
tt.health.ignore_delete_after = true
tt.info.portrait_boss = "boss_health_bar_icon_new0016"
tt.steps_config = {{
	chillido_cast_time = 28,
	breath_cast_time = 18,
	breath_wins = false,
	manual_wave = "BOSS1",
	next_step_time = 35,
	chillido_block_towers = {"9", "8", "6", "5", "12"},
	destroy_holders = {"7"}
}, {
	chillido_cast_time = 3,
	breath_cast_time = 24,
	breath_wins = false,
	manual_wave = "BOSS2",
	next_step_time = 32,
	chillido_block_towers = {"12", "5", "10", "11", "1"},
	destroy_holders = {"6", "8", "9"}
}, {
	chillido_cast_time = 25,
	breath_cast_time = 4,
	breath_wins = false,
	manual_wave = "BOSS3",
	next_step_time = 32,
	chillido_block_towers = {"4", "11", "1", "10"},
	destroy_holders = {"5", "12"}
}, {
	chillido_cast_time = 4,
	breath_cast_time = 22,
	breath_wins = false,
	manual_wave = "BOSS4",
	next_step_time = 30,
	chillido_block_towers = {"1", "2", "3", "4"},
	destroy_holders = {"10", "11"}
}, {
	chillido_cast_time = 11,
	breath_cast_time = 4,
	breath_wins = true,
	manual_wave = "BOSS4",
	chillido_block_towers = {"1", "2", "3", "4"},
	destroy_holders = {"1", "2", "3", "4", "13"}
}}
tt.position_offset = v(370, 0)
tt.ui.click_rect = r(-120 + tt.position_offset.x, -50 + tt.position_offset.y, 700, 200)
tt.info.fn = scripts.controller_stage_40_boss.get_info
tt.info.portrait = "kr5_info_portraits_enemies_0146"
tt.attack_breath_index = 1
tt.timed_attacks.list[tt.attack_breath_index] = E:clone_c("custom_attack")
tt.timed_attacks.list[tt.attack_breath_index].max_range = 600
tt.timed_attacks.list[tt.attack_breath_index].min_range = 0
tt.timed_attacks.list[tt.attack_breath_index].vis_flags = bor(F_INSTAKILL, F_RANGED, F_AREA)
tt.timed_attacks.list[tt.attack_breath_index].vis_bans = bor(F_ENEMY)
tt.timed_attacks.list[tt.attack_breath_index].area_offset = v(550, 0)
tt.timed_attacks.list[tt.attack_breath_index].loop_duration = 3
tt.timed_attacks.list[tt.attack_breath_index].floor_decal = "fx_boss_stage_40_breath_decal"
tt.attack_chillido_index = 2
tt.timed_attacks.list[tt.attack_chillido_index] = E:clone_c("custom_attack")
tt.timed_attacks.list[tt.attack_chillido_index].max_range = 99999999
tt.timed_attacks.list[tt.attack_chillido_index].min_range = 0
tt.timed_attacks.list[tt.attack_chillido_index].mod_units = "mod_stage_40_boss_shadow_units_stun"
tt.timed_attacks.list[tt.attack_chillido_index].mod_towers = "mod_stage_40_boss_shadow_tower_block"
tt.timed_attacks.list[tt.attack_chillido_index].decal_base = "decal_boss_40_scream_base"
tt.timed_attacks.list[tt.attack_chillido_index].decal_chase_mod = "decal_boss_40_scream_chase_mod"
tt.timed_attacks.list[tt.attack_chillido_index].decal_chase_start_offset = v(310, -60)
tt.timed_attacks.list[tt.attack_chillido_index].vis_flags = bor(F_STUN, F_MOD)
tt.timed_attacks.list[tt.attack_chillido_index].vis_bans = bor(F_ENEMY)
tt.timed_attacks.list[tt.attack_chillido_index].loop_duration = 3
tt.aura_feet_death_zone = "aura_stage_40_boss_feet_death_zone"
tt.feet_zones = {{v(1000, 0), 400}, {v(600, 50), 300}, {v(520, -120), 150}, {v(650, -120), 150}}
tt.nodes_paths_block_steps = {{{
	pos = v(840, 520),
	paths = {3, 5}
}, {
	pos = v(870, 340),
	paths = {6, 7, 8, 9, 10, 11}
}, {
	pos = v(925, 554),
	paths = {16}
}, {
	pos = v(925, 496),
	paths = {15}
}, {
	pos = v(925, 434),
	paths = {12}
}, {
	pos = v(925, 371),
	paths = {13}
}, {
	pos = v(1150, 309),
	paths = {14}
}, {
	pos = v(1150, 259),
	paths = {17}
}}, {{
	pos = v(730, 500),
	paths = {3, 5}
}, {
	pos = v(730, 340),
	paths = {6, 7, 8, 9, 10, 11}
}, {
	pos = v(765, 554),
	paths = {16}
}, {
	pos = v(765, 496),
	paths = {15}
}, {
	pos = v(765, 434),
	paths = {12}
}, {
	pos = v(765, 371),
	paths = {13}
}, {
	pos = v(980, 309),
	paths = {14}
}, {
	pos = v(980, 259),
	paths = {17}
}}, {{
	pos = v(600, 528),
	paths = {3, 8}
}, {
	pos = v(635, 320),
	paths = {5, 6, 7, 9, 10, 11}
}, {
	pos = v(615, 554),
	paths = {16}
}, {
	pos = v(615, 496),
	paths = {15}
}, {
	pos = v(615, 434),
	paths = {12}
}, {
	pos = v(615, 371),
	paths = {13}
}, {
	pos = v(870, 309),
	paths = {14}
}, {
	pos = v(870, 259),
	paths = {17}
}}, {{
	pos = v(420, 530),
	paths = {3, 8, 9}
}, {
	pos = v(455, 338),
	paths = {7, 10, 11}
}, {
	pos = v(610, 300),
	paths = {5, 6}
}, {
	pos = v(490, 554),
	paths = {16}
}, {
	pos = v(490, 496),
	paths = {15}
}, {
	pos = v(490, 434),
	paths = {12}
}, {
	pos = v(490, 371),
	paths = {13}
}, {
	pos = v(730, 309),
	paths = {14}
}, {
	pos = v(730, 259),
	paths = {17}
}}, {{
	pos = v(320, 520),
	paths = {2, 3, 8, 9}
}, {
	pos = v(400, 366),
	paths = {7, 10, 11}
}, {
	pos = v(390, 554),
	paths = {16}
}, {
	pos = v(390, 496),
	paths = {15}
}, {
	pos = v(390, 434),
	paths = {12}
}, {
	pos = v(390, 371),
	paths = {13}
}, {
	pos = v(630, 309),
	paths = {14}
}, {
	pos = v(630, 259),
	paths = {17}
}}}
tt.nodes_paths_activate_steps = {{{
	pos = v(690, 554),
	paths = {16}
}, {
	pos = v(690, 496),
	paths = {15}
}, {
	pos = v(690, 434),
	paths = {12}
}, {
	pos = v(690, 371),
	paths = {13}
}, {
	pos = v(690, 309),
	paths = {14}
}, {
	pos = v(690, 259),
	paths = {17}
}}, {{
	pos = v(524, 554),
	paths = {16}
}, {
	pos = v(524, 496),
	paths = {15}
}, {
	pos = v(524, 434),
	paths = {12}
}, {
	pos = v(524, 371),
	paths = {13}
}, {
	pos = v(524, 309),
	paths = {14}
}, {
	pos = v(524, 259),
	paths = {17}
}}, {{
	pos = v(370, 554),
	paths = {16}
}, {
	pos = v(370, 496),
	paths = {15}
}, {
	pos = v(370, 434),
	paths = {12}
}, {
	pos = v(370, 371),
	paths = {13}
}, {
	pos = v(370, 309),
	paths = {14}
}, {
	pos = v(370, 259),
	paths = {17}
}}, {{
	pos = v(210, 554),
	paths = {16}
}, {
	pos = v(210, 496),
	paths = {15}
}, {
	pos = v(210, 434),
	paths = {12}
}, {
	pos = v(210, 371),
	paths = {13}
}, {
	pos = v(210, 309),
	paths = {14}
}, {
	pos = v(210, 259),
	paths = {17}
}}, {{
	pos = v(75, 554),
	paths = {16}
}, {
	pos = v(75, 496),
	paths = {15}
}, {
	pos = v(75, 434),
	paths = {12}
}, {
	pos = v(75, 371),
	paths = {13}
}, {
	pos = v(75, 309),
	paths = {14}
}, {
	pos = v(75, 259),
	paths = {17}
}}}
tt.nodes_paths_block_grid = {{{
	to_y = 21,
	from_x = 75,
	to_x = 88,
	from_y = 39
}, {
	to_y = 15,
	from_x = 82,
	to_x = 88,
	from_y = 21
}}, {{
	to_y = 21,
	from_x = 64,
	to_x = 75,
	from_y = 39
}, {
	to_y = 15,
	from_x = 71,
	to_x = 82,
	from_y = 21
}}, {{
	to_y = 21,
	from_x = 51,
	to_x = 63,
	from_y = 36
}, {
	to_y = 15,
	from_x = 62,
	to_x = 82,
	from_y = 21
}}, {{
	to_y = 21,
	from_x = 45,
	to_x = 51,
	from_y = 36
}}, {{
	to_y = 21,
	from_x = 40,
	to_x = 45,
	from_y = 36
}}}
tt.thunder_template = "fx_boss_stage_40_walk_thunders"
tt.walk_thunders_offset = {v(600, -190), v(400, -200), v(510, -150), v(380, -100), v(550, 30), v(420, 0), v(500, 100), v(350, 150), v(500, 200), v(400, 200)}

-- ===== KR6 stage 08 boss（推车兽人酋长 Acaroth）+ 战斗子实体 =====
tt = RT("enemy_boss_stage_208", "boss")
AC(tt, "melee", "timed_attacks", "auras")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(60, 0)
tt.health.armor = 0
tt.health.dead_lifetime = 100
tt.health.hp_max = {7840, 10080, 11200, 18200}
tt.health_bar.offset = v(-40, 110)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "kr6_info_portraits_enemies_0016"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_boss_stage_208.update
tt.motion.max_speed = 13.44
tt.render.sprites[1].prefix = "boss_stage_208_cartDef"
tt.render.sprites[1].exo = true
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk", "walk", "walk"}
tt.render.sprites[1].draw_order = DO_ENEMY_BIG
tt.unit.can_explode = false
tt.unit.hit_offset = v(-40, 40)
tt.unit.marker_offset = v(-40, 0)
tt.unit.mod_offset = v(-40, 30)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.unit.fade_time_after_death = 3
tt.unit.fade_duration_after_death = 0.3
tt.vis.flags = bor(F_ENEMY, F_BOSS)
-- F_BLOCK 不内联到模板：推车阶段由脚本 bans_add(F_BLOCK)，卸车（转阶段）时 bans_remove(F_BLOCK)，
-- 否则引用计数接口无法把内联在模板默认值里的 F_BLOCK 去掉，落地后仍不可拦截。
tt.vis.bans = bor(F_INSTAKILL, F_STUN)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].disabled = true
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_min = 138
tt.melee.attacks[1].damage_max = 184
tt.melee.attacks[1].damage_radius = 75
tt.melee.attacks[1].damage_type = bor(DAMAGE_PHYSICAL, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_decal = "decal_boss_stage_208"
tt.melee.attacks[1].hit_time = fts(24)
tt.melee.attacks[1].hit_offset = v(75, 0)
tt.melee.attacks[1].uninterruptible = true
tt.melee.attacks[1].vis_flags = F_AREA
tt.melee.attacks[1].sound = "Stage08OrcChieftainBasicAttack"
tt.melee.attacks[1].sound_args = {
	delay = fts(16)
}
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].animation = "shout"
tt.timed_attacks.list[1].disabled = true
tt.timed_attacks.list[1].cooldown = 15
tt.timed_attacks.list[1].min_targets = 3
tt.timed_attacks.list[1].range = 1200
tt.timed_attacks.list[1].auras = {"aura_boss_stage_208_shout_stun", "aura_boss_stage_208_shout_buff"}
tt.timed_attacks.list[1].cast_time = fts(12)
tt.timed_attacks.list[1].vis_flags = bor(F_AREA)
tt.timed_attacks.list[1].vis_bans = bor(F_FLYING)
tt.timed_attacks.list[1].sound = "TowerKnightsOrderResilienceCast"
tt.ui.click_rect = r(-70, 0, 140, 100)
tt.is_pushing_cart = true
tt.speed_cart = 16
tt.speed_cart_rage = 100
tt.normal_speed = 16
tt.rage_hp = 0.7
tt.nodes_to_enrage = 30 + 75
tt.nodes_knockback = 30
tt.loop_walk_every = 8
tt.sound_walk_loop = "Stage08OrcChieftainMoveCartWalk"
tt.sound_death = "Stage08OrcChieftainDeath"
tt.sound_angry = "Stage08StagePhase3Run"
tt.sound_explosion = "Stage08StagePhase3CartExplosion"
tt.explosion_fx = "fx_boss_stage_208_explosion"
tt.fly_bullet = "bullet_boss_stage_208_fly"
tt.sound_steps_t = "controller_stage_208_boss_sound_steps"

tt = RT("decal_boss_stage_208", "decal_timed")
tt.render.sprites[1].prefix = "boss_stage_208_attack_decalDef"
tt.render.sprites[1].name = "decal"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_DECALS

tt = RT("decal_boss_stage_208_fly_shadow", "decal")
tt.render.sprites[1].prefix = "boss_stage_208_fly_shadowDef"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].animated = true
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_DECALS

tt = RT("ps_boss_stage_208_fly", "particle_system")
tt.particle_system.animated = true
tt.particle_system.loop = false
tt.particle_system.z = Z_BULLET_PARTICLES
tt.particle_system.name = "stage_208_boss_particles_run"
tt.particle_system.particle_lifetime = {fts(14), fts(14)}
tt.particle_system.emission_rate = 5
tt.particle_system.emit_offset = vv(0)
tt.particle_system.emit_area_spread = v(10, 10)

tt = RT("fx_boss_stage_208_explosion", "fx")
tt.render.sprites[1].prefix = "boss_stage_208_explosionsDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS_SKY

tt = RT("bullet_boss_stage_208_fly", "bomb")
tt.bullet.damage_min = 0
tt.bullet.damage_max = 0
tt.bullet.damage_radius = 0
tt.bullet.flight_time = fts(25)
tt.bullet.hit_fx = nil
tt.bullet.hit_decal = nil
tt.bullet.pop_chance = 0
tt.bullet.align_with_trajectory = false
tt.bullet.rotation_speed = nil
tt.bullet.particles_name = "ps_boss_stage_208_fly"
tt.bullet.hide_radius = 0
tt.main_script.insert = scripts.bomb.insert
tt.main_script.update = scripts.bomb.update
tt.sound_events.hit_water = nil
tt.sound_events.hit = nil
tt.sound_events.insert = nil
tt.render.sprites[1].prefix = "boss_stage_208_flyDef"
tt.render.sprites[1].name = "fly"
tt.render.sprites[1].animated = true
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS
tt.screenshake_amplitude = 0.3
tt.screenshake_duration = 0.4
tt.screenshake_freq_factor = 3
tt.decal_shadow = "decal_boss_stage_208_fly_shadow"

tt = RT("aura_boss_stage_208_shout_stun", "aura")
tt.aura.radius = 1200
tt.aura.vis_flags = bor(F_AREA)
tt.aura.vis_bans = bor(F_FLYING, F_ENEMY)
tt.aura.cycles = 1
tt.aura.mod = "mod_boss_stage_208_shout_stun"
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod.update

tt = RT("aura_boss_stage_208_shout_buff", "aura")
tt.aura.radius = 1200
tt.aura.vis_flags = bor(F_AREA)
tt.aura.vis_bans = bor(F_FLYING, F_FRIEND)
tt.aura.cycles = 1
tt.aura.mods = {"mod_boss_stage_208_shout_buff_damage", "mod_boss_stage_208_shout_buff_speed"}
tt.aura.allowed_templates = {"enemy_goblin_kr6", "enemy_orc_warrior", "enemy_orc_shaman", "enemy_orc_wildling", "enemy_ogre_kr6"}
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod.update

tt = RT("mod_boss_stage_208_shout_stun", "mod_stun")
tt.modifier.duration = 2
tt.modifier.vis_flags = bor(F_MOD, F_STUN)
tt.modifier.vis_bans = bor(F_ENEMY)

tt = RT("mod_boss_stage_208_shout_buff_damage", "mod_orc_warrior_rage")
tt.inflicted_damage_factor = 2
tt.modifier.duration = 5

tt = RT("mod_boss_stage_208_shout_buff_speed", "mod_slow")
tt.slow.factor = 1.25
tt.modifier.duration = 5

-- ==================== KR6 stage 10 / 11 / 13 Boss + 战斗子实体 ====================
-- KR6 balance.enemies.*.boss hp 每档 ×1.375；数值全部内联。

-- ===== KR6 stage 10 boss：J.T.（jt_boss）=====
tt = RT("enemy_boss_stage_10", "boss")
AC(tt, "melee", "timed_attacks")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(60, 0)
tt.health.armor = 0
tt.health.dead_lifetime = 100
tt.health.hp_max = {9212.5, 11550, 13062.5, 15125}
tt.health_bar.offset = v(0, 130)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.i18n_key = "ENEMY_BOSS_STAGE_10"
tt.info.portrait = "kr6_info_portraits_enemies_0028"
tt.info.portrait_boss = "boss_health_bar_icon_0002"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_boss_stage_10.update
tt.motion.max_speed = 10.08
tt.render.sprites[1].prefix = "JT_stage10_unitDef"
tt.render.sprites[1].exo = true
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk", "walk_back", "walk_front"}
tt.render.sprites[1].draw_order = DO_ENEMY_BIG
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 40)
tt.unit.marker_offset = v(0, 0)
tt.unit.mod_offset = v(0, 30)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.vis.bans = bor(F_STUN, F_INSTAKILL)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_min = 165
tt.melee.attacks[1].damage_max = 220
tt.melee.attacks[1].damage_radius = 75
tt.melee.attacks[1].damage_type = bor(DAMAGE_EAT, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_time = fts(13)
tt.melee.attacks[1].hit_offset = v(75, 0)
tt.melee.attacks[1].uninterruptible = true
tt.melee.attacks[1].vis_flags = F_AREA
tt.melee.attacks[1].sound = "Stage10JTDevour"
tt.melee.attacks[1].sound_args = {
	delay = fts(13)
}
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].animation = "skill"
tt.timed_attacks.list[1].animation_tired = "tired_loop"
tt.timed_attacks.list[1].animation_tired_end = "tired_out"
tt.timed_attacks.list[1].tired_time = 3
tt.timed_attacks.list[1].aura = "aura_boss_stage_10_tower_freeze"
tt.timed_attacks.list[1].hit_decal = "decal_boss_stage_10_tower_freeze_hit"
tt.timed_attacks.list[1].icicle_controller = "controller_stage_210_jt_icicles"
tt.timed_attacks.list[1].random_icicles = 5
tt.timed_attacks.list[1].allies_icicles = 2
tt.timed_attacks.list[1].disabled = false
tt.timed_attacks.list[1].cooldown = 20
tt.timed_attacks.list[1].hit_time = fts(16)
tt.timed_attacks.list[1].vis_flags = bor(F_AREA)
tt.timed_attacks.list[1].vis_bans = bor(F_FLYING)
tt.timed_attacks.list[1].sound = "TowerKnightsOrderResilienceCast"
tt.death_rumble_fx = "fx_boss_stage_10_death"
tt.ui.click_rect = r(-70, 0, 140, 100)
tt.sound_events.defeat_chest_bang = "Stage10JTChestTaunt"
tt.sound_events.defeat_roar = "Stage10JTRoar"
tt.sound_events.defeat_rumble = "Stage10JTCaveRumble"
tt.sound_events.tower_freeze = "Stage10JTTowerFreeze"

tt = RT("aura_boss_stage_10_tower_freeze", "aura")
tt.aura.mod = "mod_boss_stage_10_tower_freeze"
tt.aura.radius = 400
tt.aura.vis_flags = bor(F_AREA)
tt.aura.vis_bans = 0
tt.aura.cycle_time = 0.6
tt.aura.duration = 1
tt.aura.max_count = 4
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod_towers.update

tt = RT("decal_boss_stage_10_tower_freeze_hit", "decal_timed")
tt.timed.runs = 1
tt.render.sprites[1].prefix = "JT_stage10_unit_decalDef"
tt.render.sprites[1].name = "skill"
tt.render.sprites[1].animated = true
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_DECALS

tt = RT("fx_boss_stage_10_death", "fx")
tt.timed.runs = 10
tt.render.sprites[1].prefix = "JT_stage10_death_debrisDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].exo = true
tt.render.sprites[1].loop = true

-- 注意：dove 的 mod_tower_stun 定义在 game_templates.lua，且晚于本文件被 require，
-- 因此不能作为父模板，这里内联其字段（parent 用 modifier）。
tt = RT("mod_boss_stage_10_tower_freeze", "modifier")
AC(tt, "render", "ui")
tt.main_script.insert = scripts.mod_boss_tower_block.insert
tt.main_script.update = scripts.mod_boss_tower_block.update
tt.main_script.remove = scripts.mod_boss_tower_block.remove
tt.modifier.vis_flags = bor(F_MOD, F_STUN)
tt.modifier.duration = 15
tt.tap_removable = true
tt.taps_to_remove = 5
tt.tut_offset = v(17, 5)
tt.anim_start = "in"
tt.anim_loop = "idle"
tt.tap_tutorial = "decal_tapping_hand"
tt.fx_out = "fx_stage_210_tower_freeze_thaw_out"
tt.end_anim_duration = fts(41)
tt.spawn_delay_max = 1
tt.render.sprites[1].prefix = "JT_stage10_unit_tower_fxDef"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].animated = true
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -10
tt.ui.click_rect = r(-50, -15, 100, 100)
tt.sound_events.free_tower = "Stage10FreeTower"

-- ===== KR6 stage 11 boss：Sarelgaz（spiders.boss_spider）=====
tt = RT("enemy_boss_stage_11", "boss")
AC(tt, "melee")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(75, -5)
tt.health.armor = 0
tt.health.magic_armor = 0.76
tt.health.dead_lifetime = 100
tt.health.hp_max = {10587.5, 12375, 15125, 16500}
tt.health_bar.offset = v(0, 110)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.i18n_key = "ENEMY_BOSS_STAGE_11"
tt.info.portrait = "kr6_info_portraits_enemies_0035"
tt.info.portrait_boss = "boss_health_bar_icon_0003"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_boss_stage_11.update
tt.motion.max_speed = 12.6
tt.render.sprites[1].prefix = "boss_stage_11Def"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].exo = true
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk_side", "walk_side", "walk_down"}
tt.render.sprites[1].angles_custom = {
	walk = {45, 115, 225, 315}
}
tt.render.sprites[1].angles_stickiness = {
	walk = 10
}
tt.render.sprites[1].draw_order = DO_ENEMY_BIG
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 40)
tt.unit.marker_offset = v(0, 0)
tt.unit.mod_offset = v(0, 30)
tt.unit.show_blood_pool = false
tt.unit.blood_color = BLOOD_GREEN
tt.unit.size = UNIT_SIZE_LARGE
tt.phases_health_thresholds = {0.75, 0.45}
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.vis.bans = bor(F_STUN, F_INSTAKILL)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 4
tt.melee.attacks[1].damage_min = 165
tt.melee.attacks[1].damage_max = 220
tt.melee.attacks[1].damage_radius = 45
tt.melee.attacks[1].damage_type = bor(DAMAGE_EAT, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_time = fts(18)
tt.melee.attacks[1].hit_offset = v(75, 0)
tt.melee.attacks[1].uninterruptible = true
tt.melee.attacks[1].sound = "Stage11SarelgazBite"
tt.melee.attacks[1].sound_args = {
	delay = fts(10)
}
tt.death_rumble_fx = "fx_boss_stage_10_death"
tt.ui.click_rect = r(-70, 0, 140, 100)
tt.ui.alert_view = true
tt.sound_events.death = "Stage11SarelgazDeath"
tt.controller_t = "controller_stage_211_spider_block_and_spawn"
tt.ascend_y = 1000
tt.descend_offset_y = 0
tt.wait_for_ascend_decal = fts(11)
tt.ascend_decal = "decal_stage_211_sarelgaz_ascent"
tt.shadow_decal = "decal_stage_211_sarelgaz_rappel_shadow"
tt.camp_prefix_t = "tower_stage_211_camp"
tt.nodes_to_consider_lost = 7
tt.loss_positions = {
	v(343.2, 382.1),
	[6] = v(622.7, 459.4),
	[3] = v(622.7, 459.4),
	[7] = v(670.6, 381.5)
}

-- ===== KR6 stage 13 boss：Moglok-Hai（deep_trolls.troll_boss）=====
tt = RT("enemy_boss_stage_213", "boss")
AC(tt, "melee")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(60, 0)
tt.health.armor = 0
tt.health.dead_lifetime = 100
tt.health.hp_max = {12600, 14700, 18200, 23800}
tt.health_bar.offset = v(0, 130)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.i18n_key = "ENEMY_BOSS_STAGE_13"
tt.info.portrait = "kr6_info_portraits_enemies_0036"
tt.info.portrait_boss = "boss_health_bar_icon_0004"
tt.main_script.insert = scripts.enemy_boss_stage_213.insert
tt.main_script.update = scripts.enemy_boss_stage_213.update
tt.sound_events.shieldbreak = "Stage13TrollKingShieldbreak"
tt.sound_events.jump = "Stage13TrollKingEntranceJump"
tt.sound_events.land = "Stage13TrollKingEntranceLand"
tt.sound_events.tower_hit_1 = "Stage13TrollKingHit1"
tt.sound_events.tower_hit_2 = "Stage13TrollKingHit2"
tt.sound_events.tower_hit_3 = "Stage13TrollKingTowerBreak"
tt.motion.max_speed = 10.92
tt.render.sprites[1].prefix = "trollbossDef"
tt.render.sprites[1].exo = true
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk", "walk", "walk"}
tt.render.sprites[1].angles_custom = {
	walk = {45, 105, 245, 315}
}
tt.render.sprites[1].draw_order = DO_ENEMY_BIG
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 40)
tt.unit.marker_offset = v(0, 0)
tt.unit.mod_offset = v(0, 60)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.vis.bans = bor(F_STUN, F_INSTAKILL)
tt.amount_of_manual_waves = 4
tt.shield_t = "decal_stage_213_boss_shield"
tt.shielded_armor = 0.98
tt.shielded_magic_armor = 0.98
tt.hit_tower_positions = {
	[11] = v(446.71, 452),
	[12] = v(580, 451)
}
tt.path_jump_alternations = {
	[12] = 11,
	[11] = 12
}
tt.path_jump_destinations = {{
	[11] = 8,
	[12] = 26
}, {
	[11] = 25,
	[12] = 29
}, {
	[11] = 28,
	[12] = 32
}, {
	[11] = 31,
	[12] = 35
}, {
	[11] = 34,
	[12] = 38
}, {
	[11] = 37,
	[12] = 38
}}
tt.shield_fly_target_pos = {
	[11] = v(1000.4, -150),
	[12] = v(-80, -150)
}
tt.shield_fly_x_variation = 30
tt.jump_target_pos = {
	[11] = v(158.3, -150),
	[12] = v(868.4, -150)
}
tt.jump_x_variation = 30
tt.land_dust = "decal_stage_213_boss_land_dust"
tt.land_decal = "decal_stage_213_boss_land_cracks"
tt.jump_dust = "decal_stage_213_boss_jump_dust"
tt.sunray_tower_health_t = "controller_stage_213_sunray_tower_health"
tt.sunray_tower_t = "tower_stage_213_sunray_tower"
tt.broken_sunray_tower_t = "tower_stage_213_broken_sunray_tower"
tt.sunray_stun = 5
tt.offstage_wait_min = 4
tt.offstage_wait_max = 6
tt.turn_off_wave_wait = 0.5
tt.jump_bullet_shieldless = "bullet_boss_stage_213_jump_shieldless"
tt.jump_bullet_shield = "bullet_boss_stage_213_jump_shield_shakeless"
tt.jump_bullet_shield_return = "bullet_boss_stage_213_jump_shield_shake"
tt.shield_bullet = "bullet_boss_stage_213_shield"
tt.shield_bullet_offset = v(0, 70)
tt.shield_hit_offset = v(54, 100)
tt.boss_tower_hit_offset = v(105, 0)
tt.boss_tower_hit_fx = "fx_stage_213_boss_hit_tower"
tt.boss_strike = "decal_stage_213_boss_strik_tower_cinematic"
tt.anim_hit_tower = "DestroyTower"
tt.anim_destroy_tower = "Loss"
tt.anim_loop_scream = "LossLoop"
tt.hit_tower_hit_time = fts(46)
tt.anim_sunray_tower_receive_hit = "attack"
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_min = 173
tt.melee.attacks[1].damage_max = 288
tt.melee.attacks[1].damage_radius = 75
tt.melee.attacks[1].damage_type = bor(DAMAGE_PHYSICAL, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_time = fts(28)
tt.melee.attacks[1].hit_decal = "decal_stage_213_boss_hit_fx"
tt.melee.attacks[1].hit_offset = v(75, 0)
tt.melee.attacks[1].uninterruptible = true
tt.melee.attacks[1].vis_flags = F_AREA
tt.melee.attacks[1].sound = "Stage13TrollKingBasicAttack"
tt.melee.attacks[1].sound_args = {
	delay = fts(28)
}
tt.ui.click_rect = r(-45, 10, 90, 100)

-- stage 13 boss 投射物
tt = RT("bullet_boss_stage_213_shield", "bomb")
tt.bullet.flight_time = fts(50)
tt.bullet.pop_chance = 0
tt.bullet.align_with_trajectory = false
tt.bullet.rotation_speed = 10
tt.bullet.particles_name = "ps_boss_stage_213_flying_shield"
tt.bullet.hide_radius = 0
tt.bullet.hit_fx = nil
tt.bullet.hit_decal = nil
-- 敌方炮弹：伤害目标是玩家的士兵/英雄，必须用 enemy_bomb.update（damage_bans=F_ENEMY）。
-- 用 scripts.bomb.update 只会对敌人（F_ENEMY）造成伤害。
tt.bullet.damage_bans = F_ENEMY
tt.main_script.insert = scripts.bomb.insert
tt.main_script.update = scripts.enemy_bomb.update
tt.sound_events.hit_water = nil
tt.sound_events.hit = nil
tt.sound_events.insert = nil
tt.render.sprites[1].prefix = "trollboss_shieldflyDef"
tt.render.sprites[1].name = "spindependingonvelocity"
tt.render.sprites[1].animated = true
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_BULLETS
tt.decal_shadow = "decal_boss_stage_213_shield_fly_shadow"

tt = RT("bullet_boss_stage_213_jump_shieldless", "bomb")
tt.bullet.flight_time = fts(48)
tt.bullet.hit_fx = "decal_stage_213_boss_land_cracks"
tt.bullet.hit_decal = "decal_stage_213_boss_land_dust"
tt.bullet.pop_chance = 0
tt.bullet.align_with_trajectory = false
tt.bullet.rotation_speed = nil
tt.bullet.hide_radius = 0
tt.bullet.anim_rising = "jumpup"
tt.bullet.anim_rising_loops = false
tt.bullet.anim_falling = "jumpdown"
tt.bullet.anim_falling_loops = false
-- 敌方炮弹：boss 跳跃落点伤害玩家士兵/英雄，用 enemy_bomb.update（damage_bans=F_ENEMY）。
tt.bullet.damage_bans = F_ENEMY
tt.main_script.insert = scripts.bomb.insert
tt.main_script.update = scripts.enemy_bomb.update
tt.sound_events.hit_water = nil
tt.sound_events.hit = nil
tt.sound_events.insert = nil
tt.render.sprites[1].prefix = "trollbossDef"
tt.render.sprites[1].name = "jumpup"
tt.render.sprites[1].animated = true
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_BULLETS
tt.decal_shadow = "decal_boss_stage_213_fly_shadow"

tt = RT("bullet_boss_stage_213_jump_shield_shakeless", "bullet_boss_stage_213_jump_shieldless")
tt.render.sprites[1].name = "jumpupshield"
tt.bullet.anim_rising = "jumpupshield"
tt.bullet.anim_falling = "jumpdownshield"

tt = RT("bullet_boss_stage_213_jump_shield_shake", "bullet_boss_stage_213_jump_shield_shakeless")
tt.screenshake_amplitude = 1
tt.screenshake_duration = 0.5
tt.screenshake_freq_factor = 2

tt = RT("decal_boss_stage_213_fly_shadow", "decal")
tt.render.sprites[1].name = "decal_flying_shadow_big"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_DECALS

tt = RT("decal_boss_stage_213_shield_fly_shadow", "decal")
tt.render.sprites[1].name = "decal_flying_shadow_big"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_DECALS

tt = RT("fx_boss_stage_213_land", "fx")
tt.timed.runs = 1
tt.render.sprites[1].prefix = "trollboss_leveldecowhenlandDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true

tt = RT("ps_boss_stage_213_flying_shield", "particle_system")
tt.particle_system.animated = true
tt.particle_system.loop = false
tt.particle_system.z = Z_BULLET_PARTICLES
tt.particle_system.name = "trollboss_shieldfly_trail_run"
tt.particle_system.particle_lifetime = {fts(15), fts(15)}
tt.particle_system.emission_rate = 10
tt.particle_system.emit_rotation_spread = math.pi * 2
tt.particle_system.emit_spread = math.pi * 2

-- ===== KR6 stage 15 boss：Lord Blackburn（lord_blackburn_boss）=====
tt = RT("enemy_boss_stage_215", "boss")
AC(tt, "melee", "timed_attacks")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(60, 0)
tt.health.armor = {0.5, 0.6, 0.6, 0.74}
tt.health.dead_lifetime = 100
tt.health.hp_max = {12600, 15400, 16800, 19600}
tt.health_bar.offset = v(0, 85)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.i18n_key = "ENEMY_BOSS_STAGE_215"
tt.info.portrait = "kr6_info_portraits_enemies_0060"
tt.info.portrait_boss = "boss_health_bar_icon_0005"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_boss_stage_215.update
tt.motion.max_speed = 10.08
tt.render.sprites[1].prefix = "blackburnDef"
tt.render.sprites[1].exo = true
tt.render.sprites[1].name = "fromspawntoidle"
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk"}
tt.render.sprites[1].draw_order = DO_ENEMY_BIG
tt.render.sprites[1].scale = vv(1.07)
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 40)
tt.unit.marker_offset = v(0, 0)
tt.unit.mod_offset = v(0, 30)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.vis.bans = bor(F_STUN, F_INSTAKILL)
tt.safe_area_to_jump = 200
tt.start_path = 1
tt.start_node = 50
tt.fall_death_aura = "aura_stage_215_lord_blackburn"
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].animation = "attack1"
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].damage_min = 202
tt.melee.attacks[1].damage_max = 259
tt.melee.attacks[1].damage_radius = 75
tt.melee.attacks[1].damage_type = bor(DAMAGE_TRUE, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_time = fts(12)
tt.melee.attacks[1].hit_offset = v(65, 15)
tt.melee.attacks[1].hit_fx = "fx_boss_stage_215_hit"
tt.melee.attacks[1].uninterruptible = true
tt.melee.attacks[1].vis_flags = F_AREA
tt.melee.attacks[1].sound_hit = "Stage15BlackburnBasicAttack"
tt.timed_attacks.list[1] = CC("custom_attack")
tt.timed_attacks.list[1].animation = "attack2"
tt.timed_attacks.list[1].aura = "aura_boss_stage_215_tower_block"
tt.timed_attacks.list[1].damage_aura = "aura_boss_stage_215_tower_block_damage"
tt.timed_attacks.list[1].hit_decal = "decal_boss_stage_215_tower_block_hit_anticipation"
tt.timed_attacks.list[1].hit_fx = "fx_boss_stage_215_tower_block_hit"
tt.timed_attacks.list[1].disabled = false
tt.timed_attacks.list[1].cooldown = 18
tt.timed_attacks.list[1].hit_time = fts(24)
tt.timed_attacks.list[1].vis_flags = bor(F_AREA)
tt.timed_attacks.list[1].vis_bans = bor(F_FLYING)
tt.timed_attacks.list[1].sound = "Stage15BossBlackburnBlockTower"
tt.shadow_decal = "decal_boss_stage_215_shadow"
tt.death_decal = "decal_boss_stage_215_death"
tt.sound_death = "Stage15BlackburnDefeat"
tt.sound_events.defeat_chest_bang = "Stage10JTChestTaunt"
tt.sound_events.defeat_roar = "Stage10JTRoar"
tt.sound_events.defeat_rumble = "Stage10JTCaveRumble"
tt.sound_events.tower_freeze = "Stage10JTTowerFreeze"
tt.sound_events.insert = "Stage15BlackburnJumpIn"
tt.sound_events.insert_args = {
	delay = 3.4
}
tt.ui.click_rect = r(-50, -5, 90, 90)

tt = RT("fx_boss_stage_215_hit", "decal_timed")
tt.timed.runs = 1
tt.render.sprites[1].prefix = "enemy_boss_stage_215_attack_1_hit"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_EFFECTS

tt = RT("fx_boss_stage_215_tower_block_hit", "decal_timed")
tt.timed.runs = 1
tt.render.sprites[1].prefix = "enemy_boss_stage_215_attack_2_fx"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_EFFECTS

tt = RT("decal_boss_stage_215_tower_block_hit_anticipation", "decal_timed")
tt.timed.runs = 1
tt.render.sprites[1].prefix = "enemy_boss_stage_215_attack_2_decal"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_DECALS

tt = RT("decal_boss_stage_215_shadow", "decal")
tt.render.sprites[1].name = "decal_flying_shadow"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_DECALS

tt = RT("decal_boss_stage_215_death", "decal")
tt.render.sprites[1].prefix = "BB_LoseDef"
tt.render.sprites[1].name = "end"
tt.render.sprites[1].exo = true
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS

tt = RT("decal_entity_marker_soldier_med", "decal_entity_marker_soldier_small")
tt.render.sprites[1].scale = vv(1.7)

tt = RT("decal_entity_marker_soldier_big", "decal_entity_marker_soldier_small")
tt.render.sprites[1].scale = vv(2)

tt = RT("decal_entity_marker_hero_small", "decal_entity_marker_soldier_small")
tt.render.sprites[1].name = "selected_hero_small"

tt = RT("decal_entity_marker_hero_med", "decal_entity_marker_hero_small")
tt.render.sprites[1].scale = vv(1.7)

tt = RT("aura_boss_stage_215_tower_block", "aura")
tt.aura.mods = {"mod_boss_stage_215_tower_block", "mod_boss_stage_215_tower_block_visuals"}
tt.aura.radius = 250
tt.aura.vis_flags = bor(F_AREA)
tt.aura.vis_bans = 0
tt.aura.cycle_time = 0.6
tt.aura.duration = 1
tt.aura.max_count = 4
tt.main_script.insert = scripts.aura_apply_mod.insert
tt.main_script.update = scripts.aura_apply_mod_towers.update

tt = RT("aura_boss_stage_215_tower_block_damage", "aura")
tt.aura.radius = 100
tt.aura.vis_flags = bor(F_AREA, F_FRIEND)
tt.aura.vis_bans = bor(F_ENEMY, F_FLYING)
tt.aura.cycles = 1
tt.aura.cycle_time = 0
tt.aura.duration = 1e+99
tt.aura.damage_min = 202
tt.aura.damage_max = 259
tt.aura.damage_type = DAMAGE_PHYSICAL
tt.main_script.update = scripts.aura_apply_damage.update

-- 注意：dove 的 mod_tower_stun 定义在 game_templates.lua，且晚于本文件被 require，
-- 因此不能作为父模板，这里内联其字段（parent 用 modifier）。
tt = RT("mod_boss_stage_215_tower_block", "modifier")
tt.modifier.duration = 4
tt.modifier.vis_flags = bor(F_MOD, F_STUN)
tt.main_script.insert = scripts.mod_tower_stun.insert
tt.main_script.update = scripts.mod_tower_stun.update
tt.main_script.remove = scripts.mod_tower_stun.remove

tt = RT("mod_boss_stage_215_tower_block_visuals", "modifier")
AC(tt, "render", "tween")
tt.modifier.duration = 4
tt.main_script.update = scripts.mod_utils.wait_then_remove_update
tt.main_script.remove = scripts.tween_utils.reverse_remove
tt.render.sprites[1].prefix = "enemy_boss_stage_215_attack_2_stun"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].loop = true
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -10
tt.tween.props[1].keys = {{0, 0}, {fts(10), 255}}
tt.tween.props[1].name = "alpha"
tt.tween.remove = false
tt.tween.reverse = false
tt.tween.run_once = true
tt.tween.disabled = false
tt.tween_prop_replace = {fts(5), 255}

-- ============================================================
-- KR6 stage 18（最终关）Veznan / Moloch 支援 FX
-- 注：stage_218 专属的 controller/decal/bullet/mod/tunnel 模板由
--     level218.lua 热注册（Group A），这里只补齐通用 veznan FX。
-- ============================================================
tt = RT("fx_veznan_bolt_hit", "fx")
tt.render.sprites[1].name = "veznan_fx_bolt_hit"
tt.render.sprites[1].z = Z_OBJECTS_SKY

tt = RT("fx_veznan_hit_rojo", "fx")
tt.render.sprites[1].name = "veznan_fx_hit_rojo"

tt = RT("fx_veznan_explosion_bolt", "fx")
tt.render.sprites[1].name = "veznan_fx_explosion_bolt"

tt = RT("fx_veznan_f1_bolt_spawn", "fx")
tt.render.sprites[1].name = "veznan_fx_f1_bolt_spawn"
tt.render.sprites[1].z = Z_OBJECTS_SKY

tt = RT("fx_veznan_f2_bolt_spawn", "fx")
tt.render.sprites[1].name = "veznan_fx_f2_bolt_spawn"

tt = RT("fx_veznan_fogonazo", "fx")
tt.render.sprites[1].name = "veznan_fx_fogonazo"

tt = RT("fx_veznan_teleport", "fx")
tt.render.sprites[1].prefix = "teleportDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -2

tt = RT("fx_veznan_heal", "fx")
tt.render.sprites[1].name = "veznan_fx_heal"

tt = RT("fx_veznan_heal_decal", "fx")
tt.render.sprites[1].prefix = "heal_decalDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].z = Z_DECALS

tt = RT("fx_veznan_healpump", "fx")
tt.render.sprites[1].prefix = "healpump_decalDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true

tt = RT("fx_veznan_shockwave", "fx")
tt.render.sprites[1].prefix = "shockwaveDef"
tt.render.sprites[1].name = "run"
tt.render.sprites[1].exo = true
tt.render.sprites[1].scale = vv(0.3)

tt = RT("fx_veznan_shockwave_full", "fx_veznan_shockwave")
tt.render.sprites[1].scale = nil

tt = RT("fx_veznan_ghost_out", "fx")
tt.render.sprites[1].name = "veznan_fx_ghost_projectile_out"

tt = RT("fx_veznan_summon_explosion", "fx")
tt.render.sprites[1].name = "veznan_fx_summon_explosion"

tt = RT("fx_veznan_desintegracion_chica", "fx")
AC(tt, "tween")
tt.render.sprites[1].name = "veznan_fx_desintegracion_chica"
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -5
tt.timed.runs = 1e+99
tt.tween.remove = true
tt.tween.props[1].keys = {{0, 255}, {1.5, 255}, {2.5, 0}}

tt = RT("fx_veznan_desintegracion_grande", "fx")
AC(tt, "tween")
tt.render.sprites[1].name = "veznan_fx_desintegracion_grande"
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[1].sort_y_offset = -5
tt.timed.runs = 1e+99
tt.tween.remove = true
tt.tween.props[1].keys = {{0, 255}, {1.5, 255}, {2.5, 0}}

tt = RT("ps_veznan_f1_bolt_trail", "particle_system")
tt.particle_system.animated = true
tt.particle_system.loop = false
tt.particle_system.name = "veznan_fx_f1_bolt_trail"
tt.particle_system.emission_rate = 50
tt.particle_system.animation_fps = 60
tt.particle_system.track_rotation = true
tt.particle_system.z = Z_OBJECTS_SKY

tt = RT("ps_veznan_f2_bolt_trail", "particle_system")
tt.particle_system.animated = true
tt.particle_system.loop = false
tt.particle_system.name = "veznan_fx_f2_bolt_trail"
tt.particle_system.emission_rate = 50
tt.particle_system.animation_fps = 60
tt.particle_system.track_rotation = true

tt = RT("ps_veznan_ghost_trail", "particle_system")
tt.particle_system.animated = true
tt.particle_system.loop = false
tt.particle_system.name = "veznan_fx_ghost_projectile_trail"
tt.particle_system.emission_rate = 30
tt.particle_system.animation_fps = 60
tt.particle_system.track_rotation = true

tt = RT("fx_screen_white_flash", "decal_tween")
tt.pos = v(512, 384)
-- dove 没有 KR6 的 _1x1_white 内置贴图，改用常驻图集 go_towers_group6 里的白色方块
tt.render.sprites[1].name = "square_ffffff"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_SCREEN_FIXED
tt.render.sprites[1].scale = vv(80)
tt.render.sprites[1].alpha = 0
tt.tween.props[1].keys = {{0, 0}, {fts(2), 255}, {fts(15), 255}, {fts(35), 0}}

-- ============================================================
-- enemy_stage_218_veznan_illusion / enemy_stage_218_veznan
-- ============================================================
tt = RT("enemy_stage_218_veznan_illusion", "boss")
AC(tt, "melee", "death_spawns")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(40, 0)
tt.health.hp_max = {7790.75, 9165.75, 10540.75, 11915.75}
tt.health.dead_lifetime = 100
tt.health_bar.offset = v(0, 60)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_LARGE
tt.info.i18n_key = "EB_VEZNAN"
tt.info.portrait = "kr6_info_portraits_enemies_0069"
tt.info.portrait_boss = "boss_health_bar_icon_0006"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_stage_218_veznan_illusion.update
tt.motion.max_speed = 8.4
tt.render.sprites[1].prefix = "veznan_fase2Def"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].exo = true
tt.render.sprites[1].scale = vv(1.2)
tt.render.sprites[1].angles = {}
tt.render.sprites[1].angles.walk = {"walk", "walk_up", "walk_down"}
tt.render.sprites[1].draw_order = DO_ENEMY_BIG
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].prefix = "auraDef"
tt.render.sprites[2].name = "idle"
tt.render.sprites[2].exo = true
tt.render.sprites[2].loop = true
tt.render.sprites[2].ignore_start = true
tt.render.sprites[2].z = Z_OBJECTS
tt.render.sprites[2].sort_y_offset = 1
tt.aura_fade_time = 0.5
tt.unit.can_explode = false
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_MEDIUM
tt.unit.hit_offset = v(0, 26)
tt.unit.mod_offset = v(0, 19)
tt.vis.bans = bor(F_STUN, F_INSTAKILL)
tt.spawn_delay = 4
tt.melee.cooldown = 2.2
tt.melee.order = {1}
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].animation = "mele_1"
tt.melee.attacks[1].chance = 1
tt.melee.attacks[1].shared_cooldown = true
tt.melee.attacks[1].cooldown = 2.2
tt.melee.attacks[1].damage_min = 275
tt.melee.attacks[1].damage_max = 385
tt.melee.attacks[1].damage_radius = 75
tt.melee.attacks[1].damage_type = bor(DAMAGE_PHYSICAL, DAMAGE_NO_DODGE)
tt.melee.attacks[1].hit_time = fts(28)
tt.melee.attacks[1].hit_offset = v(40, 18)
tt.melee.attacks[1].hit_fx = "fx_veznan_hit_rojo"
tt.melee.attacks[1].hit_fx_flip = true
tt.melee.attacks[1].sound_hit = "Stage218BossVeznanBasicAttackCast"
tt.melee.attacks[1].uninterruptible = true
tt.melee.attacks[1].vis_flags = F_AREA
tt.cast_time = 1
tt.skill_master_delay = 2
tt.melee_engage = {
	cooldown = 0,
	duration = 3
}
tt.gem_blast_animation = "bolt"
tt.gem_blast_shot_time = fts(57)
tt.disable_animation = "tower_stun"
tt.gem_blast = {
	min_radius = 100,
	cooldown = 5,
	count = 1,
	radius = 260
}
tt.gem_blast_bullet_t = "bullet_stage_218_veznan_gem_blast_f2"
tt.gem_blast_spawn_fx = "fx_veznan_f2_bolt_spawn"
tt.gem_blast_muzzle_offset = v(14, 102)
tt.gem_blast_vis_flags = bor(F_RANGED)
tt.gem_blast_vis_bans = 0
tt.gem_blast_sound = "Stage218BossVeznanBoltCast"
tt.gem_blast_release_sound = "Stage218BossVeznanBoltRelease"
tt.disable = {
	cooldown = 15,
	count = 2,
	radius = 300
}
tt.disable_mod_t = "mod_stage_218_veznan_tower_jail"
tt.disable_cast_sound = "EnemyDarkDiscipleTowerTetherSummon"
tt.illusion_death_animation = "death_fake"
tt.illusion_death_sound = "Stage218BossVeznanIllusionDeath"
tt.death_blast = {
	radius = 200,
	soul_time = 2,
	soul_offset_x = 150,
	soul_offset_y = {200, 300},
	death_soul_count = 15
}
tt.death_blast_bullet_t = "bullet_stage_218_veznan_soul_release"
tt.death_blast_action_time = fts(40)
tt.death_blast_stagger = fts(2)
tt.death_souls_action_time = fts(50)
tt.death_souls_stagger = fts(7)
tt.death_blast_shockwave_fx = "fx_veznan_shockwave"
tt.death_blast_shockwave_action_time = fts(50)
tt.death_spawns_lead_time = fts(22)
tt.death_blast_flash_fx = "fx_veznan_fogonazo"
tt.death_blast_flash_soul_time = fts(4)
tt.death_blast_soul_disintegrate_time = fts(4)
tt.death_blast_disintegrate_kill_time = fts(4)
tt.death_blast_disintegrate_fx = "fx_veznan_desintegracion_grande"
tt.death_spawns.name = "enemy_demon_lord"
tt.death_spawns.no_spawn_damage_types = DAMAGE_ALL_TYPES
tt.reveal_fx = "fx_demon_flareon_explosion"
tt.skill_stagger = 4
tt.wave_illusions = "Boss_1"
tt.real_template = "enemy_stage_218_veznan"
tt.ui.click_rect = r(-18, 0, 36, 45)

tt = RT("enemy_stage_218_veznan", "enemy_stage_218_veznan_illusion")
tt.main_script.update = scripts.enemy_stage_218_veznan.update
tt.info.portrait = "kr6_info_portraits_enemies_0069"
tt.death_spawns.name = nil
tt.real_overrides = {
	hp_max = {8248.625, 9623.625, 10998.625, 13748.625},
	center_reveal = true,
	disable_towers_off = true
}
tt.reveal_full_heal = true
tt.render.sprites[2].prefix = "aura_bossDef"
tt.render.sprites[3] = CC("sprite")
tt.render.sprites[3].prefix = "aura_rayDef"
tt.render.sprites[3].name = "idle"
tt.render.sprites[3].exo = true
tt.render.sprites[3].loop = false
tt.render.sprites[3].hidden = true
tt.render.sprites[3].ignore_start = true
tt.render.sprites[3].z = Z_OBJECTS
tt.render.sprites[3].sort_y_offset = -1
tt.siphon = {
	cooldown = 7,
	count = 5,
	radius = 250,
	min_radius = 0,
	damage_min = 605,
	damage_max = 825,
	heal_per_soul = 100,
	soul_time = 0.5,
	stagger = 0.25
}
tt.siphon_bullet_t = "bullet_stage_218_veznan_soul"
tt.siphon_animations = {"lifesteal_in", "lifesteal_loop", "lifesteal_out"}
tt.siphon_shoot_time = fts(18)
tt.siphon_vis_flags = bor(F_RANGED)
tt.siphon_vis_bans = 0
tt.siphon_sound = "Stage218BossVeznanSoulSiphonCast"
tt.siphon_flash_fx = "fx_veznan_fogonazo"
tt.siphon_flash_soul_time = fts(4)
tt.siphon_soul_disintegrate_time = fts(4)
tt.siphon_disintegrate_kill_time = fts(4)
tt.siphon_heal_fx = "fx_veznan_heal"
tt.siphon_cast_decal = "fx_veznan_heal_decal"
tt.siphon_arrive_fx = "fx_veznan_ghost_out"
tt.siphon_disintegrate_fx = "fx_veznan_desintegracion_grande"
tt.siphon_catch_offset = v(24, 35)
tt.death_animations = {"death_in", "death_loop", "death_out"}
tt.death_sound = "Stage218BossVeznanDeathFullSeq"
tt.death_loop_time = 7
tt.death_cam_in = {
	time = 1.5,
	zoom = 1.5
}
tt.death_cam_out = {
	zoom = 1,
	time = 1.5,
	pos = v(512, 384)
}
tt.death_end_flash_fx = "fx_screen_white_flash"
tt.death_end_shake = {
	freq_factor = 6,
	amplitude = 0.8,
	duration = fts(50)
}
tt.death_end_shake_lead = fts(5)
tt.death_loop_shockwave_fx = "fx_veznan_shockwave_full"
tt.death_loop_shake = {
	freq_factor = 6,
	amplitude = 0.6,
	duration = fts(30)
}
tt.death_loop_soul_t = "bullet_stage_218_veznan_soul_escape"
tt.death_loop_soul_delay = {fts(5), fts(1)}
tt.death_loop_soul_delay_tail_ptg = 0.15
tt.death_loop_soul_offset = v(0, 50)
tt.death_loop_soul_time = 1
tt.center_reveal = true
tt.disable_towers_off = true
tt.center_reveal_fx = "fx_veznan_teleport"
tt.center_reveal_sound = "Stage218BossVeznanMidCinematicTeleportIn"
tt.center_reveal_pos = v(506, 372)
tt.center_reveal_path = 15
tt.center_reveal_show_time = fts(16)
tt.death_teleport_cam = {
	time = 0.6,
	zoom = 1.5
}
tt.center_reveal_shockwave_fx = "fx_veznan_shockwave_full"
tt.wave_real = "Boss_2"
tt.reveal = {
	loop_time = 4,
	soul_count = 12,
	soul_time = 0.8,
	soul_fade = 0.3,
	soul_offset_x = 250,
	soul_offset_y = {200, 300},
	soul_curve = {60, 120},
	taunt_pre_delay = 1,
	taunt_post_delay = 1,
	hero_damage_min = 0,
	hero_damage_max = 0,
	hero_stun_duration = 14
}
tt.reveal_animations = {"in_reveal_boss", "loop_reveal_boss", "end_reveal_boss"}
tt.reveal_in_sound = "Stage218BossVeznanMidCinematicExplosion"
tt.reveal_bullet_t = "bullet_stage_218_veznan_soul_reveal"
tt.reveal_cast_decal = "fx_veznan_heal_decal"
tt.reveal_catch_offset = v(0, 26)
tt.reveal_taunt_animation = "idle"
tt.reveal_taunt_balloon = "TAUNT_STAGE_18_BOSS_0002"
tt.reveal_taunt_balloon_offset = v(0, 65)
tt.reveal_hero_stun_mod = "mod_stage_218_veznan_reveal_stun"

-- =====================================================================
-- KR6 stage 21 (Kingpin) bosses
-- =====================================================================
tt = RT("enemy_boss_bandit", "boss")
AC(tt, "timed_attacks", "death_spawns")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(60, 0)
tt.health.armor = 0.2
tt.health.dead_lifetime = 100
tt.health.hp_max = {4900, 5600, 7000, 9100}
tt.health_bar.offset = v(0, 106)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_LARGE
tt.info.fn = scripts.enemy_boss_bandit.get_info
tt.info.i18n_key = "ENEMY_BOSS_BANDIT"
tt.info.portrait = "kr6_info_portraits_enemies_0070"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_boss_bandit.update
tt.motion.max_speed = 8.4
tt.intro_speed = 35
tt.intro_bomb_release_time = fts(27)
tt.intro_bomb_offset = v(25, 104)
tt.intro_sound = "Stage21PreBossKingpinLackeysEnter"
tt.intro_in_boss_sounds = {{0, "Stage21PreBossKingpinGoldDiveDive"}}
tt.bomb_throw_sound = "Stage21IntroHuntersBombsThrow"
tt.render.sprites[1].prefix = "kingpin_boss_carroDef"
tt.render.sprites[1].name = "walk"
tt.render.sprites[1].exo = true
tt.render.sprites[1].angles = {
	walk = {"walk", "walk"},
	idle = {"idle", "idle"}
}
tt.render.sprites[1].angles_flip_horizontal = {true, true}
tt.render.sprites[1].draw_order = DO_ENEMY_BIG
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].prefix = "kingpin_carro_baseDef"
tt.render.sprites[2].name = "walk"
tt.render.sprites[2].exo = true
tt.render.sprites[2].draw_order = DO_ENEMY_BIG - 1
tt.render.sprites[2].sort_y_offset = 1
tt.unit.hit_offset = v(0, 46)
tt.unit.marker_offset = v(0, 0)
tt.unit.mod_offset = v(0, 33)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.unit.can_explode = false
tt.unit.death_animation = nil
tt.death_spawns.name = "enemy_boss_bandit_spawn"
tt.death_spawns.quantity = 1
tt.death_spawns.spread_nodes = 0
tt.death_spawns.spawn_animation = "in_idle"
tt.death_spawn_time = fts(34)
tt.death_spawn_fx = "fx_stage_221_kingpin_cart_explosion"
tt.death_sound = "Stage21BossKingpinPhase1EndCartBreak"
tt.death_screenshake_amplitude = 1.4
tt.death_screenshake_duration = fts(70)
tt.death_screenshake_freq_factor = 3
tt.death_cart_hide_time = fts(16)
tt.death_cart_fade_duration = 0.5
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.vis.bans = bor(F_STUN, F_INSTAKILL, F_BLOCK)
tt.timed_attacks.list[1] = E:clone_c("aura_attack")
tt.timed_attacks.list[1].animation = "coin_throw"
tt.timed_attacks.list[1].sound = "Stage21BossKingpinBuffCast"
tt.timed_attacks.list[1].sound_time = fts(32)
tt.timed_attacks.list[1].kiss_sound = "Stage21BossKingpinBuffMuscleKiss"
tt.timed_attacks.list[1].kiss_time = fts(155)
tt.timed_attacks.list[1].cast_time = fts(34)
tt.timed_attacks.list[1].cooldown = 15
tt.timed_attacks.list[1].aura = "aura_boss_bandit_buff"
tt.timed_attacks.list[1].range = 130
tt.timed_attacks.list[1].min_targets = 1
tt.timed_attacks.list[1].safe_nodes = 15
tt.timed_attacks.list[2] = E:clone_c("custom_attack")
tt.timed_attacks.list[2].cooldown = 12
tt.timed_attacks.list[2].safe_nodes = 15
tt.timed_attacks.list[2].cast_time = fts(78)
tt.timed_attacks.list[2].nodes_back = 5
tt.timed_attacks.list[2].spawns_qty = 1
tt.timed_attacks.list[2].entity = "enemy_red_shadow"
tt.timed_attacks.list[2].spawn_fx = "fx_boss_bandit_red_shadow_spawn"
tt.ui.click_rect = r(-58, 0, 117, 83)

tt = RT("enemy_boss_bandit_spawn", "boss")
AC(tt, "melee", "timed_attacks")
tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(30, 0)
tt.health.armor = 0
tt.health.dead_lifetime = 100
tt.health.hp_max = {7700, 9800, 11900, 12600}
tt.health_bar.offset = v(0, 70)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_LARGE
tt.info.i18n_key = "ENEMY_BOSS_BANDIT_SPAWN"
tt.info.portrait = "kr6_info_portraits_enemies_0071"
tt.intro_sound = "Stage21BossKingpinPhase1EndBodySlam"
tt.death_sound = "Stage21BossKingpinDefeat"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_boss_bandit_spawn.update
tt.motion.max_speed = 18.48
tt.render.sprites[1].prefix = "kingpin_boss_walkDef"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].exo = true
tt.render.sprites[1].angles = {
	walk = {"walk", "walk"},
	idle = {"idle", "idle"},
	melee_attk = {"melee_attk", "melee_attk"},
	death_out = {"death_out", "death_out"},
	area_attack = {"area_attack", "area_attack"}
}
tt.render.sprites[1].angles_flip_horizontal = {true, true}
tt.melee.attacks[1] = E:clone_c("area_attack")
tt.melee.attacks[1].animation = "melee_attk"
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_min = 173
tt.melee.attacks[1].damage_max = 230
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].damage_radius = 50
tt.melee.attacks[1].hit_offset = v(-20, 0)
tt.melee.attacks[1].hit_times = {fts(18), fts(21)}
tt.melee.attacks[1].sound = "Stage21BossKingpinBasicAttackCast"
tt.melee.attacks[1].sound_args = {
	delay = fts(16)
}
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 25)
tt.unit.head_offset = v(0, 4)
tt.unit.marker_offset = v(0, 0)
tt.unit.mod_offset = v(0, 23)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_MEDIUM
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.vis.bans = bor(F_STUN, F_INSTAKILL)
tt.timed_attacks.list[1] = E:clone_c("aura_attack")
tt.timed_attacks.list[1].animation = "coin_throw_in"
tt.timed_attacks.list[1].sound = "Stage21BossKingpinBuffCast"
tt.timed_attacks.list[1].sound_time = fts(8)
tt.timed_attacks.list[1].kiss_sound = "Stage21BossKingpinBuffMuscleKiss"
tt.timed_attacks.list[1].kiss_time = fts(88)
tt.timed_attacks.list[1].cast_time = fts(12)
tt.timed_attacks.list[1].cooldown = 10
tt.timed_attacks.list[1].aura = "aura_boss_bandit_spawn_buff"
tt.timed_attacks.list[1].range = 130
tt.timed_attacks.list[1].min_targets = 1
tt.timed_attacks.list[1].safe_nodes = 15
tt.timed_attacks.list[2] = E:clone_c("custom_attack")
tt.timed_attacks.list[2].animation = "area_attack"
tt.timed_attacks.list[2].hit_time = fts(33)
tt.timed_attacks.list[2].cooldown = 8
tt.timed_attacks.list[2].range = 90
tt.timed_attacks.list[2].min_targets = 1
tt.timed_attacks.list[2].damage_min = 230
tt.timed_attacks.list[2].damage_max = 288
tt.timed_attacks.list[2].damage_type = DAMAGE_PHYSICAL
tt.timed_attacks.list[2].mod = "mod_boss_bandit_spawn_jump_stun"
tt.timed_attacks.list[2].hit_fx = "fx_boss_bandit_spawn_jump"
tt.timed_attacks.list[2].hit_decal = "fx_boss_bandit_spawn_jump_circle"
tt.timed_attacks.list[2].shake_amplitude = 1
tt.timed_attacks.list[2].shake_duration = 0.4
tt.timed_attacks.list[2].sound_hit = "Stage21BossKingpinPhase1EndBodySlam"
tt.timed_attacks.list[2].vis_flags = bor(F_AREA)
tt.timed_attacks.list[2].vis_bans = bor(F_FLYING)
tt.ui.click_rect = r(-29, -8, 58, 75)

tt = RT("enemy_boss_stage_224", "boss")

AC(tt, "melee", "timed_attacks")

tt.enemy.gold = 250
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(60, 0)
tt.health.armor = 0
tt.health.magic_armor = 0
tt.health.dead_lifetime = 1000
tt.health.hp_max = {11900, 14000, 18200, 21000}
tt.health_bar.offset = v(0, 95)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM_LARGE
tt.info.portrait = "kr6_info_portraits_enemies_0083"
tt.info.portrait_boss = "kr6_boss_health_bar_icon_0009"
tt.ignore_seen_tracker = true
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_boss_stage_224.update
tt.motion.max_speed = 16.8
tt.path_segments = {{
	path = 5,
	end_node = 62
}, {
	end_node = 127,
	start_node = 90,
	path = 1
}, {
	path = 5,
	start_node = 88
}}
tt.landing_animation = "cinematic_landing"
tt.jump_out_animation = "jump_out"
tt.jump_in_animation = "jump_in"
tt.jump_hidden_time = 2
tt.sound_jump_out = "Stage24BossNerezzaJumpCast"
tt.sound_jump_in = "Stage24BossNerezzaJumpLand"
tt.sound_events.death = "Stage24BossNerezzaDeath"
tt.sound_events.death_args = {
	delay = fts(23)
}
tt.render.sprites[1].prefix = "mantisBossDef"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].exo = true
tt.render.sprites[1].angles = {
	walk = {"walk", "walk_up", "walk_down"}
}
tt.render.sprites[1].angles_stickiness = {
	walk = 15
}
tt.render.sprites[1].draw_order = DO_ENEMY_BIG
tt.melee.cooldown = 1.5
tt.melee.attacks[1].animation = "attack_1"
tt.melee.attacks[1].damage_min = {115, 138, 173, 207}
tt.melee.attacks[1].damage_max = {184, 207, 253, 288}
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].hit_time = fts(15)
tt.melee.attacks[1].hit_offset = v(50, 15)
tt.melee.attacks[1].hit_fx = "fx_boss_stage_224_hit"
tt.melee.attacks[1].chance = 0.5
tt.melee.attacks[1].shared_cooldown = true
tt.melee.attacks[1].sound = "Stage24BossNerezzaMantisAttackCast"
tt.melee.attacks[1].sound_args = {
	delay = fts(15)
}
tt.melee.attacks[2] = table.deepclone(tt.melee.attacks[1])
tt.melee.attacks[2].animation = "attack_2"
tt.melee.attacks[2].chance = 1
tt.timed_attacks.list[1] = E:clone_c("custom_attack")
tt.timed_attacks.list[1].animation = "whiplash"
tt.timed_attacks.list[1].cooldown = 4
tt.timed_attacks.list[1].hit_time = fts(25)
tt.timed_attacks.list[1].damage_min = 138
tt.timed_attacks.list[1].damage_max = 173
tt.timed_attacks.list[1].damage_type = DAMAGE_PHYSICAL
tt.timed_attacks.list[1].mods = {"mod_boss_stage_224_whiplash_stun", "mod_boss_stage_224_whiplash_bleed"}
tt.timed_attacks.list[1].hit_fx = "fx_boss_stage_224_whiplash_hit"
tt.timed_attacks.list[1].sound = "Stage24BossNerezzaWhipAttack"
tt.timed_attacks.list[1].sound_args = {
	delay = fts(24)
}
tt.timed_attacks.list[1].vis_flags = F_STUN
tt.timed_attacks.list[1].vis_bans = F_FLYING
tt.timed_attacks.list[2] = E:clone_c("custom_attack")
tt.timed_attacks.list[2].animation = "predator"
tt.timed_attacks.list[2].cooldown = {13, 12, 11, 10}
tt.timed_attacks.list[2].hit_time = fts(23)
tt.timed_attacks.list[2].hit_offset = v(50, 0)
tt.timed_attacks.list[2].damage_radius = 60
tt.timed_attacks.list[2].damage_type = bor(DAMAGE_INSTAKILL, DAMAGE_EAT)
tt.timed_attacks.list[2].self_mod = "mod_boss_stage_224_predator_heal"
tt.timed_attacks.list[2].heal = {250, 300, 330, 380}
tt.timed_attacks.list[2].hit_fx = "fx_boss_stage_224_predator_instakill"
tt.timed_attacks.list[2].sound = "Stage24BossNerezzaInstakill"
tt.timed_attacks.list[2].vis_flags = F_INSTAKILL
tt.timed_attacks.list[2].vis_bans = F_FLYING
tt.timed_attacks.list[3] = E:clone_c("spawn_attack")
tt.timed_attacks.list[3].animation = "brood"
tt.timed_attacks.list[3].cooldown = {10, 9, 8, 7}
tt.timed_attacks.list[3].cast_time = fts(23)
tt.timed_attacks.list[3].entity = "decal_boss_stage_224_egg"
tt.timed_attacks.list[3].spawn_offset = v(-40, 0)
tt.timed_attacks.list[3].max_nodes_to_exit = 70
tt.timed_attacks.list[3].sound = "Stage24BossNerezzaEggLayCast"
tt.timed_attacks.list[3].sound_args = {
	delay = fts(23)
}
tt.ui.click_rect = r(-40, 0, 80, 90)
tt.unit.blood_color = BLOOD_VIOLET
tt.unit.can_explode = false
tt.unit.hit_offset = v(0, 40)
tt.unit.head_offset = v(0, 80)
tt.unit.marker_offset = v(0, 0)
tt.unit.mod_offset = v(0, 40)
tt.unit.show_blood_pool = false
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.vis.bans = bor(F_STUN, F_INSTAKILL)

tt = RT("enemy_boss_dwarf_mecha_kr4_007", "boss")
AC(tt, "melee", "ranged")
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(30, 0)
tt.health.hp_max = 7000
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.health_bar.offset = v(0, 100)
tt.info.portrait = "kr4_info_portraits_enemies_0060"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_mixed.update
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].count = 8
tt.melee.attacks[1].damage_max = 200
tt.melee.attacks[1].damage_min = 150
tt.melee.attacks[1].damage_radius = 60
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].hit_times = {fts(16), fts(42)}
tt.melee.attacks[1].hit_offset = tt.enemy.melee_slot
tt.melee.attacks[1].sound = "dwarves_boss_dwarf_attack_1"
tt.motion.max_speed = 15
tt.ranged.attacks[1].animation = "missil"
tt.ranged.attacks[1].bullet = "bomb_kr4_007_boss_dwarf"
tt.ranged.attacks[1].bullet_start_offset = {v(0, 45)}
tt.ranged.attacks[1].cooldown = 25
tt.ranged.attacks[1].max_range = 500
tt.ranged.attacks[1].min_range = 100
tt.ranged.attacks[1].shoot_time = fts(20)
tt.render.sprites[1].anchor = v(0.5, 0.08)
tt.render.sprites[1].prefix = "stage_kr4_007_boss_dwarf_mecha"
tt.render.sprites[1].name = "raise"
tt.sound_events.death = "dwarves_boss_dwarf_death"
tt.ui.click_rect = r(-22, 0, 44, 100)
tt.unit.blood_color = BLOOD_NONE
tt.unit.can_explode = false
tt.unit.can_disintegrate = false
tt.unit.hit_offset = v(0, 45)
tt.unit.mod_offset = v(0, 45)
tt.unit.head_offset = v(0, 95)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_INSTAKILL, F_TELEPORT, F_POLYMORPH, F_EAT)

tt = RT("enemy_mega_boss_dragon_kr4_012", "boss")
tt.enemy.lives_cost = 0
tt.enemy.remove_at_goal_line = false
tt.health.hp_max = 50000
tt.health.on_damage = scripts.enemy_mega_boss_dragon_kr4_012.on_damage
tt.health.dead_lifetime = 6
tt.health_bar.hidden = true
tt.info.portrait = "kr4_jokull_portrait"
tt.main_script.update = scripts.enemy_mega_boss_dragon_kr4_012.update
tt.motion.max_speed = 0
tt.render.sprites[1].prefix = "kr4_012_jokull"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].exo = true
tt.render.sprites[1].scale = v(0.875, 0.875)
tt.render.sprites[1].z = Z_TOWER_BASES - 3
tt.sound_events.death = "barbarians_jokull_death"
tt.ui.can_click = false
tt.ui.can_select = false
tt.unit.blood_color = BLOOD_NONE
tt.unit.can_explode = false
tt.unit.can_disintegrate = false
tt.unit.hit_offset = v(0, 67)
tt.unit.mod_offset = v(0, 64)
tt.unit.head_offset = v(0, 105)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.flags = bor(F_ENEMY, F_BOSS, F_FLYING)
tt.vis.bans = F_ALL
tt.hits = 0
tt.max_hits = 5
tt.breath_radius = 150
tt.breath_zones = {{
	center = v(324, 250),
	{366, 395, -250, -60},
	{430, 400, -167, -155},
	{426, 345, -100, -177}
}, {
	center = v(676, 286),
	{600, 378, 250, -100},
	{570, 373, 220, -150},
	{564, 345, 180, -170}
}, {
	center = v(500, 268),
	{497, 329, 90, -180},
	{462, 345, 0, -190},
	{427, 341, -90, -180}
}}

tt = RT("mod_kr4_magnus_shield", "modifier")
AC(tt, "render")
tt.modifier.duration = 4
tt.shield_bans = bor(F_INSTAKILL, F_EAT, F_DISINTEGRATED, F_POLYMORPH)
tt.main_script.insert = scripts.mod_kr4_magnus_shield.insert
tt.main_script.update = scripts.mod_kr4_magnus_shield.update
tt.main_script.remove = scripts.mod_kr4_magnus_shield.remove
tt.render.sprites[1].prefix = "stage_kr4_016_shield"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = RT("enemy_lightseeker_kr4_016", "boss")
tt.health.ignore_delete_after = true
AC(tt, "melee")
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(17, 0)
tt.health.armor = 0.7
tt.health.hp_max = 7000
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.health_bar.offset = v(0, 45)
tt.info.portrait = "kr4_info_portraits_enemies_0048"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_lightseeker_kr4_016.update
tt.melee.attacks[1].fn_can = function(this, store, attack)
	attack.animation = math.random() < 0.5 and "attack1" or "attack2"
	return true
end
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_max = 180
tt.melee.attacks[1].damage_min = 120
tt.melee.attacks[1].damage_type = DAMAGE_EXPLOSION
tt.melee.attacks[1].hit_time = 0.4
tt.melee.attacks[1].sound = "MeleeSword"
tt.motion.max_speed = 16
tt.render.sprites[1].anchor.y = 0.21
tt.render.sprites[1].prefix = "stage_kr4_016_lightseeker"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].angles = {
	walk = {"walk"}
}
tt.ui.click_rect = r(-20, -5, 40, 56)
tt.unit.can_explode = false
tt.unit.can_disintegrate = false
tt.unit.hit_offset = v(0, 20)
tt.unit.mod_offset = v(0, 20)
tt.unit.head_offset = v(0, 44)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_INSTAKILL, F_TELEPORT, F_POLYMORPH, F_EAT)
tt.courage = {
	cooldown = 10,
	range = 150,
	min_targets = 2,
	max_targets = 4,
	cast_time = 0.5,
	mod = "mod_kr4_016_courage",
	sound = "linirea_lightseeker_boost"
}
tt.heal = {
	cooldown = 5,
	cast_time = 1.17,
	thresholds = {{0.5, 100}, {0.25, 300}}
}
tt.reinforcements = {{80, "riders"}, {81, "sorcerer"}, {100, "elves"}, {110, "paladins"}, {120, "elves"}, {125, "shields"}, {140, "elites"}, {141, "elites_south"}, {150, "sorcerer"}}

tt = RT("enemy_boss_anurian", "boss")
AC(tt, "melee")
tt.enemy.gold = 0
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(50, 0)
tt.health.hp_max = 7000
tt.health.ignore_delete_after = true
tt.health_bar.offset = v(0, 120)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.i18n_key = "ENEMY_BOSS_POLYX_ENCYC"
tt.info.portrait = "kr4_info_portraits_enemies_0068"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_boss_anurian.update
tt.motion.max_speed = 8
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].damage_radius = 120
tt.melee.attacks[1].fn_filter = function(this, store, attack, target)
	return table.arraycontains(this.enemy.blockers, target.id)
end
tt.melee.attacks[1].hit_offset = v(0, 0)
tt.melee.attacks[1].animation = "eat"
tt.melee.attacks[1].cooldown = 0.003
tt.melee.attacks[1].damage_min = 9999
tt.melee.attacks[1].damage_max = 9999
tt.melee.attacks[1].damage_type = DAMAGE_INSTAKILL
tt.melee.attacks[1].hit_time = 0.333
tt.render.sprites[1].prefix = "kr4_020_polyx"
tt.render.sprites[1].exo = true
tt.render.sprites[1].name = "walk"
tt.render.sprites[1].angles = {
	walk = {"walk"},
	idle = {"walk"}
}
for i, name in ipairs({"anurian_boss_drops_run", "anurian_boss_crystals_run"}) do
	local sprite = CC("sprite")
	sprite.name = name
	sprite.ignore_start = true
	sprite.offset = v(0, i == 1 and 17 or 12)
	sprite.z = Z_OBJECTS + 1
	tt.render.sprites[i + 1] = sprite
end
tt.ui.click_rect = r(-60, 0, 120, 120)
tt.unit.blood_color = BLOOD_VIOLET
tt.unit.can_explode = false
tt.unit.can_disintegrate = false
tt.unit.hit_offset = v(0, 55)
tt.unit.mod_offset = v(0, 55)
tt.unit.head_offset = v(0, 110)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_INSTAKILL, F_TELEPORT, F_POLYMORPH, F_EAT, F_STUN, F_MOD)
tt.teleports = {{92, 3, 97}, {117, 2, 122}}

tt = RT("enemy_boss_great_t", "boss")
tt.health.dead_lifetime = 11
AC(tt, "melee")
tt.enemy.gold = 0
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(50, 0)
tt.health.hp_max = 8000
tt.health.magic_armor = 0.6
tt.health_bar.offset = v(0, 115)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "kr4_info_portraits_enemies_0091"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_boss_great_t.update
tt.motion.max_speed = 10
tt.render.sprites[1].prefix = "kr4_great_t"
tt.render.sprites[1].name = "spawn"
tt.render.sprites[1].angles = {
	walk = {"walk"}
}
tt.render.sprites[1].exo = true
tt.render.sprites[1].flip_x = true
tt.ui.click_rect = r(-48, 0, 96, 115)
tt.unit.hit_offset = v(0, 45)
tt.unit.mod_offset = v(0, 45)
tt.unit.head_offset = v(-38, 105)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_INSTAKILL, F_TELEPORT, F_POLYMORPH, F_EAT, F_STUN, F_THORN)
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].animation = "melee"
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_min = 300
tt.melee.attacks[1].damage_max = 370
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].damage_radius = 50
tt.melee.attacks[1].count = 20
tt.melee.attacks[1].hit_time = 0.33
tt.melee.attacks[1].hit_offset = v(65, 0)
tt.melee.attacks[1].hit_fx = "fx_kr4_great_t_hit1"
tt.melee.attacks[1].sound_hit = "kr4_enemies_boss_great_t_hit_melee"

for i, name in ipairs({"enemy_lord_of_afterlife", "enemy_lord_of_afterlife_2"}) do
	tt = RT(name, "boss")
	tt.enemy.gold = 0
	tt.enemy.lives_cost = 20
	tt.health.hp_max = 3000
	tt.health.armor = i == 1 and 1 or 0
	tt.health.magic_armor = i == 2 and 1 or 0
	tt.health.immune_to = i == 1 and DAMAGE_PHYSICAL_GROUP or DAMAGE_MAGICAL_GROUP
	tt.health_bar.offset = v(0, 60)
	tt.health_bar.type = HEALTH_BAR_SIZE_SMALL
	tt.info.i18n_key = "ENEMY_LORD_OF_AFTERLIFE"
	tt.info.portrait = i == 1 and "kr4_info_portraits_enemies_0085" or "kr4_info_portraits_enemies_0086"
	tt.main_script.insert = scripts.enemy_basic.insert
	tt.main_script.update = scripts.enemy_lord_of_afterlife.update
	tt.motion.max_speed = 8
	tt.render.sprites[1].prefix = "lord_of_afterlife_" .. i
	tt.render.sprites[1].name = "spawn"
	tt.render.sprites[1].angles = {
		walk = {"walk"}
	}
	tt.render.sprites[1].anchor = v(0.5, 0.133)
	tt.render.sprites[2] = CC("sprite")
	tt.render.sprites[2].animated = false
	tt.render.sprites[2].name = "lord_of_afterlife_" .. i .. "_shadow"
	tt.render.sprites[2].anchor = v(0.5, 0.133)
	tt.render.sprites[2].z = Z_DECALS + 1
	tt.ui.click_rect = r(-26, 0, 52, 65)
	tt.unit.blood_color = BLOOD_NONE
	tt.unit.can_explode = false
	tt.unit.can_disintegrate = false
	tt.unit.hit_offset = v(0, 35)
	tt.unit.mod_offset = v(0, 35)
	tt.unit.head_offset = v(0, 55)
	tt.unit.size = UNIT_SIZE_LARGE
	tt.vis.bans = bor(F_BLOCK, F_INSTAKILL, F_TELEPORT, F_POLYMORPH, F_EAT, F_STUN, F_MOD)
end

tt = RT("enemy_dragon_king", "boss")
tt.enemy.gold = 0
tt.enemy.lives_cost = 20
tt.health.hp_max = 8000
tt.health.ignore_delete_after = true
tt.health_bar.offset = v(0, 145)
tt.health_bar.type = HEALTH_BAR_SIZE_MEDIUM
tt.info.portrait = "kr4_info_portraits_enemies_0087"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_dragon_king.update
tt.motion.max_speed = 10
tt.ui.click_rect = r(-50, 0, 100, 135)
tt.unit.blood_color = BLOOD_NONE
tt.unit.can_explode = false
tt.unit.can_disintegrate = false
tt.unit.hit_offset = v(0, 40)
tt.unit.mod_offset = v(0, 40)
tt.unit.head_offset = v(0, 60)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_BLOCK, F_INSTAKILL, F_TELEPORT, F_POLYMORPH, F_EAT, F_STUN, F_MOD)
for i = 1, 34 do
	local s = CC("sprite")
	local body = i > 30
	s.prefix = body and "dragon_king_boss_body_layer" .. (i - 30) or "dragon_king_boss_layer" .. i
	s.name = "idle"
	s.group = body and 2 or 1
	s.anchor = v(0.5, 0.113)
	s.z = body and Z_OBJECTS - 1 or Z_OBJECTS
	s.hidden = body
	s.draw_order = i
	tt.render.sprites[i] = s
end

tt = RT("enemy_winter_queen", "boss")
AC(tt, "melee")
tt.enemy.gold = 0
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(20, 0)
tt.health.hp_max = 4000
tt.health.ignore_delete_after = true
tt.health_bar.offset = v(0, 105)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "kr4_info_portraits_enemies_0074"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_winter_queen.update
tt.motion.max_speed = 10
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].count = 5
tt.melee.attacks[1].damage_radius = 90
tt.melee.attacks[1].hit_offset = v(20, 0)
tt.melee.attacks[1].damage_min = 150
tt.melee.attacks[1].damage_max = 300
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].hit_time = 0.235
tt.melee.attacks[1].sound = "stage_kr4_023_winterqueen_stingattack"
tt.freeze = {
	cooldown = 6,
	min_range = 0,
	max_range = 175,
	max_targets = 10,
	cast_time = 0.55
}
for i = 1, 6 do
	local s = CC("sprite")
	s.prefix = "stage_kr4_023_winter_queen_layer" .. i
	s.name = "idle"
	s.anchor = v(0.5, 0.245)
	s.angles = {
		walk = {"walk"},
		idle = {"idle"}
	}
	tt.render.sprites[i] = s
end
tt.render.sprites[7] = CC("sprite")
tt.render.sprites[7].name = "stage_kr4_023_winter_queen_shadow"
tt.render.sprites[7].animated = false
tt.render.sprites[7].anchor = v(0.5, 0.245)
tt.render.sprites[7].z = Z_DECALS + 1
tt.ui.click_rect = r(-40, 0, 80, 105)
tt.unit.blood_color = BLOOD_NONE
tt.unit.can_explode = false
tt.unit.can_disintegrate = false
tt.unit.hit_offset = v(0, 35)
tt.unit.mod_offset = v(0, 35)
tt.unit.head_offset = v(0, 90)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_INSTAKILL, F_TELEPORT, F_POLYMORPH, F_EAT, F_STUN, F_MOD)

tt = RT("enemy_mirage_path", "boss")
tt.health.dead_lifetime = 12
tt.enemy.gold = 0
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(15, 0)
tt.health.hp_max = 8000
tt.health_bar.offset = v(0, 48)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "kr4_info_portraits_enemies_0107"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_kr4_hammerhold.update
tt.motion.max_speed = 13
tt.render.sprites[1].anchor = v(0.5, 0.15)
tt.render.sprites[1].angles = {
	walk = {"walk", "walkUp", "walkDown"}
}
tt.ui.click_rect = r(-24, 0, 48, 48)
tt.unit.hit_offset = v(0, 14)
tt.unit.mod_offset = v(0, 13)
tt.unit.head_offset = v(0, 43)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_INSTAKILL, F_TELEPORT, F_POLYMORPH, F_EAT, F_STUN, F_THORN)
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].anchor = v(0.5, 0.15)
tt.render.sprites[2].z = Z_DECALS + 1
tt.render.sprites[1].prefix = "kr4_hh_mirage"
tt.render.sprites[2].name = "kr4_hh_mirage_shadow"
tt.vis.bans = bor(tt.vis.bans, F_BLOCK)
AC(tt, "melee")
tt.melee.attacks[1].damage_min = 122
tt.melee.attacks[1].damage_max = 154
tt.melee.attacks[1].cooldown = 0.6
tt.melee.attacks[1].hit_time = 0.36
AC(tt, "ranged")
tt.ranged.attacks[1].animation = "rangeAttack"
tt.ranged.attacks[1].bullet = "bullet_kr4_hh_kunai"
tt.ranged.attacks[1].bullet_start_offset = {v(8, 23)}
tt.ranged.attacks[1].cooldown = 0.6
tt.ranged.attacks[1].shoot_time = 0.5
tt.ranged.attacks[1].min_range = 50
tt.ranged.attacks[1].max_range = 125

tt = RT("enemy_shatra", "boss")
tt.info.portrait = "kr2_info_portraits_heroes_0009"
tt.health.hp_max = 1
tt.enemy.gold = 0
tt.motion.max_speed = 0

tt = RT("enemy_alric", "boss")
tt.health.dead_lifetime = 12
tt.enemy.gold = 35
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(15, 0)
tt.health.hp_max = 8000
tt.health_bar.offset = v(0, 46)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "kr4_info_portraits_enemies_0108"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_kr4_hammerhold.update
tt.motion.max_speed = 10
tt.render.sprites[1].anchor = v(0.5, 0.28)
tt.render.sprites[1].angles = {
	walk = {"walk", "walkUp", "walkDown"}
}
tt.ui.click_rect = r(-24, 0, 48, 46)
tt.unit.hit_offset = v(0, 15)
tt.unit.mod_offset = v(0, 12)
tt.unit.head_offset = v(0, 28)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_INSTAKILL, F_TELEPORT, F_POLYMORPH, F_EAT, F_STUN, F_THORN)
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].anchor = v(0.5, 0.28)
tt.render.sprites[2].z = Z_DECALS + 1
tt.render.sprites[1].prefix = "kr4_hh_alric"
tt.render.sprites[2].name = "kr4_hh_alric_shadow"
AC(tt, "melee")
tt.melee.attacks[2] = CC("melee_attack")
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].animation = "special"
tt.melee.attacks[1].damage_min = 184
tt.melee.attacks[1].damage_max = 272
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].damage_radius = 60
tt.melee.attacks[1].count = 8
tt.melee.attacks[1].hit_time = 0.63
tt.melee.attacks[1].cooldown = 3
tt.melee.attacks[1].sound = "alric_fury_attack"
tt.melee.attacks[2].damage_min = 84
tt.melee.attacks[2].damage_max = 128
tt.melee.attacks[2].cooldown = 0.5
tt.melee.attacks[2].hit_time = 0.4

tt = RT("enemy_malik", "boss")
tt.jumps = {{
	at = 0,
	pi = 4,
	ni = 45
}, {
	at = 68,
	pi = 1,
	ni = 68
}, {
	at = 78,
	pi = 4,
	ni = 84
}, {
	at = 91,
	pi = 7,
	ni = 95
}, {
	at = 103,
	pi = 4,
	ni = 108
}}
tt.health.dead_lifetime = 12
tt.enemy.gold = 35
tt.enemy.lives_cost = 20
tt.enemy.melee_slot = v(15, 0)
tt.health.hp_max = 9000
tt.health_bar.offset = v(0, 55)
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.info.portrait = "kr4_info_portraits_enemies_0111"
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.enemy_kr4_hammerhold.update
tt.motion.max_speed = 7
tt.render.sprites[1].anchor = v(0.5, 0.34)
tt.render.sprites[1].angles = {
	walk = {"walk"}
}
tt.ui.click_rect = r(-24, 0, 48, 55)
tt.unit.hit_offset = v(0, 19)
tt.unit.mod_offset = v(0, 16)
tt.unit.head_offset = v(0, 28)
tt.unit.size = UNIT_SIZE_LARGE
tt.vis.bans = bor(F_INSTAKILL, F_TELEPORT, F_POLYMORPH, F_EAT, F_STUN, F_THORN)
tt.render.sprites[2] = CC("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].anchor = v(0.5, 0.34)
tt.render.sprites[2].z = Z_DECALS + 1
tt.render.sprites[1].prefix = "kr4_hh_malik_layer1"
tt.render.sprites[2].name = "kr4_hh_malik_shadow"
tt.render.sprites[3] = CC("sprite")
tt.render.sprites[3].prefix = "kr4_hh_malik_layer2"
tt.render.sprites[3].anchor = v(0.5, 0.34)
tt.render.sprites[3].draw_order = 2
AC(tt, "melee")
tt.melee.attacks[1] = CC("area_attack")
tt.melee.attacks[1].count = 8
tt.melee.attacks[1].damage_radius = 60
tt.melee.attacks[1].damage_type = DAMAGE_PHYSICAL
tt.melee.attacks[1].hit_fx = "fx_kr4_hh_malik_attack_decal"
tt.melee.attacks[1].hit_fx_offset = v(30, 10)
tt.melee.attacks[1].hit_fx_flip = true
tt.melee.attacks[1].animation = "melee"
tt.melee.attacks[1].damage_min = 172
tt.melee.attacks[1].damage_max = 216
tt.melee.attacks[1].cooldown = 3
tt.melee.attacks[1].hit_time = 0.85
tt.melee.attacks[1].sound = "malik_melee_attack"
AC(tt, "ranged")
tt.ranged.attacks[1].animation = "range"
tt.ranged.attacks[1].bullet = "bullet_kr4_hh_bolt"
tt.ranged.attacks[1].bullet_start_offset = {v(10, 40)}
tt.ranged.attacks[1].cooldown = 4.5
tt.ranged.attacks[1].shoot_time = 0.59
tt.ranged.attacks[1].min_range = 50
tt.ranged.attacks[1].max_range = 490

local function pirate_add_layers(t, prefix, count, anchor, offset)
	t.animation_group = "layers"

	for i = 1, count do
		if i > 1 then
			t.render.sprites[i] = CC("sprite")
		end
		t.render.sprites[i].prefix = prefix .. i
		t.render.sprites[i].anchor = anchor
		t.render.sprites[i].offset = offset or v(0, 0)
		t.render.sprites[i].animated = true
		t.render.sprites[i].group = t.animation_group
		t.render.sprites[i].name = "walk"
		t.render.sprites[i].draw_order = i
	end
	return count
end

local function pirate_shadow(t, name, anchor)
	local shadow = CC("sprite")
	shadow.name = name
	shadow.animated = false
	shadow.z = Z_DECALS + 1
	shadow.is_shadow = true
	shadow.ignore_start = true
	shadow.anchor = v(0.5, anchor)
	t.render.sprites[#t.render.sprites + 1] = shadow
end

tt = RT("enemy_black_corsair", "boss")
tt.health.hp_max = 13000
tt.motion.max_speed = 9
tt.info.portrait = "kr4_info_portraits_enemies_0117"
tt.health_bar.offset = v(0, 60)
tt.render.sprites[1].anchor = v(0.5, 0.321)
tt.render.sprites[1].angles = {
	walk = {"walk", "walkUp", "walkDown"}
}
tt.unit.hit_offset = v(0, 15)
tt.unit.mod_offset = v(0, 12)
tt.unit.head_offset = v(0, 40)
tt.ui.click_rect = r(-30, 0, 60, 60)
tt.enemy.lives_cost = 20
tt.health.dead_lifetime = 14
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_pirate.update
tt.pirate = {
	skill = scripts.boss_pirate.black_corsair
}
tt.render.sprites[1].prefix = "kr4_p_blackcorsair"
pirate_shadow(tt, "kr4_p_blackcorsair_shadow", 0.321)
tt.enemy.gold = 35
tt.enemy.melee_slot = v(30, 0)
AC(tt, "melee")
tt.melee.attacks[1].animation = "attack"
tt.melee.attacks[1].cooldown = 0.4
tt.melee.attacks[1].damage_min = 150
tt.melee.attacks[1].damage_max = 190
tt.melee.attacks[1].hit_time = 0.166
tt.melee.attacks[1].damage_type = DAMAGE_TRUE
tt.melee.attacks[1].sound = "group_pirates_black_corsair_melee"
tt.melee.attacks[1].sound_args = {
	delay = 0.166
}
tt.sound_events.death = "kr4_enemies_pirates_black_corsair_death"
tt.melee.attacks[1].hit_times = {0.166, 0.432, 0.698}
tt.melee.attacks[1].type = "area"
tt.melee.attacks[1].damage_radius = 45
tt.melee.attacks[1].count = 3
tt.melee.attacks[1].vis_bans = bor(F_ENEMY, F_FLYING)
tt.pirate.reinforcements = {{
	hp = 0.8,
	event = "PointD"
}, {
	hp = 0.65,
	event = "PointC"
}, {
	hp = 0.55,
	event = "PointB"
}, {
	hp = 0.4,
	event = "PointB"
}, {
	hp = 0.3,
	event = "PointA"
}}
tt.pirate.cannons = {
	cooldown = 13,
	max_count = 8,
	animation = "signal",
	cast_time = 0.266
}
tt.pirate.boss_death = {
	loop_animation = "deathLoop"
}

tt = RT("enemy_macaque", "boss")
tt.health.hp_max = 10000
tt.motion.max_speed = 6
tt.info.portrait = "kr4_info_portraits_enemies_0124"
tt.health_bar.offset = v(0, 100)
tt.render.sprites[1].anchor = v(0.5, 0.315)
tt.render.sprites[1].angles = {
	walk = {"walk", "walkUp", "walkDown"}
}
tt.unit.hit_offset = v(0, 45)
tt.unit.mod_offset = v(0, 45)
tt.unit.head_offset = v(0, 45)
tt.ui.click_rect = r(-50, 0, 100, 100)
tt.enemy.lives_cost = 20
tt.enemy.gold = 35
tt.health.dead_lifetime = 14
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_pirate.update
tt.pirate = {
	skill = scripts.boss_pirate.macaque
}
tt.render.sprites[1].prefix = "kr4_p_boss_macaque_ship_layer1"
tt.sound_events.death = "krv_sfx_monkeys_boss_death"
tt.render.sprites[1].angles.walk = {"walk", "walk", "walk"}
tt.vis.bans = bor(tt.vis.bans, F_BLOCK)
tt.enemy.melee_slot = nil
pirate_add_layers(tt, "kr4_p_boss_macaque_ship_layer", 9, v(0.5, 0.315), v(0, 0))
tt.pirate.captain_sprites = {10, 11, 12}
for i = 1, 3 do
	local sid = 9 + i
	tt.render.sprites[sid] = CC("sprite")
	tt.render.sprites[sid].prefix = "kr4_p_boss_macaque_unit_layer" .. i
	tt.render.sprites[sid].animated = true
	tt.render.sprites[sid].name = "idle"
	tt.render.sprites[sid].ignore_start = true
	tt.render.sprites[sid].anchor = v(0.5, 0.315)
	tt.render.sprites[sid].offset = v(0, 0)
	tt.render.sprites[sid].draw_order = sid
end
pirate_shadow(tt, "kr4_p_boss_macaque_ship_shadow", 0.315)
tt.pirate.stomp = {
	radius = 35,
	cooldown = 0.1,
	mod = "mod_macaque_stomp"
}
tt.pirate.spawn_apemate = {
	first_cooldown = 30,
	cooldown = 22,
	ahead_nodes = 15,
	safe_nodes_start = 20,
	safe_nodes_to_exit = 55,
	animation = "summon",
	cast_time = 0.466,
	sprite_ids = {10, 11, 12}
}
tt.pirate.fruit = {
	cooldown = 25,
	animation = "attack",
	cast_time = 1.8,
	sprite_ids = {10, 11, 12}
}
tt.pirate.tower_block = {
	cooldown = 20,
	radius = 10000,
	duration = 5,
	max_count = 3,
	mod = "boss_macaque_block_tower",
	cannon = true,
	animation = "cannon",
	cast_time = 0.8,
	sprite_ids = {10, 11, 12}
}

tt = RT("enemy_deep_king_throne", "boss")
tt.health.hp_max = 9500
tt.motion.max_speed = 10
tt.info.portrait = "kr4_info_portraits_enemies_0135"
tt.health_bar.offset = v(0, 85)
tt.render.sprites[1].anchor = v(0.5, 0.25)
tt.render.sprites[1].angles = {
	walk = {"walk", "walkUp", "walkDown"}
}
tt.unit.hit_offset = v(0, 32)
tt.unit.mod_offset = v(0, 32)
tt.unit.head_offset = v(0, 48)
tt.ui.click_rect = r(-42, 0, 85, 85)
tt.enemy.lives_cost = 20
tt.enemy.gold = 35
tt.health.dead_lifetime = 14
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_pirate.update
tt.pirate = {
	skill = scripts.boss_pirate.deep_king
}
tt.render.sprites[1].prefix = "kr4_p_boss_deep_king_unit_layer1"
tt.sound_events.death = "krv_sharks_megalodon_death"
tt.enemy.melee_slot = v(38, 0)
pirate_add_layers(tt, "kr4_p_boss_deep_king_unit_layer", 3, v(0.5, 0.4828), v(0, 0))
pirate_shadow(tt, "kr4_p_boss_deep_king_unit_shadow", 0.4828)
tt.pirate.spawn_animation = "spawn"
tt.pirate.spawn_sound = "krv_sfx_sharks_boss_appear"
AC(tt, "melee")
tt.melee.attacks[1].animation = "attack"
tt.melee.attacks[1].cooldown = 2
tt.melee.attacks[1].damage_min = 1500
tt.melee.attacks[1].damage_max = 1500
tt.melee.attacks[1].hit_time = 0.266
tt.melee.attacks[1].damage_type = DAMAGE_TRUE
tt.melee.attacks[1].type = "area"
tt.melee.attacks[1].damage_radius = math.huge
tt.melee.attacks[1].count = 99
tt.melee.attacks[1].fn_filter = scripts.enemy_pirate.blockers_only
tt.melee.attacks[1].mod = "mod_shark_lifesteal_75"
tt.melee.attacks[1].sound = "group_sharks_boss_melee_instakill"
tt.pirate.spawn_sharks = {
	cooldown = 15,
	safe_nodes_to_exit = 45,
	animation = "summon",
	cast_time = 0.4
}
tt.pirate.destroy_tower = {
	cooldown = 20,
	radius = 150,
	hidden_time = 1.5,
	fx = "fx_deep_king_tower",
	animation = "abiltyIn",
	return_animation = "abiltyOut"
}
tt.pirate.phase_thresholds = {0.75, 0.45}
tt.pirate.phase_paths = {5, 3}

tt = RT("enemy_flying_ghost_ship", "boss")
tt.health.hp_max = 15500
tt.motion.max_speed = 9
tt.info.portrait = "kr4_info_portraits_enemies_0136"
tt.health_bar.offset = v(0, 175)
tt.render.sprites[1].anchor = v(0.5, 0.2)
tt.render.sprites[1].angles = {
	walk = {"walk", "walkUp", "walkDown"}
}
tt.unit.hit_offset = v(0, 80)
tt.unit.mod_offset = v(0, 90)
tt.unit.head_offset = v(0, 140)
tt.ui.click_rect = r(-87, 0, 175, 175)
tt.enemy.lives_cost = 20
tt.health.dead_lifetime = 14
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_pirate.update
tt.pirate = {
	skill = scripts.boss_pirate.ghost_ship
}
tt.render.sprites[1].prefix = "kr4_p_boss_ghost_ship_layer1"
tt.sound_events.death = "krv_ghost_captain_death"
tt.render.sprites[1].angles.walk = {"walk", "walk", "walk"}
tt.enemy.melee_slot = nil
tt.unit.can_explode = false
tt.unit.hide_after_death = true
tt.unit.show_blood_pool = false
tt.vis.bans = bor(tt.vis.bans, F_BLOCK, F_THORN)
tt.vis.flags = bor(F_ENEMY, F_FLYING, F_BOSS)
pirate_add_layers(tt, "kr4_p_boss_ghost_ship_layer", 8, v(0.5, 0.2), v(0, 0))
tt.pirate.ship_decorations = {9, 10, 11}
for i, name in ipairs({"kr4_p_boss_ghost_remos_back", "kr4_p_boss_ghost_tail_flag", "kr4_p_boss_ghost_remos_front"}) do
	local sprite = CC("sprite")
	sprite.prefix = name
	sprite.name = "run"
	sprite.anchor = v(0.5, 0.2)
	sprite.animated = true
	sprite.ignore_start = true
	sprite.draw_order = i == 3 and 9 or i - 3
	if i == 2 then
		sprite.scale = v(2, 2)
	end
	tt.render.sprites[8 + i] = sprite
end
pirate_shadow(tt, "kr4_p_boss_ghost_ship_shadow", 0.5)
AC(tt, "melee")
tt.melee.attacks[1].disabled = true
tt.melee.attacks[1].damage_min = 11
tt.melee.attacks[1].damage_max = 22
tt.melee.attacks[1].cooldown = 1.5
tt.melee.attacks[1].hit_time = 0.4
tt.pirate.spawn_animation = "spawn"
tt.pirate.ghost_barrage = {
	cooldown = 5.5,
	min_range = 0,
	max_range = 100,
	radius = 40,
	damage_min = 11,
	damage_max = 22,
	shots = 7,
	max_rounds = 6,
	animation = "attack",
	delay = 0.25,
	interval = 0.13,
	duration = 3
}
tt.pirate.disable_power = {
	cooldown = 14,
	duration_min = 4,
	duration_max = 8,
	animation = "ability",
	cast_time = 0.3333
}
local shield = CC("sprite")
shield.name = "kr4_p_boss_ghost_ship_shield_layer1_run"
shield.scale = v(2, 2)
shield.offset = v(0, 65)
shield.draw_order = 10
shield.ignore_start = true
shield.hidden = true
table.insert(tt.render.sprites, shield)
tt.pirate.fog_shield = #tt.render.sprites
tt.pirate.boss_death = {
	animation = "death",
	loop_animation = "deathLoop",
	taunt_animation = "deathTaunt",
	delay = 0.5,
	max_time = 5
}
tt.health.on_damage = scripts.enemy_ghost_ship.on_damage

tt = RT("enemy_black_corsair_last_stage", "enemy_black_corsair")
tt.info.i18n_key = "ENEMY_BLACK_CORSAIR"
tt.health.dead_lifetime = 3
tt.health_bar.offset = v(0, 50)
tt.health.hp_max = 6800
tt.enemy.gold = 0
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.vis.bans = bor(tt.vis.bans, F_FREEZE, F_INSTAKILL, F_POLYMORPH, F_TELEPORT)
tt.pirate.cannons = nil
tt.pirate.reinforcements = nil
tt.pirate.boss_death = nil
tt.pirate.death_cage = {
	template = "blackthorne_prisoner_box_small",
	prisoner = "black_corsair_death",
	pos = v(602, 635),
	flip_x = true,
	delay = 1
}
tt.melee.attacks[1].cooldown = 0.4
tt.melee.attacks[1].damage_min = 85
tt.melee.attacks[1].damage_max = 120
tt.melee.attacks[1].damage_type = DAMAGE_TRUE

tt = RT("enemy_boss_macaque_last_stage", "enemy_macaque")
tt.info.i18n_key = "ENEMY_MACAQUE"
tt.health.dead_lifetime = 3
tt.health_bar.offset = v(0, 115)
tt.unit.death_animation = "death_final"
tt.pirate.stomp.mod = "mod_stage41_macaque_stomp"
for _, sid in ipairs(tt.pirate.captain_sprites) do
	tt.render.sprites[sid].anchor.y = 0.5
	tt.render.sprites[sid].offset.y = 45
end
tt.enemy.gold = 0
tt.health.hp_max = 5500
tt.motion.max_speed = 6
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.vis.bans = bor(tt.vis.bans, F_FREEZE, F_INSTAKILL, F_POLYMORPH, F_TELEPORT)
tt.pirate.death_cage = {
	template = "blackthorne_prisoner_box_big",
	prisoner = "macaque_death",
	pos = v(646, 626),
	flip_x = false,
	delay = 1
}
tt.pirate.spawn_apemate.first_cooldown = 20
tt.pirate.spawn_apemate.cooldown = 75
tt.pirate.spawn_apemate.ahead_nodes = 25
tt.pirate.spawn_apemate.safe_nodes_start = 15
tt.pirate.spawn_apemate.safe_nodes_to_exit = 35
tt.pirate.fruit.cooldown = 12
tt.pirate.tower_block = nil

tt = RT("enemy_deep_king_throne_last_stage", "enemy_deep_king_throne")
tt.info.i18n_key = "ENEMY_DEEP_KING_THRONE"
tt.health.dead_lifetime = 3.15
tt.health_bar.offset = v(0, 90)
tt.melee.attacks[1].mod = "mod_stage41_shark_lifesteal"
tt.pirate.spawn_sharks.delay = 0.1
tt.enemy.gold = 0
tt.health.hp_max = 5225
tt.sound_events.death = "malik_death_body_fall"
tt.vis.flags = bor(F_ENEMY, F_BOSS)
tt.vis.bans = bor(tt.vis.bans, F_FREEZE, F_INSTAKILL, F_POLYMORPH, F_TELEPORT)
for i = 1, 3 do
	tt.render.sprites[i].prefix = "kr4_p_stage41_boss_deep_king_unit_layer" .. i
end
tt.render.sprites[4].name = "kr4_p_stage41_boss_deep_king_unit_shadow"
tt.pirate.death_cage = {
	template = "blackthorne_prisoner_box_big",
	prisoner = "deep_king_death",
	death_scale = 1.2,
	no_fade = true,
	deck_scale = 1.5,
	pos = v(715, 599),
	flip_x = true,
	delay = 1
}
tt.pirate.spawn_sharks.cooldown = 40
tt.pirate.spawn_sharks.safe_nodes_to_exit = 40
tt.pirate.destroy_tower.cooldown = 28
tt.pirate.destroy_tower.start_ready = true
tt.pirate.destroy_tower.fx = "fx_stage41_deep_king_tower"
tt.pirate.phase_thresholds = nil
tt.pirate.phase_paths = nil
tt.pirate.spawn_animation = nil
tt.pirate.spawn_sound = nil
tt.melee.attacks[1].cooldown = 1.5

tt = RT("enemy_flying_ghost_ship_last_stage", "enemy_flying_ghost_ship")
tt.info.i18n_key = "ENEMY_FLYING_GHOST_SHIP"
tt.health.dead_lifetime = 1.7
tt.health_bar.offset = v(0, 200)
tt.health.hp_max = 8525
tt.enemy.gold = 0
tt.motion.max_speed = 8
tt.vis.flags = bor(F_ENEMY, F_FLYING, F_BOSS)
tt.vis.bans = bor(tt.vis.bans, F_FREEZE, F_INSTAKILL, F_POLYMORPH, F_TELEPORT)
tt.pirate.fog_shield = nil
tt.pirate.ghost_barrage.damage_max = 21
tt.pirate.ghost_barrage.pop = {"pop_kboom"}
tt.pirate.levitate = true
AC(tt, "tween")
tt.tween.remove = false
for i = 1, 11 do
	tt.render.sprites[i].anchor.y = 0.5
	local lift = CC("tween_prop")
	lift.name = "offset"
	lift.keys = {{0, v(0, 86)}, {2, v(0, 94)}, {4, v(0, 86)}}
	lift.sprite_id = i
	lift.interp = "sine"
	lift.loop = true
	tt.tween.props[i * 2 - 1] = lift
	local roll = CC("tween_prop")
	roll.name = "r"
	roll.keys = {{0, math.rad(-2)}, {1, math.rad(2)}, {2, math.rad(-2)}}
	roll.sprite_id = i
	roll.interp = "sine"
	roll.loop = true
	tt.tween.props[i * 2] = roll
end
local shadow = CC("tween_prop")
shadow.name = "scale"
shadow.sprite_id = #tt.render.sprites - 1
shadow.keys = {{0, v(1, 1)}, {2, v(0.9, 0.9)}, {4, v(1, 1)}}
shadow.interp = "sine"
shadow.loop = true
table.insert(tt.tween.props, shadow)
tt.pirate.spawn_animation = nil
tt.pirate.boss_death = nil
tt.pirate.death_cage = {
	template = "blackthorne_prisoner_box_small",
	prisoner = "flying_ghost_ship_death",
	pos = v(768, 575),
	flip_x = true,
	delay = 1
}

tt = RT("enemy_blackthorne", "boss")
tt.sound_events.death = "malik_death_body_fall"
tt.sound_events.death_args = {
	delay = 0.833
}
tt.health.hp_max = 15000
tt.motion.max_speed = 5
tt.info.portrait = "kr4_info_portraits_enemies_0137"
tt.health_bar.offset = v(0, 65)
tt.render.sprites[1].anchor = v(0.5, 0.2)
tt.render.sprites[1].angles = {
	walk = {"walk", "walkUp", "walkDown"}
}
tt.unit.hit_offset = v(0, 16)
tt.unit.mod_offset = v(0, 19)
tt.unit.head_offset = v(0, 28)
tt.ui.click_rect = r(-32, 0, 65, 65)
tt.enemy.lives_cost = 20
tt.health.dead_lifetime = 14
tt.health_bar.type = HEALTH_BAR_SIZE_LARGE
tt.main_script.insert = scripts.enemy_basic.insert
tt.main_script.update = scripts.boss_pirate.update
tt.pirate = {
	skill = scripts.boss_pirate.blackthorne
}
tt.render.sprites[1].prefix = "kr4_p_boss_blackthorne_unit"
pirate_shadow(tt, "kr4_p_boss_blackthorne_unit_shadow", 0.2)
tt.enemy.melee_slot = v(30, 0)
AC(tt, "melee")
tt.melee.attacks[1].animation = "attackA"
tt.melee.attacks[1].cooldown = 1
tt.melee.attacks[1].damage_min = 75
tt.melee.attacks[1].damage_max = 115
tt.melee.attacks[1].hit_time = 0.266
tt.melee.attacks[1].sound = "group_pirates_blackthorne_melee"
tt.melee.attacks[1].sound_args = {
	delay = 0.266
}
tt.pirate.cluster_bomb = {
	cooldown = 5,
	min_range = 50,
	max_range = 200,
	search_radius = 70,
	min_count = 2,
	count = 7,
	bullet = "enemy_blackthorne_cluster_bomb",
	fragment = "enemy_blackthorne_cluster_fragment",
	animation = "shoot",
	cast_time = 0.333
}
tt.pirate.fly = {
	cooldown = 15,
	duration = 3,
	factor = 4,
	invulnerable_time = 0.5,
	safe_nodes_to_exit = 60,
	animation_in = "flyInit",
	animation = "flyWalk",
	animation_out = "flyEnd",
	delay_other_skills = 7
}
tt.pirate.steal_gold = {
	cooldown = 12,
	min_gold = 350,
	animation = "tiefIn",
	loop_animation = "tiefLoop",
	out_animation = "tiefOut",
	cast_time = 0.3,
	loop_time = 5,
	delay_other_skills = 7
}
tt.pirate.kraken = {
	cooldown = 30,
	delay = 3,
	radius = 150,
	max_towers = 3,
	animation = "summonOut",
	cast_time = 0.5,
	delay_other_skills = 7
}
tt.pirate.death_cage = {
	template = "blackthorne_prisoner_box_small",
	offset = v(0, -17),
	delay = 0.8
}
tt.pirate.boss_death = {
	loop_animation = "deathLoop"
}
tt.render.sprites[1].angles.flyInit = {"flyInit", "flyInitUp", "flyInitDown"}
tt.render.sprites[1].angles.flyWalk = {"flyWalk", "flyWalkUp", "flyWalkDown"}
tt.render.sprites[1].angles.flyEnd = {"flyEnd", "flyEndUp", "flyEndDown"}
