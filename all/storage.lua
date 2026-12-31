-- chunkname: @./all/storage.lua
local log = require("lib.klua.log"):new("storage")
local km = require("lib.klua.macros")
local persistence = require("lib.klua.persistence")
local signal = require("lib.hump.signal")

require("lib.klua.string")

local GENS = require("generations.registry")

local sio = require("all.storage_io_generic")
local storage = {}

storage.active_slot_idx = nil
storage.slot = nil
storage.SETTINGS_FILE = "settings.lua"
storage.SLOT_DIR_FMT = "slot_%d"
storage.SLOT_META_FILE = "meta.lua"
storage.SLOT_SCHEMA_VERSION = 3

local SETTINGS_PARAMS = {
	"fps",
	"renderer",
	"fullscreen",
	"height",
	"volume_fx",
	"volume_music",
	"vsync",
	"width",
	"msaa",
	"locale",
	"large_pointer",
	"highdpi",
	"pause_on_switch",
	"update_enabled",
	"update_last_site",
	"launch_options",
	"last_slot_idx",
	-- 用于指示是否为即时重启。如为即时重启，会跳过多数不必要的 scene。
	"tmp_restart"
}
local SLOT_MANDATORY_KEYS = {"levels", "upgrades", "heroes"}
local OBSOLETE_SLOT_KEYS = {"unmigrated_levels", "gems", "bag", "status", "achievements", "achivements", "achievement_counters", "achievements_counters", "upgrade_line_key"}
local DEFAULT_UPGRADE_LEVELS = {
	archers = 0,
	barracks = 0,
	mages = 0,
	engineers = 0,
	rain = 0,
	reinforcements = 0
}

function storage:deserialize_lua(data)
	if not data then
		log.error("Error deserializing. data is nil")

		return nil
	end

	local chunk, err = loadstring(data)

	if not chunk then
		log.error("Error loading chunk. %s", err)

		return nil
	end

	local env = {}

	setfenv(chunk, env)

	local ok, result = pcall(chunk)

	if not ok then
		log.error("Error parsing chunk. %s", tostring(result))

		return nil
	end

	return result
end

function storage:serialize_lua(data_table)
	return persistence.serialize_to_string(data_table)
end

function storage:load_lua(filename, force_load)
	local ok, data_table = sio:load_file(filename, force_load)

	if not ok or not data_table then
		return nil
	end

	return data_table
end

-- load_config/load_criket moved to dove_modules.configer

-- load_keyset/load_ui_settings/save_* moved to dove_modules.configer

function storage:write_lua(filename, data_table)
	local ok = sio:write_file(filename, data_table)

	if not ok then
		log.error("Error writing %s", filename)
	end

	return ok
end

function storage:remove(filename)
	local ok = sio:remove_file(filename)

	if not ok then
		log.error("Error removing %s", filename)
	end

	return ok
end

--- slot 目录。
---@param idx number
---@return string
function storage:get_slot_dir(idx)
	return string.format(self.SLOT_DIR_FMT, idx)
end

--- generation 数据文件路径。
---@param idx number
---@param gen_name string
---@return string
function storage:get_generation_path(idx, gen_name)
	return self:get_slot_dir(idx) .. "/" .. gen_name .. ".lua"
end

--- 补齐各世代的进度和升级默认值，并标记当前存档版本。
---@param slot table
---@return table
function storage:normalize_slot(slot)
	GENS:init()

	if not GENS:get(slot.last_generation) then
		slot.last_generation = "kr1"
	end

	for _, gen in ipairs(GENS:all()) do
		if gen.kind == "standard" then
			local levels = slot.levels[gen.name] or {}

			if not levels[1] then
				levels[1] = {}
			end

			slot.levels[gen.name] = levels
		end

		local upgrades = slot.upgrades[gen.name]

		if not upgrades then
			upgrades = {
				list_id = gen.upgrades.default_line,
				levels = {}
			}
			slot.upgrades[gen.name] = upgrades
		end

		if not upgrades.list_id then
			upgrades.list_id = gen.upgrades.default_line
		end

		upgrades.list_id = tostring(upgrades.list_id)
		if not upgrades.levels then
			upgrades.levels = {}
		end

		for class, value in pairs(DEFAULT_UPGRADE_LEVELS) do
			if upgrades.levels[class] == nil then
				upgrades.levels[class] = value
			end
		end
	end

	for _, key in ipairs(OBSOLETE_SLOT_KEYS) do
		slot[key] = nil
	end

	slot.schema_version = self.SLOT_SCHEMA_VERSION

	return slot
