local FS = love.filesystem
local persistence = require("lib.klua.persistence")
local plugin_paths = {}

plugin_paths.LOCAL_PLUGINS_DIR = "plugins"
plugin_paths.MAIN_CONFIG_PATH = plugin_paths.LOCAL_PLUGINS_DIR .. "/plugin_main_config.lua"
plugin_paths.DEFAULT_MAIN_CONFIG_MODULE = "plugin.plugin_main_config"

local function ensure_directory(path)
	if FS.getInfo(path, "directory") then
		return true
	end
	return FS.createDirectory(path)
end

local function load_lua_table(path)
	local ok, result, err = pcall(function()
		local chunk, reason = FS.load(path)
		if not chunk then
			return nil, reason
		end
		return chunk()
	end)
	if ok and type(result) == "table" then
		return result
	end
	return nil, err or result
end

local function write_lua_table(path, tbl)
	local content = persistence.serialize_to_string(tbl)
	return FS.write(path, content)
end

local mounted = {}
local archives = {}
local state_path = "plugins/plugin_states.lua"
local states
local damaged, dirty = false, false

local function load_states()
	if states then
		return states
	end
	states = load_lua_table(state_path)
	if not states then
		states = {}
		damaged = FS.getInfo(state_path, "file") ~= nil
	else
		for entry, state in pairs(states) do
			local valid = type(entry) == "string" and type(state) == "table" and (type(state.enabled) == "boolean" or state.enabled == nil and state.config) and (state.config == nil or type(state.config) == "table") and (state.last_used_at == nil or type(state.last_used_at) == "number")
			if not valid then
				states[entry] = nil
				damaged = true
			end
		end
	end
	dirty = damaged
	return states
end

---一次写回本轮发现的变更，损坏的原文件仅在恢复时留存。
local function save_states()
	local root = FS.getSaveDirectory() .. "/"
	local temp = state_path .. ".tmp"
	if damaged then
		local data = FS.read(state_path)
		if not data or not FS.write(state_path .. ".invalid", data) then
			return false
		end
	end
	if not write_lua_table(temp, states) or not FS.replaceFile(root .. temp, root .. state_path) then
		FS.remove(temp)
		return false
	end
	damaged, dirty = false, false
	return true
end

local function bind_config(entry, state)
	local name = entry .. "." .. entry .. "_config"
	local loader
	if state and state.config then
		loader = function()
			return table.deepclone(state.config)
		end
	end
	package.loaded[name] = nil
	package.loaded["plugins." .. name] = nil
	package.preload[name] = loader
	package.preload["plugins." .. name] = loader
end

function plugin_paths.set_state(entry, state)
	local all = load_states()
	local previous = all[entry]
	all[entry] = state
	if not save_states() then
		all[entry] = previous
		return false
	end
	bind_config(entry, state)
	return true
end

function plugin_paths.archive(entry)
	return archives[entry]
end

function plugin_paths.mount(entry, path)
	archives[entry] = path
	local absolute = FS.getSaveDirectory() .. "/" .. path
	if not FS.mountZip(absolute, plugin_paths.plugin_dir(entry)) then
		return false
	end
	mounted[entry] = absolute
	bind_config(entry, load_states()[entry])
	return true
end

function plugin_paths.unmount(entry)
	if mounted[entry] and not FS.unmount(mounted[entry]) then
		return false
	end
	mounted[entry] = nil
	archives[entry] = nil
	bind_config(entry)
	return true
end

function plugin_paths.valid_entry(entry)
	return entry ~= "" and entry:lower() ~= "config" and not entry:find('[<>:"/\\|?*%c]') and not entry:find("^[. ]") and not entry:find("[. ]$")
end

--- 插件目录：plugins/<entry>
function plugin_paths.plugin_dir(entry)
	return plugin_paths.LOCAL_PLUGINS_DIR .. "/" .. entry
end

--- 插件元数据文件：plugins/<entry>/config.lua
function plugin_paths.metadata_path(entry)
	return plugin_paths.plugin_dir(entry) .. "/config.lua"
end

--- 插件入口文件：plugins/<entry>/<entry>.lua
function plugin_paths.entry_path(entry)
	return plugin_paths.plugin_dir(entry) .. "/" .. entry .. ".lua"
end

--- 插件配置文件（玩家可调参数）：plugins/<entry>/<entry>_config.lua
function plugin_paths.plugin_config_path(entry)
	return plugin_paths.plugin_dir(entry) .. "/" .. entry .. "_config.lua"
end

--- 插件是否存在玩家可调配置文件
---@param entry string
---@return boolean
function plugin_paths.has_plugin_config(entry)
	return FS.getInfo(plugin_paths.plugin_config_path(entry), "file") ~= nil
end

