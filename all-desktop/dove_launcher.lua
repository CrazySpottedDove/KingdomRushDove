local V = require("lib.klua.vector")
local F = require("lib.klove.font_db")
local timer = require("lib.hump.timer")
local i18n = require("i18n")
local storage = require("all.storage")
local GENS = require("generations.registry")
local MU = require("main_utils")
local S = require("sound_db")
local restart = require("all.restart")
local version = require("version")
local FS = love.filesystem
local components = require("dove_modules.gui.plugin_manager_components")
local ConfigViews = require("dove_modules.gui.config_panel_views")
local EditablePanelView = require("dove_modules.gui.editable_panel_view")
local G = love.graphics
local screen = {}
local BACKGROUND_DIR = "launcher_backgrounds"
local BACKGROUND_UI_OPACITY = 0.9
local default_colors = {
	background = {18, 19, 22, 255},
	panel = {26, 27, 30, 255},
	surface = {37, 38, 43, 255},
	border = {55, 58, 64, 255},
	title = {242, 247, 252, 255},
	text = {193, 194, 197, 255},
	accent = {36, 96, 149, 255},
	nav = {37, 38, 43, 255},
	nav_hover = {58, 77, 98, 255},
	card_hover = {45, 47, 54, 255},
	selected = {32, 49, 66, 255},
	selected_hover = {37, 57, 77, 255},
	selected_border = {80, 155, 218, 255},
	accent_text = {156, 210, 255, 255},
	well = {20, 23, 28, 255},
	divider = {255, 255, 255, 36},
	star_text = {249, 191, 76, 255},
	progress = {242, 173, 56, 255}
}
local colors = default_colors

local function gray(value)
	return {value, value, value, 255}
end

local function mix_color(tint, base, amount)
	return {math.floor(base + (tint[1] * 255 - base) * amount + 0.5), math.floor(base + (tint[2] * 255 - base) * amount + 0.5), math.floor(base + (tint[3] * 255 - base) * amount + 0.5), 255}
