local log = require("lib.klua.log"):new("EditablePanelView")
local class = require("middleclass")
local V = require("lib.klua.vector")
local GU = require("gui_utils")
local F = require("lib.klove.font_db")
local utf8 = require("utf8")
local i18n = require("i18n")
local components = require("dove_modules.gui.plugin_manager_components")

require("lib.klua.table")
require("klove.kui")
require("gg_views_custom")

local v = V.v
local G = love.graphics
local FONT_SIZE_SCALE = IS_ANDROID and 1 or 0.85

local function localized_text(text)
	if type(text) == "string" then
		return text
	end

	local language = i18n.current_locale
	if not text[language] then
		language = i18n.default_locale
		if not text[language] then
			language = next(text)
			for locale in pairs(text) do
				if locale < language then
					language = locale
				end
			end
		end
	end

	return text[language]
end

local function add_description(parent, text, x, y, width, font_size, theme)
	local description = GGLabel:new(v(width, 0))
	description.pos = v(x, y)
	description.font_name = "body"
	description.font_size = font_size
	description.text = text
	description.text_align = "left"
	description.vertical_align = "top"
	description.line_height = 1
	description.colors.text = theme and theme.text or {171, 180, 193, 255}
	description.propagate_on_click = true
	description.propagate_on_down = true
	description.propagate_on_up = true
	description.propagate_on_touch_down = true
	description.propagate_on_touch_up = true
	description.propagate_on_touch_move = true

	local _, lines = description:get_wrap_lines()
	description.size.y = math.ceil(description:get_font_height() * lines)
	description.text_size.y = description.size.y
	parent:add_child(description)

	return y + description.size.y
end

local function add_heading(parent, text, x, y, width, height, font_size, color)
	local label = GGLabel:new(v(width, height))
	label.pos = v(x, y)
	label.font_name = "body"
	label.font_size = font_size
	label.text = text
	label.text_align = "left"
	label.vertical_align = "middle"
	label.fit_lines = 1
	label.fit_size = true
	label.colors.text = color
	label.propagate_on_down = true
	label.propagate_on_up = true
	label.propagate_on_touch_down = true
	label.propagate_on_touch_up = true
	label.propagate_on_touch_move = true
	parent:add_child(label)
end

local ChoiceStrip = class("ChoiceStrip", components.ButtonStrip)

function ChoiceStrip:initialize(width, button_h, gap, choices, value, on_change, font_size, theme)
	local active_background = theme and theme.accent or {36, 96, 149, 255}
	local idle_background = theme and theme.surface or nil
	local idle_hover = theme and theme.nav_hover
	local title = theme and theme.title
	local accent_hover = {}
	for i = 1, 3 do
		accent_hover[i] = math.floor(active_background[i] + ((title and title[i] or 255) - active_background[i]) * 0.12 + 0.5)
	end
	accent_hover[4] = active_background[4]
	local choice_font_size = font_size * 0.9
	local function select_button(button)
		self.active = button
		button.default_background = active_background
		button.hover_background = accent_hover
		button:_refresh()
	end

	components.ButtonStrip.initialize(self, width, button_h, gap, choices, "label", gap * 4, function(button, choice)
		button._label.font_size = choice_font_size
		button.foreground = title
		button.on_press = function(view)
			if self.active ~= view then
				self.active.default_background = idle_background
				self.active.hover_background = idle_hover
				self.active:_refresh()
				select_button(view)
				self:reveal(view)
				on_change(choice.value, view)
			end
		end
		if choice.value == value then
			select_button(button)
		elseif theme then
			button:_refresh()
		end
	end, choice_font_size, theme)
	self:reveal(self.active)
end

local FORCE_NUMERIC_KEYBOARD = false

for _, value in pairs(arg or {}) do
	if value == "-numeric_keyboard_test" then
		FORCE_NUMERIC_KEYBOARD = true

		break
	end
end

local ITEM_PAD_X = 10

local function item_metrics(width, adaptive)
	if not adaptive then
		return ITEM_PAD_X, width - 190, width - 180, 170
	end

	local value_w = math.floor(math.min(220, math.max(96, width * 0.38)))
	local value_x = width - value_w - ITEM_PAD_X
	local key_w = math.max(1, value_x - ITEM_PAD_X)

	return ITEM_PAD_X, key_w, value_x, value_w
end

local EditableItem = class("EditableItem", KButtonNoText)

