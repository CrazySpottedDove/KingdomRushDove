local E = require("entity_db")
local S = require("sound_db")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")

local tt = E:register_t("decal_kr4_010_hodor", "decal_scripted")
E:add_comps(tt, "ui")
tt.ui.can_select = false
tt.ui.click_rect = V.r(-30, -10, 65, 66)
tt.render.sprites[1].prefix = "stage_kr4_010_hodor"
tt.render.sprites[1].anchor.y = 0.34
tt.render.sprites[1].z = Z_DECALS
tt.main_script.update = function(this, store)
	for i = 1, 3 do
		this.ui.can_click = true
		while not this.ui.clicked do
			coroutine.yield()
		end
		this.ui.can_click = false
		this.ui.clicked = nil
		S:queue("stage_kr4_010_holdthedoor_doorhit")
		U.y_animation_play_once_specific_no_flip(this, "tap" .. i, store.tick_ts, 1)
		if i == 2 then
			S:queue("stage_kr4_010_holdthedoor_doorbreak")
			U.animation_start_default(this, "idle2", nil, store.tick_ts, true)
		end
	end
	S:queue("stage_kr4_010_holdthedoor_doorfall")
	S:queue("stage_kr4_010_holdthedoor_zombies")
	U.animation_start_once_specific_no_flip(this, "end", store.tick_ts, 1)
end

tt = E:register_t("decal_kr4_010_warning", "decal_timed")
tt.render.sprites[1].name = "viking_boss_power_shadows"
tt.render.sprites[1].animated = false
tt.render.sprites[1].alpha = 180
tt.render.sprites[1].z = Z_DECALS
tt.timed.runs = INT_32_MAX
tt.timed.duration = 0.85

local weapons = {"stage_kr4_010_viking_boss_axe_decal_run", "stage_kr4_010_viking_boss_arrow_decal_run", "stage_kr4_010_viking_boss_spear_decal_run"}

tt = E:register_t("decal_kr4_010_impact", "decal_timed")
tt.render.sprites[1].name = weapons[1]
tt.render.sprites[1].z = Z_OBJECTS
tt.timed.runs = INT_32_MAX
tt.timed.duration = 0.8

tt = E:register_t("decal_kr4_010_viking", "decal_scripted")
tt.render.sprites[1].prefix = "stage_kr4_010_viking_boss"
tt.render.sprites[1].anchor.y = 0.136
tt.main_script.update = function(this, store)
	local damage_type = bit.bor(DAMAGE_TRUE, DAMAGE_EXPLOSION, DAMAGE_FX_EXPLODE)
	while store.wave_group_number < 2 do
		coroutine.yield()
	end
	while not store.waves_finished do
		local soldiers = U.find_soldiers_in_range(store.soldiers, this.pos, 0, 1e99, 0, F_FLYING)
		if soldiers then
			local cluster = {}
			for _, soldier in ipairs(table.random_order(soldiers)) do
				local near = U.find_soldiers_in_range(soldiers, soldier.pos, 0, 120, 0, F_FLYING)
				if #near > #cluster then
					cluster = near
				end
			end
			local x, y = 0, 0
			for _, soldier in ipairs(cluster) do
				x, y = x + soldier.pos.x, y + soldier.pos.y
			end
			x, y = x / #cluster, y / #cluster

			U.animation_start_once_specific_no_flip(this, "attack", store.tick_ts, 1)
			local strikes = {}
			for i = 1, math.random(4, 7) do
				local pos = V.v(x + math.random(-70, 70), y + math.random(-45, 45))
				SU.insert_sprite(store, "decal_kr4_010_warning", pos)
				strikes[i] = pos
			end
			U.y_wait_unconditional(store, 0.85)
			for _, pos in ipairs(strikes) do
				local impact = SU.insert_sprite(store, "decal_kr4_010_impact", pos)
				impact.render.sprites[1].name = table.random(weapons)
				local targets = U.find_soldiers_in_range(store.soldiers, pos, 0, 80, 0, F_FLYING)
				if targets then
					for _, target in ipairs(targets) do
						U.queue_damage(store, E.assign_damage(damage_type, 80, this.id, target.id))
					end
				end
				U.y_wait_unconditional(store, 0.12)
			end
			U.animation_start_default(this, "idle", nil, store.tick_ts, true)
			U.y_wait_unconditional(store, math.random(20, 25))
		else
			U.y_wait_unconditional(store, 2)
		end
	end
end
