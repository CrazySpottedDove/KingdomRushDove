-- chunkname: @./all/game_editor_classes.lua
local log = require("lib.klua.log"):new("game_editor_classes")

log:set_level("debug")

local km = require("lib.klua.macros")

require("lib.klua.table")
require("klove.kui")

local class = require("middleclass")
local V = require("lib.klua.vector")
local utf8 = require("utf8")
local F = require("lib.klove.font_db")
local G = love.graphics

KE_CONST = {}
KE_CONST.PROP_OX = 0
KE_CONST.PROP_W = 180
KE_CONST.PROP_H = 20
KE_CONST.gap = math.floor(KE_CONST.PROP_H / 3)
KE_CONST.PROP_NUM_W = 160
KE_CONST.PROP_NUM_BTN_W = 18
KE_CONST.PROP_NUM_SEP = 2
KE_CONST.font_name = "sans"
KE_CONST.font_size = 12

local C = {
	bg = {18, 19, 22, 255},
	panel = {26, 27, 30, 255},
	surface = {37, 38, 43, 255},
	well = {20, 23, 28, 255},
	title = {242, 247, 252, 255},
	text = {193, 194, 197, 255},
	accent = {36, 96, 149, 255},
	hover = {58, 77, 98, 255},
	selected = {32, 49, 66, 255},
	blue = {156, 210, 255, 255},
	gold = {255, 196, 89, 255},
	danger = {132, 54, 62, 255},
	overlay = {0, 0, 0, 150}
}
KE_CONST.colors = C

local function draw_text(view)
	local x, y = G.transformPoint(0, 0)
	local right, bottom = G.transformPoint(view.size.x, view.size.y)
	local scale = (bottom - y) / view.size.y
	if view.selector then
		right = right - (bottom - y)
	end
	local font_size = math.max(KE_CONST.font_size * 5 / 6, view.font_size * scale)
	local font = F:f(view.font_name, font_size)
	local text = tostring(view.text)
	local width = font:getWidth(text)
	local offset = view.text_offset.x * scale
	local left = offset
	local mark, caret
	if view.text_align == "center" then
		local available = right - x - KE_CONST.font_size * scale / 2
		if width > available then
			font = F:f(view.font_name, math.max(KE_CONST.font_size * 2 / 3, font_size * available / width))
			width = font:getWidth(text)
		end
		left = (right - x - width) / 2
	elseif view.caret then
		local cursor = view.caret
		caret = font:getWidth(text:sub(1, cursor.index - 1))
		if cursor.mark ~= cursor.index then
			mark = font:getWidth(text:sub(1, cursor.mark - 1))
		end
		local available = right - x - offset * 2
		cursor.scroll = math.max(0, caret - available, math.min(cursor.scroll, caret, width - available))
		left = offset - cursor.scroll
		cursor.pos.x = view.pos.x + (left + caret) / scale
	end
	local top = (bottom - y - font:getHeight()) / 2 + view.text_offset.y * scale
	local color = view.colors.text
	local r, g, b, alpha = G.getColor()
	local clip = left < 0 or x + left + width > right
	local sx, sy, sw, sh
	if clip then
		sx, sy, sw, sh = G.getScissor()
		G.intersectScissor(x, y, right - x, bottom - y)
	end
	G.push()
	G.origin()
	if mark then
		G.setColor(C.accent[1] / 255, C.accent[2] / 255, C.accent[3] / 255, alpha)
		G.rectangle("fill", x + left + math.min(mark, caret), y, math.abs(mark - caret), bottom - y)
	end
	G.setColor(color[1] / 255, color[2] / 255, color[3] / 255, color[4] / 255 * alpha)
	G.print(text, font, math.floor(x + left + 0.5), math.floor(y + top + 0.5))
	G.setColor(r, g, b, alpha)
	G.pop()
	if clip then
		G.setScissor(sx, sy, sw, sh)
	end
end

KELabel = class("KELabel", KLabel)

function KELabel:initialize(size)
	KLabel.initialize(self, size)
	self.font_name = KE_CONST.font_name
	self.font_size = KE_CONST.font_size
	self.colors.text = C.text
end

function KELabel:_draw_self()
	KView._draw_self(self)
	draw_text(self)
	if self.selector then
		local half = self.size.y / 2
		local x = self.size.x - half
		local r, g, b, alpha = G.getColor()
		G.setColor(C.blue[1] / 255, C.blue[2] / 255, C.blue[3] / 255, alpha)
		G.line(x - half / 3, half * 0.8, x, half * 1.2, x + half / 3, half * 0.8)
		G.setColor(r, g, b, alpha)
	end
