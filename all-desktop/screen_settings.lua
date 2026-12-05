local V = require("lib.klua.vector")
local F = require("lib.klove.font_db")
local I = require("lib.klove.image_db")
local SH = require("klove.shader_db")
local timer = require("lib.hump.timer")
local i18n = require("i18n")
local storage = require("all.storage")
local MU = require("main_utils")
local S = require("sound_db")
local restart = require("all.restart")
local U = require("utils")
local GENS = require("generations.registry")
local FS = love.filesystem
local PluginManager = require("dove_modules.gui.plugin_manager_view")

require("dove_modules.gui.numeric_keyboard_view")

local G = love.graphics
local screen = {}
local colors = {
	background = {17, 26, 36, 255},
	surface = {28, 40, 54, 255},
	border = {52, 72, 92, 255},
	title = {241, 246, 252, 255},
	text = {182, 198, 215, 255},
	accent = {36, 96, 149, 255}
}
local update_sites = {{"IPv6", "https://krdovedownload6.crazyspotteddove.top:52000/"}, {"IPv4", "https://krdovedownload4.crazyspotteddove.top/"}}

local function label(parent, x, y, w, h, text, size, title)
	local view = PluginLabel:new(V.v(w, h))
	view.pos = V.v(x, y)
	view.font_name = title and "sans_bold" or "body"
	view.font_size = size
	view.text_align = "left"
	view.vertical_align = "middle"
	view.fit_lines = 1
	view.colors.text = title and colors.title or colors.text
	view.text = text
	parent:add_child(view)
	return view
end

local function button(parent, x, y, w, h, text, hint, action)
	local view = PluginActionButton:new(text, V.v(w, h))
	view.pos = V.v(x, y)
	view.hint = hint
	view.default_background = colors.surface
	view:_refresh()
	view.on_press = action
	parent:add_child(view)
	return view
end

function screen:resize()
	local x, y, safe_w, safe_h = love.window.getSafeArea()
	local scale = math.min(safe_w / REF_W, safe_h / REF_H)
	if self.window then
		local size = self.window.size
		scale = math.min(safe_w / size.x, safe_h / size.y)
		self.window.scale = V.v(scale, scale)
		self.window.origin = V.v(x + (safe_w - size.x * scale) / 2, y + (safe_h - size.y * scale) / 2)
	else
		self.window = KWindow:new(V.v(safe_w / scale, safe_h / scale))
		self.window.scale = V.v(scale, scale)
		self.window.origin = V.v(x, y)
		self.window.timer = timer()
		self.window.colors.background = colors.background
	end
	GGLabel.static.font_scale = scale
	GGLabel.static.ref_h = REF_H
end

function screen:open_plugins()
	if not self.plugin_manager then
		local window = self.window
		local sw, sh = window.size.x, window.size.y - self.header_h
		if not self.runtime and not self.atlas_scale then
			local texture_path = KR_PATH_ASSETS_GAME_TARGET .. "/images/" .. self.params.texture_size
			local scale = REF_H / TEXTURE_SIZE_ALIAS[self.params.texture_size]
			SH:init(KR_PATH_ASSETS_ALL_TARGET .. "/shaders")
			for _, group in ipairs({"view_options", "level_select"}) do
				I:load_atlas_new(scale, texture_path, group)
			end
			self.atlas_scale = scale
		end
		local keyboard = NumericKeyboardView:new(window.size.x, window.size.y)
		keyboard.responder_setter = function(view)
			window:set_responder(view)
		end
		window:add_child(keyboard)
		local manager = PluginManager:new(sw, sh, keyboard, window, self.params, function()
			self:show_page(self.next_page)
		end, self.runtime, function()
			self.starting = "restart"
		end)
		manager.pos.y = self.header_h
		manager.on_applied = function()
			self.map_dirty = true
		end
		window:add_child(manager)
		self.plugin_manager = manager
	end
	self.plugin_manager:show()
