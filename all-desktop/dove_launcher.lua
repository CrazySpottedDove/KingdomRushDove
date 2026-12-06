local V = require("lib.klua.vector")
local F = require("lib.klove.font_db")
local timer = require("lib.hump.timer")
local i18n = require("i18n")
local storage = require("all.storage")
local MU = require("main_utils")
local S = require("sound_db")
local restart = require("all.restart")
local version = require("version")
local U = require("utils")
local GENS = require("generations.registry")
local FS = love.filesystem
local PluginManager = require("dove_modules.gui.plugin_manager_view")
local ChangelogView = require("dove_modules.gui.changelog_view")
local ConfigViews = require("dove_modules.gui.config_panel_views")
require("dove_modules.gui.numeric_keyboard_view")
local G = love.graphics
local screen = {}
local BACKGROUND_DIR = "launcher_backgrounds"
local BACKGROUND_UI_OPACITY = 0.9
local colors = {
	background = {18, 19, 22, 255},
	surface = {37, 38, 43, 255},
	border = {55, 58, 64, 255},
	title = {242, 247, 252, 255},
	text = {193, 194, 197, 255},
	accent = {36, 96, 149, 255},
	nav = {37, 38, 43, 255},
	nav_hover = {58, 77, 98, 255}
}
local CONFIG_PAGES = {
	ui_settings = true,
	config = true,
	keyset = true
}
local EDITABLE_SETTINGS = {"locale", "width", "height", "fps", "fullscreen", "vsync", "large_pointer", "update_enabled"}
local nav_items = {{"settings", "LAUNCHER_SETTINGS", {{
	5,
	1,
	7,
	1,
	7.5,
	2.5,
	9,
	3.5,
	10.5,
	3.5,
	11.5,
	5.5,
	10.5,
	7,
	10,
	8.5,
	10,
	10,
	8,
	11,
	6.5,
	10,
	5,
	10,
	3.5,
	11,
	1.5,
	10,
	1.5,
	8.5,
	1,
	7,
	0.5,
	5.5,
	1.5,
	3.5,
	3,
	3.5,
	4.5,
	2.5,
	5,
	1
}, {6, 4, 8, 6, 6, 8, 4, 6, 6, 4}}}, {"slots", "LAUNCHER_SLOTS", {{
	1,
	1,
	9,
	1,
	11,
	3,
	11,
	11,
	1,
	11,
	1,
	1
}, {4, 1, 4, 4, 8, 4, 8, 1}, {3, 11, 3, 7, 9, 7, 9, 11}}}, {"ui_settings", "LAUNCHER_UI_SETTINGS", {{1, 2, 11, 2, 11, 10, 1, 10, 1, 2}, {1, 5, 11, 5}, {4, 5, 4, 10}}}, {"config", "LAUNCHER_CONFIG", {{2, 1, 2, 11}, {1, 4, 3, 4}, {6, 1, 6, 11}, {5, 8, 7, 8}, {10, 1, 10, 11}, {9, 5, 11, 5}}}, {"keyset", "LAUNCHER_KEYSET", {{1, 3, 11, 3, 11, 9, 1, 9, 1, 3}, {3, 5, 4, 5}, {5.5, 5, 6.5, 5}, {8, 5, 9, 5}, {3.5, 7, 8.5, 7}}}, {"changelog", "LAUNCHER_CHANGELOG", {{
	2,
	1,
	7,
	1,
	10,
	4,
	10,
	11,
	2,
	11,
	2,
	1
}, {7, 1, 7, 4, 10, 4}, {4, 6, 8, 6}, {4, 8.5, 8, 8.5}}}, {"plugins", "LAUNCHER_PLUGINS", {{
	1,
	1,
	6,
	1,
	11,
	6,
	6,
	11,
	1,
	6,
	1,
	1
}, {3.5, 2.5, 4.5, 3.5, 3.5, 4.5, 2.5, 3.5, 3.5, 2.5}}}}
local action_icons = {
	website = {{
		6,
		1,
		9.5,
		2.5,
		11,
		6,
		9.5,
		9.5,
		6,
		11,
		2.5,
		9.5,
		1,
		6,
		2.5,
		2.5,
		6,
		1
	}, {
		6,
		1,
		8,
		3.5,
		8,
		8.5,
		6,
		11,
		4,
		8.5,
		4,
		3.5,
		6,
		1
	}, {1, 6, 11, 6}},
	quit = {{6, 1, 1, 1, 1, 11, 6, 11}, {4, 6, 11, 6}, {8, 3, 11, 6, 8, 9}},
	play = {{3, 1.5, 10, 6, 3, 10.5, 3, 1.5}},
	resume = {{5, 2, 1, 6, 5, 10}, {1, 6, 11, 6}}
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

local function button(parent, x, y, w, h, text, icon, pad, action)
	local view = PluginActionButton:new(text, V.v(w, h))
	local icon_size = pad * 2
	local text_x = icon_size + pad * 2

	view.pos = V.v(x, y)
	view.default_background = colors.surface
	view._label.pos.x = text_x
	view._label.size.x = w - text_x - pad
	view._label.text_size = view._label.size
	view._label.text_align = "left"
	view._draw_self = function(btn)
		PluginActionButton._draw_self(btn)

		local color = btn._label.colors.text
		local alpha = select(4, G.getColor())

		G.push("all")
		G.translate(pad, (h - icon_size) / 2)
		G.scale(icon_size / 12)
		G.setColor(color[1] / 255, color[2] / 255, color[3] / 255, color[4] / 255 * alpha)
		G.setLineWidth(1)
		for i = 1, #icon do
			G.line(icon[i])
		end
		G.pop()
	end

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
		self.window.launcher_wide_layout = safe_w * 9 > safe_h * 16
		self.window.scale = V.v(scale, scale)
		self.window.origin = V.v(x, y)
		self.window.timer = timer()
	end

	GGLabel.static.font_scale = scale
	GGLabel.static.ref_h = REF_H
end

function screen:ensure_numeric_keyboard()
	if not self.numeric_keyboard then
		local keyboard = NumericKeyboardView:new(self.window.size.x, self.sh)

		keyboard.pos = V.v(0, 0)
		keyboard.responder_setter = function(view)
			self.window:set_responder(view)
		end

		self.window:add_child(keyboard)

		self.numeric_keyboard = keyboard
	end

	return self.numeric_keyboard
end

function screen:ensure_overlay(page)
	if self.overlays[page] then
		return self.overlays[page]
	end

	local window = self.window
	local sw, sh = self.sw, self.sh
	local view

	if page == "plugins" then
		view = PluginManager:new(sw, sh, window, self.params, function()
			self:show_page(self.next_page)
		end, self.runtime, function()
			self.starting = "restart"
		end)

		view.on_applied = function()
			self.map_dirty = true
		end

		self.plugin_manager = view
	elseif page == "changelog" then
		view = ChangelogView:new(sw, sh)
	elseif page == "config" then
		view = ConfigViews.ConfigPanelView:new(sw, sh, self:ensure_numeric_keyboard(), window)
	elseif page == "keyset" then
		view = ConfigViews.KeysetPanelView:new(sw, sh, self:ensure_numeric_keyboard(), window)
	elseif page == "ui_settings" then
		view = ConfigViews.UISettingsPanelView:new(sw, sh, self:ensure_numeric_keyboard(), window)
	end

	view.pos.x = self.sidebar_w

	if CONFIG_PAGES[page] then
		local shift = view.done_button.pos.x + view.done_button.size.x - view.reset_button.pos.x - view.reset_button.size.x

		view.done_button.hidden = true
		view.reset_button.pos.x = view.reset_button.pos.x + shift
		view.cancel_button.pos.x = view.cancel_button.pos.x + shift
		view.on_cancel = function()
			self:show_page("settings")
		end
	end

	window:add_child(view)

	self.overlays[page] = view

	return view
end

function screen:current_config_view()
	if CONFIG_PAGES[self.page] then
		return self.overlays[self.page]
	end
end

function screen:show_page(page)
	if page == self.page then
		local overlay = self.overlays[page]

		if not overlay or not overlay.hidden then
			return
		end
	end

	if self.page == "plugins" and not self.plugin_manager.hidden then
		if page ~= "plugins" then
			self.next_page = page

			self.plugin_manager:hide()
		end

		return
	end

	for key, view in pairs(self.overlays) do
		if key ~= page and not view.hidden then
			if key == "plugins" then
				view:hide()
			else
				if CONFIG_PAGES[key] then
					view.data_group:clear_focus()
				end

				view.hidden = true
			end
		end
	end

	self.window:set_responder(nil)
	self.window:focus_view(nil)

	self.page = page
	self.next_page = "settings"

	for key, view in pairs(self.pages) do
		view.hidden = key ~= page
	end

	for key, item in pairs(self.navigation) do
		item.default_background = key == page and colors.accent or colors.nav
		item.hover_background = key == page and colors.accent or colors.nav_hover

		item:_refresh()
	end

	if self.overlay_pages[page] then
		self:ensure_overlay(page):show()
	end

	local apply = page == "plugins" or CONFIG_PAGES[page]

	self.launch_button.hint = apply and _(self.runtime and "LAUNCHER_HINT_PLUGIN_APPLY_AND_RESUME" or "LAUNCHER_HINT_PLUGIN_APPLY_AND_PLAY") or nil
end

function screen:request_page(page)
	if page == self.page then
		return
	end

	local config_view = self:current_config_view()

	if config_view and config_view:is_dirty() then
		self._pending_page = page
		self._pending_exit = nil

		self:show_config_confirm()

		return
	end

	self:show_page(page)
end

function screen:request_exit(action)
	local config_view = self:current_config_view()
	local params, saved = self.params, main.params
	local dirty = self.selected_slot_idx ~= self.saved_slot_idx or params.launch_options.skip_must_read ~= saved.launch_options.skip_must_read or params.launch_options.skip_settings ~= saved.launch_options.skip_settings or (self.update_site_changed and params.update_last_site ~= saved.update_last_site)

	for _, key in ipairs(EDITABLE_SETTINGS) do
		dirty = dirty or params[key] ~= saved[key]
	end

	if dirty or (config_view and config_view:is_dirty()) or (self.page == "plugins" and self.plugin_manager:_has_pending_changes()) then
		self._pending_exit = action
		self._pending_page = nil

		self:show_config_confirm()
	elseif action == "quit" then
		self:quit_game(true)
	elseif self.page ~= "plugins" or self.plugin_manager:apply() then
		self.starting = "play"
	end
end

function screen:show_config_confirm()
	if not self._config_confirm then
		local unit = self.unit
		local gap = self.gap
		local sw = self.window.size.x
		local layer = KView:new(V.v(sw, self.sh))

		layer.colors.background = {0, 0, 0, 140}
		local panel_w = math.min(unit * 30, sw - gap * 4)
		local panel_h = unit * 10
		local panel = KView:new(V.v(panel_w, panel_h))

		panel.anchor = V.v(panel_w / 2, panel_h / 2)
		panel.pos = V.v(sw / 2, self.sh / 2)
		panel.colors.background = {26, 27, 30, 255}
		panel.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, panel_w, panel_h, 10, 10}
		}
		layer:add_child(panel)

		local title = PluginLabel:new(V.v(panel_w - gap * 2, unit * 2))

		title.pos = V.v(gap, gap)
		title.font_name = "sans_bold"
		title.font_size = unit * 1.05
		title.text_align = "left"
		title.vertical_align = "middle"
		title.colors.text = colors.title
		title.text = _("PLUGIN_MGR_CONFIRM_UNSAVED_TITLE")
		panel:add_child(title)

		local hint = PluginLabel:new(V.v(panel_w - gap * 2, unit * 2))

		hint.pos = V.v(gap, gap + unit * 2)
		hint.font_name = "body"
		hint.font_size = unit * 0.85
		hint.text_align = "left"
		hint.vertical_align = "middle"
		hint.colors.text = colors.text
		hint.fit_lines = 1
		panel:add_child(hint)

		local button_w = unit * 6
		local button_h = unit * 2
		local button_y = panel_h - gap - button_h
		local button_x = panel_w - gap - button_w

		local function confirm_button(text, x, primary)
			local btn = PluginActionButton:new(text, V.v(button_w, button_h))

			btn.pos = V.v(x, button_y)
			btn._label.font_name = "sans"
			btn.default_background = primary and colors.accent or colors.surface
			btn.hover_background = colors.nav_hover
			btn.border_color = colors.border
			btn:_refresh()
			panel:add_child(btn)

			return btn
		end

		local function finish_pending(should_save)
			local action = self._pending_exit
			local plugin = self.page == "plugins" and self.plugin_manager

			if should_save then
				if plugin then
					if action == "quit" and not plugin:save() then
						return
					elseif action == "play" and not plugin:apply() and self.starting ~= "restart" then
						return
					end
				elseif CONFIG_PAGES[self.page] then
					local view = self:current_config_view()

					view:save()
					view:mark_clean()
				end
			end

			self._config_confirm.hidden = true
			self._pending_exit = nil
			self.window:focus_view(nil)

			if action == "quit" then
				self:quit_game(should_save)
			elseif action == "play" then
				self.discard_settings = not should_save

				if not should_save and plugin and (plugin._restart_required or plugin:_needs_restart()) then
					self.starting = "restart"
				else
					self.starting = self.starting or "play"
				end
			else
				self:show_page(self._pending_page)
			end
		end

		local save_btn = confirm_button(_("PLUGIN_MGR_BTN_SAVE"), button_x, true)

		save_btn.on_press = function()
			finish_pending(true)
		end

		local discard_btn = confirm_button(_("PLUGIN_MGR_BTN_EXIT_DIRECTLY"), button_x - button_w - gap, false)

		discard_btn.on_press = function()
			finish_pending(false)
		end

		local cancel_btn = confirm_button(_("UPDATER_UI_CANCEL_BTN"), button_x - (button_w + gap) * 2, false)

		cancel_btn.on_press = function()
			self._config_confirm.hidden = true
			self._pending_exit = nil
			self._pending_page = nil
			self.window:focus_view(nil)
		end

		self.window:add_child(layer)

		self._config_confirm = layer
		self._config_confirm._panel = panel
		self._config_confirm._hint = hint
	else
		self._config_confirm._panel:order_to_front()
	end

	local needs_restart = self._pending_exit == "play" and self.page == "plugins" and (self.plugin_manager._restart_required or self.plugin_manager:_needs_restart())

	self._config_confirm._hint.text = _(needs_restart and "PLUGIN_MGR_CONFIRM_RESTART_HINT" or "LAUNCHER_CONFIG_UNSAVED_HINT")
	self._config_confirm.hidden = false
	self._config_confirm:order_to_front()
	self.window:set_responder(nil)
	self.window:focus_view(nil)
