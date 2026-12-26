-- chunkname: @./all/level_utils.lua
local log = require("lib.klua.log"):new("level_utils")

require("lib.klua.table")
require("all.constants")

local km = require("lib.klua.macros")
local signal = require("lib.hump.signal")
local V = require("lib.klua.vector")
local E = require("entity_db")
local GS = require("kr1.game_settings")
local I = require("lib.klove.image_db")
local G = require("love.graphics")
local configer = require("dove_modules.configer")
local P = require("path_db")
local bit = require("bit")
local U = require("utils")
local WAVE_DB = require("wave_db")
local HEROES = require("heroes.registry")
local LU = {}

function LU.show_notification(id, force)
	signal.emit("wave-notification", "view", id, force)
end

function LU.show_notification_icon(id, force)
	signal.emit("wave-notification", "icon", id, force)
end

--- 默认世界尺寸：覆盖旧版相机实际可到达的 16:9 世界范围。
--- 这样未声明 map_size 的旧关卡与旧版相机 clamp 完全一致。
local DEFAULT_WORLD_WIDTH = REF_H * 16 / 9

LU.DEFAULT_MAP_SIZE = {
	width = DEFAULT_WORLD_WIDTH,
	height = REF_H
}

--- 默认世界原点：让默认世界以 1024x768 为中心。
LU.DEFAULT_MAP_ORIGIN = {
	x = (REF_W - DEFAULT_WORLD_WIDTH) * 0.5,
	y = 0
}

--- 默认世界的零原点。
LU.ZERO_MAP_ORIGIN = {
	x = 0,
	y = 0
}

--- 默认空间索引 margin。
--- 默认世界是旧版相机实际范围；这组 margin 让默认参数下的空间索引
--- 正好落在旧版 -400..1500 / -250..1000。
LU.DEFAULT_SPATIAL_MARGIN = {
	left = 229.33333333333337,
	right = 305.33333333333348,
	bottom = 250,
	top = 232
}

--- 读取关卡声明的世界尺寸；未声明时返回默认世界。
--- 关卡数据被视为可信输入，不做运行时校验。
---@param store table
---@return table {width, height}
function LU.get_map_size(store)
	local data = store.level.data

	return data.map_size or LU.DEFAULT_MAP_SIZE
end

--- 读取关卡声明的世界原点。
---@param store table
---@return table {x, y}
function LU.get_map_origin(store)
	local data = store.level.data

	if data.map_origin then
		return data.map_origin
	end

	-- 显式声明了 map_size 时，原点默认是 (0, 0)
	if data.map_size then
		return LU.ZERO_MAP_ORIGIN
	end

	return LU.DEFAULT_MAP_ORIGIN
end

--- 派生世界边界。world_bounds 用于相机/空间索引；
--- store.visible_coords 由 game 在相机变化时同步为当前可见世界矩形，不另设别名。
---@param store table
---@return table {left, right, bottom, top}
function LU.get_world_bounds(store)
	local size = LU.get_map_size(store)
	local origin = LU.get_map_origin(store)

	return {
		left = origin.x,
		bottom = origin.y,
		right = origin.x + size.width,
		top = origin.y + size.height
	}
end

--- 空间索引边界：世界边界向外扩默认 margin，容纳出生/离场等屏幕外实体。
--- 默认参数下结果与原版 IN_GAME_* 完全一致。
---@param store table
---@return table
function LU.get_spatial_bounds(store)
	local bounds = LU.get_world_bounds(store)
	local margin = LU.DEFAULT_SPATIAL_MARGIN

	return {
		left = bounds.left - margin.left,
		bottom = bounds.bottom - margin.bottom,
		right = bounds.right + margin.right,
		top = bounds.top + margin.top
	}
end

--- 读取关卡声明的初始镜头位置（世界坐标）。
---@param store table
---@return table|nil {x, y}
function LU.get_camera_start(store)
	return store.level.data.camera_start
end

--- 地图编辑器中某个代际的关卡资源根。
--- 目录结构与仓库内的 generation 包一致：game_editor/generations/<gen>/data/...
---@param gen_id string
---@return string
function LU.editor_generation_root(gen_id)
	return string.format("%s/generations/%s", "game_editor", tostring(gen_id or "unknown"))
end