end

function screen:show_page(page)
	if self.page == "plugins" and not self.plugin_manager.hidden then
		if page ~= "plugins" then
			self.next_page = page
			if self.plugin_manager:apply() then
				self.plugin_manager:close()
			end
		end
		return
	end
	self.window:set_responder(nil)
	self.window:focus_view(nil)
	self.page = page
	self.next_page = "home"
	for key, view in pairs(self.pages) do
		view.hidden = key ~= page
	end
	for key, item in pairs(self.navigation) do
		item.default_background = key == page and colors.accent or colors.surface
		item:_refresh()
	end
	if page == "plugins" then
		self:open_plugins()
		self.header:order_to_front()
	end
end

---设置主页背景，传 nil 时使用默认纯色底。
---@param image love.Image|nil
function screen:set_background(image)
	self.background = image
end

function screen:build_home()
	local sw, sh, gap, unit = self.sw, self.sh, self.gap, self.unit
	local root = KView:new(V.v(sw, sh))
	self.window:add_child(root)
	self.pages.home = root
	root.background_quad = G.newQuad(0, 0, 1, 1, 1, 1)
	root._draw_self = function()
		if self.background then
			local w, h = self.background:getDimensions()
			local scale = math.max(sw / w, sh / h)
			local width, height = sw / scale, sh / scale
			root.background_quad:setViewport((w - width) / 2, (h - height) / 2, width, height, w, h)
			G.setColor(1, 1, 1)
			G.draw(self.background, root.background_quad, 0, 0, 0, scale)
		end
	end

	local w, h = unit * 12, unit * 2.9
	local y = sh - gap * 2 - h
	self.status = label(root, gap * 2, y - unit * 1.6, sw - gap * 4, unit * 1.4, self.recovery and _("LAUNCHER_RECOVERY") or "", unit * 0.9)
	button(root, sw - 2 * w - gap * 3, y, w, h, _("LAUNCHER_WEBSITE"), _("LAUNCHER_HINT_WEBSITE"), function()
		if not love.system.openURL("https://krdove.crazyspotteddove.top") then
			self.status.text = _("LAUNCHER_BROWSER_FAILED")
		end
	end)
	local play = button(root, sw - w - gap * 2, y, w, h, self.runtime and _("LAUNCHER_RETURN") or _("LAUNCHER_PLAY"), nil, function()
		self.starting = "play"
	end)
	play.default_background = colors.accent
	play:_refresh()
end

function screen:build()
	local sw, sh = self.window.size.x, self.window.size.y
	local unit = F:f("body", 13):getHeight()
	local gap = unit
	self.sw, self.sh, self.unit, self.gap = sw, sh, unit, gap
	self.header_h = unit * 3.5
	self.pages = {}
	self.navigation = {}
	self:build_home()
	self:build_settings()
	self:build_slots()

	local header = KView:new(V.v(sw, self.header_h))
	header.colors.background = colors.surface
	self.window:add_child(header)
	self.header = header
	local title_w = math.min(sw * 0.35, unit * 24)
	label(header, gap * 1.5, 0, title_w, self.header_h, _("LAUNCHER_TITLE"), unit * 1.08, true)
	local nav_h = unit * 2.3
	local nav_w = math.min((sw - title_w - gap * 5) / 4, unit * 9)
	local x = sw - gap - 4 * (nav_w + gap / 2)
	for nav_index, item in ipairs({{"home", "LAUNCHER_HOME"}, {"slots", "LAUNCHER_SLOTS"}, {"settings", "LAUNCHER_SETTINGS"}, {"plugins", "LAUNCHER_PLUGINS"}}) do
		local page, key = item[1], item[2]
		self.navigation[page] = button(header, x, (self.header_h - nav_h) / 2, nav_w, nav_h, _(key), nil, function()
			self:show_page(page)
		end)
		x = x + nav_w + gap / 2
	end
end