end
local CONFIG_PAGES = {
	ui_settings = true,
	config = true,
	keyset = true
}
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
}, {4, 1, 4, 4, 8, 4, 8, 1}, {3, 11, 3, 7, 9, 7, 9, 11}}}, {"ui_settings", "LAUNCHER_UI_SETTINGS", {{1, 2, 11, 2, 11, 10, 1, 10, 1, 2}, {1, 5, 11, 5}, {4, 5, 4, 10}}}, {"config", "LAUNCHER_CONFIG", {{2, 1, 2, 11}, {1, 4, 3, 4}, {6, 1, 6, 11}, {5, 8, 7, 8}, {10, 1, 10, 11}, {9, 5, 11, 5}}}, {"keyset", "LAUNCHER_KEYSET", {{1, 3, 11, 3, 11, 9, 1, 9, 1, 3}, {3, 5, 4, 5}, {5.5, 5, 6.5, 5}, {8, 5, 9, 5}, {3.5, 7, 8.5, 7}}}, {"author", "MUST_READ_TITLE", {{
	1,
	2,
	6,
	3,
	11,
	2,
	11,
	10,
	6,
	11,
	1,
	10,
	1,
	2
}, {6, 3, 6, 11}}}, {"changelog", "LAUNCHER_CHANGELOG", {{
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
	lock = {{2, 5, 10, 5, 10, 11, 2, 11, 2, 5}, {4, 5, 4, 2, 6, 1, 8, 2, 8, 5}, {6, 7, 6, 9}},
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
	resume = {{5, 2, 1, 6, 5, 10}, {1, 6, 11, 6}},
	more = {{1, 6, 3, 6}, {5, 6, 7, 6}, {9, 6, 11, 6}}
}
local update_sites = {{
	label = "IPv6",
	value = "https://krdovedownload6.crazyspotteddove.top:52000/"
}, {
	label = "IPv4",
	value = "https://krdovedownload4.crazyspotteddove.top/"
}}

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
	local theme = colors ~= default_colors and colors or nil
	local view = PluginActionButton:new(text, V.v(w, h), theme)
	local icon_size = pad * 2
	local text_x = icon_size + pad * 2

	view.pos = V.v(x, y)
	view.default_background = colors.surface
	if theme then
		view.foreground = colors.title
	end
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
		local strokes = btn.icon or icon
		for i = 1, #strokes do
			G.line(strokes[i])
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

	if IS_ANDROID then
		local w, h = G.getDimensions()

		if w >= h * 2 then
			local margin = h * 0.04
			local right = math.min(x + safe_w, w - margin)

			x = math.max(x, margin)
			safe_w = right - x
		end
	end

	local scale = math.min(safe_w / REF_W, safe_h / REF_H)

	if self.window then
		local size = self.window.size

		scale = math.min(safe_w / size.x, safe_h / size.y)
		self.window.scale = V.v(scale, scale)
		self.window.origin = V.v(x + (safe_w - size.x * scale) / 2, y + (safe_h - size.y * scale) / 2)
		if self.pages.slots then
			self.pages.slots.resize()
		end
	else
		self.window = KWindow:new(V.v(safe_w / scale, safe_h / scale))
		self.window.scale = V.v(scale, scale)
		self.window.origin = V.v(x, y)
		self.window.timer = timer()
	end

	GGLabel.static.font_scale = scale
	GGLabel.static.ref_h = REF_H
end

function screen:get_background_viewport()
	if IS_ANDROID then
		local window = self.window

		return window.origin.x, window.origin.y, window.size.x * window.scale.x, window.size.y * window.scale.y
	end

	local w, h = G.getDimensions()

	return 0, 0, w, h
end

function screen:ensure_numeric_keyboard()
	if not self.numeric_keyboard then
		require("dove_modules.gui.numeric_keyboard_view")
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
	local theme = colors ~= default_colors and colors or nil

	if page == "plugins" then
		local PluginManager = require("dove_modules.gui.plugin_manager_view")
		view = PluginManager:new(sw, sh, window, self.params, function()
			self:show_page(self.next_page)
		end, self.runtime, function()
			self.starting = "restart"
		end, theme)

		view.on_applied = function()
			self.map_dirty = true
		end

		self.plugin_manager = view
	elseif page == "author" then
		view = self:build_author(theme)
	elseif page == "changelog" then
		local ChangelogView = require("dove_modules.gui.changelog_view")
		view = ChangelogView:new(sw, sh, theme)
	elseif page == "config" then
		view = ConfigViews.ConfigPanelView:new(sw, sh, self:ensure_numeric_keyboard(), window, theme)
	elseif page == "keyset" then
		view = ConfigViews.KeysetPanelView:new(sw, sh, self:ensure_numeric_keyboard(), window, theme)
	elseif page == "ui_settings" then
		view = ConfigViews.UISettingsPanelView:new(sw, sh, self:ensure_numeric_keyboard(), window, theme)
	end

	view.pos.x = self.sidebar_w

	window:add_child(view)

	self.overlays[page] = view

	return view
end

function screen:current_config_view()
	if self.page == "settings" then
		return self.pages.settings
	elseif CONFIG_PAGES[self.page] then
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

	if self.page == "settings" then
		self.pages.settings.data_group:clear_focus()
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

	if page == "settings" and not self.pages.settings then
		self:build_settings()
	elseif page == "slots" and not self.pages.slots then
		self:build_slots()
	end

	for key, view in pairs(self.pages) do
		view.hidden = key ~= page
	end

	for key, item in pairs(self.navigation) do
		local selected = key == page
		local themed = colors ~= default_colors
		item.default_background = selected and (themed and colors.selected or colors.accent) or colors.nav
		item.hover_background = selected and (themed and colors.selected_hover or colors.accent) or colors.nav_hover
		item.border_color = themed and selected and colors.selected_border or nil

		item:_refresh()
	end

	if self.overlay_pages[page] then
		local view = self:ensure_overlay(page)

		if page == "changelog" or page == "author" then
			view.hidden = false
		elseif CONFIG_PAGES[page] then
			view:show(true)
		else
			view:show()
		end
	elseif page == "settings" then
		local view = self.pages.settings

		view:load()
		view:mark_clean()
	end

	components.prepare_labels(self.window)

	local apply = page == "settings" or page == "plugins" or CONFIG_PAGES[page]

	self.launch_button.hint = self.quiz and _("MUST_READ_LOCKED") or apply and _(self.runtime and "LAUNCHER_HINT_PLUGIN_APPLY_AND_RESUME" or "LAUNCHER_HINT_PLUGIN_APPLY_AND_PLAY") or nil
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
	if action == "play" and self.quiz then
		self:request_page("author")
		return
	end

	local config_view = self:current_config_view()
	local dirty = self.selected_slot_idx ~= self.saved_slot_idx

	if dirty or (config_view and config_view:is_dirty()) or (self.page == "plugins" and self.plugin_manager:_has_pending_changes()) then
		self._pending_exit = action
		self._pending_page = nil

		local auto_save = self.params.launch_options.auto_save_on_close

		if self.page == "settings" then
			auto_save = config_view.data_group:get_value("auto_save_on_close")
		end

		if auto_save then
			self:finish_pending(true, false)
		else
			self:show_config_confirm()
		end
	elseif action == "quit" then
		self:quit_game(true)
	elseif self.page ~= "plugins" or self.plugin_manager:apply() then
		self.starting = "play"
	end
end

function screen:finish_pending(should_save, from_dialog)
	local action = self._pending_exit
	local plugin = self.page == "plugins" and self.plugin_manager

	if should_save then
		if plugin then
			if action == "quit" and not plugin:save() then
				return
			elseif action == "play" and not plugin:apply() and self.starting ~= "restart" then
				return
			end
		else
			local view = self:current_config_view()

			if view and not view:apply() then
				return
			end
		end
	end

	if from_dialog then
		self._config_confirm.hidden = true
	end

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

function screen:show_config_confirm()
	if not self._config_confirm then
		self._config_confirm = components.confirm_dialog(self.window, self.window, {
			title = _("PLUGIN_MGR_CONFIRM_UNSAVED_TITLE"),
			lines = {""},
			buttons = {{
				text = _("PLUGIN_MGR_BTN_SAVE"),
				on_press = function()
					self:finish_pending(true, true)
				end
			}, {
				text = _("PLUGIN_MGR_BTN_EXIT_DIRECTLY"),
				on_press = function()
					self:finish_pending(false, true)
				end
			}}
		}, function()
			self._config_confirm.hidden = true
			self._pending_exit = nil
			self._pending_page = nil
			self.window:focus_view(nil)
		end, colors ~= default_colors and colors or nil)
	end

	local needs_restart = self._pending_exit == "play" and self.page == "plugins" and (self.plugin_manager._restart_required or self.plugin_manager:_needs_restart())

	self._config_confirm._message.text = _(needs_restart and "PLUGIN_MGR_CONFIRM_RESTART_HINT" or "LAUNCHER_CONFIG_UNSAVED_HINT")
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
	if not image then
		colors = default_colors
	end
end

function screen:add_action_buttons(sidebar, inset, w, h, gap, pad)
	local y = self.sh - inset - h
	local status_h = self.unit * 4
	local status = label(sidebar, inset, y - (h + gap) * 2 - status_h - gap, w, status_h, self.recovery and _("LAUNCHER_RECOVERY") or "", self.unit * 0.75)

	status.fit_lines = 4
	status.fit_size = true
	self.action_status = status
	if self.quiz then
		status.text = _("MUST_READ_LOCKED")
	end

	local website = button(sidebar, inset, y - (h + gap) * 2, w, h, _("LAUNCHER_WEBSITE"), action_icons.website, pad, function()
		if not love.system.openURL(self.params.update_last_site) then
			status.text = _("LAUNCHER_BROWSER_FAILED")
		end
	end)
	website.hint = _("LAUNCHER_HINT_WEBSITE")

	local launch_text = self.runtime and _("LAUNCHER_RETURN") or _("LAUNCHER_PLAY")
	local launch_icon = self.runtime and action_icons.resume or action_icons.play
	self.launch_button = button(sidebar, inset, y - h - gap, w, h, launch_text, launch_icon, pad, function()
		self:request_exit("play")
	end)
	if self.quiz then
		self.launch_button.icon = action_icons.lock
		self.launch_button:set_enabled(false)
	end
	if colors ~= default_colors then
		self.launch_button.default_background = colors.accent
		self.launch_button.border_color = colors.selected_border
		self.launch_button:_refresh()
	end

	self.quit_button = button(sidebar, inset, y, w, h, _("QUIT"), action_icons.quit, pad, function()
		self:request_exit("quit")
	end)
	self.quit_button.hint = _("LAUNCHER_HINT_QUIT")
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
		author = true,
		changelog = true,
		ui_settings = true,
		config = true,
		keyset = true
	}

	local sidebar = KView:new(V.v(sidebar_w, sh))

	sidebar.colors.background = colors.surface
	self.window:add_child(sidebar)

	local nav_h = math.min(unit * 1.9, (sh - unit * 15) / #nav_items - unit * 0.18)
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

	self:add_action_buttons(sidebar, nav_inset, nav_w, unit * 2.4, nav_gap, nav_pad)

	if not GENS.inited then
		self.window.timer:script(function(wait)
			local modules = table.append({"entity_db", "path_db", "utils", "level_utils", "map_decos_functions"}, GENS.module_names)
			local i = 1
			while not GENS.inited do
				local page = self.page
				wait(0)
				if page ~= self.page then
					wait(0)
				elseif i <= #modules then
					require(modules[i])
					i = i + 1
				else
					GENS:init()
				end
			end
		end)
	end
end

local function keep_scroll_list_state(list)
	local draw = list.draw
	list._draw_children = components.draw_visible_rows

	function list:draw()
		local r, g, b, a = G.getColor()

		draw(self)
		G.setColor(r, g, b, a)
		G.setStencilMode()
	end
end

function screen:build_author(theme)
	local w, h, u = self.sw, self.sh, self.unit
	local root = KView:new(V.v(w, h))
	root.colors.background = colors.panel
	local content = w - u * 2
	local footer = h - u * 3.4
	local quiz = self.quiz
	local title = label(root, u, u * 0.5, content * 0.6, u * 2, _("MUST_READ_TITLE"), u * 1.2, true)
	local state = label(root, u + content * 0.6, title.pos.y, content * 0.4, title.size.y, _("MUST_READ_PASSED"), u * 0.85)
	state.font_name = "sans"
	state.text_align = "right"
	state.colors.text = colors.accent_text

	local list = KScrollList:new(V.v(content, footer - u * 3.5))
	list.pos = V.v(u, u * 3)
	list:set_scroller_size(u * 0.25, u * 0.15)
	list.drag_scroll_threshold = u * (IS_ANDROID and 0.85 or 0.3)
	list.scroll_amount = u * 3
	list.colors.scroller_background = colors.border
	list.colors.scroller_foreground = colors.selected_border
	keep_scroll_list_state(list)
	root:add_child(list)

	local sections = {
		["1"] = "PLAY",
		["13"] = "SUPPORT",
		["22"] = "DAMAGE",
		["28"] = "MORE"
	}
	local width = content - u
	for line in _("AUTHOR_WORDS"):gmatch("[^\n]+") do
		local number, text = line:match("^(%d+)%.%s*(.*)")
		local section = sections[number]
		if section then
			local header = KView:new(V.v(width, u * 2.4))
			local heading = label(header, 0, 0, width, header.size.y, _("MUST_READ_" .. section), u, true)
			heading.colors.text = colors.accent_text
			heading.propagate_on_down = true
			header.propagate_on_down = true
			list:add_row(header)
		end
		local row = KView:new(V.v(width, 0))
		row.propagate_on_down = true
		row.propagate_on_up = true
		local x = number and u * 2.8 or u
		if number then
			local index = label(row, u * 0.65, u * 0.6, u * 2, u * 1.25, number, u * 0.85, true)
			index.colors.text = colors.accent_text
			index.propagate_on_down = true
			index.propagate_on_up = true
		end
		local body = label(row, x, u * 0.6, width - x - u, 0, text or line, u * 0.88)
		body.font_name = "sans"
		body.fit_lines = nil
		body.line_height = 1.25
		body.propagate_on_down = true
		body.propagate_on_up = true
		local _, lines = body:get_wrap_lines()
		body.size.y = (1 + (lines - 1) * body.line_height) * body:get_font_height()
		row.size.y = body.size.y + u * 1.55
		row.colors.background = colors.surface
		row.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, width, row.size.y - u * 0.35, u * 0.4, u * 0.4}
		}
		list:add_row(row)
	end

	local action = PluginActionButton:new(_("MUST_READ_GO_QUIZ"), V.v(math.min(content, u * 15), u * 2.4), theme)
	action.pos = V.v((w - action.size.x) / 2, footer)
	action.default_background = colors.accent
	action._label.font_name = "sans"
	action._label.font_size = u * 0.9
	root:add_child(action)
	if not quiz then
		action:set_text(_("MUST_READ_PASSED"))
		action:set_enabled(false)
		return root
	end

	local card = KView:new(list.size)
	card.pos = list.pos
	card.colors.background = colors.surface
	root:add_child(card)
	local step = card.size.y / 7
	local question = label(card, u, step * 0.25, content - u * 2, step * 2, "", u * 1.1, true)
	question.fit_lines = 4
	question.fit_size = true
	local hint = label(card, u, step * 6, content - u * 2, step, "", u * 0.8)
	hint.font_name = "sans"
	hint.colors.text = colors.accent_text
	local choices = {}
	local function refresh()
		local item = quiz[quiz.index]
		state.text = string.format(_("MUST_READ_PROGRESS"), quiz.index, #quiz)
		question.text = _(item.key)
		hint.text = _("MUST_READ_SUBMIT_HINT")
		for i, choice in ipairs(choices) do
			choice:set_text(string.char(64 + i) .. "    " .. _("MUST_READ_QUIZ_" .. item.options[i]))
		end
	end

	for i = 1, 3 do
		local choice = PluginActionButton:new("", V.v(content - u * 2, step), theme)
		choice.pos = V.v(u, step * (2.5 + (i - 1) * 1.2))
		choice._label.font_name = "sans"
		choice._label.font_size = u * 0.9
		choice._label.fit_lines = 3
		choice.default_background = colors.well
		choice.foreground = colors.title
		choice.on_press = function()
			local now = love.timer.getTime()
			if now < quiz.retry_at then
				return
			end
			local item = quiz[quiz.index]
			if item.options[i] ~= item.answer then
				quiz.retry_at = now + 5
			elseif quiz.index < #quiz then
				quiz.index = quiz.index + 1
				refresh()
			elseif storage:write_lua("must_read.lua", {
				completed = true
			}) then
				self.quiz = nil
				self.launch_button.icon = nil
				self.launch_button.hint = nil
				self.action_status.text = self.recovery and _("LAUNCHER_RECOVERY") or ""
				card.hidden = true
				list.hidden = false
				state.text = _("MUST_READ_PASSED")
				action:set_text(state.text)
				action:set_enabled(false)
			else
				storage:load_lua("must_read.lua", true)
				hint.text = _("LAUNCHER_WRITE_FAILED")
			end
		end
		card:add_child(choice)
		choices[i] = choice
	end

	function card:update(dt)
		KView.update(self, dt)
		if quiz.retry_at > 0 then
			local remaining = quiz.retry_at - love.timer.getTime()
			if remaining > 0 then
				hint.text = string.format(_("MUST_READ_COOLDOWN"), remaining)
			else
				quiz.retry_at = 0
				hint.text = _("MUST_READ_SUBMIT_HINT")
			end
		end
	end

	local function show_quiz(active)
		quiz.active = active
		card.hidden = not quiz.active
		list.hidden = quiz.active
		action:set_text(_(quiz.active and "MUST_READ_BACK_TO_READING" or "MUST_READ_GO_QUIZ"))
	end
	action.on_press = function()
		show_quiz(not quiz.active)
	end
	show_quiz(quiz.active or false)
	refresh()
	return root
end

local bookmark_layers = {{20, 40, 60, {
	0,
	2,
	8,
	4,
	15,
	3,
	22,
	0,
	25,
	5,
	26,
	26,
	24,
	28,
	3,
	28,
	2,
	15
}}, {42, 111, 160, {
	2,
	4,
	9,
	6,
	16,
	5,
	22,
	2,
	23,
	6,
	24,
	26,
	5,
	26,
	4,
	15
}}, {103, 181, 225, {
	2,
	4,
	9,
	6,
	16,
	5,
	22,
	2,
	23,
	6,
	21,
	5,
	16,
	7,
	8,
	8,
	4,
	7,
	6,
	25,
	5,
	26
}}, {30, 84, 128, {
	21,
	7,
	22,
	10,
	24,
	26,
	5,
	26,
	5,
	24,
	19,
	24,
	21,
	22
}}}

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
}, {
	width = 26,
	height = 28,
	layers = table.append(bookmark_layers, {{19, 43, 65, {
		6,
		9,
		9,
		7,
		17,
		7,
		20,
		9,
		19,
		14,
		17,
		16,
		19,
		19,
		20,
		23,
		17,
		24,
		8,
		24,
		6,
		22,
		7,
		18,
		9,
		16,
		7,
		14
	}}, {113, 164, 196, {
		9,
		13,
		17,
		13,
		16,
		17,
		18,
		20,
		18,
		22,
		8,
		22,
		8,
		20,
		10,
		17
	}}, {229, 245, 252, {
		7,
		9,
		10,
		8,
		10,
		10,
		12,
		10,
		12,
		8,
		15,
		8,
		15,
		10,
		17,
		10,
		17,
		8,
		19,
		9,
		18,
		13,
		16,
		14,
		9,
		14,
		8,
		12
	}}, {194, 225, 244, {10, 16, 15, 16, 15, 18, 13, 19, 9, 18}}, {228, 245, 252, {
		8,
		20,
		11,
		21,
		16,
		20,
		17,
		19,
		18,
		20,
		18,
		22,
		15,
		23,
		9,
		23,
		8,
		22
	}}}, true)
}, {
	width = 26,
	height = 28,
	layers = table.append(bookmark_layers, {{19, 43, 65, {
		5,
		11,
		7,
		8,
		12,
		7,
		17,
		7,
		20,
		9,
		22,
		13,
		21,
		17,
		17,
		19,
		17,
		22,
		15,
		24,
		11,
		24,
		9,
		22,
		9,
		20,
		6,
		18,
		4,
		15
	}}, {145, 193, 222, {
		6,
		12,
		8,
		9,
		13,
		8,
		18,
		9,
		20,
		12,
		20,
		16,
		16,
		18,
		16,
		21,
		14,
		23,
		11,
		22,
		10,
		19,
		7,
		17,
		5,
		14
	}}, {229, 245, 252, {
		6,
		12,
		8,
		9,
		13,
		8,
		18,
		9,
		20,
		12,
		19,
		15,
		16,
		16,
		15,
		19,
		11,
		19,
		10,
		17,
		7,
		16,
		5,
		14
	}}, {23, 49, 71, {
		6.5,
		13,
		8.5,
		12,
		11,
		13,
		12.5,
		16,
		9,
		16,
		7,
		15
	}}, {23, 49, 71, {
		14,
		15.5,
		15.5,
		12.5,
		18,
		12,
		19,
		13,
		18,
		15,
		16,
		16
	}}, {23, 49, 71, {12.5, 18.5, 13.5, 16.5, 15, 18.5}}, {209, 235, 249, {
		10.5,
		20,
		12,
		20.5,
		13,
		20,
		14,
		20.5,
		15.5,
		19.5,
		15.5,
		21.5,
		13,
		22.5,
		11,
		22
	}}}, true)
}}