end

function screen:quit_game(should_save)
	if should_save then
		local params = table.clone(self.params)

		params.last_slot_idx = self.selected_slot_idx

		if not storage:save_settings(params) then
			self.action_status.text = _("LAUNCHER_WRITE_FAILED")

			return
		end
	end

	self:set_background(nil)
	love.event.quit()
end

---接管启动器背景纹理，传 nil 时释放并恢复纯色底。
---@param image love.Image|nil
function screen:set_background(image)
	if self.background and self.background ~= image then
		self.background:release()
	end

	if not image and self.background_ui_target then
		self.background_ui_target[1]:release()
		self.background_ui_target = nil
	end

	self.background = image
end

function screen:add_action_buttons(sidebar, inset, w, h, gap, pad)
	local y = self.sh - inset - h
	local status_h = self.unit * 5
	local status = label(sidebar, inset, y - (h + gap) * 2 - status_h - gap, w, status_h, self.recovery and _("LAUNCHER_RECOVERY") or "", self.unit * 0.75)

	status.fit_lines = 4
	status.fit_size = true
	self.action_status = status

	local website = button(sidebar, inset, y - (h + gap) * 2, w, h, _("LAUNCHER_WEBSITE"), action_icons.website, pad, function()
		if not love.system.openURL(self.params.update_last_site) then
			status.text = _("LAUNCHER_BROWSER_FAILED")
		end
	end)
	website.hint = _("LAUNCHER_HINT_WEBSITE")

	self.quit_button = button(sidebar, inset, y - h - gap, w, h, _("QUIT"), action_icons.quit, pad, function()
		self:request_exit("quit")
	end)
	self.quit_button.hint = _("LAUNCHER_HINT_QUIT")

	local launch_text = self.runtime and _("LAUNCHER_RETURN") or _("LAUNCHER_PLAY")
	local launch_icon = self.runtime and action_icons.resume or action_icons.play
	local play = button(sidebar, inset, y, w, h, launch_text, launch_icon, pad, function()
		self:request_exit("play")
	end)

	play.default_background = colors.accent
	play.hover_background = colors.nav_hover
	play:_refresh()
	self.launch_button = play