local function option_list(parent, x, y, w, h, options, selected_index, row_h, on_select)
	local list = KScrollList:new(V.v(w, h))
	list.pos = V.v(x, y)
	list.drag_scroll_threshold = row_h / 3
	list.scroll_amount = row_h
	list:set_scroller_size(6)
	list.colors.scroller_background = colors.surface
	list.colors.scroller_foreground = colors.border
	parent:add_child(list)

	local item_w = w - list.scroller_rect.size.x
	local rows = {}
	local selected = selected_index

	local function refresh()
		for index, row in ipairs(rows) do
			row.default_background = index == selected and colors.accent or colors.surface
			row:_refresh()
		end
	end

	for index, option in ipairs(options) do
		local row = PluginActionButton:new(option[1], V.v(item_w, row_h))
		row.shape.args = {"fill", 0, 0, item_w, row_h, 0, 0}
		row.on_press = function()
			selected = index
			refresh()
			on_select(option)
		end
		list:add_row(row)
		list:add_row(KVirtualView:new(V.v(item_w, 2)))
		rows[index] = row
	end

	refresh()
	return list
end

local function draw_star(x, y, radius)
	local points = {}
	for i = 1, 10 do
		local angle = -math.pi / 2 + (i - 1) * math.pi / 5
		local r = i % 2 == 1 and radius or radius * 0.45
		points[#points + 1] = x + math.cos(angle) * r
		points[#points + 1] = y + math.sin(angle) * r
	end
	G.setColor(0.89, 0.75, 0.27, 1)
	G.polygon("fill", points)
end

local function draw_shield(x, y, radius)
	local points = {
		x,
		y - radius,
		x + radius * 0.9,
		y - radius * 0.45,
		x + radius * 0.7,
		y + radius * 0.55,
		x,
		y + radius,
		x - radius * 0.7,
		y + radius * 0.55,
		x - radius * 0.9,
		y - radius * 0.45
	}
	G.setColor(0.47, 0.67, 1, 1)
	G.polygon("fill", points)
end

local function draw_iron(x, y, radius)
	local points = {x, y - radius, x + radius, y, x, y + radius, x - radius, y}
	G.setColor(0.78, 0.45, 0.45, 1)
	G.polygon("fill", points)
end

local function selected_index_of(options, match)
	for index, option in ipairs(options) do
		if match(option) then
			return index
		end
	end
	return 1
end

function screen:build_settings()
	local sw, sh, unit, gap = self.sw, self.sh, self.unit, self.gap
	local row_h = unit * 2.1
	local list_row_h = unit * 1.65
	local label_h = unit * 1.6
	local root = KView:new(V.v(sw, sh - self.header_h))
	root.pos.y = self.header_h
	self.window:add_child(root)
	self.pages.settings = root

	local left = gap * 1.5
	local content_top = gap
	local col_gap = gap * 2
	local col_w = (sw - 2 * left - col_gap) / 2
	local left_x = left
	local right_x = left + col_w + col_gap
	local control_w = col_w * 0.26
	local control_h = row_h * 0.85
	local label_w = col_w - control_w - gap * 2

	local function section_label(x, y, text)
		label(root, x, y, col_w, label_h, text, unit * 0.85, true)
		return y + label_h
	end

	local function toggle_line(x, y, text, value, on_change)
		local row = KView:new(V.v(col_w, row_h))
		row.pos = V.v(x, y)
		row.colors.background = colors.surface
		row.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, col_w, row_h, gap / 3, gap / 3}
		}
		root:add_child(row)
		label(row, gap, 0, label_w, row_h, text, unit * 0.78)
		local control = PluginToggleButton:new(value, V.v(control_w, control_h), 11)
		control.pos = V.v(col_w - control_w - gap, (row_h - control_h) / 2)
		control.on_change = function(_, new_value)
			on_change(new_value)
		end
		row:add_child(control)
		return y + row_h
	end

	local y = content_top
	y = section_label(left_x, y, _("SETTINGS_LANGUAGE"))
	local locale_h = math.min(#self.locales, 4) * list_row_h
	option_list(root, left_x, y, col_w, locale_h, self.locales, selected_index_of(self.locales, function(option)
		return option[2] == self.params.locale
	end), list_row_h, function(option)
		self.params.locale = option[2]
		self.changed_locale = true
	end)
	y = y + locale_h + gap * 2
	if not IS_ANDROID then
		y = section_label(left_x, y, _("SETTINGS_SCREEN_RESOLUTION"))
		local resolution_h = math.min(#self.resolutions, 5) * list_row_h
		option_list(root, left_x, y, col_w, resolution_h, self.resolutions, selected_index_of(self.resolutions, function(option)
			return option[2] == self.params.width and option[3] == self.params.height
		end), list_row_h, function(option)
			self.params.width = option[2]
			self.params.height = option[3]
		end)
		y = y + resolution_h + gap * 2
	end
	y = section_label(left_x, y, _("SETTINGS_UI_UPDATE_IPV"))
	local site_h = math.min(#update_sites, 2) * list_row_h
	option_list(root, left_x, y, col_w, site_h, update_sites, selected_index_of(update_sites, function(option)
		return option[2] == self.params.update_last_site
	end), list_row_h, function(option)
		self.params.update_last_site = option[2]
	end)

	y = content_top
	y = section_label(right_x, y, _("SETTINGS_FRAMES_PER_SECOND"))
	local fps_h = math.min(#self.fps_options, 5) * list_row_h
	option_list(root, right_x, y, col_w, fps_h, self.fps_options, selected_index_of(self.fps_options, function(option)
		return option[2] == self.params.fps
	end), list_row_h, function(option)
		self.params.fps = option[2]
	end)
	y = y + fps_h + gap * 2

	if not IS_ANDROID then
		y = toggle_line(right_x, y, _("SETTINGS_FULLSCREEN"), self.params.fullscreen, function(value)
			self.params.fullscreen = value
		end)
		y = toggle_line(right_x, y, _("SETTINGS_VSYNC"), self.params.vsync, function(value)
			self.params.vsync = value
		end)
		y = toggle_line(right_x, y, _("SETTINGS_LARGE_MOUSE_POINTER"), self.params.large_pointer, function(value)
			self.params.large_pointer = value
		end)
		y = toggle_line(right_x, y, _("SETTINGS_UI_CHECK_UPDATE_ON_START"), self.params.update_enabled, function(value)
			self.params.update_enabled = value
		end)
	end

	y = y + gap
	y = section_label(right_x, y, _("MAP_UI_LAUNCH_OPTIONS_TITLE"))
	local launch_options = self.params.launch_options
	y = toggle_line(right_x, y, _("MAP_UI_LAUNCH_SKIP_MUST_READ"), launch_options.skip_must_read, function(value)
		launch_options.skip_must_read = value
	end)
	if IS_ANDROID then
		y = toggle_line(right_x, y, _("MAP_UI_LAUNCH_SKIP_LANGUAGE_SELECT"), launch_options.skip_language_select, function(value)
			launch_options.skip_language_select = value
		end)
	end
	y = toggle_line(right_x, y, _("LAUNCHER_SKIP"), launch_options.skip_settings, function(value)
		launch_options.skip_settings = value
	end)
end

function screen:build_slots()
	local sw, sh, unit, gap = self.sw, self.sh, self.unit, self.gap
	local root = KView:new(V.v(sw, sh - self.header_h))
	root.pos.y = self.header_h
	self.window:add_child(root)
	self.pages.slots = root
	local left = gap * 1.5
	local label_h = unit * 1.8
	local row_h = unit * 2.55

	local function list_slot_indices()
		local indices = {}
		for _, name in ipairs(FS.getDirectoryItems("")) do
			local folder = name:match("^slot_(%d+)$")
			local legacy = name:match("^slot_(%d+)%.lua$")
			if legacy or folder and FS.getInfo(name .. "/meta.lua", "file") then
				indices[tonumber(legacy or folder)] = true
			end
		end
		local sorted = {}
		for index in pairs(indices) do
			sorted[#sorted + 1] = index
		end
		table.sort(sorted)
		return sorted
	end

	local slots_y = gap
	label(root, left, slots_y, sw - 2 * left, label_h, _("LAUNCHER_SLOTS"), unit * 0.85, true)
	local slot_list_y = slots_y + label_h
	local slot_row_h = row_h
	local indices = {}
	local slot_list = KScrollList:new(V.v(sw - 2 * left, root.size.y - slot_list_y - gap * 1.5))
	slot_list.pos = V.v(left, slot_list_y)
	slot_list.drag_scroll_threshold = gap / 2
	slot_list.scroll_amount = slot_row_h
	slot_list:set_scroller_size(gap / 2)
	slot_list.colors.scroller_background = colors.surface
	slot_list.colors.scroller_foreground = colors.border
	root:add_child(slot_list)

	local slot_row_w = slot_list.size.x - slot_list.scroller_rect.size.x
	local total_stars = GENS:total_max_stars()

	local function rebuild_slots()
		local scroll = slot_list.scroll_origin_y
		slot_list:clear_rows()
		indices = list_slot_indices()
		self.selected_slot_idx = self.selected_slot_idx or indices[1] or 1
		local col_star = slot_row_w * 0.28
		local col_heroic = slot_row_w * 0.43
		local col_iron = slot_row_w * 0.56
		local delete_w = math.floor(unit * 4.5)
		local delete_x = slot_row_w - delete_w - gap

		for slot_index, index in ipairs(indices) do
			local slot = storage:load_slot(index, true)
			local stars, heroic, iron = 0, 0, 0
			if slot then
				stars, heroic, iron = U.count_stars(slot)
			end
			local selected = index == self.selected_slot_idx
			local row = KView:new(V.v(slot_row_w, slot_row_h))
			row.colors.background = selected and colors.accent or colors.surface
			row.shape = {
				name = "rectangle",
				args = {"fill", 0, 0, slot_row_w, slot_row_h, 0, 0}
			}
			row.propagate_on_down = true
			row.propagate_on_up = true
			row.on_click = function()
				self.selected_slot_idx = index
				self._slot_delete_confirm = nil
				rebuild_slots()
			end
			row.draw = function(view)
				KView.draw(view)
				local center_y = slot_row_h / 2
				draw_star(col_star, center_y, unit / 3)
				draw_shield(col_heroic, center_y, unit / 3)
				draw_iron(col_iron, center_y, unit / 3)
			end
			slot_list:add_row(row)

			local name_label = label(row, gap, 0, col_star - gap * 2, slot_row_h, string.format(_("LAUNCHER_SLOT_FMT"), index), unit * 0.8)
			name_label.propagate_on_click = true
			local star_label = label(row, col_star + 10, 0, col_heroic - col_star - 18, slot_row_h, string.format("%d/%d", stars, total_stars), unit * 0.72)
			star_label.propagate_on_click = true
			local heroic_label = label(row, col_heroic + 10, 0, col_iron - col_heroic - 18, slot_row_h, tostring(heroic), unit * 0.72)
			heroic_label.propagate_on_click = true
			local iron_label = label(row, col_iron + 10, 0, delete_x - col_iron - gap * 2, slot_row_h, tostring(iron), unit * 0.72)
			iron_label.propagate_on_click = true

			local deleting = self._slot_delete_confirm == index
			local delete_btn = PluginActionButton:new(deleting and _("LAUNCHER_SLOT_DELETE_CONFIRM") or _("LAUNCHER_SLOT_DELETE"), V.v(delete_w, slot_row_h - gap))
			delete_btn.pos = V.v(delete_x, gap / 2)
			delete_btn.shape.args = {"fill", 0, 0, delete_w, slot_row_h - gap, 0, 0}
			delete_btn.default_background = deleting and {170, 52, 48, 255} or colors.border
			delete_btn:_refresh()
			delete_btn.on_press = function()
				if self._slot_delete_confirm == index then
					local deleted = storage:delete_slot(index)
					self._slot_delete_confirm = nil
					if deleted then
						self.map_dirty = self.map_dirty or index == storage.active_slot_idx
						if self.selected_slot_idx == index then
							self.selected_slot_idx = nil
						end
					end
					rebuild_slots()
				else
					self._slot_delete_confirm = index
					rebuild_slots()
				end
			end
			row:add_child(delete_btn)
			slot_list:add_row(KVirtualView:new(V.v(slot_row_w, 2)))
		end

		local new_index = indices[#indices] and indices[#indices] + 1 or 1
		local new_row = PluginActionButton:new(_("LAUNCHER_SLOT_NEW"), V.v(slot_row_w, slot_row_h))
		new_row.shape.args = {"fill", 0, 0, slot_row_w, slot_row_h, 0, 0}
		new_row.default_background = colors.border
		new_row:_refresh()
		new_row.on_press = function()
			if storage:create_slot(new_index) then
				self.selected_slot_idx = new_index
			end
			rebuild_slots()
		end
		slot_list:add_row(new_row)
		slot_list.scroll_origin_y = math.max(scroll, math.min(0, slot_list.size.y - slot_list._bottom_y))
	end
	rebuild_slots()
end

function screen:init(params, recovery, done_callback, map, page)
	self.params = table.deepclone(params)
	self.runtime = map ~= nil
	self.map = map
	self.recovery = recovery
	self.done_callback = done_callback
	self.selected_slot_idx = self.runtime and storage.active_slot_idx or params.last_slot_idx
	self.starting = false
	self.changed_locale = false
	self.map_dirty = false
	self._slot_delete_confirm = nil
	self.old_font_scale = GGLabel.static.font_scale
	self.old_ref_h = GGLabel.static.ref_h
	GENS:init()
	self:resize()
	local locales = {}
	for _, locale in ipairs(i18n.supported_locales) do
		locales[#locales + 1] = {i18n.locale_names[locale], locale}
	end
	local resolutions = {}
	local seen = {}
	local _, _, flags = love.window.getMode()
	for _, mode in ipairs(love.window.getFullscreenModes(flags.display)) do
		local name = mode.width .. " × " .. mode.height
		if not seen[name] then
			seen[name] = true
			resolutions[#resolutions + 1] = {name, mode.width, mode.height}
		end
	end
	local current = params.width .. " × " .. params.height
	if not seen[current] then
		table.insert(resolutions, 1, {current, params.width, params.height})
	end
	local fps = {}
	for _, value in ipairs({30, 60, 90, 120, 144}) do
		fps[#fps + 1] = {tostring(value), value}
	end
	table.sort(resolutions, function(a, b)
		return a[2] > b[2] or a[2] == b[2] and a[3] > b[3]
	end)
	self.locales, self.resolutions, self.fps_options = locales, resolutions, fps
	self:build()
	self:show_page(page)
end

function screen:destroy()
	self.window:destroy()
	self.window, self.plugin_manager, self.pages, self.navigation = nil, nil, nil, nil
	self.header, self.status, self.page = nil, nil, nil
	if self.atlas_scale then
		for _, group in ipairs({"view_options", "level_select"}) do
			I:unload_atlas(group, self.atlas_scale)
		end
		self.atlas_scale = nil
	end
	GGLabel.static.font_scale = self.old_font_scale
	GGLabel.static.ref_h = self.old_ref_h
end

function screen:finish(restarting)
	local params, old = self.params, main.params
	local index = self.selected_slot_idx
	if not storage:load_slot(index) and not storage:create_slot(index) then
		self.status.text = _("LAUNCHER_WRITE_FAILED")
		if self.page == "plugins" then
			self.plugin_manager:_set_status(self.status.text, 0)
		else
			self:show_page("home")
		end
		return false
	end
	params.last_slot_idx = index
	if not storage:save_settings(params) then
		self.status.text = _("LAUNCHER_WRITE_FAILED")
		if self.page == "plugins" then
			self.plugin_manager:_set_status(self.status.text, 0)
		else
			self:show_page("home")
		end
		return false
	end

	local window_changed = params.width ~= old.width or params.height ~= old.height or params.fullscreen ~= old.fullscreen or params.vsync ~= old.vsync
	local fps_changed = params.fps ~= old.fps
	local cursor_changed = params.large_pointer ~= old.large_pointer or window_changed
	local slot_changed = index ~= storage.active_slot_idx
	local reload_map = self.map_dirty or slot_changed or window_changed or params.locale ~= old.locale
	local map, director, done_callback = self.map, self.director, self.done_callback
	for key, value in pairs(params) do
		old[key] = value
	end
	self:destroy()
	self.map, self.director, self.done_callback = nil, nil, nil
	if restarting then
		main.handler = director
		restart.tmp()
	elseif map then
		main.handler = director
		if window_changed then
			MU.apply_params(old, KR_GAME, KR_TARGET, KR_PLATFORM)
		elseif fps_changed then
			MU.apply_fps(old.fps)
			map.limit_fps = not old.vsync and DRAW_FPS or nil
		end
		if cursor_changed then
			director:apply_cursor()
		end
		local w, h = love.graphics.getDimensions()
		if slot_changed then
			storage:set_active_slot(index)
		end
		if reload_map or w ~= map.original_w or h ~= map.original_h then
			love.window.setTitle(_("APP_TITLE") .. require("version").id)
			map.done_callback({
				next_item_name = "map",
				slot_idx = index
			})
		end
	else
		storage:set_active_slot(index)
		done_callback()
	end
	return true
end

function screen:open_from_map(map, page)
	self.director = main.handler
	self:init(main.params, false, nil, map, page)
	main.handler = self
end

function screen:update(dt)
	if self.starting then
		local restarting = self.starting == "restart"
		self.starting = false
		if self:finish(restarting) then
			return true
		end
	end
	if self.changed_locale then
		self.changed_locale = false
		main:set_locale(self.params.locale)
		self.window:destroy()
		self.window, self.plugin_manager, self.page = nil, nil, nil
		self:resize()
		self:build()
		self:show_page("settings")
	end
	S:update(dt)
	self.window:update(dt)
	self.window.timer:update(dt)
	return true
end

function screen:draw()
	G.clear(colors.background[1] / 255, colors.background[2] / 255, colors.background[3] / 255)
	self.window:draw()
end

function screen:keypressed(key, isrepeat)
	if self.page == "plugins" then
		if key == "f3" and not isrepeat and self.runtime then
			self:show_page("home")
			if self.page == "home" then
				self.starting = "play"
			end
		else
			self.plugin_manager:keypressed(key, isrepeat)
		end
	elseif not isrepeat and (key == "f3" or key == "escape") and self.runtime then
		self.starting = "play"
	elseif not self.window:keypressed(key, isrepeat) then
		if key == "return" and not isrepeat and self.page == "home" then
			self.starting = "play"
		elseif key == "tab" or key == "left" or key == "right" or key == "up" or key == "down" then
			local window = self.window
			window:focus_view(window:find_next_focus(window, window.focused, key, love.keyboard.isDown("lshift", "rshift")))
		end
	end
end

for _, event in ipairs({"keyreleased", "textinput", "mousepressed", "mousereleased", "wheelmoved", "touchpressed", "touchmoved", "touchreleased"}) do
	screen[event] = function(self, ...)
		self.window[event](self.window, ...)
	end
end

return screen
