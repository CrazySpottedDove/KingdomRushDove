local HTTP_WORKER = [[
local https = require("https")
local timer = require("love.timer")
local req_ch, resp_ch = ...

while true do
	local req = req_ch:demand()
	if not req or req == "quit" then
		break
	end
	local options = {}
	for key, value in pairs(req.options or {}) do
		options[key] = value
	end
	options.progress = function(received, total)
		resp_ch:push({
			type = "progress",
			id = req.id,
			received = received,
			total = total
		})
	end
	local start_time = timer.getTime()
	resp_ch:push({ type = "started", id = req.id, time = start_time })
	local ok, code, body, headers = pcall(https.request, req.url, options)
	if not ok then
		code, body = 0, tostring(code)
	end
	resp_ch:push({
		type = "complete",
		id = req.id,
		code = code or 0,
		body = body or "",
		headers = headers or {},
		elapsed = timer.getTime() - start_time
	})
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
	request_channel:push("quit")
	worker:wait()
	worker = nil
	request_channel = nil
	response_channel = nil
	pending = {}
end

local function read_messages(channel)
	while channel:getCount() > 0 do
		local message = channel:pop()
		local state = pending[message.id]
		if state then
			if message.type == "started" then
				state.started = message.time
			elseif message.type == "progress" then
				state.progress = message
				state.transferred = message.received
			else
				state.result = message
			end
		end
	end
end

function M.request(url, options, timeout, on_progress, on_tick, cancel_fn)
	M.start()
	request_id = request_id + 1
	local id = request_id
	local channel_response = response_channel
	local method = options and (options.method or (options.data and "POST")) or "GET"
	local state = { transferred = 0 }
	pending[id] = state
	local start_time = love.timer.getTime()
	request_channel:push({
		id = id,
		url = url,
		options = options
	})
	timeout = timeout or 20
	local last_tick = 0
	while true do
		read_messages(channel_response)
		local elapsed = love.timer.getTime() - start_time
		if cancel_fn and cancel_fn() then
			pending[id] = nil
			return nil, "cancelled"
		end
		if elapsed > timeout then
			pending[id] = nil
			local phase = "waiting in HTTP queue"
			if state.started then
				phase = string.format("HTTPS call started after %.2fs in queue, %d bytes transferred", state.started - start_time, state.transferred)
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
			if on_progress then
				on_progress(current_progress.received, current_progress.total)
			end
		end
		local result = state.result
		if result then
			pending[id] = nil
			if result.code == 0 then
				local detail = result.body ~= "" and result.body or "HTTPS backend returned no error details"
				M.log_failure(method, url, string.format("request #%d failed after %.2fs in queue and %.2fs in HTTPS, %d bytes transferred | %s",
					id, state.started - start_time, result.elapsed, state.transferred, detail))
			end
			return result
		end
		coroutine.yield()
	end
end

return M