function EditableItem:initialize(key_text, initial_value, size, keyboard, controller, editable_group, indent, description)
	size = size or V.v(300, 40)

	KButtonNoText.initialize(self, size)

	self.keyboard = keyboard
	self.controller = controller
	self.editable_group = editable_group
	self.key = key_text
	self.value = initial_value or false
	self.on_change_callback = nil
	self.is_focused = false -- 新增：焦点状态

	local key_x, key_w, value_x, value_w = item_metrics(self.size.x, editable_group.adaptive_layout)

	if indent then
		key_x = key_x + indent
		key_w = math.max(1, value_x - key_x)
	end

	-- 键名标签
	self.key_label = GGLabel:new(V.v(key_w, self.size.y))
	self.key_label.pos = V.v(key_x, 0)
	self.key_label.font_name = "body"
	self.key_label.font_size = size.y * 0.4 * FONT_SIZE_SCALE
	self.key_label.text = key_text
	self.key_label.text_align = "left"
	self.key_label.vertical_align = "middle"
	self.key_label.fit_lines = 1
	self.key_label.fit_size = true
	self.key_label.colors.text = {200, 200, 200, 255}
	self.key_label.colors.text_default = {200, 200, 200, 255}
	self.key_label.colors.text_hover = {255, 255, 255, 255}
	self.key_label.colors.text_focused = editable_group.focus_text or {255, 220, 100, 255}
	self.key_label.propagate_on_click = true

	self:add_child(self.key_label)

	-- 值标签
	self.value_label = GGLabel:new(V.v(value_w, self.size.y))
	self.value_label.pos = V.v(value_x, 0)
	self.value_label.font_name = "body"
	self.value_label.font_size = self.key_label.font_size
	self.value_label.text = nil
	self.value_label.text_align = "center"
	self.value_label.vertical_align = "middle"
	self.value_label.fit_lines = 1
	self.value_label.fit_size = true
	self.value_label.colors.text_default = {200, 200, 200, 255}
	self.value_label.colors.text_focused = editable_group.focus_text or {255, 255, 100, 255}
	self.value_label.propagate_on_click = true

	self:add_child(self.value_label)

	-- 新增：输入框边框提示（用于 number 和 string 类型）
	self.input_border = KView:new(V.v(value_w, self.size.y - 4))
	self.input_border.pos = V.v(value_x, 2)
	self.input_border.colors.background = {0, 0, 0, 0}
	self.input_border.colors.border_focused = {255, 220, 100, 200}
	self.input_border.colors.border_normal = {100, 100, 100, 100}
	self.input_border.hidden = true
	self.input_border.propagate_on_click = true

	self:add_child(self.input_border)

	-- 新增：光标闪烁效果
	self.cursor = KView:new(V.v(2, self.size.y - 12))
	self.cursor.pos = V.v(value_x + value_w - 5, 6)
	self.cursor.colors.background = {255, 255, 255, 255}
	self.cursor.hidden = true
	self.cursor.propagate_on_click = true
	local theme = editable_group.theme
	if theme then
		self.key_label.colors.text = theme.text
		self.key_label.colors.text_default = theme.text
		self.key_label.colors.text_hover = theme.title
		self.value_label.colors.text_default = theme.text
		self.input_border.colors.border_focused = theme.selected_border
		self.input_border.colors.border_normal = theme.border
		self.cursor.colors.background = theme.title
	end

	self:add_child(self.cursor)

	self.cursor_blink_time = 0
	self._type = type(initial_value)
	local description_width = key_w
	local description_y = self.size.y * 0.76

	if self._type == "boolean" then
		self.value_label.hidden = true
		self.colors.focused_outline = theme and theme.focus or {116, 192, 252, 255}
		local toggle = components.BooleanSwitch:new(self.size.y * 0.42, self.value)
		toggle.pos = v(value_x + (value_w - toggle.size.x) / 2, (self.size.y - toggle.size.y) / 2)
		description_width = math.max(1, self.size.x - key_x - ITEM_PAD_X)
		description_y = toggle.pos.y + toggle.size.y + self.size.y * 0.05
		self.boolean_switch = toggle
		self:add_child(toggle)
	end

	if description then
		self.size.y = math.max(self.size.y, add_description(self, description, key_x, description_y, description_width, self.key_label.font_size * 0.78, theme))
	end

	-- 设置初始状态
	self:update_display()
end

function EditableItem:update(dt)
	KButton.update(self, dt)

	-- 光标闪烁效果
	if self.is_focused and (self._type == "number" or self._type == "string") then
		self.cursor_blink_time = self.cursor_blink_time + dt
		self.cursor.hidden = math.floor(self.cursor_blink_time * 2) % 2 == 1

		-- 更新光标位置（在文字末尾）
		local text_width = self.value_label:get_text_width(self.value_label.text or "")

		self.cursor.pos.x = self.value_label.pos.x + (self.value_label.size.x + text_width) / 2 + 2
	else
		self.cursor.hidden = true
	end
end

function EditableItem:update_display()
	if self._type == "boolean" then
		self.input_border.hidden = true
		self.boolean_switch.value = self.value
	elseif self._type == "number" then
		self.input_border.hidden = false

		if not self.value_label.text then
			self.value_label.text = tostring(self.value)
		end

		if self.is_focused then
			self.value_label.colors.text = self.value_label.colors.text_focused
		else
			self.value_label.colors.text = self.value_label.colors.text_default
		end
	elseif self._type == "string" then
		self.input_border.hidden = false

		if not self.value_label.text then
			self.value_label.text = self.value
		end

		if self.is_focused then
			self.value_label.colors.text = self.value_label.colors.text_focused
		else
			self.value_label.colors.text = self.value_label.colors.text_default
		end
	end

	-- 更新边框颜色
	if self.input_border and not self.input_border.hidden then
		if self.is_focused then
			self.colors.background = self.editable_group.focus_background
		end
	end

	-- 强制重绘
	if self.value_label.redraw then
		self.value_label:redraw()
	end
end

function EditableItem:on_enter()
	-- 悬浮高亮效果
	if not self.is_focused then
		local theme = self.editable_group.theme
		self.colors.background = theme and theme.nav_hover or {50, 50, 50, 100}
	end

	self.key_label.colors.text = self.is_focused and self.key_label.colors.text_focused or self.key_label.colors.text_hover

	if self.value_label.redraw then
		self.value_label:redraw()
	end
end