--- 关卡资源搜索前缀：编辑器代际覆盖 > generation 资源根 > custom map > 本体资源根。
---@param store table?
---@return table
function LU.level_prefixes(store)
	local prefixes = {}
	local editor_root = EDITOR_PATH

	-- 编辑器按代际保存的关卡优先覆盖本体关卡。
	-- recover 时 EDITOR_PATH 会被临时改为本体根，此时不会命中编辑器目录。
	if editor_root and store and store.gen_id then
		prefixes[#prefixes + 1] = editor_root .. "/generations/" .. store.gen_id
	end

	if store and store.level_root then
		prefixes[#prefixes + 1] = store.level_root
	end

	if _G.CUSTOM_MAP_ROOT then
		if type(_G.CUSTOM_MAP_ROOT) == "table" then
			for _, path in ipairs(_G.CUSTOM_MAP_ROOT) do
				prefixes[#prefixes + 1] = path
			end
		else
			prefixes[#prefixes + 1] = _G.CUSTOM_MAP_ROOT
		end
	end

	prefixes[#prefixes + 1] = KR_PATH_GAME

	return prefixes
end

--- 查找资源文件的最终虚拟路径。
---@param store table
---@param relative string
---@return string|nil
function LU.find_level_path(store, relative)
	for _, prefix in ipairs(LU.level_prefixes(store)) do
		local path = prefix .. "/" .. relative

		if love.filesystem.getInfo(path) then
			return path
		end
	end

	return nil
end

--- 返回关卡模式的两种波次文件名。
---@param level_file string
---@param mode number
---@return string, string
function LU.mode_wave_filenames(level_file, mode)
	local base = level_file .. "_waves_" .. WAVE_DB:mode_suffix(mode)

	return base .. ".lua", base .. ".tsv"
end

--- 判断模式是否有独立的 Lua 或 TSV 波次文件。
---@param store table 关卡资源上下文
---@param level_file string 关卡文件名
---@param mode number 游戏模式
---@return boolean
function LU.has_mode_wave_file(store, level_file, mode)
	local lua, tsv = LU.mode_wave_filenames(level_file, mode)

	return LU.find_level_path(store, "data/waves/" .. lua) ~= nil or LU.find_level_path(store, "data/waves/" .. tsv) ~= nil
end

--- 解析关卡资源文件的最终虚拟路径。路径解析属于关卡层，不属于各个 DB。
---@param store table
---@param name string
---@param suffix string
---@return string
function LU.resolve_level_file(store, name, suffix)
	local relative = "data/levels/" .. name .. suffix

	return LU.find_level_path(store, relative) or relative
end

function LU.queue_insert(store, e)
	simulation:queue_insert_entity(e)
end

function LU.queue_remove(store, e)
	simulation:queue_remove_entity(e)
end

-- 动态属性访问，支持多层级属性（如 a.b.c.d）
function LU.eval_get_prop(e, expr)
	local f = loadstring("return e." .. expr)
	local env = {}

	env.e = e

	setfenv(f, env)

	return f()
end

-- 动态设置属性，支持多层级属性（如 a.b.c.d）
function LU.eval_set_prop(e, prop_name, value)
	local repr

	if type(value) == "string" then
		repr = "'" .. value .. "'"
	else
		repr = tostring(value)
	end

	local f = loadstring("e." .. prop_name .. "=" .. repr)
	local env = {}

	env.e = e

	setfenv(f, env)
	f()
end

--- 加载关卡
--- @param store table
--- @param name string 关卡名称
function LU.load_level(store, name)
	local level
	local fn = "data/levels/" .. (store.level_file or name) .. ".lua"
	local prefixes = LU.level_prefixes(store)

	local f, err = love.filesystem.loadWithPreference(fn, prefixes)

	if not f then
		log.debug("Level file does not exist for %s", fn)

		level = {}
	else
		if err then
			log.error("Error loading level %s: %s", fn, err)

			return nil
		end

		level = f()
	end

	level.data = LU.load_data(store)
	level.locations = LU.load_locations(store) or {}

	if level.data then
		store.level_terrain_style = level.data.level_terrain_style

		for _, n in ipairs({
			"required_textures",
			"required_sounds",
			"required_exoskeletons",
			"plugin_required_textures",
			"plugin_required_sounds",
			"plugin_required_exoskeletons",
			"locked_hero",
			"locked_powers",
			"locked_towers",
			"max_upgrade_level",
			"custom_spawn_pos",
			"show_comic_idx",
			"nav_mesh",
			"unlock_towers",
			"custom_start_pos",
			"ignore_walk_backwards_paths",
			"plugin_required_textures",
			"plugin_required_sounds"
		}) do
			level[n] = level.data[n]
		end
	end

	if not level["unlock_towers"] then
		level.unlock_towers = {}
	end

	if not level["locked_towers"] then
		level.locked_towers = {}
	end

	return level
end

--- 读取单个关卡文件，返回数据
---@param filename string
---@param prefixes table|nil 搜索前缀，默认仅本体资源根
function LU.eval_file(filename, prefixes)
	local f, err = love.filesystem.loadWithPreference(filename, prefixes or {KR_PATH_GAME})

	if not f then
		return nil, "File does not exist"
	end

	if err then
		log.info("Error loading file %s: %s", filename, err)

		return nil, err
	end

	local env = {}
	setmetatable(env, {
		__index = _G
	})

	env.V = V
	env.v = V.v
	env.r = V.r
	env.km = km

	function env.fts(v)
		return v / FPS
	end

	env.math = math

	local cf = KR_PATH_ALL .. "/constants.lua"
	local c = love.filesystem.load(cf)

	setfenv(c, env)
	c()
	setfenv(f, env)

	local data = f()

	return data
end

--- 加载 level_data
---@param store table
function LU.load_data(store)
	local fn = "data/levels/" .. (store.level_file or store.level_name) .. "_data.lua"
	local data = LU.eval_file(fn, LU.level_prefixes(store))

	if not data then
		log.info("Level data file %s could not be loaded", fn)

		return nil
	end

	local ov = data.level_mode_overrides[store.level_mode]

	if ov then
		local _before_ov = {}

		for k, v in pairs(ov) do
			_before_ov[k] = data[k] == nil and NULL or table.deepclone(data[k])
			data[k] = ov[k]
		end

		data._before_ov = _before_ov
	end

	return data
end

--- 加载 level_loc
---@param store table
function LU.load_locations(store)
	local fn = "data/levels/" .. (store.level_file or store.level_name) .. "_loc.lua"
	local l, err = LU.eval_file(fn, LU.level_prefixes(store))

	if not l then
		log.info("Level locations file does not exist for %s: %s", fn, err)

		return nil
	end

	if not l._patched_y then
		for _, h in pairs(l.holders) do
			h.pos.y = h.pos.y + 4
			h.rally_pos.y = h.rally_pos.y + 4
		end

		l._patched_y = true
	end

	table.sort(l.exits, function(o1, o2)
		return o1.id < o2.id
	end)

	return l
end

--- 将加载的数据中的实体插入到游戏中
function LU.insert_entities(store, items, store_back_references)
	if store_back_references then
		items._idx = {}
	end

	for i, item in ipairs(items) do
		local template = item.template

		if not template then
			log.error("template name missing in idx:%s : %s", i, getdump(item))
		else
			local e = E:create_entity(template)
			if not e then
				log.error("template named %s could not be found", template)
			else
				for k, v in pairs(item) do
					if k ~= "template" then
						local vv = v

						if not store_back_references and (type(v) == "table" or type(v) == "cdata") then
							vv = table.deepclone(v)
						end

						if string.find(k, "%.") then
							local kf = loadstring("e." .. k .. " = vv")
							local env = {}

							env.e = e
							env.k = k
							env.vv = vv

							setfenv(kf, env)
							kf()
						else
							e[k] = vv
						end

						if k == "preset" then
							v(e)
						end
					end
				end

				if (e.editor and e.editor.game_mode ~= 0 and (e.editor.game_mode ~= store.level_mode)) or (item.editor_game_mode and item.editor_game_mode ~= store.level_mode) then
					log.debug("skipping item %s. game mode mismatch", e.template_name)
				else
					-- if e.tower and e.tower.terrain_style then
					-- 	e.render.sprites[1].name = string.format(e.render.sprites[1].name, e.tower.terrain_style)
					-- end
					if e.tower then
						if not e.tower.terrain_style then
							U.set_terrain_style(e, store.level_terrain_style)
						end
					end

					if e.barrack then
						if e.barrack.rally_pos.x == 0 and e.barrack.rally_pos.y == 0 and e.tower then
							e.barrack.rally_pos:copy(e.tower.default_rally_pos)
						end
					end

					if e.sound_events and e.sound_events.mute_on_level_insert then
						e.sound_events.insert = nil
					end

					LU.queue_insert(store, e)

					if store_back_references then
						item._id = e.id
						items._idx[e.id] = item
					end
				end
			end
		end
	end
end

function LU.insert_invalid_path_ranges(store, ranges)
	if ranges then
		for _, item in pairs(ranges) do
			P:add_invalid_range(item.path_id, item.from, item.to, item.flags)
		end
	end
end

function LU.insert_defend_points(store, points, style)
	if not points then
		log.info("store.level.locations.exits does not exist")

		return
	end

	for _, p in pairs(points) do
		local e = E:create_entity("decal_defend_point")

		e.pos.x, e.pos.y = p.pos.x, p.pos.y

		if style == TERRAIN_STYLE_UNDERGROUND then
			e.render.sprites[1].name = "defendFlag_underground_0069"
		end

		e.editor = nil

		LU.queue_insert(store, e)
	end
end

function LU.insert_holders(store, holders, templates)
	if not holders then
		log.info("store.level.locations.holders does not exist")

		return
	end

	for _, hp in pairs(holders) do
		local id = hp.id
		local template = templates and templates[id] or "tower_holder"

		LU.insert_tower(store, template, hp.style, hp.pos, hp.rally_pos, nil, hp.id)
	end
end

function LU.insert_tower(store, template, style, pos, rally_pos, spent, holder_id)
	local template_name = template
	local terrain_style = TERRAIN_STYLES[style]

	if template == "tower_holder" then
		template_name = terrain_style
	end

	local e = E:create_entity(template_name)

	e.pos = V.v(pos.x, pos.y)
	e.tower.spent = spent and spent or 0
	e.tower.default_rally_pos = V.v(rally_pos.x, rally_pos.y)
	e.tower.holder_id = holder_id

	if e.barrack then
		e.barrack.rally_pos = V.vclone(e.tower.default_rally_pos)
	end

	if e.ui then
		e.ui.nav_mesh_id = holder_id
	end

	if terrain_style then
		U.set_terrain_style(e, terrain_style)
	end

	LU.queue_insert(store, e)

	return e
end

function LU.insert_background(store, name, z, sort_y, quad_trim)
	local e = E:create_entity("decal")

	e.name = "background"
	e.pos.x, e.pos.y = REF_W * 0.5, REF_H * 0.5
	e.render.sprites[1].anchor = V.v(0.5, 0.5)
	e.render.sprites[1].animated = false
	e.render.sprites[1].name = name
	e.render.sprites[1].z = z
	e.render.sprites[1].sort_y = sort_y

	LU.queue_insert(store, e)

	return e
end

local function create_hero(store, name, pos, force_full_level)
	HEROES:ensure_template(name)
	HEROES:ensure_animations(name)

	local hero = E:create_entity(name)

	hero.pos = V.vclone(pos)
	hero.nav_rally.center = V.vclone(hero.pos)
	hero.nav_rally.pos = hero.nav_rally.center
	hero.hero.xp = 0
	hero.hero.level = 1

	if (configer.config().enabled and configer.config().hero_level_at_start > 1) or force_full_level then
		local level = force_full_level and 10 or math.min(math.ceil(configer.config().hero_level_at_start), 10)
		if hero.hero.fn_level_up then
			for i = 1, level do
				hero.hero.level = i

				hero.hero.fn_level_up(hero, store)
			end
		else
			hero.hero.level = level
		end
		hero.hero.xp = GS.hero_xp_thresholds[level - 1]
	end

	if configer.config().enabled then
		hero.unit.damage_factor = hero.unit.damage_factor + (configer.config().hero_damage_multiplier - 1)
		hero.health.damage_factor = hero.health.damage_factor + (configer.config().hero_health_damage_multiplier - 1)
	end
	return hero
end

function LU.insert_hero(store, name, pos, force_full_level)
	if store.level.locked_hero then
		log.debug("hero locked for level. will not insert")

		return
	end

	if name and pos then
		local hero = create_hero(store, name, pos, force_full_level)
		LU.queue_insert(store, hero)
		signal.emit("hero-added-no-panel", hero)

		return
	end

	local template_names = store.selected_hero

	if not template_names then
		store.level.locked_hero = true

		return
	end

	for i, template_name in ipairs(template_names) do
		HEROES:ensure_template(template_name)

		local hero = E:get_template(template_name)
		local pos

		if not hero then
			log.error("Could not create hero named %s", template_name)

			return
		end

		if store.level.custom_spawn_pos then
			-- 首先检查 ffi 结构体
			if type(store.level.custom_spawn_pos) == "cdata" then
				pos = store.level.custom_spawn_pos
			-- 然后看这是多个位置还是单个位置，直接用索引判断。
			elseif type(store.level.custom_spawn_pos) == "table" and store.level.custom_spawn_pos[1].pos then
				for j = i, 1, -1 do
					if store.level.custom_spawn_pos[j] then
						pos = store.level.custom_spawn_pos[j].pos:clone()
						break
					end
				end
			else
				pos = store.level.custom_spawn_pos
			end
		else
			pos = store.level.locations.exits[1].pos
		end

		local hero = create_hero(store, template_name, pos, force_full_level)
		store.main_hero = hero

		LU.queue_insert(store, hero)
		signal.emit("hero-added", hero)
	end
end

function LU.list_entities(t, template_name, tag)
	return table.filter(t, function(_, e)
		return (not template_name or e.template_name == template_name) and (not tag or e.editor and e.editor.tag == tag)
	end)
end

function LU.has_alive_enemies(store, excluded_templates)
	-- 无分配 + 命中即早退，只返回 bool
	for _, e in pairs(store.enemies) do
		if e.main_script and (e.main_script.co or e.main_script.runs > 0) and (e.health and not e.health.dead or e.death_spawns or e.spawner and not e.spawner.eternal or e.picked_enemies and #e.picked_enemies > 0 or e.tunnel and #e.tunnel.picked_enemies > 0 or e.template_name == "nav_faerie") and (not excluded_templates or not table.contains(excluded_templates, e.template_name)) then
			if store._graveyards_check_ts then
				log.debug("enemies appear. resetting graveyard timeout check")

				store._graveyards_check_ts = nil
			end

			return true
		end
	end

	for _, e in pairs(store.pending_inserts) do
		if e.enemy or e.template_name == "nav_faerie" then
			if store._graveyards_check_ts then
				log.debug("enemies appear. resetting graveyard timeout check")

				store._graveyards_check_ts = nil
			end

			return true
		end
	end

	if store._graveyards_check_ts then
		local any_graveyard = false
		local wait_time = 0

		for _, g in pairs(store.entities) do
			if g.graveyard then
				any_graveyard = true

				if g.interrupt then
					return false
				end

				wait_time = math.max(wait_time, g.graveyard.dead_time + g.graveyard.check_interval)
				wait_time = wait_time + 2 * store.tick_length
			end
		end

		if any_graveyard then
			if store.tick_ts - store._graveyards_check_ts <= wait_time then
				return true
			end

			log.debug("graveyard wait done")
		end
	else
		for _, g in pairs(store.entities) do
			if g.graveyard then
				log.debug("starting new graveyard timeout check")

				store._graveyards_check_ts = store.tick_ts

				return true
			end
		end
	end

	return false
end

function LU.kill_all_enemies(store, discard_gold, keep_spawners)
	for _, list in pairs({store.enemies, store.pending_inserts}) do
		local all = E:filter(list, "enemy")

		for _, e in pairs(all) do
			if e and e.vis and (bit.band(e.vis.flags, F_BOSS) == 0 or e.enemy.lives_cost < 20) then
				if e.health.immune_to ~= DAMAGE_ALL then
					e.health.hp = 0

					if e.death_spawns then
						e.health.last_damage_types = DAMAGE_NO_SPAWNS
					end
				end

				if discard_gold and e.enemy then
					e.enemy.gold = 0
				end

				U.bans_add(e.vis, F_MOD)

				if e.regen then
					e.regen.cooldown = 1e+99
				end
			end
		end

		local soldier_names = {"soldier_rag"}
		local entities = table.filter(list, function(k, v)
			return table.contains(soldier_names, v.template_name)
		end)

		for _, e in pairs(entities) do
			e.health.hp = 0
		end

		if not keep_spawners then
			local spawners = E:filter(list, "spawner")

			for _, e in pairs(spawners) do
				e.spawner.interrupt = true
			end

			local names = {"graveyard_controller", "swamp_controller"}
			local entities = table.filter(list, function(k, v)
				return table.contains(names, v.template_name)
			end)

			for _, e in pairs(entities) do
				e.interrupt = true
			end
		end

		local interrupt_names = {"twister", "mod_timelapse", "aura_bullet_balrog"}
		local entities = table.filter(list, function(k, v)
			return table.contains(interrupt_names, v.template_name)
		end)

		for _, e in pairs(entities) do
			e.interrupt = true
		end

		local remove_names = {"nav_faerie", "mod_drider_poison", "decal_drider_cocoon", "mod_dark_spitters", "mod_balrog"}
		local entities = table.filter(list, function(k, v)
			return table.contains(remove_names, v.template_name)
		end)

		for _, e in pairs(entities) do
			LU.queue_remove(store, e)
		end
	end
end

return LU
