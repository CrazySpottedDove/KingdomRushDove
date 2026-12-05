local class = require("middleclass")
local V = require("lib.klua.vector")
local F = require("lib.klove.font_db")
local S = require("sound_db")

require("klove.kui")
require("gg_views_custom")

local changelog_index = require("dove_modules.data.changelog_data")

local _loaded_versions = {}

local function safe_tostring(s)
	if s == nil then
		return ""
	end
	return tostring(s)
end

local function load_entries(file_key)
	if _loaded_versions[file_key] then
		return _loaded_versions[file_key]
	end
	local ok, data = pcall(require, "dove_modules.data.changelog." .. file_key)
	if ok and type(data) == "table" then
		_loaded_versions[file_key] = data
		return data
	end
	return {}
end

ChangelogView = class("ChangelogView", PopUpView)

function ChangelogView:initialize(sw, sh)
	PopUpView.initialize(self, V.v(sw, sh))

	local rs = GGLabel.static.ref_h / REF_H
	local unit = F:f("sans", 13 * rs):getHeight()
	local gap = unit / 2
	local inset = unit
	local panel_w, panel_h = sw, sh

	self._panel_w = panel_w
	self._panel_h = panel_h
	self._ver_idx = 1

	local panel = KView:new(V.v(panel_w, panel_h))

	panel.colors.background = {26, 27, 30, 255}

	self.panel = panel
	self:add_child(panel)

	local title_h = unit * 2.4
	local title = PluginLabel:new(V.v(panel_w - 2 * inset, title_h))

	title.pos = V.v(inset, inset)
	title.font_name = "sans_bold"
	title.font_size = unit * 1.12
	title.text_align = "left"
	title.vertical_align = "middle"
	title.fit_lines = 1
	title.fit_size = true
	title.colors.text = {242, 247, 252, 255}
	title.text = _("CHANGELOG_UI_TITLE")

	panel:add_child(title)

	local divider = KView:new(V.v(panel_w - 2 * inset, rs))

	divider.pos = V.v(inset, inset + title_h)
	divider.colors.background = {55, 58, 64, 255}

	panel:add_child(divider)

	if #changelog_index == 0 then
		local empty_lbl = PluginLabel:new(V.v(panel_w - 2 * inset, unit * 3))

		empty_lbl.pos = V.v(inset, inset + title_h + unit * 2)
		empty_lbl.font_name = "body"
		empty_lbl.font_size = unit * 0.9
		empty_lbl.text_align = "center"
		empty_lbl.vertical_align = "middle"
		empty_lbl.colors.text = {140, 143, 150, 255}
		empty_lbl.text = _("CHANGELOG_UI_EMPTY")

		panel:add_child(empty_lbl)

		return
	end

	self:_build_ui(rs, unit, gap, inset, panel_w, panel_h, title_h)
	self:_render_version()
end

function ChangelogView:_build_ui(rs, unit, gap, inset, panel_w, panel_h, title_h)
	local btn_h = unit * 1.85
	local btn_w = unit * 6
	local nav_y = inset + title_h + gap

	local prev_btn = PluginActionButton:new(_("CHANGELOG_UI_PREV_VERSION"), V.v(btn_w, btn_h))

	prev_btn.pos = V.v(inset, nav_y)
	prev_btn._label.font_name = "sans"
	prev_btn.default_background = {37, 38, 43, 255}
	prev_btn.hover_background = {58, 77, 98, 255}
	prev_btn.foreground = {193, 194, 197, 255}
	prev_btn.border_color = {55, 58, 64, 255}
	prev_btn:_refresh()
	self.panel:add_child(prev_btn)

	prev_btn.on_press = function()
		S:queue("GUIButtonCommon")

		if self._ver_idx < #changelog_index then
			self._ver_idx = self._ver_idx + 1
			self:_render_version()
		end
	end

	self._prev_btn = prev_btn

	local next_btn = PluginActionButton:new(_("CHANGELOG_UI_NEXT_VERSION"), V.v(btn_w, btn_h))

	next_btn.pos = V.v(panel_w - inset - btn_w, nav_y)
	next_btn._label.font_name = "sans"
	next_btn.default_background = {37, 38, 43, 255}
	next_btn.hover_background = {58, 77, 98, 255}
	next_btn.foreground = {193, 194, 197, 255}
	next_btn.border_color = {55, 58, 64, 255}
	next_btn:_refresh()
	self.panel:add_child(next_btn)

	next_btn.on_press = function()
		S:queue("GUIButtonCommon")

		if self._ver_idx > 1 then
			self._ver_idx = self._ver_idx - 1
			self:_render_version()
		end
	end

	self._next_btn = next_btn

	local pick_w = unit * 4
	local center_left = inset + btn_w + gap
	local pick_x = panel_w - inset - btn_w - gap - pick_w
	local ver_w = math.max(1, pick_x - gap - center_left)

	local ver_lbl = PluginLabel:new(V.v(ver_w, btn_h))

	ver_lbl.pos = V.v(center_left, nav_y)
	ver_lbl.font_name = "sans_bold"
	ver_lbl.font_size = unit * 0.95
	ver_lbl.text_align = "center"
	ver_lbl.vertical_align = "middle"
	ver_lbl.colors.text = {116, 192, 252, 255}
	ver_lbl.fit_lines = 1
	ver_lbl.fit_size = true

	self.panel:add_child(ver_lbl)

	self._ver_lbl = ver_lbl

	local pick_btn = PluginActionButton:new(_("Select"), V.v(pick_w, btn_h))

	pick_btn.pos = V.v(pick_x, nav_y)
	pick_btn._label.font_name = "sans"
	pick_btn.default_background = {37, 38, 43, 255}
	pick_btn.hover_background = {58, 77, 98, 255}
	pick_btn.foreground = {193, 194, 197, 255}
	pick_btn.border_color = {55, 58, 64, 255}
	pick_btn:_refresh()
	self.panel:add_child(pick_btn)

	pick_btn.on_press = function()
		S:queue("GUIButtonCommon")
		self:_show_version_picker()
	end

	local list_top = nav_y + btn_h + gap
	local scroll_h = math.max(1, panel_h - list_top - inset)

	self.scroll_list = KScrollList:new(V.v(panel_w - 2 * inset, scroll_h))

	self.scroll_list.pos = V.v(inset, list_top)
	self.scroll_list.drag_scroll_threshold = IS_TOUCH_UI and 20 or 6
	self.scroll_list.scroll_amount = 60
	self.scroll_list.colors.scroller_background = {37, 38, 43, 255}
	self.scroll_list.colors.scroller_foreground = {68, 94, 121, 255}
	self.scroll_list.scroller_width = 12
	self.panel:add_child(self.scroll_list)
