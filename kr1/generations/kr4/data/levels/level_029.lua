local LU = require("level_utils")
local SU = require("script_utils")
local U = require("utils")
local V = require("lib.klua.vector")
local signal = require("lib.hump.signal")
local halloween = require("kr1.generations.kr4.data.halloween")
local level = {}

function level:init(store)
	self.awaiting_boss = store.level_mode == GAME_MODE_CAMPAIGN
	self.summoning = false
	if self.awaiting_boss then
		store.hud_wave_total = 15
	end
	self.parts = 0
end

function level:on_wave_end(store, wave)
	if self.awaiting_boss and wave == 15 then
		while LU.has_alive_enemies(store) do
			coroutine.yield()
		end
		self.summoning = true
		while self.summoning do
			coroutine.yield()
		end
		U.y_wait_unconditional(store, 3)
	end
end

function level:update(store)
	for _, part in ipairs({{"axe", 79, 352}, {"belt", 795, 157}, {"hand", 913, 480}, {"helmet", 405, 553}, {"shoulder", 270, 130}}) do
		SU.insert_sprite(store, "decal_kr4_029_" .. part[1], V.v(part[2], part[3]))
	end
	SU.insert_sprite(store, "decal_kr4_029_eyes", V.v(505, 728))
	if self.awaiting_boss then
		local lords = SU.insert_sprite(store, "decal_kr4_029_lords", V.v(508, 670))
		SU.insert_sprite(store, "decal_kr4_029_statue", V.v(481.91, 722.8))
		if not store.restarted then
			signal.emit("hide-gui")
			lords.wave_thread, store.wave_spawn_thread = store.wave_spawn_thread, nil
		end
	end
	halloween.update(self, store)
end

return level