end

function screen:build()
	local sw, sh = self.window.size.x, self.window.size.y
	local font = F:f("body", 13)
	local unit = font:getHeight()
	local gap = unit
	local version_text, version_size = "v" .. version.id, unit * 0.65
	local nav_inset, nav_pad = unit * 0.35, unit * 0.45
	local text_w = 0

	for i = 1, #nav_items do
		text_w = math.max(text_w, font:getWidth(_(nav_items[i][2])))
	end

	local version_w = F:f("body", version_size):getWidth(version_text)
	local sidebar_w = math.min(math.max(text_w + nav_pad * 5, version_w) + nav_inset * 2, unit * 7, sw * 0.16)

	self.sw, self.sh, self.unit, self.gap = sw - sidebar_w, sh, unit, gap
	self.sidebar_w = sidebar_w
	self.pages = {}
	self.navigation = {}
	self.overlays = {}
	self.overlay_pages = {
		plugins = true,
		changelog = true,
		ui_settings = true,
		config = true,
		keyset = true
	}

	local sidebar = KView:new(V.v(sidebar_w, sh))

	sidebar.colors.background = colors.surface
	self.window:add_child(sidebar)

	local nav_h = unit * (IS_TOUCH_UI and 2.15 or 1.9)
	local nav_gap = unit * 0.18
	local nav_w = sidebar_w - nav_inset * 2
	local version_h = unit * 1.25
	local y = nav_inset + version_h + unit * 0.55

	label(sidebar, nav_inset + nav_pad, nav_inset, nav_w - nav_pad * 2, version_h, version_text, version_size)

	for i = 1, #nav_items do
		local page, key, icon = unpack(nav_items[i])

		self.navigation[page] = button(sidebar, nav_inset, y, nav_w, nav_h, _(key), icon, nav_pad, function()
			self:request_page(page)
		end)
		y = y + nav_h + nav_gap
	end

	self:add_action_buttons(sidebar, nav_inset, nav_w, unit * (IS_TOUCH_UI and 2.65 or 2.4), nav_gap, nav_pad)
	self:build_settings()
	self:build_slots()

	if self.background then
		local panel_background = ConfigViews.UISettingsPanelView.static.panel_background

		self.pages.settings.colors.background = panel_background
		self.pages.slots.colors.background = panel_background
	end
