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
local initial_file = db.sounds[id].files[1]
local group = db.source_groups.DEATH
local voices = db.active_sources.DEATH
local plays, stops = 0, 0
local source = {}
source.__index = source

function source:clone()
	return setmetatable({}, source)
end

function source:isPlaying()
	return self.playing
end

function source:play()
	plays = plays + 1
	self.playing = true
	return true
end

function source:stop()
	stops = stops + 1
	self.playing = false
end

function source:getDuration()
	return 1
end

function source:tell()
	return 0
end

function source:setVolume(volume)
	self.volume = volume
end

function source:setLooping(loop)
	self.loop = loop
end

local function expect_plays(count, dt)
	db:update(dt or 0.1)
	assert(plays == count, string.format("expected %d plays, got %d", count, plays))
	plays = 0
end

db:register_sounds({
	click = {
		files = {"click.ogg"},
		source_group = "GUI"
	}
})
for _, name in ipairs({id, "DeathBig", "click"}) do
	db.sources[db.sounds[name].files[1]] = {source:clone()}
end

for i = 1, 115 do
	db:queue(id)
	if i == 50 then
		db:queue("click")
	end
end
assert(#db.request_queue == 116)
expect_plays(group.max_sources + 1)
assert(stops == 0 and #voices == group.max_sources)
for _, voice in ipairs(voices) do
	assert(voice.id == id and voice.source.volume == db.sounds[id].gain)
end

db:queue(id)
expect_plays(1)
assert(stops == 1)

db:stop_group("DEATH")
expect_plays(0)
group.max_sources = 1
stops = 0
db:queue(id)
db:queue("DeathBig")
db:queue(id)
db:queue(id)
expect_plays(3)
assert(stops == 2 and voices[1].id == id)

db:queue(id, {
	gain = 0.1
})
db:queue(id)
expect_plays(2)
assert(voices[1].source.volume == 0.1)

db:queue(id, {
	delay = 1
})
db:queue(id)
expect_plays(1)
assert(#db.request_queue == 1)
expect_plays(1, 1)
assert(#db.request_queue == 0)

db:queue(id)
db:register_sounds({
	[id] = {
		files = {"custom.ogg"},
		source_group = "DEATH"
	}
})
db.sources["custom.ogg"] = {source:clone()}
db:queue(id)
db:queue(id)
expect_plays(2)
assert(voices[1].source == db.sources[initial_file][1])
db:register_sounds({
	repeat_loop = {
		files = {"custom.ogg"},
		loop = true,
		source_group = "DEATH"
	},
	alternate = {
		files = {"custom.ogg", initial_file},
		mode = "sequence",
		source_group = "DEATH"
	},
	counted = {
		files = {"custom.ogg"},
		loop = true,
		ref_counted = true,
		source_group = "DEATH"
	}
})
db:queue("repeat_loop")
db:queue("repeat_loop")
expect_plays(2)
assert(voices[1].source.loop)
db:queue("alternate")
db:queue("alternate")
expect_plays(2)
assert(voices[1].source == db.sources[initial_file][1])
db:queue("counted")
db:queue("counted")
expect_plays(1)
assert(db.ref_counters.counted == 2)
print("sound_db OK")
