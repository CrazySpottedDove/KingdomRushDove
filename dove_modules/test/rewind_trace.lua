local ffi = require("ffi")
local trace = {}
local random = math.random
local active

function math.random(...)
	local result = random(...)
	if active then
		local a, b = ...
		active("random.arg1", a)
		active("random.arg2", b)
		active("random.result", result)
	end
	return result
end

local function value(v)
	if type(v) == "number" then
		return string.format("%.17g", v)
	end
	return tostring(v)
end

local story

local function tracked(e)
	return e.enemy or e.hero or e.soldier or e.tower or e.bullet or e.modifier or story and e.template_name:find("^controller_stage_")
end

local attack_types = {"melee", "ranged", "attacks", "timed_attacks"}

local function capture(d, put, boundary)
	put("tick_ts", d.tick_ts)
	if not boundary then
		put("tick_length", d.tick_length)
		put("speed_factor", d.speed_factor)
	end
	put("wave", d.wave_group_number)
	put("gold", d.player_gold)
	put("lives", d.lives)
	if story then
		local camera, paths = story.camera, story.paths
		put("camera.x", camera.x)
		put("camera.y", camera.y)
		put("camera.zoom", camera.zoom)
		put("level.run_complete", d.level.run_complete)
		put("level.island_soldiers_cinematic", d.level.island_soldiers_cinematic)
		for pi, enabled in ipairs(paths.active_paths) do
			put("path.active", enabled)
			local ranges = paths.invalid_ranges[pi]
			put("path.ranges", #ranges)
			for _, range in ipairs(ranges) do
				put("from", range[1])
				put("to", range[2])
				put("flags", range[3])
			end
		end
	end
	local ids = {}
	for id, e in pairs(d.entities) do
		if tracked(e) then
			ids[#ids + 1] = id
		end
	end
	table.sort(ids)
	put("entities", #ids)
	for _, id in ipairs(ids) do
		local e = d.entities[id]
		put("id", id, e)
		put("template", e.template_name)
		put("pos.x", e.pos and e.pos.x)
		put("pos.y", e.pos and e.pos.y)
		if story then
			put("visibility_wave", e.visibility_wave)
			put("remove_stone_1", e.remove_stone_1)
			put("wave6_open", e._wave6_open)
		end
		if e.health then
			put("hp", e.health.hp)
			put("armor", e.health.armor)
			put("magic_armor", e.health.magic_armor)
			put("dead", e.health.dead)
		end
		if e.nav_path then
			put("path", e.nav_path.pi)
			put("subpath", e.nav_path.spi)
			put("node", e.nav_path.ni)
		end
		if e.motion then
			put("max_speed", e.motion.max_speed)
			put("dest.x", e.motion.dest.x)
			put("dest.y", e.motion.dest.y)
			put("velocity.x", e.motion.speed.x)
			put("velocity.y", e.motion.speed.y)
		end
		if e.enemy then
			put("blockers", #e.enemy.blockers)
			for _, blocker in ipairs(e.enemy.blockers) do
				put("blocker", blocker)
			end
		end
		if e.soldier then
			put("target_id", e.soldier.target_id)
		end
		if e.tower then
			put("holder_id", e.tower.holder_id)
			put("level", e.tower.level)
			if e.barrack then
				put("rally.x", e.barrack.rally_pos.x)
				put("rally.y", e.barrack.rally_pos.y)
			end
			if e.powers then
				local names = {}
				for name in pairs(e.powers) do
					names[#names + 1] = name
				end
				table.sort(names)
				for _, name in ipairs(names) do
					put("power", name)
					put("power.level", e.powers[name].level)
				end
			end
		end
		for _, kind in ipairs(attack_types) do
			local group = e[kind]
			if group then
				put("attack.type", kind)
				for i, attack in ipairs(group.attacks or group.list) do
					put("attack.index", i)
					put("attack.ts", attack.ts)
					put("attack.cooldown", attack.cooldown)
					put("attack.target_id", attack.target_id)
				end
			end
		end
		local effect = e.bullet or e.modifier
		if effect then
			put("source_id", effect.source_id)
			put("target_id", effect.target_id)
			put("ts", effect.ts)
			put("duration", effect.duration)
			put("flight_time", effect.flight_time)
		end
		if e.render then
			for i, s in ipairs(e.render.sprites) do
				put("sprite.index", i)
				put("sprite.name", s.name)
				put("sprite.ts", s.ts)
				put("sprite.runs", s.runs)
				put("sprite.frame_idx", s.frame_idx)
				put("sprite.sync_flag", s.sync_flag)
			end
		end
	end
end

function trace.start(sim, cinematic)
	story = cinematic
	local tick, insert, remove = sim.do_tick, sim.insert_entity, sim.remove_entity
	assert(sim.store.tick_ts == 0, "check_rewind requires a fresh level")
	local frames, frame = {}, {}
	local index, offset, entity = 1, 0, nil
	local positions
	local check = {
		fields = 0,
		ticks = 0,
		random_calls = 0,
		max_distance = 0,
		nan_fields = 0
	}

	local function put(name, v, e)
		offset = offset + 1
		if e then
			entity = e
			if name == "id" and e.enemy then
				if check.phase then
					local n = positions[e.id]
					if n and frame[n + 1] == e.template_name then
						local x, y = frame[n + 2], frame[n + 3]
						if x ~= e.pos.x or y ~= e.pos.y then
							local dx, dy = x - e.pos.x, y - e.pos.y
							check.max_distance = math.max(check.max_distance, math.sqrt(dx * dx + dy * dy))
							check.position_diff = check.position_diff or string.format("enemy tick=%d id=%d/%s expected=(%s,%s) actual=(%s,%s)", index, e.id, e.template_name, value(x), value(y), value(e.pos.x), value(e.pos.y))
						end
					end
				else
					positions[e.id] = offset
				end
			end
		end
		if v ~= v and not check.phase then
			check.nan_fields = check.nan_fields + 1
			check.first_nan = check.first_nan or string.format("tick=%d id=%s field=%s", index, entity and entity.id or "-", name)
		end
		if check.phase then
			local expected = frame[offset]
			local same = expected == v
			if v ~= v and expected ~= expected then
				same = ffi.string(ffi.new("double[1]", expected), 8) == ffi.string(ffi.new("double[1]", v), 8)
			end
			if not check.diff and (not same or frame.names[offset] ~= name) then
				check.diff = string.format("%s tick=%d ts=%s entity=%s/%s field=%s expected=%s (%s) actual=%s", check.phase, index, value(sim.store.tick_ts), entity and entity.id or "-", entity and entity.template_name or "-", name, value(frame[offset]), frame.names[offset] or "end", value(v))
			end
		else
			check.fields = check.fields + 1
			if name == "random.result" then
				check.random_calls = check.random_calls + 1
			end
			frame[offset] = v
			frame.names[offset] = name
		end
	end

	local function begin()
		entity = nil
		offset = 0
		frame = check.phase and frames[index] or {
			names = {},
			enemies = {}
		}
		positions = frame.enemies
		active = put
	end

	function sim:do_tick(dt)
		if not active then
			begin()
		end
		tick(self, dt)
		entity = nil
		capture(self.store, put)
		put("end", true)
		if not check.phase then
			frames[index] = frame
			check.ticks = index
		end
		index = index + 1
		begin()
	end

	for name, method in pairs({
		insert_entity = insert,
		remove_entity = remove
	}) do
		sim[name] = function(self, e)
			if active and tracked(e) then
				put(name, e.id, e)
				put("template", e.template_name)
			end
			return method(self, e)
		end
	end

	function check:checkpoint(expected)
		if self.phase and index - 1 ~= expected then
			return
		end
		entity = nil
		if self.phase then
			positions = frame.boundary or {}
		else
			positions = {}
			frame.boundary = positions
			frames[index] = frame
		end
		capture(sim.store, put, true)
		put("checkpoint", true)
		positions = frame.enemies
	end

	function check:replay()
		active = nil
		index = 1
		self.phase = "replay"
	end

	function check:verify(expected)
		if self.diff then
			error(self.diff .. " | " .. (self.position_diff or "no coordinate difference observed") .. " max_distance=" .. value(self.max_distance))
		end
		assert(index - 1 == expected, string.format("%s ticks expected=%d actual=%d", self.phase, expected, index - 1))
	end

	function check:signal(name, duration, pos, zoom)
		put("signal", name)
		if name == "pan-zoom-camera" then
			put("camera.duration", duration)
			put("camera.target.x", pos.x)
			put("camera.target.y", pos.y)
			put("camera.target.zoom", zoom)
		end
	end

	function check:stop()
		story = nil
		active = nil
		sim.do_tick, sim.insert_entity, sim.remove_entity = tick, insert, remove
	end
	return check
end

return trace
