-- chunkname: @./all-desktop/screen_map.lua
local log = require("lib.klua.log"):new("screen_map")
local class = require("middleclass")
local DI = require("difficulty")
local E = require("entity_db")
local F = require("lib.klove.font_db")
local G = love.graphics
local GS = require("kr1.game_settings")
local GU = require("gui_utils")
local I = require("lib.klove.image_db")
local S = require("sound_db")
local SH = require("klove.shader_db")
local SU = require("screen_utils")
local U = require("utils")
local UPGR = require("kr1.upgrades")
local HEROES = require("heroes.registry")
local SPELLS = require("spell_system")
local GENS = require("generations.registry")
local LU = require("level_utils")
local WAVE_DB = require("wave_db")
local V = require("lib.klua.vector")
local v = V.v
local km = require("lib.klua.macros")
local i18n = require("i18n")
local storage = require("all.storage")
local signal = require("lib.hump.signal")
local timer = require("hump.timer").new()
local utf8 = require("utf8")
local tower_data
local configer = require("dove_modules.configer")
local R = require("all.restart")
local perf = require("dove_modules.perf.perf")
local damage_icons = require("kr1-desktop.data.damage_icons")
require("klove.kui")

local kui_db = require("klove.kui_db")

require("gg_views_custom")
require("dove_modules.gui.numeric_keyboard_view")
local SCU = require("screen_custom_map")
-- if not IS_ANDROID then
require("dove_modules.gui.plugin_manager_view")
require("dove_modules.gui.changelog_view")
-- end

--- 自制关卡列表内容签名（entry 集合），用于判断插件热加载/热卸载后列表是否变化
local function custom_maps_signature(maps)
	local entries = {}
	for i, m in ipairs(maps) do
		entries[i] = m.entry
	end
	table.sort(entries)
	return table.concat(entries, ",")
end

screen_map = {}

function screen_map:upgrade_line_title(key)
	if not UPGR.list[key] then
		key = "1"
	end

	return _("UPGRADES_" .. key)
end

function screen_map:resolve_upgrade_line()
	local upgrades = self.user_data.upgrades[self.upgrade_gen_id]
	local key = upgrades.list_id

	if not UPGR.list[key] then
		key = self.gen.upgrades.default_line
	end

	UPGR:set_list_id(key)

	if self.upgrade_gen_id == self.CUSTOM_GEN and not upgrades.initialized then
		local full_levels = UPGR:get_full_levels()

		for class, level in pairs(full_levels) do
			upgrades.levels[class] = level
		end

		upgrades.initialized = true
		storage:save_slot(self.user_data)
	end

	UPGR:set_levels(upgrades.levels)
	upgrades.list_id = key
end

screen_map.required_sounds = {"common", "music_screen_map"}
screen_map.required_textures = {
	"upgrades",
	"screen_map_backgrond",
	"select_difficulty",
	"level_select",
	"screen_map_flags",
	"ballon",
	"stars_container",
	"hero_room",
	"screen_map_buttons",
	"view_options",
	"encyclopedia",
	"encyclopedia_creeps",
	"gui_ico",
	"gui_common",
	"gui_portraits",
	"power_portraits",
	"spell_picker_icons"
}
screen_map.plugin_required_textures = {}
screen_map.plugin_required_sounds = {}
screen_map.plugin_required_exoskeletons = {}
screen_map.ref_w = 1920
screen_map.ref_h = 1080
screen_map.ref_res = TEXTURE_SIZE_ALIAS.fullhd
screen_map.CUSTOM_GEN = "custom"

local function ISW(...)
	return i18n.sw(i18n, ...)
end

local function CJK(default, zh, ja, kr)
	return i18n.cjk(i18n, default, zh, ja, kr)
end

local function wid(name)
	return screen_map.window:get_child_by_id(name)
end

local function get_hero_index(hero_name)
	for i, h in ipairs(screen_map.hero_data) do
		if hero_name == h.name then
			return i
		end
	end

	log.error("Hero named %s not found in hero_data", hero_name)

	return nil
end

local function hero_is_unlocked(available, finished_levels)
	if available.mode == "default" then
		return true
	end

	local levels = finished_levels[available.gen]

	return levels and levels[available.level] or false
end

local map_points_cache = {}

local function get_map_points(gen_id)
	local cached = map_points_cache[gen_id]

	if cached then
		return cached
	end

	local gen = GENS:get(gen_id)
	local points_data = gen.map.points
	local points_by_level = {}
	local points = points_data and points_data.points
	local flags = {}

	if points_data and points_data.flags then
		for local_idx, flag in pairs(points_data.flags) do
			flags[local_idx] = flag
		end
	end

	if points then
		if not points_data._points_indexed then
			table.sort(points, function(e1, e2)
				local e1l, e2l = tonumber(e1.level), tonumber(e2.level)
				local e1p, e2p = tonumber(e1.id), tonumber(e2.id)

				if e1l == e2l then
					return e1p < e2p
				else
					return e1l < e2l
				end
			end)
			points_data._points_indexed = true
		end

		for _, p in ipairs(points) do
			local level = tonumber(p.level)
			local level_points = points_by_level[level]

			if not level_points then
				level_points = {}
				points_by_level[level] = level_points
			end

			level_points[#level_points + 1] = {
				pos = p.pos,
				water = p.water
			}
		end
	end

	cached = {
		points = points_by_level,
		flags = flags
	}
	map_points_cache[gen_id] = cached

	return cached
end

local function queue_generation_music(gen_id)
	local music_gen_id = gen_id == screen_map.CUSTOM_GEN and "kr1" or gen_id

	S:queue(GENS:get(music_gen_id).map.music)
end

screen_map.signal_handlers = {}

local scroll_hotpot_width = 100

--- 打开任意界面时，地图的滚轮平移/触摸平移缩放都不得被透传。
--- 判定方式（自动化，新增界面无需再改这里）：
---   1. window 的直接子视图里存在可见的 PopUpView（所有弹窗/面板基类）；
---   2. 或任何显式标记了 blocks_map_input = true 的可见视图（给非 PopUpView 的浮层用）；
---   3. 或地图本身被隐藏（如自制关卡列表世代）。
--- 普通按钮/装饰视图既不是 PopUpView 也不带标记，因此不影响地图操作。
local function should_block_map_scroll(this)
	if this.map_view and this.map_view.hidden then
		return true
	end

	local win = this.window

	if not win then
		return false
	end

	for _, c in ipairs(win.children) do
		if not c.hidden and (c.blocks_map_input or c:isInstanceOf(PopUpView)) then
			return true
		end
	end

	return false
end

function screen_map:init_coro(w, h, done_callback)
	self.progress = 0
	return coroutine.create(function()
		self.done_callback = done_callback
		self.original_w, self.original_h = w, h

		tower_data = require("data.tower_data")
		self.hero_data = self:build_hero_data()
		self.tower_data = tower_data

		self.user_data = storage:load_slot()
		self.gen_id = self.user_data.last_generation
		self.gen = GENS:get(self.gen_id)
		self.map_gen_id = self.gen_id == self.CUSTOM_GEN and "kr1" or self.gen_id
		self.upgrade_gen_id = self.gen_id
		self.display_gen = self.gen.kind == "standard" and self.gen or GENS:get("kr1")
		self:resolve_upgrade_line()
		SPELLS:set_selected(self.user_data.spell_power_id)
		self.map_points = get_map_points(self.map_gen_id)
		self.unlock_data = {}
		self.unlock_data.unlocked_levels = {}

		local levels = self.user_data.levels[self.gen_id]
		local victory = self.user_data.last_victory

		if victory and self.gen_id ~= self.CUSTOM_GEN then
			local victory_gen_id = victory.gen_id
			local victory_levels = self.user_data.levels[victory_gen_id]
			local level = victory_levels and victory_levels[victory.level_idx]

			if not level then
				log.error("victory level %s was not shown in map before. ignoring victory", victory.level_idx)
			else
				if victory.level_mode == GAME_MODE_CAMPAIGN then
					if not level[GAME_MODE_CAMPAIGN] then
						level.stars = victory.stars
						self.unlock_data.show_stars_level = victory.level_idx
						self.unlock_data.star_count_before = 0

						local victory_gen = GENS:get(victory_gen_id)

						if victory.level_idx < victory_gen.levels.count and not victory_levels[victory.level_idx + 1] then
							victory_levels[victory.level_idx + 1] = {}
							self.unlock_data.new_level = victory.level_idx + 1
							self.unlock_data.last_finished_level = victory.level_idx
							self.unlock_data.last_finished_gen_id = victory_gen_id

							table.insert(self.unlock_data.unlocked_levels, self.unlock_data.new_level)
						end
					elseif victory.stars > level.stars then
						self.unlock_data.show_stars_level = victory.level_idx
						self.unlock_data.star_count_before = level.stars
						level.stars = victory.stars
					end
				elseif victory.level_mode == GAME_MODE_HEROIC then
					self.unlock_data.heroic_level = not level[GAME_MODE_HEROIC] and victory.level_idx or nil
				elseif victory.level_mode == GAME_MODE_IRON then
					self.unlock_data.iron_level = not level[GAME_MODE_IRON] and victory.level_idx or nil
				end

				level[victory.level_mode] = math.max(victory.level_difficulty, level[victory.level_mode] or 0)
			end

			if self.user_data.locked_towers then
				for _, tower in pairs(self.user_data.last_victory.unlock_towers) do
					table.removeobject(self.user_data.locked_towers, tower)
				end
			end

			self.user_data.last_victory = nil

			storage:save_slot(self.user_data)
		elseif self.gen_id ~= self.CUSTOM_GEN and next(levels) == nil then
			self.unlock_data.unlocked_levels = {1}
			levels[1] = {}

			storage:save_slot(self.user_data)
		end

		if self.gen_id ~= self.CUSTOM_GEN and U.unlock_next_levels_in_ranges(self.unlock_data, levels, self.gen.levels.ranges, self.gen.levels.main_campaign_last) then
			storage:save_slot(self.user_data)
		end

		self.total_stars = U.count_stars_for_gen(self.user_data, self.map_gen_id)

		-- 自制关卡默认可升满科技
		if self.gen_id == self.CUSTOM_GEN then
			self.total_stars = UPGR:get_total_stars()
		end

		self.progress = 0.5
		coroutine.yield()
		E:ensure_loaded()
		self.progress = 1
	end)
end

function screen_map:init(w, h)
	local sw, sh, scale, origin = SU.clamp_window_aspect(w, h, self.ref_w, self.ref_h)

	self.sw, self.sh = sw, sh

	local window = KWindow:new(V.v(sw, sh))

	window.scale = v(scale, scale)
	window.origin = origin
	window.timer = timer
	self.window = window

	GGLabel.static.font_scale = scale
	GGLabel.static.ref_h = self.ref_h
	local map = MapView:new(sw, sh, self.map_gen_id)

	self.window:add_child(map)

	self.map_view = map

	local vign = KImageView:new("map_vignette_small")
	vign.scale = V.v(1.02 * sw / vign.size.x, 1.02 * sh / vign.size.y)
	vign.pos.x, vign.pos.y = -2, -2
	vign.propagate_on_click = true
	vign.propagate_on_down = true
	vign.propagate_on_up = true

	self.window:add_child(vign)

	-- 电脑端滚动焦点逻辑
	if not IS_ANDROID then
		local map_scroll_hotspots_l = KView:new(V.v(scroll_hotpot_width, sh))

		map_scroll_hotspots_l.propagate_on_click = true
		map_scroll_hotspots_l.anchor = v(0, sh / 2)
		map_scroll_hotspots_l.pos = v(0, sh / 2)

		function map_scroll_hotspots_l.on_enter()
			if self.map_view then
				self.map_view.scrolling_dir = 1
			end
		end

		function map_scroll_hotspots_l.on_exit()
			if self.map_view then
				self.map_view.scrolling_dir = 0
			end
		end

		self.window:add_child(map_scroll_hotspots_l)
		map_scroll_hotspots_l:order_below(self.map_view)

		local map_scroll_hotspots_r = KView:new(V.v(scroll_hotpot_width, sh))

		map_scroll_hotspots_r.propagate_on_click = true
		map_scroll_hotspots_r.anchor = v(scroll_hotpot_width, sh / 2)
		map_scroll_hotspots_r.pos = v(sw, sh / 2)

		function map_scroll_hotspots_r.on_enter()
			if self.map_view then
				self.map_view.scrolling_dir = -1
			end
		end

		function map_scroll_hotspots_r.on_exit()
			if self.map_view then
				self.map_view.scrolling_dir = 0
			end
		end

		self.window:add_child(map_scroll_hotspots_r)
		map_scroll_hotspots_r:order_below(self.map_view)

		--上下, copy from FL
		local map_scroll_hotspots_u = KView:new(V.v(sw, scroll_hotpot_width))

		map_scroll_hotspots_u.propagate_on_click = true
		map_scroll_hotspots_u.anchor = v(sw / 2, 0)
		map_scroll_hotspots_u.pos = v(sw / 2, 0)

		function map_scroll_hotspots_u.on_enter()
			if self.map_view then
				self.map_view.scrolling_dir = 2
			end
		end

		function map_scroll_hotspots_u.on_exit()
			if self.map_view then
				self.map_view.scrolling_dir = 0
			end
		end

		self.window:add_child(map_scroll_hotspots_u)
		map_scroll_hotspots_u:order_below(self.map_view)

		local map_scroll_hotspots_d = KView:new(V.v(sw, scroll_hotpot_width))

		map_scroll_hotspots_d.propagate_on_click = true
		map_scroll_hotspots_d.anchor = v(sw / 2, scroll_hotpot_width)
		map_scroll_hotspots_d.pos = v(sw / 2, sh)

		function map_scroll_hotspots_d.on_enter()
			if self.map_view then
				self.map_view.scrolling_dir = -2
			end
		end

		function map_scroll_hotspots_d.on_exit()
			if self.map_view then
				self.map_view.scrolling_dir = 0
			end
		end

		self.window:add_child(map_scroll_hotspots_d)
		map_scroll_hotspots_d:order_below(self.map_view)
	end

	local o_button = KImageButton:new("map_configBtn_0001", "map_configBtn_0002", "map_configBtn_0003")

	o_button.anchor = v(o_button.size.x / 2, o_button.size.y / 2)
	o_button.pos = v(80, 70)

	function o_button.on_click(this, button, x, y)
		S:queue("GUIButtonCommon")
		self:ensure_option_panel():show()
	end

	self.window:add_child(o_button)

	local e_button = GGButton:new("mapButtons_notxt_0007", "mapButtons_notxt_0008")

	e_button.anchor = v(e_button.size.x / 2, e_button.size.y / 2)
	e_button.pos = v(sw - 100, sh - 90)

	function e_button.on_click(this, button, x, y)
		S:queue("GUIButtonCommon")
		self:ensure_encyclopedia_view():show()
	end

	e_button.label.pos = v(50, 121)
	e_button.label.size = v(126, 30)
	e_button.label.text_size = e_button.label.size
	e_button.label.font_size = 18
	e_button.label.vertical_align = CJK("middle", "top", nil, "top")
	e_button.label.text = _("Encyclopedia")
	e_button.label.fit_lines = 1

	self.window:add_child(e_button)

	local u_button = GGButton:new("mapButtons_notxt_0010", "mapButtons_notxt_0011")

	u_button.anchor = v(u_button.size.x / 2, u_button.size.y / 2)
	u_button.pos = v(e_button.pos.x - 170, sh - 90)

	function u_button.on_click(this, button, x, y)
		S:queue("GUIButtonCommon")
		self:ensure_upgrades_view():show()

		if self.upgradeTip then
			self.upgradeTip.hidden = true
		end
	end

	u_button.label.pos = v(50, 121)
	u_button.label.size = v(126, 30)
	u_button.label.text_size = u_button.label.size
	u_button.label.font_size = 18
	u_button.label.vertical_align = CJK("middle", "top", nil, "top")
	u_button.label.text = screen_map:upgrade_line_title(UPGR.list_id)
	u_button.label.fit_lines = 1

	self.window:add_child(u_button)
	self.u_button = u_button

	if self.unlock_data.new_level == 2 then
		self.upgradeTip = KImageView:new("mapBaloon_buyUpgrade_notxt")
		self.upgradeTip.anchor = v(self.upgradeTip.size.x / 2, self.upgradeTip.size.y)
		self.upgradeTip.pos = v(e_button.pos.x - 120, sh - 160)

		self.window:add_child(self.upgradeTip)

		local l = GGLabel:new(V.v(228, 34))

		l.pos = v(15, CJK(19, nil, 24, 26))
		l.font_name = "body"
		l.font_size = 28
		l.text = _("BUY UPGRADES!")
		l.text_align = "center"
		l.vertical_align = "middle"
		l.colors.text = {0, 102, 158, 255}
		l.line_height = CJK(0.7, nil, 1.1, nil)
		l.fit_lines = 2

		self.upgradeTip:add_child(l)

		local l = GGLabel:new(V.v(228, 72))

		l.pos = v(15, CJK(62, nil, 80, 74))
		l.font_name = "body"
		l.font_size = 18
		l.text = _("Use the earned stars to improve your towers and powers!")
		l.colors.text = {46, 41, 39, 255}
		l.line_height = CJK(0.9, nil, 1.25, nil)
		l.fit_lines = 3

		self.upgradeTip:add_child(l)
	end

	self.upgrade_star = KImageView:new("mapUpgradePointsAvailable")
	self.upgrade_star.anchor = v(self.upgrade_star.size.x / 2, self.upgrade_star.size.y / 2)
	self.upgrade_star.pos = v(u_button.pos.x + 20, u_button.pos.y - 50)
	self.upgrade_star.scale = v(0.85, 0.85)
	self.upgrade_star.propagate_on_click = true

	self.window:add_child(self.upgrade_star)

	local points_label = KLabel:new(V.v(self.upgrade_star.size.x, 24))

	points_label.pos = v(0, 19)
	points_label.font = F:f("Comic Book Italic", "22")
	points_label.colors.text = {78, 43, 7, 255}
	points_label.text = "1"
	points_label.text_align = "center"
	points_label.propagate_on_click = true

	self.upgrade_star:add_child(points_label)

	self.upgrade_points = points_label

	local h_button = GGButton:new("mapButtons_notxt_0001", "mapButtons_notxt_0002")

	h_button.anchor = v(h_button.size.x / 2, u_button.size.y / 2)
	h_button.pos = v(u_button.pos.x - 170, sh - 90)

	function h_button.on_click(this, button, x, y)
		S:queue("GUIButtonCommon")
		self:ensure_hero_room_view():show()

		if self.heroTip then
			self.heroTip.hidden = true
		end
	end

	h_button.label.pos = v(50, 121)
	h_button.label.size = v(126, 30)
	h_button.label.text_size = h_button.label.size
	h_button.label.font_size = 18
	h_button.label.vertical_align = CJK("middle", "top", nil, "top")
	h_button.label.text = _("HERO ROOM")
	h_button.label.fit_lines = 1

	self.window:add_child(h_button)

	self.hero_but = h_button

	local unlocked_hero = false
	local last_finished_gen_id = self.unlock_data.last_finished_gen_id
	local last_finished_level = self.unlock_data.last_finished_level

	if last_finished_gen_id then
		for _, data in ipairs(self.hero_data) do
			if data.available.mode == "level" and data.available.gen == last_finished_gen_id and data.available.level == last_finished_level then
				unlocked_hero = true

				break
			end
		end
	end

	if unlocked_hero then
		self.heroTip = KImageView:new("mapBalloon_heroUnlocked_notxt")
		self.heroTip.anchor = v(self.heroTip.size.x / 2, self.heroTip.size.y)
		self.heroTip.pos = v(h_button.pos.x, sh - 165)

		self.window:add_child(self.heroTip)

		local l = GGLabel:new(V.v(160, 46))

		l.pos = v(10, 10)
		l.font_name = "body"
		l.font_size = 22
		l.line_height = 0.8
		l.text = _("HERO UNLOCKED!")
		l.text_align = "center"
		l.vertical_align = "middle"
		l.colors.text = {0, 102, 158, 255}
		l.fit_lines = 2

		self.heroTip:add_child(l)
	end

	self.hero_icon_portrait = KImageView:new("mapButtons_portrait_hero_0001")
	self.hero_icon_portrait.propagate_on_click = true
	self.hero_icon_portrait.propagate_on_down = true
	self.hero_icon_portrait.propagate_on_up = true
	self.hero_icon_portrait.hidden = true

	self.hero_icon_portrait_2 = KImageView:new("mapButtons_portrait_hero_0001")
	self.hero_icon_portrait_2.propagate_on_click = true
	self.hero_icon_portrait_2.propagate_on_down = true
	self.hero_icon_portrait_2.propagate_on_up = true
	self.hero_icon_portrait_2.hidden = true

	h_button:add_child(self.hero_icon_portrait)
	h_button:add_child(self.hero_icon_portrait_2)

	self.hero_portrait_width = self.hero_icon_portrait.size.x
	self.hero_portrait_height = self.hero_icon_portrait.size.y

	-- Category filter for custom maps (between "切换地图" and "英雄殿堂")
	self._cat_filter = "all"
	local cat_filter_btn = GGButton:new("mapButtons_notxt_0010", "mapButtons_notxt_0011")
	cat_filter_btn.anchor = v(cat_filter_btn.size.x / 2, cat_filter_btn.size.y / 2)
	cat_filter_btn.pos = v(h_button.pos.x - 170, sh - 90)

	-- 记录原自制地图分类按钮位置，法术按钮就放在这里
	local original_cat_filter_pos = v(cat_filter_btn.pos.x, cat_filter_btn.pos.y)

	cat_filter_btn.label.pos = v(50, 121)
	cat_filter_btn.label.size = v(126, 30)
	cat_filter_btn.label.text_size = cat_filter_btn.label.size
	cat_filter_btn.label.font_size = 18
	cat_filter_btn.label.vertical_align = CJK("middle", "top", nil, "top")
	cat_filter_btn.label.text = _("CUSTOM_MAP_UI_ALL")
	cat_filter_btn.label.fit_lines = 1
	cat_filter_btn.hidden = self.gen_id ~= screen_map.CUSTOM_GEN
	self.window:add_child(cat_filter_btn)
	self._cat_filter_btn = cat_filter_btn

	local cat_dropdown = KView:new(V.v(sw, sh))
	cat_dropdown.hidden = true
	cat_dropdown.blocks_map_input = true
	cat_dropdown.propagate_on_click = false
	cat_dropdown.colors.background = {0, 0, 0, 100}
	self.window:add_child(cat_dropdown)
	self._cat_dropdown = cat_dropdown

	local cat_options = SCU.CATEGORY_FILTERS
	local cw, ch, cgap = 160, 120, 16
	local ctotal_w = #cat_options * (cw + cgap) - cgap
	local csx = (sw - ctotal_w) * 0.5
	local csy = (sh - ch) * 0.5
	local sm2 = self

	for i, opt in ipairs(cat_options) do
		local card = KView:new(V.v(cw, ch))
		card.pos = V.v(csx + (i - 1) * (cw + cgap), csy)
		card.colors.background = i == 1 and {60, 45, 20, 240} or {35, 25, 12, 220}
		card.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, cw, ch, 12, 12}
		}
		local border_color = i == 1 and {207, 164, 72, 255} or {100, 80, 40, 200}
		local border = KView:new(V.v(cw, ch))
		border.colors.background = border_color
		border.shape = {
			name = "rectangle",
			args = {"line", 0, 0, cw, ch, 12, 12}
		}
		card:add_child(border)
		card._border = border
		border.propagate_on_click = true

		local label = GGLabel:new(V.v(cw - 16, 40))
		label.pos = V.v(8, (ch - 40) * 0.5)
		label.font_name = "h"
		label.font_size = 16
		label.text_align = "center"
		label.vertical_align = "middle"
		label.colors.text = {241, 222, 171, 255}
		label.text = opt.label
		label.fit_lines = 2
		label.fit_size = true
		label.propagate_on_click = true
		card:add_child(label)

		function card.on_enter()
			card.colors.background = {50, 35, 16, 240}
			card._border.colors.background = {220, 180, 80, 255}
		end
		function card.on_exit()
			local is_selected = sm2._cat_filter == opt.value
			card.colors.background = is_selected and {60, 45, 20, 240} or {35, 25, 12, 220}
			card._border.colors.background = is_selected and {207, 164, 72, 255} or {100, 80, 40, 200}
		end
		function card.on_click()
			S:queue("GUIButtonCommon")
			cat_dropdown.hidden = true
			sm2._cat_filter = opt.value
			cat_filter_btn.label.text = opt.label
			if sm2._custom_map_view then
				sm2._custom_map_view:set_category_filter(opt.value)
			end
		end

		cat_dropdown:add_child(card)
		if not cat_dropdown._cards then
			cat_dropdown._cards = {}
		end
		cat_dropdown._cards[i] = card
	end

	function cat_filter_btn.on_click()
		S:queue("GUIButtonCommon")
		if not cat_dropdown.hidden then
			cat_dropdown.hidden = true
		else
			cat_dropdown.hidden = false
			cat_dropdown:order_to_front()
			for i, card in ipairs(cat_dropdown._cards or {}) do
				local opt = cat_options[i]
				if opt then
					local selected = sm2._cat_filter == opt.value
					card.colors.background = selected and {60, 45, 20, 240} or {35, 25, 12, 220}
					card._border.colors.background = selected and {207, 164, 72, 255} or {100, 80, 40, 200}
				end
			end
		end
	end

	-- 切换地图 / 自制地图分类按钮移到左下角，居左对齐
	local change_btn_y = sh - 90

	local change_button = GGButton:new("mapButtons_notxt_0010", "mapButtons_notxt_0011")
	change_button.anchor = v(change_button.size.x / 2, change_button.size.y / 2)
	-- change_button.pos = v(footer_left + change_button.size.x / 2, change_btn_y)
	change_button.pos = v(o_button.pos.x, change_btn_y)
	change_button.label.pos = v(50, 121)
	change_button.label.size = v(126, 30)
	change_button.label.text_size = change_button.label.size
	change_button.label.font_size = 18
	change_button.label.vertical_align = CJK("middle", "top", nil, "top")
	change_button.label.text = _("MAP_UI_SWITCH_MAP")
	change_button.label.fit_lines = 1

	self.window:add_child(change_button)

	local footer_spacing = change_button.size.x * 0.75

	cat_filter_btn.pos = v(change_button.pos.x + footer_spacing, change_btn_y)

	-- 法术按钮占用原自制地图分类按钮的位置
	local spell_button = SpellMapButton:new()

	spell_button.anchor = v(spell_button.size.x / 2, spell_button.size.y / 2)
	spell_button.pos = original_cat_filter_pos

	function spell_button.on_click()
		S:queue("GUIButtonCommon")
		self:ensure_spell_view():show()
	end

	self.window:add_child(spell_button)
	self.spell_button = spell_button
	self:refresh_spell_button_state()

	local gen_dropdown = KView:new(V.v(sw, sh))
	gen_dropdown.hidden = true
	gen_dropdown.blocks_map_input = true
	gen_dropdown.propagate_on_click = false
	gen_dropdown.colors.background = {0, 0, 0, 100}

	self.window:add_child(gen_dropdown)

	local gen_options = {}

	for index, gen in ipairs(GENS:all()) do
		gen_options[index] = {
			label = _(gen.label_key),
			value = gen.name,
			hotkey = gen.hotkey
		}
	end

	local card_w = 160
	local card_h = 120
	local gap = 16
	local cols = math.min(#gen_options, 6)
	local rows = math.ceil(#gen_options / cols)
	local total_w = cols * (card_w + gap) - gap
	local total_h = rows * (card_h + gap) - gap
	local start_x = (sw - total_w) * 0.5
	local start_y = (sh - total_h) * 0.5
	local sm = self

	for i, opt in ipairs(gen_options) do
		local col = (i - 1) % cols
		local row = math.floor((i - 1) / cols)
		local card = KView:new(V.v(card_w, card_h))
		card.pos = V.v(start_x + col * (card_w + gap), start_y + row * (card_h + gap))
		card.colors.background = sm.gen_id == opt.value and {60, 45, 20, 240} or {35, 25, 12, 220}
		card.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, card_w, card_h, 12, 12}
		}
		local border_color = sm.gen_id == opt.value and {207, 164, 72, 255} or {100, 80, 40, 200}
		local border = KView:new(V.v(card_w, card_h))
		border.colors.background = border_color
		border.shape = {
			name = "rectangle",
			args = {"line", 0, 0, card_w, card_h, 12, 12}
		}
		card:add_child(border)
		card._border = border
		border.propagate_on_click = true

		local label = GGLabel:new(V.v(card_w - 16, 40))
		label.pos = V.v(8, (card_h - 40) * 0.5)
		label.font_name = "h"
		label.font_size = 16
		label.text_align = "center"
		label.vertical_align = "middle"
		label.colors.text = {241, 222, 171, 255}
		label.text = opt.label
		label.fit_lines = 2
		label.fit_size = true
		label.propagate_on_click = true
		card:add_child(label)

		function card.on_enter()
			card.colors.background = {50, 35, 16, 240}
			card._border.colors.background = {220, 180, 80, 255}
		end
		function card.on_exit()
			card.colors.background = sm.gen_id == opt.value and {60, 45, 20, 240} or {35, 25, 12, 220}
			card._border.colors.background = sm.gen_id == opt.value and {207, 164, 72, 255} or {100, 80, 40, 200}
		end
		function card.on_click()
			S:queue("GUIButtonCommon")
			gen_dropdown.hidden = true
			for _, btn in ipairs({sm._change_btn, sm._u_btn, sm._e_btn, sm._h_btn}) do
				if btn then
					btn:enable()
				end
			end
			if sm.gen_id ~= opt.value then
				sm:change_generation(opt.value)
			end
		end

		gen_dropdown:add_child(card)
		if not gen_dropdown._cards then
			gen_dropdown._cards = {}
		end
		gen_dropdown._cards[i] = card
	end

	function change_button.on_click()
		S:queue("GUIButtonCommon")
		if not gen_dropdown.hidden then
			gen_dropdown.hidden = true
		else
			gen_dropdown.hidden = false
			gen_dropdown:order_to_front()
			for i, card in ipairs(gen_dropdown._cards or {}) do
				local opt = gen_options[i]
				if opt then
					local selected = sm.gen_id == opt.value
					card.colors.background = selected and {60, 45, 20, 240} or {35, 25, 12, 220}
					card._border.colors.background = selected and {207, 164, 72, 255} or {100, 80, 40, 200}
				end
			end
		end
	end

	self:refresh_upgrade_button_state()
	self:refresh_hero_button_state()

	local map_counters = GG9View:new_from_table(kui_db:get_table("map_counters_view", {
		ref_h = self.ref_h,
		sw = self.sw
	}))

	self.window:add_child(map_counters)
	self.map_counters = map_counters

	wid("map_counters_stars").text = string.format("%s/%s", self.total_stars, self.display_gen.levels.max_stars)

	self.difficulty_view = DifficultyView:new(sw, sh)
	self.difficulty_view.pos = v(0, 0)

	self.window:add_child(self.difficulty_view)

	-- 数字键盘弹窗（安卓 + 电脑均可用）
	self.numeric_keyboard = NumericKeyboardView:new(sw, sh)
	self.numeric_keyboard.pos = v(0, 0)
	local _smw = self.window
	self.numeric_keyboard.responder_setter = function(view_or_nil)
		_smw:set_responder(view_or_nil)
	end
	self.window:add_child(self.numeric_keyboard)

	queue_generation_music(self.gen_id)

	self.stime = 0

	for sn, fn in pairs(self.signal_handlers) do
		signal.register(sn, fn)
	end

	if self.gen_id == screen_map.CUSTOM_GEN then
		if self.map_view then
			self.map_view.hidden = true
		end

		self.map_counters.hidden = true
		self:ensure_custom_map_view()
	end

	if self.user_data.difficulty == nil or DEBUG_SHOW_DIFFICULTY then
		self.difficulty_view:show()
	end

	main.screen_map_entered = true

	-- store bottom button refs for state reset in change_generation
	self._change_btn = change_button
	self._u_btn = u_button
	self._e_btn = e_button
	self._h_btn = h_button

-- perf.tmp_stop("screen_map_init")
end

