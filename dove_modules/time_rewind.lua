-- chunkname: @./dove_modules/time_rewind.lua
-- 时间回溯：只记录玩家的「决定」（把意图解析成目标之后的那一下），回溯时重建关卡，再按固定
-- 步长重演到目标游戏时间。金币、击杀、随机流、单位位置都属于世界结果，不进日志。
--
-- 数据布局（热路径一律数组 + 数字下标）：
--   events[i] = 一次决定，按发生时间递增（同一时间点的先后就是记录顺序）：
--     [1]       发生时的游戏时钟 store.tick_ts
--     [2]       决定种类 id（time_rewind.register 分配，从 KIND_DECISION 起）
--     [3..7]    决定参数，语义由登记方定（目标键 + 参数；目标键必须用游戏自己的存档身份）
--   waves[i] = {游戏时钟, 波数}，面板横轴上的波次刻度
require("all.constants")

local log = require("lib.klua.log"):new("time_rewind")
local km = require("lib.klua.macros")
local configer = require("dove_modules.configer")
local S = require("sound_db")
local adaptive_fps = require("dove_modules.perf.adaptive_fps")
local floor = math.floor
local ceil = math.ceil
local max = math.max
local min = math.min
local perf = require("dove_modules.perf.perf")
local hook_utils = require("hook_utils")
local PS = require("all.systems.particle_system")
local render = require("all.systems.render")

local time_rewind = {}

--- 每个真实帧用于重演的时间预算（秒）。摊到多个真实帧上，回溯才有进度可看，
--- 也不会因为一次重放整个关卡而卡死。注意它只影响每帧分摊，不影响总耗时。
local BUDGET = 1 / 30

local STATE_IDLE, STATE_REBUILD, STATE_REPLAY = 1, 2, 3

-- 进度画面的阶段编号（给 UI 用，文案由 UI 自己按编号取 i18n 键）
local PHASE_REBUILD, PHASE_REPLAY = 1, 2

-- 决定数组的下标：时间、种类、5 个透传参数
local E_TIME, E_KIND, E_A, E_B, E_C, E_D, E_E = 1, 2, 3, 4, 5, 6, 7

-- 给 game.lua 判断“现在是不是在回溯”用（非 IDLE 时世界不接受输入）
time_rewind.STATE_IDLE = STATE_IDLE
-- 重建/重演也对外暴露：测试与排查要按状态分支判断，不该到处写 2/3 这种魔数
time_rewind.STATE_REBUILD = STATE_REBUILD
time_rewind.STATE_REPLAY = STATE_REPLAY

-- 与回溯面板同层、且排在面板之后的界面：打开面板时要把它们收起来，否则会盖在面板上
local PANELS_UNDER_PANEL = {"pauseview", "victoryview", "defeatview"}

-- 热路径状态放局部变量；面板要读的值在打开面板时镜像到 time_rewind 字段上。
local events = {}
local n_events = 0
-- 「决定」与原始输入共用这份日志：决定 id 从 KIND_DECISION 起，和上面的原始输入种类不重叠
local KIND_DECISION = 100
local handlers = {} -- 决定 id -> {apply, valid}
local kind_names = {} -- 决定 id -> 名字（按 id 直接下标，id 从 KIND_DECISION 起）
local kind_seq = 0 -- 已登记的决定种类数（用来发 id，不能用 #kind_names）
local kind_ids = {} -- 名字 -> 决定 id（重复登记要报错）
local cursor = 1
-- 已记过刻度的波次。初值取 0：第 0 波只是关卡开场（wave_spawn 的初始值就是 0），它的时间就是 0，
-- 轴上不需要这个刻度，所以从"第 0 波已经记过"开始
local last_wave = 0
-- 重演期间记下的最后一次音乐请求：它代表「回溯到的那一刻本该在放的曲子」
local pending_music
-- true 表示当前这次调用是重演自己派发的：要放行，也不要记回日志。
-- 玩家在回溯期间的操作与重演派发的操作走的是同一条路（game:mousepressed 等），只能这样区分。
local replaying = false
local step_cursor
local render_gaps
local render_cursor
local last_render
local original_render