function EditableItem:set_focused(focused)
	self.is_focused = focused
	self.cursor_blink_time = 0

	if focused then
		-- 获得焦点时的视觉效果
		self.colors.background = self.editable_group.focus_background
		self.key_label.colors.text = self.key_label.colors.text_focused

		if self._type == "number" or self._type == "string" then
			self.cursor.hidden = false
		end
	else
		-- 失去焦点时恢复
		self.colors.background = {0, 0, 0, 0}
		self.key_label.colors.text = self.key_label.colors.text_default
		self.cursor.hidden = true
	end

	self:update_display()
end

function EditableItem:on_exit()
	-- 取消高亮效果（但保留焦点状态）
	if not self.is_focused then
		self.colors.background = {0, 0, 0, 0}
		self.key_label.colors.text = self.key_label.colors.text_default
	else
		self.colors.background = self.editable_group.focus_background
		self.key_label.colors.text = self.key_label.colors.text_focused
	end

	self:update_display()
end

function EditableItem:set_value_lable(new_value)
	self.value_label.text = new_value or self.value_label.text

	if self._type == "number" then
		local num = tonumber(self.value_label.text)

		if num then
			self.value = num
		end
	elseif self._type == "string" then
		self.value = self.value_label.text
	end

	self:update_display()

	if self.on_change_callback then
		self.on_change_callback(self.key, self.value)
	end
end

function EditableItem:on_click_outside()
	self.editable_group:clear_focus()
end

EditableItem.on_click_start = GU.queue_button_click

function EditableItem:on_click(button, vx, vy)
	if self.controller.responder == self then
		return
	end

	self.editable_group:clear_focus()

	if self._type == "boolean" then
		self.value = not self.value
	elseif self._type == "number" and (IS_ANDROID or FORCE_NUMERIC_KEYBOARD) then
		self.keyboard:order_to_front()
		self.keyboard:open(self.value, function(new_val)
			if new_val ~= nil then
				self:set_value_lable(tostring(new_val))
			end
		end)
	else
		self.controller:set_responder(self)
		self.editable_group.focused_item = self
		self:set_focused(true)
	end

	self:update_display()

	if self.on_change_callback then
		self.on_change_callback(self.key, self.value)
	end
end

function EditableItem:on_textinput(t)
	if self._type == "number" then
		self:set_value_lable(tostring(self.value_label.text .. t))
	elseif self._type == "string" then
		self:set_value_lable(self.value_label.text .. t)
	end

	return true
end

function EditableItem:on_keypressed(key)
	if self._type == "boolean" then
		if key == "return" or key == "kpenter" or key == "space" then
			self:on_click_start(1)
			self:on_click()
			return true
		end
	elseif self.is_focused then
		if key == "backspace" then
			local text = self.value_label.text
			local byteoffset = utf8.offset(text, -1)

			if byteoffset then
				if byteoffset > 1 then
					self.value_label.text = string.sub(text, 1, byteoffset - 1)
				else
					self.value_label.text = ""
				end
			else
				self.value_label.text = ""
			end

			self:set_value_lable()

			return true
		elseif key == "return" then
			GU.queue_button_click()
			self.editable_group:clear_focus()

			return true
		end
	end
end

-- =====================================================
-- EditableGroup — 管理可编辑项的容器
-- =====================================================
local RangeItem = class("RangeItem", KView)

function RangeItem:initialize(label, value, size, group, field, indent, description)
	local h = size.y
	KView.initialize(self, v(size.x, h * 1.45))
	self.editable_group = group
	self.min, self.max, self.step = field.min, field.max, field.step
	self.unit = field.unit or ""
	local theme = group.theme
	local pad = ITEM_PAD_X + (indent or 0)
	local value_w = math.min(size.x * 0.38, h * 3)
	local font_size = h * 0.4 * FONT_SIZE_SCALE
	self.key_label = GGLabel:new(v(size.x - pad - ITEM_PAD_X - value_w, h * 0.7))
	self.key_label.pos = v(pad, 0)
	self.key_label.text = label
	self.key_label.text_align = "left"
	self.value_label = GGLabel:new(v(value_w, h * 0.7))
	self.value_label.pos = v(size.x - ITEM_PAD_X - value_w, 0)
	self.value_label.text_align = "right"
	for _, child in ipairs({self.key_label, self.value_label}) do
		child.font_name = "body"
		child.font_size = font_size
		child.vertical_align = "middle"
		child.fit_lines = 1
		child.fit_size = true
		child.colors.text = theme and theme.title or {220, 230, 245, 255}
		child.propagate_on_down = true
		child.propagate_on_up = true
		child.propagate_on_touch_down = true
		child.propagate_on_touch_up = true
		child.propagate_on_touch_move = true
		self:add_child(child)
	end
	self.radius = h * 0.16
	self.bar_x = pad + self.radius
	self.bar_width = math.max(1, size.x - ITEM_PAD_X - self.radius - self.bar_x)
	self.bar_y = h * 1.04
	self.track_color = theme and theme.well or {38, 43, 51, 255}
	self.fill_color = theme and theme.accent or {36, 110, 175, 255}
	self.knob_color = theme and theme.title or {210, 225, 240, 255}
	self.value = math.max(self.min, math.min(self.max, value))
	self.value_label.text = tostring(self.value) .. self.unit
	self.value_label.colors.text = theme and theme.accent_text or {116, 192, 252, 255}
	local background = theme and theme.surface or {37, 42, 51, 255}
	local hover = theme and theme.nav_hover or {50, 65, 83, 255}
	local selected = theme and theme.selected_hover or {44, 58, 75, 255}
	self.value_label.colors.background = background
	self.value_label.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, value_w, h * 0.7, h * 0.1, h * 0.1}
	}
	self.value_label.text_align = "center"
	self.value_label.on_enter = function(view)
		if not self.editing then
			view.colors.background = hover
		end
	end
	self.value_label.on_exit = function(view)
		if not self.editing then
			view.colors.background = background
		end
	end
	self.value_label.on_click_start = function(_, button)
		if button == 1 and not self.editing then
			GU.queue_button_click()
		end
	end
	self.value_label.on_click = function(view, button, x, y, istouch, moved)
		if button == 1 and not moved and not self.editing then
			group:clear_focus()
			self.editing = true
			view.colors.background = selected
			group.keyboard:order_to_front()
			group.keyboard:open(self.value, function(value)
				self.editing = nil
				view.colors.background = background
				if value ~= nil then
					self:set_value(value)
				end
			end, {
				title = label .. (self.unit ~= "" and " (" .. self.unit:gsub("^%s+", "") .. ")" or ""),
				allow_negative = self.min < 0,
				allow_decimal = not self.step or self.step % 1 ~= 0 or self.min % 1 ~= 0 or self.max % 1 ~= 0
			})
		end
		return false
	end
	if description then
		self.size.y = add_description(self, description, pad, self.size.y, size.x - pad - ITEM_PAD_X, font_size * 0.78, theme)
	end