--- 由注册表声明计算 UI 用的英雄列表（screen_map 自己维护）。
---@return table[]
function screen_map:build_hero_data()
	local list = {}

	for _, module in ipairs(HEROES:all()) do
		if module.room then
			local room = table.merge(module.room, {
				name = module.name
			}, true)

			room.available = room.available or {
				mode = "default"
			}

			list[#list + 1] = room
		end
	end

	return list
end

function screen_map:normalize_selected_heroes()
	if not self.user_data.heroes then
		self.user_data.heroes = {
			selected = {}
		}
		return
	end

	local heroes = self.user_data.heroes

	if not heroes.selected then
		heroes.selected = {}
	elseif type(heroes.selected) ~= "table" then
		heroes.selected = {heroes.selected}
	end

	local valid = {}
	for _, selected_name in ipairs(heroes.selected) do
		if selected_name and get_hero_index(selected_name) then
			table.insert(valid, selected_name)
		end
	end
	heroes.selected = valid
end

function screen_map:refresh_upgrade_button_state()
	if self.gen_id == screen_map.CUSTOM_GEN then
		self.upgrade_star.hidden = true
		self.upgrade_points.hidden = true

		return
	end

	local gen_upgrades = self.user_data.upgrades[self.upgrade_gen_id]
	local list_id = gen_upgrades.list_id
	local upgrade_list = (UPGR.list[list_id] or UPGR.list["1"]).techs
	local bought_levels = gen_upgrades.levels
	local spent_stars = 0
	local max_upgrade_stars = 0

	for _, upgrade in pairs(upgrade_list) do
		max_upgrade_stars = max_upgrade_stars + upgrade.price
		if (bought_levels[upgrade.class] or 0) >= upgrade.level then
			spent_stars = spent_stars + upgrade.price
		end
	end

	local available_stars = math.max(0, math.min(self.total_stars, max_upgrade_stars) - spent_stars)
	self.upgrade_star.hidden = available_stars == 0
	self.upgrade_points.text = available_stars
	self.upgrade_points.hidden = available_stars == 0
end

function screen_map:refresh_hero_button_state()
	self:normalize_selected_heroes()

	local p1 = self.hero_icon_portrait
	local p2 = self.hero_icon_portrait_2
	local W = self.hero_portrait_width
	local H = self.hero_portrait_height
	local selected = self.user_data.heroes.selected

	if #selected == 0 then
		p1:set_image("mapButtons_portrait_hero_0000")
		p1.image_scale = 1
		p1.clip = false
		p1.clip_fn = nil
		p1.size.x = W
		p1.pos.x = 0
		p1.pos.y = 0
		p1.hidden = false
		p2.hidden = true
	elseif #selected == 1 then
		local hd = self.hero_data[get_hero_index(selected[1])]
		local img = hd.icon_image

		p1:set_image(img)
		p1.image_scale = 1
		p1.clip = false
		p1.clip_fn = nil
		p1.size.x = W
		p1.pos.x = 0
		p1.pos.y = 0
		p1.hidden = false
		p2.hidden = true
	else
		local hd1 = self.hero_data[get_hero_index(selected[1])]
		local hd2 = self.hero_data[get_hero_index(selected[2])]
		local img1 = hd1.icon_image
		local img2 = hd2.icon_image
		local d = W / 5

		p1:set_image(img1)
		p1.image_scale = 1
		p1.clip = true
		p1.size.x = W
		p1.pos.x = 0
		p1.pos.y = 0
		p1.clip_fn = function()
			G.polygon("fill", 0, 0, W / 2 + d, 0, W / 2 - d, H, 0, H)
		end
		p1.hidden = false

		p2:set_image(img2)
		p2.image_scale = 1
		p2.clip = true
		p2.size.x = W
		p2.pos.x = 0
		p2.pos.y = 0
		p2.clip_fn = function()
			G.polygon("fill", W / 2 + d, 0, W, 0, W, H, W / 2 - d, H)
		end
		p2.hidden = false
	end
end

function screen_map:ensure_upgrades_view()
	if self.upgrades then
		self.upgrades:refresh_for_gen()

		return self.upgrades
	end

	local upgrades_view_scale = 1.2
	local upgrades = UpgradesView:new(self.sw, self.sh)
	upgrades.scale = v(upgrades_view_scale, upgrades_view_scale)
	upgrades.pos = v((1 - upgrades_view_scale) * 0.5 * self.sw, (1 - upgrades_view_scale) * 0.5 * self.sh)
	self.window:add_child(upgrades)
	upgrades:set_init_values(screen_map.total_stars, screen_map.user_data.upgrades[screen_map.upgrade_gen_id].levels)
	self.upgrades = upgrades

	return upgrades
end

function screen_map:ensure_encyclopedia_view()
	if self.encyclopedia then
		return self.encyclopedia
	end

	local encyclopedia = EncyclopediaView:new(self.sw, self.sh)
	encyclopedia.pos = v(-self.sw * 0.1, -self.sh * 0.1)
	self.window:add_child(encyclopedia)
	self.encyclopedia = encyclopedia

	return encyclopedia
end

function screen_map:ensure_hero_room_view()
	if self.hero_room then
		return self.hero_room
	end

	local ctx = {
		ref_h = self.ref_h
	}

	function ctx.cjk(default, zh, ja, kr)
		return i18n.cjk(i18n, default, zh, ja, kr)
	end

	local tt = kui_db:get_table("hero_room_view", ctx)
	local hero_room = HeroRoomViewKR1:new_from_table(tt)
	hero_room.pos = v((self.sw - hero_room.size.x * hero_room.scale.x) / 2, (self.sh - hero_room.size.y * hero_room.scale.y) / 2)
	self.window:add_child(hero_room)
	self.hero_room = hero_room

	return hero_room
end

function screen_map:ensure_spell_view()
	if self.spell_view then
		return self.spell_view
	end

	local ctx = {
		ref_h = self.ref_h
	}

	function ctx.cjk(default, zh, ja, kr)
		return i18n.cjk(i18n, default, zh, ja, kr)
	end

	-- 复用英雄殿堂的布局和 heroroom_bg，只是把内容换成法术
	local tt = kui_db:get_table("spell_select_view", ctx)
	local spell_view = SpellSelectView:new_from_table(tt)
	local back = spell_view:get_child_by_id("back")
	local back_w, back_h = back.size.x, back.size.y
	local s = math.min(1.35, self.sw * 0.94 / back_w, self.sh * 0.94 / back_h)

	spell_view.scale = v(s, s)
	spell_view.pos = v((self.sw - spell_view.size.x * s) / 2, (self.sh - spell_view.size.y * s) / 2)

	self.window:add_child(spell_view)
	self.spell_view = spell_view

	return spell_view
end

function screen_map:refresh_spell_button_state()
	if not self.spell_button then
		return
	end

	self.spell_button:set_spell(SPELLS:get_selected())
end

function screen_map:ensure_option_panel()
	if self.option_panel then
		return self.option_panel
	end

	local option_panel = OptionsView:new(self.sw, self.sh)
	option_panel.pos = v(0, 0)
	self.window:add_child(option_panel)
	self.option_panel = option_panel

	return option_panel
end

function screen_map:ensure_config_panel_view()
	if self.config_panel_view then
		return self.config_panel_view
	end

	local config_panel_view = ConfigPanelView:new(self.sw, self.sh, self.numeric_keyboard, self.window)
	config_panel_view.pos = v(0, 0)
	self.window:add_child(config_panel_view)
	self.config_panel_view = config_panel_view

	return config_panel_view
end

function screen_map:ensure_criket_panel_view()
	if self.criket_panel_view then
		return self.criket_panel_view
	end

	local criket_panel_view = CriketPanelView:new(self.sw, self.sh, self.numeric_keyboard, self.window)
	criket_panel_view.pos = v(0, 0)
	self.window:add_child(criket_panel_view)
	self.criket_panel_view = criket_panel_view

	return criket_panel_view
end

function screen_map:ensure_keyset_panel_view()
	if self.keyset_panel_view then
		return self.keyset_panel_view
	end

	local keyset_panel_view = KeysetPanelView:new(self.sw, self.sh, self.numeric_keyboard, self.window)
	self.window:add_child(keyset_panel_view)
	self.keyset_panel_view = keyset_panel_view

	return keyset_panel_view
end

function screen_map:ensure_ui_settings_panel_view()
	if self.ui_settings_panel_view then
		return self.ui_settings_panel_view
	end

	local ui_settings_panel_view = UISettingsPanelView:new(self.sw, self.sh, self.numeric_keyboard, self.window)
	self.window:add_child(ui_settings_panel_view)
	self.ui_settings_panel_view = ui_settings_panel_view

	return ui_settings_panel_view
end

function screen_map:ensure_launch_options_panel_view()
	if self.launch_options_panel_view then
		return self.launch_options_panel_view
	end

	local launch_options_panel_view = LaunchOptionsPanelView:new(self.sw, self.sh, self.numeric_keyboard, self.window)
	self.window:add_child(launch_options_panel_view)
	self.launch_options_panel_view = launch_options_panel_view

	return launch_options_panel_view
end

function screen_map:ensure_plugin_manager_view()
	-- if IS_ANDROID then
	-- 	return nil
	-- end

	if self.plugin_manager_view then
		return self.plugin_manager_view
	end

	local plugin_manager_view = PluginManagerView:new(self.sw, self.sh, self.numeric_keyboard, self.window)
	self.window:add_child(plugin_manager_view)
	self.plugin_manager_view = plugin_manager_view
	-- 应用插件修改后立即刷新自制关卡列表（热加载/热卸载即时反映，无需切换标签页）
	plugin_manager_view.on_applied = function()
		self:refresh_custom_map_view()
	end

	return plugin_manager_view
end

function screen_map:ensure_changelog_view()
	if self.changelog_view then
		return self.changelog_view
	end

	local changelog_view = ChangelogView:new(self.sw, self.sh)
	changelog_view.pos = v(0, 0)
	self.window:add_child(changelog_view)
	self.changelog_view = changelog_view

	return changelog_view
end

function screen_map:destroy()
	self._custom_maps = nil
	self._custom_maps_sig = nil
	self._custom_progress = nil
	self._custom_map_view = nil
	self._custom_level_select = nil

	for sn, fn in pairs(self.signal_handlers) do
		signal.remove(sn, fn)
	end

	timer:clear()

	self.window.timer = nil

	self.window:destroy()

	self.window = nil

	SU.remove_references(self, KView)
end

function screen_map:update(dt)
	self.window:update(dt)
	timer:update(dt)

	self.stime = self.stime + dt * 10

	if not self.upgrade_star.hidden then
		self.upgrade_star.scale = v(math.sin(self.stime) * 0.05 + 0.8, math.sin(self.stime) * 0.05 + 0.8)
	end

	if self.upgradeTip then
		self.upgradeTip.scale = v(math.sin(self.stime * 0.5) * 0.02 + 0.98, math.sin(self.stime * 0.5) * 0.02 + 0.98)
	end

	if self.heroTip then
		self.heroTip.scale = v(math.sin(self.stime * 0.5) * 0.02 + 0.98, math.sin(self.stime * 0.5) * 0.02 + 0.98)
	end

	return true
end

function screen_map:draw()
	self.window:draw()
end

function screen_map:change_generation(gen_id)
	if self.is_switching_map or self.gen_id == gen_id then
		return
	end

	S:queue("GUIButtonCommon")

	if gen_id == screen_map.CUSTOM_GEN then
		self.gen_id = screen_map.CUSTOM_GEN
		self.gen = GENS:get(self.gen_id)
		self.map_gen_id = "kr1"
		self.display_gen = GENS:get("kr1")
		self.upgrade_gen_id = self.gen_id
		self:resolve_upgrade_line()
		self.total_stars = UPGR:get_total_stars()
		self:refresh_upgrade_button_state()

		if self.u_button then
			self.u_button.label.text = screen_map:upgrade_line_title(UPGR.list_id)
		end

		queue_generation_music(self.gen_id)
		self.map_view.hidden = true
		self.map_counters.hidden = true
		self:ensure_custom_map_view()

		if self._cat_filter_btn then
			self._cat_filter_btn.hidden = false
		end

		return
	end

	local function reload_generation()
		self.gen_id = gen_id
		self.gen = GENS:get(gen_id)
		self.map_gen_id = gen_id
		self.display_gen = self.gen
		self.upgrade_gen_id = gen_id
		self.map_points = get_map_points(gen_id)
		self.unlock_data = {
			unlocked_levels = {}
		}

		local levels = self.user_data.levels[gen_id]

		U.unlock_next_levels_in_ranges(self.unlock_data, levels, self.gen.levels.ranges, self.gen.levels.main_campaign_last)
		self.total_stars = U.count_stars_for_gen(self.user_data, gen_id)
		self:resolve_upgrade_line()
		self:refresh_upgrade_button_state()

		if self.u_button then
			self.u_button.label.text = screen_map:upgrade_line_title(UPGR.list_id)
		end

		if self.map_tween_handle then
			timer:cancel(self.map_tween_handle)
			self.map_tween_handle = nil
		end

		if self.level_select and not self.level_select.hidden then
			self.level_select:hide()
		end

		local old_map_view = self.map_view
		local old_order = old_map_view and old_map_view:get_order() or 1
		local new_map_view = MapView:new(self.sw, self.sh, gen_id)

		self.window:add_child(new_map_view, old_order)

		if old_map_view then
			self.window:remove_child(old_map_view)
		end

		self.map_view = new_map_view
		self.map_counters.hidden = false
		wid("map_counters_stars").text = string.format("%s/%s", self.total_stars, self.display_gen.levels.max_stars)
		queue_generation_music(gen_id)
	end

	if self.gen_id == screen_map.CUSTOM_GEN then
		self._custom_map_view.hidden = true
		self.map_view.hidden = false

		if self._cat_filter_btn then
			self._cat_filter_btn.hidden = true
		end

		if self._cat_dropdown then
			self._cat_dropdown.hidden = true
		end

		self._cat_filter = "all"

		if self._cat_filter_btn then
			self._cat_filter_btn.label.text = _("CUSTOM_MAP_UI_ALL")
		end

		reload_generation()
	else
		if self._custom_map_view then
			self._custom_map_view.hidden = true
		end

		self.is_switching_map = true
		local scale_x = self.window.scale.x
		local scale_y = self.window.scale.y
		local small_scale_x = self.window.scale.x * 0.95
		local small_scale_y = self.window.scale.y * 0.95
		local large_scale_x = self.window.scale.x * 1.05
		local large_scale_y = self.window.scale.y * 1.05

		timer:tween(0.4, self.window, {
			alpha = 0,
			scale = {
				x = small_scale_x,
				y = small_scale_y
			}
		}, "out-quad", function()
			reload_generation()
			self.window.alpha = 0
			self.window.scale = v(large_scale_x, large_scale_y)

			-- TODO: 这里是一处 hack，目的是修复一个可能时 kr6/kr5 地图转 kr3 地图黑屏的bug。推测可能与 ExoView 的实现有关，这里暂时重置绘图颜色状态，在查明原因前做 workaround
			-- HACK BEGIN
			local r, g, b, a = G.getColor()
			G.setColor(1, 1, 1, 0)
			G.draw(G.newMesh(1, "triangles"))
			G.setColor(r, g, b, a)
			-- HACK END

			timer:tween(0.4, self.window, {
				alpha = 1,
				scale = {
					x = scale_x,
					y = scale_y
				}
			}, "in-quad", function()
				self.is_switching_map = false
			end)
		end)
	end
end

--- 刷新自制关卡列表视图：重新扫描并对比内容签名，
--- 插件热加载/热卸载导致列表变化时重建视图（保留原隐藏状态），无变化时不动；
--- 非插件地图世代下始终隐藏，避免切换世代时闪现自定义地图列表。
function screen_map:refresh_custom_map_view()
	local maps = SCU.scan_maps()
	if self._custom_map_view and self._custom_maps_sig == custom_maps_signature(maps) then
		if self.gen_id ~= screen_map.CUSTOM_GEN then
			self._custom_map_view.hidden = true
		end
		return
	end
	local was_hidden = self._custom_map_view and self._custom_map_view.hidden
	if self._custom_map_view then
		self.window:remove_child(self._custom_map_view)
		self._custom_map_view = nil
	end
	self._custom_maps = maps
	self._custom_maps_sig = custom_maps_signature(maps)

	local content_w = self.sw - 40
	local list_view = SCU.CustomMapListView:new(V.v(content_w, self.sh - 8), maps, function(map)
		self:show_custom_level_select(map)
	end)
	list_view.pos = v(20, 8)
	list_view.blocks_map_input = true
	self.window:add_child(list_view, 1)
	self._custom_map_view = list_view
	if was_hidden or self.gen_id ~= screen_map.CUSTOM_GEN then
		self._custom_map_view.hidden = true
	end
end

function screen_map:ensure_custom_map_view()
	if not self._custom_progress then
		self._custom_progress = SCU.load_progress()
	end
	self:refresh_custom_map_view()
	self._custom_map_view.hidden = false
end

function screen_map:show_custom_level_select(map)
	if self._custom_level_select then
		self.window:remove_child(self._custom_level_select)
	end

	local progress = self._custom_progress and self._custom_progress.maps[map.entry] or {}
	local ls = SCU.CustomLevelSelectView:new(self.sw, self.sh, map, function(outcome)
		local user_data = storage:load_slot()
		user_data.last_generation = screen_map.CUSTOM_GEN
		storage:save_slot(user_data, nil, true)
		self.done_callback(outcome)
	end, progress)
	self.window:add_child(ls)
	self._custom_level_select = ls
	ls:show()
end

function screen_map:keypressed(key, isrepeat)
	local function hide_others()
		if self.level_select and not self.level_select.hidden then
			self.level_select:hide()

			return true
		elseif self.hero_room and not self.hero_room.hidden then
			self.hero_room:hide()

			return true
		elseif self.upgrades and not self.upgrades.hidden then
			self.upgrades:hide()

			return true
		elseif self.encyclopedia and not self.encyclopedia.hidden then
			self.encyclopedia:hide()

			return true
		elseif not self.difficulty_view.hidden then
			-- block empty
			return true
		elseif self.option_panel and not self.option_panel.hidden then
			self.option_panel:hide()

			return true
		elseif self.config_panel_view and not self.config_panel_view.hidden then
			self.config_panel_view:hide()

			return true
		elseif self.criket_panel_view and not self.criket_panel_view.hidden then
			self.criket_panel_view:hide()

			return true
		elseif self.keyset_panel_view and not self.keyset_panel_view.hidden then
			self.keyset_panel_view:hide()

			return true
		elseif self.launch_options_panel_view and not self.launch_options_panel_view.hidden then
			self.launch_options_panel_view:hide()

			return true
		elseif self.ui_settings_panel_view and not self.ui_settings_panel_view.hidden then
			self.ui_settings_panel_view:hide()

			return true
		-- end
		-- if not IS_ANDROID then
		elseif self.plugin_manager_view and not self.plugin_manager_view.hidden then
			self.plugin_manager_view:hide()

			return true
		elseif self.changelog_view and not self.changelog_view.hidden then
			self.changelog_view:hide()

			return true
		elseif self._custom_level_select and not self._custom_level_select.hidden then
			self._custom_level_select:hide()

			return true
		end
		-- end

		return false
	end

	if key == "escape" then
		if not hide_others() then
			self:ensure_option_panel():show()
		end
	end

	if key == "tab" and self.hero_room and not self.hero_room.hidden then
		self.hero_room:tab_focus()
		return
	end

	if self.window.responder then
		-- 输入权转交
		self.window.responder:on_keypressed(key, isrepeat)
		return
	end

	if key == "f1" then
		hide_others()
		self:ensure_config_panel_view():show()
	elseif key == "f2" then
		hide_others()
		self:ensure_criket_panel_view():show()
	-- elseif key == "f3" and not IS_ANDROID then
	elseif key == "f3" then
		hide_others()
		self:ensure_plugin_manager_view():show()
	elseif key == "f4" then
		hide_others()
		self:ensure_ui_settings_panel_view():show()
	elseif main.params.atlas_manager_on and key == "f12" then
		self.done_callback({
			next_item_name = "atlas_manager"
		})
	elseif key == "1" then
		if self.gen_id ~= "kr1" then
			hide_others()
			self:change_generation("kr1")
		end
	elseif key == "2" then
		if self.gen_id ~= "kr2" then
			hide_others()
			self:change_generation("kr2")
		end
	elseif key == "3" then
		if self.gen_id ~= "kr3" then
			hide_others()
			self:change_generation("kr3")
		end
	elseif key == "4" then
		if self.gen_id ~= "kr4" then
			hide_others()
			self:change_generation("kr4")
		end
	elseif key == "5" then
		if self.gen_id ~= "kr5" then
			hide_others()
			self:change_generation("kr5")
		end
	elseif key == "6" then
		if self.gen_id ~= "kr6" then
			hide_others()
			self:change_generation("kr6")
		end
	elseif key == "k" then
		hide_others()
		self:ensure_keyset_panel_view():show()
	elseif key == "l" then
		hide_others()
		self:ensure_launch_options_panel_view():show()
	elseif key == "w" then
		if self.map_view.pos.y ~= 0 then
			if self.map_tween_handle then
				timer:cancel(self.map_tween_handle)
			end
			self.map_view.scrolling_dir = 0
			self.map_tween_handle = timer:tween(0.6, self.map_view.pos, {
				y = 0
			}, "out-quad")
		end
	elseif key == "a" then
		if self.map_view.pos.x ~= 0 then
			if self.map_tween_handle then
				timer:cancel(self.map_tween_handle)
			end
			self.map_view.scrolling_dir = 0
			self.map_tween_handle = timer:tween(0.6, self.map_view.pos, {
				x = 0
			}, "out-quad")
		end
	elseif key == "s" then
		local target_y = self.map_view.screen_h - self.map_view.size.y
		if self.map_view.pos.y ~= target_y then
			if self.map_tween_handle then
				timer:cancel(self.map_tween_handle)
			end
			self.map_view.scrolling_dir = 0
			local target_y = self.map_view.screen_h - self.map_view.size.y
			self.map_tween_handle = timer:tween(0.6, self.map_view.pos, {
				y = target_y
			}, "out-quad")
		end
	elseif key == "d" then
		local target_x = self.map_view.screen_w - self.map_view.size.x
		if self.map_view.pos.x ~= target_x then
			if self.map_tween_handle then
				timer:cancel(self.map_tween_handle)
			end
			self.map_view.scrolling_dir = 0
			local target_x = self.map_view.screen_w - self.map_view.size.x
			self.map_tween_handle = timer:tween(0.6, self.map_view.pos, {
				x = target_x
			}, "out-quad")
		end
	end

	if DEBUG_MAP_ANI_EDITOR and self.SEL_ANI then
		local inc = 1

		if love.keyboard.isDown("lshift") then
			inc = 20
		end

		local ctrl = love.keyboard.isDown("lctrl")
		local av = self.SEL_ANI

		if ctrl then
			if key == "up" then
				if not av.scale then
					av.scale = V.v(1, 1)
				end

				av.scale.x = av.scale.x + 0.1
				av.scale.y = av.scale.y + 0.1
			elseif key == "down" then
				if not av.scale then
					av.scale = V.v(1, 1)
				end

				av.scale.x = av.scale.x - 0.1
				av.scale.y = av.scale.y - 0.1
			end
		elseif key == "up" then
			av.pos.y = av.pos.y - inc
		elseif key == "down" then
			av.pos.y = av.pos.y + inc
		elseif key == "right" then
			av.pos.x = av.pos.x + inc
		elseif key == "left" then
			av.pos.x = av.pos.x - inc
		end

		if key == "h" then
			av.hidden = not av.hidden
		end

		if key == "c" then
			if not av.colors.background then
				av.colors.background = {200, 200, 200, 100}
			else
				av.colors.background = nil
			end
		end

		if key == "space" or key == "return" then
			if not self.SEL_LIST then
				self.SEL_LIST = {}
			end

			self.SEL_LIST[av.id] = {
				pos = av.pos,
				scale = av.scale
			}

			local out = "---------------------------\n"

			for iid, iv in pairs(self.SEL_LIST) do
				out = out .. string.format("%s = { pos=v(%s,%s), scale=v(%s,%s)\n", iid, iv.pos.x, iv.pos.y, iv.scale.x, iv.scale.y)
			end

			out = out .. "---------------------------\n"

			log.debug("\n%s\n", out)
		end
	end

	if DEBUG_MAP_KEYS then
		if not self._test_unlocked_level then
			self._test_unlocked_level = #self.user_data.levels
		end

		local function reset_unlock_data()
			self.unlock_data = {}
			self.unlock_data.unlocked_levels = {}
		end

		if isrepeat then
			return
		end

		if self.map_view.show_flags_in_progress then
			log.debug("show_flags in progress... it will look ugly!")
		end

		if key == "r" then
			self.map_view:clear_flags()

			self.user_data.levels = {{}}

			reset_unlock_data()

			self._test_unlocked_level = 1

			self.map_view:show_flags()
		-- elseif key == "n" then
		--     local cur = self._test_unlocked_level
		--     self.map_view:clear_flags()
		--     reset_unlock_data()
		--     self.user_data.levels[cur] = {
		--         2,
		--         stars = 1
		--     }
		--     self.unlock_data.show_stars_level = cur
		--     self.unlock_data.star_count_before = 0
		--     U.unlock_next_levels_in_ranges(self.unlock_data, self.user_data.levels, GS)
		--     log.debug("test unlock level: %s", tul)
		--     self._test_unlocked_level = nex
		--     self.map_view:show_flags()
		end

		if self._test_unlocked_level > 1 then
			if key == "s" then
				self.map_view:clear_flags()
				reset_unlock_data()

				local lvl = self._test_unlocked_level - 1

				self.unlock_data.show_stars_level = lvl
				self.unlock_data.star_count_before = screen_map.user_data.levels[lvl].stars
				self.user_data.levels[lvl].stars = km.clamp(1, 3, screen_map.user_data.levels[lvl].stars + 1)

				self.map_view:show_flags()
			elseif key == "h" then
				self.map_view:clear_flags()
				reset_unlock_data()

				local lvl = self._test_unlocked_level - 1

				self.user_data.levels[lvl][2] = 2
				self.unlock_data.heroic_level = lvl

				self.map_view:show_flags()
			elseif key == "i" then
				self.map_view:clear_flags()
				reset_unlock_data()

				local lvl = self._test_unlocked_level - 1

				self.unlock_data.iron_level = lvl
				self.user_data.levels[lvl][3] = 2

				self.map_view:show_flags()
			end
		end
	end
end

function screen_map:wheelmoved(x, y)
	self.window:wheelmoved(x, y)

	if IS_ANDROID or should_block_map_scroll(self) or self.window.responder or not self.map_view then
		return
	end

	if self.map_tween_handle then
		timer:cancel(self.map_tween_handle)
		self.map_tween_handle = nil
	end

	self.map_view.scrolling_dir = 0

	local step = 90
	local dx = x
	local dy = y

	if (love.keyboard.isDown("lshift") or love.keyboard.isDown("rshift")) and dx == 0 then
		dx = dy
		dy = 0
	end

	if dy ~= 0 then
		local min_y = self.map_view.screen_h - self.map_view.size.y
		self.map_view.pos.y = km.clamp(min_y, 0, self.map_view.pos.y + dy * step)
	end

	if dx ~= 0 then
		local min_x = self.map_view.screen_w - self.map_view.size.x
		self.map_view.pos.x = km.clamp(min_x, 0, self.map_view.pos.x - dx * step)
	end
end

function screen_map:keyreleased(key)
	return
end

function screen_map:mousepressed(x, y, button)
	self.window:mousepressed(x, y, button)
end

function screen_map:mousereleased(x, y, button)
	self.window:mousereleased(x, y, button)
end

-- 处理移动端的触摸事件：单指跟手滚动、双指捏合缩放
if IS_ANDROID then
	local touch_last_y = 0
	local touch_last_x = 0
	local touch_scrolling = false
	local touch_total_delta_y = 0
	local touch_total_delta_x = 0
	local TOUCH_SCROLL_THRESHOLD = 15 -- 滑动阈值，像素
	local TOUCH_SCROLL_SENSITIVITY = 2.25 -- 灵敏度系数，0.5~1.0之间
	local active_touches = {} -- id -> {x=, y=}
	local pinch_active = false
	local pinch_last_dist = 0

	-- 打开其它界面（或地图被隐藏）时，触摸事件不得透传到地图
	local function should_block_map_touch(this)
		return should_block_map_scroll(this) or this.window.responder ~= nil
	end

	local function sorted_touch_ids()
		local ids = {}

		for id in pairs(active_touches) do
			ids[#ids + 1] = id
		end

		return ids
	end

	-- 单指平移基准重置到指定触摸点，避免手里多根手指状态切换时跳变
	local function reset_pan_from(id)
		local t = active_touches[id]

		if t then
			touch_last_x, touch_last_y = t.x, t.y
			touch_total_delta_x, touch_total_delta_y = 0, 0
			touch_scrolling = true
		else
			touch_scrolling = false
		end
	end

	-- 屏幕坐标转窗口局部坐标（map_view.pos 所在坐标系）
	local function screen_to_window(this, sx, sy)
		local win = this.window

		return (sx - win.origin.x) / win.scale.x, (sy - win.origin.y) / win.scale.y
	end

	function screen_map:touchpressed(id, x, y, dx, dy, pressure)
		self.window:touchpressed(id, x, y, dx, dy, pressure)

		if should_block_map_touch(self) then
			active_touches = {}
			touch_scrolling = false
			pinch_active = false
			return
		end

		active_touches[id] = {
			x = x,
			y = y
		}

		local ids = sorted_touch_ids()

		if #ids >= 2 then
			-- 双指按下：进入缩放模式，禁止单指平移抢占
			local t1 = active_touches[ids[1]]
			local t2 = active_touches[ids[2]]

			pinch_active = true
			touch_scrolling = false
			pinch_last_dist = math.sqrt((t1.x - t2.x) ^ 2 + (t1.y - t2.y) ^ 2)
		else
			pinch_active = false
			reset_pan_from(id)
		end
	end

	function screen_map:touchmoved(id, x, y, dx, dy, pressure)
		self.window:touchmoved(id, x, y, dx, dy, pressure)

		if should_block_map_touch(self) then
			active_touches = {}
			touch_scrolling = false
			pinch_active = false
			return
		end

		if not active_touches[id] then
			return
		end

		active_touches[id].x = x
		active_touches[id].y = y

		if pinch_active then
			local ids = sorted_touch_ids()

			if #ids < 2 then
				pinch_active = false
				return
			end

			local t1 = active_touches[ids[1]]
			local t2 = active_touches[ids[2]]
			local dist = math.sqrt((t1.x - t2.x) ^ 2 + (t1.y - t2.y) ^ 2)

			if pinch_last_dist > 0 and dist > 0 and self.map_view then
				local cx = (t1.x + t2.x) * 0.5
				local cy = (t1.y + t2.y) * 0.5
				local wx, wy = screen_to_window(self, cx, cy)

				self.map_view:zoom_by(dist / pinch_last_dist, wx, wy)
			end

			pinch_last_dist = dist

			return
		end

		if touch_scrolling and self.map_view then
			-- 平移位移随缩放倍数放大，保证放大后拖拽同样距离能移动同样的地图内容比例
			local pan_zoom = self.map_view.zoom or 1
			local delta_y = y - touch_last_y

			touch_last_y = y
			touch_total_delta_y = touch_total_delta_y + math.abs(delta_y)

			if touch_total_delta_y > TOUCH_SCROLL_THRESHOLD then
				-- 只有累计滑动超过阈值才开始移动地图
				local move_y = delta_y * TOUCH_SCROLL_SENSITIVITY * pan_zoom
				local new_y = self.map_view.pos.y + move_y
				local min_y = self.map_view.screen_h - self.map_view.size.y

				if new_y < min_y then
					new_y = min_y
				end
				if new_y > 0 then
					new_y = 0
				end

				self.map_view.pos.y = new_y
			end

			local delta_x = x - touch_last_x

			touch_last_x = x
			touch_total_delta_x = touch_total_delta_x + math.abs(delta_x)

			if touch_total_delta_x > TOUCH_SCROLL_THRESHOLD then
				local move_x = delta_x * TOUCH_SCROLL_SENSITIVITY * pan_zoom
				local new_x = self.map_view.pos.x + move_x
				local min_x = self.map_view.screen_w - self.map_view.size.x

				if new_x < min_x then
					new_x = min_x
				end
				if new_x > 0 then
					new_x = 0
				end

				self.map_view.pos.x = new_x
			end
		end
	end

	function screen_map:touchreleased(id, x, y, dx, dy, pressure)
		self.window:touchreleased(id, x, y, dx, dy, pressure)

		active_touches[id] = nil

		local ids = sorted_touch_ids()

		if #ids >= 2 then
			-- 仍有双指：维持缩放
			pinch_active = true
		elseif #ids == 1 then
			-- 松开一根手指后回退到单指平移，避免位置跳变
			pinch_active = false

			if should_block_map_touch(self) then
				touch_scrolling = false
			else
				reset_pan_from(ids[1])
			end
		else
			pinch_active = false
			touch_scrolling = false
		end
	end
end

function screen_map:textinput(t)
	self.window:textinput(t)
end

function screen_map:start_level(level_idx, level_mode)
	local user_data = storage:load_slot()
	user_data.last_generation = self.gen_id
	storage:save_slot(user_data, nil, true)
	self.done_callback({
		next_item_name = "game",
		gen_id = self.gen_id,
		level_idx = level_idx,
		level_mode = level_mode,
		level_difficulty = self.user_data.difficulty
	})
end

MapView = class("MapView", KImageView)

function MapView:initialize(screen_w, screen_h, gen_id)
	self.gen_id = gen_id
	self.gen = GENS:get(gen_id)

	KImageView.initialize(self, self.gen.map.background)

	self.screen_w = screen_w
	self.screen_h = screen_h

	-- 尺寸适配，占满屏幕
	local scale = math.max(self.screen_w / self.size.x, self.screen_h / self.size.y)
	self.scale = v(scale, scale)
	self.size = v(self.size.x * self.scale.x, self.size.y * self.scale.y)
	-- 缩放支持：base_scale 为铺满屏幕的基准缩放，zoom 为用户缩放倍数
	self.base_scale = scale
	self.natural_size = v(self.size.x / scale, self.size.y / scale)
	self.zoom = 1
	self.min_zoom = 1
	self.max_zoom = 3
	self.stime = 0
	self.max_scroll_speed = 350
	self.scrolling_dir = 0
	self.ma_under_layer = KView:new(V.v(screen_w, screen_h))
	self.ma_under_layer.propagate_on_click = true
	self.ma_under_layer.propagate_on_down = true
	self.ma_under_layer.propagate_on_up = true

	self:add_child(self.ma_under_layer)

	self.points_layer = KView:new(V.v(screen_w, screen_h))
	self.points_layer.propagate_on_click = true
	self.points_layer.propagate_on_down = true
	self.points_layer.propagate_on_up = true

	self:add_child(self.points_layer)

	self.ma_mid_layer = KView:new(V.v(screen_w, screen_h))
	self.ma_mid_layer.propagate_on_click = true
	self.ma_mid_layer.propagate_on_down = true
	self.ma_mid_layer.propagate_on_up = true

	self:add_child(self.ma_mid_layer)

	self.flags_layer = KView:new(V.v(screen_w, screen_h))
	self.flags_layer.propagate_on_click = true
	self.flags_layer.propagate_on_down = true
	self.flags_layer.propagate_on_up = true

	self:add_child(self.flags_layer)

	self.ma_over_layer = KView:new(V.v(screen_w, screen_h))
	self.ma_over_layer.propagate_on_click = true
	self.ma_over_layer.propagate_on_down = true
	self.ma_over_layer.propagate_on_up = true

	self:add_child(self.ma_over_layer)

	local levels = screen_map.user_data.levels[gen_id]
	local last_flag_idx = screen_map.unlock_data.new_level or #(levels or {})
	local last_flag = screen_map.map_points.flags[last_flag_idx]

	if last_flag and last_flag.pos then
		local vl, vr = -1 * self.pos.x, -1 * self.pos.x + self.screen_w

		if vl > last_flag.pos.x or vr < last_flag.pos.x then
			self.pos.x = -(last_flag.pos.x - self.screen_w / 2)
			self.pos.x = km.clamp(self.screen_w - self.size.x, 0, self.pos.x)
		end
	end

	self:load_map_animations(self.gen)
	self:apply_map_progress()
	self:show_flags(self.gen)
	self.pos.y = (self.screen_h - self.size.y) * 0.5
end

--- 将地图位置限制在可视范围内
function MapView:clamp_pos()
	if self.size.x <= self.screen_w then
		self.pos.x = (self.screen_w - self.size.x) * 0.5
	else
		self.pos.x = km.clamp(self.screen_w - self.size.x, 0, self.pos.x)
	end

	if self.size.y <= self.screen_h then
		self.pos.y = (self.screen_h - self.size.y) * 0.5
	else
		self.pos.y = km.clamp(self.screen_h - self.size.y, 0, self.pos.y)
	end
end

--- 以窗口局部坐标 (px, py) 为锚点缩放地图，保证锚点下方的地图内容不移动
---@param zoom number 目标缩放倍数
---@param px number 锚点窗口局部 X
---@param py number 锚点窗口局部 Y
function MapView:set_zoom(zoom, px, py)
	zoom = km.clamp(self.min_zoom, self.max_zoom, zoom)

	if zoom == self.zoom then
		return
	end

	local old_scale = self.base_scale * self.zoom
	local new_scale = self.base_scale * zoom
	local lx = (px - self.pos.x) / old_scale
	local ly = (py - self.pos.y) / old_scale

	self.zoom = zoom
	self.scale.x, self.scale.y = new_scale, new_scale
	self.size.x, self.size.y = self.natural_size.x * new_scale, self.natural_size.y * new_scale
	self.pos.x, self.pos.y = px - lx * new_scale, py - ly * new_scale

	self:clamp_pos()
end

function MapView:zoom_by(factor, px, py)
	self:set_zoom(self.zoom * factor, px, py)
end

function MapView:load_map_animations(gen)
	local anis = gen.map.animations or {}

	for _, o in pairs(anis) do
		anis[o.id] = o
	end

	for i = 1, #anis do
		local val = anis[i]
		local ani

		if val.template then
			ani = table.deepmerge(anis[val.template], val, true)
		else
			ani = table.deepclone(val)
		end

		if ani.pos_list then
			ani.pos = ani.pos_list[1]
		end

		if ani.scale_list then
			ani.scale = ani.scale_list[1]
		end

		ani.animation = ani.animation or ani.idle_animation

		local av

		if ani.fns then
			local v
			local animation = ani.animations and ani.animations.default or ani.animation

			if animation and animation.prefix and animation.from then
				local f1 = string.format("%s_%04d", animation.prefix, animation.from)

				v = KImageView:new(f1)
			end

			v = v or KView:new()
			v.pos = V.vclone(ani.pos)
			v.anchor = ani.anchor and V.vclone(ani.anchor) or V.v(v.size.x / 2, v.size.y / 2)
			v.loop = ani.loop

			if ani.fns then
				for fk, fn in pairs(ani.fns) do
					v[fk] = fn
				end
			end

			v.ctx = {
				screen_map = screen_map,
				timer = timer,
				data = ani
			}
			av = v
		elseif ani.exo_name then
			av = ExoView:new(ani.exo_name, ani.exo_animation or "loop", ani.exo_scale_factor, ani.exo_class == "GGExoOverseer")
			av.pos = ani.pos and V.vclone(ani.pos) or v(0, 0)
			av.anchor = ani.anchor and V.vclone(ani.anchor) or v(0, 0)
			av.r = ani.r or av.r
			av.loop = ani.loop

			if ani.scale then
				av.scale = V.vclone(ani.scale)
			end

			local transform = gen.map.animation_transform

			if transform then
				local sx = transform.scale and transform.scale.x or 1
				local sy = transform.scale and transform.scale.y or 1
				local ox = transform.offset and transform.offset.x or 0
				local oy = transform.offset and transform.offset.y or 0

				av.pos = v(av.pos.x * sx + ox, av.pos.y * sy + oy)
				av.scale = v(av.scale.x * sx, av.scale.y * sy)
			end
		elseif ani.pos or ani.path or ani.move then
			local f1 = string.format("%s_%04d", ani.animation.prefix, ani.animation.from)

			av = KImageView:new(f1)
			av.anchor = v(av.size.x / 2, av.size.y / 2)

			if ani.scale then
				av.scale = ani.scale
			end

			if ani.pos then
				av.pos = ani.pos
			elseif ani.path then
				av.path = ani.path
				av.pos = ani.path[1]
			end
		else
			av = KView:new(V.v(self.screen_w, self.screen_h))
		end

		av.id = ani.id
		av.alpha = ani.alpha or 1

		if not ani.exo_name then
			av.animation = ani.animation
		end

		if ani.hidden ~= nil then
			av.hidden = ani.hidden
		end

		if ani.ts ~= nil then
			av.ts = ani.ts
		end

		if ani.fns then
			if av.prepare then
				av:prepare()
			end
		elseif ani.exo_name then
		-- exo 自己推进动画
		elseif ani.path then
			av.loop = ani.loop
			av.path_idx = 1
			av.hidden = true

			if ani.wait then
				av.every_min = ani.wait[1]
				av.every_max = ani.wait[2]
			end

			timer:after(av.every_min and math.random(av.every_min, av.every_max) or 0.03333333333333333, function(func)
				if av.path_idx == 1 then
					av.hidden = false
					av.ts = 0
				end

				if av.path_idx > #av.path then
					av.hidden = true
					av.path_idx = 1
					av.ts = 0

					timer:after(av.every_min and math.random(av.every_min, av.every_max) or 0.03333333333333333, func)
				else
					av.pos = av.path[av.path_idx]
					av.path_idx = av.path_idx + 1

					timer:after(0.03333333333333333, func)
				end
			end)
		elseif ani.move then
			av.move = ani.move
			av.loop = ani.loop
			av.pingpong = ani.pingpong
			av.random_start = ani.random_start

			if ani.wait then
				av.every_min = ani.wait[1]
				av.every_max = ani.wait[2]
			end

			if not av.move.permanent then
				av.hidden = true
			end

			local function move_func()
				timer:after(av.every_min and math.random(av.every_min, av.every_max) or 0.03333333333333333, function(func)
					av.ts = 0

					if not av.move.permanent then
						av.hidden = false
					end

					local m = av.move
					local move_time = m.time

					av.pos.x, av.pos.y = m.from.x, m.from.y

					local params = {
						pos = {
							x = m.to.x,
							y = m.to.y
						}
					}

					timer:tween(move_time, av, params, m.interp, function(func2)
						if not av.move.permanent then
							av.hidden = true
						end

						if av.move.pingpong then
							local v = av.move.to

							av.move.to = av.move.from
							av.move.from = v
						end

						timer:after(av.every_min and math.random(av.every_min, av.every_max) or 0.03333333333333333, func)
					end)
				end)
			end

			if av.random_start then
				av.ts = 0

				local m = av.move

				av.pos.x, av.pos.y = math.random(m.from.x, m.to.x), math.random(m.from.y, m.to.y)

				local move_time = m.time * math.abs(m.to.x - av.pos.x) / math.abs(m.to.x - m.from.x)

				if not av.move.permanent then
					av.hidden = false
				end

				log.paranoid(" RANDOM_START (%s): %s,%s to %s,%s in %s", av.id, av.pos.x, av.pos.y, m.to.x, m.to.y, move_time)
				timer:tween(move_time, av, {
					pos = {
						x = m.to.x,
						y = m.to.y
					}
				}, m.interp, move_func)
			else
				move_func()
			end
		elseif ani.toggle then
			av.every_min = ani.every_min or ani.wait[1]
			av.every_max = ani.every_max or ani.wait[2]
			av.hidden = math.random() > 0.5

			timer:after(math.random(av.every_min, av.every_max), function(func)
				av.hidden = not av.hidden

				timer:after(math.random(av.every_min, av.every_max), func)
			end)
		elseif ani.loop then
			av.loop = ani.loop
			av.ts = math.random(av.animation.from, av.animation.to) / 30
		else
			av.ts = ani.animation.to / 30
			av.every_min = ani.every_min or ani.wait[1]
			av.every_max = ani.every_max or ani.wait[2]

			if ani.idle_animation then
				av.loop = true
			end

			local w = math.random(av.every_min, av.every_max)

			if ani.idle_animation then
				local a = ani.idle_animation
				local a_len = (a.to - a.from + 1) / 30

				w = math.ceil(w / a_len) * a_len
			end

			timer:after(w, function(func)
				if ani.pos_list then
					local idx = math.random(1, #ani.pos_list)

					av.pos = ani.pos_list[idx]

					if ani.scale_list then
						av.scale = ani.scale_list[idx]
					end
				end

				if ani.action_animation then
					av.animation = ani.action_animation
				end

				av.ts = 0
				av.loop = false

				local dur = (av.animation.to - av.animation.from + 1) / 30
				local w2 = math.random(av.every_min, av.every_max)

				if ani.idle_animation then
					timer:after(dur, function()
						av.animation = ani.idle_animation
						av.ts = 0
						av.loop = true
					end)

					local a = ani.idle_animation
					local a_len = (a.to - a.from + 1) / 30

					w2 = math.ceil(w2 / a_len) * a_len
				end

				timer:after(dur + w2, func)
			end)
		end

		if ani.layer == 1 then
			self.ma_under_layer:add_child(av)
		elseif ani.layer == 2 then
			self.ma_mid_layer:add_child(av)
		elseif ani.layer == 3 then
			self.ma_over_layer:add_child(av)
		else
			log.error("animation layer %s does not exist", ani.layer)
		end

		if DEBUG_MAP_ANI_EDITOR then
			function av.on_click(this)
				screen_map.SEL_ANI = this

				log.debug("sel ani: %s", this.id)
			end
		else
			av.propagate_on_click = true
			av.propagate_on_down = true
			av.propagate_on_up = true
		end
	end
end

--- 当前世代某关是否已解锁（存在存档条目）。
---@param local_idx number
---@return boolean
function MapView:level_unlocked(local_idx)
	local levels = screen_map.user_data.levels[self.gen.name]
	local level = levels and levels[local_idx]

	return level ~= nil
end

--- 当前世代某关是否已通关（战役模式有记录）。
---@param local_idx number
---@return boolean
function MapView:level_completed(local_idx)
	local levels = screen_map.user_data.levels[self.gen.name]
	local level = levels and levels[local_idx]
	local value = level and level[GAME_MODE_CAMPAIGN]

	return value ~= nil and value >= 1
end

--- 本次返回地图时刚解锁的关卡（local 编号）。
---@return number|nil
function MapView:new_level()
	local unlock_data = screen_map.unlock_data

	return unlock_data and unlock_data.new_level
end

--- 地图进度通用能力：按 id 操作地图动画，供各世代 map_progress 使用。
---@param id string
---@return table|nil
function MapView:map_exo(id)
	return self:ci(id)
end

---@param id string
---@param hidden boolean
function MapView:hide_exo(id, hidden)
	local view = self:ci(id)

	if view then
		view.hidden = hidden
	end
end

---@param id string
---@param animation string
---@param loop boolean|nil
function MapView:play_exo(id, animation, loop)
	local view = self:ci(id)

	if view then
		view.exo_animation = animation
		view.ts = 0

		if loop ~= nil then
			view.loop = loop
		end
	end
end

---@param id string
---@param animation string
---@param opts table|nil {next_animation=string, next_loop=boolean, on_finished=function}
function MapView:play_exo_once(id, animation, opts)
	local view = self:ci(id)

	if not view then
		return
	end

	opts = opts or {}
	view.exo_animation = animation
	view.ts = 0
	view.loop = false
	view.on_exo_finished = function(this)
		if opts.on_finished then
			opts.on_finished(this)
		end

		if opts.next_animation then
			this.exo_animation = opts.next_animation
			this.loop = opts.next_loop ~= false
			this.ts = 0
		end

		this.on_exo_finished = nil
	end
end

---@param seconds number
---@param fn function
function MapView:after(seconds, fn)
	timer:after(seconds, fn)
end

function MapView:apply_map_progress()
	local progress = self.gen.map.progress

	if progress then
		progress(self)
	end
end

function MapView:clear_flags()
	for _, f in pairs(self.flags) do
		self.flags_layer:remove_child(f)
	end

	for _, w in pairs(self.wings) do
		self.flags_layer:remove_child(w)
	end

	for _, pg in pairs(self.point_groups) do
		for _, p in pairs(pg) do
			self.points_layer:remove_child(p)
		end
	end

	for _, ld in pairs(self.level_decos) do
		ld.view.parent:remove_child(ld.view)
	end

	self.flags = {}
	self.wings = {}
	self.point_groups = {}
	self.level_decos = {}
end

function MapView:load_level_decos(gen)
	local layers = {self.ma_under_layer, self.ma_mid_layer, self.ma_over_layer}
	local out = {}
	local decos = gen.map.decos or {}

	for _, d in pairs(decos) do
		local v = KImageView:new(d.image)

		v.id = d.id
		v.pos = V.vclone(d.pos)
		v.anchor = d.anchor and V.vclone(d.anchor) or V.v(v.size.x / 2, v.size.y / 2)
		v.animations = d.animations
		v.loop = d.loop
		v.hidden = d.hidden
		v.hit_rect = d.hit_rect

		if d.fns then
			for fk, fn in pairs(d.fns) do
				v[fk] = fn
			end
		end

		layers[d.layer]:add_child(v)

		v.ctx = {
			screen_map = screen_map,
			map_view = self,
			timer = timer
		}

		if v.prepare then
			v.prepare(v)
		end

		if d.trigger_level then
			out[d.trigger_level] = {
				view = v
			}
		end

		if DEBUG_MAP_ANI_EDITOR then
			function v.on_click(this)
				screen_map.SEL_ANI = this

				log.debug("sel deco: %s", this.id)
			end
		end
	end

	return out
end

function MapView:show_flags(gen)
	self.flags = {}
	self.wings = {}
	self.point_groups = {}
	self.level_decos = self:load_level_decos(gen)

	local max_level = gen.levels.count
	local levels = screen_map.user_data.levels[gen.name]

	timer:script(function(wait)
		self.show_flags_in_progress = true

		local ud = screen_map.unlock_data

		local function show_flag1(i)
			local level = levels[i]

			if not level then
			-- block empty
			else
				local points_data = screen_map.map_points.points[i]
				local flag_pos = V.vclone(screen_map.map_points.flags[i].pos)

				if self.level_decos[i] and not table.contains(ud.unlocked_levels, i) then
					local v = self.level_decos[i].view

					v:unlock()
				end

				self.point_groups[i] = {}

				if i > 1 and points_data then
					for _, point_data in ipairs(points_data) do
						local texture_name = point_data.water and "flag_bullet_water_0010" or "flag_bullet_0010"
						local pointt = KImageView:new(texture_name)

						pointt.is_in_water = point_data.water
						pointt.pos = point_data.pos

						self.points_layer:add_child(pointt)
						table.insert(self.point_groups[i], pointt)

						pointt.anchor = v(pointt.size.x / 2, pointt.size.y - 4)
						pointt.propagate_on_click = true

						if table.contains(ud.unlocked_levels, i) then
							pointt.hidden = true
						end
					end
				end

				local flag = LevelFlagView:new(i, self.gen.flags)

				flag:set_data(level)
				self.flags_layer:add_child(flag)
				self.flags[i] = flag
				flag.pos = flag_pos
				flag:set_mode("nostar")

				if table.contains(ud.unlocked_levels, i) then
					flag.hidden = true
				end

				if level[GAME_MODE_CAMPAIGN] and level.stars then
					if ud.show_stars_level ~= i or ud.star_count_before > 0 then
						flag:set_mode("campaign")
					end

					for j = 1, level.stars do
						local star = KImageView:new("mapFlag_star_0017")

						star.propagate_on_click = true

						flag:add_child(star)
						table.insert(flag.star_views, star)

						star.pos = flag.star_pos[j]

						if ud.show_stars_level == i and j > ud.star_count_before then
							star.hidden = true
						end
					end
				end

				if level[GAME_MODE_IRON] and ud.iron_level ~= i then
					flag:set_mode("iron")
				end

				if level[GAME_MODE_HEROIC] then
					local wing = KImageView:new(self.gen.flags.wing_texture)

					self.flags_layer:add_child(wing)
					self.wings[i] = wing
					wing:order_below(flag)

					-- 旗帜锚点可能不是中心（如 KR6 用插地点锚点），此时 flag_pos 已不再是
					-- 旗面中心。翅膀需补上「旗面中心 - 锚点」的偏移，才能始终对齐旗面中心。
					local flag_center_dx = flag.size.x / 2 - flag.anchor.x
					local flag_center_dy = flag.size.y / 2 - flag.anchor.y

					wing.pos = v(flag_pos.x + self.gen.flags.wing_offset.x + flag_center_dx, flag_pos.y + self.gen.flags.wing_offset.y + flag_center_dy)
					wing.anchor = v(wing.size.x / 2, wing.size.y / 2)
					wing.hidden = ud.heroic_level == i
				end
			end
		end

		for i = 1, max_level do
			show_flag1(i)
		end

		wait(1)

		while not screen_map.difficulty_view.hidden do
			wait(0.5)
		end

		local function show_flag2(i)
			local level = levels[i]

			if not level then
			-- block empty
			else
				local flag = self.flags[i]
				local wing = self.wings[i]

				if flag and ud.show_stars_level == i then
					flag:disable(false)

					local first_star = ud.star_count_before + 1

					for j = first_star, level.stars do
						flag.star_views[j].hidden = true
					end

					wait(0.5)

					if not level[GAME_MODE_IRON] then
						flag:set_mode("gotstar", true)
						wait(1)
						flag:set_mode("campaign")
					end

					for j = first_star, level.stars do
						local star = flag.star_views[j]

						star.hidden = false
						star.animation = {
							to = 17,
							prefix = "mapFlag_star",
							from = 1
						}
						star.ts = 0

						S:queue("GUIWinStars")
						wait(0.5)
					end

					flag:enable()
				end

				if flag and ud.iron_level == i then
					flag:disable(false)
					wait(0.5)
					S:queue("GUIWinStars")
					flag:set_mode("turnIron", true)
					wait(4)
					flag:set_mode("iron")
					flag:enable()
				end

				if wing and ud.heroic_level == i then
					flag:disable(false)

					wing.hidden = true

					wait(0.5)
					S:queue("GUIWinStars")

					wing.animation = {
						to = 15,
						prefix = "map_flag_heroic",
						from = 1
					}
					wing.ts = 0
					wing.hidden = false

					wait(2)
					flag:enable()
				end

				if self.level_decos[i] and table.contains(ud.unlocked_levels, i) then
					local v = self.level_decos[i].view

					v:unlock(wait)
				end

				if i > 1 and ud.new_level == i then
					S:queue("GuimapNewRoad")

					for _, pointt in ipairs(self.point_groups[i]) do
						pointt.hidden = false
						pointt.animation = {
							to = 10,
							from = 1,
							prefix = pointt.is_in_water and "flag_bullet_water" or "flag_bullet"
						}
						pointt.ts = 0

						wait(0.4)
					end
				end

				if table.contains(ud.unlocked_levels, i) then
					flag.hidden = false

					flag:disable(false)
					flag:set_mode("newFlag", true)
					S:queue("GUIMapNewFlah")
					wait(1)
					flag:set_mode("nostar")
					flag:enable()
				end
			end
		end

		for i = 1, max_level do
			show_flag2(i)
		end

		self.show_flags_in_progress = nil

		if DBG_SHOW_BALLOONS or #levels == 1 then
			local start_here = KImageView:new("mapBalloon_starthere_notxt")

			start_here.anchor = v(start_here.size.x / 2, start_here.size.y)

			start_here.pos = V.vclone(gen.map.start_here_pos)

			self:add_child(start_here)

			self.start_here = start_here

			local l = GGLabel:new(V.v(164, 32))

			l.pos = v(8, 8)
			l.font_name = "body"
			l.font_size = 18
			l.text = _("START HERE!")
			l.text_align = "center"
			l.vertical_align = "middle"
			l.colors.text = {46, 41, 39, 255}
			l.fit_lines = 1

			start_here:add_child(l)

			start_here.alpha = 0

			timer:tween(0.5, start_here, {
				alpha = 1
			}, "in-quad")
		end
	end)
end

-- copy from FL
function MapView:update(dt)
	MapView.super.update(self, dt)

	self.stime = self.stime + dt * 10

	if self.start_here then
		self.start_here.scale = v(math.sin(self.stime * 0.5) * 0.02 + 0.98, math.sin(self.stime * 0.5) * 0.02 + 0.98)
	end

	if self.scrolling_dir == 0 then
		return
	end

	if self.scrolling_dir == 1 or self.scrolling_dir == -1 then
		self.pos = v(self.pos.x + self.scrolling_dir * self.max_scroll_speed * dt, self.pos.y)

		if self.pos.x >= 0 then
			self.scrolling_dir = 0
			self.pos = v(0, self.pos.y)
		end

		if self.pos.x <= self.screen_w - self.size.x then
			self.scrolling_dir = 0
			self.pos = v(self.screen_w - self.size.x, self.pos.y)
		end
	end

	-- 处理 Y 轴滚动 (上下) - 新增逻辑
	if self.scrolling_dir == 2 or self.scrolling_dir == -2 then
		-- scrolling_dir = 2 (鼠标在顶部) -> 地图向下移动 (Y增加) 以显示顶部内容
		-- scrolling_dir = -2 (鼠标在底部) -> 地图向上移动 (Y减少) 以显示底部内容
		local dir_y = (self.scrolling_dir == 2) and 1 or -1
		self.pos = v(self.pos.x, self.pos.y + dir_y * self.max_scroll_speed * dt)

		-- 顶部边界限制 (地图Y坐标不能大于0)
		if self.pos.y >= 0 then
			self.scrolling_dir = 0
			self.pos = v(self.pos.x, 0)
		end

		if self.pos.y <= self.screen_h - self.size.y then
			self.scrolling_dir = 0
			self.pos = v(self.pos.x, self.screen_h - self.size.y)
		end
	end
end

LevelFlagView = class("LevelFlagView", KImageView)

function LevelFlagView:initialize(level_num, flag_cfg)
	KImageView.initialize(self, flag_cfg.texture)

	self.flag_cfg = flag_cfg
	self.star_pos = flag_cfg.star_pos
	self.star_views = {}
	self.mode = "default"
	self.animations = {}
	self.level_num = level_num
	self.button = KButtonNoText:new(V.v(self.size.x, self.size.y))

	if flag_cfg.anchor.mode == "insertion" then
		self.anchor = v(flag_cfg.anchor.px * self.size.x / flag_cfg.anchor.src_w, flag_cfg.anchor.py * self.size.y / flag_cfg.anchor.src_h)
	else
		self.anchor = v(self.size.x / 2, self.size.y / 2)
	end

	self:add_child(self.button)

	self.button.hit_rect = V.r(20, 34, 44, 74)

	function self.button.on_click()
		S:queue("GUIButtonCommon")

		screen_map.level_select = LevelSelectView:new(screen_map.sw, screen_map.sh, screen_map.gen_id, self.level_num, self.stars, self.heroic, self.iron, self.slot_data)

		screen_map.window:add_child(screen_map.level_select)
		screen_map.level_select:show()
		self:disable(false)
		timer:after(0.5, function()
			self:enable()
		end)
	end

	function self.button.on_enter()
		S:queue("GUIQuickMenuOver")

		self.animation = nil

		if self.mode == "campaign" then
			self:set_image(self.flag_cfg.texture)
		elseif self.mode == "iron" then
			self:set_image("map_flag_0182")
		else
			self:set_image("map_flag_0180")
		end

		self.randomWait = -1
	end

	function self.button.on_exit()
		self:set_mode(self.mode, true)
	end

	self.animations = {
		gotstar = {
			to = 89,
			prefix = "map_flag",
			from = 65
		},
		campaign = {
			to = 134,
			prefix = "map_flag",
			from = 90
		},
		newFlag = {
			to = 24,
			prefix = "map_flag",
			from = 1
		},
		nostar = {
			to = 64,
			prefix = "map_flag",
			from = 24
		},
		iron = {
			to = 179,
			prefix = "map_flag",
			from = 160
		},
		turnIron = {
			to = 150,
			prefix = "map_flag",
			from = 135
		}
	}

	self:set_mode("campaign", false)
end

function LevelFlagView:set_data(data)
	self.stars = data.stars or 0
	self.iron = data[GAME_MODE_IRON] and 1 or 0
	self.heroic = data[GAME_MODE_HEROIC] and 1 or 0
	self.slot_data = data
end

function LevelFlagView:set_mode(mode, restart)
	self.mode = mode

	if self.animations[mode] then
		self.animation = self.animations[mode]

		if restart then
			self.ts = 0
		else
			self.ts = 1000000000
		end

		self.randomWait = love.math.random(3, 10)
	end
end

function LevelFlagView:update(dt)
	LevelFlagView.super.update(self, dt)

	if self.randomWait < 0 then
		return
	end

	self.randomWait = self.randomWait - dt

	if self.randomWait < 0 then
		self.randomWait = love.math.random(3, 10.1)
		self.ts = 0
	end
end

StarsBanner = class("StarsBanner", KImageView)

function StarsBanner:initialize()
	KImageView.initialize(self, "mapStarsContainer")

	self.anchor = v(self.size.x / 2, 0)

	self:set_value(screen_map.total_stars, screen_map.display_gen.levels.max_stars)
end

function StarsBanner:set_value(got_value, of_value)
	local aux = tostring(got_value):reverse()
	local half_moved = self.size.x / 2 - 25
	local posx = half_moved - 5

	for digit in aux.gmatch(aux, "%d") do
		local digit_image

		if digit == "0" then
			digit_image = KImageView:new("mapStarsContainer_numbers_0010")
		else
			digit_image = KImageView:new("mapStarsContainer_numbers_000" .. digit)
		end

		digit_image.pos = v(posx - 20, self.size.y / 2)
		digit_image.anchor = v(digit_image.size.x / 2, digit_image.size.y / 2)

		self:add_child(digit_image)

		posx = posx - 20
	end

	local slash_image = KImageView:new("mapStarsContainer_numbers_0011")

	slash_image.anchor = v(slash_image.size.x / 2, slash_image.size.y / 2)
	slash_image.pos = v(half_moved, self.size.y / 2)

	self:add_child(slash_image)

	aux = tostring(of_value)

	local posx = half_moved + 5

	for digit in aux.gmatch(aux, "%d") do
		local digit_image

		if digit == "0" then
			digit_image = KImageView:new("mapStarsContainer_numbers_0010")
		else
			digit_image = KImageView:new("mapStarsContainer_numbers_000" .. digit)
		end

		digit_image.pos = v(posx + 20, self.size.y / 2)
		digit_image.anchor = v(digit_image.size.x / 2, digit_image.size.y / 2)

		self:add_child(digit_image)

		posx = posx + 20
	end
end

local ls_page_l_x = 214
local ls_page_r_x = 690
local ls_page_w = 360
local ls_page_y = 104
local ls_page_l_m = ls_page_l_x + ls_page_w / 2
local ls_page_r_m = ls_page_r_x + ls_page_w / 2

local function add_level_title(parent, text, style, y)
	local px, pm, py, fs, lines

	py = y or ls_page_y

	if style == "left" then
		px = ls_page_l_x
		pm = ls_page_l_m
		fs = CJK(36, nil, 34)
		lines = 2

		local words = string.split(text, " ")

		if #words == 1 then
			lines = 1
		end

		text = string.gsub(text, "-", " ")
	elseif style == "right" then
		px = ls_page_r_x
		pm = ls_page_r_m
		fs = 32
		lines = 1
	elseif style == "sub" then
		px = ls_page_r_x
		pm = ls_page_r_m
		fs = 26
		lines = 1
	end

	local title = GGLabel:new(V.v(ls_page_w - 120, lines * 40))

	title.pos = v(px + 60, py)
	title.anchor.y = title.size.y / 2
	title.font_name = "h_book"
	title.font_size = fs
	title.font_align = "center"
	title.vertical_align = "middle"
	title.colors.text = style == "sub" and {142, 131, 91, 255} or {100, 89, 52, 255}
	title.text = text
	title.line_height = CJK(0.9, 0.9, 1, 0.9)
	title.fit_lines = lines

	title:do_fit_lines()
	parent:add_child(title)

	local _, wrn, wr = title:get_wrap_lines()
	local title_w = 0

	for i = 1, wrn do
		title_w = math.max(title_w, title:get_text_width(wr[i]))
	end

	local deco_y = py + 3
	local d
	local dn = "levelSelect_volutas_0001"

	d = KImageView:new(dn)
	d.pos = v(pm - title_w / 2 - 8, deco_y)
	d.anchor = v(0, d.size.y / 2)
	d.scale.x = -1
	d.alpha = style == "sub" and 0.5 or 1

	parent:add_child(d)

	d = KImageView:new(dn)
	d.pos = v(pm + title_w / 2 + 10, deco_y)
	d.anchor = v(0, d.size.y / 2)
	d.alpha = style == "sub" and 0.5 or 1

	parent:add_child(d)
end

local function add_level_description(parent, text)
	local LEFT_MARGIN = ls_page_r_x + 10
	local FULL_PARAGRAPH_WIDTH = ls_page_w - 10
	local TEXT_TOP_POS = ls_page_y + 50 + CJK(0, 0, 0, -4)
	local RIGHT_PAGE_MAX_Y = 468
	local font_name = "body"
	local font_size = 17.5
	local line_height = CJK(0.85, 0.85, 1.1, 0.9)
	local bg = KImageView:new("levelSelect_capitular_bg")

	bg.pos = v(LEFT_MARGIN - 10, TEXT_TOP_POS - 30)

	parent:add_child(bg)

	local FIRST_PARAGRAPH_WIDTH = ls_page_w - bg.size.x
	local p = string.sub(text, utf8.offset(text, 2))
	local first_letter_label = GGLabel:new(V.v(bg.size.x, bg.size.y))

	first_letter_label.pos = v(bg.pos.x + CJK(-4, 0, 0, 0), bg.pos.y + CJK(0, -4, -6, -6))
	first_letter_label.font_name = "capitals"
	first_letter_label.font_size = CJK(64, 56, 56, 56)
	first_letter_label.colors.text = {247, 234, 186, 255}
	first_letter_label.text_align = "center"
	first_letter_label.vertical_align = "bottom"
	first_letter_label.text = string.sub(text, 1, utf8.offset(text, 2) - 1)

	parent:add_child(first_letter_label)

	local first_paragraph_1_label = GGLabel:new(V.v(FIRST_PARAGRAPH_WIDTH, 100))

	first_paragraph_1_label.pos = v(bg.pos.x + bg.size.x - 2, TEXT_TOP_POS)
	first_paragraph_1_label.font_name = font_name
	first_paragraph_1_label.font_size = font_size
	first_paragraph_1_label.line_height = line_height
	first_paragraph_1_label.colors.text = {64, 57, 36, 255}
	first_paragraph_1_label.text_align = "left"
	first_paragraph_1_label.text = p

	parent:add_child(first_paragraph_1_label)

	local _, _, p_lines = first_paragraph_1_label:get_wrap_lines()
	local p_max_lines = math.ceil((bg.pos.y + bg.size.y - TEXT_TOP_POS - 3) / (first_paragraph_1_label:get_font_height() * line_height))
	local p_1_nlines = math.min(p_max_lines, #p_lines)

	for i = 1, #p_lines do
		p_lines[i] = string.trim(p_lines[i])
	end

	local p_1 = table.concat(p_lines, "\n", 1, p_1_nlines)
	local p_2 = table.concat(p_lines, CJK(" ", "", "", nil), p_1_nlines + 1)

	first_paragraph_1_label.text = p_1

	local p2_pos = v(LEFT_MARGIN, first_paragraph_1_label.pos.y + first_paragraph_1_label:get_font_height() * p_1_nlines * line_height)
	local first_paragraph_2_label = GGLabel:new(V.v(FULL_PARAGRAPH_WIDTH, RIGHT_PAGE_MAX_Y - p2_pos.y))

	first_paragraph_2_label.pos = p2_pos
	first_paragraph_2_label.fit_size = true
	first_paragraph_2_label.font_name = font_name
	first_paragraph_2_label.font_size = font_size
	first_paragraph_2_label.line_height = line_height
	first_paragraph_2_label.colors.text = {64, 57, 36, 255}
	first_paragraph_2_label.text_align = "left"

	parent:add_child(first_paragraph_2_label)

	first_paragraph_2_label.text = p_2
end

local function add_difficulty_stamp(parent, mode, diff, x, y)
	if diff then
		local im = KImageView:new("levelSelect_difficultyCompleted_000" .. diff)

		im.pos = v(x, y)

		parent:add_child(im)
	end
end

local function add_level_battle_button(parent, mode, level_num)
	local c1 = {0.9529411764705882, 0.7764705882352941, 0.596078431372549, 1}
	local c3 = {0.6862745098039216, 0.5372549019607843, 0.38823529411764707, 1}
	local co = {0.37254901960784315, 0.023529411764705882, 0.050980392156862744, 1}
	local sh = {"p_bands", "p_outline", "p_glow"}
	local sha = {{
		margin = 0,
		p1 = 0,
		p2 = 0.4,
		c1 = c1,
		c2 = c1,
		c3 = c3
	}, {
		thickness = 2.5,
		outline_color = co
	}, {
		thickness = 1.6,
		glow_color = {0, 0, 0, 0.6}
	}}
	local c1_hover = {1, 1, 1, 1}
	local c3_hover = {1, 1, 0.6941176470588235, 1}
	local co_hover = {0.807843137254902, 0.13725490196078433, 0.08627450980392157, 1}
	local sha_hover = {{
		margin = 0,
		p1 = 0,
		p2 = 0.4,
		c1 = c1_hover,
		c2 = c1_hover,
		c3 = c3_hover
	}, {
		thickness = 2.5,
		outline_color = co_hover
	}, {
		thickness = 1.6,
		glow_color = {c3[1], c3[2], c3[3], 0.6}
	}}
	local prefix = "levelSelect_startMode_notxt_000%i"
	local nu = string.format(prefix, 2 * mode - 1)
	local nh = string.format(prefix, 2 * mode)
	local b = KImageButton:new(nu, nh, nh)

	b.pos = v(805, 470)

	parent:add_child(b)

	function b.on_click()
		S:queue("GUIButtonCommon")
		screen_map:start_level(level_num, mode)
	end

	function b.on_enter(this)
		this.class.on_enter(this)

		this.t1.shader_args = sha_hover
		this.t2.shader_args = sha_hover

		this.t1:redraw()
		this.t2:redraw()
	end

	function b.on_exit(this)
		this.class.on_exit(this)

		this.t1.shader_args = sha
		this.t2.shader_args = sha

		this.t1:redraw()
		this.t2:redraw()
	end

	local t = GGShaderLabel:new(V.v(b.size.x, 20))

	t.pos.y = 70
	t.font_size = 15
	t.font_name = "h_noti"
	t.text_align = "center"
	t.text = _("BUTTON_TO_BATTLE_1")
	t.colors.text = {255, 255, 255, 255}
	t.shaders = sh
	t.shader_args = sha
	t.propagate_on_click = true

	b:add_child(t)

	b.t1 = t
	t = GGShaderLabel:new(V.v(b.size.x, 30))
	t.pos.y = 86
	t.font_size = 22
	t.font_name = "h_noti"
	t.text_align = "center"
	t.text = _("BUTTON_TO_BATTLE_2")
	t.colors.text = {255, 255, 255, 255}
	t.shaders = sh
	t.shader_args = sha
	t.propagate_on_click = true

	b:add_child(t)

	b.t2 = t

	return b
end

local function add_level_rules(parent, level_data, y)
	local has_hero = level_data.upgrades.heroe
	local upg_desc = _("UPGRADE_LEVEL") .. "\n" .. tostring(level_data.upgrades.level)
	local upg_icon = KImageView:new("levelSelect_modeRules_0010")

	upg_icon.pos = v(ls_page_r_x + 20, y)

	parent:add_child(upg_icon)

	local upg_label = GGLabel:new(V.v(90, upg_icon.size.y))

	upg_label.pos = v(upg_icon.pos.x + upg_icon.size.x, upg_icon.pos.y + upg_icon.size.y / 2)
	upg_label.anchor.y = upg_label.size.y / 2
	upg_label.font_name = "body"
	upg_label.font_size = 11
	upg_label.text_align = "center"
	upg_label.vertical_align = "middle"
	upg_label.text = upg_desc
	upg_label.colors.text = {64, 57, 36, 255}

	parent:add_child(upg_label)

	local hero_icon = KImageView:new(has_hero and "levelSelect_modeRules_0011" or "levelSelect_modeRules_0009")

	hero_icon.pos = v(ls_page_r_x + ls_page_w / 2 + 20, y)

	parent:add_child(hero_icon)

	local hero_label = GGLabel:new(V.v(90, hero_icon.size.y))

	hero_label.pos = v(hero_icon.pos.x + hero_icon.size.x, hero_icon.pos.y + hero_icon.size.y / 2)
	hero_label.anchor.y = hero_label.size.y / 2
	hero_label.font_name = "body"
	hero_label.font_size = 11
	hero_label.text_align = "center"
	hero_label.vertical_align = "middle"
	hero_label.text = has_hero and _("HEROES") or _("NO HEROES")
	hero_label.colors.text = {64, 57, 36, 255}

	parent:add_child(hero_label)
end

--- 判定某关卡模式是否有独立的波次文件（.lua 或 .tsv）。
--- 后缀统一取自 wave_db，新增模式只需在 wave_db.mode_suffixes 注册即可。
local function has_mode_wave_file(gen, gen_id, level_num, mode)
	local suffix = WAVE_DB:mode_suffix(mode)

	if not suffix then
		return false
	end

	local base = "data/waves/" .. GENS:level_file(gen_id, level_num) .. "_waves_" .. suffix
	local store = {
		gen_id = gen_id,
		level_root = gen and gen.resource_root
	}

	return LU.find_level_path(store, base .. ".lua") ~= nil or LU.find_level_path(store, base .. ".tsv") ~= nil
end

local function add_level_tab(parent, mode, tab_cfg, y, stars, available)
	local x = 1105
	local fmt = "levelSelect_Mode_notxt_00%02i"
	local i_l, i_n, i_h, i_s = unpack(tab_cfg.indexes)
	local tab_text = tab_cfg.text
	local lx = tab_cfg.label_x
	local ly = tab_cfg.label_y
	local lx_sel = tab_cfg.selected_label_x
	local oy = tab_cfg.offset_y or 0

	if not parent.tabs_locked then
		parent.tabs_locked = {}
	end

	if not parent.tabs then
		parent.tabs = {}
	end

	if not parent.tabs_selected then
		parent.tabs_selected = {}
	end

	if not available or (i_l and stars < 3) then
		local t = KImageView:new(string.format(fmt, i_l))

		t.pos = v(x, y)

		function t.on_enter()
			local msg = mode == GAME_MODE_HEROIC and _("Heroic challenge") or _("Iron challenge")
			local desc

			if not available then
				desc = tab_cfg.unavailable_text or _("LEVEL_MODE_UNAVAILABLE")
			else
				desc = _("LEVEL_MODE_LOCKED_DESCRIPTION")
			end

			parent:show_tooltip(msg, desc)
		end

		function t.on_exit()
			parent:hide_tooltip()
		end

		parent.back:add_child(t)

		parent.tabs_locked[mode] = t

		local l = GGLabel:new(V.v(68, 10))

		l.anchor = v(l.size.x / 2, l.size.y / 2)
		l.font_name = CJK("body", nil, nil, "h_noti")
		l.font_size = 13
		l.font_align = "center"
		l.pos = v(lx, ly + oy)
		l.colors.text = {198, 134, 95, 255}
		l.text = tab_text
		l.propagate_on_click = true
		l.fit_lines = 1

		t:add_child(l)
	else
		if i_n then
			local l = GGLabel:new(V.v(68, 10))

			l.anchor = v(l.size.x / 2, l.size.y / 2)
			l.font_name = CJK("body", nil, nil, "h_noti")
			l.font_size = 13
			l.font_align = "center"
			l.pos = v(lx, ly + oy)
			l.colors.text = {198, 134, 95, 255}
			l.text = tab_text
			l.propagate_on_click = true
			l.fit_lines = 1

			local t = KImageButton:new(string.format(fmt, i_n), string.format(fmt, i_h))

			t.pos = v(x, y)

			function t.on_click(this)
				S:queue("GUIButtonCommon")
				parent:show_page(mode, stars)
			end

			function t.on_enter(this)
				S:queue("GUIQuickMenuOver")

				l.colors.text = {95, 59, 38, 255}

				this.class.on_enter(this)
			end

			function t.on_exit(this)
				l.colors.text = {198, 134, 95, 255}

				this.class.on_exit(this)
			end

			t:add_child(l)
			parent.back:add_child(t)

			parent.tabs[mode] = t
		end

		if i_s then
			local l = GGLabel:new(V.v(68, 10))

			l.anchor = v(l.size.x / 2, l.size.y / 2)
			l.font_name = CJK("body", nil, nil, "h_noti")
			l.font_size = 13
			l.font_align = "center"
			l.pos = v(lx_sel, ly + oy)
			l.colors.text = {142, 213, 246, 255}
			l.text = tab_text
			l.propagate_on_click = true
			l.fit_lines = 1

			local t = KImageView:new(string.format(fmt, i_s))

			t.pos = v(x, y)

			t:add_child(l)
			parent.back:add_child(t)

			parent.tabs_selected[mode] = t
		end
	end
end

screen_map.tab_configs = {
	[GAME_MODE_CAMPAIGN] = {
		order = 10,
		y = 175,
		tab = {
			indexes = {nil, 1, 2, 3},
			text = _("Campaign"),
			label_x = 40,
			selected_label_x = 53,
			label_y = 56,
			offset_y = CJK(0, -4, 3, 0)
		},
		page = {
			title = _("Campaign"),
			description = function(ctx)
				return _(GENS:level_history_key(ctx.gen_id, ctx.local_idx))
			end,
			difficulty_stamp = GAME_MODE_CAMPAIGN,
			battle = {
				art_mode = GAME_MODE_CAMPAIGN
			}
		}
	},
	[GAME_MODE_HEROIC] = {
		order = 20,
		y = 260,
		requires_wave_file = true,
		tab = {
			indexes = {4, 5, 6, 7},
			text = _("Heroic"),
			unavailable_text = _("LEVEL_MODE_HEROIC_UNAVAILABLE"),
			label_x = 40,
			selected_label_x = 53,
			label_y = 56,
			offset_y = -2 + CJK(0, -4, 3, 0)
		},
		page = {
			title = _("Heroic"),
			description = _("LEVEL_MODE_HEROIC_DESCRIPTION"),
			rules = true,
			background = true,
			difficulty_stamp = GAME_MODE_HEROIC,
			battle = {
				art_mode = GAME_MODE_HEROIC
			}
		}
	},
	[GAME_MODE_IRON] = {
		order = 30,
		y = 345,
		requires_wave_file = true,
		tab = {
			indexes = {8, 9, 10, 11},
			text = _("Iron"),
			unavailable_text = _("LEVEL_MODE_IRON_UNAVAILABLE"),
			label_x = 40,
			selected_label_x = 53,
			label_y = 56,
			offset_y = -2 + CJK(0, -4, 3, 0)
		},
		page = {
			title = _("Iron"),
			description = _("LEVEL_MODE_IRON_DESCRIPTION"),
			rules = true,
			background = true,
			extra_background = true,
			difficulty_stamp = GAME_MODE_IRON,
			battle = {
				art_mode = GAME_MODE_IRON
			},
			after_rules = function(page, ctx)
				local b_x = 770
				local b_y = 390
				local b_o = 50
				local locked_towers = ctx.level_data.iron
				local opts = {"archers", "barracks", "mages", "artillery"}

				for i, opt in ipairs(opts) do
					local n = table.contains(locked_towers, opt) and 2 * i or 2 * i - 1
					local icon = KImageView:new(string.format("levelSelect_modeRules_000%i", n))

					icon.pos = V.v(b_x, b_y)
					b_x = b_x + b_o

					page:add_child(icon)
				end
			end
		}
	}
}

LevelSelectDifficultyButton = class("LevelSelectDifficultyButton", KImageButton)

function LevelSelectDifficultyButton:initialize()
	KImageButton.initialize(self, "levelSelect_difficulty_0001")

	local diff = screen_map.user_data.difficulty or DIFFICULTY_NORMAL

	self:set_difficulty(diff)
end

function LevelSelectDifficultyButton:on_click()
	S:queue("GUIButtonCommon")

	local diff = km.zmod(self.difficulty + 1, GS.max_difficulty)

	screen_map.user_data.difficulty = diff

	storage:save_slot(screen_map.user_data)
	self:set_difficulty(diff)
	self:set_image(self.hover_image_name)
end

function LevelSelectDifficultyButton:set_difficulty(diff)
	local fmt = "levelSelect_difficulty_000%i"
	local img_n = string.format(fmt, 2 * diff - 1)
	local img_h = string.format(fmt, 2 * diff)

	self.default_image_name = img_n
	self.hover_image_name = img_h
	self.click_image_name = img_h

	self:set_image(self.default_image_name)

	self.difficulty = diff
end

function LevelSelectDifficultyButton:update(dt)
	local diff = screen_map.user_data.difficulty

	if diff and diff ~= self.difficulty then
		self:set_difficulty(diff)
	end

	LevelSelectDifficultyButton.super.update(self, dt)
end

LevelSelectView = class("LevelSelectView", PopUpView)

function LevelSelectView:initialize(sw, sh, gen_id, level_num, stars, heroic, iron, slot_data)
	PopUpView.initialize(self, V.v(sw, sh))

	self.gen_id = gen_id
	self.gen = GENS:get(gen_id)

	self.level_data = self.gen.map.level_data and self.gen.map.level_data[level_num] or {}

	self.back = KImageView:new("levelSelect_background")
	self.back.anchor = v(self.back.size.x / 2, self.back.size.y / 2)
	self.back.pos = v(sw / 2 - 15, sh / 2 - 50)
	self:add_child(self.back)
	self.back.alpha = 0

	-- 安卓设备上适当缩放界面以适配不同分辨率
	if IS_ANDROID then
		local scale = math.min(sw / self.back.size.x, sh / self.back.size.y) * 0.85
		self.scale = v(scale, scale)
		self.pos = v(sw * (1 - scale) / 2, sh * (1 - scale) / 2)
	end

	local close_button = KImageButton:new("levelSelect_closeBtn_0001", "levelSelect_closeBtn_0002", "levelSelect_closeBtn_0003")
	close_button.pos = v(self.back.size.x - 50, 30)
	self.close_button = close_button
	self.back:add_child(close_button)

	function close_button.on_click()
		S:queue("GUIButtonCommon")
		self:hide()
	end

	add_level_title(self.back, level_num .. " " .. _(GENS:level_title_key(gen_id, level_num)), "left", ls_page_y + 22)

	local thumb_key

	if self.gen.map.thumb_key then
		thumb_key = self.gen.map.thumb_key(level_num)
	else
		thumb_key = GENS:level_thumb_key(gen_id, level_num)
	end

	local stage_thumb = KImageView:new(thumb_key)
	-- stage_thumb.pos:set(215, 190)
	do
		local stage_thumb_x, stage_thumb_y = 342, 246
		local scale_x, scale_y = stage_thumb_x / stage_thumb.size.x, stage_thumb_y / stage_thumb.size.y
		local s = math.min(scale_x, scale_y)
		stage_thumb.scale = v(s, s)
		local scaled_w, scaled_h = stage_thumb.size.x * s, stage_thumb.size.y * s
		stage_thumb.pos:set(215 + (stage_thumb_x - scaled_w) / 2, 190 + (stage_thumb_y - scaled_h) / 2)
	end
	self.back:add_child(stage_thumb)

	local thumb_frame = KImageView:new("levelSelect_thumbFrame")
	thumb_frame.pos = v(202, 175)
	self.back:add_child(thumb_frame)

	local badge_x = 310
	local badge_x_off = 35
	local badge_y = 490
	local badge_fmt = "levelSelect_badges_000%i"

	for i = 1, 5 do
		local n

		if i == 5 then
			n = iron > 0 and 5 or 6
		elseif i == 4 then
			n = heroic > 0 and 3 or 4
		else
			n = i <= stars and 1 or 2
		end

		local bn = string.format(badge_fmt, n)
		local b = KImageView:new(bn)

		b.scale = v(0.8, 0.8)
		b.pos = v(badge_x, badge_y)
		badge_x = badge_x + badge_x_off

		self.back:add_child(b)
	end

	self.pages = {}

	local page_modes = {}

	for mode, cfg in pairs(screen_map.tab_configs) do
		page_modes[#page_modes + 1] = {
			mode = mode,
			order = cfg.order or 999
		}
	end

	table.sort(page_modes, function(a, b)
		return a.order < b.order
	end)

	local first_mode
	local ctx = {
		gen_id = gen_id,
		local_idx = level_num,
		level_num = level_num,
		level_data = self.level_data,
		slot_data = slot_data or {},
		stars = stars
	}

	for page_index, item in ipairs(page_modes) do
		local mode = item.mode
		local cfg = screen_map.tab_configs[mode]
		local page_cfg = cfg.page or {}
		local available = true

		if cfg.requires_wave_file then
			available = has_mode_wave_file(self.gen, gen_id, level_num, mode)
		end
		local page = KView:new()

		page.hidden = true
		self.back:add_child(page)
		self.pages[mode] = page

		if mode == GAME_MODE_CAMPAIGN then
			self.campaign = page
		elseif mode == GAME_MODE_HEROIC then
			self.heroic = page
		elseif mode == GAME_MODE_IRON then
			self.iron = page
		end

		if page_cfg.background then
			local bg = KImageView:new("levelSelect_modebg_notxt_0001")

			bg.pos = v(ls_page_r_x + (ls_page_w - bg.size.x) / 2, 310)
			page:add_child(bg)
		end

		if page_cfg.extra_background then
			local bg = KImageView:new("levelSelect_modebg_notxt_0002")

			bg.pos = v(ls_page_r_x + (ls_page_w - bg.size.x) / 2, 380)
			page:add_child(bg)
		end

		if page_cfg.title then
			add_level_title(page, type(page_cfg.title) == "function" and page_cfg.title(ctx) or page_cfg.title, "right")
		end

		if page_cfg.description then
			local desc = type(page_cfg.description) == "function" and page_cfg.description(ctx) or page_cfg.description

			add_level_description(page, desc)
		end

		if page_cfg.rules then
			add_level_title(page, _("Challenge Rules"), "sub", 290)
			add_level_rules(page, self.level_data, 290 + 38)
		end

		if page_cfg.after_rules then
			page_cfg.after_rules(page, ctx)
		end

		if page_cfg.difficulty_stamp then
			add_difficulty_stamp(page, page_cfg.difficulty_stamp, ctx.slot_data[page_cfg.difficulty_stamp], 690, 520)
		end

		local difficulty = LevelSelectDifficultyButton:new()

		difficulty.pos = v(982, 522)
		page:add_child(difficulty)

		local battle_cfg = page_cfg.battle or {}
		local art_mode = battle_cfg.art_mode or mode
		local battle = add_level_battle_button(page, art_mode, level_num)

		if battle_cfg.on_click then
			battle.on_click = function()
				S:queue("GUIButtonCommon")
				battle_cfg.on_click(ctx)
			end
		elseif battle_cfg.mode and battle_cfg.mode ~= art_mode then
			battle.on_click = function()
				S:queue("GUIButtonCommon")
				screen_map:start_level(level_num, battle_cfg.mode)
			end
		end

		add_level_tab(self, mode, cfg.tab, cfg.y, stars, available)

		first_mode = first_mode or mode
	end

	self:show_page(first_mode or GAME_MODE_CAMPAIGN, stars)

	local name_label = GGLabel:new(V.v(280, 18))

	name_label.pos = v(10, 10)
	name_label.font_name = "body"
	name_label.font_size = 18
	name_label.colors.text = {255, 255, 255, 255}
	name_label.text = _("Heroic")
	name_label.text_align = "left"

	local desc_label = GGLabel:new(V.v(280, 18))

	desc_label.pos = v(10, name_label.pos.y + name_label.size.y + 5)
	desc_label.font_name = "body"
	desc_label.font_size = 18
	desc_label.colors.text = {245, 203, 6, 255}
	desc_label.text_align = "left"
	desc_label.text = _("LEVEL_MODE_LOCKED_DESCRIPTION")
	desc_label.line_height = 0.9

	local _, lines = desc_label:get_wrap_lines()
	local panel_h = desc_label.pos.y + lines * desc_label:get_font_height() * desc_label.line_height + 10

	self.tip_panel = KView:new(V.v(300, panel_h))
	self.tip_panel.colors.background = {21, 17, 13, 255}
	self.tip_panel.alpha = 0.9

	self:add_child(self.tip_panel)

	self.tip_panel.title = name_label

	self.tip_panel:add_child(name_label)

	self.tip_panel.desc = desc_label

	self.tip_panel:add_child(desc_label)

	local tip_panel_tip = KImageView:new("Upgrades_Tips_tip")

	tip_panel_tip.pos = v(self.tip_panel.size.x + 10, self.tip_panel.size.y - 20)
	tip_panel_tip.scale = v(-1, 1)
	tip_panel_tip.propagate_on_click = true

	self.tip_panel:add_child(tip_panel_tip)

	self.tip_panel.tip = tip_panel_tip
	self.tip_panel.anchor = v(self.tip_panel.size.x + 15, self.tip_panel.size.y + 20)
	self.tip_panel.hidden = true
end

function LevelSelectView:show_tooltip(title, desc)
	self.tip_panel.hidden = false
	self.tip_panel.title.text = title
	self.tip_panel.desc.text = desc or _("LEVEL_MODE_LOCKED_DESCRIPTION")

	self:update_tooltip_position()
end

function LevelSelectView:hide_tooltip()
	self.tip_panel.hidden = true
end

function LevelSelectView:update_tooltip_position()
	if not self.tip_panel.hidden then
		local mx, my = screen_map.window:get_mouse_position()

		self.tip_panel.pos = v(mx / screen_map.window.scale.x, my / screen_map.window.scale.y)
	end
end

function LevelSelectView:update(dt)
	LevelSelectView.super.update(self, dt)
	self:update_tooltip_position()
end

function LevelSelectView:show_page(page, stars)
	for mode, view in pairs(self.pages or {}) do
		view.hidden = page ~= mode
	end

	for mode, tab in pairs(self.tabs or {}) do
		tab.hidden = page == mode
	end

	for mode, tab in pairs(self.tabs_selected or {}) do
		tab.hidden = page ~= mode
	end
end

-- 科技
UpgradesView = class("UpgradesView", PopUpView)

function UpgradesView:initialize(sw, sh)
	-- perf.tmp_start("UpgradesView:initialize")
	PopUpView.initialize(self, V.v(sw, sh))
	local gen_upgrades = screen_map.user_data.upgrades[screen_map.upgrade_gen_id]
	UPGR:set_list_id(gen_upgrades.list_id)

	self.back = KImageView:new("Upgrades_BG_notxt")
	self.back.anchor = v(self.back.size.x / 2, self.back.size.y / 2)
	self.back.pos = v(sw / 2 - 15, sh / 2 - 50)

	self:add_child(self.back)

	self.back.alpha = 1

	local header = GGPanelHeader:new(screen_map:upgrade_line_title(UPGR.list_id), 274)

	header.pos = V.v(308, CJK(27, 25, nil, 25))

	self.back:add_child(header)
	self.header = header

	local close_button = KImageButton:new("levelSelect_closeBtn_0001", "levelSelect_closeBtn_0002", "levelSelect_closeBtn_0003")

	close_button.pos = v(self.back.size.x - 55, 20)
	self.close_button = close_button

	self.back:add_child(close_button)

	self.reset_button = GGUpgradesButton:new(_("BUTTON_RESET"))
	self.reset_button.pos = v(240, 630)

	self.back:add_child(self.reset_button)

	self.undo_button = GGUpgradesButton:new(_("BUTTON_UNDO"))
	self.undo_button.pos = v(550, 630)

	self.undo_button:disable()
	self.back:add_child(self.undo_button)

	self.done_button = GGUpgradesButton:new(_("BUTTON_DONE"))
	self.done_button.pos = v(680, 630)
	self.back:add_child(self.done_button)

	self.list_dropdown = KView:new(V.v(self.size.x, self.size.y))
	self.list_dropdown.hidden = true
	self.list_dropdown.propagate_on_click = false
	self.list_dropdown.colors.background = {0, 0, 0, 100}

	self:add_child(self.list_dropdown)

	self.list_options = {}

	for key in pairs(UPGR.list) do
		self.list_options[#self.list_options + 1] = {
			label = screen_map:upgrade_line_title(key),
			value = key
		}
	end

	table.sort(self.list_options, function(a, b)
		return a.value < b.value
	end)

	local list_options = self.list_options

	local card_w = 160
	local card_h = 120
	local gap = 16
	local total_w = #list_options * (card_w + gap) - gap
	local start_x = (self.size.x - total_w) * 0.5
	local start_y = (self.size.y - card_h) * 0.5

	for i, opt in ipairs(list_options) do
		local card = KView:new(V.v(card_w, card_h))
		card.pos = V.v(start_x + (i - 1) * (card_w + gap), start_y)
		card.colors.background = UPGR.list_id == opt.value and {60, 45, 20, 240} or {35, 25, 12, 220}
		card.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, card_w, card_h, 12, 12}
		}
		local border_color = UPGR.list_id == opt.value and {207, 164, 72, 255} or {100, 80, 40, 200}
		local border = KView:new(V.v(card_w, card_h))
		border.colors.background = border_color
		border.shape = {
			name = "rectangle",
			args = {"line", 0, 0, card_w, card_h, 12, 12}
		}
		card:add_child(border)
		card._border = border
		border.propagate_on_click = true

		local label = GGLabel:new(V.v(card_w - 16, 40))
		label.pos = V.v(8, (card_h - 40) * 0.5)
		label.font_name = "h"
		label.font_size = 16
		label.text_align = "center"
		label.vertical_align = "middle"
		label.colors.text = {241, 222, 171, 255}
		label.text = opt.label
		label.fit_lines = 2
		label.fit_size = true
		label.propagate_on_click = true
		card:add_child(label)

		function card.on_enter()
			card.colors.background = {50, 35, 16, 240}
			card._border.colors.background = {220, 180, 80, 255}
		end
		function card.on_exit()
			card.colors.background = UPGR.list_id == opt.value and {60, 45, 20, 240} or {35, 25, 12, 220}
			card._border.colors.background = UPGR.list_id == opt.value and {207, 164, 72, 255} or {100, 80, 40, 200}
		end
		function card.on_click()
			S:queue("GUIButtonCommon")
			self.list_dropdown.hidden = true
			if UPGR.list_id ~= opt.value then
				UPGR:set_list_id(opt.value)

				local title = screen_map:upgrade_line_title(UPGR.list_id)

				self.header.text = title
				screen_map.u_button.label.text = title
				self:rebuild_upgrade_buttons()
			end
		end

		self.list_dropdown:add_child(card)
		if not self.list_dropdown._cards then
			self.list_dropdown._cards = {}
		end
		self.list_dropdown._cards[i] = card
	end

	-- 添加科技组切换功能
	self.toggle_button = GGUpgradesButton:new(_("MAP_UI_SWITCH_UPGRADES"))
	self.toggle_button.pos = v(420, 630)
	self.back:add_child(self.toggle_button)

	self.star_container = KImageView:new("Upgrades_StarContainer")
	self.star_container.pos = v(100, 637)

	self.back:add_child(self.star_container)

	self.stars_label = KLabel:new(V.v(self.star_container.size.x, self.star_container.size.y))
	self.stars_label.pos = v(85 + self.star_container.size.x / 3.2, 648)
	self.stars_label.font = F:f("Comic Book Italic", "32")
	self.stars_label.colors.text = {231, 222, 175, 255}
	self.stars_label.text = "0"

	self.back:add_child(self.stars_label)

	self.disabled_icon = {}

	local bar_positions = {v(152, 538), v(274, 538), v(394, 538), v(514, 538), v(636, 538), v(755, 538)}

	self.upgrade_bars = {}

	for i, k in ipairs(UPGR.display_order) do
		local b = KImageView:new("YellowBar")

		b.anchor = v(6, 376)
		b.pos = bar_positions[i]

		self.back:add_child(b)

		self.upgrade_bars[k] = b
	end

	self.upgrade_buttons = {}

	local init_bought_list = screen_map.user_data.upgrades[screen_map.upgrade_gen_id].levels

	self.spent_stars = 0

	local start_y = 520
	local separation_y = 80
	local x_offsets = {121, 243, 361, 483, 604, 724}

	for key, value in pairs(UPGR:get_techs()) do
		local class_ind = table.keyforobject(UPGR.display_order, value.class)
		local icon_index = value.icon
		local icon_name = U.splicing_from_kr(value.from_kr, string.format("Upgrades_Icons_%04i", icon_index))

		self.upgrade_buttons[key] = UpgradeButtons:new(icon_name, value, key, 0.83)

		local _button = self.upgrade_buttons[key]

		_button.pos = v(x_offsets[class_ind], start_y - value.level * separation_y * 0.83)

		self.back:add_child(_button)
	end

	self:set_bought_levels(init_bought_list)
	self:set_stars_and_check()

	self.tip_panel = KView:new(V.v(320, 100))
	self.tip_panel.colors.background = {21, 17, 13, 255}
	self.tip_panel.anchor = v(0, 105)
	self.tip_panel.alpha = 0.9

	self:add_child(self.tip_panel)

	local tip_panel_tip = KImageView:new("Upgrades_Tips_tip")

	tip_panel_tip.pos = v(6, 72)
	tip_panel_tip.propagate_on_click = true

	self.tip_panel:add_child(tip_panel_tip)

	self.tip_panel.tip = tip_panel_tip

	local name_label = GGLabel:new(V.v(240, 18))

	name_label.pos = v(20, 8)
	name_label.font_name = "body"
	name_label.font_size = 18
	name_label.colors.text = {255, 255, 255, 255}
	name_label.text = "title_name"
	name_label.text_align = "left"
	name_label.fit_lines = 1
	self.tip_panel.title = name_label

	self.tip_panel:add_child(name_label)

	local desc_label = GGLabel:new(V.v(280, 18))

	desc_label.pos = v(20, 33)
	desc_label.font_name = "body"
	desc_label.font_size = 18
	desc_label.colors.text = {245, 203, 6, 255}
	desc_label.text_align = "left"
	desc_label.text = "desc_name"
	desc_label.line_height = CJK(0.85, nil, 1, 0.9)
	self.tip_panel.desc = desc_label

	self.tip_panel:add_child(desc_label)

	local price_label = GGLabel:new(V.v(50, 18))

	price_label.pos = v(295, 8)
	price_label.font_name = "numbers"
	price_label.font_size = 18
	price_label.colors.text = {255, 255, 255, 255}
	price_label.text = "2"
	price_label.text_align = "left"
	self.tip_panel.price = price_label

	self.tip_panel:add_child(price_label)

	self.tip_panel.propagate_on_click = true
	self.tip_panel.hidden = true

	local tip_star = KImageView:new("Upgrades_Tips_Star")

	tip_star.pos = v(270, 10)
	self.tip_panel.star = tip_star

	self.tip_panel:add_child(tip_star)

	local max_upgrade_stars = UPGR:get_total_stars()
	local l_stars_num = math.min(screen_map.total_stars, max_upgrade_stars) - self.spent_stars

	screen_map.upgrade_star.hidden = l_stars_num == 0
	screen_map.upgrade_points.text = l_stars_num
	screen_map.upgrade_points.hidden = l_stars_num == 0
-- perf.tmp_stop("UpgradesView:initialize")
end

function UpgradesView:set_tip_panel(title, desc, price)
	if self.im_disabled then
		return
	end

	self.tip_panel.title.text = title
	self.tip_panel.price.text = price

	local d = self.tip_panel.desc

	d.text = desc

	local _, lines = d:get_wrap_lines()

	self.tip_panel.size.y = d.pos.y + (lines + 1) * d.line_height * d:get_font_height()
	self.tip_panel.tip.pos = v(-14, self.tip_panel.size.y - 20)
	self.tip_panel.anchor = v(-15, self.tip_panel.size.y + 10)
	self.tip_panel.hidden = false

	self:update_tooltip_position()
end

function UpgradesView:hide_tip_panel()
	self.tip_panel.hidden = true
end

function UpgradesView:set_init_values(stars, init_list)
	self.max_stars = screen_map.total_stars
	self.orig_bought = {}

	for key, value in pairs(init_list) do
		self.orig_bought[key] = value
	end
end

function UpgradesView:refresh_for_gen()
	local gen_upgrades = screen_map.user_data.upgrades[screen_map.upgrade_gen_id]

	UPGR:set_list_id(gen_upgrades.list_id)
	UPGR:set_levels(gen_upgrades.levels)
	self.header.text = screen_map:upgrade_line_title(UPGR.list_id)
	self:set_init_values(screen_map.total_stars, gen_upgrades.levels)
	self:rebuild_upgrade_buttons()
end

function UpgradesView:update_tooltip_position()
	if not self.tip_panel.hidden then
		local mx, my = screen_map.window:get_mouse_position()

		-- screen -> window local
		local wx = mx / screen_map.window.scale.x
		local wy = my / screen_map.window.scale.y

		-- window local -> upgrades local（考虑 pos/anchor/scale）
		local lx = (wx - self.pos.x + self.anchor.x * self.scale.x) / self.scale.x
		local ly = (wy - self.pos.y + self.anchor.y * self.scale.y) / self.scale.y

		self.tip_panel.pos = v(lx, ly)
	end
end

function UpgradesView:update(dt)
	UpgradesView.super.update(self, dt)
	self:update_tooltip_position()
end

function UpgradesView:set_stars_and_check()
	local l_stars_num = screen_map.total_stars - self.spent_stars

	for key, value in pairs(self.upgrade_buttons) do
		local do_grey = true

		if not value.bought and (self.bought_list[value.data_values.class] + 1 == value.data_values.level and l_stars_num >= value.data_values.price) or self:has_enough_star_to_upgrade_to(value.data_values.class, value.data_values.level) then
			do_grey = false
		end

		if not value.bought then
			if do_grey then
				value:grey_me()
			else
				value:ungrey_me()
			end
		end
	end

	if self.spent_stars > 0 then
		self.reset_button:enable()
	else
		self.reset_button:disable()
	end

	self.stars_label.text = l_stars_num
end

function UpgradesView:set_bought_levels(new_bought_list)
	self.bought_list = {}

	for key, value in pairs(new_bought_list) do
		self.bought_list[key] = value
	end

	for key, value in pairs(new_bought_list) do
		self.upgrade_bars[key].scale = v(1, 0.2 * value * 0.83)
	end

	self.spent_stars = 0

	for key, value in pairs(self.upgrade_buttons) do
		if new_bought_list[value.data_values.class] >= value.data_values.level then
			self.spent_stars = self.spent_stars + value:set_bought()
		else
			value:grey_me()
		end
	end

	self:set_stars_and_check()

	local gen_upgrades = screen_map.user_data.upgrades[screen_map.upgrade_gen_id]
	gen_upgrades.levels = new_bought_list
	gen_upgrades.list_id = UPGR.list_id
	storage:save_slot(screen_map.user_data)
end

function UpgradesView:rest_stars(stars_num)
	if stars_num > self.stars_label.text then
		return false
	else
		return true
	end
end

function UpgradesView:has_enough_star_to_upgrade_to(class, level)
	local current_level = self.bought_list[class] or 0
	local price_sum = 0

	for _, v in pairs(self.upgrade_buttons) do
		if v.data_values.class == class and v.data_values.level > current_level and v.data_values.level <= level then
			price_sum = price_sum + v.data_values.price
		end
	end

	local l_stars_num = screen_map.total_stars - self.spent_stars

	return l_stars_num >= price_sum
end

function UpgradesView:upgrade_bought(class, level, stars_num)
	self.undo_button:enable()

	self.bought_list[class] = level

	self:set_bought_levels(self.bought_list)
	self:set_stars_and_check()
end

function UpgradesView:show()
	self:set_init_values(screen_map.total_stars, screen_map.user_data.upgrades[screen_map.upgrade_gen_id].levels)
	UpgradesView.super.show(self)
end

function UpgradesView:hide()
	UpgradesView.super.hide(self)

	self.tip_panel.hidden = true
	self.list_dropdown.hidden = true
end

function UpgradesView:rebuild_upgrade_buttons()
	for _, button in pairs(self.upgrade_buttons) do
		self.back:remove_child(button)
	end

	self.upgrade_buttons = {}

	local start_y = 520
	local separation_y = 80
	local x_offsets = {121, 243, 361, 483, 604, 724}

	for key, value in pairs(UPGR:get_techs()) do
		local class_ind = table.keyforobject(UPGR.display_order, value.class)
		local icon_index = value.icon
		local icon_name = U.splicing_from_kr(value.from_kr, string.format("Upgrades_Icons_%04i", icon_index))

		self.upgrade_buttons[key] = UpgradeButtons:new(icon_name, value, key, 0.83)

		local _button = self.upgrade_buttons[key]

		_button.pos = v(x_offsets[class_ind], start_y - value.level * separation_y * 0.83)

		self.back:add_child(_button)
	end

	self:set_bought_levels(screen_map.user_data.upgrades[screen_map.upgrade_gen_id].levels)
	self:set_stars_and_check()
end

function UpgradesView:enable()
	UpgradesView.super.enable(self)

	self.im_disabled = false

	function self.close_button.on_click()
		S:queue("GUIButtonCommon")
		self:hide()
	end

	function self.done_button.on_click()
		S:queue("GUIButtonCommon")
		self:hide()
	end

	self.undo_button:disable()

	function self.undo_button.on_click(button, x, y)
		S:queue("GUIButtonCommon")
		self:set_bought_levels(self.orig_bought)
		self.undo_button:disable()
	end

	function self.reset_button.on_click(button, x, y)
		S:queue("GUIButtonCommon")

		local none_bought = {}

		for _, k in pairs(UPGR.display_order) do
			none_bought[k] = 0
		end

		self.reset_button:disable()
		self.undo_button:disable()
		self:set_bought_levels(none_bought)
		self:set_init_values(self.max_stars, none_bought)
	end

	function self.toggle_button.on_click(button, x, y)
		S:queue("GUIButtonCommon")
		if not self.list_dropdown.hidden then
			self.list_dropdown.hidden = true
		else
			self.list_dropdown.hidden = false
			self.list_dropdown:order_to_front()
			for i, card in ipairs(self.list_dropdown._cards or {}) do
				local opt = self.list_options[i]
				if opt then
					local selected = UPGR.list_id == opt.value
					card.colors.background = selected and {60, 45, 20, 240} or {35, 25, 12, 220}
					card._border.colors.background = selected and {207, 164, 72, 255} or {100, 80, 40, 200}
				end
			end
		end
	end

	if self.spent_stars > 0 then
		self.reset_button:enable()
	else
		self.reset_button:disable()
	end

	self.undo_button:disable()
end

function UpgradesView:disable()
	UpgradesView.super.disable(self, false)

	self.im_disabled = true
	self.close_button.on_click = nil
	self.undo_button.on_click = nil
	self.done_button.on_click = nil
	self.reset_button.onclick = nil

	local max_upgrade_stars = UPGR:get_total_stars()
	local l_stars_num = math.min(screen_map.total_stars, max_upgrade_stars) - self.spent_stars

	screen_map.upgrade_star.hidden = l_stars_num == 0
	screen_map.upgrade_points.text = l_stars_num
	screen_map.upgrade_points.hidden = l_stars_num == 0
end

UpgradeButtons = class("UpgradeButtons", KImageView)

function UpgradeButtons:initialize(sprite, data_values, my_id, scale)
	scale = scale or 1

	KImageView.initialize(self, sprite, nil, scale)

	self.size.x = self.size.x * scale
	self.size.y = self.size.y * scale
	self._scale = scale
	self.my_id = my_id
	self.data_values = data_values
	self.over_circle = KImageView:new("Upgrades_Icons_over", nil, scale)
	self.over_circle.size.x = self.over_circle.size.x * scale
	self.over_circle.size.y = self.over_circle.size.y * scale
	self.over_circle.anchor = v(self.over_circle.size.x / 2, self.over_circle.size.y / 2)
	self.over_circle.pos = v(self.size.x / 2, self.size.y / 2)
	self.over_circle.propagate_on_click = true

	self:add_child(self.over_circle)

	self.bought_circle = KImageView:new("Upgrades_Icons_Bought", nil, scale)
	self.bought_circle.size.x = self.bought_circle.size.x * scale
	self.bought_circle.size.y = self.bought_circle.size.y * scale
	self.bought_circle.anchor = v(self.bought_circle.size.x / 2, self.bought_circle.size.y / 2)
	self.bought_circle.pos = v(self.size.x / 2, self.size.y / 2)

	self:add_child(self.bought_circle)

	self.cost_panel = KImageView:new("Upgrades_Icons_PriceTag", nil, scale)
	self.cost_panel.size.x = self.cost_panel.size.x * scale
	self.cost_panel.size.y = self.cost_panel.size.y * scale
	self.cost_panel.pos = v(35 * scale, 55 * scale)

	self:add_child(self.cost_panel)

	local price_value = KImageView:new("Upgrades_Icons_PriceTag_Nm_000" .. data_values.price, nil, scale)

	price_value.size.x = price_value.size.x * scale
	price_value.size.y = price_value.size.y * scale
	price_value.anchor = v(price_value.size.x / 2, price_value.size.y / 2)
	price_value.pos = v(self.cost_panel.size.x / 2 + 4 * scale, self.cost_panel.size.y / 2)

	self.cost_panel:add_child(price_value)

	self.disabled_cost_panel = KImageView:new("Disabled_Upgrades_Icons_PriceTag", nil, scale)
	self.disabled_cost_panel.size.x = self.disabled_cost_panel.size.x * scale
	self.disabled_cost_panel.size.y = self.disabled_cost_panel.size.y * scale
	self.disabled_cost_panel.pos = v(35 * scale, 55 * scale)

	self:add_child(self.disabled_cost_panel)

	local disabled_price_value = KImageView:new("Disabled_Upgrades_Icons_PriceTag_Nm_000" .. data_values.price, nil, scale)

	disabled_price_value.size.x = disabled_price_value.size.x * scale
	disabled_price_value.size.y = disabled_price_value.size.y * scale
	disabled_price_value.anchor = v(disabled_price_value.size.x / 2, disabled_price_value.size.y / 2)
	disabled_price_value.pos = v(self.cost_panel.size.x / 2 + 4 * scale, self.cost_panel.size.y / 2)

	self.disabled_cost_panel:add_child(disabled_price_value)

	self.cost_panel.propagate_on_click = true
	self.disabled_cost_panel.propagate_on_click = true
	self.over_circle.hidden = true
	self.bought_circle.hidden = true
	self.bought = false
	self.grey_out = true
	self.cost_panel.hidden = true
end

function UpgradeButtons:on_enter()
	if not self.bought and not self.grey_out then
		self.over_circle.hidden = false
	end

	local line_key = UPGR.list_id

	screen_map.upgrades:set_tip_panel(_("UPGRADE_" .. line_key .. "_" .. self.my_id .. "_NAME"), _("UPGRADE_" .. line_key .. "_" .. self.my_id .. "_DESCRIPTION"), self.data_values.price)
end

function UpgradeButtons:on_exit()
	self.over_circle.hidden = true

	screen_map.upgrades:hide_tip_panel()
end

function UpgradeButtons:grey_me()
	self.grey_out = true

	self:disable()

	self.cost_panel.hidden = true
	self.disabled_cost_panel.hidden = false
	self.bought = false
	self.bought_circle.hidden = true
	self.over_circle.hidden = true
end

function UpgradeButtons:ungrey_me()
	self.grey_out = false

	self:enable()

	self.cost_panel.hidden = false
	self.disabled_cost_panel.hidden = true
	self.bought = false
	self.bought_circle.hidden = true
	self.over_circle.hidden = true
end

function UpgradeButtons:on_click(button, x, y)
	if IS_ANDROID and not self._android_checked then
		self._android_checked = true
		return
	end
	if not self.grey_out and not self.bought and screen_map.upgrades:rest_stars(self.data_values.price) then
		S:queue("GUIBuyUpgrade")
		screen_map.upgrades:hide_tip_panel()
		self:set_bought()
		screen_map.upgrades:upgrade_bought(self.data_values.class, self.data_values.level, self.data_values.price)

		self.explotion = KImageView:new()
		-- -17.5
		self.explotion.pos = v(-22, -22)
		self.explotion.animation = {
			to = 18,
			prefix = "Upgrades_Icons_buyFx",
			from = 1
		}
		self.explotion.ts = 0

		self:add_child(self.explotion)
		timer:tween(0.6, nil, {}, "linear", function()
			self:remove_child(self.explotion)

			self.explotion = nil
		end)
	elseif self.bought then
		S:queue("GUIBuyUpgrade")
		screen_map.upgrades:hide_tip_panel()
		self:ungrey_me()
		screen_map.upgrades:upgrade_bought(self.data_values.class, self.data_values.level - 1, self.data_values.price)
	end
	if IS_ANDROID then
		self._android_checked = nil
	end
end

function UpgradeButtons:set_bought()
	self.cost_panel.hidden = true
	self.disabled_cost_panel.hidden = true
	self.bought = true
	self.bought_circle.hidden = false
	self.over_circle.hidden = true

	self:enable()

	return self.data_values.price
end

EncyclopediaTabLabel = class("EncyclopediaTabLabel", GGShaderLabel)

function EncyclopediaTabLabel:initialize(text, selected, rotation)
	GGShaderLabel.initialize(self, V.v(62, 18))

	self.font_name = CJK("body", nil, nil, "h_noti")
	self.font_size = 16
	self.font_align = "center"
	self.anchor.x, self.anchor.y = self.size.x / 2, self.size.y / 2
	self.r = rotation or 4 * math.pi / 180
	self.text = text
	self.fit_lines = 1
	self.shaders = {"p_glow"}

	if selected then
		self.colors.text = {224, 242, 253, 255}
		self.shader_args = {{
			thickness = 2,
			glow_color = {0.03137254901960784, 0.12549019607843137, 0.1803921568627451, 1}
		}}
	else
		self.shader_args = {{
			thickness = 2,
			glow_color = {0.29411764705882354, 0.13725490196078433, 0.06666666666666667, 1}
		}}
		self.colors.text = {198, 134, 95, 255}
	end
end

local encyclopedia_view_size_map = {
	tower_detail = v(260, 250),
	tower_special_icon = v(58, 57)
}

-- 前置声明：实现见下方缩略图边框工具区（缓存持有图集纹理，需在建视图时清空）
local reset_thumb_caches

EncyclopediaView = class("EncyclopediaView", PopUpView)

function EncyclopediaView:initialize(sw, sh)
	-- perf.tmp_start("EncyclopediaView:initialize")
	PopUpView.initialize(self, V.v(sw, sh))
	reset_thumb_caches()

	self.scale = V.vv(1.2)
	self.back = KView:new(V.v(sw, sh))
	self.back.pos = v(0, 0)
	self.back.anchor = v(sw / 2, sh / 2)

	self:add_child(self.back)

	self.back.alpha = 0

	local hf = sw / 2 - 700

	self.hf = hf
	self.tower_button = KImageButton:new("encyclopedia_buttons_notxt_0002", "encyclopedia_buttons_notxt_0003", "encyclopedia_buttons_notxt_0003")
	self.tower_button.pos = v(hf + 300, 100)

	self.back:add_child(self.tower_button)

	self.tower_button.hidden = true

	function self.tower_button.on_click()
		S:queue("GUIButtonCommon")

		self.enemies_button.hidden = false
		self.enemies_selected.hidden = true
		self.tower_selected.hidden = false
		self.tower_button.hidden = true

		self:load_towers(1)
	end

	-- 防御塔书签：未选中状态
	local tl = EncyclopediaTabLabel:new(_("Towers"), false)

	tl.pos.x, tl.pos.y = 56, 86

	self.tower_button:add_child(tl)

	self.tower_selected = KImageView:new("encyclopedia_buttons_notxt_0001")
	self.tower_selected.pos = v(hf + 300, 100)

	self.back:add_child(self.tower_selected)

	-- 防御塔书签：已选中状态
	local tl = EncyclopediaTabLabel:new(_("Towers"), true)

	tl.pos.x, tl.pos.y = 56, ISW(81, "zh-Hans", 81)

	self.tower_selected:add_child(tl)

	self.enemies_button = KImageButton:new("encyclopedia_buttons_notxt_0005", "encyclopedia_buttons_notxt_0006", "encyclopedia_buttons_notxt_0006")
	self.enemies_button.pos = v(hf + 400, 90)

	self.back:add_child(self.enemies_button)

	function self.enemies_button.on_click()
		S:queue("GUIButtonCommon")

		self.enemies_button.hidden = true
		self.enemies_selected.hidden = false
		self.tower_selected.hidden = true
		self.tower_button.hidden = false

		self:load_creeps(1)

		if self.right_panel then
			self.back:remove_child(self.right_panel)

			self.right_panel = nil
		end

		self:detail_creep(1)
	end

	-- 敌人书签：未选中状态
	local tl = EncyclopediaTabLabel:new(_("Enemies"), false, 2 * math.pi / 180)

	tl.pos.x, tl.pos.y = 56, ISW(88, "zh-Hans", 90)

	self.enemies_button:add_child(tl)

	self.enemies_selected = KImageView:new("encyclopedia_buttons_notxt_0004")
	self.enemies_selected.pos = v(hf + 400, 90)

	self.back:add_child(self.enemies_selected)

	self.enemies_selected.hidden = true

	-- 敌人书签：已选中状态
	local tl = EncyclopediaTabLabel:new(_("Enemies"), true, 2 * math.pi / 180)

	tl.pos.x, tl.pos.y = 56, 81

	self.enemies_selected:add_child(tl)

	self.backback = KImageView:new("encyclopedia_bg")
	self.backback.anchor = v(self.backback.size.x / 2, self.backback.size.y / 2)
	self.backback.pos = v(sw / 2, sh / 2)

	self.back:add_child(self.backback)

	local close_button = KImageButton:new("levelSelect_closeBtn_0001", "levelSelect_closeBtn_0002", "levelSelect_closeBtn_0003")

	close_button.pos = v(self.backback.size.x - 52, 16)
	self.close_button = close_button

	self.backback:add_child(close_button)

	function self.close_button.on_click()
		S:queue("GUIButtonCommon")
		self:hide()
	end

-- perf.tmp_stop("EncyclopediaView:initialize")
end

function EncyclopediaView:show()
	EncyclopediaView.super.show(self)

	local user_data = storage:load_slot()
	local gen_upgrades = user_data.upgrades[screen_map.upgrade_gen_id]
	E:Load()
	UPGR:set_levels(gen_upgrades.levels)

	local key = gen_upgrades.list_id

	if not UPGR.list[key] then
		key = "1"
	end

	UPGR:set_list_id(key)
	DI:set_level(screen_map.user_data.difficulty)
	UPGR:patch_templates(6)
	SPELLS:set_selected(user_data.spell_power_id)
	DI:set_spell_hp_factor(SPELLS:hp_factor())
	DI:patch_templates()
	E:patch_config(configer.config())
	self:load_towers(1)

	self.enemies_button.hidden = false
	self.enemies_selected.hidden = true
	self.tower_selected.hidden = false
	self.tower_button.hidden = true
end

-- 复用一个老页码框贴图：Builtin 的 encyclopedia_pageNbr_0001..0005 把数字烘焙在
-- 贴图里，只够 5 页。这里先用 replace 混合把中间的数字抹掉，得到一张“只有花边
-- 外框、中间透明”的空白页码框；再在运行时绘制状态底色和数字。这样既复用了老美术，
-- 又能支持任意页数，样式也与原版一致。
local ENCYCLOPEDIA_PAGE_BTN_SLOT = 40
-- 一屏最多显示的书页按钮数（含首尾翻页箭头），超出后窗口化滑动
local ENCYCLOPEDIA_PAGE_MAX_SLOTS = 11

local PAGE_NBR_SOURCE = "encyclopedia_pageNbr_0001"
-- 页码框固定逻辑尺寸（与原贴图 44x42 一致），不随图集/DPI 变化
local PAGE_BTN_W = 44
local PAGE_BTN_H = 42
-- 内框（数字所在区域）占整张图的比例，用于抹除数字与绘制状态底色。
-- 实测原图内框为 x=10..32、y=9..32（44x42 中），即 23x24。
local PAGE_INNER_FRAC = {10 / 44, 9 / 42, 23 / 44, 24 / 42}
local PAGE_FILL = {
	over = {255, 255, 0, 255},
	selected = {99, 89, 49, 255},
	disabled = {45, 40, 30, 160}
}
local PAGE_FONT = {
	normal = {99, 81, 49, 255},
	over = {165, 136, 16, 255},
	selected = {247, 231, 0, 255},
	disabled = {160, 145, 115, 180}
}

local page_clean_frame

--- 从内置页码框贴图生成“无数字”的空白框，只做一次并缓存。
local function get_clean_page_frame()
	if page_clean_frame then
		return page_clean_frame
	end

	local ss = I:s(PAGE_NBR_SOURCE)
	local atlas = I:i(ss.atlas)
	local _, _, qw, qh = ss.quad:getViewport()
	local w, h = PAGE_BTN_W, PAGE_BTN_H
	-- 贴图 quad 缩放到固定逻辑尺寸，规避图集分辨率/DPI 差异
	local sx, sy = w / qw, h / qh
	local ix, iy = math.floor(PAGE_INNER_FRAC[1] * w), math.floor(PAGE_INNER_FRAC[2] * h)
	local iw, ih = math.floor(PAGE_INNER_FRAC[3] * w), math.floor(PAGE_INNER_FRAC[4] * h)
	local canvas = G.newCanvas(w, h, {
		dpiscale = 1
	})

	G.push("all")
	G.setCanvas(canvas)
	G.clear(0, 0, 0, 0)
	G.setBlendMode("replace", "premultiplied")
	G.setColor(1, 1, 1, 1)
	G.draw(atlas, ss.quad, ss.trim[0] * sx, ss.trim[1] * sy, 0, sx, sy)

	-- 用 replace 混合把数字区域清成透明，保留花边外框
	G.setColor(0, 0, 0, 0)
	G.rectangle("fill", ix, iy, iw, ih)
	G.setBlendMode("alpha", "alphamultiply")
	G.setCanvas()
	G.pop()

	local image = G.newImage(canvas:newImageData())

	canvas:release()

	page_clean_frame = {
		image = image,
		w = w,
		h = h,
		ix = ix,
		iy = iy,
		iw = iw,
		ih = ih
	}

	return page_clean_frame
end

--- 页码/箭头按钮：复用老页码框（数字已抹除），运行时叠加状态底色和文字。
function EncyclopediaView:make_page_button(text, selected, enabled, on_click)
	local frame = get_clean_page_frame()
	local b = KView:new(V.v(frame.w, frame.h))
	local label = GGLabel:new(V.v(frame.w, frame.h))

	label.font_name = "h_book"
	label.font_size = #text <= 1 and 20 or (#text == 2 and 15 or 11)
	label.text_align = "center"
	label.vertical_align = "middle"
	label.text = text
	label.fit_lines = 1
	label.propagate_on_click = true

	b:add_child(label)

	function b:set_page_state(state)
		self._page_state = state
		self._page_fill = PAGE_FILL[state]
		label.colors.text = PAGE_FONT[state] or PAGE_FONT.normal
	end

	function b:_draw_self()
		local pr, pg, pb, pa = G.getColor()

		G.setColor(1, 1, 1, pa)
		G.draw(frame.image, 0, 0)

		if self._page_fill then
			local f = self._page_fill

			G.setColor(f[1] / 255, f[2] / 255, f[3] / 255, f[4] / 255 * pa)
			G.rectangle("fill", frame.ix, frame.iy, frame.iw, frame.ih)
		end

		G.setColor(pr, pg, pb, pa)
	end

	if not enabled then
		b:set_page_state("disabled")
	elseif selected then
		b:set_page_state("selected")
	else
		b:set_page_state("normal")

		function b.on_enter()
			if b._page_state == "normal" then
				b:set_page_state("over")
			end
		end

		function b.on_exit()
			if b._page_state == "over" then
				b:set_page_state("normal")
			end
		end

		if on_click then
			function b.on_click()
				S:queue("GUIButtonCommon")
				on_click()
			end
		end
	end

	return b
end

--- 创建单个页码按钮：统一复用老框样式，页数无上限。
function EncyclopediaView:create_page_button(page, current, on_select)
	if page == current then
		return self:make_page_button(tostring(page), true, true, nil)
	end

	return self:make_page_button(tostring(page), false, true, function()
		on_select(page)
	end)
end

--- 构建百科页码栏。total_pages 无上限：页数多时显示滑动窗口与首尾翻页箭头。
function EncyclopediaView:build_page_bar(parent, total_pages, current_index, on_select)
	self.page_buttons = {}

	if total_pages < 1 then
		return
	end

	local by = 530
	local bx = 192
	local max_slots = math.min(total_pages, ENCYCLOPEDIA_PAGE_MAX_SLOTS)
	local needs_arrows = total_pages > ENCYCLOPEDIA_PAGE_MAX_SLOTS
	local number_slots = needs_arrows and max_slots - 2 or max_slots
	local first_number = 1

	if needs_arrows then
		first_number = current_index - math.floor((number_slots - 1) / 2)
		first_number = math.max(1, math.min(first_number, total_pages - number_slots + 1))
	end

	local slots = {}

	if needs_arrows then
		slots[#slots + 1] = {
			text = "<",
			enabled = current_index > 1,
			page = math.max(1, current_index - number_slots)
		}
	end

	for page = first_number, first_number + number_slots - 1 do
		slots[#slots + 1] = {
			page = page
		}
	end

	if needs_arrows then
		slots[#slots + 1] = {
			text = ">",
			enabled = current_index < total_pages,
			page = math.min(total_pages, current_index + number_slots)
		}
	end

	local start_x = bx - ENCYCLOPEDIA_PAGE_BTN_SLOT * (#slots - 1) / 2

	for i, slot in ipairs(slots) do
		local b

		if slot.text then
			b = self:make_page_button(slot.text, false, slot.enabled, function()
				on_select(slot.page)
			end)
		else
			b = self:create_page_button(slot.page, current_index, on_select)
		end

		b.anchor = v(b.size.x / 2, b.size.y / 2)
		b.pos = v(start_x + ENCYCLOPEDIA_PAGE_BTN_SLOT * (i - 1), by)

		parent:add_child(b)
		table.insert(self.page_buttons, b)
	end
end

-- 图鉴塔/敌缩略图统一边框：
-- 官方缩略图自带奶油色边框(255,251,222)，插件图则可能没有。这里在运行时把精灵
-- 画到 canvas 再回读像素（DDS 压缩纹理无法直接 getData），用“连续同色边框带”
-- 判断是否带框。边框不再使用美术贴图，而是三态共用同一固定逻辑尺寸（外框/内框/
-- 边框粗细完全一致），只更换颜色，避免原 over/select 环粗细不一的问题：
--   带框图 -> 按 quad 比例裁掉自带边框+底部投影后，拉伸填充内框；
--   无框图 -> 整体包围盒拉伸填充内框。
-- 统一 clip 到内框开口，采用填充（拉伸）保证内容铺满、不会在某些方向露出原边框。
local THUMB_DETECT_FRAC = 0.8
local THUMB_DETECT_MAX_INSET = 14
local THUMB_DETECT_MAX_SKIP = 3
local THUMB_DETECT_MIN_CHANNEL = 170 / 255
local THUMB_DETECT_MIN_ALPHA = 200 / 255
local THUMB_SOLID_ALPHA = 210 / 255

local thumb_info_cache = {}
local thumb_frame_cache = {}

local thumb_frame_sources = {
	tower = {
		source = "encyclopedia_tower_thumbs_0001",
		lock = "encyclopedia_tower_thumbs_lock",
		cell_scale = 1,
		-- 外框固定逻辑尺寸，不随图集/DPI 变化（原来的 tower_thumb 也是固定 84x78）
		outer_w = 80,
		outer_h = 76,
		-- 视觉边框厚度（逻辑像素），三态一致
		border = 5,
		-- 从贴图 quad 各边裁掉多少（相对 quad，规避透明边距差异），去掉自带边框+底部投影
		crop = {
			top = 6,
			bottom = 10,
			left = 9,
			right = 8
		}
	},
	creep = {
		source = "encyclopedia_creep_thumbs_0001",
		lock = "encyclopedia_creep_thumbs_lock",
		cell_scale = 0.75,
		outer_w = 56,
		outer_h = 54,
		border = 4,
		crop = {
			top = 4,
			bottom = 7,
			left = 7,
			right = 7
		}
	}
}

-- 三态边框颜色（同一几何，仅换色）+ 外描边颜色
local THUMB_FRAME_COLORS = {
	normal = {255, 251, 222, 255},
	hover = {247, 243, 181, 255},
	select = {255, 219, 51, 255}
}
local THUMB_FRAME_OUTLINE = {140, 125, 90, 255}

local function thumb_is_light(r, g, b, a)
	return a >= THUMB_DETECT_MIN_ALPHA and r >= THUMB_DETECT_MIN_CHANNEL and g >= THUMB_DETECT_MIN_CHANNEL and b >= THUMB_DETECT_MIN_CHANNEL
end

--- 清空缓存：缓存里持有图集纹理引用，图集重载后必须重建。
reset_thumb_caches = function()
	thumb_info_cache = {}
	thumb_frame_cache = {}
end

--- 分析一张缩略图精灵，返回内容矩形与是否带框。结果按精灵名缓存。
local function analyze_thumb_sprite(name)
	local cached = thumb_info_cache[name]

	if cached ~= nil then
		return cached or nil
	end

	local ss = I:s(name)

	if not ss then
		thumb_info_cache[name] = false

		return nil
	end

	local image = I:i(ss.atlas)
	local qx, qy, qw, qh = ss.quad:getViewport()
	local canvas = G.newCanvas(qw, qh)

	G.push("all")
	G.setCanvas(canvas)
	G.clear(0, 0, 0, 0)
	G.setBlendMode("replace", "premultiplied")
	G.setColor(1, 1, 1, 1)
	G.draw(image, ss.quad, 0, 0, 0, 1)
	G.setBlendMode("alpha", "alphamultiply")
	G.setCanvas()
	G.pop()

	if KRDOVE_TEST_MODE then
		love.graphics.present()
	end

	local data = canvas:newImageData()

	canvas:release()

	-- 一次性读入像素：light 为“边框色候选”判定，solid 用于求不透明包围盒
	local light = table.new and table.new(qw * qh, 0) or {}
	local x0, y0, x1, y1 = qw, qh, -1, -1

	for y = 0, qh - 1 do
		local row = y * qw

		for x = 0, qw - 1 do
			local r, g, b, a = data:getPixel(x, y)
			local i = row + x + 1

			light[i] = thumb_is_light(r, g, b, a)

			if a >= THUMB_SOLID_ALPHA then
				if x < x0 then
					x0 = x
				end
				if y < y0 then
					y0 = y
				end
				if x > x1 then
					x1 = x
				end
				if y > y1 then
					y1 = y
				end
			end
		end
	end

	local framed = false
	local insets = {0, 0, 0, 0}

	if x1 >= x0 and y1 >= y0 then
		local function band_fraction(dir, k)
			local total, hits = 0, 0

			if dir == 1 or dir == 2 then
				local y = dir == 1 and y0 + k or y1 - k
				local row = y * qw

				for x = x0, x1 do
					total = total + 1

					if light[row + x + 1] then
						hits = hits + 1
					end
				end
			else
				local x = dir == 3 and x0 + k or x1 - k

				for y = y0, y1 do
					total = total + 1

					if light[y * qw + x + 1] then
						hits = hits + 1
					end
				end
			end

			return total > 0 and hits / total or 0
		end

		for dir = 1, 4 do
			local k = 0
			local skipped = 0

			while k < THUMB_DETECT_MAX_INSET and band_fraction(dir, k) < THUMB_DETECT_FRAC and skipped < THUMB_DETECT_MAX_SKIP do
				k = k + 1
				skipped = skipped + 1
			end

			local run = 0

			while k < THUMB_DETECT_MAX_INSET and band_fraction(dir, k) >= THUMB_DETECT_FRAC do
				run = run + 1
				k = k + 1
			end

			insets[dir] = run >= 2 and k or 0
		end

		framed = math.max(insets[1], insets[2], insets[3], insets[4]) >= 2
	end

	-- 内容矩形统一取不透明包围盒：带框图整体填充外框（自带边框被我们的框盖住），
	-- 无框图整体填充内框。这样不依赖逐边检测，避免雪地等内容导致边框残留。
	local cx, cy, cw, ch

	if x1 < x0 or y1 < y0 then
		cx, cy, cw, ch = 0, 0, 0, 0
	else
		cx, cy, cw, ch = x0, y0, x1 - x0 + 1, y1 - y0 + 1
	end

	local info = {
		image = image,
		tex_w = image:getWidth(),
		tex_h = image:getHeight(),
		qx = qx,
		qy = qy,
		qw = qw,
		qh = qh,
		bx = cx,
		by = cy,
		bw = cw,
		bh = ch,
		framed = framed
	}

	thumb_info_cache[name] = info

	return info
end

--- 构建某类（tower/creep）的统一边框几何：三态共用同一固定外框/内框/粗细。
local function get_thumb_frame(kind)
	if thumb_frame_cache[kind] then
		return thumb_frame_cache[kind]
	end

	local cfg = thumb_frame_sources[kind]
	local ss = I:s(cfg.source)
	local _, _, sqw, sqh = ss.quad:getViewport()
	-- 外框/边框用固定逻辑像素（与平台、图集分辨率、DPI 无关）；
	-- crop 存成占 quad 的比例，绘制时按各自精灵的 quad 尺寸换算，保证成比例。
	local outer_w = cfg.outer_w
	local outer_h = cfg.outer_h
	local border = math.max(1, cfg.border)
	local frame = {
		outer_w = outer_w,
		outer_h = outer_h,
		cell_scale = cfg.cell_scale,
		inner_x = border,
		inner_y = border,
		inner_w = outer_w - 2 * border,
		inner_h = outer_h - 2 * border,
		crop_frac = {
			top = cfg.crop.top / sqh,
			bottom = cfg.crop.bottom / sqh,
			left = cfg.crop.left / sqw,
			right = cfg.crop.right / sqw
		}
	}
	local ix, iy, iw, ih = frame.inner_x, frame.inner_y, frame.inner_w, frame.inner_h

	-- 烘焙三态纯色边框（中心透明，供内容透出）。显式 dpiscale=1，避免高 DPI 平台被额外缩放
	local borders = {}

	for state, color in pairs(THUMB_FRAME_COLORS) do
		local canvas = G.newCanvas(outer_w, outer_h, {
			dpiscale = 1
		})

		G.push("all")
		G.setCanvas(canvas)
		G.clear(0, 0, 0, 0)
		G.setBlendMode("replace", "premultiplied")
		G.setColor(color[1] / 255, color[2] / 255, color[3] / 255, 1)
		G.rectangle("fill", 0, 0, outer_w, outer_h)
		G.setColor(0, 0, 0, 0)
		G.rectangle("fill", ix, iy, iw, ih)
		G.setBlendMode("alpha", "alphamultiply")

		G.setLineWidth(1)
		G.setColor(THUMB_FRAME_OUTLINE[1] / 255, THUMB_FRAME_OUTLINE[2] / 255, THUMB_FRAME_OUTLINE[3] / 255, 1)
		G.rectangle("line", 0.5, 0.5, outer_w - 1, outer_h - 1)
		G.setLineWidth(1)
		G.setCanvas()
		G.pop()

		if KRDOVE_TEST_MODE then
			love.graphics.present()
		end

		borders[state] = G.newImage(canvas:newImageData())

		canvas:release()
	end

	frame.borders = borders

	thumb_frame_cache[kind] = frame

	return frame
end

--- 创建一个统一边框的缩略图格子。state: normal / hover / select。
function EncyclopediaView:create_thumb_cell(kind, sprite_name, pos)
	local frame = get_thumb_frame(kind)
	local info = analyze_thumb_sprite(sprite_name)
	local b = KView:new(V.v(frame.outer_w, frame.outer_h))

	b._state = "normal"
	b.anchor = v(frame.outer_w / 2, frame.outer_h / 2)
	b.pos = pos
	b.scale = v(frame.cell_scale, frame.cell_scale)

	-- 预计算内容裁剪 quad：带框图按各边 crop 去掉自带边框+底部投影，无框图取整个包围盒
	local content_quad, content_w, content_h

	if info and info.bw > 0 and info.bh > 0 then
		local bx, by, bw, bh

		if info.framed then
			-- 相对 quad 按比例裁剪：所有官方缩略图画框在 quad 内位置一致，
			-- 且不依赖图集分辨率，规避透明边距/写死像素的问题。
			local c = frame.crop_frac

			bx = math.floor(c.left * info.qw + 0.5)
			by = math.floor(c.top * info.qh + 0.5)
			bw = math.max(1, info.qw - bx - math.floor(c.right * info.qw + 0.5))
			bh = math.max(1, info.qh - by - math.floor(c.bottom * info.qh + 0.5))
		else
			bx, by, bw, bh = info.bx, info.by, info.bw, info.bh
		end

		content_quad = G.newQuad(info.qx + bx, info.qy + by, bw, bh, info.tex_w, info.tex_h)
		content_w, content_h = bw, bh
	end

	function b:_draw_self()
		local pr, pg, pb, pa = G.getColor()

		-- 1) 内容：拉伸填充内框，统一 clip 到内框开口，绝不溢出
		if info and content_quad then
			G.stencil(function()
				G.rectangle("fill", frame.inner_x, frame.inner_y, frame.inner_w, frame.inner_h)
			end)
			G.setStencilTest("greater", 0)
			G.setColor(1, 1, 1, pa)
			G.draw(info.image, content_quad, frame.inner_x, frame.inner_y, 0, frame.inner_w / content_w, frame.inner_h / content_h)
			G.setStencilTest()
		end

		-- 2) 纯色边框（中心透明），alpha 跟随父级淡出
		G.setColor(1, 1, 1, pa)
		G.draw(frame.borders[self._state] or frame.borders.normal, 0, 0)

		G.setColor(pr, pg, pb, pa)
	end

	return b
end

function EncyclopediaView:load_towers(index)
	if self.creep then
		self.creep.hidden = true
	end

	if self.towers then
		self.back:remove_child(self.towers)
	end

	self.towers = KView:new(V.v(366, 444))
	self.towers.pos = v(self.hf + 310, 200)

	self.back:add_child(self.towers)

	local title = GGLabel:new(V.v(self.towers.size.x, 70))

	title.pos.y = 32
	title.font_name = "h_book"
	title.font_size = 40
	title.font_align = "center"
	title.colors.text = {100, 89, 51, 255}
	title.text = _("Towers")

	self.towers:add_child(title)

	local title_w = title:get_text_width(title.text)
	local deco_y = 60
	local left_deco = KImageView:new("encyclopedia_rightArt")

	left_deco.pos = v(self.towers.size.x / 2 - title_w / 2 - 10, deco_y)
	left_deco.anchor = v(left_deco.size.x, left_deco.size.y / 2)

	self.towers:add_child(left_deco)

	local right_deco = KImageView:new("encyclopedia_rightArt")

	right_deco.pos = v(self.towers.size.x / 2 + title_w / 2 + 13, deco_y)
	right_deco.anchor = v(right_deco.size.x, right_deco.size.y / 2)
	right_deco.scale.x = -1

	self.towers:add_child(right_deco)

	self._selected_cell = nil

	local tower_count = #screen_map.tower_data
	local towers_per_page = 20
	local first_cell

	for d = 1, towers_per_page do
		local i = d + (index - 1) * towers_per_page

		if i <= tower_count then
			local t = screen_map.tower_data[i]
			local image_name
			local locked = table.find(screen_map.user_data.locked_towers, t.name) ~= nil

			if locked then
				image_name = thumb_frame_sources.tower.lock
			elseif t.thumb_image_name then
				image_name = t.thumb_image_name
			else
				local f = string.format("encyclopedia_tower_thumbs_%04i", t.icon)
				image_name = U.splicing_from_kr(t.from_kr, f)
			end

			local off_y = 120
			local cell = self:create_thumb_cell("tower", image_name, v(math.fmod(d - 1, 4) * 88 + 50, math.floor((d - 1) / 4) * 85 + off_y))

			self.towers:add_child(cell)

			if not first_cell then
				first_cell = cell
			end

			if not locked then
				function cell.on_enter()
					cell._state = "hover"
				end

				function cell.on_exit()
					cell._state = self._selected_cell == cell and "select" or "normal"
				end

				function cell.on_click()
					S:queue("GUINotificationPaperOver")

					if self._selected_cell and self._selected_cell ~= cell then
						self._selected_cell._state = "normal"
					end

					self._selected_cell = cell
					cell._state = "select"

					if self.detail_tower_level == 2 then
						self:detail_tower_second(i)
					else
						self:detail_tower(i)
					end
				end
			end
		end
	end

	if first_cell then
		first_cell._state = "select"
		self._selected_cell = first_cell
	end

	local total_pages = math.ceil(tower_count / towers_per_page)

	self:build_page_bar(self.towers, total_pages, index, function(page)
		self:load_towers(page)
	end)

	if self.detail_tower_level == 2 then
		self:detail_tower_second((index - 1) * towers_per_page + 1)
	else
		self:detail_tower((index - 1) * towers_per_page + 1)
	end
end

function EncyclopediaView:detail_tower(index)
	self.detail_tower_level = 1

	local t = screen_map.tower_data[index]

	if self.right_panel then
		self.back:remove_child(self.right_panel)

		self.right_panel = nil
	end

	self.right_panel = KView:new(V.v(600, 700))
	self.right_panel.pos = v(self.sw / 2 - 30, 200)
	self.right_panel.propagate_on_click = true

	self.back:add_child(self.right_panel)

	local tower_name = t.name
	local dt = E:create_entity(tower_name)
	local di = dt.info.fn(dt)
	local title_label = GGLabel:new(V.v(280, 50))

	title_label.pos = v(300, 44)
	title_label.anchor.x = title_label.size.x / 2
	title_label.font_name = "h_book"
	title_label.font_size = 22
	title_label.colors.text = {148, 94, 58, 255}
	title_label.text = _(string.upper(dt.info.i18n_key or tower_name) .. "_NAME")
	title_label.text_align = "center"
	title_label.fit_lines = 1

	local title_width = title_label:get_wrap_lines()

	self.right_panel:add_child(title_label)

	local left_decoration = KImageView:new("encyclopedia_rightArt")

	left_decoration.pos = v(300 - title_width / 2 - 10, 60)
	left_decoration.anchor = v(left_decoration.size.x, left_decoration.size.y / 2)
	left_decoration.scale.x = 0.7

	self.right_panel:add_child(left_decoration)

	local right_decoration = KImageView:new("encyclopedia_rightArt")

	right_decoration.pos = v(300 + title_width / 2 + 10, 60)
	right_decoration.anchor = v(left_decoration.size.x, right_decoration.size.y / 2)
	right_decoration.scale.x = -0.7

	self.right_panel:add_child(right_decoration)

	local image_name
	if t.detail_image_name then
		image_name = t.detail_image_name
	else
		image_name = string.format("encyclopedia_towers_%04i", t.detail_icon)
		image_name = U.splicing_from_kr(t.from_kr, image_name)
	end
	local ss = I:s(image_name)
	local target_size = encyclopedia_view_size_map["tower_detail"]
	local image_scale = 1
	if target_size then
		local scale_x = target_size.x / ss.ref_scale / ss.size[0]
		local scale_y = target_size.y / ss.ref_scale / ss.size[1]
		image_scale = math.min(scale_x, scale_y)
	end
	local portrait
	if image_scale == 1 then
		portrait = KImageView:new(image_name)
	else
		portrait = KImageView:new(image_name, target_size, image_scale)
	end

	portrait.anchor = v(portrait.size.x / 2, portrait.size.y / 2)
	portrait.pos = v(300, 175)
	portrait.scale = v(0.7, 0.708)

	self.right_panel:add_child(portrait)

	local over_portrait = KImageView:new("encyclopedia_frame")

	over_portrait.anchor = v(over_portrait.size.x / 2, over_portrait.size.y / 2)
	over_portrait.pos = v(300, 175)

	self.right_panel:add_child(over_portrait)

	local desc_label = GGLabel:new(V.v(330, 50))

	desc_label.pos = v(300, 280)
	desc_label.anchor = v(165, 0)
	desc_label.font_name = "body"
	desc_label.font_size = 16
	desc_label.line_height = CJK(0.85, nil, 1.1, 0.9)
	desc_label.colors.text = {0, 0, 0, 255}
	desc_label.text = _(string.upper(dt.info.i18n_key or tower_name) .. "_DESCRIPTION")
	desc_label.text_align = "center"
	desc_label.fit_lines = 3

	self.right_panel:add_child(desc_label)

	local frame = KImageView:new("encyclopedia_rightPages_0001")

	frame.anchor = v(frame.size.x / 2, 0)
	frame.pos = v(305, 352)

	self.right_panel:add_child(frame)

	local icons_list = {
		reload = 5,
		armor = 2,
		range = 6,
		health = 1,
		respawn = 4,
		dmg = 3,
		mdmg = 7
	}
	local stats_list

	if di.type == STATS_TYPE_TOWER_BARRACK then
		stats_list = {"health", "dmg", "armor", "respawn"}
	else
		stats_list = {"dmg", "reload", "range"}
	end

	local mx = 200
	local my = 380
	local band = require("bit").band

	for i, v in pairs(stats_list) do
		local image_name
		if v == "dmg" then
			image_name = damage_icons[band(DAMAGE_BASE_TYPES, di.damage_type or 0)] or damage_icons.default
		else
			image_name = "encyclopedia_icons_00" .. string.format("%02i", icons_list[v])
		end
		local icon = KImageView:new(image_name)

		icon.pos = V.v(mx, my)
		icon.anchor = V.v(icon.size.x / 2, icon.size.y / 2)

		self.right_panel:add_child(icon)

		local lwidth = #stats_list == 3 and i == 3 and 180 or 85
		local label = GGLabel:new(V.v(lwidth, 25))

		label.pos = V.v(mx + 20, my - 10)
		label.font_name = "body"
		label.font_size = 15
		label.text_align = "left"
		label.vertical_align = "middle"
		label.line_height = 0.75

		if v == "health" then
			label.text = U.safe_int_string(di.hp_max)
		elseif v == "armor" then
			-- label.text = GU.armor_value_desc(di.armor)
			label.text = U.safe_int_string(di.armor and di.armor * 100 or 0)
		elseif v == "dmg" or v == "mdmg" then
			label.text = U.safe_int_string(di.damage_min) .. "-" .. U.safe_int_string(di.damage_max)
		elseif v == "respawn" then
			label.text = string.format(_("%i sec."), di.respawn)
		elseif v == "reload" then
			-- label.text = GU.cooldown_value_desc(di.cooldown)
			label.text = U.safe_float_string(di.cooldown)
		elseif v == "range" then
			-- label.text = GU.range_value_desc(di.range)
			label.text = U.safe_int_string(di.range)
		end

		label.fit_lines = 2

		self.right_panel:add_child(label)

		mx = mx + 125

		if mx > 400 then
			mx = 200
			my = 420
		end
	end

	local specials = GGLabel:new(V.v(190, 26))

	specials.pos = v(300, 462)
	specials.anchor.x = specials.size.x / 2
	specials.text = _("Specials")
	specials.font_name = "h_book"
	specials.font_size = 20
	specials.text_align = "center"
	specials.colors.text = {116, 105, 66, 255}
	specials.fit_lines = 1

	self.right_panel:add_child(specials)

	local title_w = specials:get_text_width(specials.text)
	local left_deco = KImageView:new("encyclopedia_rightArt")

	left_deco.pos = v(self.right_panel.size.x / 2 - title_w / 2 - 10, specials.pos.y + 16)
	left_deco.anchor = v(left_deco.size.x, left_deco.size.y / 2)
	left_deco.alpha = 0.6
	left_deco.scale.x = 0.7

	self.right_panel:add_child(left_deco)

	local right_deco = KImageView:new("encyclopedia_rightArt")

	right_deco.pos = v(self.right_panel.size.x / 2 + title_w / 2 + 13, specials.pos.y + 16)
	right_deco.anchor = v(right_deco.size.x, right_deco.size.y / 2)
	right_deco.alpha = 0.6
	right_deco.scale.x = -0.7

	self.right_panel:add_child(right_deco)

	local special_label = GGLabel:new(V.v(300, 50))

	special_label.pos = v(300, 500)
	special_label.anchor = v(150, 0)
	special_label.font_name = "body"
	special_label.font_size = 15
	special_label.line_height = CJK(0.85, nil, 1.1, 0.9)
	special_label.colors.text = {0, 0, 0, 255}
	special_label.text = U.format_text_expr(_(string.upper(tower_name) .. "_SPECIAL"), {
		ent = dt
	})
	special_label.text_align = "center"
	special_label.fit_lines = 4

	self.right_panel:add_child(special_label)

	local detail_btn = GGOptionsButton:new(_("Skills"))

	detail_btn.pos = v(520, 650)

	self.right_panel:add_child(detail_btn)

	function detail_btn.on_click()
		S:queue("GUIButtonCommon")
		self:detail_tower_second(index)
	end
end

function EncyclopediaView:detail_tower_second(index)
	self.detail_tower_level = 2

	local t = screen_map.tower_data[index]

	if self.right_panel then
		self.back:remove_child(self.right_panel)

		self.right_panel = nil
	end

	self.right_panel = KView:new(V.v(600, 700))
	self.right_panel.pos = v(self.sw / 2 - 30, 200)
	self.right_panel.propagate_on_click = true

	self.back:add_child(self.right_panel)

	local tower_name = t.name
	local dt = E:create_entity(tower_name)
	local prefix = string.upper(dt.info.i18n_key or t.name)
	local tower_menus_data = require("kr1.data.tower_menus_data")

	local tower_data_in_menu = tower_menus_data[dt.tower.type]

	local specials = GGLabel:new(V.v(190, 26))

	specials.pos = v(300, 44)
	specials.anchor.x = specials.size.x / 2
	specials.text = _("Specials")
	specials.font_name = "h_book"
	specials.font_size = 20
	specials.text_align = "center"
	specials.colors.text = {116, 105, 66, 255}
	specials.fit_lines = 1

	self.right_panel:add_child(specials)

	local title_w = specials:get_text_width(specials.text)
	local left_deco = KImageView:new("encyclopedia_rightArt")

	left_deco.pos = v(self.right_panel.size.x / 2 - title_w / 2 - 10, specials.pos.y + 16)
	left_deco.anchor = v(left_deco.size.x, left_deco.size.y / 2)
	left_deco.alpha = 0.6
	left_deco.scale.x = 0.7

	self.right_panel:add_child(left_deco)

	local right_deco = KImageView:new("encyclopedia_rightArt")

	right_deco.pos = v(self.right_panel.size.x / 2 + title_w / 2 + 13, specials.pos.y + 16)
	right_deco.anchor = v(right_deco.size.x, right_deco.size.y / 2)
	right_deco.alpha = 0.6
	right_deco.scale.x = -0.7

	self.right_panel:add_child(right_deco)

	local power_names = {}

	for k, v in pairs(dt.powers) do
		table.insert(power_names, k)
	end

	table.sort(power_names)

	local tw = 360
	local iw = math.ceil(tw / #power_names)

	self.right_panel.power_buttons = {}

	for i, k in pairs(power_names) do
		local power = dt.powers[k]
		local px = 120 + (2 * i - 1) * iw / 2
		local tower_specials_fmt

		for _, item in pairs(tower_data_in_menu[1]) do
			if item.action_arg == k then
				tower_specials_fmt = item.image

				break
			end
		end

		local ss = I:s(tower_specials_fmt)
		local target_size = encyclopedia_view_size_map["tower_special_icon"]
		local image_scale = 1
		if target_size then
			local scale_x = target_size.x / ss.ref_scale / ss.size[0]
			local scale_y = target_size.y / ss.ref_scale / ss.size[1]
			image_scale = math.min(scale_x, scale_y)
		end

		local power_button = KImageButton:new(tower_specials_fmt)

		power_button.image_scale = 0.65 * image_scale
		power_button.pos = v(px, 90)
		power_button.size:copy(target_size)
		power_button.anchor = v(power_button.size.x * 0.65 / 2, power_button.size.y * 0.65 / 2)

		if i == 1 then
			self:show_skill_detail(prefix, k, power, t.from_kr, dt)

			power_button._selected = true
		else
			power_button:apply_disabled_tint()

			power_button._selected = false
		end

		function power_button.on_click()
			S:queue("GUIButtonCommon")
			power_button:remove_disabled_tint()

			power_button._selected = true

			self:show_skill_detail(prefix, k, power, t.from_kr, dt)

			for _, btn in pairs(self.right_panel.power_buttons) do
				if btn ~= power_button then
					btn:apply_disabled_tint()

					btn._selected = false
				end
			end
		end

		function power_button.on_enter()
			if not power_button._selected then
				power_button:remove_disabled_tint()
			end
		end

		function power_button.on_exit()
			if not power_button._selected then
				power_button:apply_disabled_tint()
			end
		end

		table.insert(self.right_panel.power_buttons, power_button)
		self.right_panel:add_child(power_button)

		local label = GGLabel:new(V.v(tw / #power_names, 50))

		label.pos = v(px, 110)
		label.anchor = v(label.size.x / 2, 0)
		label.font_name = "body"
		label.font_size = 14
		label.line_height = 0.85
		label.colors.text = {0, 0, 0, 255}

		if t.from_kr == 5 then
			label.text = _(string.upper(string.format("%s_%s_1_NAME", dt.info.i18n_key or tower_name, k)))
		else
			label.text = _(string.upper(string.format("%s_%s_NAME_1", dt.info.i18n_key or tower_name, k)))
		end

		label.text_align = "center"
		label.fit_lines = 2
		label.propagate_on_click = true

		self.right_panel:add_child(label)
	end

	local back_btn = GGOptionsButton:new(_("BACK"))

	back_btn.pos = v(520, 650)

	self.right_panel:add_child(back_btn)

	function back_btn.on_click()
		S:queue("GUIButtonCommon")
		self:detail_tower(index)
	end
end

function EncyclopediaView:show_skill_detail(prefix, power_name, power, from_kr, ent)
	if self.right_panel.detail_skill_panel then
		self.right_panel:remove_child(self.right_panel.detail_skill_panel)

		self.right_panel.detail_skill_panel = nil
	end

	self.right_panel.detail_skill_panel = KView:new(V.v(500, 300))

	local panel = self.right_panel.detail_skill_panel

	panel.pos = v(50, 100)
	panel.anchor = v(0, 0)

	local i_map = {_("MAP_UI_SKILL_LEVEL_1"), _("MAP_UI_SKILL_LEVEL_2"), _("MAP_UI_SKILL_LEVEL_3"), _("MAP_UI_SKILL_LEVEL_4")}
	local height = 150
	if power.max_level > 3 then
		height = height * 3 / power.max_level
	end
	local color_old = {193, 33, 33}
	local color_new = {63, 137, 45}
	local RichTextLabel = require("dove_modules.gui.rich_text_label")
	local text_diff = require("dove_modules.gui.text_utils")

	for i = 1, power.max_level do
		local offset_y = (i - 1) * height
		-- 技能名
		local name_label = GGLabel:new(V.v(400, 40))

		if i == 1 then
			name_label.text = string.format(_("MAP_UI_SKILL_LEVEL_PRICE_FMT"), i_map[i], power.price_base)
		else
			name_label.text = string.format(_("MAP_UI_SKILL_LEVEL_PRICE_FMT"), i_map[i], power.price_inc)
		end

		name_label.font_name = "h_book"
		name_label.font_size = 24
		name_label.text_align = "left"
		name_label.pos = v(50, 40 + offset_y)

		panel:add_child(name_label)

		-- 技能描述
		local desc_label = RichTextLabel:new(V.v(400, 140), nil, GGLabel.static.font_scale, GGLabel.static.ref_h)

		desc_label.font_size = 16
		desc_label.font_name = "body"
		desc_label.pos = v(50, 65 + offset_y)
		desc_label.line_height = 0.8
		desc_label.text_align = "left"
		desc_label.default_color = {0, 0, 0}

		if i == 1 then
			if from_kr == 5 then
				desc_label:set_text(text_diff.mark_number(U.format_text_expr(_(prefix .. "_" .. string.upper(power_name .. "_" .. i .. "_DESCRIPTION")), {
					level = i,
					ent = ent
				}), color_new))
			else
				desc_label:set_text(text_diff.mark_number(U.format_text_expr(_(prefix .. "_" .. string.upper(power_name .. "_DESCRIPTION_" .. i)), {
					level = i,
					ent = ent
				}), color_new))
			end
		else
			if from_kr == 5 then
				local last_desc = U.format_text_expr(_(prefix .. "_" .. string.upper(power_name .. "_" .. (i - 1) .. "_DESCRIPTION")), {
					level = i - 1,
					ent = ent
				})
				local current_desc = U.format_text_expr(_(prefix .. "_" .. string.upper(power_name .. "_" .. i .. "_DESCRIPTION")), {
					level = i,
					ent = ent
				})
				local diff_text = text_diff.create_diff_text(last_desc, current_desc, color_old, color_new)
				desc_label:set_text(diff_text)
			else
				local last_desc = U.format_text_expr(_(prefix .. "_" .. string.upper(power_name .. "_DESCRIPTION_" .. (i - 1))), {
					level = i - 1,
					ent = ent
				})
				local current_desc = U.format_text_expr(_(prefix .. "_" .. string.upper(power_name .. "_DESCRIPTION_" .. i)), {
					level = i,
					ent = ent
				})
				local diff_text = text_diff.create_diff_text(last_desc, current_desc, color_old, color_new)
				desc_label:set_text(diff_text)
			end
		end

		panel:add_child(desc_label)
	end

	self.right_panel:add_child(panel)
end

-- 加载一页的敌人图鉴资源
function EncyclopediaView:load_creeps(index)
	if self.creep then
		self.back:remove_child(self.creep)
	end

	if self.towers then
		self.towers.hidden = true
	end

	self.creep = KView:new(V.v(372, 444))
	self.creep.pos = v(self.hf + 310, 200)

	self.back:add_child(self.creep)

	self._selected_cell = nil

	local title = GGLabel:new(V.v(self.creep.size.x, 70))

	title.pos.y = 32
	title.font_name = "h_book"
	title.font_size = 40
	title.font_align = "center"
	title.colors.text = {100, 89, 51, 255}
	title.text = _("Enemies")

	self.creep:add_child(title)

	local title_w = title:get_text_width(title.text)
	local deco_y = 60
	local left_deco = KImageView:new("encyclopedia_rightArt")

	left_deco.pos = v(self.creep.size.x / 2 - title_w / 2 - 10, deco_y)
	left_deco.anchor = v(left_deco.size.x, left_deco.size.y / 2)

	self.creep:add_child(left_deco)

	local right_deco = KImageView:new("encyclopedia_rightArt")

	right_deco.pos = v(self.creep.size.x / 2 + title_w / 2 + 13, deco_y)
	right_deco.anchor = v(right_deco.size.x, right_deco.size.y / 2)
	right_deco.scale.x = -1

	self.creep:add_child(right_deco)

	local creeps_per_page = 64
	local encyclopedia_entries = GENS.encyclopedia_entries
	local max_creeps = #encyclopedia_entries
	local first_cell

	if not screen_map.user_data.seen then
		screen_map.user_data.seen = {}
	end

	for d = 1, creeps_per_page do
		local i = d + creeps_per_page * (index - 1)

		if i <= max_creeps then
			local entry = encyclopedia_entries[i]
			local enemy_thumb_fmt = entry.thumbnail

			local pos = v(math.fmod(d - 1, 8) * 47.25 + 35, math.floor((d - 1) / 8) * 47.25 + 140)
			local seen = screen_map.user_data.seen[entry.template_name] and true or false
			local cell = self:create_thumb_cell("creep", seen and enemy_thumb_fmt or thumb_frame_sources.creep.lock, pos)

			self.creep:add_child(cell)

			if not first_cell then
				first_cell = cell
			end

			if seen then
				function cell.on_enter()
					cell._state = "hover"
				end

				function cell.on_exit()
					cell._state = self._selected_cell == cell and "select" or "normal"
				end

				function cell.on_click()
					S:queue("GUINotificationPaperOver")

					if self._selected_cell and self._selected_cell ~= cell then
						self._selected_cell._state = "normal"
					end

					self._selected_cell = cell
					cell._state = "select"

					self:detail_creep(i)
				end
			end
		end
	end

	local total_pages = math.ceil(max_creeps / creeps_per_page)

	self:build_page_bar(self.creep, total_pages, index, function(page)
		self:load_creeps(page)
	end)

	local first_creep_entry = encyclopedia_entries[(index - 1) * creeps_per_page + 1]

	if first_creep_entry and screen_map.user_data.seen[first_creep_entry.template_name] then
		if first_cell then
			first_cell._state = "select"
			self._selected_cell = first_cell
		end

		self:detail_creep((index - 1) * creeps_per_page + 1)
	end
end

function EncyclopediaView:detail_creep(index)
	if self.right_panel then
		self.back:remove_child(self.right_panel)

		self.right_panel = nil
	end

	self.right_panel = KView:new(V.v(600, 700))
	self.right_panel.propagate_on_click = true
	self.right_panel.pos = v(self.sw / 2 - 30, 200)

	self.back:add_child(self.right_panel)

	local entry = GENS.encyclopedia_entries[index]
	local creep_name = entry.template_name
	-- 只读
	local ce = E:get_template(creep_name)
	local name_prefix = ce.info.i18n_key or string.upper(creep_name)
	local title_label = GGLabel:new(V.v(280, 50))

	title_label.pos = v(300, 44)
	title_label.anchor.x = title_label.size.x / 2
	title_label.font_name = "h_book"
	title_label.font_size = 22
	title_label.colors.text = {148, 94, 58, 255}
	title_label.text = _(name_prefix .. "_NAME")
	title_label.text_align = "center"
	title_label.fit_lines = 1

	local title_width = title_label:get_wrap_lines()

	self.right_panel:add_child(title_label)

	local left_decoration = KImageView:new("encyclopedia_rightArt")

	left_decoration.pos = v(300 - title_width / 2 - 10, 60)
	left_decoration.anchor = v(left_decoration.size.x, left_decoration.size.y / 2)
	left_decoration.scale.x = 0.7

	self.right_panel:add_child(left_decoration)

	local right_decoration = KImageView:new("encyclopedia_rightArt")

	right_decoration.pos = v(300 + title_width / 2 + 10, 60)
	right_decoration.anchor = v(left_decoration.size.x, right_decoration.size.y / 2)
	right_decoration.scale.x = -0.7

	self.right_panel:add_child(right_decoration)

	local enemy_fmt = entry.portrait

	local portrait = KImageView:new(enemy_fmt)

	portrait.anchor = v(portrait.size.x / 2, portrait.size.y / 2)
	portrait.pos = v(300, 175)
	portrait.scale = v(0.7, 0.708)

	self.right_panel:add_child(portrait)

	local over_portrait = KImageView:new("encyclopedia_frame")

	over_portrait.anchor = v(over_portrait.size.x / 2, over_portrait.size.y / 2)
	over_portrait.pos = v(300, 175)

	self.right_panel:add_child(over_portrait)

	local desc_label = GGLabel:new(V.v(330, 50))

	desc_label.pos = v(300, 280)
	desc_label.anchor = v(165, 0)
	desc_label.font_name = "body"
	desc_label.font_size = 16
	desc_label.line_height = CJK(1, nil, 1.1, 0.9)
	desc_label.colors.text = {0, 0, 0, 255}
	desc_label.text = _(name_prefix .. "_DESCRIPTION")
	desc_label.text_align = "center"
	desc_label.fit_lines = 3

	self.right_panel:add_child(desc_label)

	local frame = KImageView:new("encyclopedia_rightPages_0002")

	frame.anchor = v(frame.size.x / 2, 0)
	frame.pos = v(305, 360)

	self.right_panel:add_child(frame)

	local mx = 205
	local my = 380
	local ci = ce.info.fn(ce)
	local skill_table = {ci.hp_max, GU.damage_value_desc(ci.damage_min, ci.damage_max), string.format("%i", ci.armor * 100), string.format("%i", ci.magic_armor * 100), string.format("%i", ce.motion and ce.motion.max_speed or 0), (GU.lives_desc(ci.lives))}

	for i = 1, 6 do
		local desc_label = GGLabel:new(V.v(90, 50))

		desc_label.pos = v(mx + 20, my - 5)
		desc_label.anchor = v(0, 2)
		desc_label.font_name = "body"
		desc_label.font_size = 15
		desc_label.line_height = 2
		desc_label.text = skill_table[i]
		desc_label.text_align = "left"
		desc_label.fit_lines = 1

		self.right_panel:add_child(desc_label)

		mx = mx + 130

		if mx > 400 then
			mx = 200
			my = my + 30
		end
	end

	local special_key = string.upper(creep_name) .. "_SPECIAL"
	local special = _(special_key)

	if special == special_key then
		special = ""
	end

	local special_frame = KImageView:new("encyclopedia_rightPages_0004")

	special_frame.anchor.x = special_frame.size.x / 2
	special_frame.pos = v(300, 390)
	special_frame.scale = v(0.75, 0.75)

	self.right_panel:add_child(special_frame)

	if string.len(special) == 0 then
		special_frame.hidden = true
	end

	local desc_label = GGLabel:new(V.v(400, 22))

	desc_label.pos = v(300, 506)
	desc_label.anchor = v(desc_label.size.x / 2, 0)
	desc_label.font_name = "body"
	desc_label.font_size = 15
	desc_label.text = special
	desc_label.text_align = "center"
	desc_label.colors.text = {148, 94, 58, 255}
	desc_label.vertical_align = "middle"
	desc_label.fit_lines = 1

	self.right_panel:add_child(desc_label)
end

local HERO_NAME_STYLE_DEFAULT = {
	margin = 0,
	p1 = 0,
	p2 = 0.5,
	c1 = {0, 0, 0, 255},
	c2 = {255, 183, 95, 255},
	c3 = {255, 98, 0, 255},
	outline = {88, 19, 0, 255},
	outline_thickness = 2.5,
	glow = {88, 19, 0, 255},
	glow_thickness = 1.5
}

local function build_hero_name_style(style)
	local rs = GGLabel.static.ref_h / REF_H

	local function color(c)
		return {c[1] / 255, c[2] / 255, c[3] / 255, c[4] / 255}
	end

	return {
		single_line = style.single_line,
		font_size = style.font_size,
		shader_args = {{
			margin = style.margin * rs,
			p1 = style.p1,
			p2 = style.p2,
			c1 = color(style.c1),
			c2 = color(style.c2),
			c3 = color(style.c3)
		}, {
			thickness = style.outline_thickness * rs,
			outline_color = color(style.outline)
		}, {
			thickness = style.glow_thickness * rs,
			glow_color = color(style.glow)
		}}
	}
end

HeroNameLabel = class("HeroNameLabel", KView)

function HeroNameLabel:initialize(size)
	HeroNameLabel.super.initialize(self, size or self.size)

	self.labels = {}
end

function HeroNameLabel:set_hero(hero_name, hero_i18n_key)
	local module = HEROES:get(hero_name)
	local conf = build_hero_name_style(module and module.name_style or HERO_NAME_STYLE_DEFAULT)
	local text = _(string.upper(hero_i18n_key or hero_name) .. "_NAME")

	for _, s in pairs({_("MAP_UI_HERO_NAME_SEP_CJK"), _("MAP_UI_HERO_NAME_SEP_LATIN")}) do
		text = string.gsub(text, s, " ")
	end

	local parts = conf.single_line and {text} or string.split(text, " ")
	local labels = self.labels
	local fs = conf.font_size or #parts > 2 and 28 or #parts > 1 and 38 or 64

	if #labels < #parts then
		for i = #labels + 1, #parts do
			local l = GGShaderLabel:new(self.size)

			self:add_child(l)

			labels[i] = l
			l.font_name = "hero_name_label"
			l.shaders = {"p_bands", "p_outline", "p_glow", "p_drop_shadow"}
			l.fit_lines = 1

			l.shader_margin = math.ceil(0.35 * self.size.x)
		end
	end

	for i = 1, #labels do
		local l = labels[i]

		l.hidden = true
	end

	local longest_idx = 1

	for i = 1, #parts do
		if utf8.len(parts[i]) > utf8.len(parts[longest_idx]) then
			longest_idx = i
		end
	end

	local longest_l = labels[longest_idx]

	-- 标签在英雄之间复用，上一次 fit 的缓存会污染这次的字体高度/baseline，必须清掉再 fit
	for i = 1, #labels do
		local l = labels[i]

		l._fitted_font = nil
		l._fitted_starting_font_size = nil
		l._fitted_size = nil
		l._fitted_text = nil
		l._fitted_font_size = nil
	end

	longest_l.text = parts[longest_idx]

	longest_l:do_fit_lines_fast(1, fs)

	longest_l.size.y = longest_l:get_font_height()

	local bl = longest_l:get_font_baseline()

	for i = 1, #parts do
		local l = labels[i]

		if i ~= longest_idx then
			l.text = parts[i]
			l.font_size = longest_l:get_fitted_font_size()
			l._loaded_font_size = nil
		end

		l.size.y = longest_l.size.y
		l.text_size.y = longest_l.size.y
		l.hidden = nil
		l.pos.y = self.size.y - bl - (#parts - i) * longest_l.size.y
		l.shader_args = conf.shader_args

		l:redraw()
	end
end

HeroStatDots = class("HeroStatDots", KView)

function HeroStatDots:initialize()
	HeroStatDots.super.initialize(self)

	self.dots_per_second = 20

	for i = 1, 8 do
		local d = KImageView:new("heroroom_buttons")

		d.pos.x = (i - 1) * 20

		self:add_child(d)
	end
end

function HeroStatDots:set(value, animated)
	if animated then
		self.dest_value = value
		self.value = 0
		self.ts = 0

		for i, c in ipairs(self.children) do
			c.hidden = true
		end
	else
		self.dest_value = value
		self.value = value

		for i, c in ipairs(self.children) do
			c.hidden = value < i
		end
	end
end

function HeroStatDots:update(dt)
	HeroStatDots.super.update(self, dt)

	if self.value and self.dest_value and self.value < self.dest_value then
		local on_count = km.clamp(0, self.dest_value, math.floor(self.ts * self.dots_per_second))

		self.value = on_count

		for i, c in ipairs(self.children) do
			c.hidden = on_count < i
		end
	end
end

HPAni = class("HPAni", KView)
HPAni.static.init_arg_names = {"image_name"}

function HPAni:initialize(image_name)
	HPAni.super.initialize(self, nil, image_name)

	self.propagate_on_click = true
	self.propagate_on_down = true
	self.propagate_on_up = true
	self.propagate_on_enter = true
	self.propagate_on_exit = true
end

function HPAni:update(dt)
	if self.animation then
		local _, runs = self:animation_frame(self.animation, self.ts, self.loop, self.fps)

		if runs >= 1 and self.loop_wait then
			local t1, t2

			if type(self.loop_wait) == "table" then
				t1, t2 = unpack(self.loop_wait)
			else
				t1, t2 = self.loop_wait, self.loop_wait
			end

			self.ts = -1 * (t1 + math.random() * (t2 - t1))
		end

		if self.loop_wait_hidden then
			self.hidden = self.ts < 0
		end
	end

	local aa = self.ani_alpha

	if aa and aa[1] then
		local t = self.ani_alpha_loop and self.ts % aa[#aa][1] or self.ts
		local t1, v1 = unpack(aa[1])
		local t2, v2 = t1, v1

		for _, p in pairs(aa) do
			t2, v2 = unpack(p)

			if t < t1 then
				self.alpha = v1

				break
			elseif t1 <= t and t < t2 then
				local phase = (t - t1) / (t2 - t1)

				self.alpha = U.ease_value(v1, v2, phase)

				break
			else
				self.alpha = v2
			end

			t1, v1 = t2, v2
		end
	end

	HPAni.super.update(self, dt)
end

local function get_hero_special_order(name)
	local tt = E:get_template(name)
	local module = HEROES:get(name)
	local prefix = "HERO_ROOM_" .. string.upper(tt.info.i18n_key or name):gsub("^HERO_", "") .. "_"

	return prefix, module and module.room_special_order or {}
end

--- 按英雄声明的 room_special_order 生成有序的技能说明列表
---@param name string 英雄模板名
---@return table[] {{name=string, desc=string}, ...}
local function get_hero_room_special(name)
	local prefix, order = get_hero_special_order(name)
	local list = {}

	for i = 1, #order do
		local key = prefix .. order[i]

		list[#list + 1] = {
			name = _(key .. "_NAME"),
			desc = U.format_text_expr(_(key .. "_DESC"), {})
		}
	end

	if #list == 0 then
		list[1] = {
			name = _("HERO_ROOM_PROCESSING"),
			desc = _("HERO_ROOM_PROCESSING")
		}
	end

	return list
end

--- 按 room_special_order 拼接技能名，替代各英雄单独维护的 HERO_<NAME>_SPECIAL。
---@param name string 英雄模板名
---@return string
local function get_hero_special_summary(name)
	local prefix, order = get_hero_special_order(name)
	local names = {}

	for i = 1, #order do
		names[i] = _(prefix .. order[i] .. "_NAME")
	end

	if #names == 0 then
		return _("HERO_ROOM_PROCESSING")
	end

	return table.concat(names, _("HERO_ROOM_FMT_SEP"))
end

HeroRoomViewKR1 = class("HeroRoomViewKR1", PopUpView)

--- 返回所有已通过关卡的哈希表
--- @return table 已通过关卡的哈希表，键为关卡id，值为true
function HeroRoomViewKR1:get_finished_levels()
	local finished_levels = {}

	for gen_id, levels in pairs(screen_map.user_data.levels) do
		local gen_finished = {}
		finished_levels[gen_id] = gen_finished

		for level, level_stats in pairs(levels) do
			if level_stats.stars then
				gen_finished[level] = true
			end
		end
	end

	return finished_levels
end

function HeroRoomViewKR1:get_hero_thumb_layout()
	local scale = V.v(0.625, 0.625)
	local per_row = 7
	local spacing_x = 46 -- 7列右边缘在 6*46+84*0.625=328.5，加滚动条24px共352.5，容器355px
	local spacing_y = 50
	local android_scale_factor = 7 / 5

	if IS_ANDROID then
		scale.x = scale.x * android_scale_factor
		scale.y = scale.y * android_scale_factor
		spacing_x = spacing_x * android_scale_factor
		spacing_y = spacing_y * android_scale_factor
		per_row = per_row / android_scale_factor
	end

	return scale, per_row, spacing_x, spacing_y, android_scale_factor
end

function HeroRoomViewKR1:refresh_hero_thumbs()
	local ht = self:get_child_by_id("hero_thumbs")
	local finished_levels = self:get_finished_levels()
	local scale, per_row, spacing_x, spacing_y, android_scale_factor = self:get_hero_thumb_layout()

	self.finished_levels = finished_levels

	local overlays = {}

	for i = #ht.children, 1, -1 do
		local child = ht.children[i]

		ht:remove_child(child)

		if child.not_thumb then
			table.insert(overlays, 1, child)
		end
	end

	-- 深色半透明主题色
	ht.colors.scroller_background = {40, 30, 20, 180}
	ht.colors.scroller_foreground = {140, 110, 60, 220}
	ht.scroll_amount = spacing_y

	local single_hero_thumb_x_size

	for i, data in ipairs(screen_map.hero_data) do
		local col = (i - 1) % per_row
		local row = math.floor((i - 1) / per_row)
		local thumb_pos = V.v(col * spacing_x, row * spacing_y)
		local v2_name = data.thumb_image
		local v2 = KImageView:new(v2_name)

		v2.pos = thumb_pos
		v2.scale = scale

		ht:add_child(v2)

		local bo = KImageView:new("hero_room_thumbs_0000")

		bo.pos = thumb_pos
		bo.scale = scale

		ht:add_child(bo)

		if not hero_is_unlocked(data.available, finished_levels) then
			local v1 = KImageView:new("hero_room_portraits_lock")

			v1.scale = scale
			v1.pos = thumb_pos

			ht:add_child(v1)
		end

		v2.id = data.name
		single_hero_thumb_x_size = v2.size.x

		function v2.on_click(this)
			S:queue("GUIQuickMenuOpen")
			self:show_hero(this.id)
		end

		function v2.on_enter(this)
			self.hover_image.pos = this.pos
			self.hover_image.hidden = false
		end

		function v2.on_exit(this)
			self.hover_image.hidden = true
		end
	end

	for _, child in ipairs(overlays) do
		ht:add_child(child)
	end

	-- 设置滚动列表内容高度（用于计算滚动范围）
	local num_rows = math.ceil(#screen_map.hero_data / per_row)

	ht._bottom_y = (num_rows - 1) * spacing_y + (single_hero_thumb_x_size or 0) * scale.y

	self._hero_thumb_scale = scale
	self._hero_thumb_android_scale_factor = android_scale_factor

	return scale, single_hero_thumb_x_size, android_scale_factor
end

function HeroRoomViewKR1:refresh_hero_portraits()
	local hero_portraits = self:get_child_by_id("hero_portraits")

	for _, data in ipairs(screen_map.hero_data) do
		local node_id = "portrait_" .. data.name

		if data.portrait_image and not hero_portraits:get_child_by_id(node_id) then
			local proto = hero_portraits:get_child_by_id("portrait_prototype")
			local node = KView:new(V.vclone(proto.size or V.v(0, 0)))

			node.id = node_id
			node.hidden = true
			node.pos = V.vclone(proto.pos)
			node.scale = V.vclone(proto.scale)

			local img = KImageView:new(data.portrait_image)

			node:add_child(img)

			local name_img = KImageView:new("hero_room_portraits_name_0000")

			name_img.id = "name_img"
			name_img.hidden = true
			node:add_child(name_img)

			-- 名字标签是 hero_portraits 的最后一个孩子，动态节点必须插在它前面，
			-- 否则头像会盖住名字（静态节点本来就在标签之前）
			local insert_index = #hero_portraits.children + 1

			for i, child in ipairs(hero_portraits.children) do
				if child.id == "portrait_hero_name_label" then
					insert_index = i

					break
				end
			end

			hero_portraits:add_child(node, insert_index)
		end
	end
end

function HeroRoomViewKR1:refresh_hero_entries()
	screen_map.hero_data = screen_map:build_hero_data()
	screen_map:normalize_selected_heroes()

	self:refresh_hero_thumbs()
	self:refresh_hero_portraits()

	self.check_image_1.hidden = true
	self.check_image_2.hidden = true

	for _, selected_name in ipairs(screen_map.user_data.heroes.selected) do
		self:select_hero(selected_name, true)
	end

	local thumbs = self:get_child_by_id("hero_thumbs")

	if self.hero_shown and HEROES:get(self.hero_shown) then
		local th = thumbs:get_child_by_id(self.hero_shown)

		if th then
			self.border_image.pos = th.pos
			self.border_image.hidden = false
		end

		self:update_hero_display(self.hero_shown)

		if self.special_list then
			self:toggle_special_description()
			self:toggle_special_description()
		end
	else
		local shown_name = screen_map.user_data.heroes.selected[1]

		if not shown_name or not get_hero_index(shown_name) then
			shown_name = screen_map.hero_data[1] and screen_map.hero_data[1].name
		end

		if shown_name then
			self:show_hero(shown_name)
		else
			self.hero_shown = nil
			self.border_image.hidden = true
			self:get_child_by_id("hero_room_description_box").hidden = true
			self:get_child_by_id("hero_room_stats").hidden = true
			self:get_child_by_id("portrait_hero_name_label").hidden = true

			for _, c in pairs(self:get_child_by_id("hero_portraits").children) do
				if c:get_child_by_id("name_img") then
					c.hidden = true
				end
			end
		end
	end

	self:update_portrait_display()
end

function HeroRoomViewKR1:show()
	self:refresh_hero_entries()
	HeroRoomViewKR1.super.show(self)
end

function HeroRoomViewKR1:initialize(size)
	-- perf.tmp_start("HeroRoomViewKR1:initialize")
	HeroRoomViewKR1.super.initialize(self, size)

	screen_map.hero_data = screen_map:build_hero_data()
	screen_map:normalize_selected_heroes()

	local ht = self:get_child_by_id("hero_thumbs")
	local scale, single_hero_thumb_x_size, android_scale_factor = self:refresh_hero_thumbs()

	self:refresh_hero_portraits()

	local function create_select_view(name)
		local view = KImageView(name)

		view.scale = scale
		view.hidden = true
		view.not_thumb = true

		ht:add_child(view)

		return view
	end

	local function create_slot_indicator(slot_number, bg_color)
		local thumb_render_size = single_hero_thumb_x_size * scale.x
		local overlay = KView:new(V.v(thumb_render_size, thumb_render_size))

		overlay.hidden = true
		overlay.not_thumb = true
		overlay.propagate_on_click = true

		-- 复用选中框资源作为边框
		local border = KImageView:new("hero_room_thumbs_select_0000")
		border.scale = V.vclone(scale)
		border.scale:scalar_mul(1.1) -- 稍微放大一点强调
		border.anchor = v(border.size.x / 2, border.size.y / 2)
		border.pos = v(thumb_render_size / 2, thumb_render_size / 2)
		border.propagate_on_click = true
		overlay:add_child(border)

		-- 数字标签
		local label = GGShaderLabel:new(V.v(thumb_render_size, thumb_render_size))
		local label_size_factor = 0.5
		label.scale = V.vv(label_size_factor)
		label.pos = V.v(thumb_render_size * (1 - label_size_factor * 1.1), thumb_render_size * (1 - label_size_factor * 1.1))
		label.text = tostring(slot_number)
		label.font_name = "h" -- 使用标题字体
		label.font_size = 32 -- 更大的字体
		label.text_align = "center"
		label.vertical_align = "middle"
		label.colors.text = {255, 255, 255, 255}
		label.propagate_on_click = true

		-- 添加描边和发光效果
		label.shaders = {"p_outline"}
		label.shader_args = {{ -- 黑色描边
			thickness = 3,
			outline_color = {0, 0, 0, 1}
		}}

		if IS_ANDROID then
			label.font_size = label.font_size * android_scale_factor
		end

		overlay:add_child(label)
		ht:add_child(overlay)

		return overlay
	end

	self.check_image_1 = create_slot_indicator(1, {200, 50, 50, 80})
	self.check_image_2 = create_slot_indicator(2, {50, 50, 200, 80})
	self.border_image = create_select_view("hero_room_thumbs_select_0000")
	self.hover_image = create_select_view("hero_room_thumbs_select_0003")

	local bs = self:get_child_by_id("hero_room_sel_select")
	local bd = self:get_child_by_id("hero_room_sel_deselect")

	function bs.on_click(this)
		S:queue("GUIBuyUpgrade")
		self:select_hero(self.hero_shown)
	end

	function bd.on_click(this)
		S:queue("GUIBuyUpgrade")
		self:deselect_hero(self.hero_shown)
	end

	self:get_child_by_id("close_button").on_click = function()
		S:queue("GUIButtonCommon")
		self:hide()
	end

	local special_description_toggle_button = self:get_child_by_id("special_description_toggle_button")

	self.showing_special_description = false

	function special_description_toggle_button.on_click()
		S:queue("GUIButtonCommon")
		self:toggle_special_description()
	end

	self.back = self:get_child_by_id("back")
	self:get_child_by_id("done_button").on_click = self:get_child_by_id("close_button").on_click

	screen_map:normalize_selected_heroes()
	local selected_names = screen_map.user_data.heroes.selected
	local shown_name = selected_names[1]

	if not shown_name or not get_hero_index(shown_name) then
		shown_name = screen_map.hero_data[1] and screen_map.hero_data[1].name
	end

	for _, selected_name in ipairs(selected_names) do
		self:select_hero(selected_name, true)
	end

	if shown_name then
		self:show_hero(shown_name)
	end

	self:update_portrait_display()
-- perf.tmp_stop("HeroRoomViewKR1:initialize")
end

function HeroRoomViewKR1:update_portrait_display()
	screen_map:refresh_hero_button_state()
end

function HeroRoomViewKR1:update_hero_display(name)
	self.hero_shown = name

	local hd = screen_map.hero_data[get_hero_index(name)]

	HEROES:ensure_template(name)

	local ht = E:get_template(hd.name)
	local th = self:get_child_by_id(name)

	self.border_image.pos = th.pos
	self.border_image.hidden = false

	local hp = self:get_child_by_id("hero_portraits")

	for _, c in pairs(hp.children) do
		local name_img = c:get_child_by_id("name_img")

		if name_img then
			c.hidden = c.id ~= "portrait_" .. name
			-- 原版英文姓名是贴图（screen_map_hero_room 图集里的 heroroom_bigportraits_name_XXXX），
			-- 本项目图集里没有这些帧，只有一个 hero_room_portraits_name_0000，
			-- 所以不能再按语言切换贴图，否则所有英雄都会显示同一张姓名图并错位。
			-- 中英统一使用 HeroNameLabel 文本（en.lua 里已有各英雄英文名）。
			name_img.hidden = true
		end
	end

	local lt = self:get_child_by_id("portrait_hero_name_label")

	lt:set_hero(name, ht.info.i18n_key)

	lt.hidden = false

	local ll = self:get_child_by_id("hero_room_sel_locked")
	local bs = self:get_child_by_id("hero_room_sel_select")
	local bd = self:get_child_by_id("hero_room_sel_deselect")
	local finished_levels = self.finished_levels

	if not hero_is_unlocked(hd.available, finished_levels) then
		ll.hidden = false
		ll.text = string.format(_("MAP_HERO_ROOM_UNLOCK"), hd.available.gen:upper() .. " " .. hd.available.level)
		bs.hidden = true
		bd.hidden = true
	else
		ll.hidden = true
		bs.hidden = false
		bd.hidden = true

		for _, hero in ipairs(screen_map.user_data.heroes.selected) do
			if hero == name then
				bs.hidden = true
				bd.hidden = false

				break
			end
		end
	end

	self:get_child_by_id("skills_bio_desc").text = _(string.upper(ht.template_name) .. "_DESCRIPTION")
	self:get_child_by_id("skills_spec_desc").text = get_hero_special_summary(ht.template_name)

	for i, c in pairs(self:get_child_by_id("hero_room_stats").children) do
		c:set(hd.stats[i], true)
	end

end

function HeroRoomViewKR1:show_hero(name)
	self:update_hero_display(name)

	self.showing_special_description = not self.showing_special_description

	self:toggle_special_description()
end

function HeroRoomViewKR1:deselect_hero(name)
	local bs = self:get_child_by_id("hero_room_sel_select")
	local bd = self:get_child_by_id("hero_room_sel_deselect")

	bs.hidden = false
	bd.hidden = true

	local last_hero_num = #screen_map.user_data.heroes.selected

	for i, hero in ipairs(screen_map.user_data.heroes.selected) do
		if hero == name then
			table.remove(screen_map.user_data.heroes.selected, i)

			if last_hero_num == 2 then
				if i == 1 then
					self.check_image_1.pos = self.check_image_2.pos
					self.check_image_2.hidden = true
				else
					self.check_image_2.hidden = true
				end
			end

			if last_hero_num == 1 then
				self.check_image_1.hidden = true
			end

			break
		end
	end

	self:update_portrait_display()
	storage:save_slot(screen_map.user_data)
end

function HeroRoomViewKR1:select_hero(name, silent)
	local hd = screen_map.hero_data[get_hero_index(name)]

	if not hd then
		return
	end

	local thumbs = self:get_child_by_id("hero_thumbs")
	local th = thumbs:get_child_by_id(name)
	local bs = self:get_child_by_id("hero_room_sel_select")
	local bd = self:get_child_by_id("hero_room_sel_deselect")

	bs.hidden = true
	bd.hidden = false

	local ht = E:get_template(hd.name)

	if not silent then
		S:queue(ht.sound_events.hero_room_select)
	end

	if not screen_map.user_data.heroes.selected then
		screen_map.user_data.heroes.selected = {}
	end

	if #screen_map.user_data.heroes.selected < 2 then
		if not table.contains(screen_map.user_data.heroes.selected, name) then
			if #screen_map.user_data.heroes.selected == 0 then
				self.check_image_1.hidden = false
				self.check_image_1.pos = th.pos
			else
				self.check_image_2.hidden = false
				self.check_image_2.pos = th.pos
			end

			table.insert(screen_map.user_data.heroes.selected, name)
		elseif silent then
			if self.check_image_1.hidden then
				self.check_image_1.hidden = false
				self.check_image_1.pos = th.pos
			end

			return
		end
	else
		for i, hero in ipairs(screen_map.user_data.heroes.selected) do
			if hero == name then
				if silent then
					if i == 1 then
						self.check_image_1.hidden = false
						self.check_image_1.pos = th.pos
					else
						self.check_image_2.hidden = false
						self.check_image_2.pos = th.pos
					end
				end

				return
			end
		end

		self.check_image_2.pos = th.pos

		table.remove(screen_map.user_data.heroes.selected, 2)
		table.insert(screen_map.user_data.heroes.selected, name)
	end

	self:update_portrait_display()
	storage:save_slot(screen_map.user_data)
end

function HeroRoomViewKR1:scroll_to_hero_animated(name)
	local index = get_hero_index(name)

	if not index then
		return
	end

	local per_row = 7
	local spacing_y = 50
	local row = math.floor((index - 1) / per_row)
	local target_y = row * spacing_y
	local ht = self:get_child_by_id("hero_thumbs")
	local target_scroll = -1 * (target_y - ht.size.y * 0.5)

	target_scroll = km.clamp(-(ht._bottom_y - ht.size.y), 0, target_scroll)

	local timer = self:get_window().timer

	timer:tween(0.3, ht, {
		scroll_origin_y = target_scroll
	}, "out-quad")
end

function HeroRoomViewKR1:tab_focus()
	local selected = screen_map.user_data.heroes.selected

	if not selected or #selected == 0 then
		return
	end

	local current = self.hero_shown
	local target

	local current_slot = nil

	for i, hero in ipairs(selected) do
		if hero == current then
			current_slot = i
			break
		end
	end

	if current_slot == nil then
		target = selected[1]
	elseif current_slot == 1 and #selected >= 2 then
		target = selected[2]
	else
		target = selected[1]
	end

	if target and target ~= current then
		self:show_hero(target)
		self:scroll_to_hero_animated(target)
	end
end

function HeroRoomViewKR1:toggle_special_description()
	if self.special_list then
		self.back:remove_child(self.special_list)

		self.special_list = nil
	end

	if self.showing_special_description then
		self:get_child_by_id("hero_room_stats").hidden = false
		self:get_child_by_id("hero_room_description_box").hidden = false
	else
		self:get_child_by_id("hero_room_stats").hidden = true
		self:get_child_by_id("hero_room_description_box").hidden = true

		local special_list = KView:new(V.v(600, 400))

		special_list.propagate_on_click = true
		special_list.pos = v(-50, 420)
		self.special_list = special_list

		self.back:add_child(special_list)

		local special_list_items = get_hero_room_special(self.hero_shown)
		-- 添加一个用于显示描述的区域
		local desc_area = GGLabel:new(V.v(700, 180))

		desc_area.pos = v(500, 170)
		desc_area.anchor = v(desc_area.size.x / 2, desc_area.size.y / 2)
		desc_area.font_name = "body"
		desc_area.font_size = 17
		desc_area.line_height = CJK(1, 1, 1.5, 1)
		desc_area.colors.text = {231, 225, 181, 255}
		desc_area.colors.background = {255, 255, 255, 0}
		desc_area.text_align = "left"
		desc_area.fit_size = true

		special_list:add_child(desc_area)

		self.special_description_area = desc_area

		-- 对于每一项竖向显示，做成按钮
		local y_end = 260
		local y_offset = 80
		local count = #special_list_items

		special_list.buttons = {}

		for i, item in ipairs(special_list_items) do
			local spec_button = GGOptionsButton:new(item.name)

			spec_button.pos = v(-20, y_end - (i - 1) * y_offset)
			spec_button.anchor.x = spec_button.size.x / 2
			spec_button.fit_size = true

			function spec_button.on_click()
				S:queue("GUIButtonCommon")
				self:show_special_description(item.desc)

				spec_button.selected = true

				spec_button:set_image(spec_button.click_image_name)

				for _, b in pairs(special_list.buttons) do
					if b ~= spec_button and b.selected then
						b.selected = false

						b:set_image(b.default_image_name)
					end
				end
			end

			function spec_button.on_enter()
				if not spec_button.selected then
					spec_button:set_image(spec_button.hover_image_name)
				end
			end

			function spec_button.on_exit()
				if not spec_button.selected then
					spec_button:set_image(spec_button.default_image_name)
				end
			end

			special_list:add_child(spec_button)

			special_list.buttons[#special_list.buttons + 1] = spec_button

			if i == count then
				self:show_special_description(item.desc)

				spec_button.selected = true

				spec_button:set_image(spec_button.click_image_name)
			end
		end
	end

	self.showing_special_description = not self.showing_special_description
end

function HeroRoomViewKR1:show_special_description(special_text)
	self.special_description_area.text = special_text
end

SpellMapButton = class("SpellMapButton", GGButton)

function SpellMapButton:initialize()
	GGButton.initialize(self, "mapButtons_notxt_0001", "mapButtons_notxt_0002")

	self.label.pos = v(50, 121)
	self.label.size = v(126, 30)
	self.label.text_size = self.label.size
	self.label.font_size = 18
	self.label.vertical_align = CJK("middle", "top", nil, "top")
	self.label.text = _("SPELLS")
	self.label.fit_lines = 1

	-- 复用英雄殿堂按钮的盾牌窗口：从空窗口图读取 trim 和 quad，避免写死显示区域
	local mask_name = "mapButtons_portrait_hero_0000"
	local mask_ss = I:s(mask_name)
	local ref = mask_ss.ref_scale or 1
	local _, _, mask_w, mask_h = mask_ss.quad:getViewport()
	local mask_x, mask_y = mask_ss.trim[0] * ref, mask_ss.trim[1] * ref
	local window_w, window_h = mask_w * ref, mask_h * ref

	self.icon_window = KView:new(v(window_w, window_h))
	self.icon_window.pos = v(mask_x, mask_y)
	self.icon_window.clip = true
	self.icon_window.clip_fn = function()
		G.ellipse("fill", window_w * 0.5, window_h * 0.5, window_w * 0.5, window_h * 0.5)
	end
	self.icon_window.propagate_on_click = true
	self.icon_window.propagate_on_up = true
	self.icon_window.propagate_on_down = true
	self.icon_window.propagate_on_touch_down = true
	self.icon_window.propagate_on_touch_up = true
	self.icon_window.propagate_on_touch_move = true
	self:add_child(self.icon_window)

	-- 空窗口底图：让未选择法术时也保持英雄殿堂按钮的盾牌内窗口
	self.icon_window_bg = KImageView:new(mask_name)
	self.icon_window_bg.pos = v(-mask_x, -mask_y)
	self.icon_window:add_child(self.icon_window_bg)

	self.icon = KImageView:new(nil, v(1, 1))
	self.icon.hidden = true
	self.icon_window:add_child(self.icon)
end

function SpellMapButton:set_spell(spell)
	local icon_name = spell and spell.button_icon or nil

	if icon_name and I:s(icon_name) then
		self.icon:set_image(icon_name)
		self.icon.hidden = false

		local box_w = self.icon_window.size.x
		local box_h = self.icon_window.size.y
		local w, h, off_x, off_y = GU.fit_sprite_content(self.icon, box_w, box_h)

		self.icon.pos = v((self.icon_window.size.x - w) * 0.5 - off_x, (self.icon_window.size.y - h) * 0.5 - off_y)
	else
		self.icon.hidden = true
	end
end

-- 法术选择视图：复用英雄殿堂的 kui 模板和布局
SpellSelectView = class("SpellSelectView", PopUpView)

function SpellSelectView:initialize(size)
	SpellSelectView.super.initialize(self, size)
	self.back = self:get_child_by_id("back")
	self.thumbs = self:get_child_by_id("spell_thumbs")
	self.portrait_area = self:get_child_by_id("spell_portrait_area")
	self.portrait = self:get_child_by_id("spell_portrait")
	self.name_label = self:get_child_by_id("spell_name_label")
	self.bio_desc = self:get_child_by_id("spell_desc")
	self.spec_desc = self:get_child_by_id("spell_max_desc")
	self.select_button = self:get_child_by_id("spell_sel_select")
	self.deselect_button = self:get_child_by_id("spell_sel_deselect")
	self.done_button = self:get_child_by_id("done_button")
	self.close_button = self:get_child_by_id("close_button")

	self.portrait_box_w = self.portrait_area.size.x
	self.portrait_box_h = self.portrait_area.size.y

	-- 列表样式
	self.thumbs.colors.scroller_background = {40, 30, 20, 180}
	self.thumbs.colors.scroller_foreground = {140, 110, 60, 220}
	self.thumbs.drag_scroll_threshold = IS_ANDROID and 20 or 6

	-- 关闭 / 完成
	self.close_button.on_click = function()
		S:queue("GUIButtonCommon")
		self:hide()
	end

	self.done_button.on_click = self.close_button.on_click

	self.select_button.on_click = function()
		self:select_shown()
	end

	self.deselect_button.on_click = function()
		self:clear_selection()
	end

	self.tiles = {}
	self.modules = {}

	self:build_list()
end

function SpellSelectView:build_list()
	self.thumbs:clear_rows()
	self.tiles = {}
	self.modules = SPELLS:modules()

	if #self.modules == 0 then
		local l = GGLabel:new(v(self.thumbs.size.x, 40))

		l.pos = v(0, (self.thumbs.size.y - 40) * 0.5)
		l.font_name = "h"
		l.font_size = 18
		l.text_align = "center"
		l.vertical_align = "middle"
		l.colors.text = {231, 225, 181, 255}
		l.text = _("SPELL_SELECT_EMPTY")
		self.thumbs:add_child(l)
		self.preview_image = nil
		self.selected_image = nil
		self.hover_image = nil

		return
	end

	local base = 84
	local gap = base * 0.05
	local list_w = self.thumbs.size.x - self.thumbs.scroller_width - 2 * self.thumbs.scroller_margin
	local target_cell = base * (IS_ANDROID and 0.9 or 0.7)
	local cols = math.max(1, math.floor((list_w + gap) / (target_cell + gap)))
	local cell = (list_w - (cols - 1) * gap) / cols
	local tile_scale = cell / base
	local row_h = cell + gap
	local rows = math.ceil(#self.modules / cols)

	self.thumbs._bottom_y = rows * row_h - gap
	self.thumbs.scroll_amount = row_h

	for i, def in ipairs(self.modules) do
		local col = (i - 1) % cols
		local row = math.floor((i - 1) / cols)
		local pos = v(col * row_h, row * row_h)
		local tile = KView:new(v(cell, cell))

		tile.pos = pos

		local frame = KImageView:new("hero_room_thumbs_0000")

		frame.scale = v(tile_scale, tile_scale)
		tile:add_child(frame)

		local icon_name = def.button_icon
		if icon_name and I.db_atlas[icon_name .. "_picker"] then
			icon_name = icon_name .. "_picker"
		end

		if icon_name and I:s(icon_name) then
			local icon = KImageView:new(icon_name)
			local w, h, off_x, off_y = GU.fit_sprite_content(icon, cell * 0.8, cell * 0.8)

			icon.pos = v((cell - w) * 0.5 - off_x, (cell - h) * 0.5 - off_y)
			tile:add_child(icon)
		else
			local q = GGLabel:new(v(cell, cell))

			q.text = "?"
			q.font_name = "h"
			q.font_size = 28
			q.text_align = "center"
			q.vertical_align = "middle"
			q.colors.text = {231, 225, 181, 255}
			q.propagate_on_click = true
			tile:add_child(q)
		end

		function tile.on_click(this, button, x, y, istouch, moved)
			if moved then
				return
			end

			S:queue("GUIButtonCommon")
			self:show_spell(def)
		end

		function tile.on_enter(this)
			if self.hover_image then
				self.hover_image.pos = this.pos
				self.hover_image.hidden = false
			end
		end

		function tile.on_exit(this)
			if self.hover_image then
				self.hover_image.hidden = true
			end
		end

		self.thumbs:add_child(tile)
		self.tiles[def.name] = tile
	end

	-- 当前预览但尚未确认选择的法术：淡金色框
	self.preview_image = KImageView:new("hero_room_thumbs_select_0000")
	self.preview_image.scale = v(tile_scale, tile_scale)
	self.preview_image.alpha = 0.45
	self.preview_image.hidden = true
	self.preview_image.propagate_on_click = true
	self.thumbs:add_child(self.preview_image)

	self.selected_image = KImageView:new("hero_room_thumbs_select_0000")
	self.selected_image.scale = v(tile_scale, tile_scale)
	self.selected_image.hidden = true
	self.selected_image.propagate_on_click = true
	self.thumbs:add_child(self.selected_image)

	self.hover_image = KImageView:new("hero_room_thumbs_select_0003")
	self.hover_image.scale = v(tile_scale, tile_scale)
	self.hover_image.hidden = true
	self.hover_image.propagate_on_click = true
	self.thumbs:add_child(self.hover_image)
end

function SpellSelectView:show_spell(spell)
	self.shown_def = spell
	self.shown_id = spell and spell.name or nil

	if spell then
		local key = spell.i18n or ("POWER_" .. string.upper(spell.name))
		local style = spell.name_style

		self.name_label.font_name = style and style.font_name or "h"
		self.name_label.font_size = style and style.font_size or 30
		self.name_label.colors.text = style and style.color or {250, 240, 200, 255}
		self.name_label.shaders = style and style.shaders or {"p_outline", "p_glow"}
		self.name_label.shader_args = style and style.shader_args or nil
		self.name_label.shader_margin = style and style.shader_margin or 16
		self.name_label.text = _(key .. "_NAME")
		self.name_label.hidden = false

		self.bio_desc.text = _(key .. "_DESCRIPTION")
		self.spec_desc.text = _(key .. "_LARGE_DESCRIPTION")

		local portrait_name = spell.portrait

		if portrait_name and I:s(portrait_name) then
			self.portrait:set_image(portrait_name)
			self.portrait.hidden = false

			local w, h, off_x, off_y = GU.fit_sprite_content(self.portrait, self.portrait_box_w, self.portrait_box_h)

			self.portrait.pos = v((self.portrait_box_w - w) * 0.5 - off_x, (self.portrait_box_h - h) * 0.5 - off_y)
		else
			self.portrait.hidden = true
		end
	else
		self.name_label.hidden = true
		self.portrait.hidden = true
		self.bio_desc.text = ""
		self.spec_desc.text = ""
	end

	self:refresh_selection()
end

function SpellSelectView:refresh_selection()
	local selected_id = SPELLS.selected_id

	if self.preview_image then
		local preview_tile = self.shown_id and self.tiles[self.shown_id] or nil

		if preview_tile and self.shown_id ~= selected_id then
			self.preview_image.pos = preview_tile.pos
			self.preview_image.hidden = false
		else
			self.preview_image.hidden = true
		end
	end

	if self.selected_image then
		local tile = selected_id and self.tiles[selected_id] or nil

		if tile then
			self.selected_image.pos = tile.pos
			self.selected_image.hidden = false
		else
			self.selected_image.hidden = true
		end
	end

	local selected = self.shown_def and selected_id == self.shown_def.name

	self.select_button.hidden = not self.shown_def or selected
	self.deselect_button.hidden = not selected
end

function SpellSelectView:select_shown()
	if not self.shown_id then
		return
	end

	SPELLS:set_selected(self.shown_id)
	screen_map.user_data.spell_power_id = self.shown_id

	storage:save_slot(screen_map.user_data)
	S:queue("GUIButtonCommon")
	self:refresh_selection()
	screen_map:refresh_spell_button_state()
end

function SpellSelectView:clear_selection()
	SPELLS:set_selected(nil)
	screen_map.user_data.spell_power_id = nil

	storage:save_slot(screen_map.user_data)
	S:queue("GUIButtonCommon")
	self:refresh_selection()
	screen_map:refresh_spell_button_state()
end

function SpellSelectView:show()
	if #self.modules ~= #SPELLS.module_names then
		self:build_list()
	end

	local spell = SPELLS:get_selected()

	if not spell then
		spell = self.modules[1]
	end

	self:show_spell(spell)
	PopUpView.show(self)

	local tile = spell and self.tiles[spell.name] or nil

	if tile and self.thumbs._bottom_y > self.thumbs.size.y then
		self.thumbs:scroll_to_show_y(tile.pos.y + tile.size.y * 0.5)
	else
		self.thumbs:scroll_to_top()
	end
end

function SpellSelectView:hide()
	if self.hover_image then
		self.hover_image.hidden = true
	end

	PopUpView.hide(self)
end

OptionsView = class("OptionsView", PopUpView)

function OptionsView:initialize(sw, sh)
	PopUpView.initialize(self, V.v(sw, sh))

	self.back = KImageView:new("options_bg_notxt")
	self.pos = v(0, 0)
	self.back.anchor = v(self.back.size.x / 2, self.back.size.y / 2)
	self.back.pos = v(sw / 2, sh / 2 - 50)

	self:add_child(self.back)

	self.back.alpha = 1

	local mx = 100
	local y = 130
	local header = GGPanelHeader:new(_("OPTIONS"), 242)

	header.pos = V.v(240, CJK(41, 39, nil, 39))

	self.back:add_child(header)

	local title = GGOptionsLabel:new(V.v(240, 30))

	title.text = _("SFX")
	title.text_align = "center"
	title.fit_lines = 1
	title.anchor.x = title.size.x / 2
	title.pos = V.v(self.back.size.x / 2, y)
	title.vertical_align = "middle"

	self.back:add_child(title)

	y = y + title.size.y + 7

	local s_sfx = VolumeSlider:new("options_sounds_0004", "options_sounds_0005", "options_sounds_0006")

	s_sfx.pos = V.v(self.back.size.x / 2, y)
	s_sfx.anchor.x = s_sfx.size.x / 2

	function s_sfx:on_change(value)
		S:set_main_gain_fx(value)
	end

	s_sfx.id = "s_sfx"

	self.back:add_child(s_sfx)

	y = y + 50
	title = GGOptionsLabel:new(V.v(200, 30))
	title.text = _("Music")
	title.text_align = "center"
	title.fit_lines = 1
	title.pos = V.v(self.back.size.x / 2, y)
	title.anchor.x = title.size.x / 2
	title.vertical_align = "middle"

	self.back:add_child(title)

	y = y + title.size.y + 7

	local s_music = VolumeSlider:new("options_sounds_0001", "options_sounds_0002", "options_sounds_0003")

	function s_music:on_change(value)
		S:set_main_gain_music(value)
	end

	s_music.pos = V.v(self.back.size.x / 2, y)
	s_music.anchor.x = s_music.size.x / 2
	s_music.id = "s_music"

	self.back:add_child(s_music)

	y = y + 85 - 30
	title = GGOptionsLabel:new(V.v(200, 38))
	title.text = _("Difficulty")
	title.text_align = "center"
	title.vertical_align = CJK("middle-caps", "middle", nil, nil)
	title.pos = V.v(self.back.size.x / 2, y)
	title.anchor.x = title.size.x / 2
	title.propagate_on_click = true
	title.fit_size = true

	self.back:add_child(title)

	local button_height = 100

	local config_button = GGOptionsButton:new(_("MAP_UI_EDIT_CONFIG"))
	config_button:set_anchor_to_center()
	config_button.pos.x = -75
	config_button.pos.y = button_height
	function config_button.on_click()
		S:queue("GUIButtonCommon")
		screen_map.option_panel:hide()
		screen_map:ensure_config_panel_view():show()
	end

	self.back:add_child(config_button)

	button_height = button_height + 100
	local keyset_button = GGOptionsButton:new(_("MAP_UI_EDIT_KEYSET"))
	keyset_button:set_anchor_to_center()
	keyset_button.pos.x = -75
	keyset_button.pos.y = button_height
	function keyset_button.on_click()
		S:queue("GUIButtonCommon")
		screen_map.option_panel:hide()
		screen_map:ensure_keyset_panel_view():show()
	end

	self.back:add_child(keyset_button)

	button_height = button_height + 100
	local launch_options_button = GGOptionsButton:new(_("MAP_UI_EDIT_LAUNCH_OPTIONS"))
	launch_options_button:set_anchor_to_center()
	launch_options_button.pos.x = -75
	launch_options_button.pos.y = button_height
	function launch_options_button.on_click()
		S:queue("GUIButtonCommon")
		screen_map.option_panel:hide()
		screen_map:ensure_launch_options_panel_view():show()
	end

	self.back:add_child(launch_options_button)

	-- if not IS_ANDROID then
	button_height = button_height + 100
	local plugin_manager_button = GGOptionsButton:new(_("MAP_UI_PLUGIN_MANAGER"))
	plugin_manager_button:set_anchor_to_center()
	plugin_manager_button.pos.x = -75
	plugin_manager_button.pos.y = button_height
	function plugin_manager_button.on_click()
		S:queue("GUIButtonCommon")
		screen_map.option_panel:hide()
		screen_map:ensure_plugin_manager_view():show()
	end

	self.back:add_child(plugin_manager_button)
	-- end

	button_height = button_height + 100
	local restart_button = GGOptionsButton:new(_("MAP_UI_RESTART_GAME"))
	restart_button:set_anchor_to_center()
	restart_button.pos.x = -75
	restart_button.pos.y = button_height
	function restart_button.on_click()
		S:queue("GUIButtonCommon")

		R.full()
	end

	self.back:add_child(restart_button)

	button_height = 100
	local history_button = GGOptionsButton:new(_("MAP_UI_VIEW_CHANGELOG"))
	history_button:set_anchor_to_center()
	history_button.pos.x = self.back.size.x + 75
	history_button.pos.y = button_height
	function history_button.on_click()
		S:queue("GUIButtonCommon")
		screen_map.option_panel:hide()
		screen_map:ensure_changelog_view():show()
	end

	self.back:add_child(history_button)

	button_height = button_height + 100
	local ui_settings_button = GGOptionsButton:new(_("MAP_UI_UI_SETTINGS"))
	ui_settings_button:set_anchor_to_center()
	ui_settings_button.pos.x = self.back.size.x + 75
	ui_settings_button.pos.y = button_height
	function ui_settings_button.on_click()
		S:queue("GUIButtonCommon")
		screen_map.option_panel:hide()
		screen_map:ensure_ui_settings_panel_view():show()
	end

	self.back:add_child(ui_settings_button)

	button_height = button_height + 100
	local fps_button = GGOptionsButton:new(string.format(_("MAP_UI_FPS_FMT"), main.params.fps))
	fps_button:set_anchor_to_center()
	fps_button.pos.x = self.back.size.x + 75
	fps_button.pos.y = button_height
	fps_button.fps_options = {30, 60, 90, 120, 144}
	fps_button.current_fps_index = 1
	for i, fps in ipairs(fps_button.fps_options) do
		if main.params.fps == fps then
			fps_button.current_fps_index = i
			break
		end
	end
	function fps_button.on_click()
		S:queue("GUIButtonCommon")
		fps_button.current_fps_index = fps_button.current_fps_index % #fps_button.fps_options + 1
		local new_fps = fps_button.fps_options[fps_button.current_fps_index]
		main.params.fps = new_fps
		DRAW_FPS = new_fps
		TICK_LENGTH = 1 / new_fps

		-- 同步 Android 目标帧率（显示刷新率 + ADPF 调度目标）；非 Android 为 no-op
		if love.system and love.system.setTargetFrameRate then
			love.system.setTargetFrameRate(new_fps)
		end

		local settings = storage:load_settings()
		settings.fps = new_fps
		storage:save_settings(settings)
		fps_button.label.text = string.format(_("MAP_UI_FPS_FMT"), new_fps)
	end

	self.back:add_child(fps_button)

	if not IS_ANDROID then
		button_height = button_height + 100
		local editor_button = GGOptionsButton:new(_("MAP_UI_MAP_EDITOR"))
		editor_button:set_anchor_to_center()
		editor_button.pos.x = self.back.size.x + 75
		editor_button.pos.y = button_height
		function editor_button.on_click()
			S:queue("GUIButtonCommon")
			screen_map.done_callback({
				next_item_name = "game_editor"
			})
		end

		self.back:add_child(editor_button)
	end

	self.difficulty_idx = screen_map.user_data.difficulty

	if not self.difficulty_idx then
		self.difficulty_idx = 1
	end

	self.difficulty_labels = {"LEVEL_SELECT_DIFFICULTY_CASUAL", "LEVEL_SELECT_DIFFICULTY_NORMAL", "LEVEL_SELECT_DIFFICULTY_VETERAN", "LEVEL_SELECT_DIFFICULTY_IMPOSSIBLE"}
	y = y + 38

	local diff_bg = KImageView:new("difficulty_select_bg")

	diff_bg.anchor.x = diff_bg.size.x / 2
	diff_bg.pos = v(self.back.size.x / 2, y)

	self.back:add_child(diff_bg)

	self.difficulty = GGLabel:new(V.v(220, 46))
	self.difficulty.pos = v(self.back.size.x / 2, y)
	self.difficulty.anchor.x = self.difficulty.size.x / 2
	self.difficulty.vertical_align = CJK("middle-caps", "middle", nil, nil)
	self.difficulty.text_align = "center"
	self.difficulty.font_name = CJK("body", nil, nil, "h")
	self.difficulty.font_size = 24
	self.difficulty.text = _(self.difficulty_labels[self.difficulty_idx])
	self.difficulty.colors.text = {214, 189, 131, 255}
	self.difficulty.colors.text_default = {214, 189, 131}
	self.difficulty.colors.text_hover = {255, 223, 0}
	self.difficulty.fit_size = true

	self.back:add_child(self.difficulty)

	function self.difficulty.on_enter(this)
		this.colors.text = this.colors.text_hover
	end

	function self.difficulty.on_exit(this)
		this.colors.text = this.colors.text_default
	end

	function self.difficulty.on_click(this)
		screen_map.option_panel:hide()
		screen_map.difficulty_view:show()
	end

	mx = 150
	y = y + 120 - 10

	local b

	b = GGOptionsButton:new(_("BUTTON_QUIT"))
	b.anchor.x = 0
	b.pos = V.v(mx, y)

	function b.on_click()
		screen_map.done_callback({
			next_item_name = "slots"
		})
		S:queue("GUIButtonCommon")
	end

	self.quit = b

	self.back:add_child(b)

	b = GGOptionsButton:new(_("BUTTON_RESUME"))
	b.anchor.x = b.size.x
	b.pos = V.v(self.back.size.x - mx, y)

	function b.on_click()
		S:queue("GUIButtonCommon")
		self:hide()
	end

	self.resume = b

	self.back:add_child(b)

	local settings = storage:load_settings()

	if settings then
		if settings.volume_fx and type(settings.volume_fx) == "number" then
			s_sfx:set_value(km.clamp(0, 1, settings.volume_fx))
		end

		if settings.volume_music and type(settings.volume_music) == "number" then
			s_music:set_value(km.clamp(0, 1, settings.volume_music))
		end
	end
end

function OptionsView:show()
	OptionsView.super.show(self)

	self.difficulty_idx = screen_map.user_data.difficulty

	if not self.difficulty_idx then
		self.difficulty_idx = 1
	end

	self.difficulty.text = _(self.difficulty_labels[self.difficulty_idx])
	self._last_volume_fx = km.clamp(0, 1, self:get_child_by_id("s_sfx").value)
	self._last_volume_music = km.clamp(0, 1, self:get_child_by_id("s_music").value)
end

function OptionsView:hide()
	OptionsView.super.hide(self)

	local s_sfx = self:get_child_by_id("s_sfx")
	local s_music = self:get_child_by_id("s_music")

	if self._last_volume_fx ~= s_sfx.value or self._last_volume_music ~= s_music.value then
		local settings = storage:load_settings()

		settings.volume_fx = km.clamp(0, 1, s_sfx.value)
		settings.volume_music = km.clamp(0, 1, s_music.value)

		storage:save_settings(settings)
	end
end

DifficultyButton = class("DifficultyButton", KImageButton)

function DifficultyButton:initialize(label_text, desc_text, difficulty)
	KImageButton.initialize(self, "difficulty_btns_notxt_marco_0001", "difficulty_btns_notxt_marco_0002", "difficulty_btns_notxt_marco_0001")

	self.scale = V.v(1, 1)
	self.on_down_scale = 0.98
	self.anchor.x, self.anchor.y = self.size.x / 2, self.size.y / 2

	local illus = KImageView:new("difficulty_btns_ilustraciones_000" .. difficulty)

	illus.anchor.x, illus.anchor.y = illus.size.x / 2, illus.size.y / 2
	illus.pos.x, illus.pos.y = self.size.x / 2, self.size.y / 2

	self:add_child(illus)

	local glow = KImageView:new("difficulty_btns_notxt_marco_0003")

	glow.hidden = true

	self:add_child(glow)

	self.glow = glow

	local label = GGShaderLabel:new(V.v(268, 50))

	label.font_name = "h"
	label.font_size = 46
	label.text_align = "center"
	label.vertical_align = "middle-caps"
	label.colors.text = {255, 226, 99, 255}
	label.propagate_on_up = true
	label.propagate_on_down = true
	label.propagate_on_click = true
	label.text = label_text
	label.fit_lines = 1
	label.shaders = {"p_bands", "p_outline", "p_glow"}
	label.shader_args = {{
		margin = 2,
		p1 = 0,
		p2 = 0.47,
		c1 = {1, 0.8862745098039215, 0.38823529411764707, 1},
		c2 = {1, 0.8862745098039215, 0.38823529411764707, 1},
		c3 = {0.8509803921568627, 0.5137254901960784, 0.10588235294117647, 1}
	}, {
		thickness = 2.5,
		outline_color = {0.2901960784313726, 0.1607843137254902, 0, 1}
	}, {
		thickness = 1.6,
		glow_color = {0, 0, 0, 0.6}
	}}
	label.anchor = v(label.size.x / 2, label.size.y)
	label.pos = v(self.size.x / 2, 272)

	self:add_child(label)

	self.label = label

	local desc = GGLabel:new(V.v(260, 92))

	desc.font_name = "body"
	desc.font_size = 20
	desc.line_height = CJK(1, nil, nil, 0.8)
	desc.text_align = "center"
	desc.vertical_align = "top"
	desc.colors.text = {255, 232, 189, 255}
	desc.propagate_on_up = true
	desc.propagate_on_down = true
	desc.propagate_on_click = true
	desc.text = desc_text
	desc.fit_lines = 3
	desc.anchor = v(desc.size.x / 2, 0)
	desc.pos = v(self.size.x / 2, 280)

	self:add_child(desc)

	self.desc = desc
end

function DifficultyButton:on_down(button, x, y)
	if self.on_down_scale then
		self.original_scale = V.vclone(self.scale)
		self.scale.x, self.scale.y = self.scale.x * self.on_down_scale, self.scale.y * self.on_down_scale
	end
end

function DifficultyButton:on_up(button, x, y)
	if self.on_down_scale and self.original_scale then
		self.scale = self.original_scale
	end
end

function DifficultyButton:on_exit(drag_view)
	if DifficultyButton.super.on_exit then
		DifficultyButton.super.on_exit(self, drag_view)
	end

	if self.on_down_scale and self.original_scale then
		self.scale = self.original_scale
	end

	self.glow.hidden = true
end

function DifficultyButton:on_enter(drag_view)
	if DifficultyButton.super.on_enter then
		DifficultyButton.super.on_enter(self, drag_view)
	end

	self.glow.hidden = false
end

function DifficultyButton:disable(tint, color)
	DifficultyButton.super.disable(self, tint, color)

	local args = self.label.shader_args[1]

	args.c1 = {0.6078431372549019, 0.49411764705882355, 0, 1}
	args.c2 = {0.6078431372549019, 0.49411764705882355, 0, 1}
	args.c3 = {0.4588235294117647, 0.12156862745098039, 0, 1}
end

function DifficultyButton:enable(untint)
	DifficultyButton.super.disable(self, untint)

	local args = self.label.shader_args[1]

	args.c1 = {1, 0.8862745098039215, 0.38823529411764707, 1}
	args.c2 = {1, 0.8862745098039215, 0.38823529411764707, 1}
	args.c3 = {0.8509803921568627, 0.5137254901960784, 0.10588235294117647, 1}
end

DifficultyView = class("DifficultyView", PopUpView)

function DifficultyView:initialize(sw, sh)
	PopUpView.initialize(self, V.v(sw, sh))

	self.back = KImageView:new("difficulty_bg_notxt")
	self.back.anchor = v(self.back.size.x / 2, self.back.size.y / 2)
	self.back.pos = v(sw / 2, sh / 2)

	self:add_child(self.back)

	sw = self.back.size.x
	sh = self.back.size.y

	local header = GGPanelHeader:new(_("DIFFICULTY LEVEL"), 260)

	header.pos = V.v(sw / 2, 29)
	header.anchor.x = 130

	self.back:add_child(header)

	local b_y = sh / 2 - 20
	local sep = -60

	local b_texts = {{_("LEVEL_SELECT_DIFFICULTY_CASUAL"), _("For beginners to strategy games!")}, {_("LEVEL_SELECT_DIFFICULTY_NORMAL"), _("A good challenge!")}, {_("LEVEL_SELECT_DIFFICULTY_VETERAN"), _("Hardcore! play at your own risk!")}}

	table.insert(b_texts, {_("LEVEL_SELECT_DIFFICULTY_IMPOSSIBLE"), _("DIFFICULTY_SELECTION_IMPOSSIBLE_DESCRIPTION")})

	for i, set in pairs(b_texts) do
		local title, desc = unpack(set)
		local b = DifficultyButton:new(title, desc, i)
		local bw = b.size.x
		local x = sw / 2 + (2 * i - 5) * (bw / 2 + sep / 2)

		b.pos = V.v(x, b_y)
		b.scale = V.v(0.75, 0.75)

		function b.on_click(this, b, x, y)
			S:queue("GUIButtonCommon")

			screen_map.user_data.difficulty = i

			storage:save_slot(screen_map.user_data)
			self:hide()
		end

		self.back:add_child(b)
	end

	local tip = GGLabel:new(V.v(550, 40))

	tip.font_name = "body"
	tip.font_size = 20
	tip.text_align = "left"
	tip.vertical_align = "middle"
	tip.colors.text = {255, 232, 189, 255}
	tip.propagate_on_up = true
	tip.propagate_on_down = true
	tip.propagate_on_click = true
	tip.text = _("You can always change the difficulty in the options menu.")
	tip.fit_lines = 1
	tip.anchor = v(0, 0)
	tip.pos = v(354 + 82, 584)

	self.back:add_child(tip)
end

local EditablePanelView = require("dove_modules.gui.editable_panel_view")

ConfigPanelView = class("ConfigPanelView", EditablePanelView)

function ConfigPanelView:initialize(sw, sh, keyboard, controller)
	EditablePanelView.initialize(self, sw, sh, _("MAP_UI_CUSTOM_CONFIG_TITLE"), keyboard, controller, configer.default("config"))
	self:set_key_label_map({
		hero_level_at_start = _("MAP_UI_CFG_HERO_LEVEL_AT_START"),
		reverse_path = _("MAP_UI_CFG_REVERSE_PATH"),
		enabled = _("MAP_UI_CFG_ENABLED"),
		enemy_count_multiplier = _("MAP_UI_CFG_ENEMY_COUNT_MULTIPLIER"),
		enemy_gold_multiplier = _("MAP_UI_CFG_ENEMY_GOLD_MULTIPLIER"),
		enemy_health_multiplier = _("MAP_UI_CFG_ENEMY_HEALTH_MULTIPLIER"),
		enemy_damage_multiplier = _("MAP_UI_CFG_ENEMY_DAMAGE_MULTIPLIER"),
		enemy_health_damage_multiplier = _("MAP_UI_CFG_ENEMY_HEALTH_DAMAGE_MULTIPLIER"),
		enemy_speed_multiplier = _("MAP_UI_CFG_ENEMY_SPEED_MULTIPLIER"),
		gold_multiplier = _("MAP_UI_CFG_GOLD_MULTIPLIER"),
		hero_damage_multiplier = _("MAP_UI_CFG_HERO_DAMAGE_MULTIPLIER"),
		hero_xp_gain_multiplier = _("MAP_UI_CFG_HERO_XP_GAIN_MULTIPLIER"),
		hero_health_damage_multiplier = _("MAP_UI_CFG_HERO_HEALTH_DAMAGE_MULTIPLIER"),
		ban_random_towers = _("MAP_UI_CFG_BAN_RANDOM_TOWERS"),
		random_creeps = _("MAP_UI_CFG_RANDOM_CREEPS"),
		build_random_towers = _("MAP_UI_CFG_BUILD_RANDOM_TOWERS"),
		random_hero = _("MAP_UI_CFG_RANDOM_HERO"),
		tower_cooldown_divider = _("MAP_UI_CFG_TOWER_COOLDOWN_DIVIDER"),
		tower_damage_multiplier = _("MAP_UI_CFG_TOWER_DAMAGE_MULTIPLIER"),
		tower_range_multiplier = _("MAP_UI_CFG_TOWER_RANGE_MULTIPLIER"),
		extra_soldiers = _("MAP_UI_CFG_EXTRA_SOLDIERS")
	})
end

function ConfigPanelView:load()
	self.data_group:set_all_data(configer.config())
end

function ConfigPanelView:save()
	local config = configer.config()

	for k, v in pairs(self.data_group:get_all_data()) do
		config[k] = v
	end

	configer.save("config")
end

CriketPanelView = class("CriketPanelView", EditablePanelView)

function CriketPanelView:initialize(sw, sh, keyboard, controller)
	EditablePanelView.initialize(self, sw, sh, _("MAP_UI_CRIKET_CONFIG_TITLE"), keyboard, controller, configer.default("criket"))
	self:set_key_label_map({
		on = _("MAP_UI_CRIKET_ENABLED")
	-- fps_transformed = "请勿修改本条",
	-- gold_judge = "启用金币裁判",
	-- cash = "初始资金",
	-- gold_base = "金币基准值"
	})
end

function CriketPanelView:load()
	self.data_group:set_all_data(configer.criket())
end

function CriketPanelView:save()
	local criket = configer.criket()

	for k, v in pairs(self.data_group:get_all_data()) do
		criket[k] = v
	end

	configer.save("criket")
end

KeysetPanelView = class("KeysetPanelView", EditablePanelView)

function KeysetPanelView:initialize(sw, sh, keyboard, controller)
	EditablePanelView.initialize(self, sw, sh, _("MAP_UI_KEYSET_TITLE"), keyboard, controller, configer.default("keyset"))
	self:set_key_label_map({
		pow_1 = _("MAP_UI_KEY_POW_1"),
		pow_2 = _("MAP_UI_KEY_POW_2"),
		hero_1 = _("MAP_UI_KEY_HERO_1"),
		hero_2 = _("MAP_UI_KEY_HERO_2"),
		hero_3 = _("MAP_UI_KEY_HERO_3"),
		hero_4 = _("MAP_UI_KEY_HERO_4"),
		hero_5 = _("MAP_UI_KEY_HERO_5"),
		reinforce = _("MAP_UI_KEY_REINFORCE"),
		reinforce_other = _("MAP_UI_KEY_REINFORCE_OTHER"),
		next_wave = _("MAP_UI_KEY_NEXT_WAVE"),
		slow = _("MAP_UI_KEY_SLOW"),
		quick = _("MAP_UI_KEY_QUICK"),
		normal = _("MAP_UI_KEY_NORMAL"),
		criket_toggle = _("MAP_UI_KEY_CRIKET_TOGGLE"),
		barrack_seek = _("MAP_UI_KEY_BARRACK_SEEK"),
		hero_menu_toggle = _("MAP_UI_KEY_HERO_MENU_TOGGLE"),
		force_next_wave = _("MAP_UI_KEY_FORCE_NEXT_WAVE"),
		wealthy = _("MAP_UI_KEY_WEALTHY"),
		healthy = _("MAP_UI_KEY_HEALTHY"),
		fps = _("MAP_UI_KEY_FPS"),
		restart = _("MAP_UI_KEY_RESTART"),
		random_towers = _("MAP_UI_KEY_RANDOM_TOWERS")
	})
end

function KeysetPanelView:load()
	self.data_group:set_all_data(configer.keyset())
end

function KeysetPanelView:save()
	local keyset = configer.keyset()

	for k, v in pairs(self.data_group:get_all_data()) do
		keyset[k] = v
	end

	configer.save("keyset")
end

LaunchOptionsPanelView = class("LaunchOptionsPanelView", EditablePanelView)

function LaunchOptionsPanelView:initialize(sw, sh, keyboard, controller)
	EditablePanelView.initialize(self, sw, sh, _("MAP_UI_LAUNCH_OPTIONS_TITLE"), keyboard, controller, require("settings_template").launch_options)

	local key_label_map = {
		skip_settings = _("MAP_UI_LAUNCH_SKIP_SETTINGS"),
		skip_must_read = _("MAP_UI_LAUNCH_SKIP_MUST_READ"),
		skip_slot = _("MAP_UI_LAUNCH_SKIP_SLOT")
	}

	-- 语言启动屏只在安卓端存在，电脑端不显示这个开关（电脑端由设置界面选语言）
	if IS_ANDROID then
		key_label_map.skip_language_select = _("MAP_UI_LAUNCH_SKIP_LANGUAGE_SELECT")
	end

	self:set_key_label_map(key_label_map)
end

function LaunchOptionsPanelView:load()
	local launch_options = main.params.launch_options
	self.data_group:set_all_data(launch_options)
end

function LaunchOptionsPanelView:save()
	local launch_options = main.params.launch_options

	for k, v in pairs(self.data_group:get_all_data()) do
		launch_options[k] = v
	end

	storage:save_settings(main.params)
end

UISettingsPanelView = class("UIPanelView", EditablePanelView)

function UISettingsPanelView:initialize(sw, sh, keyboard, controller)
	EditablePanelView.initialize(self, sw, sh, _("MAP_UI_UI_SETTINGS"), keyboard, controller, configer.default("ui_settings"))
	self:set_key_label_map({
		hud_scale = _("MAP_UI_UISET_HUD_SCALE"),
		damage_numbers_enabled = _("MAP_UI_UISET_DAMAGE_NUMBERS"),
		heal_numbers_enabled = _("MAP_UI_UISET_HEAL_NUMBERS"),
		perf_enabled = _("MAP_UI_UISET_PERF_ENABLED"),
		coordinate_enabled = _("MAP_UI_UISET_COORDINATE"),
		hero_menu_enabled = _("MAP_UI_UISET_HERO_MENU"),
		tower_menu_enabled = _("MAP_UI_UISET_TOWER_MENU"),
		tower_menu_grid_background_hidden = _("MAP_UI_UISET_TOWER_MENU_GRID_BG_HIDDEN"),
		tower_menu_grid_rows = _("MAP_UI_UISET_TOWER_MENU_GRID_ROWS"),
		tower_menu_grid_cols = _("MAP_UI_UISET_TOWER_MENU_GRID_COLS"),
		game_gui_minified = _("MAP_UI_UISET_GAME_GUI_MINIFIED"),
		damage_trace_enabled = _("MAP_UI_UISET_DAMAGE_TRACE")
	})
end

function UISettingsPanelView:load()
	local ui_settings = configer.ui_settings()

	if IS_ANDROID then
		-- 这里要通过长宽比来判断，因为有些安卓设备虽然是移动平台但屏幕比较大，适合用桌面版的 HUD 布局和大小
		local aspect_ratio = self.sw / self.sh
		if aspect_ratio > 1920 / 1080 and ui_settings.hud_scale < 1.35 then
			-- 屏幕更宽的设备使用放大 HUD，屏幕更窄的设备使用桌面的 HUD
			ui_settings.hud_scale = 1.35
			configer.save("ui_settings")
		end
	end
	self.data_group:set_all_data(ui_settings)
end

function UISettingsPanelView:save()
	local ui_settings = configer.ui_settings()

	for k, v in pairs(self.data_group:get_all_data()) do
		ui_settings[k] = v
	end

	configer.save("ui_settings")
end

return screen_map