--- 只记录偏离每个逻辑步更新一次画面的区间，按上次与本次游戏时间成对存放。
local function record_render(system, dt, ts, store)
	if last_render + store.tick_length ~= ts then
		local n = #render_gaps
		render_gaps[n + 1] = last_render
		render_gaps[n + 2] = ts
	end
	last_render = ts
	return original_render(system, dt, ts, store)
end

-- 名字 -> 决定 id：本体与插件在载入时登记，调用点把 id 缓进局部变量（热路径不查字符串）
time_rewind.kind = {}
time_rewind.waves = {}
time_rewind.now_time = 0
time_rewind.target_time = 0
time_rewind.progress = 0
time_rewind.phase = 0
time_rewind.state = STATE_IDLE
time_rewind.panel_open = false

local function noop()
end

--- 回溯期间顶替 game 的输入入口：玩家的真实输入一律吞掉（和原来那 6 处守卫的返回值一致）
local function block_input()
	return true
end

--- 登记一种「决定」：核心只认 id 与两个回调，语义（目标是谁、什么条件才成立）全在登记方。
--- apply(game, ...) 必须确定性：只按参数改世界，不许读鼠标/时间/随机。
--- valid(game, ...) 可选：返回 false 表示这条决定的前提（目标/状态）在重演世界里不成立，
--- 那就静默跳过 —— 前提属于世界结果（随机出现的羊、随机封印的塔），不硬造。
function time_rewind.register(name, spec)
	-- 重名不报错也不覆盖：返回已有 id，让两边共用同一种决定（登记是载入期行为，不是热路径）
	if kind_ids[name] then
		return kind_ids[name]
	end

	local id = KIND_DECISION + kind_seq

	kind_seq = kind_seq + 1
	kind_names[id] = name
	kind_ids[name] = id
	handlers[id] = spec
	time_rewind.kind[name] = id

	return id
end

--- 记录一次玩家的决定：在目标已经解析出来、动作即将生效的那一刻调用。
--- 重演派发进来的同一次调用只是借道（重演走 apply，不重新记录），所以这里对 replaying 是 no-op。
--- 读日志用（回溯面板、调试、以后扩展）：总数 + 第 i 条（i 从 1 起）。
--- 日志本身按记录顺序排列，而记录顺序就是时间递增顺序（同一 tick 的多条保持先后），所以不需要排序。
--- 第 i 条的自定义文本：登记时给了 label 就用它（例如把「技能 1 @ x,y」拼好），
--- 没给就返回 nil，UI 自己按参数拼（插件种类一般走这条）。
function time_rewind.event_label(i)
	local e = events[i]

	if not e then
		return nil
	end

	local handler = handlers[e[E_KIND]]

	return handler and handler.label and handler.label(e[E_A], e[E_B], e[E_C], e[E_D], e[E_E]) or nil
end

function time_rewind.event_count()
	return n_events
end

--- 返回第 i 条的时间、种类名与参数；越界返回 nil
--- 二分找出「时间不晚于 ts 的最后一条」的下标（没有则返回 0）。日志按时间递增，所以可以二分。
function time_rewind.event_index_at(ts)
	local lo, hi = 1, n_events

	while lo <= hi do
		local mid = math.floor((lo + hi) * 0.5)

		if events[mid][E_TIME] <= ts then
			lo = mid + 1
		else
			hi = mid - 1
		end
	end

	return hi
end

function time_rewind.event_at(i)
	local e = events[i]

	if not e then
		return nil
	end

	return e[E_TIME], kind_names[e[E_KIND]], e[E_A], e[E_B], e[E_C], e[E_D], e[E_E]
end

