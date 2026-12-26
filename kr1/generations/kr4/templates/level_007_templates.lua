local E = require("entity_db")
local S = require("sound_db")
local U = require("utils")
local V = require("lib.klua.vector")

local tt = E:register_t("decal_kr4_007_mcpato", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_click = true
tt.ui.can_select = false
tt.ui.click_rect = V.r(-50, -26, 96, 62)
tt.render.sprites[1].prefix = "stage_kr4_007_mcpato"
tt.render.sprites[1].name = "in"
tt.render.sprites[1].z = Z_DECALS

tt.main_script.update = function(this, store)
	while true do
		this.ui.can_click = true
		U.y_animation_play_once_specific_no_flip(this, "in", store.tick_ts, 1)
		local end_ts = store.tick_ts + 5
		while not this.ui.clicked and store.tick_ts < end_ts do
			coroutine.yield()
		end
		this.ui.can_click = false
		if this.ui.clicked then
			this.ui.clicked = nil
			S:queue("stage_kr4_007_scroogeswim")
			U.y_animation_play_once_specific_no_flip(this, "jump", store.tick_ts, 1)
		else
			U.y_animation_play_once_specific_no_flip(this, "out", store.tick_ts, 1)
		end
		U.y_wait_unconditional(store, math.random(8, 14))
	end
end

tt = E:register_t("decal_kr4_007_boss_shoutbox", "decal_s12_shoutbox")
tt.render.sprites[1].name = "balloon_0005"
tt.render.sprites[2].offset = V.v(3, 9)
tt.texts.list[1].size = V.v(126, 48)
tt.texts.list[1].font_size = 16
tt.texts.list[1].color = {72, 39, 16}

tt = E:register_t("decal_kr4_007_boss", "decal")
E:add_comps(tt, "taunts")
tt.taunts.decal_name = "decal_kr4_007_boss_shoutbox"
tt.taunts.offset = V.v(37, 12)
tt.taunts.delay_min = 18
tt.taunts.delay_max = 30
tt.taunts.sets.intro = E:clone_c("taunt_set")
tt.taunts.sets.intro.format = "ENEMY_BOLGUR_INTRO_TAUNT_%d"
tt.taunts.sets.intro.end_idx = 2
tt.taunts.sets.battle = E:clone_c("taunt_set")
tt.taunts.sets.battle.format = "ENEMY_BOLGUR_BATTLE_TAUNT_%d"
tt.taunts.sets.battle.end_idx = 7
tt.render.sprites[1].prefix = "stage_kr4_007_boss_dwarf"
tt.render.sprites[1].z = Z_OBJECTS
tt.render.sprites[2] = E:clone_c("sprite")
tt.render.sprites[2].animated = false
tt.render.sprites[2].name = "boss_dwarf_throne_0001"
tt.render.sprites[2].z = Z_OBJECTS - 1
tt.render.sprites[2].offset = V.v(3, -29.5)

tt = E:register_t("ps_kr4_007_boss_dwarf", "particle_system")
tt.particle_system.name = "stage_kr4_007_boss_dwarf_smoke_particle_run"
tt.particle_system.animated = true
tt.particle_system.particle_lifetime = {fts(8), fts(8)}
tt.particle_system.emission_rate = 30

tt = E:register_t("bomb_kr4_007_boss_dwarf", "bomb_goblin_zapper")
tt.bullet.damage_max = 150
tt.bullet.damage_min = 100
tt.bullet.damage_radius = 60
tt.bullet.damage_decay_random = true
tt.bullet.flight_time = 1
tt.bullet.align_with_trajectory = true
tt.bullet.particles_name = "ps_kr4_007_boss_dwarf"
tt.bullet.pop = nil
tt.render.sprites[1].animated = true
tt.render.sprites[1].name = "stage_kr4_007_boss_dwarf_mecha_travel"
tt.render.sprites[1].flip_x = true
tt.sound_events.insert = "dwarves_boss_dwarf_missile_release"
