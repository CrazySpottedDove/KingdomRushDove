local main_script = {}
local resumeWithStatus = coroutine.resumeWithStatus

local perf = require("dove_modules.perf.perf")

local log = require("lib.klua.log"):new("systems")

main_script.name = "main_script"

function main_script:init(store)
	store.entities_with_main_script_on_update_count = 0
	store.entities_with_main_script_on_update = {}
	store.entities_with_main_script_on_update_index = {}
	store._dominant_entity = nil
end

function main_script:on_insert(entity, store)
	if entity.main_script then
		if entity.main_script.insert then
			store._dominant_entity = entity
			local result = entity.main_script.insert(entity, store)
			store._dominant_entity = nil
			return result
		else
			return true
		end
	else
		return true
	end
end

function main_script:on_insert_unconditional(e, d)
	local s = e.main_script
	if s and s.update then
		d.entities_with_main_script_on_update_count = d.entities_with_main_script_on_update_count + 1
		d.entities_with_main_script_on_update[d.entities_with_main_script_on_update_count] = e
		d.entities_with_main_script_on_update_index[e.id] = d.entities_with_main_script_on_update_count
	end
end

function main_script:on_remove_unconditional(e, d)
	local s = e.main_script
	if s and s.update then
		local index = d.entities_with_main_script_on_update_index[e.id]
		if not index then
			log.error(string.format(_("MAIN_SCRIPT_UPDATE_NOT_REGISTERED"), e.template_name))
			return
		end
		local last_entity = d.entities_with_main_script_on_update[d.entities_with_main_script_on_update_count]
		d.entities_with_main_script_on_update[index] = last_entity
		d.entities_with_main_script_on_update_index[last_entity.id] = index
		d.entities_with_main_script_on_update[d.entities_with_main_script_on_update_count] = nil
		d.entities_with_main_script_on_update_index[e.id] = nil
		d.entities_with_main_script_on_update_count = d.entities_with_main_script_on_update_count - 1
	end
end

function main_script:on_update(dt, ts, store)
	perf.start("coro")
	for i = 1, store.entities_with_main_script_on_update_count do
		local e = store.entities_with_main_script_on_update[i]
		local s = e.main_script

		-- 协程型脚本
		if not s.co and s.runs ~= 0 then
			s.runs = s.runs - 1
			s.co = coroutine.create(s.update)
		end

		local co = s.co
		if co then
			store._dominant_entity = e
			local status, err = resumeWithStatus(co, e, store)

			if status == "error" then
				log.error("Error running " .. e.template_name .. " coro: " .. tostring(err) .. debug.traceback(co))
				simulation:queue_remove_entity(e)

				if LLDEBUGGER then
					LLDEBUGGER.start()
				end
			end

			if status ~= "suspended" and s.co == co then
				s.co = nil
			end
		end
	end
	perf.stop("coro")

	store._dominant_entity = nil
	perf.set_coros(store.entities_with_main_script_on_update_count)
end

function main_script:on_remove(entity, store)
	if entity.main_script and entity.main_script.remove then
		store._dominant_entity = entity
		local result = entity.main_script.remove(entity, store)
		store._dominant_entity = nil
		return result
	else
		return true
	end
end

return main_script
