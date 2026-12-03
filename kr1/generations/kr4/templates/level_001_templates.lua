local E = require("entity_db")

local tt = E:register_t("decal_stage_150_light", "decal_scripted")
tt.render.sprites[1].name = "stage_150_light_0001"
tt.render.sprites[1].animated = false
tt.render.sprites[1].z = Z_OBJECTS
-- TODO: 修正这些decal的坐标,然后改为显示
tt.render.sprites[1].hidden = true
tt.main_script.insert = function(this, store)
	this.light_phase = math.random() * math.pi * 2
	this.light_speed = math.pi * 2 / (1.5 + math.random() * 1.5)
	this.light_min = 40
	this.light_max = 255
	this.light_start_ts = store.tick_ts

	return true
end
tt.main_script.update = function(this, store)
	while true do
		local t = store.tick_ts - this.light_start_ts
		local k = 0.5 + 0.5 * math.sin(t * this.light_speed + this.light_phase)

		this.render.sprites[1].alpha = this.light_min + math.floor((this.light_max - this.light_min) * k + 0.5)

		coroutine.yield()
	end
end