end

--- 读取存档目录，合并公共数据和各世代进度。
---@param idx number
---@param force boolean|nil
---@return table|nil
function storage:load_slot_folder(idx, force)
	local dir = self:get_slot_dir(idx)
	local meta = self:load_lua(dir .. "/" .. self.SLOT_META_FILE, force)

	if not meta or type(meta) ~= "table" then
		return nil
	end

	local slot = {}

	for k, v in pairs(meta) do
		if k ~= "levels" and k ~= "upgrades" then
			slot[k] = v
		end
	end

	slot.levels = {}
	slot.upgrades = {}

	-- 兼容未来可能把 levels/upgrades 留在 meta 中的中间格式。
	if type(meta.levels) == "table" then
		for k, v in pairs(meta.levels) do
			slot.levels[k] = v
		end
	end

	if type(meta.upgrades) == "table" then
		for k, v in pairs(meta.upgrades) do
			slot.upgrades[k] = v
		end
	end

	local ok, items = pcall(love.filesystem.getDirectoryItems, dir)

	if ok and items then
		for _, filename in ipairs(items) do
			local gen_name = filename:match("^([%w_%-]+)%.lua$")

			if gen_name and gen_name ~= "meta" then
				local data = self:load_lua(dir .. "/" .. filename, force)

				if type(data) == "table" then
					slot.levels[gen_name] = data.levels or {}
					slot.upgrades[gen_name] = data.upgrades or {}
				end
			end
		end
	end

	return slot
end

--- 将内存中的 slot 写入目录结构。
---@param slot table
---@param idx number
---@return boolean
function storage:write_slot_folder(slot, idx)
	local dir = self:get_slot_dir(idx)

	love.filesystem.createDirectory(dir)

	local meta = {}

	for k, v in pairs(slot) do
		if k ~= "levels" and k ~= "upgrades" then
			meta[k] = v
		end
	end

	meta.schema_version = self.SLOT_SCHEMA_VERSION

	if not self:write_lua(dir .. "/" .. self.SLOT_META_FILE, meta) then
		return false
	end

	local gen_names = {}

	for gen_name in pairs(slot.levels or {}) do
		gen_names[gen_name] = true
	end

	for gen_name in pairs(slot.upgrades or {}) do
		gen_names[gen_name] = true
	end

	for _, gen in ipairs(GENS:all()) do
		gen_names[gen.name] = true
	end

	for gen_name in pairs(gen_names) do
		local gen_data = {
			levels = slot.levels and slot.levels[gen_name] or {},
			upgrades = slot.upgrades and slot.upgrades[gen_name] or {}
		}

		if not self:write_lua(self:get_generation_path(idx, gen_name), gen_data) then
			return false
		end
	end

	slot.schema_version = self.SLOT_SCHEMA_VERSION

	return true
end

function storage:load_settings()
	local input = self:load_lua(self.SETTINGS_FILE)
	local template = require("settings_template")

	if not input or not type(input) == "table" then
		return table.deepclone(template)
	else
		for k, v in pairs(template) do
			if type(v) ~= "table" then
				if input[k] == nil then
					input[k] = v
				end
			else
				if input[k] == nil then
					input[k] = table.deepclone(v)
				else
					for tk, tv in pairs(v) do
						if input[k][tk] == nil then
							input[k][tk] = tv
						end
					end
				end
			end
		end

		return input
	end
end

function storage:save_settings(data_table)
	local out = {}

	for _, p in pairs(SETTINGS_PARAMS) do
		out[p] = data_table[p]
	end

	local success = self:write_lua(self.SETTINGS_FILE, out)

	if not success then
		log.error("error saving settings")
	end

	return success
end