end

function ChangelogView:_render_version()
	local rs = GGLabel.static.ref_h / REF_H
	local unit = F:f("sans", 13 * rs):getHeight()
	local ver_info = changelog_index[self._ver_idx]

	if not ver_info then
		return
	end

	if self._ver_idx == 1 then
		self._ver_lbl.text = "v" .. safe_tostring(ver_info.id)
	else
		local newer_id = changelog_index[self._ver_idx - 1].id

		self._ver_lbl.text = "v" .. safe_tostring(ver_info.id) .. " → v" .. safe_tostring(newer_id)
	end

	self._prev_btn:set_enabled(self._ver_idx < #changelog_index)
	self._next_btn:set_enabled(self._ver_idx > 1)

	self.scroll_list:clear_rows()

	local entries = load_entries(ver_info.file)
	local row_w = self.scroll_list.size.x - self.scroll_list.scroller_width - 2 * self.scroll_list.scroller_margin - 4
	local row_h = unit * 1.7
	local pad = unit * 0.8
	local date_w = unit * 5
	local author_w = unit * 6
	local msg_w = math.max(1, row_w - pad * 2 - date_w - author_w - unit)

	local sep = KView:new(V.v(row_w, 1))

	sep.colors.background = {55, 58, 64, 255}
	self.scroll_list:add_row(sep)

	for i = 1, #entries do
		local entry = entries[i]

		if entry then
			local row = KView:new(V.v(row_w, row_h))

			row.propagate_on_down = true
			row.propagate_on_up = true
			row.propagate_on_touch_down = true
			row.propagate_on_touch_up = true
			row.propagate_on_touch_move = true

			if i % 2 == 0 then
				row.colors.background = {28, 29, 33, 255}
			end

			local date_lbl = PluginLabel:new(V.v(date_w, row_h))

			date_lbl.pos = V.v(pad, 0)
			date_lbl.font_name = "body"
			date_lbl.font_size = unit * 0.78
			date_lbl.text_align = "left"
			date_lbl.vertical_align = "middle"
			date_lbl.colors.text = {140, 143, 150, 255}
			date_lbl.text = safe_tostring(entry.date or "")
			date_lbl.fit_lines = 1
			row:add_child(date_lbl)

			local msg_lbl = PluginLabel:new(V.v(msg_w, row_h))

			msg_lbl.pos = V.v(pad + date_w, 0)
			msg_lbl.font_name = "body"
			msg_lbl.font_size = unit * 0.85
			msg_lbl.text_align = "left"
			msg_lbl.vertical_align = "middle"
			msg_lbl.colors.text = {193, 194, 197, 255}
			msg_lbl.text = safe_tostring(entry.message or "")
			msg_lbl.fit_lines = 1
			row:add_child(msg_lbl)

			local author_lbl = PluginLabel:new(V.v(author_w, row_h))

			author_lbl.pos = V.v(row_w - pad - author_w, 0)
			author_lbl.font_name = "body"
			author_lbl.font_size = unit * 0.78
			author_lbl.text_align = "right"
			author_lbl.vertical_align = "middle"
			author_lbl.colors.text = {140, 143, 150, 255}
			author_lbl.text = safe_tostring(entry.author or "")
			author_lbl.fit_lines = 1
			row:add_child(author_lbl)

			self.scroll_list:add_row(row)
		end
	end
end

function ChangelogView:_show_version_picker()
	local rs = GGLabel.static.ref_h / REF_H
	local unit = F:f("sans", 13 * rs):getHeight()
	local gap = unit / 2
	local panel_w, panel_h = self._panel_w, self._panel_h
	local picker_w = math.min(panel_w - unit * 4, unit * 34)
	local picker_h = math.min(panel_h - unit * 4, unit * 30)
	local picker = KView:new(V.v(picker_w, picker_h))

	self._picker = picker

	picker.colors.background = {18, 19, 22, 245}
	picker.anchor = V.v(picker_w / 2, picker_h / 2)
	picker.pos = V.v(panel_w / 2, panel_h / 2)
	picker.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, picker_w, picker_h, 10, 10}
	}
	self.panel:add_child(picker)

	local title = PluginLabel:new(V.v(picker_w - 2 * gap, unit * 2))

	title.pos = V.v(gap, gap)
	title.font_name = "sans_bold"
	title.font_size = unit * 1.05
	title.text_align = "left"
	title.vertical_align = "middle"
	title.colors.text = {242, 247, 252, 255}
	title.text = _("CHANGELOG_UI_PICK_VERSION")
	picker:add_child(title)

	local close_btn = PluginActionButton:new(_("UPDATER_UI_CANCEL_BTN"), V.v(unit * 4, unit * 1.6))

	close_btn.pos = V.v(picker_w - gap - unit * 4, gap + unit * 0.2)
	close_btn._label.font_name = "sans"
	close_btn.default_background = {37, 38, 43, 255}
	close_btn.hover_background = {58, 77, 98, 255}
	close_btn.foreground = {193, 194, 197, 255}
	close_btn.border_color = {55, 58, 64, 255}
	close_btn:_refresh()
	picker:add_child(close_btn)

	close_btn.on_press = function()
		S:queue("GUIButtonCommon")

		if picker.parent then
			picker.parent:remove_child(picker)
		end

		if self._picker == picker then
			self._picker = nil
		end
	end

	local list = KScrollList:new(V.v(picker_w - 2 * gap, picker_h - unit * 4 - gap))

	list.pos = V.v(gap, unit * 3 + gap)
	list.drag_scroll_threshold = IS_TOUCH_UI and 20 or 6
	list.scroll_amount = unit * 2
	list.colors.scroller_background = {37, 38, 43, 255}
	list.colors.scroller_foreground = {68, 94, 121, 255}
	list.scroller_width = 10
	picker:add_child(list)

	local row_h = unit * 1.9
	local row_w = list.size.x - list.scroller_width - 2 * list.scroller_margin - 4

	for idx, ver_info in ipairs(changelog_index) do
		local selected = idx == self._ver_idx
		local row = KView:new(V.v(row_w, row_h))

		row.colors.background = selected and {36, 96, 149, 255} or {26, 27, 30, 255}
		row.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, row_w, row_h, 6, 6}
		}
		row.propagate_on_down = true
		row.propagate_on_up = true
		row.propagate_on_touch_down = true
		row.propagate_on_touch_up = true
		row.propagate_on_touch_move = true

		local lbl = PluginLabel:new(V.v(row_w - gap * 2, row_h))

		lbl.pos = V.v(gap, 0)
		lbl.font_name = "body"
		lbl.font_size = unit * 0.82
		lbl.text_align = "left"
		lbl.vertical_align = "middle"
		lbl.colors.text = selected and {244, 249, 255, 255} or {193, 194, 197, 255}
		lbl.fit_lines = 1

		if idx == 1 then
			lbl.text = string.format(_("CHANGELOG_UI_VERSION_ENTRY_NEWEST"), safe_tostring(ver_info.id), ver_info.count or 0)
		else
			local newer_id = changelog_index[idx - 1].id

			lbl.text = string.format(_("CHANGELOG_UI_VERSION_ENTRY_RANGE"), safe_tostring(ver_info.id), safe_tostring(newer_id), ver_info.count or 0)
		end

		row:add_child(lbl)

		row.on_enter = function(this)
			if not selected then
				this.colors.background = {58, 77, 98, 255}
			end
		end

		row.on_exit = function(this)
			this.colors.background = selected and {36, 96, 149, 255} or {26, 27, 30, 255}
		end

		row.on_click = function()
			S:queue("GUIButtonCommon")
			self._ver_idx = idx

			if picker.parent then
				picker.parent:remove_child(picker)
			end

			if self._picker == picker then
				self._picker = nil
			end

			self:_render_version()
		end

		list:add_row(row)
	end

	picker:order_to_front()
end

function ChangelogView:has_secondary_view()
	return self._picker ~= nil
end

function ChangelogView:keypressed(key)
	if key == "escape" and self._picker then
		if self._picker.parent then
			self._picker.parent:remove_child(self._picker)
		end

		self._picker = nil

		return true
	end

	return false
end

return ChangelogView