end

local function keep_scroll_list_state(list)
	local draw = list.draw

	function list:draw()
		local r, g, b, a = G.getColor()

		draw(self)
		G.setColor(r, g, b, a)
		G.setStencilTest()
	end
end

local function option_list(parent, x, y, w, h, options, selected_index, row_h, on_select)
	local list = KScrollList:new(V.v(w, h))

	keep_scroll_list_state(list)

	list.pos = V.v(x, y)
	list.drag_scroll_threshold = row_h / 3
	list.scroll_amount = row_h

	list:set_scroller_size(8, 2)

	list.colors.scroller_background = {26, 27, 30, 255}
	list.colors.scroller_foreground = {68, 94, 121, 255}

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
		row.border_color = colors.border
		row.on_press = function()
			selected = index

			refresh()
			on_select(option)
		end

		list:add_row(row)

		rows[index] = row
	end

	refresh()

	return list
end

local slot_badges = {{
	width = 26,
	height = 24,
	layers = {{99, 69, 16, {
		0,
		9,
		9,
		7.5,
		12.5,
		0.5,
		17,
		7.5,
		25.5,
		9,
		25.5,
		11,
		19.5,
		15.5,
		22,
		23.5,
		20,
		23.5,
		13,
		19.5,
		5,
		23.5,
		3.5,
		22.5,
		6,
		15.5,
		0,
		11
	}}, {247, 170, 0, {
		2.5,
		10,
		10,
		8.5,
		12.5,
		3.5,
		16,
		8.5,
		23.5,
		10.5,
		18,
		15.5,
		20.5,
		21.5,
		13,
		18,
		5,
		21,
		7.5,
		15
	}}, {255, 231, 0, {
		2.5,
		10,
		10,
		8.5,
		12.5,
		3.5,
		16,
		8.5,
		23.5,
		10.5,
		19.5,
		14,
		15.5,
		12.5,
		8.5,
		13.5,
		7.5,
		15
	}}, {255, 255, 181, {
		11,
		8.5,
		12.5,
		3.5,
		16,
		8.5,
		23.5,
		10.5,
		18.5,
		12,
		15,
		10,
		13,
		9.5
	}}, {255, 255, 222, {11.5, 6.5, 12.5, 4, 14, 5.5, 15, 8, 13.2, 7.8}}, {250, 191, 0, {16.5, 15.5, 18, 15, 20.5, 21.5, 18.5, 20.5}}}
}, {
	width = 32,
	height = 26,
	layers = {
		{77, 60, 52, {
			0.5,
			8,
			3,
			4,
			6,
			0,
			8.5,
			0,
			8,
			6,
			11,
			17,
			16,
			20.5,
			21,
			17,
			24.5,
			6.5,
			22,
			0.5,
			25,
			0.5,
			29,
			4,
			31.5,
			8,
			31,
			15,
			28,
			21,
			23,
			24,
			17.5,
			25.5,
			11,
			25,
			6,
			23,
			2,
			19,
			0.5,
			14
		}},
		{148, 121, 96, {
			6,
			3,
			7.5,
			1,
			7.5,
			4.5,
			4.5,
			7,
			5,
			10,
			3,
			12.5,
			5.5,
			13,
			5,
			15,
			8,
			16,
			7,
			18,
			11,
			20,
			10,
			21.5,
			14,
			23,
			10,
			23.5,
			5,
			21,
			3.5,
			18,
			2,
			15,
			1,
			10,
			2.5,
			7.5
		}},
		{148, 121, 96, {
			24,
			1,
			27,
			2.5,
			29.5,
			7,
			31,
			11,
			30,
			15,
			27.5,
			19,
			25,
			22,
			21.5,
			23.5,
			17.5,
			24,
			22,
			21,
			21,
			19.5,
			25,
			18,
			24.5,
			16.5,
			28,
			14,
			26.5,
			12,
			29,
			10.5,
			27,
			8.5,
			28,
			6,
			25,
			4
		}},
		{192, 175, 151, {2.5, 8.5, 3.5, 5.5, 6.5, 3, 5, 6.5, 4, 7}},
		{192, 175, 151, {25, 1.5, 27.5, 3, 29, 6, 27.5, 5.5}},
		{173, 150, 122, {3.5, 10, 5.5, 8, 5, 11, 3, 13}},
		{173, 150, 122, {4, 14, 6.5, 12.5, 6, 15.5, 4.5, 17}},
		{173, 150, 122, {5.5, 18, 8.5, 17, 10, 20, 7.5, 19.5}},
		{173, 150, 122, {27, 8, 29, 7.5, 30, 10.5, 28.5, 10}},
		{173, 150, 122, {27, 13, 30, 11.5, 29.5, 14, 27.5, 15.5}},
		{173, 150, 122, {24.5, 18, 28.5, 16, 27, 19.5, 24.5, 20}},
		{115, 83, 60, {
			7,
			22,
			11,
			21.5,
			16,
			23,
			22,
			21,
			25,
			21.5,
			21.5,
			23.5,
			16.5,
			24.5,
			11,
			24
		}},
		{90, 60, 41, {
			8,
			4.5,
			12,
			3,
			16.5,
			0.5,
			20,
			2.5,
			25.5,
			4,
			26,
			11,
			24,
			17.5,
			21.5,
			21,
			17,
			24,
			12.5,
			22,
			9,
			18,
			7,
			12,
			7,
			7
		}},
		{189, 178, 148, {
			9,
			5,
			13,
			4,
			16.5,
			2,
			20,
			4,
			24.5,
			5,
			25,
			10,
			23.5,
			16,
			21,
			20,
			17,
			22.5,
			13,
			20.5,
			10,
			17,
			8.5,
			12
		}},
		{222, 211, 181, {
			16.5,
			3.5,
			20,
			4.5,
			24,
			5.5,
			25,
			9.5,
			24,
			15.5,
			21.5,
			19.5,
			17.5,
			22.5,
			17,
			20,
			21,
			16.5,
			22.5,
			11,
			22,
			7,
			18.5,
			5.5
		}},
		{107, 97, 90, {
			10.5,
			7.5,
			16.5,
			5,
			17,
			20,
			13.5,
			18,
			11.5,
			15,
			10,
			10.5
		}},
		{148, 138, 123, {
			16.5,
			5,
			22.5,
			7.5,
			23,
			11,
			21.5,
			15.5,
			19.5,
			18.5,
			17,
			20
		}}
	}
}, {
	width = 20,
	height = 27,
	layers = {
		{74, 52, 41, {
			0.5,
			5,
			2.5,
			3,
			4,
			3.5,
			5.5,
			1.5,
			9,
			1.5,
			11,
			0,
			15.5,
			0.5,
			17,
			3.5,
			18.5,
			5,
			19,
			8.5,
			16.5,
			14,
			16.5,
			17,
			19.5,
			18.5,
			19,
			25.5,
			15.5,
			26.5,
			4,
			26.5,
			0.5,
			25,
			0.5,
			19.5,
			3.5,
			17,
			4,
			13,
			2.5,
			11,
			0.5,
			9
		}},
		{123, 101, 90, {
			3,
			7.5,
			7.5,
			5,
			13,
			2,
			16.5,
			4.5,
			18,
			6.5,
			17.5,
			10,
			15.5,
			13,
			15.5,
			18.5,
			18,
			19,
			18,
			24.5,
			15.5,
			25.5,
			4,
			25.5,
			2,
			24.5,
			2,
			20,
			5,
			18,
			5,
			13,
			4,
			11
		}},
		{99, 81, 66, {
			3,
			9,
			9.5,
			9.5,
			13.5,
			8,
			12.5,
			12.5,
			11.5,
			18.5,
			5.5,
			19,
			6,
			13,
			4,
			11
		}},
		{195, 179, 148, {
			1.5,
			5,
			3,
			4,
			4,
			4.5,
			3.5,
			7,
			4,
			9.5,
			2.5,
			9,
			1.5,
			7
		}},
		{239, 227, 198, {
			4.5,
			3,
			7.5,
			2,
			8.5,
			3,
			6,
			4.5,
			5.5,
			7.5,
			4.5,
			6.5,
			4,
			4.5
		}},
		{222, 211, 181, {
			7.5,
			3,
			10.5,
			1.5,
			13.5,
			0.5,
			15.5,
			1.5,
			15,
			3,
			12,
			2.8,
			9.5,
			4,
			8,
			6,
			7,
			5
		}},
		{107, 85, 74, {
			10.5,
			4,
			14,
			3.5,
			16,
			4.5,
			17,
			7.5,
			15.5,
			10.5,
			12,
			11,
			9.5,
			9,
			7,
			8,
			8.5,
			6,
			11,
			7
		}},
		{156, 140, 118, {
			8.5,
			5.5,
			11.5,
			4,
			15,
			4,
			17,
			5.5,
			17.5,
			7.5,
			16,
			9,
			14.5,
			7.5,
			12,
			6.5,
			10,
			7
		}},
		{239, 227, 198, {
			12.5,
			4.5,
			16,
			4.5,
			17.5,
			5.5,
			18,
			8,
			16.5,
			11.5,
			15.5,
			14,
			16,
			17.5,
			18,
			18.5,
			18,
			24.5,
			16.5,
			25.5,
			13.5,
			25,
			13.5,
			20,
			14,
			17,
			14,
			13,
			15,
			10,
			16.5,
			7.5,
			15,
			6,
			13.5,
			6
		}},
		{148, 128, 110, {
			4,
			11,
			6,
			11.5,
			8.5,
			12,
			9.5,
			13.5,
			7,
			13,
			6.5,
			16.5,
			4.5,
			18,
			5,
			13
		}},
		{247, 235, 206, {
			2.5,
			18.5,
			5,
			17.5,
			6,
			18.5,
			14,
			18.5,
			15.5,
			17.5,
			18.5,
			19,
			17.5,
			20.5,
			5,
			20,
			4,
			21,
			4,
			24.5,
			2.5,
			24.5,
			2,
			22
		}},
		{115, 89, 74, {5, 20.5, 12.5, 21, 13.5, 25, 5, 25}}
	}
}}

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
	local row_h = unit * 1.65
	local list_row_h = unit * 1.65
	local label_h = unit * 1.6
	local root = KView:new(V.v(sw, sh))

	root.pos.x = self.sidebar_w

	self.window:add_child(root)

	self.pages.settings = root

	local left = gap * 1.5
	local content_top = gap
	local col_gap = gap * 2
	local col_w = (sw - 2 * left - col_gap) / 2
	local left_x = left
	local right_x = left + col_w + col_gap
	local control_w = col_w * 0.26
	local control_h = row_h * 0.7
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
			args = {"fill", 0, 0, col_w, row_h, 0, 0}
		}
		row._draw_self = function(view)
			KView._draw_self(view)
			G.setColor_old(colors.border)
			G.rectangle("line", 0.5, 0.5, col_w - 1, row_h - 1, 0, 0)
		end

		root:add_child(row)
		label(row, gap, 0, label_w, row_h, text, unit * 0.78)

		local control = PluginToggleButton:new(value, V.v(control_w, control_h), 11)

		control.status_colors = true
		control:_refresh()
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
		self.update_site_changed = true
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

	y = toggle_line(right_x, y, _("LAUNCHER_SKIP"), launch_options.skip_settings, function(value)
		launch_options.skip_settings = value
	end)
