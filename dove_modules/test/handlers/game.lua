-- 局内命令：下一波、资源、造塔/升级、状态查询。
local storage = require("all.storage")
local util = require("dove_modules.test.util")
local autoplay = require("dove_modules.test.handlers.autoplay")
local game = {}

local function store(harness)
	return util.store(harness)
end

local function ensure_slot()
	if not storage:load_slot(1) then
		storage:create_slot(1)
	end

	storage:set_active_slot(1)

	return storage:load_slot()
end

--- 开局前配置（法术选择/法术等级/难度等），必须在 open_level 之前调用。
function game.configure(harness, args)
	local slot = ensure_slot()

	if args.spell ~= nil then
		slot.spell_power_id = args.spell
	end

	if args.difficulty ~= nil then
		slot.difficulty = tonumber(args.difficulty)
	end

	if args.spell_level ~= nil then
		local level = tonumber(args.spell_level)
		local UP = require("kr1.upgrades")

		UP.levels.rain = level
		UP.levels.reinforcements = level
	end

	storage:save_slot(slot)

	return {
		spell = slot.spell_power_id,
		difficulty = slot.difficulty,
		spell_level = args.spell_level
	}
end

local function rewind_to(g, rewind, ts)
	rewind:toggle(g.game_gui)
	assert(rewind.panel_open)
	rewind:start(g, ts)
	local deadline = love.timer.getTime() + 60
	while rewind.state ~= rewind.STATE_IDLE do
		assert(love.timer.getTime() < deadline, "rewind timeout")
		g:update(TICK_LENGTH)
	end
end

local function swap_layout(d, positions)
	local slots = {}
	for id, e in pairs(d.entities) do
		if e.tower and e.tower.holder_id then
			local key = e.tower.holder_id
			assert(not slots[key], "stacked towers at " .. key)
			assert(d.towers[id] == e, "tower index mismatch at " .. key)
			local pos = positions[key]
			assert(e.pos.x == pos.x and e.pos.y == pos.y, "tower position mismatch at " .. key)
			slots[key] = e.template_name
		end
	end
	for key in pairs(positions) do
		assert(slots[key], "empty slot at " .. key)
	end
	return slots
end

function game.check_swap(harness)
	local g = util.require_game(harness)
	local gui, d = g.game_gui, g.store
	local rewind = require("dove_modules.time_rewind")
	harness:tick(1)
	harness.autoplay.send_next_wave = false
	harness:tick(160)
	local ids = util.tower_holder_ids(d)
	local a, b = ids[1], ids[2]
	local positions = {}
	for _, e in pairs(d.towers) do
		if e.tower.holder_id then
			positions[e.tower.holder_id] = {
				x = e.pos.x,
				y = e.pos.y
			}
		end
	end
	local function click(e, action, arg)
		gui:select_entity(e)
		local menu = gui.towermenu
		menu:button_callback(menu.buttons[1], {
			action = action,
			action_arg = arg
		}, e)
	end
	local function place(target)
		gui:select_entity(target)
		harness:tick(24)
		assert(not gui.selected_entity and gui.towermenu.hidden, "swap opened the target menu")
		assert(not gui.swap_entity and not target.ui.can_click)
	end
	click(util.find_holder(d, a), "tw_upgrade", "tower_ghost_lvl4")
	harness:tick(60)
	local before = d.tick_ts
	harness:tick(5)
	click(util.find_tower_by_holder(d, a), "tw_change_mode")
	harness:tick(10)
	rewind_to(g, rewind, before)
	assert(not gui.swap_entity and not gui.tower_ghost_hover_controller)
	click(util.find_tower_by_holder(d, a), "tw_change_mode")
	harness:tick(10)
	local picked = d.tick_ts
	harness:tick(5)
	gui:deselect_all()
	harness:tick(10)
	rewind_to(g, rewind, d.tick_ts)
	assert(not gui.swap_entity and not gui.tower_ghost_hover_controller, "cancelled swap restored")
	rewind_to(g, rewind, picked)
	assert(gui.swap_entity == util.find_tower_by_holder(d, a) and gui.mode == GUI_MODE_SWAP_TOWER)
	place(util.find_holder(d, b))
	harness:tick(40)
	local mid = d.tick_ts
	assert(not util.find_tower_by_holder(d, a) and not util.find_holder(d, b))
	harness:tick(180)
	local first = swap_layout(d, positions)
	assert(first[b] == "tower_ghost_lvl4")
	rewind_to(g, rewind, mid)
	assert(not gui.swap_entity and not gui.tower_ghost_hover_controller)
	harness:tick(180)
	local restored = swap_layout(d, positions)
	assert(restored[a] == first[a] and restored[b] == first[b])
	click(util.find_holder(d, a), "tw_upgrade", "tower_archer_1")
	harness:tick(60)
	click(util.find_tower_by_holder(d, b), "tw_change_mode")
	harness:tick(10)
	place(util.find_tower_by_holder(d, a))
	harness:tick(200)
	local second = swap_layout(d, positions)
	assert(second[a] == "tower_ghost_lvl4" and second[b] == "tower_archer_1")
	click(util.find_tower_by_holder(d, b), "tw_upgrade", "tower_archer_2")
	harness:tick(60)
	click(util.find_tower_by_holder(d, b), "tw_sell")
	harness:tick(60)
	local final = swap_layout(d, positions)
	assert(final[a] == "tower_ghost_lvl4" and util.find_holder(d, b))
	local ts, gold = d.tick_ts, d.player_gold
	for _ = 1, 2 do
		rewind_to(g, rewind, ts)
		local result = swap_layout(d, positions)
		assert(result[a] == final[a] and result[b] == final[b] and d.player_gold == gold)
		assert(not gui.swap_entity and not gui.tower_ghost_hover_controller)
	end
	return {
		slots = #ids,
		events = rewind.event_count(),
		gold = gold
	}
