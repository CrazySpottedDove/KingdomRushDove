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
tt.render.sprites[1].prefix = "kr4_p_boss_blackthorne_parrot_coin"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS + 20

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
		t.render.sprites[sid].z = Z_OBJECTS + 10
	end
	return t
end

blackthorne_box_template("blackthorne_prisoner_box_small", "small")
blackthorne_box_template("blackthorne_prisoner_box_big", "big")

tt = E:register_t("stage41_blackthorne_scene", "decal_scripted")
tt.main_script.update = scripts.stage41_blackthorne_scene.update
tt.loop_time = 5
tt.render.sprites[1].prefix = "kr4_p_boss_blackthorne_unit"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].animated = true
tt.render.sprites[1].anchor = v(0.5, 0.2)
tt.render.sprites[1].z = Z_OBJECTS + 5
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].name = "kr4_p_boss_blackthorne_unit_shadow"
tt.render.sprites[2].animated = false
tt.render.sprites[2].is_shadow = true
tt.render.sprites[2].anchor = v(0.5, 0.2)
tt.render.sprites[2].z = Z_DECALS + 1

tt = E:register_t("stage41_burst", "fx")
tt.render.sprites[1].name = "kr4_p_stage41_burst_burst"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS + 1

tt = E:register_t("stage41_gold_shine", "decal")
tt.render.sprites[1].name = "kr4_p_stage41_gold_run"
tt.render.sprites[1].animated = true
tt.render.sprites[1].z = Z_OBJECTS

tt = E:register_t("pirates_blocked", "tower_holder")
tt.tower_holder.blocked = true
tt.tower.can_be_mod = false
tt.ui.can_click = false
for _, sprite in ipairs(tt.render.sprites) do
	sprite.hidden = true
end