end

function screen:build_slots()
	local sw, sh, unit, gap = self.sw, self.sh, self.unit, self.gap
	local root = KView:new(V.v(sw, sh))

	root.pos.x = self.sidebar_w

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
	local slot_list = KScrollList:new(V.v(sw - 2 * left, root.size.y - slot_list_y - gap))

	keep_scroll_list_state(slot_list)

	slot_list.pos = V.v(left, slot_list_y)
	slot_list.drag_scroll_threshold = gap / 2
	slot_list.scroll_amount = slot_row_h

	slot_list:set_scroller_size(gap / 2)

	slot_list.colors.scroller_background = colors.surface
	slot_list.colors.scroller_foreground = colors.border

	root:add_child(slot_list)

	local slot_row_w = slot_list.size.x - slot_list.scroller_rect.size.x
	local total_stars = GENS:total_max_stars()
	local col_star = slot_row_w * 0.28
	local col_heroic = slot_row_w * 0.43
	local col_iron = slot_row_w * 0.56
	local badge_columns = {col_star, col_heroic, col_iron}
	local badge_scale = unit / slot_badges[2].width
	local badge_meshes = {}
	local stat_offset = unit / 2 + gap / 6
	local stat_gap = gap / 2

	for i, badge in ipairs(slot_badges) do
		local vertices = {}

		for _, layer in ipairs(badge.layers) do
			local r, g, b = layer[1] / 255, layer[2] / 255, layer[3] / 255

			for _, triangle in ipairs(love.math.triangulate(layer[4])) do
				for j = 1, 6, 2 do
					vertices[#vertices + 1] = {triangle[j] - badge.width / 2, triangle[j + 1] - badge.height / 2, 0, 0, r, g, b, 1}
				end
			end
		end

		badge_meshes[i] = G.newMesh(vertices, "triangles", "static")
	end

	local function rebuild_slots()
		local scroll = slot_list.scroll_origin_y

		slot_list:clear_rows()

		indices = list_slot_indices()
		self.selected_slot_idx = self.selected_slot_idx or indices[1] or 1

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

				local r, g, b, a = G.getColor()

				G.setColor(1, 1, 1, a * view.alpha)

				for i, mesh in ipairs(badge_meshes) do
					G.draw(mesh, badge_columns[i], slot_row_h / 2, 0, badge_scale, badge_scale)
				end

				G.setColor(r, g, b, a)
			end

			slot_list:add_row(row)

			local name_label = label(row, gap, 0, col_star - gap * 2, slot_row_h, string.format(_("LAUNCHER_SLOT_FMT"), index), unit * 0.8)

			name_label.propagate_on_click = true

			local star_label = label(row, col_star + stat_offset, 0, col_heroic - col_star - stat_offset - stat_gap, slot_row_h, string.format("%d/%d", stars, total_stars), unit * 0.72)

			star_label.propagate_on_click = true

			local heroic_label = label(row, col_heroic + stat_offset, 0, col_iron - col_heroic - stat_offset - stat_gap, slot_row_h, tostring(heroic), unit * 0.72)

			heroic_label.propagate_on_click = true

			local iron_label = label(row, col_iron + stat_offset, 0, delete_x - col_iron - stat_offset - stat_gap, slot_row_h, tostring(iron), unit * 0.72)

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

					if deleted and self.saved_slot_idx == index then
						self.saved_slot_idx = indices[1] or 1
					end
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
		new_row.default_background = colors.surface
		new_row.border_color = colors.border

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
	self.discard_settings = false
	self.update_site_changed = false
	self.changed_locale = false
	self.map_dirty = false
	self._slot_delete_confirm = nil
	self.old_font_scale = GGLabel.static.font_scale
	self.old_ref_h = GGLabel.static.ref_h

	if not FS.getInfo(BACKGROUND_DIR, "directory") then
		FS.createDirectory(BACKGROUND_DIR)
	end

	local backgrounds = {}

	for _, name in ipairs(FS.getDirectoryItems(BACKGROUND_DIR)) do
		local ext = name:lower():match("%.(%w+)$")
		local path = BACKGROUND_DIR .. "/" .. name

		if (ext == "png" or ext == "jpg" or ext == "jpeg") and FS.getInfo(path, "file") then
			backgrounds[#backgrounds + 1] = path
		end
	end

	while #backgrounds > 0 do
		local path = table.remove(backgrounds, love.math.random(#backgrounds))
		local ok, image = pcall(G.newImage, path)

		if ok then
			self:set_background(image)

			break
		end
	end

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
	self.saved_slot_idx = self.selected_slot_idx
	self:show_page(page)
end

function screen:destroy()
	self.window:destroy()
	self:set_background(nil)

	self.window, self.plugin_manager, self.pages, self.navigation = nil, nil, nil, nil
	self.action_status, self.launch_button, self.quit_button, self.page = nil, nil, nil, nil
	self.overlays, self.numeric_keyboard, self._config_confirm = nil, nil, nil
	GGLabel.static.font_scale = self.old_font_scale
	GGLabel.static.ref_h = self.old_ref_h
end

function screen:finish(restarting, discard_settings)
	local old = main.params
	local params = discard_settings and table.clone(old) or self.params
	local index = discard_settings and self.saved_slot_idx or self.selected_slot_idx

	if not storage:load_slot(index) and not storage:create_slot(index) then
		self.action_status.text = _("LAUNCHER_WRITE_FAILED")

		if self.page == "plugins" then
			self.plugin_manager:_set_status(self.action_status.text, 0)
		else
			self:show_page("settings")
		end

		return false
	end

	params.last_slot_idx = index

	if not storage:save_settings(params) then
		self.action_status.text = _("LAUNCHER_WRITE_FAILED")

		if self.page == "plugins" then
			self.plugin_manager:_set_status(self.action_status.text, 0)
		else
			self:show_page("settings")
		end

		return false
	end

	local window_changed = params.width ~= old.width or params.height ~= old.height or params.fullscreen ~= old.fullscreen or params.vsync ~= old.vsync
	local fps_changed = params.fps ~= old.fps
	local cursor_changed = params.large_pointer ~= old.large_pointer or window_changed
	local slot_changed = index ~= storage.active_slot_idx
	local reload_map = self.map_dirty or slot_changed or window_changed or params.locale ~= old.locale
	local map, director, done_callback = self.map, self.director, self.done_callback

	if self.changed_locale or (discard_settings and self.params.locale ~= old.locale) then
		main:set_locale(params.locale)
	end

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
			love.window.setTitle(_("APP_TITLE") .. version.id)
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
		local discard_settings = self.discard_settings

		self.starting = false
		self.discard_settings = false

		if self:finish(restarting, discard_settings) then
			return true
		end
	end

	if self.changed_locale and (not self._config_confirm or self._config_confirm.hidden) then
		self.changed_locale = false

		main:set_locale(self.params.locale)
		self.window:destroy()

		self.window, self.plugin_manager, self.page = nil, nil, nil
		self.overlays, self.numeric_keyboard, self._config_confirm = nil, nil, nil

		self:resize()
		self:build()
		self:show_page("settings")
	end

	S:update(dt)
	self.window:update(dt)
	self.window.timer:update(dt)

	local view = self.overlays[self.page]
	local blocked = (self._config_confirm and not self._config_confirm.hidden) or (self.numeric_keyboard and not self.numeric_keyboard.hidden) or (view and view.has_secondary_view and view:has_secondary_view()) or (self.page == "plugins" and self.plugin_manager:task_running())
	local enabled = not blocked

	if self.launch_button.enabled ~= enabled then
		self.launch_button:set_enabled(enabled)
		self.quit_button:set_enabled(enabled)
	end

	return true
end

function screen:draw()
	G.clear(colors.background[1] / 255, colors.background[2] / 255, colors.background[3] / 255)

	if not self.background then
		self.window:draw()

		return
	end

	local w, h = G.getDimensions()
	local iw, ih = self.background:getDimensions()
	local scale = math.max(w / iw, h / ih)
	local dpi = love.window.getDPIScale()
	local target = self.background_ui_target
	local canvas = target and target[1]

	if not canvas or canvas:getWidth() ~= w or canvas:getHeight() ~= h or canvas:getDPIScale() ~= dpi then
		if canvas then
			canvas:release()
		end

		canvas = G.newCanvas(w, h, {
			dpiscale = dpi
		})
		target = {
			canvas,
			stencil = true
		}
		self.background_ui_target = target
	end

	G.push("all")
	G.setBlendMode("alpha")
	G.setColor(1, 1, 1)
	G.draw(self.background, (w - iw * scale) / 2, (h - ih * scale) / 2, 0, scale, scale)

	G.setCanvas(target)
	G.clear(0, 0, 0, 0)
	self.window:draw()
	G.setCanvas()
	G.setBlendMode("alpha", "premultiplied")
	G.setColor(BACKGROUND_UI_OPACITY, BACKGROUND_UI_OPACITY, BACKGROUND_UI_OPACITY, BACKGROUND_UI_OPACITY)
	G.draw(canvas)
	G.pop()
end

function screen:keypressed(key, isrepeat)
	if self._config_confirm and not self._config_confirm.hidden then
		if key == "escape" and not isrepeat then
			self._config_confirm.hidden = true
			self._pending_exit = nil
			self._pending_page = nil
			self.window:focus_view(nil)
		elseif not self.window:keypressed(key, isrepeat) and (key == "tab" or key == "left" or key == "right") then
			local window = self.window

			window:focus_view(window:find_next_focus(self._config_confirm._panel, window.focused, key, love.keyboard.isDown("lshift", "rshift")))
		end

		return
	end

	if self.page == "plugins" then
		local view = self.plugin_manager

		if key == "escape" and not isrepeat then
			if view:has_secondary_view() or view:task_running() or self.window.responder then
				view:keypressed(key, isrepeat)
			else
				self:request_exit(self.runtime and "play" or "quit")
			end
		elseif key == "f3" and not isrepeat and self.runtime then
			if self.launch_button.enabled then
				self:request_exit("play")
			end
		else
			view:keypressed(key, isrepeat)
		end
	elseif self.overlays[self.page] then
		if key == "escape" and not isrepeat then
			local view = self.overlays[self.page]

			if view.has_secondary_view and view:has_secondary_view() then
				view:keypressed(key, isrepeat)
			elseif self.window.responder then
				self.window:keypressed(key, isrepeat)
			else
				self:request_exit(self.runtime and "play" or "quit")
			end

			return
		end

		self.window:keypressed(key, isrepeat)
	elseif not isrepeat and key == "escape" then
		self:request_exit(self.runtime and "play" or "quit")
	elseif not isrepeat and key == "f3" and self.runtime then
		self:request_exit("play")
	elseif not self.window:keypressed(key, isrepeat) then
		if key == "return" and not isrepeat and self.page == "settings" then
			self:request_exit("play")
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