end

KEAction = class("KEAction", KButton)

function KEAction:initialize(size)
	KButton.initialize(self, size)
	self.font_name = KE_CONST.font_name
	self.font_size = KE_CONST.font_size
	self.colors.text = C.title
	self.colors.background = C.surface
end

function KEAction:_draw_self()
	local bg = self.pressed and C.selected or self.highlighted and not self.active and C.hover or self.colors.background
	local r, g, b, alpha = G.getColor()
	local radius = math.min(self.size.y / 5, KE_CONST.PROP_H / 3)
	G.setColor(bg[1] / 255, bg[2] / 255, bg[3] / 255, bg[4] / 255 * alpha)
	G.rectangle("fill", 0, 0, self.size.x, self.size.y, radius, radius)
	G.setColor(r, g, b, alpha)
	draw_text(self)
	if self.icon then
		local color = self.active and C.title or C.blue
		local size = self.size.x / 3
		G.push("all")
		G.translate((self.size.x - size) / 2, size / 2)
		G.scale(size / 12)
		G.setColor(color[1] / 255, color[2] / 255, color[3] / 255, alpha)
		G.setLineWidth(1)
		for _, stroke in ipairs(self.icon) do
			G.line(stroke)
		end
		G.pop()
	end
end

function KEAction:on_enter()
	self.highlighted = true
end

function KEAction:on_exit()
	self.highlighted = false
	self.pressed = false
end

function KEAction:on_down()
	self.pressed = true
	return self.propagate_on_down
end

function KEAction:on_up()
	self.pressed = false
	return self.propagate_on_up
end

KEDialogPanel = class("KEDialogPanel", KView)

function KEDialogPanel:initialize(sw, sh, pw, ph)
	KView.initialize(self, V.v(pw, ph))
	local scale = math.min((sw - KE_CONST.PROP_H) / pw, (sh - KE_CONST.PROP_H) / ph, math.max(1, sh / (KE_CONST.PROP_H * 48)))
	self.scale = V.v(scale, scale)
	self.anchor = V.v(pw / 2, ph / 2)
	self.pos = V.v(sw / 2, sh / 2)
	self.colors.background = C.panel
	local radius = KE_CONST.PROP_H / 2
	self.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, pw, ph, radius, radius}
	}
end

function KEDialogPanel:add_header(caption)
	local unit = KE_CONST.PROP_H
	local gap = unit / 2
	local title = KELabel:new(V.v(self.size.x - unit * 3, unit * 2))
	title.pos.x = gap
	title.text_align = "left"
	title.font_name = "sans_bold"
	title.font_size = KE_CONST.font_size + unit / 4
	title.colors.text = C.title
	title.text = caption
	self:add_child(title)
	local close = KEButton:new("×")
	close.size = V.v(unit, unit)
	close.pos = V.v(self.size.x - unit - gap, gap)
	function close.on_click()
		self.parent:hide()
	end
	self:add_child(close)
end