function plugin_paths.parse_install_config(path, source)
	if not source then
		return nil, string.format(_("PLUGIN_MGR_ERR_CONFIG_READ"), path)
	end
	if source:match("^%s*$") then
		return nil, string.format(_("PLUGIN_MGR_ERR_CONFIG_EMPTY"), path)
	end

	local env = {
		_ = _,
		assert = assert,
		error = error,
		ipairs = ipairs,
		next = next,
		pairs = pairs,
		select = select,
		tonumber = tonumber,
		tostring = tostring,
		type = type,
		unpack = unpack,
		math = table.clone(math),
		string = table.clone(string),
		table = table.clone(table)
	}
	env.table.unpack = unpack
	env.math.randomseed = nil
	local chunk, reason = load(source, "@" .. path, "t", env)
	if chunk then
		local ok, cfg = pcall(chunk)
		if ok then
			if type(cfg) ~= "table" then
				return nil, string.format(_("PLUGIN_MGR_ERR_CONFIG_RETURN"), path, type(cfg))
			end
			return cfg
		end
		reason = tostring(cfg)
	end

	if not reason:find(path, 1, true) then
		reason = path .. ": " .. reason
	end
	return nil, string.format(_(chunk and "PLUGIN_MGR_ERR_CONFIG_RUNTIME" or "PLUGIN_MGR_ERR_CONFIG_SYNTAX"), reason)
end

local preserved_keys = {
	__default_config = true,
	key_label_map = true,
	key_order_list = true,
	__config_ui = true,
	branch = true
}

function plugin_paths.extract_default_config(cfg)
	local default = {}
	for k, v in pairs(cfg) do
		if not preserved_keys[k] then
			default[k] = table.deepclone(v)
		end
	end
	return default
end

local function merge_missing_or_mismatch_fields(cfg, defaults)
	for k, v in pairs(defaults) do
		if type(cfg[k]) ~= type(v) then
			cfg[k] = table.deepclone(v)
		elseif type(v) == "table" then
			merge_missing_or_mismatch_fields(cfg[k], v)
		end
	end
end

---沿用玩家改过的值，未修改的字段跟随新版默认值。
function plugin_paths.merge_config(previous, defaults)
	local baseline = previous and previous.__default_config
	local result
	if previous and type(baseline) ~= "table" then
		result = table.deepclone(previous)
		merge_missing_or_mismatch_fields(result, defaults)
		result.__config_ui = table.deepclone(defaults.__config_ui)
	else
		result = table.deepclone(defaults)
		for k, v in pairs(previous or {}) do
			if not preserved_keys[k] then
				local old = baseline[k]
				local compatible = type(v) == type(old) and type(v) == type(defaults[k])
				if old == nil or compatible and v ~= old and (type(v) ~= "table" or not table.deepequal(v, old)) then
					result[k] = table.deepclone(v)
				end
			end
		end
	end
	result.__default_config = plugin_paths.extract_default_config(defaults)
	return result
end

--- 读取单个插件，返回插件记录。
---@param entry string 插件 entry
---@return table|nil { config = table, has_plugin_config = boolean }
function plugin_paths.load_plugin(entry)
	local config = plugin_paths.load_lua_table(plugin_paths.metadata_path(entry))
	if not config or config.entry ~= entry or not FS.getInfo(plugin_paths.entry_path(entry), "file") then
		return nil
	end
	for _, field in ipairs({"name", "version", "by", "desc"}) do
		if type(config[field]) ~= "string" then
			config[field] = field == "name" and entry or ""
		end
	end
	config.priority = tonumber(config.priority) or 0
	config.enabled = config.enabled == true

	return {
		config = config,
		has_plugin_config = plugin_paths.has_plugin_config(entry)
	}
end

function plugin_paths.load_plugin_config(entry)
	return plugin_paths.load_lua_table(plugin_paths.plugin_config_path(entry))
end

function plugin_paths.config_hash(source)
	return love.data.encode("string", "hex", love.data.hash("string", "sha256", source))
end

---第一次挂载时只比对配置文件，手动替换同版本包也能更新默认值。
local function sync_archive(entry)
	local state = states[entry]
	local path = plugin_paths.plugin_config_path(entry)
	local source = FS.read(path)
	local hash = source and plugin_paths.config_hash(source)
	if state and state.enabled ~= nil and hash == state.config_hash and (source == nil) == (state.config == nil) then
		return true
	end

	local metadata = plugin_paths.metadata_path(entry)
	local cfg = plugin_paths.parse_install_config(metadata, FS.read(metadata))
	if not cfg or cfg.entry ~= entry or not FS.getInfo(plugin_paths.entry_path(entry), "file") then
		return false
	end
	local defaults = source and plugin_paths.parse_install_config(path, source)
	if not defaults and (source or plugin_paths.has_plugin_config(entry)) then
		return false
	end
	if not state or state.enabled == nil then
		state = {
			enabled = not damaged and not state and cfg.enabled == true,
			priority = tonumber(cfg.priority) or 0,
			config = state and state.config
		}
		states[entry] = state
	end
	state.config = defaults and plugin_paths.merge_config(state.config, defaults)
	state.config_hash = hash
	bind_config(entry, state)
	dirty = true
	return true
