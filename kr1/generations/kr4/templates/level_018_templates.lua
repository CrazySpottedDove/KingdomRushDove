local E = require("entity_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local simulation = require("simulation")

local tt = E:register_t("decal_kr4_018_kermit", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-22, 0, 44, 42)
tt.render.sprites[1].prefix = "stage_kr4_018_stage_17_kermit"
tt.render.sprites[1].name = "idle"
tt.render.sprites[1].anchor.y = 0
tt.render.sprites[1].z = Z_DECALS
tt.main_script.update = function(this, store)
	while true do
		U.animation_start_default(this, "idle", nil, store.tick_ts, true)
		U.y_wait(store, math.random(15, 30), function()
			return this.ui.clicked
		end)
		local action = this.ui.clicked and "drink" or "foot"
		this.ui.clicked = nil
		U.y_animation_play_default(this, action, nil, store.tick_ts)
	end
end

tt = E:register_t("fx_kr4_018_splash", "fx")
tt.render.sprites[1].name = "bullywag_spawner_splash_run"
tt.render.sprites[1].anchor.y = 0.187

tt = E:register_t("controller_kr4_018_ambush")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	local event = this.event
	local pool = this.pool
	local pi, ni = pool.pi, pool.ni
	for i = 1, event[5] do
		local ts = this.ts + event[2] + (i - 1) * event[6]
		while store.tick_ts < ts do
			coroutine.yield()
		end
		U.animation_start_group(pool, "active", nil, store.tick_ts, false, 1)
		U.y_wait_unconditional(store, 1)
		U.animation_start_group(pool, "idle", nil, store.tick_ts, true, 1)
		SU.insert_sprite(store, "fx_kr4_018_splash", pool.pos)
		U.y_wait_unconditional(store, 0.6)
		local enemy = E:create_entity(event[4])
		enemy.nav_path.pi, enemy.nav_path.spi, enemy.nav_path.ni = pi, 1, ni
		enemy.pos = V.vclone(pool.pos)
		simulation:queue_insert_entity(enemy)
	end
	store.level.ambushes = store.level.ambushes - 1
	simulation:queue_remove_entity(this)
end
