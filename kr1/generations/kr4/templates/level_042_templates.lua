local E = require("entity_db")
local scripts = require("game_scripts")
local V = require("lib.klua.vector")
local v = V.v
local tt

tt = E:register_t("blackthorne_coin_parrot", "decal_scripted")
tt.main_script.update = scripts.blackthorne_coin_parrot.update
tt.loop_time = 5
tt.steal_amount = 150
tt.steal_sound = "kr4_pirates_sfx_blackthorne_gold_steal"
tt.render = nil

tt = E:register_t("fx_stage41_coin", "fx")
tt.render.sprites[1].name = "coin_jump"
tt.render.sprites[1].scale = v(0.6, 0.6)
tt.render.sprites[1].offset = v(10, 50)
tt.render.sprites[1].z = Z_OBJECTS + 12

tt = E:register_t("stage41_kraken", "decal_scripted")
tt.main_script.update = scripts.boss_pirate.kraken
for i, suffix in ipairs({"", "_bubbles", "_decal"}) do
	local s = E:clone_c("sprite")
	s.prefix = "kr4_p_blackthorne_skill_stun_tower" .. suffix
	s.name = "open"
	s.z = i == 3 and Z_DECALS or Z_OBJECTS + 1
	s.sort_y_offset = -20
	tt.render.sprites[i] = s
end

tt = E:register_t("fx_stage41_kraken_destroy", "fx")
tt.render.sprites[1].name = "kr4_p_blackthorne_skill_kill_tower_run"
tt.render.sprites[1].sort_y_offset = -20
tt.render.sprites[1].z = Z_OBJECTS + 1

local function blackthorne_box_template(name, size)
	local t = E:register_t(name, "decal_scripted")
	t.main_script.update = scripts.blackthorne_prisoner_box.update
	t.sound = "krv_sfx_falling-cage-on-deathBoss"
	t.render.sprites[1].prefix = "kr4_p_shadow_veznans_prisoner_box_" .. size
	t.render.sprites[1].name = "run"
	t.render.sprites[1].animated = true
	t.render.sprites[1].z = Z_OBJECTS + 9
	for i = 1, 5 do
		local sid = i + 1
		t.render.sprites[sid] = E:clone_c("sprite")
		t.render.sprites[sid].prefix = "kr4_p_veznans_prisoner_box_" .. size .. "_layer" .. i
		t.render.sprites[sid].name = "run"
		t.render.sprites[sid].animated = true
		t.render.sprites[sid].z = Z_OBJECTS + 11
	end
	for _, s in ipairs(t.render.sprites) do
		s.anchor.y = size == "small" and 0.26 or 0.24
	end
end

blackthorne_box_template("blackthorne_prisoner_box_small", "small")
blackthorne_box_template("blackthorne_prisoner_box_big", "big")

for _, cfg in ipairs({{"black_corsair_death", "BLACK_CORSAIR", "kr4_p_blackcorsair", 0.321, "idle", v(-60, 40), 1}, {"macaque_death", "MACAQUE", "kr4_p_stage41_boss_macaque", 0.3, "idleLoop", v(-50, 40), 1}, {"deep_king_death", "DEEP_KING", "kr4_p_stage41_boss_deep_king_unit_layer", 0.4828, "idle", v(-65, 40), 3}, {"flying_ghost_ship_death", "FLYING_GHOST", "kr4_p_boss_ghost_unit", 0.26, "idle", v(-35, 55), 1}}) do
	tt = E:register_t(cfg[1], "decal_scripted")
	tt.main_script.update = scripts.blackthorne_prisoner_box.prisoner
	tt.taunt_key = "ENEMY_" .. cfg[2] .. "_WITH_BLACKTHORNE_TAUNT_"
	tt.taunt_offset = cfg[6]
	tt.taunt_tail = cfg[2] == "FLYING_GHOST" and "bottom-right" or "side-right"
	for i = 1, cfg[7] do
		local s = E:clone_c("sprite")
		s.prefix = cfg[7] == 1 and cfg[3] or cfg[3] .. i
		s.anchor.y = cfg[4]
		s.name = cfg[5]
		s.z = Z_OBJECTS + 10
		s.draw_order = i
		tt.render.sprites[i] = s
	end
	if cfg[2] == "BLACK_CORSAIR" then
		local shadow = E:clone_c("sprite")
		shadow.name = "kr4_p_blackcorsair_shadow"
		shadow.animated = false
		shadow.ignore_start = true
		shadow.anchor.y = cfg[4]
		shadow.z = Z_OBJECTS + 9
		tt.render.sprites[2] = shadow
	end