end

function RangeItem:_draw_self()
	local r, g, b, a = G.getColor()
	local radius, x, y = self.radius, self.bar_x, self.bar_y
	local width = self.bar_width
	local fill = (self.value - self.min) / (self.max - self.min) * width
	local color = self.track_color
	G.setColor(color[1] / 255, color[2] / 255, color[3] / 255, a)
	G.rectangle("fill", x, y - radius * 0.5, width, radius, radius * 0.5)
	color = self.fill_color
	G.setColor(color[1] / 255, color[2] / 255, color[3] / 255, a)
	if fill > 0 then
		G.rectangle("fill", x, y - radius * 0.5, fill, radius, radius * 0.5)
	end
	color = self.knob_color
	G.setColor(color[1] / 255, color[2] / 255, color[3] / 255, a)
	G.circle("fill", x + fill, y, radius)
	G.setColor(r, g, b, a)
end

function RangeItem:set_from_x(x)
	local ratio = math.max(0, math.min(1, (x - self.bar_x) / self.bar_width))
	self:set_value(self.min + (self.max - self.min) * ratio)
end

function RangeItem:set_value(value)
	if value >= self.max then
		value = self.max
	elseif value <= self.min then
		value = self.min
	elseif self.step then
		value = self.min + math.floor((value - self.min) / self.step + 0.5) * self.step
	end
	value = math.max(self.min, math.min(self.max, tonumber(string.format("%.12g", value))))
	if value ~= self.value then
		self.value = value
		self.value_label.text = tostring(value) .. self.unit
		self.on_change_callback(nil, value)
	end
end

function RangeItem:on_down(button, x, y)
	if button ~= 1 or math.abs(y - self.bar_y) > self.radius * 2 then
		return true
	end
	if not self.touch_id then
		self.editable_group:clear_focus()
		self.editable_group.list._target_y = nil
		self.dragging = true
		self:set_from_x(x)
	end
	return false
end

function RangeItem:on_up(button, x)
	if button == 1 and self.dragging and not self.touch_id then
		self:set_from_x(x)
		self.dragging = nil
		return false
	end
	return true
end

function RangeItem:on_touch_down(id, x, y)
	if math.abs(y - self.bar_y) > self.radius * 2 or self.touch_id then
		return true
	end
	self.editable_group:clear_focus()
	self.editable_group.list._target_y = nil
	self.dragging, self.touch_id = true, id
	self:set_from_x(x)
	return false
end

function RangeItem:on_touch_up(id, x)
	if self.touch_id == id then
		self:set_from_x(x)
		self.dragging, self.touch_id = nil, nil
		return false
	end
	return true
end

function RangeItem:on_touch_move(id, x)
	if self.touch_id == id then
		self:set_from_x(x)
		return false
	end
	return true
end

function RangeItem:update(dt)
	KView.update(self, dt)
	if not self.dragging then
		return
	end
	local window = self:get_window()
	local x, y
	if self.touch_id then
		local active = false
		for _, id in ipairs(love.touch.getTouches()) do
			if id == self.touch_id then
				active = true
				x, y = love.touch.getPosition(id)
				x, y = x - window.origin.x, y - window.origin.y
				break
			end
		end
		if not active then
			self.dragging, self.touch_id = nil, nil
			return
		end
	else
		x, y = window:get_mouse_position()
		if not love.mouse.isDown(1) then
			self.dragging = nil
		end
	end
	self:set_from_x(self:screen_to_view(x, y))
end

local EditableGroup = class("EditableGroup", KView)