end

--- 扫描插件目录，损坏的插件也可在管理器中卸载。
---@return table string
function plugin_paths.list_plugin_entries(enabled_only)
	local entries, loose, zips = {}, {}, {}
	local items = FS.getDirectoryItems(plugin_paths.LOCAL_PLUGINS_DIR)
	for _, name in ipairs(items) do
		local original = name:match("^(.+%.[zZ][iI][pP])%.krd%-rollback$")
		if original then
			local backup = plugin_paths.plugin_dir(name)
			local target = plugin_paths.plugin_dir(original)
			local root = FS.getSaveDirectory() .. "/"
			if FS.getInfo(target, "file") then
				FS.remove(backup)
			elseif FS.replaceFile(root .. backup, root .. target) then
				name = original
			end
		end
		local entry = name:match("^(.+)%.[zZ][iI][pP]$")
		if entry and plugin_paths.valid_entry(entry) then
			zips[entry] = plugin_paths.plugin_dir(name)
		elseif name == "plugin_states.lua" then
			load_states()
		elseif not archives[name] and not name:match("%.lua$") then
			if FS.getInfo(plugin_paths.metadata_path(name), "file") or FS.getInfo(plugin_paths.entry_path(name), "file") then
				loose[name] = true
				entries[#entries + 1] = name
			end
		end
	end
	if states or next(zips) then
		for entry, path in pairs(archives) do
			if path ~= zips[entry] then
				plugin_paths.unmount(entry)
			end
		end
		for entry, state in pairs(load_states()) do
			if not zips[entry] and state.enabled ~= nil then
				states[entry] = state.config and {
					config = state.config
				}
				dirty = true
			end
		end
		for entry, path in pairs(zips) do
			local state = states[entry]
			if not loose[entry] and (not enabled_only or not state or state.enabled ~= false) then
				local first = not mounted[entry]
				local loaded = mounted[entry] or plugin_paths.mount(entry, path)
				if loaded and (first or not state) and not sync_archive(entry) then
					plugin_paths.unmount(entry)
					archives[entry] = path
				end
				if not enabled_only or mounted[entry] and states[entry].enabled then
					entries[#entries + 1] = entry
				end
			end
		end
		if dirty and not save_states() then
			print("Cannot save " .. state_path)
		end
	end
	if next(zips) and #entries > 1 then
		table.sort(entries)
	end
	return entries
end

function plugin_paths.ensure_storage_ready()
	ensure_directory(plugin_paths.LOCAL_PLUGINS_DIR)

	if not FS.getInfo(plugin_paths.MAIN_CONFIG_PATH, "file") then
		local ok, template = pcall(require, plugin_paths.DEFAULT_MAIN_CONFIG_MODULE)
		if ok and type(template) == "table" then
			write_lua_table(plugin_paths.MAIN_CONFIG_PATH, template)
		end
	end
end

function plugin_paths.load_lua_table(path)
	local entry = path:match("^plugins/([^/]+)/")
	local state = archives[entry] and load_states()[entry]
	if state and state.config and path == plugin_paths.plugin_config_path(entry) then
		return table.deepclone(state.config)
	end

	local data, err = load_lua_table(path)
	if data and state and path == plugin_paths.metadata_path(entry) then
		data.enabled = state.enabled
		data.priority = state.priority
		data.last_used_at = state.last_used_at
	end
	return data, err
end

function plugin_paths.write_lua_table(path, tbl)
	local entry = path:match("^plugins/([^/]+)/")
	if not archives[entry] then
		return write_lua_table(path, tbl)
	end

	local state = load_states()[entry]
	local cfg = tbl
	local config = state and state.config
	if path == plugin_paths.plugin_config_path(entry) then
		cfg = plugin_paths.load_lua_table(plugin_paths.metadata_path(entry))
		config = tbl
	elseif path ~= plugin_paths.metadata_path(entry) then
		return false
	end
	return plugin_paths.set_state(entry, {
		enabled = cfg.enabled,
		priority = cfg.priority,
		last_used_at = cfg.last_used_at,
		config_hash = state and state.config_hash,
		config = config
	})
end

function plugin_paths.load_main_config()
	local cfg = load_lua_table(plugin_paths.MAIN_CONFIG_PATH)
	if cfg then
		return cfg
	end
	local ok, template = pcall(require, plugin_paths.DEFAULT_MAIN_CONFIG_MODULE)
	if ok and type(template) == "table" then
		return template
	end
	return {
		enabled = false
	}
end

return plugin_paths
