local HTTP_WORKER = [[
local https = require("https")
local timer = require("love.timer")
local req_ch, resp_ch = ...

local function perform(req, start_time)
	local id, cancel, deadline = req.id, req.cancel, req.deadline
	local options = req.options or {}
	options.timeout_ms = math.max(1, math.ceil((deadline - start_time) * 1000))
	options.cancelled = function()
		return cancel:getCount() > 0 or timer.getTime() >= deadline
	end
	local last_progress = start_time
	local received, total
	if req.progress then
		options.progress = function(bytes, size)
			received, total = bytes, size
			local now = timer.getTime()
			if now - last_progress >= 0.05 then
				last_progress = now
				resp_ch:push({ type = "progress", id = id, received = bytes, total = size })
			end
		end
	end
	resp_ch:push({ type = "started", id = id, time = start_time })
	local ok, code, body, headers = pcall(https.request, req.url, options)
	if cancel:getCount() > 0 then
		return
	end
	if not ok then
		code, body = 0, tostring(code)
	end
	resp_ch:push({
		type = "complete",
		id = id,
		code = code or 0,
		body = body or "",
		headers = headers or {},
		received = received,
		total = total,
		elapsed = timer.getTime() - start_time
	})
end

while true do
	local req = req_ch:demand()
	if req == "quit" then
		break
	end
	local now = timer.getTime()
	if req.cancel:getCount() == 0 and now < req.deadline then
		perform(req, now)
	end
end
]]

local M = {}
local worker
local request_channel
local response_channel
local request_id = 0
local pending = {}

function M.log_failure(method, url, detail)
	local address = url:gsub("[?#].*$", ""):gsub("(://)[^/]*@", "%1")
	local message = detail:gsub("[%c]", " "):sub(1, 512)
	print(string.format("[%s] [HTTP] %s %s | %s", os.date("%Y-%m-%d %H:%M:%S"), method, address:gsub("[%c]", " "), message))
end

function M.range_size(headers, first, last, length, expected)
	local content_range = headers["content-range"] or headers["Content-Range"]
	if not content_range then
		for key, value in pairs(headers) do
			if key:lower() == "content-range" then
				content_range = value
				break
			end
		end
	end
	local start, finish, size = (content_range or ""):match("^%s*bytes%s+(%d+)%-(%d+)/(%d+)%s*$")
	local total = tonumber(size)
	if total and first < total and (not expected or total == expected) and tonumber(start) == first and tonumber(finish) == math.min(last, total - 1) and length == tonumber(finish) - first + 1 then
		return total, content_range
	end
	return nil, content_range
end

function M.start()
	if worker and worker:isRunning() then
		return
	end
	request_channel = love.thread.newChannel()
	response_channel = love.thread.newChannel()
	worker = love.thread.newThread(HTTP_WORKER)
	worker:start(request_channel, response_channel)
	pending = {}
end

function M.stop()
	if not worker then
		return
	end
	for _, state in pairs(pending) do
		state.cancel:push(true)
	end
	request_channel:clear()
	request_channel:push("quit")
	worker:wait()
	worker = nil
	request_channel = nil
	response_channel = nil
	pending = {}
end

local function read_messages(channel)
	while true do
		local message = channel:pop()
		if not message then
			break
		end
		local state = pending[message.id]
		if state then
			if message.type == "started" then
				state.started = message.time
			else
				if message.received and message.received ~= state.transferred then
					state.progress = message
					state.transferred = message.received
				end
				if message.type == "complete" then
					state.result = message
				end
			end
		end
	end
end

function M.request(url, options, timeout, on_progress, on_tick, cancel_fn)
	if cancel_fn and cancel_fn() then
		return nil, "cancelled"
	end
	M.start()
	request_id = request_id + 1
	local id = request_id
	local channel_response = response_channel
	local method = options and (options.method or (options.data and "POST")) or "GET"
	timeout = timeout or 20
	local state = {
		cancel = love.thread.newChannel(),
		transferred = 0
	}
	pending[id] = state
	local start_time = love.timer.getTime()
	request_channel:push({
		id = id,
		url = url,
		options = options,
		progress = not not on_progress,
		cancel = state.cancel,
		deadline = start_time + timeout
	})
	local last_tick = 0
	while true do
		read_messages(channel_response)
		local elapsed = love.timer.getTime() - start_time
		if channel_response ~= response_channel then
			return nil, "cancelled"
		end
		if cancel_fn and cancel_fn() then
			state.cancel:push(true)
			pending[id] = nil
			return nil, "cancelled"
		end
		if elapsed >= timeout then
			state.cancel:push(true)
			pending[id] = nil
			local phase = "waiting in HTTP queue"
			if state.started then
				phase = string.format("HTTPS call started after %.2fs in queue", state.started - start_time)
				if on_progress then
					phase = phase .. string.format(", %d bytes transferred", state.transferred)
				end
			end
			M.log_failure(method, url, string.format("request #%d timed out after %.2fs (limit %.2fs), %s", id, elapsed, timeout, phase))
			return nil, "timeout"
		end
		if on_tick and elapsed - last_tick >= 0.5 then
			last_tick = elapsed
			on_tick(elapsed)
		end
		local current_progress = state.progress
		if current_progress then
			state.progress = nil
			on_progress(current_progress.received, current_progress.total)
		end
		local result = state.result
		if result then
			pending[id] = nil
			if result.code == 0 then
				local detail = result.body ~= "" and result.body or "HTTPS backend returned no error details"
				local progress = on_progress and string.format(", %d bytes transferred", state.transferred) or ""
				M.log_failure(method, url, string.format("request #%d failed after %.2fs in queue and %.2fs in HTTPS%s | %s", id, state.started - start_time, result.elapsed, progress, detail))
			end
			return result
		end
		coroutine.yield()
	end
end

return M
