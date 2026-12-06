local class = require("middleclass")
local V = require("lib.klua.vector")
local F = require("lib.klove.font_db")
local S = require("sound_db")
local components = require("dove_modules.gui.plugin_manager_components")
local G = love.graphics

require("klove.kui")
require("gg_views_custom")

local changelog_index = require("dove_modules.data.changelog_data")

local default_colors = {
	page = {26, 27, 30, 255},
	card = {37, 38, 43, 255},
	well = {30, 31, 35, 255},
	border = {55, 58, 64, 255},
	text = {242, 247, 252, 255},
	meta = {168, 172, 181, 255},
	accent = {116, 192, 252, 255},
	selected = {36, 67, 95, 255},
	hover = {49, 65, 82, 255},
	scroller = {80, 107, 133, 255}
}

local badges = {
	feat = {{35, 65, 55, 255}, {142, 219, 180, 255}},
	fix = {{32, 58, 81, 255}, default_colors.accent},
	balance = {{66, 53, 36, 255}, {234, 195, 133, 255}},
	perf = {{56, 45, 72, 255}, {202, 174, 232, 255}},
	chore = {default_colors.border, default_colors.meta}
}

local function label(parent, x, y, w, h, value, size, color, bold)
	local view = PluginLabel:new(V.v(w, h))

	view.pos = V.v(x, y)
	view.font_name = bold and "sans_bold" or "body"
	view.font_size = size
	view.text_align = "left"
	view.vertical_align = "middle"
	view.colors.text = color
	view.text = value
	view.propagate_on_click = true
	view.propagate_on_down = true
	view.propagate_on_up = true
	parent:add_child(view)

	return view
end

local function card(w, h, radius, background)
	local view = KView:new(V.v(w, h))

	view.colors.background = background
	view.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, w, h, radius, radius}
	}
	view.propagate_on_down = true
	view.propagate_on_up = true

	return view
end

local function list(parent, x, y, w, h, unit, colors)
	local view = KScrollList:new(V.v(w, h))

	view.pos = V.v(x, y)
	view:set_scroller_size(unit * 0.25, unit * 0.15)
	view.drag_scroll_threshold = unit * (IS_ANDROID and 0.85 or 0.3)
	view.scroll_amount = unit * 3
	view.colors.scroller_background = colors.border
	view.colors.scroller_foreground = colors.scroller
	parent:add_child(view)

	function view:_draw_children()
		local top = -self.scroll_origin_y
		local bottom = top + self.size.y

		for _, row in ipairs(self.children) do
			local y = row.pos.y

			if y >= bottom then
				break
			end

			if y + row.size.y > top then
				G.push()
				G.translate(row.pos.x, y)
				row:draw()
				G.pop()
			end
		end
	end

	return view
end

ChangelogView = class("ChangelogView", PopUpView)