function KEDialogPanel:add_actions(actions)
	local unit = KE_CONST.PROP_H
	local gap = unit / 2
	local width = math.min(KE_CONST.PROP_W, (self.size.x - gap) / #actions - gap)
	for i, action in ipairs(actions) do
		local button = KEButton:new(action[1])
		button.size = V.v(width, unit + gap)
		button.pos = V.v(gap + (i - 1) * (width + gap), self.size.y - unit * 2 - gap / 2)
		button.on_click = action[2]
		button.colors.background = action[3] or C.surface
		self:add_child(button)
	end
end

local function focus_input(view, x)
	local cursor = view.cursor
	if view.is_focused then
		local label = view.lv
		local scale = label:get_input_rect().w / label.size.x
		local font = F:f(label.font_name, math.max(KE_CONST.font_size * 5 / 6, label.font_size * scale))
		local target = (x - label.pos.x - label.text_offset.x) * scale + cursor.scroll
		local text = tostring(label.text)
		local left = 0
		cursor.index = #text + 1
		for i, code in utf8.codes(text) do
			local width = font:getWidth(utf8.char(code))
			if target < left + width / 2 then
				cursor.index = i
				break
			end
			left = left + width
		end
		cursor.mark = cursor.index
		view.cursor_blink_time = 0
		return
	end
	local window = view:get_window()
	local prev = window.responder
	if prev and prev ~= view then
		prev:set_input_focused(false)
	end
	window:set_responder(view)
	view:set_input_focused(true)
	cursor.index = #tostring(view.lv.text) + 1
	cursor.mark = cursor.index
	cursor.scroll = 0
end

local function blur_input(view)
	local window = view:get_window()
	view:set_input_focused(false)
	if window.responder == view then
		window:set_responder()
	end
end

local function replace_selection(self, input)
	local cursor = self.cursor
	local first, last = math.min(cursor.index, cursor.mark), math.max(cursor.index, cursor.mark)
	local text = tostring(self.lv.text)
	local value = text:sub(1, first - 1) .. input .. text:sub(last)
	if self.editing_text then
		if not value:match("^%-?%d*%.?%d*$") then
			return true
		end
		self.editing_text = value
		self:update(0)
	else
		self:set_value(value)
	end
	cursor.index = first + #input
	cursor.mark = cursor.index
	self.cursor_blink_time = 0
	return true
end

local function input_keypressed(self, key)
	local text = tostring(self.lv.text)
	local cursor = self.cursor
	local index, mark = cursor.index, cursor.mark
	local ctrl = love.keyboard.isDown("lctrl", "rctrl", "lgui", "rgui")
	local shift = love.keyboard.isDown("lshift", "rshift")
	if ctrl and key == "a" then
		cursor.mark, cursor.index = 1, #text + 1
	elseif ctrl and (key == "c" or key == "x") then
		if index ~= mark then
			love.system.setClipboardText(text:sub(math.min(index, mark), math.max(index, mark) - 1))
			if key == "x" then
				return replace_selection(self, "")
			end
		end
	elseif ctrl and key == "v" then
		local input = love.system.getClipboardText():gsub("%c", "")
		if input ~= "" then
			return replace_selection(self, input)
		end
	elseif key == "home" or key == "end" or key == "left" or key == "right" then
		if key == "home" then
			cursor.index = 1
		elseif key == "end" then
			cursor.index = #text + 1
		elseif index ~= mark and not shift then
			cursor.index = key == "left" and math.min(index, mark) or math.max(index, mark)
		elseif key == "left" then
			cursor.index = utf8.offset(text, -1, index) or 1
		else
			cursor.index = utf8.offset(text, 2, index) or #text + 1
		end
		if not shift then
			cursor.mark = cursor.index
		end
	elseif key == "backspace" or key == "delete" then
		if index == mark then
			if key == "backspace" then
				cursor.mark = utf8.offset(text, -1, index) or 1
			else
				cursor.mark = utf8.offset(text, 2, index) or 1
			end
		end
		if cursor.index ~= cursor.mark then
			return replace_selection(self, "")
		end
	elseif key == "return" or key == "kpenter" or key == "escape" then
		if key == "escape" and self.editing_text then
			self.editing_text = tostring(self.value)
		end
		blur_input(self)
	else
		return false
	end
	self.cursor_blink_time = 0
	return true
end

KELayout = class("KELayout", KView)
KELayout.static.init_arg_names = {"style", "separation"}
KELayout.static.serialize_children = true

KELayout:append_serialize_keys("style")

function KELayout:initialize(style, separation)
	KView.initialize(self)

	self.style = style or "vertical"
	self.separation = separation or V.v(KE_CONST.gap, KE_CONST.gap)

	self:update_layout()
end

function KELayout:update_layout()
	local px, py = 0, 0
	local total_w, total_h = 0, 0

	for _, c in pairs(self.children) do
		c.pos.x = px
		c.pos.y = py
		total_w = math.max(total_w, px + c.size.x)
		total_h = math.max(total_h, py + c.size.y)

		if self.style == "vertical" then
			py = py + c.size.y + self.separation.y
		elseif self.style == "horizontal" then
			px = px + c.size.x + self.separation.x
		end
	end

	self.size = V.v(total_w, total_h)
end

KESep = class("KESep", KELabel)
KESep.static.init_arg_names = {"title"}
KESep.static.serialize_children = false

function KESep:initialize(title)
	KELabel.initialize(self, V.v(KE_CONST.PROP_W, KE_CONST.PROP_H))

	self.text = title
	self.text_align = "left"
	self.colors.text = C.blue
	self.font_name = KE_CONST.font_name
	self.font_size = KE_CONST.font_size
end

KENum = class("KENum", KView)
KENum.static.init_arg_names = {"style", "value", "step"}
KENum.static.serialize_children = false

function KENum:initialize(style, value, step)
	KView.initialize(self)

	self.value = tonumber(value) or 0
	self.editing_text = tostring(self.value)
	self.is_focused = false
	self.is_hovered = false
	self.cursor_blink_time = 0
	self.step = step or 1

	local w = KE_CONST.PROP_W

	if style == "half" then
		w = KE_CONST.PROP_W * 0.5 - KE_CONST.PROP_NUM_SEP * 0.5
	end

	local lv = KELabel:new(V.v(w, KE_CONST.PROP_H))

	lv.text = self.value
	lv.text_align = "left"
	lv.colors.background = C.well
	lv.font_name = KE_CONST.font_name
	lv.font_size = KE_CONST.font_size

	lv.text_offset.x = math.floor(KE_CONST.font_size / 3)
	self:add_child(lv)

	self.lv = lv

	local input_border = KView:new(V.v(lv.size.x + 2, lv.size.y + 2))
	input_border.pos = V.v(lv.pos.x - 1, lv.pos.y - 1)
	input_border.colors.background = C.blue
	input_border.shape = {
		name = "rectangle",
		args = {"line", 0, 0, input_border.size.x, input_border.size.y}
	}
	input_border.hidden = true
	input_border.propagate_on_click = true

	self:add_child(input_border)

	self.input_border = input_border

	local cursor = KView:new(V.v(2, lv.size.y - 6))
	cursor.pos = V.v(lv.pos.x + 4, lv.pos.y + 3)
	cursor.colors.background = C.blue
	cursor.hidden = true
	cursor.propagate_on_click = true

	self:add_child(cursor)

	self.cursor = cursor
	self.size = V.v(lv.size.x, KE_CONST.PROP_H)
	self:update_visual_state()
end

local function set_input_width(self, width)
	self.size.x = width
	self.lv.size.x = width
	self.input_border.size.x = width + 2
	self.input_border.shape.args[4] = width + 2
end

function KENum:update(dt)
	if self.is_focused then
		self.cursor_blink_time = self.cursor_blink_time + (dt or 1 / 60)
		self.cursor.hidden = math.floor(self.cursor_blink_time * 2) % 2 == 1
	else
		self.cursor.hidden = true
		self.editing_text = tostring(self.value)
	end

	if self.is_focused then
		self.lv.text = self.editing_text
	else
		local n = tonumber(self.value) or 0
		self.value = n
		self.lv.text = n % 1 == 0 and tostring(n) or string.format("%.2f", n)
	end

	self:update_visual_state()
end

function KENum:set_value(value, silent)
	self.value = tonumber(value) or 0

	self:update(0)

	if self.on_change and not silent then
		self:on_change()
	end
end

function KENum:update_visual_state()
	if self.is_focused then
		self.lv.colors.background = C.selected
		self.input_border.hidden = false
	elseif self.is_hovered then
		self.lv.colors.background = C.surface
		self.input_border.hidden = true
	else
		self.lv.colors.background = C.well
		self.input_border.hidden = true
	end
end

function KENum:set_input_focused(focused)
	self.is_focused = focused
	self.lv.caret = focused and self.cursor or nil
	self.cursor_blink_time = 0

	if focused then
		self.editing_text = tostring(self.value)
	else
		local value = tonumber(self.editing_text)
		if value and value ~= self.value then
			self:set_value(value)
			return
		end
	end

	self:update(0)
end

function KENum:on_click(button, x)
	focus_input(self, x)

	return true
end

function KENum:on_enter()
	self.is_hovered = true
	self:update_visual_state()
end

function KENum:on_exit()
	self.is_hovered = false
	self:update_visual_state()
end

KENum.on_textinput = replace_selection
KENum.on_keypressed = input_keypressed

KEEnum = class("KEEnum", KView)
KEEnum.static.init_arg_names = {"style", "list", "index"}
KEEnum.static.serialize_children = false

function KEEnum:initialize(style, list, index)
	KView.initialize(self)

	self.index = index
	self.list = list or {}
	self.is_focused = false
	self.is_hovered = false
	self.cursor_blink_time = 0
	self.editing_text = self.index and tostring(self.index) or ""

	local w = KE_CONST.PROP_W

	if style == "half" then
		w = KE_CONST.PROP_W * 0.5 - KE_CONST.PROP_NUM_SEP * 0.5
	end

	local lv = KELabel:new(V.v(w, KE_CONST.PROP_H))

	lv.text = self.value or ""
	lv.text_align = "left"
	lv.colors.background = C.well
	lv.font_name = KE_CONST.font_name
	lv.font_size = KE_CONST.font_size

	lv.text_offset.x = math.floor(KE_CONST.font_size / 3)
	self:add_child(lv)

	self.lv = lv

	local input_border = KView:new(V.v(lv.size.x + 2, lv.size.y + 2))
	input_border.pos = V.v(lv.pos.x - 1, lv.pos.y - 1)
	input_border.colors.background = C.blue
	input_border.shape = {
		name = "rectangle",
		args = {"line", 0, 0, input_border.size.x, input_border.size.y}
	}
	input_border.hidden = true
	input_border.propagate_on_click = true

	self:add_child(input_border)

	self.input_border = input_border

	local cursor = KView:new(V.v(2, lv.size.y - 6))
	cursor.pos = V.v(lv.pos.x + 4, lv.pos.y + 3)
	cursor.colors.background = C.blue
	cursor.hidden = true
	cursor.propagate_on_click = true

	self:add_child(cursor)

	self.cursor = cursor
	self.size = V.v(lv.size.x, KE_CONST.PROP_H)
	self:update_visual_state()
end

function KEEnum:update(dt)
	if self.is_focused then
		self.cursor_blink_time = self.cursor_blink_time + (dt or 1 / 60)
		self.cursor.hidden = math.floor(self.cursor_blink_time * 2) % 2 == 1
		self.lv.text = self.editing_text
	else
		self.cursor.hidden = true
		self.editing_text = self.index and tostring(self.index) or ""
		self.lv.text = string.format("%s", self.index and self.list[self.index] or "-")
	end

	self:update_visual_state()
end

function KEEnum:set_value(index, silent)
	if not index then
		self.index = nil
	elseif not self.index then
		if index > 0 then
			self.index = index
		elseif index < 0 then
			self.index = #self.list
		end
	elseif self.index and (index < 1 or index > #self.list) then
		self.index = nil
	else
		self.index = index
	end

	self:update(0)

	if self.on_change and not silent then
		self:on_change()
	end
end

function KEEnum:update_visual_state()
	if self.is_focused then
		self.lv.colors.background = C.selected
		self.input_border.hidden = false
	elseif self.is_hovered then
		self.lv.colors.background = C.surface
		self.input_border.hidden = true
	else
		self.lv.colors.background = C.well
		self.input_border.hidden = true
	end
end

function KEEnum:set_input_focused(focused)
	self.is_focused = focused
	self.lv.caret = focused and self.cursor or nil
	self.cursor_blink_time = 0
	self.editing_text = self.index and tostring(self.index) or ""
	self:update(0)
end

function KEEnum:on_click(button, x)
	focus_input(self, x)

	return true
end

function KEEnum:on_enter()
	self.is_hovered = true
	self:update_visual_state()
end

function KEEnum:on_exit()
	self.is_hovered = false
	self:update_visual_state()
end

function KEEnum:on_textinput(t)
	if not self.is_focused then
		return
	end

	if not string.match(t, "[%d%-]") then
		return true
	end

	self.editing_text = self.editing_text .. t

	local idx = tonumber(self.editing_text)

	if idx then
		self:set_value(idx)
	else
		self:update(0)
	end

	return true
end

function KEEnum:on_keypressed(key)
	if not self.is_focused then
		return
	end

	if key == "backspace" then
		local text = self.editing_text
		local byteoffset = utf8.offset(text, -1)

		if byteoffset then
			if byteoffset > 1 then
				self.editing_text = string.sub(text, 1, byteoffset - 1)
			else
				self.editing_text = ""
			end
		else
			self.editing_text = ""
		end

		local idx = tonumber(self.editing_text)

		if idx then
			self:set_value(idx)
		else
			self:update(0)
		end

		return true
	elseif key == "delete" then
		self.editing_text = ""
		self:update(0)
		return true
	elseif key == "return" or key == "escape" then
		blur_input(self)
		return true
	end
end

function KEEnum:get_value()
	return self.index and self.list[self.index] or nil
end

KEList = class("KEList", KScrollList)
KEList.static.serialize_children = false

function KEList:initialize(size)
	local unit = KE_CONST.PROP_H
	KScrollList.initialize(self, size)
	self.scroll_amount = unit * 2
	self.drag_scroll_threshold = unit / 4
	self:set_scroller_size(unit / 4, unit / 8)
	self.colors.background = C.well
	self.colors.scroller_background = C.panel
	self.colors.scroller_foreground = C.hover
end

function KEList:set_content_height(height)
	self._bottom_y = height
	self._target_y = nil
	self.scroll_origin_y = math.max(self.scroll_origin_y, math.min(0, self.size.y - height))
end

function KEList:add_row(row)
	row.propagate_on_down = true
	row.propagate_on_up = true
	KScrollList.add_row(self, row)
end

function KEList:reveal(row)
	local y = row.pos.y + self.scroll_origin_y
	if y < 0 or y + row.size.y > self.size.y then
		self._target_y = nil
		self:scroll_to_show_y(row.pos.y + row.size.y / 2)
	end
end

function KEList:clear_rows()
	KScrollList.clear_rows(self)
	self._target_y = nil
end

function KEList:_draw_children()
	local top = -self.scroll_origin_y
	local bottom = top + self.size.y
	for _, row in ipairs(self.children) do
		if not row.hidden and row.pos.y < bottom and row.pos.y + row.size.y > top then
			G.push()
			G.translate(row.pos.x, row.pos.y)
			row:draw()
			G.pop()
		end
	end
end

KEProp = class("KEProp", KView)
KEProp.static.init_arg_names = {"title", "value", "editable"}
KEProp.static.serialize_children = false

function KEProp:initialize(title, value, editable)
	KView.initialize(self)

	self.value = value or ""
	self.editable = editable
	self.is_focused = false
	self.is_hovered = false
	self.cursor_blink_time = 0
	self.prop_type = PT_STRING
	self.defer_change = false

	local h = 0
	local lt = KELabel:new(V.v(KE_CONST.PROP_W, KE_CONST.PROP_H))

	lt.text = title
	lt.text_align = "left"
	lt.pos = V.v(KE_CONST.PROP_OX, 0)
	lt.font_name = KE_CONST.font_name
	lt.font_size = KE_CONST.font_size

	self:add_child(lt)

	self.lt = lt
	h = h + lt.size.y

	local lv

	lv = KELabel:new(V.v(KE_CONST.PROP_W, KE_CONST.PROP_H))
	lv.text = value or ""
	lv.text_align = "left"
	lv.font_name = KE_CONST.font_name
	lv.font_size = KE_CONST.font_size
	lv.pos = V.v(KE_CONST.PROP_OX, KE_CONST.PROP_H)
	lv.colors.background = C.well

	lv.text_offset.x = math.floor(KE_CONST.font_size / 3)
	self:add_child(lv)

	self.lv = lv

	local input_border = KView:new(V.v(lv.size.x + 2, lv.size.y + 2))
	input_border.pos = V.v(lv.pos.x - 1, lv.pos.y - 1)
	input_border.colors.background = C.blue
	input_border.shape = {
		name = "rectangle",
		args = {"line", 0, 0, input_border.size.x, input_border.size.y}
	}
	input_border.hidden = true
	input_border.propagate_on_click = true

	self:add_child(input_border)

	self.input_border = input_border

	local cursor = KView:new(V.v(2, lv.size.y - 6))
	cursor.pos = V.v(lv.pos.x + 4, lv.pos.y + 3)
	cursor.colors.background = C.blue
	cursor.hidden = true
	cursor.propagate_on_click = true

	self:add_child(cursor)

	self.cursor = cursor
	h = h + lv.size.y
	self.size = V.v(lt.size.x, h)
	self:update_visual_state()
end

function KEProp:get_input_rect()
	local rect = self.lv:get_input_rect()
	local parent = self.parent
	while parent do
		if parent.scroll_origin_y ~= 0 then
			local _, top = parent:view_to_screen(0, 0)
			local _, origin = parent:view_to_screen(0, parent.scroll_origin_y)
			rect.y = rect.y + origin - top
		end
		parent = parent.parent
	end
	return rect
end

function KEProp:set_width(width)
	self.lt.size.x = width
	set_input_width(self, width)
end

function KEProp:update(dt)
	if self.is_focused then
		self.cursor_blink_time = self.cursor_blink_time + dt
		self.cursor.hidden = math.floor(self.cursor_blink_time * 2) % 2 == 1
	else
		self.cursor.hidden = true
	end

end

function KEProp:set_value(value, silent)
	self.value = value
	self.lv.text = value

	self:update(0)
	self:update_visual_state()

	if self.on_change and not silent and not (self.defer_change and self.is_focused) then
		self:on_change()
	end
end

function KEProp:update_visual_state()
	if not self.editable and not self.lv.selector then
		self.input_border.hidden = true
		self.cursor.hidden = true
		return
	end

	if self.is_focused then
		self.lv.colors.background = C.selected
		self.input_border.hidden = false
	elseif self.is_hovered then
		self.lv.colors.background = C.surface
		self.input_border.hidden = true
	else
		self.lv.colors.background = C.well
		self.input_border.hidden = true
	end
end

function KEProp:set_input_focused(focused)
	local was_focused = self.is_focused
	self.is_focused = focused
	self.lv.caret = focused and self.cursor or nil
	self.cursor_blink_time = 0
	self:update_visual_state()
	self:update(0)

	if was_focused and not focused and self.defer_change and self.on_change then
		self:on_change()
	end
end

function KEProp:on_click(button, x)
	if not self.editable then
		return
	end

	focus_input(self, x)

	return true
end

function KEProp:on_enter()
	self.is_hovered = true
	self:update_visual_state()
end

function KEProp:on_exit()
	self.is_hovered = false
	self:update_visual_state()
end

KEProp.on_textinput = replace_selection
KEProp.on_keypressed = input_keypressed

KEPropNum = class("KEPropNum", KView)
KEPropNum.static.init_arg_names = {"title", "value", "step"}
KEPropNum.static.serialize_children = false

function KEPropNum:initialize(title, value, step)
	KView.initialize(self)

	self.value = value
	self.prop_type = PT_NUMBER

	local h = 0
	local lt = KELabel:new(V.v(KE_CONST.PROP_W, KE_CONST.PROP_H))

	lt.text = title
	lt.text_align = "left"
	lt.font_name = KE_CONST.font_name
	lt.font_size = KE_CONST.font_size
	lt.pos = V.v(KE_CONST.PROP_OX, 0)

	self:add_child(lt)

	self.lt = lt
	h = h + lt.size.y

	local lv = KENum:new("full", value, step)

	lv.pos = V.v(KE_CONST.PROP_OX, KE_CONST.PROP_H)

	function lv.on_change(this)
		self:update(0)

		if self.on_change then
			self:on_change()
		end
	end

	self.lv = lv

	self:add_child(lv)

	h = h + lv.size.y
	self.size = V.v(lt.size.x, h)
end

function KEPropNum:set_width(width)
	self.size.x = width
	self.lt.size.x = width
	set_input_width(self.lv, width)
end

function KEPropNum:update(dt)
	self.value = self.lv.value
end

function KEPropNum:set_value(value, silent)
	self.lv:set_value(value, true)
	self:update(0)

	if self.on_change and not silent then
		self:on_change()
	end
end

KEPropCoords = class("KEPropCoords", KView)
KEPropCoords.static.init_arg_names = {"title", "value", "step"}
KEPropCoords.static.serialize_children = false

function KEPropCoords:initialize(title, value, step)
	KView.initialize(self)

	step = step or 1
	value = value or V.v(0, 0)
	self.prop_type = PT_COORDS

	local h = 0
	local lt = KELabel:new(V.v(KE_CONST.PROP_W, KE_CONST.PROP_H))

	lt.text = title
	lt.text_align = "left"
	lt.pos = V.v(KE_CONST.PROP_OX, 0)
	lt.font_name = KE_CONST.font_name
	lt.font_size = KE_CONST.font_size

	self:add_child(lt)

	self.lt = lt
	h = h + lt.size.y

	local lv1 = KENum:new("half", value.x, step)

	lv1.pos = V.v(KE_CONST.PROP_OX, KE_CONST.PROP_H)
	self.lv1 = lv1

	self:add_child(lv1)

	local lv2 = KENum:new("half", value.y, step)

	lv2.pos = V.v(lv1.pos.x + lv1.size.x + KE_CONST.PROP_NUM_SEP, KE_CONST.PROP_H)
	self.lv2 = lv2

	self:add_child(lv2)

	function lv1.on_change(this)
		self:update(0)

		if self.on_change then
			self:on_change()
		end
	end

	lv2.on_change = lv1.on_change
	h = h + lv1.size.y
	self.size = V.v(lt.size.x, h)
end

function KEPropCoords:update(dt)
	self.value = V.v(self.lv1.value, self.lv2.value)
end

function KEPropCoords:set_value(value, silent)
	self.lv1:set_value(value.x, true)
	self.lv2:set_value(value.y, true)
	self:update(0)

	if self.on_change and not silent then
		self:on_change()
	end
end

KEButton = class("KEButton", KEAction)
KEButton.static.init_arg_names = {"title"}

function KEButton:initialize(title)
	KEAction.initialize(self, V.v(KE_CONST.PROP_W, KE_CONST.PROP_H))
	self.text = title
end

function KEButton:activate()
	self.active = true
	self.colors.background = C.accent
end

function KEButton:deactivate()
	self.active = false
	self.colors.background = C.surface
end

KEPropBool = class("KEPropBool", KEButton)
KEPropBool.static.init_arg_names = {"title", "value", "inactive_title"}

function KEPropBool:initialize(title, value, inactive_title)
	KEButton.initialize(self, title)

	self.value = value
	self.active_title = title
	self.inactive_title = inactive_title

	self:update(0)
end

function KEPropBool:update(dt)
	if self.value ~= self.active then
		if self.value then
			self:activate()

			self.text = self.active_title
		else
			self:deactivate()

			self.text = self.inactive_title or self.active_title
		end
	end

	KEButton.update(self, dt)
end

function KEPropBool:set_value(value, silent)
	self.active = "force update"
	self.value = value

	self:update(0)

	if self.on_change and not silent then
		self:on_change()
	end
end

function KEPropBool:on_click(btn, x, y)
	self:set_value(not self.value)
end

KEPicker = class("KEPicker", KView)

function KEPicker:on_click(btn, x, y)
	if self.gui.placement then
		local place = self.gui.placement.place
		self.gui:set_placement()
		if btn == 1 then
			place(self.gui, x, y)
		end
	elseif self.tracking == btn then
		self:drag_to(x, y)
	end
end

function KEPicker:on_down(btn, x, y)
	self.tracking = btn
	self.start_x, self.start_y = x, y
	self.gui:down_tool(btn, x, y)
end

function KEPicker:drag_to(x, y)
	local threshold = self.gui.window.drag_threshold
	self.dragging = self.dragging or math.abs(x - self.start_x) > threshold or math.abs(y - self.start_y) > threshold
	if self.dragging and (x ~= self.last_x or y ~= self.last_y) then
		self.gui:move_tool(x, y, self.tracking)
		self.last_x, self.last_y = x, y
	end
end

function KEPicker:update(dt)
	local gui = self.gui
	local x, y = love.mouse.getPosition()
	if gui.editor._view_panning or gui:pointer_over_gui(x, y) then
		gui.editor.tool_pointer.tool = nil
	elseif self.tracking and love.mouse.isDown(self.tracking) then
		self:drag_to(x, y)
	elseif gui.active_tool == "grid" then
		gui:move_tool(x, y)
	end
end

KEPointerPos = class("KEPointerPos", KView)
KEPointerPos.static.serialize_children = false

function KEPointerPos:initialize(size)
	KView.initialize(self, size)

	local lt = KELabel:new(V.v(KE_CONST.PROP_W, KE_CONST.PROP_H))

	lt.text = ""
	lt.text_align = "left"
	lt.pos = V.v(KE_CONST.PROP_OX, 0)
	lt.font_name = KE_CONST.font_name
	lt.font_size = KE_CONST.font_size

	self:add_child(lt)

	self.lt = lt
	self.size = V.v(lt.size.x, lt.size.y)
end

KECellInfo = class("KECellInfo", KView)
KECellInfo.static.serialize_children = false

function KECellInfo:initialize(size)
	KView.initialize(self, size)

	local left_w = KE_CONST.PROP_W * 3 / 10
	local right_w = KE_CONST.PROP_W - left_w
	local lt = KELabel:new(V.v(left_w, KE_CONST.PROP_H))

	lt.text = ""
	lt.text_align = "left"
	lt.pos = V.v(KE_CONST.PROP_OX, 0)
	lt.font_name = KE_CONST.font_name
	lt.font_size = KE_CONST.font_size

	self:add_child(lt)

	self.lt = lt

	local gt = KELabel:new(V.v(right_w, KE_CONST.PROP_H))

	gt.text = ""
	gt.text_align = "center"
	gt.pos = V.v(KE_CONST.PROP_OX + left_w, 0)
	gt.font_name = KE_CONST.font_name
	gt.font_size = KE_CONST.font_size

	self:add_child(gt)

	self.gt = gt
	self.size = V.v(KE_CONST.PROP_W, KE_CONST.PROP_H)
end