end

local function send_wave(gui)
	local flag = gui.wave_flags[1]
	if IS_ANDROID then
		flag:on_click()
	end
	flag:on_click()
end

--- 对照两种显示节奏下的完整逻辑轨迹，要求从已开启回溯的关卡起点运行。
function game.check_clock(harness, args)
	local g = util.require_game(harness)
	local d = g.store
	local rewind = require("dove_modules.time_rewind")
	assert(rewind.enabled and d.tick_ts == 0)
	local hz = args.logic_hz or 1 / TICK_LENGTH
	local seconds = args.seconds or 20
	local trace = require("dove_modules.test.rewind_trace").start(g.simulation)
	local samples = 0
	local RU = require("render_utils")
	local function run(fps)
		local current, previous = {}, {}
		local current_y, previous_y = {}, {}
		local gui_frames, gui_time = 0, 0
		local clock = g.game_gui.timer:during(seconds + 1, function(dt)
			gui_frames = gui_frames + 1
			gui_time = gui_time + dt
		end)
		for i = 1, fps * seconds do
			d.paused = false
			if i == 5 * fps + 1 then
				send_wave(g.game_gui)
			end
			local ts = d.tick_ts
			g:update(1 / fps)
			assert(gui_frames == i and math.abs(gui_time - i / fps) < 1e-8, "GUI clock drift at frame " .. i)
			assert(d.tick_length == 1 / hz and math.abs(d.tick_ts - math.floor(i * hz / fps) / hz) < 1e-8, "clock drift at frame " .. i)
			if fps > hz then
				if ts ~= d.tick_ts then
					for id, e in pairs(d.enemies) do
						previous[id], current[id] = current[id], e.pos.x
						previous_y[id], current_y[id] = current_y[id], e.pos.y
					end
				end
				if d.render_lag > 0 and d.render_lag < 1 then
					for id, e in pairs(d.enemies) do
						local s = e.render.sprites[1]
						local from, to = previous[id], current[id]
						if from and from ~= to and s._draw_pos and s._render_index then
							local x = to + (from - to) * d.render_lag
							local y = current_y[id] + (previous_y[id] - current_y[id]) * d.render_lag
							local draw_x, draw_y, rank = RU.get_draw_position(s)
							assert(math.abs(draw_x - x) < 1e-8 and math.abs(draw_y - y) < 1e-8)
							assert(rank >= 1 and rank <= d.render_frames_count)
							assert(s.pos.x == to and e.pos.x == to and s.pos.y == current_y[id] and e.pos.y == current_y[id])
							samples = samples + 1
							break
						end
					end
				end
			end
			if args.draw and i % fps == 0 then
				harness.director:draw()
			end
		end
		g.game_gui.timer:cancel(clock)
		assert(d.wave_group_number > 0)
	end
	run(DRAW_FPS)
	assert(DRAW_FPS <= hz or samples > 0, "no interpolated movement")
	trace:replay()
	rewind_to(g, rewind, d.tick_ts)
	trace:verify(seconds * hz)
	local systems = g.simulation_systems
	local logic = {}
	for _, name in ipairs(systems) do
		if name ~= "render" then
			logic[#logic + 1] = name
		end
	end
	g.simulation_systems = logic
	trace:replay()
	rewind_to(g, rewind, d.tick_ts)
	g.simulation_systems = systems
	assert(not d.render_frames and d.render_frames_count == 0)
	trace:verify(seconds * hz)
	trace:replay()
	rewind_to(g, rewind, 0)
	run(hz)
	trace:verify(seconds * hz)
	trace:stop()
	return {
		fps = DRAW_FPS,
		logic = hz,
		ticks = trace.ticks,
		fields = trace.fields,
		samples = samples
	}
end

function game.check_cinematic(harness, args)
	local g = util.require_game(harness)
	local d = g.store
	local rewind = require("dove_modules.time_rewind")
	local signal = require("lib.hump.signal")
	if args.restart then
		local restart = coroutine.create(g.restart)
		while coroutine.status(restart) ~= "dead" do
			local ok, err = coroutine.resume(restart, g)
			assert(ok, err)
		end
		assert(d.restarted)
	end
	local restarted = d.restarted
	local skip = args.skip or args.restart
	local check = require("dove_modules.test.rewind_trace").start(g.simulation, {
		camera = g.camera,
		paths = require("path_db")
	})
	local previous = main.params.skip_cutscenes
	main.params.skip_cutscenes = args.skip or false
	local starts, ends, handlers = {}, {}, {}
	for _, name in ipairs({"start-cinematic", "end-cinematic", "pan-zoom-camera", "hide-gui", "show-gui", "show-curtains", "hide-curtains"}) do
		handlers[name] = signal.register(name, function(...)
			if name == "start-cinematic" then
				starts[#starts + 1] = check.ticks + 1
			elseif name == "end-cinematic" then
				ends[#ends + 1] = check.ticks + 1
			end
			check:signal(name, ...)
		end)
	end
	local episode = args.episode or 1
	local dt = args.dt or TICK_LENGTH
	local times, frames, sent = {
		[0] = 0
	}, {
		[0] = 0
	}, {}
	local total = 0
	local completed
	local function advance(i)
		if episode > 1 and i == 60 then
			love.math.setRandomSeed(args.tower_seed or 1)
			g.game_gui:build_random_towers()
		end
		d.paused = false
		if not check.phase and (skip or ends[1]) and d.next_wave_group_ready and not d.send_next_wave and g.game_gui.wave_flags[1] then
			sent[i] = true
		end
		if sent[i] then
			send_wave(g.game_gui)
		end
		g:update(dt)
	end
	for i = 1, args.limit or 6000 do
		advance(i)
		total = i
		if check.ticks > 0 and not times[check.ticks] then
			times[check.ticks] = d.tick_ts
			frames[check.ticks] = i
		end
		completed = skip and check.ticks >= 600 or ends[episode] and check.ticks >= ends[episode] + 300
		if completed then
			break
		end
	end
	assert(completed and (not skip or #starts == 0), "cinematic not completed, starts=" .. #starts .. " ends=" .. #ends .. " wave=" .. d.wave_group_number)
	local first, last = starts[episode], ends[episode]
	local target = skip and 300 or math.floor((first + last) / 2)
	if args.at == "before" then
		target = first - 1
	elseif args.at == "after" then
		target = last + 30
	end
	while target > 0 and not times[target] do
		target = target - 1
	end
	assert(target > 0 or args.at == "before", "missing target frame")
	check:checkpoint()
	starts, ends = {}, {}
	check:replay()
	rewind_to(g, rewind, times[target])
	assert(d.restarted == restarted, "rewind changed restart state")
	check:verify(target)
	check.phase = "continuation"
	for i = frames[target] + 1, total do
		advance(i)
	end
	check:checkpoint(check.ticks)
	check:verify(check.ticks)
	for name, callback in pairs(handlers) do
		signal.remove(name, callback)
	end
	main.params.skip_cutscenes = previous
	check:stop()
	return {
		restarted = restarted or false,
		first = first,
		last = last,
		target = target,
		wave = d.wave_group_number,
		ticks = check.ticks,
		starts = #starts,
		ends = #ends,
		fields = check.fields,
		nan_fields = check.nan_fields,
		first_nan = check.first_nan
	}
end

function game.check_rewind(harness, args)
	local g = util.require_game(harness)
	local d = g.store
	local rewind = require("dove_modules.time_rewind")
	assert(not g.game_gui.time_rewind_view)
	local check = rewind.enabled and require("dove_modules.test.rewind_trace").start(g.simulation)
	harness:tick(1)
	harness.autoplay.send_next_wave = false
	harness.autoplay.force_boss = false
	for _ = 1, 2000 do
		if g.game_gui.wave_flags and g.game_gui.wave_flags[1] then
			break
		end
		harness:step_once()
	end
	assert(g.game_gui.wave_flags and g.game_gui.wave_flags[1], "first wave unavailable")
	if args.towers then
		g.game_gui:build_random_towers()
	end
	send_wave(g.game_gui)
	assert(d.send_next_wave, "wave not sent")
	local function frame_dt(i)
		return args.deltas and args.deltas[(i - 1) % #args.deltas + 1] or args.dt or TICK_LENGTH
	end
	local function update_frame(i)
		d.paused = args.stress and i % 360 >= 350 or false
		g:update(i <= 120 and TICK_LENGTH or frame_dt(i))
	end
	local started = love.timer.getTime()
	local last_tick_frame = 0
	for i = 1, args.ticks do
		if i == 100 then
			g.game_gui:change_speed_factor(args.speed or 1)
		end
		if args.stress then
			if i % 240 == 0 then
				g.game_gui:change_speed_factor(({1, 2, 4, 8})[i / 240 % 4 + 1])
			end
			if d.next_wave_group_ready and g.game_gui.wave_flags[1] and not d.send_next_wave then
				send_wave(g.game_gui)
			end
		end
		local before = d.tick_ts
		update_frame(i)
		if before ~= d.tick_ts then
			last_tick_frame = i
		end
	end
	assert(d.wave_group_number > 0, "no wave")
	local elapsed = love.timer.getTime() - started
	if not rewind.enabled then
		assert(not require("dove_modules.perf.adaptive_fps").step_changes)
		assert(rewind.event_count() == 0 and #rewind.waves == 0 and not g.game_gui.time_rewind_view)
		return {
			disabled = true,
			wave = d.wave_group_number,
			elapsed = elapsed
		}
	end
	d.paused = false
	local ts, target = d.tick_ts, check.ticks
	local speed = d.speed_factor
	local fps = require("dove_modules.perf.adaptive_fps")
	local function schedule()
		return string.format("fps=%.17g counter=%d to=%.17g", fps.fps, fps.counter, d.to)
	end
	local original = schedule()
	local to, clock, rate, counter = d.to, d.ts, fps.fps, fps.counter
	check:checkpoint()
	local function advance()
		g.game_gui:change_speed_factor(1)
		for i = 1, args.future or 300 do
			g:update(frame_dt(i))
		end
		check:checkpoint(check.ticks)
	end
	advance()
	for _ = 1, args.repeats or 1 do
		check:replay()
		rewind_to(g, rewind, ts - (args.target_offset or 0))
		if last_tick_frame < args.ticks then
			g.game_gui:change_speed_factor(speed)
			for i = last_tick_frame + 1, args.ticks do
				update_frame(i)
			end
			d.paused = false
		end
		check:checkpoint(target)
		check:verify(target)
		assert(ts == d.tick_ts, "rewind time mismatch")
		assert(not g.game_gui.time_rewind_view)
		check.phase = "continuation [" .. original .. "] vs [" .. schedule() .. "]"
		if args.control_clock then
			d.to, d.ts = to, clock
			fps.counter = counter
			fps:set_fps(rate)
			check.phase = "controlled continuation"
		else
			assert(d.to == to and d.ts == clock and fps.counter == counter and fps.fps == rate, check.phase .. string.format(" ts=%.17g vs %.17g", clock, d.ts))
		end
		advance()
		check:verify(check.ticks)
	end
	check:stop()
	return {
		wave = d.wave_group_number,
		time = ts,
		elapsed = elapsed,
		events = rewind.event_count(),
		ticks = target,
		future_ticks = check.ticks - target,
		fields = check.fields,
		random_calls = check.random_calls,
		nan_fields = check.nan_fields,
		first_nan = check.first_nan,
		controlled = args.control_clock or false
	}
end

function game.click_next_wave(harness)
	store(harness).send_next_wave = true

	return {
		send_next_wave = true
	}
end

function game.force_next_wave(harness)
	store(harness).force_next_wave = true

	return {
		force_next_wave = true
	}
end

function game.set_lives(harness, args)
	local s = store(harness)

	if args.n == nil then
		error("set_lives requires n")
	end

	s.lives = tonumber(args.n)

	return {
		lives = s.lives
	}
end

function game.set_gold(harness, args)
	local s = store(harness)

	if args.n == nil then
		error("set_gold requires n")
	end

	s.player_gold = tonumber(args.n)

	return {
		gold = s.player_gold
	}
end

function game.set_speed(harness, args)
	local s = store(harness)
	local factor = tonumber(args.factor) or 1

	s.speed_factor = factor

	return {
		speed_factor = factor
	}
end

function game.build_all_towers(harness, args)
	return autoplay.build_all_towers(harness, args)
end

function game.build_tower(harness, args)
	return autoplay.build_tower(harness, args)
end

function game.upgrade_tower(harness, args)
	local s = store(harness)

	if not args.holder_id then
		error("upgrade_tower requires holder_id")
	end

	local e = util.find_tower_by_holder(s, args.holder_id)

	if not e then
		error("tower not found at holder: " .. tostring(args.holder_id))
	end

	local tmd = require("kr1.data.tower_menus_data")
	local menus = tmd[e.tower.type]
	local list = menus and (menus[e.tower.level or 1] or menus[1])

	if not list then
		error("tower menu missing for type: " .. tostring(e.tower.type))
	end

	local target = args.tower

	if not target then
		for _, item in pairs(list) do
			if item.action == "tw_upgrade" then
				target = item.action_arg

				break
			end
		end
	end

	if not target then
		error("no upgrade entry for tower: " .. tostring(e.tower.type))
	end

	if target == "tower_random_foundamental" then
		target = table.random({"tower_archer_1", "tower_mage_1", "tower_engineer_1", "tower_barrack_1"})
	end

	s.player_gold = math.max(s.player_gold or 0, 1000000)

	local TU = require("all.tower_utils")

	TU.upgrade_tower(s, e, target)

	return {
		holder_id = args.holder_id,
		upgrade_to = target
	}
end

function game.sell_tower(harness, args)
	local s = store(harness)

	if not args.holder_id then
		error("sell_tower requires holder_id")
	end

	local e = util.find_tower_by_holder(s, args.holder_id)

	if not e then
		error("tower not found at holder: " .. tostring(args.holder_id))
	end

	require("all.tower_utils").sell_tower(s, e)

	return {
		holder_id = args.holder_id,
		sold = true
	}
end

function game.get_tower_holders(harness)
	local s = store(harness)
	local ids = util.tower_holder_ids(s)

	return {
		holders = ids,
		count = #ids
	}
end

function game.get_entities(harness, args)
	local s = store(harness)
	local list = {}

	for _, e in pairs(s.entities or {}) do
		if not e.pending_removal and (not args.template or e.template_name == args.template) then
			list[#list + 1] = {
				id = e.id,
				template = e.template_name,
				x = e.pos and e.pos.x or nil,
				y = e.pos and e.pos.y or nil,
				hp = e.health and e.health.hp or nil,
				tower = e.tower and e.tower.type or nil,
				enemy = e.enemy ~= nil
			}
		end
	end

	return {
		entities = list,
		count = #list
	}
end

function game.cast_spell(harness, args)
	return autoplay.cast_spell(harness, args)
end

function game.autoplay_start(harness, args)
	return autoplay.autoplay_start(harness, args)
end

function game.autoplay_stop(harness)
	return autoplay.autoplay_stop(harness)
end

function game.set_auto_click(harness, args)
	return autoplay.set_auto_click(harness, args)
end

function game.set_force_boss(harness, args)
	return autoplay.set_force_boss(harness, args)
end

function game.report(harness)
	return autoplay.report(harness)
end

function game.set_lives_old(harness, args)
	return game.set_lives(harness, args)
end

return game