function ChangelogView:initialize(sw, sh, theme)
	PopUpView.initialize(self, V.v(sw, sh))

	local colors = theme and {
		page = theme.panel,
		card = theme.surface,
		well = theme.well,
		border = theme.border,
		text = theme.title,
		meta = theme.text,
		accent = theme.accent_text,
		selected = theme.selected,
		hover = theme.card_hover,
		scroller = theme.selected_border
	} or default_colors
	self.palette = colors
	self.badges = badges
	if theme then
		local accent = theme.accent
		local light = theme.title[1] < theme.panel[1]
		self.badges = {}
		for kind, badge in pairs(badges) do
			local reference = badge[light and 2 or 1]
			local background = {(accent[1] + reference[1]) / 2, (accent[2] + reference[2]) / 2, (accent[3] + reference[3]) / 2, 255}
			self.badges[kind] = {background, theme.title}
		end
	end

	local unit = F:f("body", 13):getHeight()
	local inset = unit * 1.35
	local header = components.add_panel_header(self, _("CHANGELOG_UI_TITLE"), nil, theme)
	local top = header.size.y + inset
	local height = sh - top - inset
	local sidebar_w = math.min((sw - 2 * inset) * 0.3, unit * 20)

	self.unit = unit
	self.colors.background = colors.page

	if #changelog_index == 0 then
		label(self, inset, top, sw - 2 * inset, unit * 2, _("CHANGELOG_UI_EMPTY"), unit * 0.85, colors.meta)
		return
	end

	local versions = {}

	for index, version in ipairs(changelog_index) do
		local entries = require("dove_modules.data.changelog." .. version.file)
		local date = ""

		for _, entry in ipairs(entries) do
			date = entry.date > date and entry.date or date
		end

		local id = "v" .. version.id
		local range = index == 1 and id or id .. " → v" .. changelog_index[index - 1].id

		versions[index] = {
			id = id,
			range = range,
			date = date,
			entries = entries,
			index = index
		}
	end

	table.sort(versions, function(a, b)
		if a.date == b.date then
			return a.index < b.index
		end

		return a.date > b.date
	end)

	local sidebar = list(self, inset, top, sidebar_w, height, unit, colors)
	local detail_x = inset + sidebar_w + unit
	local detail_w = sw - detail_x - inset
	local detail = card(detail_w, height, unit * 0.75, colors.card)
	local pad = unit * 0.85
	local header_w = detail_w - 2 * pad
	local header_h = unit * 3.95

	detail.pos = V.v(detail_x, top)
	self:add_child(detail)

	self.version_title = label(detail, pad, pad, header_w, unit * 1.35, "", unit * 1.04, colors.accent, true)
	self.version_date = label(detail, pad, pad + unit * 1.5, header_w * 0.5, unit, "", unit * 0.72, colors.meta)
	self.version_count = label(detail, pad + header_w * 0.5, pad + unit * 1.5, header_w * 0.5, unit, "", unit * 0.72, colors.meta)
	self.version_count.text_align = "right"

	local divider = KView:new(V.v(header_w, unit * 0.07))

	divider.pos = V.v(pad, header_h - unit * 0.4)
	divider.colors.background = colors.border
	detail:add_child(divider)

	self.scroll_list = list(detail, pad, header_h, header_w, height - header_h - pad, unit, colors)

	local row_w = sidebar.scroller_rect.pos.x - unit * 0.25
	local row_h = unit * 3.25
	local row_pad = unit * 0.65
	local text_w = row_w - 2 * row_pad

	for _position, version in ipairs(versions) do
		local row = card(row_w, row_h, unit * 0.5, colors.card)
		local newest = version.index == 1
		local title_w = newest and text_w * 0.64 or text_w
		local title = label(row, row_pad, unit * 0.4, title_w, unit * 1.15, version.id, unit * 0.88, colors.text, true)

		title.fit_lines = 1
		row.size.y = row_h + unit * 0.35
		label(row, row_pad, unit * 1.75, text_w * 0.55, unit, version.date, unit * 0.72, colors.meta)

		local count = label(row, row_pad + text_w * 0.55, unit * 1.75, text_w * 0.45, unit, string.format(_("CHANGELOG_UI_COUNT"), #version.entries), unit * 0.72, colors.meta)
		count.text_align = "right"
		count.fit_lines = 1

		if newest then
			local latest = label(row, row_pad + title_w, unit * 0.4, text_w - title_w, unit * 1.15, _("CHANGELOG_UI_LATEST"), unit * 0.68, theme and colors.accent or badges.feat[2], true)

			latest.text_align = "right"
			latest.fit_lines = 1
		end

		version.row = row
		version.title = title

		row.on_enter = function()
			if self.selected ~= version then
				row.colors.background = colors.hover
			end
		end
		row.on_exit = function()
			row.colors.background = self.selected == version and colors.selected or colors.card
		end
		row.on_click = function(_row, button, _x, _y, _is_touch, moved)
			if button == 1 and not moved and self.selected ~= version then
				S:queue("GUIButtonCommon")
				self.selected.row.colors.background = colors.card
				self.selected.title.colors.text = colors.text
				self:_render_version(version)
			end
		end

		sidebar:add_row(row)
	end

	self:_render_version(versions[1])
end

function ChangelogView:_render_version(version)
	local colors = self.palette
	self.selected = version
	version.row.colors.background = colors.selected
	version.title.colors.text = colors.accent
	self.version_title.text = version.range
	self.version_date.text = version.date
	self.version_count.text = string.format(_("CHANGELOG_UI_COUNT"), #version.entries)

	local scroll = self.scroll_list

	scroll:clear_rows()
	scroll._target_y = nil

	local unit = self.unit
	local width = scroll.scroller_rect.pos.x - unit * 0.25
	local pad = unit * 0.68
	local text_w = width - 2 * pad
	local entries = {}

	for index, entry in ipairs(version.entries) do
		entries[index] = {
			index = index,
			entry = entry
		}
	end

	table.sort(entries, function(a, b)
		if a.entry.date == b.entry.date then
			return a.index < b.index
		end

		return a.entry.date > b.entry.date
	end)

	if #entries == 0 then
		local empty = card(width, unit * 2.4, unit * 0.5, colors.well)

		label(empty, pad, 0, text_w, empty.size.y, _("CHANGELOG_UI_EMPTY"), unit * 0.85, colors.meta)
		scroll:add_row(empty)
	end

	for _, item in ipairs(entries) do
		local entry = item.entry
		local prefix, message = entry.message:match("^([%a][%w_%-]*%b()!?):%s+(.+)$")

		if not prefix then
			prefix, message = entry.message:match("^([%a][%w_%-]*!?):%s+(.+)$")
		end

		local row = card(width, 0, unit * 0.5, colors.well)
		local body_x = pad

		if prefix then
			local kind = prefix:match("^[%a][%w_%-]*")
			local tint = self.badges[kind] or self.badges.chore
			local badge_size = unit * 0.69
			local scale = GGLabel.static.font_scale
			local badge_w = math.min(F:f("sans_bold", badge_size * scale):getWidth(prefix) / scale + pad, text_w * 0.35)
			local badge_h = unit * 1.25
			local pill = card(badge_w, badge_h, unit * 0.28, tint[1])

			pill.pos = V.v(pad, pad)
			row:add_child(pill)

			local badge = label(pill, pad / 4, 0, badge_w - pad / 2, badge_h, prefix, badge_size, tint[2], true)
			badge.text_align = "center"
			badge.fit_lines = 1
			body_x = pad + badge_w + unit * 0.45
		end

		local body = label(row, body_x, pad, width - pad - body_x, 0, message or entry.message, unit * 0.86, colors.text)

		body.line_height = 1.2

		local _, lines = body:get_wrap_lines()

		body.size.y = math.max(unit * 1.25, (1 + (lines - 1) * body.line_height) * body:get_font_height())

		local metadata_y = pad + body.size.y + unit * 0.3
		local metadata = label(row, pad, metadata_y, text_w, 0, entry.date .. "   " .. entry.author, unit * 0.72, colors.meta)

		metadata.text_align = "right"

		local _, metadata_lines = metadata:get_wrap_lines()

		metadata.size.y = metadata_lines * metadata:get_font_height()
		row.shape.args[5] = metadata_y + metadata.size.y + pad
		row.size.y = row.shape.args[5] + unit * 0.4
		scroll:add_row(row)
	end
end

return ChangelogView
