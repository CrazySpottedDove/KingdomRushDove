love = {
	audio = {},
	system = {
		getProcessorCount = function()
			return 1
		end
	},
	filesystem = {
		load = loadfile
	}
}

local db = require("all.sound_db")
db:init("_assets/kr1-desktop/sounds")
local id = "DeathEplosion"
local max = db.source_groups.DEATH.max_sources
local queue = db.request_queue

for i = 1, 115 do
	db:queue(id)
end
assert(#queue == max)
db:queue(id, {
	gain = 0.1
})
for i = 1, 115 do
	db:queue(id)
end
assert(#queue == max * 2 + 1 and queue[max + 1].options.gain == 0.1)
db:queue("DeathBig")
db:queue(id)
assert(#queue == max * 2 + 3)
db:clear_all()

db.source_groups.DEATH.max_sources = 1
db:queue(id)
db:queue(id)
assert(#queue == 1)
db:register_sounds({
	[id] = {
		files = {"custom.ogg"},
		source_group = "DEATH"
	}
})
db:queue(id)
db:queue(id)
assert(#queue == 3 and queue[3].options.files[1] == "custom.ogg")
print("sound_db OK")