function EditableGroup:initialize(size, keyboard, controller, unit)
	KView.initialize(self, size)

	self.key_label_map = {}
	self.focus_background = {80, 70, 30, 150}
	self.items = {}
	self.item_height = unit * 3.4
	self.padding = V.v(unit * 0.65, unit * 0.65)
	self.data = {}
	self.config_ui = {}
	self.group_filters = {}
	self.keyboard = keyboard
	self.controller = controller
	self.column_min_width = unit * 20
	self.column_gap = unit
	self.column_max = 3
	self.adaptive_layout = true
	self.list = KScrollList:new(V.v(self.size.x - 2 * self.padding.x, self.size.y - 2 * self.padding.y))
	self.list.pos = V.v(self.padding.x, self.padding.y)
	self.list.scroll_acceleration = 0
	self.list.scroll_amount = self.item_height
	self.list.drag_scroll_threshold = 8

	self.list:set_scroller_size(12, 2)

	self.list.colors.scroller_background = {80, 70, 50, 120}
	self.list.colors.scroller_foreground = {180, 160, 120, 200}

	self:add_child(self.list)
end

function EditableGroup:clear_focus()
	local item = self.focused_item

	if item then
		self.focused_item = nil
		item:set_focused(false)

		if self.controller.responder == item then
			self.controller:set_responder()
		end
	end
end

function EditableGroup:set_key_order_list(key_order_list)
	self.key_order_list = key_order_list

	if next(self.data) then
		self:_rebuild_and_render()
	end
end

function EditableGroup:set_key_label_map(map)
	self.key_label_map = map or {}

	if next(self.data) then
		self:_rebuild_and_render()
	end
end

function EditableGroup:_is_editable_type(value)
	local t = type(value)

	if t == "boolean" or t == "number" or t == "string" then
		return true
	end

	-- 连续数组也视为可编辑
	if t == "table" and table.isarray(value) then
		for _, v in ipairs(value) do
			local item_type = type(v)

			if item_type ~= "boolean" and item_type ~= "number" and item_type ~= "string" then
				return false
			end
		end

		return true
	end

	return false
end

function EditableGroup:_clear_items()
	self.list:clear_rows()

	self.items = {}
end

local function by_label(a, b)
	if a.label == b.label then
		return tostring(a.key or a.value) < tostring(b.key or b.value)
	end
	return a.label < b.label
end

