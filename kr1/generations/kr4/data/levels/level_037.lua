local LU = require("level_utils")
local SU = require("script_utils")
local V = require("lib.klua.vector")

local level = {}

local crowd = {
	{148, 738, "HM_left"},
	{195, 700, "HM_left"},
	{234, 658, "HM_left"},
	{307, 754, "HM_right"},
	{338, 721, "HM_right"},
	{371, 687, "HM_right"},
	{719, 756, "vez_left"},
	{687, 723, "vez_left"},
	{655, 688, "vez_left"},
	{899, 738, "vez_right"},
	{848, 695, "vez_right"},
	{796, 654, "vez_right"},
	{252, 123, "HM_down"},
	{210, 56, "HM_down"},
	{786, 120, "vez_down"},
	{826, 46, "vez_down"}
}

function level:init(store)
	self.awaiting_boss = store.level_mode == GAME_MODE_CAMPAIGN
end

function level:update(store)
	SU.insert_sprite(store, "decal_kr4_hh_malagar", V.v(403, 661))
	for _, p in ipairs(crowd) do
		local e = SU.insert_sprite(store, "decal_kr4_037_crowd", V.v(p[1], p[2]))
		e.render.sprites[1].prefix = "kr4_hh_croud_" .. p[3]
		e.malik = p[1] < 512
	end
	local chair = SU.insert_sprite(store, "decal_kr4_037_chair", V.v(117, 489))
	if self.awaiting_boss then
		local fight = SU.insert_sprite(store, "controller_kr4_hh_boss", V.v(0, 0))
		fight.stage, fight.boss, fight.path = "037", "malik", 4
		fight.wave_thread, store.wave_spawn_thread = store.wave_spawn_thread, nil
		fight.actor = SU.insert_sprite(store, "decal_kr4_037_throne", chair.pos)
	else
		chair.render.sprites[1].name = "kr4_hh_boss_defeat_decal"
	end
	while not store.waves_finished or LU.has_alive_enemies(store) or self.awaiting_boss do
		coroutine.yield()
	end
end

return level
