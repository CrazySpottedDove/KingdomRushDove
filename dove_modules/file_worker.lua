local FS = love.filesystem
local open = FS.openFile or FS.newFile
local zip = require("lib.zip")
local gitignore = require("dove_modules.gitignore")
local sync = {}
local FW = {
	sync = sync
}
local module_name = ...
local temporary = {}

if love.system.getOS() == "Windows" then
	local ffi = require("ffi")

	ffi.cdef[[
		int __stdcall MultiByteToWideChar(unsigned int, uint32_t, const char *, int, wchar_t *, int);
		int __stdcall MoveFileW(const wchar_t *, const wchar_t *);
	]]

	function FW.wide(text)
		local buffer = ffi.new("wchar_t[?]", #text + 1)
		ffi.C.MultiByteToWideChar(65001, 0, text, #text, buffer, #text)

		return buffer
	end

	function sync.move(src, dst)
		local root = FS.getSaveDirectory() .. "/"

		return ffi.C.MoveFileW(FW.wide(root .. src), FW.wide(root .. dst)) ~= 0
	end
else
	function sync.move(src, dst)
		local root = FS.getSaveDirectory() .. "/"

		return os.rename(root .. src, root .. dst)
	end
end

function sync.write(path, data, opts)
	local dir = path:match("^(.+)/[^/]+$")

	if dir and not FS.createDirectory(dir) then
		return false, dir
	end

	temporary[path] = opts and opts.temporary or nil

	return FS.write(path, data)
end

sync.append = FS.append

function sync.remove_dir(path)
	temporary[path] = nil
	local info = FS.getInfo(path)

	if not info then
		return true
	end

	if info.type == "directory" then
		for _, name in ipairs(FS.getDirectoryItems(path)) do
			if not sync.remove_dir(path .. "/" .. name) then
				return false
			end
		end
	end

	return FS.remove(path)
end

function sync.copy_dir(src, dst)
	if src == dst or dst:sub(1, #src + 1) == src .. "/" or not FS.getInfo(src, "directory") then
		return false, src
	end

	if not FS.createDirectory(dst) then
		return false
	end

	for _, name in ipairs(FS.getDirectoryItems(src)) do
		local from, to = src .. "/" .. name, dst .. "/" .. name

		if FS.getInfo(from, "directory") then
			if not sync.copy_dir(from, to) then
				return false
			end
		else
			local data = FS.read(from)

			if not data or not FS.write(to, data) then
				return false
			end
		end
	end

	return true
end

function sync.unzip(path, target, opts)
	if opts.clean and not sync.remove_dir(target) then
		return false, target
	end

	local file, err = open(path, "r")

	if not file then
		return false, err
	end

	local ok, result, reason = pcall(zip.unzip_reader, file:getSize(), function(offset, length)
		if file:seek(offset) then
			return file:read(length)
		end
	end, target, opts)

	file:close()

	if not ok then
		return false, result
	end

	return result, reason
end

function sync.compute_hashes(dir, opts)
	local hashes = {}
	local sizes = {}
	local total_bytes, count = 0, 0
	local rules = {}

	gitignore.append(rules, opts.exclude or "", "")

	local function walk(path, prefix)
		local rule_count = #rules

		if opts.gitignore then
			local ignore_path = path .. "/.gitignore"

			if FS.getInfo(ignore_path, "file") then
				gitignore.append(rules, FS.read(ignore_path), prefix)
			end
		end

		local items = FS.getDirectoryItems(path) or {}

		for _, name in ipairs(items) do
			local full_path = path .. "/" .. name
			local rel_path = (prefix ~= "" and prefix .. "/" .. name) or name
			local info = FS.getInfo(full_path)

			if info and not (prefix == "" and opts.exclude_root and name:lower():match(opts.exclude_root)) and not gitignore.ignored(rules, rel_path, info.type == "directory") then
				if info.type == "directory" then
					if not walk(full_path, rel_path) then
						return false
					end
				elseif info.type == "file" then
					local data = FS.read(full_path)

					if data then
						local hash_data = love.data.hash("sha256", data)

						hashes[rel_path] = love.data.encode("string", "hex", hash_data)
						sizes[rel_path] = #data
						total_bytes = total_bytes + #data

						count = count + 1

						if opts.on_progress and not opts.on_progress(count, total_bytes) then
							return false
						end
					end
				end
			end
		end

		for i = #rules, rule_count + 1, -1 do
			rules[i] = nil
		end
		return true
	end

	if not walk(dir, "") then
		return false, "cancelled"
	end

	return {
		hashes = hashes,
		sizes = sizes,
		count = count,
		total_bytes = total_bytes
	}
end

local worker, requests, stopping

function FW.serve(queue, stop)
	while true do
		local job = queue:demand()

		if job == "quit" then
			for path in pairs(temporary) do
				FS.remove(path)
			end

			return
		end

		if job.options then
			job.options.on_progress = function(done, total)
				if job.report and job.reply:getCount() == 0 then
					job.reply:push({
						done = done,
						total = total
					})
				end

				return job.cancel:getCount() == 0 and stop:getCount() == 0
			end
			table.insert(job.args, job.options)
		end

		local ok, result, err = pcall(function()
			return require(job.module).sync[job.method](unpack(job.args))
		end)

		if ok then
			job.reply:push({
				result = result,
				err = err
			})
		else
			job.reply:push({
				result = false,
				err = tostring(result)
			})
		end
	end
end

---在文件线程中执行模块的同步操作，协程逐帧接收进度和结果。
---@param module string
---@param method string
---@param args table
---@param opts table|nil
function FW.run(module, method, args, opts)
	if not worker then
		requests = love.thread.newChannel()
		stopping = love.thread.newChannel()
		worker = love.thread.newThread([[
			require("love.filesystem")
			require("love.data")
			require("love.system")
			require("dove_modules.file_worker").serve(...)
		]])
		worker:start(requests, stopping)
	end

	local reply = love.thread.newChannel()
	local job = {
		module = module,
		method = method,
		args = args,
		reply = reply
	}

	if opts then
		job.options = {}
		job.report = opts.on_progress ~= nil
		job.cancel = love.thread.newChannel()

		for key, value in pairs(opts) do
			if key ~= "cancelled" and key ~= "on_progress" then
				job.options[key] = value
			end
		end
	end

	requests:push(job)

	repeat
		coroutine.yield()

		if opts and opts.cancelled and opts.cancelled() and job.cancel:getCount() == 0 then
			job.cancel:push(true)
		end

		local message = reply:pop()

		if message then
			if not message.done then
				return message.result, message.err
			end

			opts.on_progress(message.done, message.total)
		else
			local err = worker:getError()

			if err then
				worker, requests, stopping = nil, nil, nil

				return false, err
			end
		end
	until false
end

function FW.write(path, data, opts)
	return FW.run(module_name, "write", {path, data}, opts)
end

function FW.append(path, data)
	return FW.run(module_name, "append", {path, data})
end

function FW.remove_dir(path)
	return FW.run(module_name, "remove_dir", {path})
end

function FW.copy_dir(src, dst)
	return FW.run(module_name, "copy_dir", {src, dst})
end

function FW.move(src, dst)
	return FW.run(module_name, "move", {src, dst})
end

function FW.unzip(path, target, opts)
	return FW.run(module_name, "unzip", {path, target}, opts or {})
end

function FW.compute_hashes(dir, opts)
	return FW.run(module_name, "compute_hashes", {dir}, opts or {})
end

function FW.stop()
	if worker then
		stopping:push(true)
		requests:push("quit")
		worker:wait()
		worker, requests, stopping = nil, nil, nil
	end
end

return FW
