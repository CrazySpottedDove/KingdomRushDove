local log = require("lib.klua.log"):new("EditablePanelView")
local class = require("middleclass")
local V = require("lib.klua.vector")
local S = require("sound_db")
local F = require("lib.klove.font_db")
local utf8 = require("utf8")
local i18n = require("i18n")
local components = require("dove_modules.gui.plugin_manager_components")

require("lib.klua.table")
require("klove.kui")
require("gg_views_custom")

local v = V.v
local G = love.graphics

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

local function add_description(parent, text, x, y, width, font_size)
	local description = GGLabel:new(v(width, 0))
	description.pos = v(x, y)
	description.font_name = "body"
	description.font_size = font_size
	description.text = text
	description.text_align = "left"
	description.vertical_align = "top"
	description.line_height = 1
	description.colors.text = {171, 180, 193, 255}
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

local ChoiceStrip = class("ChoiceStrip", KView)

function ChoiceStrip:initialize(width, button_h, gap, choices, value, on_change)
	KView.initialize(self, v(width, button_h))
	self.clip = true
	self.content = KView:new(v(0, button_h))
	self.content.propagate_on_down = true
	self.content.propagate_on_up = true
	self:add_child(self.content)

	local scale = GGLabel.static.font_scale
	local font = F:f("body", 13 * GGLabel.static.ref_h / REF_H * scale)
	local active_background = {36, 96, 149, 255}
	local widths = {}
	local min_total = 0
	for i, choice in ipairs(choices) do
		local button_w = math.min(width, math.max(button_h, font:getWidth(choice.label) / scale + gap * 4))

		widths[i] = button_w
		min_total = min_total + button_w
	end

	local available = width - gap * (#choices - 1)
	local fits = min_total <= available
	local shared_width = 0
	if fits then
		local sorted_widths = table.clone(widths)

		table.sort(sorted_widths)
		shared_width = available / #choices
		for i = #choices, 2, -1 do
			if sorted_widths[i] <= shared_width then
				break
			end

			available = available - sorted_widths[i]
			shared_width = available / (i - 1)
		end
	end

	local x = 0
	for i, choice in ipairs(choices) do
		local button_w = math.max(widths[i], shared_width)
		local button = PluginActionButton:new(choice.label, v(button_w, button_h))
		button.pos.x = x
		button.on_focus = function(view)
			self:reveal(view)
		end
		button.on_press = function(view)
			if self.active ~= view then
				self.active.default_background = nil
				self.active:_refresh()
				self.active = view
				view.default_background = active_background
				view:_refresh()
				self:reveal(view)
				on_change(choice.value, view)
			end
		end
		if choice.value == value then
			self.active = button
			button.default_background = active_background
			button:_refresh()
		end
		self.content:add_child(button)
		x = x + button_w + gap
	end

	self.content.size.x = fits and width or x - gap
	self.scroll_range = math.max(0, self.content.size.x - width)
	if self.scroll_range > 0 then
		local bar_h = gap * 2
		local track = KView:new(v(width, bar_h + gap * 2))
		track.pos.y = button_h + gap * 0.5
		track.propagate_on_up = true
		self.size.y = track.pos.y + track.size.y
		local thumb_w = math.max(button_h * 0.5, width * width / self.content.size.x)
		thumb_w = math.min(width - gap, thumb_w)
		local ratio = (width - thumb_w) / self.scroll_range
		track._draw_self = function(view)
			local r, g, b, a = G.getColor()
			local y = (view.size.y - bar_h) * 0.5
			local radius = bar_h * 0.5
			G.setColor(0.15, 0.17, 0.20, a)
			G.rectangle("fill", 0, y, view.size.x, bar_h, radius, radius)
			G.setColor(0.36, 0.49, 0.64, a)
			G.rectangle("fill", -self.content.pos.x * ratio, y, thumb_w, bar_h, radius, radius)
			G.setColor(r, g, b, a)
		end
		track.on_down = function(view, button, px)
			if button == 1 then
				local thumb_x = -self.content.pos.x * ratio
				if px < thumb_x or px > thumb_x + thumb_w then
					self:set_offset((px - thumb_w * 0.5) / ratio)
				end
				self.drag = {
					x = px,
					offset = -self.content.pos.x,
					ratio = ratio
				}
				return false
			end
			return true
		end
		self:add_child(track)
	end
	self:reveal(self.active)
end

function ChoiceStrip:set_offset(offset)
	self.content.pos.x = -math.max(0, math.min(self.scroll_range, offset))
end

function ChoiceStrip:reveal(button)
	local offset = -self.content.pos.x
	local left = button.pos.x
	local right = left + button.size.x
	self:set_offset(math.max(right - self.size.x, math.min(left, offset)))
end

function ChoiceStrip:draw()
	local scissor = {G.getScissor()}
	local x, y = G.transformPoint(0, 0)
	local right, bottom = G.transformPoint(self.size.x, self.size.y)
	G.intersectScissor(x, y, right - x, bottom - y)
	self:_draw_children()
	G.setScissor(unpack(scissor))
end

function ChoiceStrip:on_down(button, x, y)
	if button == 1 and self.scroll_range > 0 then
		self.drag = {
			x = x,
			y = y,
			offset = -self.content.pos.x
		}
	end
	return true
end

function ChoiceStrip:on_up()
	self.drag = nil
	return true
end

function ChoiceStrip:on_scroll(button)
	local offset = -self.content.pos.x
	local direction = button == "wu" and -1 or 1
	self:set_offset(offset + direction * self.size.x * 0.3)
	return offset == -self.content.pos.x
end

function ChoiceStrip:update(dt)
	KView.update(self, dt)
	local drag = self.drag
	if drag then
		if not love.mouse.isDown(1) and #love.touch.getTouches() == 0 then
			self.drag = nil
			return
		end
		local window = self:get_window()
		local x, y = self:screen_to_view(window._last_mouse_pos.x, window._last_mouse_pos.y)
		local dx = x - drag.x
		if drag.ratio then
			self:set_offset(drag.offset + dx / drag.ratio)
		elseif drag.horizontal or math.abs(dx) > math.max(math.abs(y - drag.y), window.drag_threshold) then
			drag.horizontal = true
			self:set_offset(drag.offset - dx)
		end
	end
end

local function deep_equal(a, b)
	if type(a) ~= "table" then
		return a == b
	end

	for k, v in pairs(a) do
		if not deep_equal(v, b[k]) then
			return false
		end
	end

	for k in pairs(b) do
		if a[k] == nil then
			return false
		end
	end

	return true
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
	self.key_label.font_size = size.y * 0.4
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

	self:add_child(self.cursor)

	self.cursor_blink_time = 0
	self._type = type(initial_value)
	local description_width = key_w
	local description_y = self.size.y * 0.76

	if self._type == "boolean" then
		self.value_label.hidden = true
		self.colors.focused_outline = {116, 192, 252, 255}
		local height = self.size.y * 0.42
		local toggle = KView:new(v(height * 1.85, height))
		toggle.pos = v(value_x + (value_w - toggle.size.x) / 2, (self.size.y - height) / 2)
		description_width = math.max(1, self.size.x - key_x - ITEM_PAD_X)
		description_y = toggle.pos.y + height + self.size.y * 0.05
		toggle.propagate_on_click = true
		toggle.propagate_on_down = true
		toggle.propagate_on_up = true
		toggle.propagate_on_touch_down = true
		toggle.propagate_on_touch_up = true
		toggle.propagate_on_touch_move = true
		toggle._draw_self = function(view)
			local r, g, b, a = G.getColor()
			local radius = view.size.y / 2
			if self.value then
				G.setColor(0.12, 0.52, 0.37, a)
			else
				G.setColor(0.32, 0.35, 0.40, a)
			end
			G.rectangle("fill", 0, 0, view.size.x, view.size.y, radius, radius)
			G.setColor(0.95, 0.97, 0.99, a)
			G.circle("fill", self.value and view.size.x - radius or radius, radius, radius * 0.72)
			G.setColor(r, g, b, a)
		end
		self:add_child(toggle)
	end

	if description then
		self.size.y = math.max(self.size.y, add_description(self, description, key_x, description_y, description_width, self.key_label.font_size * 0.78))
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
		self.colors.background = {50, 50, 50, 100}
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

function EditableItem:on_click(button, vx, vy)
	S:queue("GUIButtonCommon")

	if self._type == "boolean" then
		self.value = not self.value

		if self.editable_group then
			self.editable_group:clear_focus()
		end
	elseif self._type == "number" then
		if IS_ANDROID or FORCE_NUMERIC_KEYBOARD then
			-- 安卓端：弹出数字键盘让用户精确输入
			local item = self

			if self.editable_group then
				self.editable_group:clear_focus()
			end

			self.keyboard:order_to_front()
			self.keyboard:open(self.value, function(new_val)
				if new_val ~= nil then
					item:set_value_lable(tostring(new_val))
				end
			end)
		else
			-- 电脑端：直接键盘录入
			-- screen_map.window:set_responder(self)
			self.controller:set_responder(self)

			if self.editable_group then
				self.editable_group:clear_focus()
			end

			self:set_focused(true)
		end
	elseif self._type == "string" then
		-- screen_map.window:set_responder(self)
		self.controller:set_responder(self)

		if self.editable_group then
			self.editable_group:clear_focus()
		end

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
			self:on_click()
			return true
		end
	elseif self._type == "number" or self._type == "string" then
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
			S:queue("GUIButtonCommon")
			-- 按回车或ESC确认输入并取消焦点
			self:set_focused(false)
			-- screen_map.window:set_responder()
			self.controller:set_responder()

			return true
		end
	end
end

-- =====================================================
-- EditableGroup — 管理可编辑项的容器
-- =====================================================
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
	for _, item in pairs(self.items) do
		item:set_focused(false)
	end
end

function EditableGroup:set_key_order_list(key_order_list)
	self.key_order_list = key_order_list

	self:_rebuild_and_render()
end

function EditableGroup:set_key_label_map(map)
	self.key_label_map = map or {}

	self:_rebuild_and_render()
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

	local function append(keys, rows, explicit, category_keys)
		local collected = category_keys or seen
		for _, key in ipairs(keys) do
			local field = fields[key] or {}
			local label = field.label or self.key_label_map[key]
			if not label and (explicit or fields[key]) then
				label = tostring(key)
			end
			if not seen[key] and not collected[key] and self.data[key] ~= nil and label then
				rows[#rows + 1] = {
					key = key,
					label = localized_text(label) or tostring(key),
					description = field.description and localized_text(field.description),
					choices = field.choices
				}
				collected[key] = true
			end
		end
	end

	local group_sections = {}
	for _index, id in ipairs(ordered_ids) do
		local choices, rows_by_group = {}, {
			[0] = {}
		}
		local default_order = not ordered_groups[id]
		for index, group in ipairs(groups[id]) do
			local rows = {}
			append(group.keys, rows, true, {})
			if #rows > 0 then
				if default_order then
					table.sort(rows, by_label)
				end
				choices[#choices + 1] = {
					value = index,
					label = localized_text(group.title)
				}
				rows_by_group[index] = rows
			end
		end
		if #choices > 0 then
			if default_order then
				table.sort(choices, by_label)
			end
			for _, choice in ipairs(choices) do
				for _, row in ipairs(rows_by_group[choice.value]) do
					if not seen[row.key] then
						rows_by_group[0][#rows_by_group[0] + 1] = row
						seen[row.key] = true
					end
				end
			end
			table.insert(choices, 1, {
				value = 0,
				label = _("EDITABLE_PANEL_ALL_GROUPS")
			})
			local selected = self.group_filters[id] or 0
			if not rows_by_group[selected] then
				selected = 0
			end
			group_sections[id] = {
				group = id,
				choices = choices,
				selected = selected,
				rows = rows_by_group[selected]
			}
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
	local font_size = item_h * 0.4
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

	local function add_item(row, description, index, value, label)
		local indent = index and math.min(col_w * 0.04, item_h * 0.35)
		local item = EditableItem:new(label, value, v(col_w, item_h), self.keyboard, self.controller, self, indent, description)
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
		if section.group then
			parent = KView:new(v(content_w + pad_x, 0))
			parent.pos = v(pad_x / 2, height)
			parent.colors.background = {34, 37, 43, 255}
			parent.propagate_on_down = true
			parent.propagate_on_up = true
			parent.propagate_on_click = true
			parent.propagate_on_touch_down = true
			parent.propagate_on_touch_up = true
			parent.propagate_on_touch_move = true
			container:add_child(parent)
			section_x, section_y = pad_x / 2, pad_x

			local strip = ChoiceStrip:new(content_w - 2 * key_x, item_h * 0.86, item_h * 0.12, section.choices, section.selected, function(value, button)
				local restore_focus = self.controller.focused == button
				self.group_filters[section.group] = value
				self.controller:set_responder()
				self.controller:focus_view(nil)
				self:_rebuild_and_render(true)
				if restore_focus then
					self.controller:focus_view(self.group_strips[section.group].active)
				end
			end)
			strip.pos = v(section_x + key_x, section_y)
			self.group_strips[section.group] = strip
			parent:add_child(strip)
			section_y = section_y + strip.size.y + item_y * 2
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
				header.colors.background = {37, 42, 51, 255}
				add_heading(header, field.label, key_x, item_y, key_w, item_h, font_size, {200, 220, 220, 255})
				if field.description then
					header.size.y = add_description(header, field.description, key_x, item_h * 0.8, col_w - 2 * key_x, font_size * 0.78) + item_y
				end
				y = y + header.size.y
				local rendered = 0
				for index, element in ipairs(value) do
					if type(element) ~= "table" then
						rendered = rendered + 1
						local row = add_row(parent, x, y)
						row.colors.background = rendered % 2 == 1 and {30, 34, 41, 255} or {27, 30, 35, 255}
						local item = add_item(row, nil, index, element, "[" .. index .. "]")
						item.key_label.colors.text = {180, 180, 180, 255}
						item.key_label.colors.text_default = {180, 180, 180, 255}
						item.key_label.colors.text_hover = {220, 220, 220, 255}
						item.on_change_callback = function(_, new_value)
							self.data[key][index] = new_value
							self:_notify_change(key)
						end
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
				local item = add_item(row, field.description, nil, value, field.label)
				item.on_change_callback = function(_, new_value)
					self.data[key] = new_value
					self:_notify_change(key)
				end
				self.items[key] = item
				y = y + row.size.y
			end

			col_heights[col] = y
		end

		local bottom = math.max(unpack(col_heights))
		if section.group then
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
	local width = row.size.x - 2 * pad
	local gap = item_h * 0.12
	local label_h = item_h * 0.74
	local y = label_h

	add_heading(row, field.label, pad, 0, width, label_h, font_size, {200, 200, 200, 255})
	if field.description then
		y = add_description(row, field.description, pad, y, width, font_size * 0.78)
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
	end)
	strip.pos = v(pad, y)
	row:add_child(strip)
	self.choice_strips[field.key] = strip
	row.size.y = y + strip.size.y + gap
end

function EditableGroup:_notify_change(key)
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
	self.list._target_y = nil
	self.list.scroll_origin_y = math.max(self.list.size.y - self.list._bottom_y, offset)
	if preserve_scroll then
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
	self.data = table.deepclone(data or {})

	self:_rebuild_and_render()
end

function EditableGroup:set_on_data_change_callback(callback)
	self.on_data_change_callback = callback
end

local EditablePanelView = class("EditablePanelView", PopUpView)
EditablePanelView.static.panel_background = {26, 27, 30, 255}

function EditablePanelView:initialize(sw, sh, title, keyboard, controller, default_data, modal)
	PopUpView.initialize(self, V.v(sw, sh))

	self.controller = controller
	self.modal = modal

	local wide_layout = controller.launcher_wide_layout
	local rs = GGLabel.static.ref_h / REF_H
	local unit = F:f("sans", 13 * rs):getHeight()
	local pad = unit
	local gap = unit / 2
	local w, h = sw, sh
	local panel = KView:new(V.v(w, h))

	self.back = panel
	self.colors.background = {0, 0, 0, 0}
	panel.colors.background = self.class.static.panel_background

	self:add_child(panel)

	local header = components.add_panel_header(self, panel, title, wide_layout, modal)

	local footer_size = PluginActionButton.footer_size(unit, wide_layout)
	local button_h = footer_size.y
	local footer_y = h - pad - button_h
	local footer_rule_y = footer_y - gap

	local divider = KView:new(V.v(w - 2 * pad, rs))

	divider.pos = V.v(pad, footer_rule_y)
	divider.colors.background = {55, 58, 64, 255}
	panel:add_child(divider)

	local content_top = header.size.y + gap
	local content_h = math.max(1, footer_rule_y - content_top - gap)

	self.data_group = EditableGroup:new(V.v(w - 2 * pad, content_h), keyboard, controller, unit)
	self.data_group.pos = V.v(pad, content_top)
	self.data_group.focus_background = {44, 58, 75, 255}
	self.data_group.focus_text = {116, 192, 252, 255}

	self.data_group.list:set_scroller_size(wide_layout and unit * 1.1 or unit * 0.8, 0)

	self.data_group.list.colors.scroller_background = {37, 38, 43, 255}
	self.data_group.list.colors.scroller_foreground = {68, 94, 121, 255}

	panel:add_child(self.data_group)

	local button_w = math.min(footer_size.x, (w - 2 * pad - gap) / 2)
	local button_right = w - pad

	for i, action in ipairs({{"apply_button", _("PLUGIN_MGR_BTN_APPLY"), function()
		self:apply()
	end}, {"reset_button", _("Reset"), function()
		self:reset()
	end}}) do
		local btn = PluginActionButton:new(action[2], V.v(button_w, button_h))

		btn.pos = V.v(button_right - button_w, footer_y)
		button_right = btn.pos.x - gap
		btn._label.font_name = "sans"
		btn._label.font_size = unit * 0.84
		btn.default_background = i == 1 and {36, 96, 149, 255} or {37, 38, 43, 255}
		btn.hover_background = {44, 58, 75, 255}
		btn.border_color = {55, 58, 64, 255}

		btn:_refresh()

		btn.on_press = action[3]

		panel:add_child(btn)

		self[action[1]] = btn
	end

	self:set_default_data(default_data)
end

---设置配置项的标题、描述、候选项、顺序和分组。
---@param metadata table
function EditablePanelView:set_config_ui(metadata)
	self.data_group.config_ui = metadata
	self.data_group:_rebuild_and_render()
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

	return not deep_equal(self.data_group:get_all_data(), self._pristine)
end

function EditablePanelView:show()
	if not self.hidden then
		return
	end

	self:load()
	self:mark_clean()
	self:cancel_timers()
	self:enable(false)

	self.alpha = 0
	self.propagating = false
	self.propagate_on_click = false
	self.hidden = false

	local timer = self:get_window().timer

	table.insert(self._timers, timer:tween(0.25, self, {
		alpha = 1
	}, "out-quad"))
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