--- 记录一次玩家的决定：在目标已经解析出来、动作即将生效时调用，时钟由调用点传入
--- （模块不持有 store，也就没有时钟缓存）。面板打开、或正在回溯时一律不记。
function time_rewind:record_decision(id, tick_ts, a, b, c, d, e)
	if self.panel_open or self.state ~= STATE_IDLE then
		return
	end

	n_events = n_events + 1
	events[n_events] = {tick_ts, id, a, b, c, d, e}
end

--- 波次系统在「波号推进」处通知（live 与回溯重演都会走到）：重演因此会自己把时间轴上的
--- 波次刻度重建一遍。第 0 波是开场，不进时间轴；同一波重复通知只记一次。
function time_rewind:wave_started(tick_ts, wave)
	if wave == 0 or wave == last_wave then
		return
	end

	last_wave = wave
	self.waves[#self.waves + 1] = {tick_ts, wave}
end

--- 派发所有发生时间不晚于 ts 的操作（记录顺序即发生顺序，同一帧的多个事件同时间戳也照顺序走）。
--- 抽出来是因为重演收尾还要再派发一次：最后那一 tick 里到期的操作若不派发，会被 finish 当成
--- 「回溯点之后」直接丢掉（同一帧多个事件、以及拖到最右端时当前帧的操作都会踩到）。
local function dispatch_events(game, ts)
	while cursor <= n_events do
		local e = events[cursor]

		if e[E_TIME] > ts then
			break
		end

		local handler = handlers[e[E_KIND]]

		-- 只有登记过的决定会进日志；前提不成立（目标/状态在重演世界里没了）就跳过，不硬造目标。
		-- 跳过时打印一条，便于回看「哪条决定为什么没被重演」。handler 为 nil 只在插件用错 id 时发生。
		if not handler then
			print(string.format("[time_rewind] 未登记的决定 id=%s，跳过 #%d t=%.3f", tostring(e[E_KIND]), cursor, e[E_TIME]))
		elseif handler.valid and not handler.valid(game, e[E_A], e[E_B], e[E_C], e[E_D], e[E_E]) then
			print(string.format("[time_rewind] valid 不成立，跳过 #%d %s t=%.3f args=%s|%s|%s|%s|%s", cursor, tostring(kind_names[e[E_KIND]]), e[E_TIME], tostring(e[E_A]), tostring(e[E_B]), tostring(e[E_C]), tostring(e[E_D]), tostring(e[E_E])))
		else
			handler.apply(game, e[E_A], e[E_B], e[E_C], e[E_D], e[E_E])
		end

		cursor = cursor + 1
	end
end

--- 回溯期间顶替 game.update 的原函数：正常帧主体让位给重演驱动。
--- 换的是钩子链尾，插件挂在 game.update 上的 handler 照常执行、也没有额外转发层。
local function rewind_update(game, dt)
	if time_rewind.state == STATE_REBUILD then
		local ok, err = coroutine.resume(time_rewind.rebuild_co)

		if not ok then
			log.error("time rewind: rebuild failed: %s", tostring(err))
			time_rewind:finish(game)

			return true
		end

		time_rewind.progress = game.progress

		if coroutine.status(time_rewind.rebuild_co) == "dead" then
			time_rewind.rebuild_co = nil
			time_rewind.state = STATE_REPLAY
			time_rewind.phase = PHASE_REPLAY
			time_rewind.progress = 0

			-- 重演从 0 重跑一遍，时间轴上的波次刻度由重演自己重建（波次系统会在推进处通知）
			time_rewind.waves = {}
			last_wave = 0
		end

		return true
	end

	local store = game.simulation.store
	local deadline = love.timer.getTime() + BUDGET

	while store.tick_ts < time_rewind.target_time and love.timer.getTime() < deadline do
		time_rewind:replay_step(game)

		time_rewind.progress = min(1, store.tick_ts / time_rewind.target_time)
	end

	if store.tick_ts >= time_rewind.target_time then
		-- 收尾再派发一次：用落点（而不是进入这一帧时）的游戏时钟，把最后一 tick 里到期的操作补上
		replaying = true

		if not time_rewind.before_action then
			dispatch_events(game, store.tick_ts)
		end

		replaying = false

		time_rewind:finish(game)
	end

	return true
end

--- 回溯期间顶替 game.draw_game 的原函数：只画进度画面，半成品/快速重演中的世界不参与绘制。
--- 同样只换链尾，插件叠加绘制的 handler 照常执行。
local function rewind_draw(game)
	time_rewind.progress_view:draw_progress()
end

local function rewind_particle_update(system, dt, ts, store)
	for _, e in pairs(store.particle_systems) do
		local ps = e.particle_system

		if ps.track_id then
			local target = store.entities[ps.track_id]

			if target then
				ps.last_pos.x, ps.last_pos.y = e.pos.x, e.pos.y
				e.pos.x, e.pos.y = target.pos.x, target.pos.y

				if ps.track_offset then
					e.pos.x, e.pos.y = e.pos.x + ps.track_offset.x, e.pos.y + ps.track_offset.y
				end
			else
				ps.emit = false
				ps.source_lifetime = 0
			end
		end

		if ps.emit_duration and ps.emit then
			if not ps.emit_duration_ts then
				ps.emit_duration_ts = ts
			end

			if ts - ps.emit_duration_ts > ps.emit_duration then
				ps.emit = false
			end
		end

		if ps.emit then
			ps.emit_ts = ts
		else
			ps.emit_ts = ts + ps.ts_offset
		end

		if ps.source_lifetime and ts - ps.ts > ps.source_lifetime then
			ps.emit = false

			if ps.particle_count == 0 then
				simulation:queue_remove_entity(e)
			end
		end
	end
end

local EXO = require("all.exoskeleton")
local ffi = require("ffi")
local A = require("animation_db")
local I = require("lib.klove.image_db")
local table_clear = require("table.clear")

local function apply_exo(s, exo_frame)
	if exo_frame then
		s.exo_frame = exo_frame
		s.exo_hidden = nil
		local exo = EXO:get_exo_by_frame(exo_frame)

		if s.exo_hide_prefix then
			local buf = exo.floats
			local base = exo_frame.base
			local hcount = exo_frame.count
			local hidden = s.exo_hidden

			if not hidden then
				hidden = {}
				s.exo_hidden = hidden
			end

			for k = 1, hcount do
				hidden[k] = false
			end

			for i = 0, hcount - 1 do
				local o = base + i * 10

				if buf[o] == 1 then
					local pname = exo.parts[buf[o + 1]][1]

					hidden[i + 1] = false

					for j = 1, #s.exo_hide_prefix do
						if string.find(pname, s.exo_hide_prefix[j], 1, true) then
							hidden[i + 1] = true

							break
						end
					end
				end
			end
		end
	else
		s.exo_frame = nil
	end
end

local function rewind_render_update(self, dt, ts, store)
	if store.render_frames_count > store.render_frames_ffi_cap then
		store.render_frames_ffi_cap = store.render_frames_ffi_cap * 2
		store.render_frames_ffi = ffi.new("RenderFrameFFI[" .. store.render_frames_ffi_cap .. "]")
		store.render_frames_ffi_tmp = ffi.new("RenderFrameFFI[" .. store.render_frames_ffi_cap .. "]")
	end

	local render_frames = store.render_frames
	local new_frames = store.render_frames_swapper
	-- 必须保留该行！怀疑对象的写入更替引发了一些 GC 问题，导致性能暴跌。在清理后可以恢复正常
	table_clear(new_frames)

	local n = 0
	local start_idx = 1

	for i = 1, store.render_frames_count do
		local s = render_frames[i]

		if not s.marked_to_remove then
			if s._render_e_id then
				if s.ts > ts then
					s.hidden = true
					s._hidden_for_ts = true
				elseif s._hidden_for_ts then
					s.hidden = false
					s._hidden_for_ts = false
				end

				do
					local last_runs = s.runs

					if s.animated then
						local link = s._link

						if link == nil or s._link_name ~= s.name or s._link_prefix ~= s.prefix then
							local key = s.prefix and (s.prefix .. "_" .. s.name) or s.name
							local a = A.db[key]

							if a then
								link = a.link

								if not link then
									link = A:build_link(a, key)
								end

								s._link_len = a[1]
							else
								if not A.missing_animations[key] then
									log.error("animation %s not found", key)

									A.missing_animations[key] = true
								end

								link = A.EMPTY_LINK
								s._link_len = 0
							end

							s._link = link
							s._link_name = s.name
							s._link_prefix = s.prefix
						end

						local len = s._link_len
						local runs, idx

						if len > 0 then
							local fps = s.fps or A.fps
							local t = (ts - s.ts + s.time_offset) * fps

							runs = max(0, floor((ceil(t + adaptive_fps.tick_length * fps) - 1) / len))

							if s.loop then
								idx = floor(t) % len + 1
							else
								idx = max(1, min(len, ceil(t)))
							end
						else
							runs = 0
							idx = 1
						end

						s.runs = runs
						s.frame_idx = idx

						local fn = link[idx]

						if s.exo then
							apply_exo(s, fn and fn.exo_name and fn or nil)
						else
							s.sync_flag = last_runs ~= runs
							s.ss = fn
						end
					else
						local fn = s.name

						s.runs = 0
						s.frame_idx = 1

						if s.exo then
							apply_exo(s, EXO:f(fn))
						else
							s.sync_flag = last_runs ~= s.runs
							s.ss = I:s(fn)
						end
					end
				end

				if s.hide_after_runs and s.runs >= s.hide_after_runs then
					s.hidden = true
				end

				local e = store.entities[s._render_e_id]

				if s._track_e then
					s.pos.x, s.pos.y = e.pos.x, e.pos.y
				end
			end

			n = n + 1
			new_frames[n] = s
		end
	end

	store.render_frames = new_frames
	store.render_frames_swapper = render_frames
	store.render_frames_count = n + start_idx - 1
	store.render_frames_start_idx = start_idx
end

local clock_size = 1024
local clock_block = ffi.typeof([[
	struct {
		double tick_ts[$];
		double ts[$];
		double to[$];
		double to_gui[$];
		int8_t counter[$];
	}
]], clock_size, clock_size, clock_size, clock_size, clock_size)
local clocks, clock_count, original_update

local function record_update(game, dt)
	local store = game.simulation.store
	local before = store.tick_ts
	local updated = original_update(game, dt)
	if store.tick_ts > before then
		local slot = clock_count % clock_size
		local block = floor(clock_count / clock_size) + 1
		if slot == 0 then
			clocks[block] = clock_block()
		end
		local clock = clocks[block]
		clock.tick_ts[slot] = store.tick_ts
		clock.ts[slot] = store.ts
		clock.to[slot] = store.to
		clock.to_gui[slot] = store.to_gui
		clock.counter[slot] = adaptive_fps.counter
		clock_count = clock_count + 1
	end
	return updated
end

local record_decision = time_rewind.record_decision
local wave_started = time_rewind.wave_started

function time_rewind:reset(enabled)
	if original_render then
		hook_utils.SET_ORIGINAL(render, "on_render_update", original_render)
		original_render = nil
		hook_utils.SET_ORIGINAL(adaptive_fps.scene, "update", original_update)
		original_update = nil
	end
	self.enabled = enabled
	clocks = enabled and {} or nil
	clock_count = 0
	render_gaps = self.enabled and {} or nil
	last_render = 0
	adaptive_fps:reset_step_changes(self.enabled)
	self.record_decision = self.enabled and record_decision or noop
	self.wave_started = self.enabled and wave_started or noop
	if self.enabled then
		original_update = hook_utils.SET_ORIGINAL(adaptive_fps.scene, "update", record_update)
		original_render = hook_utils.SET_ORIGINAL(render, "on_render_update", record_render)
		self.seed = love.math.random(1, 2147483646)
		math.randomseed(self.seed)
	end
	events = {}
	n_events = 0
	cursor = 1
	last_wave = 0
	self.waves = {}
	self.now_time = 0
end

--- 临时顶掉一批函数定义/字段，形如 {{对象, 键, 新值}, ...}。回溯与面板期间正常路径上
--- 就不必再判断状态：进入时换一次，退出时换回来，代价只在两次切换上。
function time_rewind:swap_defs(defs)
	local saved = {}

	for i = 1, #defs do
		local d = defs[i]

		saved[i] = hook_utils.SET_ORIGINAL(d[1], d[2], d[3])
	end

	self.swap_list = defs
	self.swapped = saved
end

function time_rewind:restore_defs()
	local defs = self.swap_list
	local saved = self.swapped

	for i = 1, #defs do
		hook_utils.SET_ORIGINAL(defs[i][1], defs[i][2], saved[i])
	end

	self.swap_list = nil
	self.swapped = nil
end

--- 处理回溯面板的热键；返回 true 表示这一下按键已经被吞掉
function time_rewind:keypressed(game, key, isrepeat)
	-- 重演派发进来的按键走正常逻辑；玩家在回溯期间的按键则全部吞掉
	-- （否则重演期间一个 t 就会把面板盖在进度画面上）
	if not self.enabled or replaying then
		return false
	end

	if self.state ~= STATE_IDLE then
		return true
	end

	local toggle_key = configer.keyset().time_rewind_toggle

	if self.panel_open then
		if key == KEYPRESS_ESCAPE or key == toggle_key then
			if not isrepeat then
				self:close(game.game_gui)
			end
		else
			game.game_gui.time_rewind_view:keypressed(key, isrepeat)
		end

		return true
	end

	if isrepeat then
		return false
	end

	if key == toggle_key then
		self:toggle(game.game_gui)

		return true
	end

	return false
end

function time_rewind:toggle(game_gui)
	if self.panel_open then
		self:close(game_gui)

		return
	end

	-- 只有空闲时才允许开面板。面板自己也要顶一批函数，而换回信息只有一份槽位（swap_defs），
	-- 重演途中再开一次会把 game.update 那批的还原信息冲掉：game.update 会永远顶着 rewind_update，
	-- 于是收尾后的下一帧状态已是 IDLE 却再跑一遍重演，二次 finish 撞上已消费的快照。
	if not self.enabled or self.state ~= STATE_IDLE then
		return
	end

	local game = game_gui.game
	local now_time = game.simulation.store.tick_ts

	if now_time <= 0 then
		return
	end

	local view = game_gui:get_time_rewind_view()

	self.panel_open = true
	-- 面板打开期间记录入口被顶成 noop，时间线不再增长，这里镜像一次当前时间给面板读
	self.now_time = now_time
	-- 进来时是不是暂停的（暂停菜单 / 胜利 / 失败界面）要记住，关闭时原样还回去
	self.paused_before_panel = game.store.paused
	game.store.paused = true

	-- 面板上的操作不属于时间线，直接顶掉两个记录入口
	self:swap_defs({{self, "record_decision", noop}})

	-- 暂停菜单与胜利/失败界面和面板同一层、还排在面板后面，会把面板盖住；
	-- 这里先收起来，关闭时放回去（它们的状态不能靠重建复原，重建等于直接跳过它们）
	local panels = {}

	for i = 1, #PANELS_UNDER_PANEL do
		local panel = game_gui[PANELS_UNDER_PANEL[i]]

		if panel and not panel.hidden then
			panel.hidden = true
			panels[#panels + 1] = panel
		end
	end

	self.hidden_panels = panels

	view:order_to_front()

	view:show()
end

function time_rewind:close(game_gui, keep_hidden)
	local view = game_gui.time_rewind_view

	view:hide()
	view.pressed = nil

	-- 放回被面板收起来的暂停菜单 / 结算界面。但要开始回溯时不能放：重建会把它们整个换掉，
	-- 旧对象的 hidden 若停在「可见」，Esc 的分支就会照它直接回大地图（面板其实早就不在了）
	local panels = self.hidden_panels

	if not keep_hidden then
		for i = 1, #panels do
			panels[i].hidden = false
		end
	end

	self.hidden_panels = nil

	self:restore_defs()

	self.panel_open = false
	-- 进来时是暂停的（暂停菜单/结算界面）就照样回到暂停，否则恢复游戏
	game_gui.game.store.paused = self.paused_before_panel
	self.paused_before_panel = nil
end

-- 保留音乐
local function rewind_sound_queue(sound_db, id, options)
	local sd = id and sound_db.sounds[id]

	if sd and sd.source_group == "MUSIC" then
		pending_music = {
			id = id,
			options = options
		}
	end
end

function time_rewind.resolve_time(target_time)
	local lo, hi = 0, clock_count
	while lo < hi do
		local mid = floor((lo + hi) / 2)
		local clock = clocks[floor(mid / clock_size) + 1]
		if clock.tick_ts[mid % clock_size] < target_time then
			lo = mid + 1
		else
			hi = mid
		end
	end
	if target_time > 0 and lo < clock_count then
		target_time = clocks[floor(lo / clock_size) + 1].tick_ts[lo % clock_size]
	end
	return target_time, lo
end

function time_rewind:start(game, target_time, before_action, pause_after)
	local store = game.simulation.store

	self.progress_view = game.game_gui.time_rewind_view
	target_time = km.clamp(0, store.tick_ts, target_time)

	self:close(game.game_gui, true)

	-- close 会把暂停菜单放回来；重建会把它整个换掉，所以要先让它按自己的流程收尾
	-- （PauseView:hide 会恢复音频、关掉遮罩并写回音量），否则声音会一直停着
	local pauseview = game.game_gui.pauseview

	if pauseview and (not pauseview.hidden or S.paused) then
		pauseview:hide()
	end

	step_cursor = 0
	render_cursor = 1
	self.render_end = last_render
	last_render = 0
	adaptive_fps.fps = 1 / TICK_LENGTH
	adaptive_fps.tick_length = TICK_LENGTH

	self.target_time, self.clock_cursor = self.resolve_time(target_time)
	self.before_action = before_action
	self.pause_after = pause_after
	self.progress = 0
	self.phase = PHASE_REBUILD
	self.state = STATE_REBUILD
	cursor = 1
	pending_music = nil

	perf.set_enabled(false)

	local defs = {
		{game, "update", rewind_update},
		{game, "draw_game", rewind_draw},
		-- 回溯期间玩家的真实输入不许进世界：只在这段状态里顶掉，收尾随 swap 一起还原
		{game, "mousepressed", block_input},
		{game, "mousereleased", block_input},
		{game, "keypressed", block_input},
		{game, "touchpressed", block_input},
		{game, "touchreleased", block_input},
		{game, "touchmoved", block_input},
		{S, "queue", rewind_sound_queue},
		-- 声音的「停」也一律拦下：重演不该动正在放的声音，否则那对 stop+queue 里的 stop 会先生效
		{S, "stop_group", noop},
		{S, "stop", noop},
		{S, "stop_all", noop},
		{PS, "on_render_update", rewind_particle_update},
		{render, "on_render_update", rewind_render_update},
		{game.game_gui, "change_speed_factor", noop},
		{perf, "set_enabled", noop}
	}

	self:swap_defs(defs)

	store.paused = false

	self.rebuild_co = coroutine.create(function()
		store.ephemeral = {}

		math.randomseed(self.seed)
		simulation:init(store, game.simulation_systems)

		-- 关卡加载协程会停在 0.8，这里补回“关卡已就绪”
		game.progress = 1

		game.game_gui:init(game.screen_w, game.screen_h, game)
	end)
end

--- 按原局逻辑步长推进一次，再按记录的画面更新时间推进动画。
function time_rewind:replay_step(game)
	local store = game.simulation.store
	local changes = adaptive_fps.step_changes
	if step_cursor < adaptive_fps.step_count and changes[step_cursor].tick_ts <= store.tick_ts then
		local change = changes[step_cursor]
		store.tick_length = change.tick_length
		adaptive_fps.fps = change.fps
		adaptive_fps.tick_length = 1 / change.fps
		store.speed_factor = change.speed_factor
		step_cursor = step_cursor + 1
	end
	local dt = store.tick_length

	replaying = true

	dispatch_events(game, store.tick_ts)

	replaying = false

	-- 重演是自己在推时间，不能被暂停卡住：录下的暂停操作已在 record 里剔掉，
	-- 这里再兜一道底（脚本或插件也可能置 paused），否则 tick_ts 不再前进，进度条永远走不完
	store.paused = false

	store.dt = dt
	store.ts = store.ts + dt
	simulation:update(dt)
	store.step = false
	local ts = store.tick_ts
	if ts > self.render_end then
		return
	end
	repeat
		if render_gaps[render_cursor] == last_render then
			if render_gaps[render_cursor + 1] > ts then
				return
			end
			render_cursor = render_cursor + 2
		end
		simulation:render_update(adaptive_fps.tick_length)
		game.game_gui:update(adaptive_fps.tick_length)
		store.step_render = false
		last_render = ts
	until render_gaps[render_cursor + 1] ~= ts
end

function time_rewind:finish(game)
	self.progress_view = nil
	-- 只在重建/重演里收尾。收尾会把状态置回空闲并消费掉成就快照，重入一次就会撞上已消费的快照，
	-- 所以这里必须挡住：顶替漏还原（见 toggle 的注释）时那一帧会再走到收尾，挡下也只是空操作。
	if self.state == STATE_IDLE then
		return
	end

	-- 丢弃回溯点之后的记录：派发游标指向下一个未派发的事件，之后的全丢；
	-- 波次刻度按时间截断
	for i = cursor, n_events do
		events[i] = nil
	end

	n_events = cursor - 1
	for i = #render_gaps, render_cursor, -1 do
		render_gaps[i] = nil
	end
	adaptive_fps.step_count = step_cursor
	local slot = self.clock_cursor % clock_size
	local block = floor(self.clock_cursor / clock_size) + 1
	local clock = clocks[block]
	local store = game.simulation.store
	adaptive_fps.counter = 0
	if self.clock_cursor < clock_count and clock.tick_ts[slot] == store.tick_ts then
		store.ts = clock.ts[slot]
		store.to = clock.to[slot]
		store.to_gui = clock.to_gui[slot]
		adaptive_fps.counter = clock.counter[slot]
		clock_count = self.clock_cursor + 1
	else
		clock_count = self.clock_cursor
	end
	for i = #clocks, ceil(clock_count / clock_size) + 1, -1 do
		clocks[i] = nil
	end

	-- 刻度由重演重建（见 REPLAY 入口），这里不再按目标时间截断
	last_wave = store.wave_group_number

	local pauseview = game.game_gui.pauseview

	if pauseview and (not pauseview.hidden or S.paused) then
		pauseview:hide()
	end

	store.paused = false

	self.state = STATE_IDLE
	self.progress = 0
	self:restore_defs()

	perf.set_enabled(configer.ui_settings().perf_enabled)

	-- 补放重演期间记下的音乐：它就是回溯到的那一刻本该在放的那首
	if pending_music then
		S:stop_group("MUSIC")
		S:queue(pending_music.id, pending_music.options)

		pending_music = nil
	end

	game.game_gui:change_speed_factor(1)
	if self.pause_after then
		game.game_gui.pauseview:show()
	end
end

return time_rewind