end

for i = 1, 4 do
	tt = E:register_t("stage41_prisoner_" .. i, i == 4 and "decal" or "decal_delayed_play")
	local s = tt.render.sprites[1]
	s.prefix = "kr4_p_mode_stage5_veznans_prisoner_" .. i
	s.anchor.y = 0
	s.z = Z_OBJECTS
	s.sort_y_offset = i == 4 and -146 or -145
	if i == 4 then
		s.name = "run"
		s.loop = true
	else
		s.name = "idle"
		tt.delayed_play.min_delay = 10
		tt.delayed_play.max_delay = 20
		tt.delayed_play.play_animation = "run"
		tt.delayed_play.loop_idle = true
	end
end

tt = E:register_t("mod_stage41_macaque_stomp", "mod_macaque_stomp")
E:add_comps(tt, "render")
tt.modifier.use_mod_offset = true
tt.render.sprites[1].name = "blood_splat_red"
tt.render.sprites[1].sort_y_offset = -1

tt = E:register_t("mod_stage41_shark_lifesteal", "mod_shark_lifesteal")
tt.heal_factor = 0.05

tt = E:register_t("fx_stage41_deck_teleport", "fx_pirate_miniboss_arrival")
tt.render.sprites[1].anchor.y = 0.318
tt.render.sprites[1].z = Z_OBJECTS + 12

tt = E:register_t("stage41_summon", "decal_scripted")
tt.main_script.update = scripts.stage41_blackthorne_scene.summon
for i, suffix in ipairs({"portal", "charge"}) do
	local s = E:clone_c("sprite")
	s.prefix = "kr4_p_boss_blackthorne_spawn_" .. suffix
	s.name = "in"
	s.z = i == 1 and Z_DECALS or Z_OBJECTS + 1
	tt.render.sprites[i] = s
end

tt = E:register_t("stage41_blackthorne_scene", "decal_scripted")
tt.main_script.update = scripts.stage41_blackthorne_scene.update
tt.actions = {}
tt.loop_time = 5
tt.render.sprites[1].prefix = "kr4_p_boss_blackthorne_unit"
tt.render.sprites[1].flip_x = true
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].animated = true
tt.render.sprites[1].anchor = v(0.5, 0.2)
tt.render.sprites[1].z = Z_OBJECTS + 5
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "kr4_p_boss_blackthorne_unit_shadow"
tt.render.sprites[2].flip_x = true
tt.render.sprites[2].animated = false
tt.render.sprites[2].is_shadow = true
tt.render.sprites[2].anchor = v(0.5, 0.2)
tt.render.sprites[2].z = Z_DECALS + 1

tt = E:register_t("stage41_path_bomb", "enemy_blackthorne_cluster_fragment")
tt.bullet.damage_min = 105
tt.bullet.damage_max = 120
tt.bullet.damage_radius = 50
tt.bullet.pop = {"pop_kboom"}
tt.bullet.rotation_speed = math.rad(1080)
tt.render.sprites[1].prefix = "kr4_p_boss_blackthorne_projectile_ability"
tt.sound_events.hit = "kr4_level41_pirates_sfx_barrel_explotion"

tt = E:register_t("stage41_open_path", "decal_scripted")
tt.render = nil
tt.main_script.update = scripts.stage41_blackthorne_scene.open_path

tt = E:register_t("stage41_burst", "fx")
tt.render.sprites[1].anchor.y = 0.2
tt.render.sprites[1].name = "kr4_p_stage41_burst_burst"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = E:register_t("stage41_gold_shine", "decal_delayed_play")
tt.delayed_play.min_delay = 5
tt.delayed_play.max_delay = 8
tt.delayed_play.play_animation = "run"
tt.delayed_play.loop_idle = true
tt.render.sprites[1].anchor.y = 0
tt.render.sprites[1].prefix = "kr4_p_stage41_gold"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS

tt = E:register_t("pirates_blocked", "tower_holder")
tt.tower_holder.blocked = true
tt.tower.can_be_mod = false
tt.ui.can_click = false
for _, sprite in ipairs(tt.render.sprites) do
	sprite.hidden = true
end
