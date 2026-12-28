require("lib.klua.table")

return function(data)
	for i, group in ipairs(data.groups) do
		for _, wave in ipairs(group.waves) do
			local spawns = {}
			for _, spawn in ipairs(wave.spawns) do
				if spawn.max == 1 then
					spawn.interval = 0
				elseif spawn.interval > 0 then
					local first = table.clone(spawn)
					first.max = 1
					first.interval = 0
					first.interval_next = 0
					spawns[#spawns + 1] = first
					spawn.max = spawn.max - 1
				end
				spawns[#spawns + 1] = spawn
			end
			wave.spawns = spawns
		end

		if group.flag_delay then
			for _, wave in ipairs(data.groups[i - 1].waves) do
				local spawns = wave.spawns
				local last = spawns[#spawns]
				last.interval_next = 0
				local wait = table.clone(last)
				wait.max = 0
				wait.interval = group.flag_delay
				spawns[#spawns + 1] = wait
			end
		end
	end
	return data
end