function screen:build_settings()
	local params = self.params
	local defaults = require("settings_template")
	local rates, modes = MU.get_display_modes()

	local function settings_data(source)
		local data = {
			locale = source.locale,
			fps = tonumber(source.fps) or rates[#rates],
			renderer = source.renderer,
			update_last_site = source.update_last_site,
			skip_settings = source.launch_options.skip_settings,
			auto_save_on_close = source.launch_options.auto_save_on_close
		}
		if not IS_ANDROID then
			data.resolution = source.width .. " × " .. source.height
			data.fullscreen = source.fullscreen
			data.vsync = source.vsync
			data.large_pointer = source.large_pointer
			data.update_enabled = source.update_enabled
		end
		return data
	end

	local locales = {}

	for _, locale in ipairs(i18n.supported_locales) do
		locales[#locales + 1] = {
			label = i18n.locale_names[locale],
			value = locale
		}
	end

	local resolutions = {}
	if not IS_ANDROID then
		local seen = {}

		for _, mode in ipairs(modes) do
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

		table.sort(resolutions, function(a, b)
			return a[2] > b[2] or a[2] == b[2] and a[3] > b[3]
		end)

		for i, option in ipairs(resolutions) do
			resolutions[i] = option[1]
		end
	end

	local network_choices = table.clone(update_sites)
	if params.update_last_site ~= update_sites[1].value and params.update_last_site ~= update_sites[2].value then
		network_choices[#network_choices + 1] = {
			value = params.update_last_site,
			label = _("LAUNCHER_SETTINGS_CUSTOM_NETWORK")
		}
	end

	local view = EditablePanelView:new(self.sw, self.sh, _("LAUNCHER_SETTINGS"), nil, self.window, settings_data(defaults), nil, colors ~= default_colors and colors or nil)
	view.pos.x = self.sidebar_w
	view:set_config_ui({
		fields = {
			locale = {
				label = _("SETTINGS_LANGUAGE"),
				choices = locales
			},
			fps = {
				label = _("SETTINGS_FRAMES_PER_SECOND"),
				choices = rates
			},
			renderer = {
				label = _("LAUNCHER_SETTINGS_RENDERER"),
				description = _("LAUNCHER_SETTINGS_RENDERER_DESC"),
				choices = {{
					label = "Vulkan",
					value = "vulkan"
				}, {
					label = IS_ANDROID and "OpenGL ES" or "OpenGL",
					value = "opengl"
				}}
			},
			resolution = {
				label = _("SETTINGS_SCREEN_RESOLUTION"),
				choices = resolutions
			},
			fullscreen = {
				label = _("SETTINGS_FULLSCREEN")
			},
			vsync = {
				label = _("SETTINGS_VSYNC"),
				description = _("LAUNCHER_SETTINGS_VSYNC_DESC")
			},
			update_last_site = {
				label = _("SETTINGS_UI_UPDATE_IPV"),
				choices = network_choices
			},
			update_enabled = {
				label = _("SETTINGS_UI_CHECK_UPDATE_ON_START"),
				description = _("LAUNCHER_SETTINGS_UPDATE_DESC")
			},
			skip_settings = {
				label = _("LAUNCHER_SKIP"),
				description = _("LAUNCHER_SETTINGS_SKIP_DESC")
			},
			auto_save_on_close = {
				label = _("LAUNCHER_SETTINGS_AUTO_SAVE"),
				description = _("LAUNCHER_SETTINGS_AUTO_SAVE_DESC")
			},
			large_pointer = {
				label = _("SETTINGS_LARGE_MOUSE_POINTER")
			}
		},
		order = {
			"locale",
			"fps",
			"renderer",
			"resolution",
			"fullscreen",
			"vsync",
			"update_last_site",
			"update_enabled",
			"skip_settings",
			"auto_save_on_close",
			"large_pointer"
		}
	})
	function view:load()
		self.data_group:set_all_data(settings_data(params))
	end

	function view:save()
		local data = self.data_group:get_all_data()
		local edited = table.deepclone(params)

		edited.locale = data.locale
		edited.update_last_site = data.update_last_site
		edited.fps = data.fps
		edited.renderer = data.renderer
		edited.launch_options.skip_settings = data.skip_settings
		edited.launch_options.auto_save_on_close = data.auto_save_on_close
		if not IS_ANDROID then
			local width, height = data.resolution:match("^(%d+) × (%d+)$")

			edited.width, edited.height = tonumber(width), tonumber(height)
			edited.fullscreen = data.fullscreen
			edited.vsync = data.vsync
			edited.large_pointer = data.large_pointer
			edited.update_enabled = data.update_enabled
		end

		if not storage:save_settings(edited) then
			screen.action_status.text = _("LAUNCHER_WRITE_FAILED")

			return false
		end

		if screen.action_status.text == _("LAUNCHER_WRITE_FAILED") then
			screen.action_status.text = ""
		end

		screen.changed_locale = params.locale ~= edited.locale
		screen.saved_settings = edited
		for key, value in pairs(table.deepclone(edited)) do
			params[key] = value
		end
	end

	self.window:add_child(view)
	self.pages.settings = view
end

function screen:close_slot_overlay()
	components.clear_hover(self.window)
	self.window:set_responder(nil)
	self.window:focus_view(nil)
	self._slot_overlay:remove_from_parent()
	self._slot_overlay = nil
end

function screen:build_slots()
	local U = require("utils")
	local tower_catalog = require("data.tower_data")
	GENS:init()

	local sw, sh, unit, gap = self.sw, self.sh, self.unit, self.gap
	local root = KView:new(V.v(sw, sh))

	root.pos.x = self.sidebar_w
	if self.background then
		root.colors.background = colors.panel
	end

	self.window:add_child(root)

	self.pages.slots = root

	local left = gap * 1.5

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

	local header = components.add_panel_header(root, _("LAUNCHER_SLOTS"), nil, colors ~= default_colors and colors or nil)
	local slot_list_y = header.size.y + gap
	local stat_top, stat_h = unit * 6.02, unit * 3.25
	local stat_stride = stat_h + unit * 0.55
	local footer_y = stat_top + stat_stride + stat_h + unit * 0.73
	local card_h = footer_y + unit * 2.2
	local row_gap = gap * 0.75
	local indices = {}
	local slot_list = KScrollList:new(V.v(sw - 2 * left, root.size.y - slot_list_y - gap))

	keep_scroll_list_state(slot_list)

	slot_list.pos = V.v(left, slot_list_y)
	slot_list.drag_scroll_threshold = gap / 2
	slot_list.scroll_amount = card_h + row_gap

	slot_list:set_scroller_size(gap / 2)

	slot_list.colors.scroller_background = colors.surface
	slot_list.colors.scroller_foreground = colors ~= default_colors and colors.selected_border or colors.border

	root:add_child(slot_list)

	local slot_row_w = slot_list.size.x - slot_list.scroller_rect.size.x
	local columns
	local pad = unit * 0.9
	local radius = unit * 0.42
	local total_stars = GENS:total_max_stars()
	local enemy_catalog = GENS.encyclopedia_entries
	local badge_scale = unit / slot_badges[2].width
	local badge_meshes = {}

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

	local window = self.window

	local function close_overlay()
		self:close_slot_overlay()
	end

	local function rebuild_slots()
		local scroll = slot_list.scroll_origin_y
		local card_w = (slot_row_w - (columns - 1) * row_gap) / columns
		local content_w = card_w - pad * 2
		local stat_w = (content_w - row_gap) / 2
		local stats = {}
		for i, key in ipairs({"LEVEL_MODE_HEROIC", "LEVEL_MODE_IRON", "Towers", "Enemies"}) do
			local bookmark = i > 2
			local x = pad + ((i - 1) % 2) * (stat_w + row_gap)
			local y = stat_top + math.floor((i - 1) / 2) * stat_stride
			stats[i] = {
				title = _(key),
				x = x,
				y = y,
				title_x = x + unit * (bookmark and 2.2 or 0.45),
				value_x = x + unit * (bookmark and 2.2 or 1.75),
				icon_x = x + unit * (bookmark and 1.17 or 0.95),
				icon_y = y + (bookmark and stat_h / 2 or unit * 2.15),
				icon_scale = bookmark and unit * 1.48 / slot_badges[i + 1].width or badge_scale
			}
		end

		if window.focused and window.focused:is_child_of(slot_list) then
			window:focus_view(nil)
		end
		slot_list:clear_rows()
		slot_list._target_y = nil

		indices = list_slot_indices()
		self.selected_slot_idx = self.selected_slot_idx or indices[1] or 1

		local selected_card
		local menu_size = unit * 1.9

		local function load_stats(card)
			card.load_stats = nil
			local index = card.slot_index
			local slot = storage:load_slot(index, true)
			local stars, heroic, iron = 0, 0, 0
			local towers, enemies = 0, 0

			if slot then
				stars, heroic, iron = U.count_stars(slot)
				local locked = slot.locked_towers or {}
				local victory = slot.last_victory
				local pending = victory and slot.last_generation ~= "custom" and victory.unlock_towers or {}
				local seen = slot.seen or {}

				for _, tower in ipairs(tower_catalog) do
					if not table.find(locked, tower.name) or table.find(pending, tower.name) then
						towers = towers + 1
					end
				end
				for _, enemy in ipairs(enemy_catalog) do
					if seen[enemy.template_name] then
						enemies = enemies + 1
					end
				end
			end

			local ratio = total_stars > 0 and math.min(1, stars / total_stars) or 0
			local name = slot and slot.display_name or string.format(_("LAUNCHER_SLOT_FMT"), index)

			card._draw_self = function(view)
				PluginActionButton._draw_self(view)
				local _, _, _, alpha = G.getColor()
				local bar_h = unit * 0.42

				local well, divider, progress = colors.well, colors.divider, colors.progress
				G.setColor(well[1] / 255, well[2] / 255, well[3] / 255, alpha)
				G.rectangle("fill", pad, unit * 4.98, content_w, bar_h, bar_h / 2)
				for _, stat in ipairs(stats) do
					G.rectangle("fill", stat.x, stat.y, stat_w, stat_h, radius)
				end
				G.setColor(progress[1] / 255, progress[2] / 255, progress[3] / 255, alpha)
				G.rectangle("fill", pad, unit * 4.98, content_w * ratio, bar_h, math.min(bar_h, content_w * ratio) / 2)
				G.setColor(divider[1] / 255, divider[2] / 255, divider[3] / 255, alpha * divider[4] / 255)
				G.rectangle("fill", pad, footer_y - unit * 0.2, content_w, unit * 0.05)
				G.setColor(1, 1, 1, alpha)

				G.draw(badge_meshes[1], pad + unit / 2, unit * 4.02, 0, badge_scale, badge_scale)
				for i, stat in ipairs(stats) do
					G.draw(badge_meshes[i + 1], stat.icon_x, stat.icon_y, 0, stat.icon_scale, stat.icon_scale)
				end
			end

			local name_label = label(card, pad, pad, content_w - menu_size - row_gap, menu_size, name, unit * 1.12, true)
			local star_label = label(card, pad + unit * 1.3, unit * 3.2, content_w * 0.6, unit * 1.65, string.format("%d / %d", stars, total_stars), unit * 0.92, true)
			local percent = label(card, pad + content_w * 0.72, unit * 3.2, content_w * 0.28, unit * 1.65, string.format("%d%%", math.floor(ratio * 100 + 0.5)), unit * 0.85, true)
			local footer = label(card, pad, footer_y, content_w, unit * 1.65, "", unit * 0.72)

			star_label.colors.text = colors.star_text
			name_label.fit_size = true
			percent.text_align = "right"
			footer.font_name = "sans"

			function card:set_selected(selected)
				self.default_background = selected and colors.selected or colors.surface
				self.border_color = selected and colors.selected_border or colors.border
				self.hover_background = selected and colors.selected_hover or colors.card_hover
				footer.text = _(selected and "LAUNCHER_SLOT_SELECTED" or "LAUNCHER_SLOT_SELECT_HINT")
				footer.colors.text = selected and colors.accent_text or colors.text
				self:_refresh()
				if selected then
					selected_card = self
				end
			end

			card:set_selected(index == self.selected_slot_idx)
			card.on_press = function()
				if selected_card ~= card then
					if selected_card then
						selected_card:set_selected(false)
					end
					self.selected_slot_idx = index
					card:set_selected(true)
				end
			end

			local labels = {name_label, star_label, percent, footer}
			local values = {tostring(heroic), tostring(iron), string.format("%d / %d", towers, #tower_catalog), string.format("%d / %d", enemies, #enemy_catalog)}

			for i, stat in ipairs(stats) do
				local text_right = stat.x + stat_w - unit * 0.45
				local stat_label = label(card, stat.title_x, stat.y + unit * 0.21, text_right - stat.title_x, unit * 1.28, stat.title, unit * 0.7)
				stat_label.font_name = "sans"
				labels[#labels + 1] = stat_label
				labels[#labels + 1] = label(card, stat.value_x, stat.y + unit * 1.41, text_right - stat.value_x, unit * 1.48, values[i], unit * 0.9, true)
			end

			for _, child in ipairs(labels) do
				child.propagate_on_click = true
				child.propagate_on_down = true
				child.propagate_on_up = true
			end

			card.menu.on_press = function()
				local layer = KView:new(window.size)
				local theme = colors ~= default_colors and colors or nil
				local menu_w, item_h = unit * 9, unit * 2.2
				local menu_gap = gap * 0.35
				local menu_h = (item_h + menu_gap) * 2 + menu_gap
				local y = slot_list.pos.y + card.parent.pos.y + slot_list.scroll_origin_y + pad
				local menu_x = root.pos.x + slot_list.pos.x + card.pos.x + card_w - pad - menu_w
				local menu_y = y + menu_size + gap * 0.25
				if menu_y + menu_h > sh - gap then
					menu_y = y - menu_h - gap * 0.25
				end

				layer.id = "slot_actions"
				layer.on_click = close_overlay
				layer.propagate_on_enter = false
				layer.propagate_on_scroll = false
				window:add_child(layer)
				components.clear_hover(window)
				window:focus_view(nil)
				self._slot_overlay = layer

				local function rename_slot()
					close_overlay()
					local dialog = components.confirm_dialog(window, window, {
						title = _("LAUNCHER_SLOT_RENAME"),
						input_text = name,
						lines = {""},
						buttons = {{
							text = _("PLUGIN_MGR_BTN_SAVE"),
							on_press = function(dialog)
								local display_name = string.trim(dialog._input:get_text())
								if display_name == "" then
									dialog._message.text = _("LAUNCHER_SLOT_RENAME_REQUIRED")
									dialog._input:set_focused(true)
									return
								end

								local path = storage:get_slot_dir(index) .. "/" .. storage.SLOT_META_FILE
								local meta = storage:load_lua(path, true)
								if meta then
									local updated = table.clone(meta)
									updated.display_name = display_name

									if storage:write_lua(path, updated) then
										if self.runtime and index == storage.active_slot_idx then
											self.map.user_data.display_name = display_name
										end

										name = display_name
										name_label.text = display_name
										close_overlay()
										return
									end
								end

								dialog._message.text = _("LAUNCHER_WRITE_FAILED")
							end
						}}
					}, close_overlay, theme)
					dialog._input.on_change = function()
						dialog._message.text = ""
					end
					self._slot_overlay = dialog
				end

				local function delete_slot()
					close_overlay()
					self._slot_overlay = components.confirm_dialog(window, window, {
						title = _("LAUNCHER_SLOT_DELETE"),
						lines = {name, string.format(_("LAUNCHER_SLOT_DELETE_PROMPT"), stars, total_stars)},
						buttons = {{
							text = _("LAUNCHER_SLOT_DELETE_CONFIRM"),
							on_press = function(dialog)
								if not storage:delete_slot(index) then
									dialog._message.text = string.format(_("LAUNCHER_SLOT_DELETE_FAILED"), name)
									return
								end

								close_overlay()
								self.map_dirty = self.map_dirty or index == storage.active_slot_idx
								if self.selected_slot_idx == index then
									self.selected_slot_idx = nil
								end

								rebuild_slots()
								if self.saved_slot_idx == index then
									self.saved_slot_idx = indices[1] or 1
								end
							end
						}}
					}, close_overlay, theme)
				end

				local menu = components.create_dropdown(layer, {
					theme = theme,
					width = menu_w,
					height = menu_h,
					x = menu_x,
					y = math.max(gap, menu_y),
					pad = menu_gap,
					gap = menu_gap,
					btn_h = item_h,
					options = {{
						label = "LAUNCHER_SLOT_RENAME",
						on_select = rename_slot
					}, {
						label = "LAUNCHER_SLOT_DELETE",
						on_select = delete_slot,
						foreground = theme and theme.error or {255, 154, 156, 255}
					}}
				})
				menu.hidden = false
			end
		end

		local function focus_card(card)
			local row = card.parent
			if card.load_stats then
				card:load_stats()
			end
			local top = row.pos.y + slot_list.scroll_origin_y
			if top < 0 or top + card_h > slot_list.size.y then
				slot_list._target_y = nil
				slot_list:scroll_to_show_y(row.pos.y + card_h / 2)
			end
		end

		local grid_row
		for position = 1, #indices + 1 do
			local col = (position - 1) % columns
			if col == 0 then
				local has_next_row = position + columns <= #indices + 1
				grid_row = KView:new(V.v(slot_row_w, card_h + (has_next_row and row_gap or 0)))
				function grid_row:load_cards()
					self.load_cards = nil
					for _, card in ipairs(self.children) do
						if card.load_stats then
							card:load_stats()
						end
					end
				end
				grid_row.propagate_on_down = true
				grid_row.propagate_on_up = true
				slot_list:add_row(grid_row)
			end

			local x = col * (card_w + row_gap)

			if position > #indices then
				local new_index = (indices[#indices] or 0) + 1
				local new_card = PluginActionButton:new("+  " .. _("LAUNCHER_SLOT_NEW"), V.v(card_w, card_h), colors ~= default_colors and colors or nil)

				new_card.pos.x = x
				new_card.on_focus = focus_card
				new_card.shape.args = {"fill", 0, 0, card_w, card_h, radius, radius}
				new_card._label.font_name = "sans"
				new_card.default_background = colors.surface
				new_card.border_color = table.clone(colors.border)
				if colors ~= default_colors then
					new_card.hover_background = colors.card_hover
					new_card.foreground = colors.title
				end
				new_card:_refresh()
				new_card.on_press = function()
					if storage:create_slot(new_index) then
						self.selected_slot_idx = new_index
					end

					rebuild_slots()
				end
				grid_row:add_child(new_card)
				break
			end

			local card = PluginActionButton:new("", V.v(card_w, card_h), colors ~= default_colors and colors or nil)
			card.pos.x = x
			card.shape.args = {"fill", 0, 0, card_w, card_h, radius, radius}
			card.slot_index = indices[position]
			card.load_stats = load_stats
			card.on_focus = focus_card
			card.menu = button(card, card_w - pad - menu_size, pad, menu_size, menu_size, "", action_icons.more, menu_size / 4)
			card.menu.on_focus = function()
				focus_card(card)
			end
			grid_row:add_child(card)
		end

		slot_list.scroll_origin_y = math.max(scroll, math.min(0, slot_list.size.y - slot_list._bottom_y))
		components.prepare_labels(slot_list)
	end

	function root.resize()
		local next_columns = slot_row_w * window.scale.x >= unit * 36 and 2 or 1

		if columns ~= next_columns then
			if self._slot_overlay and self._slot_overlay.id == "slot_actions" then
				close_overlay()
			end
			columns = next_columns
			rebuild_slots()
		end
	end
	root.resize()
end

function screen:init(params, recovery, done_callback, map, page)
	self.params = table.deepclone(params)
	self.saved_settings = table.deepclone(params)
	self.runtime = map ~= nil
	self.quiz = nil
	if not self.runtime and not storage:load_lua("must_read.lua", true) then
		self.quiz = require("dove_modules.notice.must_read")()
		page = "author"
	end
	self.map = map
	self.recovery = recovery
	self.done_callback = done_callback
	self.selected_slot_idx = self.runtime and storage.active_slot_idx or params.last_slot_idx
	self.starting = false
	self.discard_settings = false
	self.changed_locale = false
	self.map_dirty = false
	self.old_font_scale = GGLabel.static.font_scale
	self.old_ref_h = GGLabel.static.ref_h

	self:resize()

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
		local decoded, data = pcall(love.image.newImageData, path)

		if decoded then
			local uploaded, image = pcall(G.newImage, data)

			if uploaded then
				self:set_background(image)
				local width, height = data:getDimensions()
				local _, _, window_w, window_h = self:get_background_viewport()
				local scale = math.max(window_w / width, window_h / height)
				local visible_w, visible_h = window_w / scale, window_h / scale
				local left, top = (width - visible_w) / 2, (height - visible_h) / 2
				local columns = math.min(32, math.ceil(visible_w))
				local rows = math.min(32, math.ceil(visible_h))
				local brightness, weight = 0, 0
				local hues = {}
				local dominant
				local strongest = 0

				for row = 1, rows do
					local y = math.floor(top + (row - 0.5) * visible_h / rows)

					for col = 1, columns do
						local x = math.floor(left + (col - 0.5) * visible_w / columns)
						local r, g, b, a = data:getPixel(x, y)
						local high, low = math.max(r, g, b), math.min(r, g, b)
						local chroma = high - low

						brightness = brightness + (0.2126 * r + 0.7152 * g + 0.0722 * b) * a
						weight = weight + a
						if chroma >= 0.08 and a > 0 then
							local hue = math.atan2(math.sqrt(3) * (g - b), 2 * r - g - b)
							local key = math.floor(hue * 6 / math.pi + 0.5) % 12
							local bucket = hues[key] or {
								r = 0,
								g = 0,
								b = 0,
								weight = 0
							}
							local score = chroma * a

							bucket.r = bucket.r + (r - low) * a
							bucket.g = bucket.g + (g - low) * a
							bucket.b = bucket.b + (b - low) * a
							bucket.weight = bucket.weight + score
							hues[key] = bucket
							if bucket.weight > strongest then
								strongest = bucket.weight
								dominant = bucket
							end
						end
					end
				end

				if weight > 0 then
					local light = brightness / weight >= 0.66
					local tint = strongest / weight >= 0.03 and {dominant.r / strongest, dominant.g / strongest, dominant.b / strongest} or {0.5, 0.5, 0.5}

					colors = {
						background = gray(light and 223 or 12),
						panel = gray(light and 233 or 23),
						surface = gray(light and 222 or 34),
						title = gray(light and 22 or 245),
						text = gray(light and 62 or 203),
						border = gray(light and 199 or 78),
						accent = mix_color(tint, light and 226 or 49, 0.23),
						nav_hover = gray(light and 211 or 48),
						card_hover = gray(light and 212 or 44),
						selected = gray(light and 217 or 45),
						selected_hover = gray(light and 206 or 54),
						selected_border = mix_color(tint, light and 89 or 155, 0.36),
						accent_text = mix_color(tint, light and 37 or 232, 0.17),
						well = gray(light and 215 or 17),
						muted = gray(light and 93 or 165),
						disabled_text = gray(light and 108 or 150),
						error = light and {150, 39, 32, 255} or {255, 150, 130, 255},
						star_text = light and {104, 65, 5, 255} or default_colors.star_text,
						progress = light and {146, 90, 12, 255} or default_colors.progress
					}
					colors.nav = colors.surface
					colors.divider = colors.border
					local outline = colors.selected_border
					colors.focus = {outline[1] / 255, outline[2] / 255, outline[3] / 255, 1}
				end
			end

			data:release()
			if uploaded then
				break
			end
		end
	end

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
	self._slot_overlay = nil
	GGLabel.static.font_scale = self.old_font_scale
	GGLabel.static.ref_h = self.old_ref_h
end

function screen:finish(restarting, discard_settings)
	local old = main.params
	local params = discard_settings and self.saved_settings or self.params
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
	local renderer_changed = params.renderer ~= old.renderer
	local cursor_changed = params.large_pointer ~= old.large_pointer or window_changed
	local slot_changed = index ~= storage.active_slot_idx
	local reload_map = self.map_dirty or slot_changed or window_changed or params.locale ~= old.locale
	local map, director, done_callback = self.map, self.director, self.done_callback

	if self.changed_locale then
		main:set_locale(params.locale)
	end

	for key, value in pairs(params) do
		old[key] = value
	end

	if restarting or renderer_changed then
		if self.plugin_manager then
			self.plugin_manager:_cancel_cover_load()
			self.plugin_manager.class.wait_for_cover_worker()
		end
		restart.tmp()
		return true
	end

	self:destroy()

	self.map, self.director, self.done_callback = nil, nil, nil

	if map then
		main.handler = director

		if window_changed then
			MU.apply_params(old, KR_GAME, KR_TARGET, KR_PLATFORM)
		elseif fps_changed then
			MU.apply_fps(old.fps, old.logic_hz)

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
		local page = self.page

		self.changed_locale = false

		main:set_locale(self.params.locale)
		self.window:destroy()

		self.window, self.plugin_manager, self.page = nil, nil, nil
		self.overlays, self.numeric_keyboard, self._config_confirm = nil, nil, nil
		self._slot_overlay = nil

		self:resize()
		self:build()
		self:show_page(page)
	end

	S:update(dt)
	self.window:update(dt)
	self.window.timer:update(dt)

	local view = self.overlays[self.page]
	local blocked = self._slot_overlay or (self._config_confirm and not self._config_confirm.hidden) or (self.numeric_keyboard and not self.numeric_keyboard.hidden) or (view and view.has_secondary_view and view:has_secondary_view()) or (self.page == "plugins" and self.plugin_manager:task_running())
	local enabled = not blocked and not self.quiz

	if self.launch_button.enabled ~= enabled then
		self.launch_button:set_enabled(enabled)
	end
	if self.quit_button.enabled ~= (not blocked) then
		self.quit_button:set_enabled(not blocked)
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
	local x, y, viewport_w, viewport_h = self:get_background_viewport()
	local iw, ih = self.background:getDimensions()
	local scale = math.max(viewport_w / iw, viewport_h / ih)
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
	if IS_ANDROID then
		G.push("all")
		G.intersectScissor(x, y, viewport_w, viewport_h)
	end
	G.draw(self.background, x + (viewport_w - iw * scale) / 2, y + (viewport_h - ih * scale) / 2, 0, scale, scale)
	if IS_ANDROID then
		G.pop()
	end

	G.setCanvas(target)
	G.clear(0, 0, 0, 0)
	self.window:draw()
	G.setCanvas()
	G.setBlendMode("alpha", "premultiplied")
	G.setColor(BACKGROUND_UI_OPACITY, BACKGROUND_UI_OPACITY, BACKGROUND_UI_OPACITY, BACKGROUND_UI_OPACITY)
	G.draw(canvas)
	G.pop()
end

function screen:filedropped(file)
	if self.page == "plugins" and not self._slot_overlay and not (self._config_confirm and not self._config_confirm.hidden) then
		self.plugin_manager:manual_install(file:getFilename())
	end
end

function screen:keypressed(key, isrepeat)
	if self._slot_overlay then
		if key == "escape" and not isrepeat then
			self:close_slot_overlay()
		elseif self.window.responder then
			self.window:keypressed(key, isrepeat)
		end
		return
	end

	if self._config_confirm and not self._config_confirm.hidden then
		if key == "escape" and not isrepeat then
			self._config_confirm._close()
		elseif not self.window:keypressed(key, isrepeat) and (key == "left" or key == "right") then
			local window = self.window

			window:focus_view(window:find_next_focus(self._config_confirm._panel, window.focused, key))
		end

		return
	end

	local view = self.overlays[self.page]
	local nav_item = not isrepeat and not self.window.responder and nav_items[tonumber(key)]
	if nav_item and not (view and view.has_secondary_view and view:has_secondary_view()) then
		self:request_page(nav_item[1])
		return
	end

	if self.page == "plugins" then
		if key == "escape" and not isrepeat then
			if view:has_secondary_view() or view:task_running() or self.window.responder then
				view:keypressed(key, isrepeat)
			else
				self:request_exit(self.runtime and "play" or "quit")
			end
		else
			view:keypressed(key, isrepeat)
		end
	elseif view then
		if key == "escape" and not isrepeat then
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
	elseif not self.window:keypressed(key, isrepeat) then
		if key == "return" and not isrepeat and self.page == "settings" then
			self:request_exit("play")
		elseif key == "left" or key == "right" or key == "up" or key == "down" then
			local window = self.window

			window:focus_view(window:find_next_focus(window, window.focused, key))
		end
	end
end

for _, event in ipairs({"keyreleased", "textinput", "mousepressed", "mousereleased", "wheelmoved", "touchpressed", "touchmoved", "touchreleased"}) do
	screen[event] = function(self, ...)
		self.window[event](self.window, ...)
	end
end

return screen
