local E = require("entity_db")
local S = require("sound_db")
local U = require("utils")

local tt = E:register_t("decal_kr4_sapos_spawner", "decal")
for i = 1, 2 do
	local sprite = E:clone_c("sprite")
	sprite.prefix = "bullywag_spawner_layer" .. i
	sprite.name = "idle"
	sprite.group = 1
	sprite.z = Z_DECALS
	tt.render.sprites[i] = sprite
end

tt = E:register_t("controller_kr4_sapos_ambience")
E:add_comps(tt, "main_script")
tt.main_script.update = function(this, store)
	while true do
		U.y_wait_unconditional(store, math.random(this.min_delay, this.max_delay))
		S:queue("kr4_level17_ambience_" .. table.random(this.sounds))
	end
end