function EditableGroup:_collect_sections()
	local metadata = self.config_ui
	local fields = metadata.fields or {}
	local order = metadata.order or {}
	local groups = metadata.groups or {}
	local ordered_groups, ordered_ids, default_ids = {}, {}, {}
	local sections, seen = {}, {}

	for _, entry in ipairs(order) do
		if type(entry) == "table" and groups[entry.group] and not ordered_groups[entry.group] then
			ordered_groups[entry.group] = true
			ordered_ids[#ordered_ids + 1] = entry.group
		end
	end
	for id in pairs(groups) do
		if type(id) == "string" and not ordered_groups[id] then
			default_ids[#default_ids + 1] = id
		end
	end
	table.sort(default_ids)
	table.append(ordered_ids, default_ids)

	local function append(keys, rows, explicit)
		for _, key in ipairs(keys) do
			local field = fields[key] or {}
			local label = field.label or self.key_label_map[key]
			if not label and (explicit or fields[key]) then
				label = tostring(key)
			end
			if not seen[key] and self.data[key] ~= nil and label then
				rows[#rows + 1] = {
					key = key,
					label = localized_text(label) or tostring(key),
					description = field.description and localized_text(field.description),
					choices = field.choices,
					min = field.min,
					max = field.max,
					step = type(field.step) == "number" and field.step > 0 and field.step or nil,
					unit = field.unit
				}
				seen[key] = true
			end
		end
	end

	local function collect_groups(entries, id, default_order, grouped)
		local choices, branches = {}, {}
		for index, group in ipairs(entries) do
			local has_keys = false
			if group.keys then
				for _, key in ipairs(group.keys) do
					if not seen[key] and self.data[key] ~= nil then
						grouped[key] = true
						has_keys = true
					end
				end
			end
			local child = group.groups and collect_groups(group.groups, group, default_order, grouped)
			if has_keys or child then
				branches[index] = {
					keys = group.keys,
					child = child
				}
				choices[#choices + 1] = {
					value = index,
					label = localized_text(group.title)
				}
			end
		end
		if #choices > 0 then
			if default_order then
				table.sort(choices, by_label)
			end
			local selected = self.group_filters[id]
			if not branches[selected] then
				selected = choices[1].value
			end
			return {
				group = id,
				choices = choices,
				selected = selected,
				keys = branches[selected].keys,
				child = branches[selected].child
			}
		end
	end

	local group_sections = {}
	for _, id in ipairs(ordered_ids) do
		local grouped = {}
		local level = collect_groups(groups[id], id, not ordered_groups[id], grouped)
		if level then
			local section = {
				filters = {},
				rows = {}
			}
			while level do
				section.filters[#section.filters + 1] = level
				if level.keys then
					local rows = {}
					append(level.keys, rows, true)
					if not ordered_groups[id] then
						table.sort(rows, by_label)
					end
					table.append(section.rows, rows)
				end
				level = level.child
			end
			for key in pairs(grouped) do
				seen[key] = true
			end
			group_sections[id] = section
		end
	end

	local remaining = {}
	for _, entry in ipairs(order) do
		if type(entry) == "table" then
			local section = group_sections[entry.group]
			if section then
				if #remaining > 0 then
					sections[#sections + 1] = {
						rows = remaining
					}
					remaining = {}
				end
				sections[#sections + 1] = section
				group_sections[entry.group] = nil
			end
		else
			append({entry}, remaining, true)
		end
	end

	for _, group in ipairs(groups) do
		append(group.keys, remaining, true)
	end

	if self.key_order_list then
		append(self.key_order_list, remaining, false)
	else
		local keys = {}
		for key, value in pairs(self.data) do
			if not seen[key] and self:_is_editable_type(value) then
				keys[#keys + 1] = key
			end
		end

		local alphabetical = {}
		append(keys, alphabetical, false)
		table.sort(alphabetical, by_label)
		for _, row in ipairs(alphabetical) do
			remaining[#remaining + 1] = row
		end
	end

	if #remaining > 0 then
		sections[#sections + 1] = {
			rows = remaining
		}
	end
	for _, id in ipairs(default_ids) do
		local section = group_sections[id]
		if section then
			sections[#sections + 1] = section
		end
	end
	return sections
end

function EditableGroup:_render_list(sections)
	self:_clear_items()

	local theme = self.theme
	local pad_x = self.padding.x
	local reserved = self.list.scroller_width + 2 * self.list.scroller_margin + 4
	local content_w = math.max(1, self.list.size.x - reserved - pad_x * 2)
	local gap = self.column_gap or 0
	local cols = 1

	if self.column_min_width and self.column_min_width > 0 then
		cols = math.floor((content_w + gap) / (self.column_min_width + gap))
		cols = math.max(1, math.min(self.column_max or 1, cols))
	end

	local col_w = (content_w - gap * (cols - 1)) / cols
	local item_h = self.item_height * 8 / 9
	local item_y = (self.item_height - item_h) / 2
	local font_size = item_h * 0.4 * FONT_SIZE_SCALE
	local key_x, key_w = item_metrics(col_w, self.adaptive_layout)
	local height = 0

	local container = KView:new(v(self.list.size.x, 1))
	container.propagate_on_down = true
	container.propagate_on_up = true
	container.propagate_on_click = true
	container.propagate_on_touch_down = true
	container.propagate_on_touch_up = true
	container.propagate_on_touch_move = true

	local function add_row(parent, x, y)
		local row = KView:new(v(col_w, self.item_height))
		row.pos = v(x, y)
		row.propagate_on_down = true
		row.propagate_on_up = true
		row.propagate_on_touch_down = true
		row.propagate_on_touch_up = true
		row.propagate_on_touch_move = true
		parent:add_child(row)
		return row
	end

	local function add_item(row, description, index, value, label, field)
		local indent = index and math.min(col_w * 0.04, item_h * 0.35)
		local item
		if type(value) == "number" and type(field.min) == "number" and type(field.max) == "number" and field.min < field.max then
			item = RangeItem:new(label, value, v(col_w, item_h), self, field, indent, description)
		else
			item = EditableItem:new(label, value, v(col_w, item_h), self.keyboard, self.controller, self, indent, description)
		end
		item.pos = v(0, item_y)
		item.propagate_on_down = true
		item.propagate_on_up = true
		item.propagate_on_touch_down = true
		item.propagate_on_touch_up = true
		item.propagate_on_touch_move = true
		row.size.y = item.size.y + 2 * item_y
		row:add_child(item)
		return item
	end

	for _, section in ipairs(sections) do
		local parent, section_x, section_y = container, pad_x, height
		if section.filters then
			parent = KView:new(v(content_w + pad_x, 0))
			parent.pos = v(pad_x / 2, height)
			parent.colors.background = theme and theme.well or {34, 37, 43, 255}
			parent.propagate_on_down = true
			parent.propagate_on_up = true
			parent.propagate_on_click = true
			parent.propagate_on_touch_down = true
			parent.propagate_on_touch_up = true
			parent.propagate_on_touch_move = true
			container:add_child(parent)
			section_x, section_y = pad_x / 2, pad_x

			for _, filter in ipairs(section.filters) do
				local strip = ChoiceStrip:new(content_w - 2 * key_x, item_h * 0.86, item_h * 0.12, filter.choices, filter.selected, function(value, button)
					local restore_focus = self.controller.focused == button
					self.group_filters[filter.group] = value
					self.controller:set_responder()
					self.controller:focus_view(nil)
					self:_rebuild_and_render(true)
					if restore_focus then
						self.controller:focus_view(self.group_strips[filter.group].active)
					end
				end, font_size, theme)
				strip.pos = v(section_x + key_x, section_y)
				self.group_strips[filter.group] = strip
				parent:add_child(strip)
				section_y = section_y + strip.size.y + item_y * 2
			end
		end

		local col_heights = {}
		for col = 1, cols do
			col_heights[col] = section_y
		end

		for _, field in ipairs(section.rows) do
			local key = field.key
			local value = self.data[key]
			local col = 1
			for index = 2, cols do
				if col_heights[index] < col_heights[col] then
					col = index
				end
			end
			local x, y = section_x + (col - 1) * (col_w + gap), col_heights[col]

			if type(value) == "table" and table.isarray(value) then
				local header = add_row(parent, x, y)
				header.colors.background = theme and theme.surface or {37, 42, 51, 255}
				add_heading(header, field.label, key_x, item_y, key_w, item_h, font_size, theme and theme.title or {200, 220, 220, 255})
				if field.description then
					header.size.y = add_description(header, field.description, key_x, item_h * 0.8, col_w - 2 * key_x, font_size * 0.78, theme) + item_y
				end
				y = y + header.size.y
				local rendered = 0
				for index, element in ipairs(value) do
					if type(element) ~= "table" then
						rendered = rendered + 1
						local row = add_row(parent, x, y)
						row.colors.background = rendered % 2 == 1 and (theme and theme.well or {30, 34, 41, 255}) or (theme and theme.panel or {27, 30, 35, 255})
						local item = add_item(row, nil, index, element, "[" .. index .. "]", field)
						if not theme then
							item.key_label.colors.text = {180, 180, 180, 255}
							item.key_label.colors.text_default = {180, 180, 180, 255}
							item.key_label.colors.text_hover = {220, 220, 220, 255}
						end
						item.on_change_callback = function(_, new_value)
							self.data[key][index] = new_value
							self:_notify_change(key)
						end
						self.data[key][index] = item.value
						self.items[key .. "[" .. index .. "]"] = item
						y = y + row.size.y
					end
				end
			elseif field.choices and (type(value) == "number" or type(value) == "string") then
				local row = add_row(parent, x, y)
				self:_render_choices(row, field, value, key_x, item_h, font_size)
				y = y + row.size.y
			elseif type(value) ~= "table" then
				local row = add_row(parent, x, y)
				local item = add_item(row, field.description, nil, value, field.label, field)
				item.on_change_callback = function(_, new_value)
					self.data[key] = new_value
					self:_notify_change(key)
				end
				self.data[key] = item.value
				self.items[key] = item
				y = y + row.size.y
			end

			col_heights[col] = y
		end

		local bottom = math.max(unpack(col_heights))
		if section.filters then
			parent.size.y = bottom + pad_x
			local radius = pad_x
			parent.shape = {
				name = "rectangle",
				args = {"fill", 0, 0, parent.size.x, parent.size.y, radius, radius}
			}
			bottom = height + parent.size.y
		end
		height = bottom + item_y * 2
	end

	container.size.y = math.max(height, self.list.size.y)
	self.list:add_row(container)
end

function EditableGroup:_render_choices(row, field, value, pad, item_h, font_size)
	local theme = self.theme
	local width = row.size.x - 2 * pad
	local gap = item_h * 0.12
	local label_h = item_h * 0.74
	local y = label_h

	add_heading(row, field.label, pad, 0, width, label_h, font_size, theme and theme.text or {200, 200, 200, 255})
	if field.description then
		y = add_description(row, field.description, pad, y, width, font_size * 0.78, theme)
	end
	y = y + gap

	local choices = {}
	local selected
	for _, choice in ipairs(field.choices) do
		local choice_value, label = choice, tostring(choice)
		if type(choice) == "table" then
			choice_value = choice.value
			label = choice.label and localized_text(choice.label) or tostring(choice_value)
		end

		choices[#choices + 1] = {
			value = choice_value,
			label = label
		}
		selected = selected or value == choice_value
	end
	if not selected then
		choices[#choices + 1] = {
			value = value,
			label = tostring(value)
		}
	end

	local strip = ChoiceStrip:new(width, item_h * 0.86, gap, choices, value, function(choice_value)
		self:clear_focus()
		self.controller:set_responder()
		self.data[field.key] = choice_value
		self:_notify_change(field.key)
	end, font_size, theme)
	strip.pos = v(pad, y)
	row:add_child(strip)
	self.choice_strips[field.key] = strip
	row.size.y = y + strip.size.y + gap
end

function EditableGroup:_notify_change(key)
	self._edited = true
	if self.on_data_change_callback then
		self.on_data_change_callback(key, self.data[key], self:get_all_data())
	end
end

function EditableGroup:_rebuild_and_render(preserve_scroll)
	local offset = preserve_scroll and self.list.scroll_origin_y or 0
	local previous_groups, previous_choices = self.group_strips, self.choice_strips
	self:clear_focus()
	self.group_strips = {}
	self.choice_strips = {}
	self:_render_list(self:_collect_sections())
	self._edited = false
	self.list._target_y = nil
	self.list.scroll_origin_y = math.max(self.list.size.y - self.list._bottom_y, offset)
	if preserve_scroll then
		components.prepare_labels(self.list)
		for _, pair in ipairs({{self.group_strips, previous_groups}, {self.choice_strips, previous_choices}}) do
			local strips, previous_strips = unpack(pair)
			for key, strip in pairs(strips) do
				local previous = previous_strips[key]
				if previous then
					strip:set_offset(-previous.content.pos.x)
				end
			end
		end
	end
end

function EditableGroup:get_value(key)
	return self.data[key]
end

function EditableGroup:get_all_data()
	return table.deepclone(self.data)
end

function EditableGroup:set_all_data(data)
	local source = data or {}
	if not self._edited and #self.list.children > 0 and table.deepequal(self.data, source) then
		self:clear_focus()
		self.list._target_y = nil
		self.list:scroll_to_top()
		for _, strips in ipairs({self.group_strips, self.choice_strips}) do
			for _, strip in pairs(strips) do
				strip:set_offset(0)
				strip:reveal(strip.active)
			end
		end
		return
	end

	self.data = table.deepclone(source)
	self:_rebuild_and_render()
end

function EditableGroup:set_on_data_change_callback(callback)
	self.on_data_change_callback = callback
end

local EditablePanelView = class("EditablePanelView", PopUpView)
EditablePanelView.static.panel_background = {26, 27, 30, 255}

function EditablePanelView:initialize(sw, sh, title, keyboard, controller, default_data, modal, theme)
	PopUpView.initialize(self, V.v(sw, sh))

	self.controller = controller
	self.modal = modal

	local rs = GGLabel.static.ref_h / REF_H
	local unit = F:f("sans", 13 * rs):getHeight()
	local pad = unit
	local gap = unit / 2
	local w, h = sw, sh
	local panel = KView:new(V.v(w, h))

	self.back = panel
	self.colors.background = {0, 0, 0, 0}
	panel.colors.background = theme and theme.panel or self.class.static.panel_background

	self:add_child(panel)

	local header = components.add_panel_header(panel, title, modal and function()
		self:hide()
	end, theme)

	local footer_size = PluginActionButton.footer_size(unit)
	local button_h = footer_size.y
	local footer_y = h - pad - button_h
	local footer_rule_y = footer_y - gap

	local divider = KView:new(V.v(w - 2 * pad, rs))

	divider.pos = V.v(pad, footer_rule_y)
	divider.colors.background = theme and theme.border or {55, 58, 64, 255}
	panel:add_child(divider)

	local content_top = header.size.y + gap
	local content_h = math.max(1, footer_rule_y - content_top - gap)

	self.data_group = EditableGroup:new(V.v(w - 2 * pad, content_h), keyboard, controller, unit)
	self.data_group.theme = theme
	self.data_group.pos = V.v(pad, content_top)
	self.data_group.focus_background = theme and theme.selected_hover or {44, 58, 75, 255}
	self.data_group.focus_text = theme and theme.accent_text or {116, 192, 252, 255}

	self.data_group.list:set_scroller_size(unit * 0.8, 0)

	self.data_group.list.colors.scroller_background = theme and theme.surface or {37, 38, 43, 255}
	self.data_group.list.colors.scroller_foreground = theme and theme.selected_border or {68, 94, 121, 255}

	panel:add_child(self.data_group)

	local button_w = math.min(footer_size.x, (w - 2 * pad - gap) / 2)
	local button_right = w - pad

	for i, action in ipairs({{"apply_button", _("PLUGIN_MGR_BTN_APPLY"), function()
		self:apply()
	end}, {"reset_button", _("Reset"), function()
		self:reset()
	end}}) do
		local btn = PluginActionButton:new(action[2], V.v(button_w, button_h), theme)

		btn.pos = V.v(button_right - button_w, footer_y)
		button_right = btn.pos.x - gap
		btn._label.font_name = "sans"
		btn._label.font_size = unit * 0.84 * FONT_SIZE_SCALE
		btn.default_background = i == 1 and (theme and theme.accent or {36, 96, 149, 255}) or (theme and theme.surface or {37, 38, 43, 255})
		btn.hover_background = theme and theme.nav_hover or {44, 58, 75, 255}
		btn.border_color = theme and theme.border or {55, 58, 64, 255}
		if theme then
			btn.foreground = theme.title
		end

		btn:_refresh()

		btn.on_press = action[3]

		panel:add_child(btn)

		self[action[1]] = btn
	end

	self:set_default_data(default_data)
end

---设置配置项的标题、描述、候选项、顺序和分组；数值字段支持 min、max、step（可选）、unit（可选）。
---@param metadata table
function EditablePanelView:set_config_ui(metadata)
	self.data_group.config_ui = metadata
	if next(self.data_group.data) then
		self.data_group:_rebuild_and_render()
	end
end

function EditablePanelView:set_key_label_map(map)
	self.data_group:set_key_label_map(map)
end

function EditablePanelView:set_default_data(default_data)
	self.default_data = default_data

	if self.reset_button then
		self.reset_button.hidden = default_data == nil
	end
end

function EditablePanelView:set_key_order_list(key_order_list)
	self.data_group:set_key_order_list(key_order_list)
end

function EditablePanelView:reset()
	if self.default_data == nil then
		return
	end

	self.data_group:clear_focus()
	self.data_group:set_all_data(self.default_data)
end

function EditablePanelView:load()
	log.error("EditablePanelView:load not implemented")
end

function EditablePanelView:save()
	log.error("EditablePanelView:save not implemented")
end

function EditablePanelView:apply()
	if self:is_dirty() and self:save() == false then
		return false
	end

	self:mark_clean()

	if self.modal then
		self:hide()
	end

	return true
end

function EditablePanelView:mark_clean()
	self._pristine = self.data_group:get_all_data()
end

function EditablePanelView:is_dirty()
	if not self._pristine then
		return false
	end

	return not table.deepequal(self.data_group.data, self._pristine)
end

function EditablePanelView:show(immediate)
	if not self.hidden then
		return
	end

	self:load()
	self:mark_clean()
	self:cancel_timers()
	self:enable(false)

	self.alpha = immediate and 1 or 0
	self.propagating = false
	self.propagate_on_click = false
	self.hidden = false

	if not immediate then
		local timer = self:get_window().timer

		table.insert(self._timers, timer:tween(0.25, self, {
			alpha = 1
		}, "out-quad"))
	end
end

function EditablePanelView:hide()
	self.data_group:clear_focus() -- 隐藏前清除焦点状态
	-- screen_map.window:set_responder() -- 隐藏时归还输入控制权
	-- self.parent:set_responder()
	self.controller:set_responder()

	self:cancel_timers()
	self:disable(false)

	local timer = self:get_window().timer

	table.insert(self._timers, timer:tween(0.2, self, {
		alpha = 0
	}, "in-quad", function()
		self.hidden = true
		self.alpha = 1
	end))
end

return EditablePanelView