function storage:load_slot(idx, force)
	idx = idx or self.active_slot_idx

	if not idx then
		log.error("slot idx is nil")

		return nil
	end

	local input = self:load_slot_folder(idx, force)

	if not input then
		return nil
	end

	self:normalize_slot(input)

	for _, v in pairs(SLOT_MANDATORY_KEYS) do
		if not input[v] then
			log.error("loaded slot %s has invalid data for %s. removing.", idx, v)
			self:delete_slot(idx)

			return nil
		end
	end

	return input
end

function storage:save_slot(data_table, idx, should_sync)
	idx = idx or self.active_slot_idx

	if not idx then
		log.error("tried save slot, but slot idx is nil")

		return nil
	end

	local success = self:write_slot_folder(data_table, idx)

	if success then
		signal.emit("slot-saved", idx, should_sync)
	else
		log.error("error saving slot %s", idx)
	end

	return success
end

function storage:delete_slot(idx)
	if not idx then
		log.error("slot idx is nil")

		return nil
	end

	local dir = self:get_slot_dir(idx)
	local success = false
	local ok, items = pcall(love.filesystem.getDirectoryItems, dir)

	if ok and items then
		for _, filename in ipairs(items) do
			sio:remove_file(dir .. "/" .. filename)
			success = true
		end
	end

	if love.filesystem.remove(dir) then
		success = true
	end

	if success then
		signal.emit("slot-deleted", idx)
	else
		log.error("error deleting slot %s", idx)
	end

	return success
end

--- 将磁盘镜像结构的模板合并成运行时使用的 slot 结构。
---@param template table
---@return table
function storage:merge_slot_template(template)
	local slot = {}

	for k, v in pairs(template.meta or {}) do
		slot[k] = table.deepclone(v)
	end

	slot.levels = {}
	slot.upgrades = {}

	for gen_name, data in pairs(template.generations or {}) do
		slot.levels[gen_name] = table.deepclone(data.levels or {})
		slot.upgrades[gen_name] = table.deepclone(data.upgrades or {})
	end

	return slot
end

function storage:new_slot()
	local template = require("data.slot_template")
	local slot = self:merge_slot_template(template)

	return self:normalize_slot(slot)
end

function storage:create_slot(idx)
	local template = self:new_slot()

	storage:save_slot(template, idx, true)

	return storage:load_slot(idx)
end

function storage:set_active_slot(idx)
	if not idx then
		log.error("slot idx is nil")

		return
	end

	if not self:load_slot(idx) then
		self:create_slot(idx)
	end

	self.active_slot_idx = idx

	signal.emit("slot-changed", idx)
end

function storage:get_slot_name(idx)
	return self:get_slot_dir(idx)
end

function storage:get_slot_progress(slot)
	if not slot then
		log.paranoid("slot is nil")

		return -1
	end

	local total = require("utils").count_stars(slot)
	local victory = slot.last_victory

	if victory and GENS:is_level_valid(victory.gen_id, victory.level_idx) then
		local mode = victory.level_mode
		local gen_levels = slot.levels[victory.gen_id]
		local level = gen_levels and gen_levels[victory.level_idx]
		local modes = GENS:get(victory.gen_id).levels.challenge_modes

		if mode == GAME_MODE_CAMPAIGN then
			total = total + math.max(0, (victory.stars or 0) - (level and level.stars or 0))
		elseif modes[mode] and modes[mode][victory.level_idx] and not (level and level[mode]) then
			total = total + (victory.stars or 0)
		end
	end

	total = km.clamp(0, GENS:total_max_stars(), total)

	log.paranoid("slot progress %s\nlevels:%s\nlast_victory:%s", total, getfulldump(slot.levels), getfulldump(slot.last_victory or {}))

	return total
end

function storage:get_best_slot(slot_a, slot_b)
	if not slot_a and not slot_b then
		return nil
	end

	if not slot_a then
		return slot_b
	end

	if not slot_b then
		return slot_a
	end

	local prog_a = self:get_slot_progress(slot_a)
	local prog_b = self:get_slot_progress(slot_b)
	local crowns_a = slot_a.crowns or 0
	local crowns_b = slot_b.crowns or 0

	if prog_a < prog_b then
		return slot_b
	elseif prog_b < prog_a then
		return slot_a
	end

	if crowns_a < crowns_b then
		return slot_b
	elseif crowns_b < crowns_a then
		return slot_a
	end

	return slot_a
end

return storage
