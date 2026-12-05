local log = require("lib.klua.log"):new("EditablePanelView")
local class = require("middleclass")
local V = require("lib.klua.vector")
local S = require("sound_db")
local F = require("lib.klove.font_db")
local i18n = require("i18n")
local utf8 = require("utf8")

require("lib.klua.table")
require("klove.kui")
require("gg_views_custom")

local v = V.v

local function CJK(default, zh, ja, kr)
	return i18n.cjk(i18n, default, zh, ja, kr)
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

function EditableItem:initialize(key_text, initial_value, size, keyboard, controller, editable_group, indent)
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
	self.key_label.font_size = 16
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
	self.value_label.font_size = 16
	self.value_label.text = nil
	self.value_label.text_align = "center"
	self.value_label.vertical_align = "middle"
	self.value_label.fit_lines = 1
	self.value_label.fit_size = true
	self.value_label.colors.text_yes = {100, 255, 100, 255}
	self.value_label.colors.text_no = {255, 100, 100, 255}
	self.value_label.colors.text_yes_hover = {150, 255, 150, 255}
	self.value_label.colors.text_no_hover = {255, 150, 150, 255}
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

		if self.value then
			self.value_label.text = _("YES")
			self.value_label.colors.text = self.value_label.colors.text_yes
		else
			self.value_label.text = _("NO")
			self.value_label.colors.text = self.value_label.colors.text_no
		end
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

	if self._type == "boolean" then
		if self.value then
			self.value_label.colors.text = self.value_label.colors.text_yes_hover
		else
			self.value_label.colors.text = self.value_label.colors.text_no_hover
		end
	end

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
	if self._type == "number" or self._type == "string" then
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

function EditableGroup:initialize(size, keyboard, controller, column_min_width, column_gap, column_max)
	size = size or V.v(400, 300)

	KView.initialize(self, size)

	self.key_label_map = {}
	self.focus_background = {80, 70, 30, 150}
	self.items = {}
	self.item_height = 45
	self.padding = V.v(10, 10) -- 修正：使用向量表示水平和垂直内边距
	self.data = {}
	self.sorted_keys = {}
	self.keyboard = keyboard
	self.controller = controller
	self.column_min_width = column_min_width
	self.column_gap = column_gap or 0
	self.column_max = column_max or 1
	self.adaptive_layout = column_min_width ~= nil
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

function EditableGroup:_collect_sorted_keys()
	if self.key_order_list then
		self.sorted_keys = self.key_order_list
	else
		local keys = {}

		for key, value in pairs(self.data) do
			if self:_is_editable_type(value) and self.key_label_map[key] then
				keys[#keys + 1] = key
			end
		end

		table.sort(keys, function(a, b)
			local la = tostring(self.key_label_map[a] or a)
			local lb = tostring(self.key_label_map[b] or b)

			if la == lb then
				return tostring(a) < tostring(b)
			end

			return la < lb
		end)

		self.sorted_keys = keys
	end
end

function EditableGroup:_render_list()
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
	local item_h = 40
	local item_y = math.floor((self.item_height - item_h) * 0.5)
	local col_heights = {}

	for i = 1, cols do
		col_heights[i] = 0
	end

	local container = KView:new(V.v(self.list.size.x, 1))

	container.propagate_on_down = true
	container.propagate_on_up = true
	container.propagate_on_click = true
	container.propagate_on_touch_down = true
	container.propagate_on_touch_up = true
	container.propagate_on_touch_move = true

	local function next_block()
		local col = 1

		for i = 2, cols do
			if col_heights[i] < col_heights[col] then
				col = i
			end
		end

		return pad_x + (col - 1) * (col_w + gap), col_heights[col], col
	end

	local function add_row(x, y)
		local row = KView:new(V.v(col_w, self.item_height))

		row.pos = V.v(x, y)
		row.propagate_on_down = true
		row.propagate_on_up = true
		row.propagate_on_touch_down = true
		row.propagate_on_touch_up = true
		row.propagate_on_touch_move = true

		container:add_child(row)

		return row
	end

	for idx = 1, #self.sorted_keys do
		local key = self.sorted_keys[idx]
		local value = self.data[key]
		local label = self.key_label_map[key]

		-- 避免插件作者字打错了导致崩溃，这里做防御性编程
		if value ~= nil and label ~= nil then
			if type(value) == "table" and table.isarray(value) then
				-- ======== 数组类型：标题行 + 每项各占一行，作为一个整体块 ========
				local x, y, col = next_block()
				local key_x, key_w = item_metrics(col_w, self.adaptive_layout)
				local header_row = add_row(x, y)

				header_row.colors.background = {37, 42, 51, 255}
				header_row.shape = {
					name = "rectangle",
					args = {"fill", 0, 0, col_w, self.item_height, 6, 6}
				}

				local header_label = GGLabel:new(V.v(key_w, item_h))

				header_label.pos = V.v(key_x, item_y)
				header_label.font_name = "body"
				header_label.font_size = 16
				header_label.text = label
				header_label.text_align = "left"
				header_label.vertical_align = "middle"
				header_label.fit_lines = 1
				header_label.fit_size = true
				header_label.colors.text = {200, 220, 220, 255}

				header_row:add_child(header_label)

				local cy = y + self.item_height
				local indent = math.min(14, col_w * 0.04)
				local rendered = 0

				for i, elem in ipairs(value) do
					if type(elem) ~= "table" then
						rendered = rendered + 1

						local elem_row = add_row(x, cy)

						elem_row.colors.background = rendered % 2 == 1 and {30, 34, 41, 255} or {27, 30, 35, 255}

						local elem_item = EditableItem:new("[" .. i .. "]", elem, V.v(col_w, item_h), self.keyboard, self.controller, self, indent)

						elem_item.pos = V.v(0, item_y)
						elem_item.propagate_on_down = true
						elem_item.propagate_on_up = true
						elem_item.propagate_on_touch_down = true
						elem_item.propagate_on_touch_up = true
						elem_item.propagate_on_touch_move = true
						-- 箭头样式微调
						elem_item.key_label.colors.text = {180, 180, 180, 255}
						elem_item.key_label.colors.text_default = {180, 180, 180, 255}
						elem_item.key_label.colors.text_hover = {220, 220, 220, 255}

						local saved_key = key
						local saved_idx = i

						elem_item.on_change_callback = function(_, new_value)
							if self.data[saved_key] and self.data[saved_key][saved_idx] ~= nil then
								self.data[saved_key][saved_idx] = new_value

								if self.on_data_change_callback then
									self.on_data_change_callback(saved_key, self.data[saved_key], self:get_all_data())
								end
							end
						end

						elem_row:add_child(elem_item)

						self.items[key .. "[" .. i .. "]"] = elem_item
						cy = cy + self.item_height
					end
				end

				col_heights[col] = cy
			elseif type(value) ~= "table" then
				-- ======== 基本类型：使用 EditableItem ========
				local x, y, col = next_block()
				local row = add_row(x, y)
				local item = EditableItem:new(label, value, V.v(col_w, item_h), self.keyboard, self.controller, self)

				item.pos = V.v(0, item_y)
				item.propagate_on_down = true
				item.propagate_on_up = true
				item.propagate_on_touch_down = true
				item.propagate_on_touch_up = true
				item.propagate_on_touch_move = true
				item.on_change_callback = function(_, new_value)
					self.data[key] = new_value

					if self.on_data_change_callback then
						self.on_data_change_callback(key, new_value, self:get_all_data())
					end
				end

				row:add_child(item)

				self.items[key] = item
				col_heights[col] = y + self.item_height
			end
		end
	end

	local max_h = 0

	for i = 1, cols do
		if col_heights[i] > max_h then
			max_h = col_heights[i]
		end
	end

	container.size.y = math.max(max_h, self.list.size.y)

	self.list:add_row(container)
end

function EditableGroup:_rebuild_and_render()
	self:_collect_sorted_keys()
	self:clear_focus()
	self:_render_list()
	self.list:scroll_to_top()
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

function EditablePanelView:initialize(sw, sh, title, keyboard, controller, default_data, plugin_style)
	PopUpView.initialize(self, V.v(sw, sh))

	self.header = title
	self.controller = controller

	if plugin_style then
		local rs = GGLabel.static.ref_h / REF_H
		local unit = F:f("sans", 13 * rs):getHeight()
		local pad = unit
		local w, h = sw, sh
		local bar_h = unit * 2.2
		local panel = KView:new(V.v(w, h))

		self.back = panel
		self._fullscreen_style = true
		self.colors.background = {0, 0, 0, 0}
		panel.colors.background = {26, 27, 30, 255}

		self:add_child(panel)

		local header = PluginLabel:new(V.v(w - 2 * pad, bar_h))

		header.pos = V.v(pad, 0)
		header.font_name = "sans_bold"
		header.font_size = unit * 1.12
		header.text_align = "left"
		header.vertical_align = "middle"
		header.colors.text = {242, 247, 252, 255}
		header.fit_lines = 1
		header.fit_size = true
		header.text = title

		panel:add_child(header)

		local footer_y = h - bar_h

		for _, y in ipairs({bar_h, footer_y}) do
			local divider = KView:new(V.v(w - 2 * pad, rs))

			divider.pos = V.v(pad, y)
			divider.colors.background = {55, 58, 64, 255}

			panel:add_child(divider)
		end

		local content_top = bar_h + pad * 0.5
		local content_h = math.max(1, footer_y - content_top - pad * 0.5)

		self.data_group = EditableGroup:new(V.v(w - 2 * pad, content_h), keyboard, controller, unit * 20, unit, 3)
		self.data_group.pos = V.v(pad, content_top)
		self.data_group.focus_background = {44, 58, 75, 255}
		self.data_group.focus_text = {116, 192, 252, 255}

		self.data_group.list:set_scroller_size(unit * 0.8, 0)

		self.data_group.list.colors.scroller_background = {37, 38, 43, 255}
		self.data_group.list.colors.scroller_foreground = {68, 94, 121, 255}

		panel:add_child(self.data_group)

		local button_w = math.min(unit * 6, (w - 4 * pad) / 3)
		local button_h = bar_h - pad * 0.5
		local button_y = footer_y + (bar_h - button_h) * 0.5

		for i, action in ipairs({{"done_button", _("BUTTON_DONE"), function()
			self:save()
			self:mark_clean()

			if self.on_done then
				self:on_done()
			else
				self:hide()
			end
		end}, {"reset_button", _("Reset"), function()
			self:reset()
		end}, {"cancel_button", _("Cancel"), function()
			if self.on_cancel then
				self:on_cancel()
			else
				self:hide()
			end
		end}}) do
			local btn = PluginActionButton:new(action[2], V.v(button_w, button_h))

			btn.pos = V.v(w - i * (button_w + pad), button_y)
			btn._label.font_name = "sans"
			btn.default_background = i == 1 and {36, 96, 149, 255} or {37, 38, 43, 255}
			btn.hover_background = {44, 58, 75, 255}
			btn.border_color = {55, 58, 64, 255}

			btn:_refresh()

			btn.on_press = action[3]

			panel:add_child(btn)

			self[action[1]] = btn
		end

		self:set_default_data(default_data)

		return
	end

	self.back = KImageView:new("options_bg_notxt")
	self.pos = v(0, 0)

	-- 原生尺寸 720×570，back.size 会随 ref_res 缩放（ref_scale = back.size.y/570）
	local NATIVE_W = 720
	local NATIVE_H = 570
	local rs = self.back.size.y / NATIVE_H

	self.back.anchor = v(self.back.size.x / 2, self.back.size.y / 2)
	self.back.pos = v(sw / 2, sh / 2 - 50)

	-- 背景缩放：使弹窗在坐标系下完整显示
	local back_scale = math.min(1.45, (sh - 80) / self.back.size.y)

	back_scale = math.max(back_scale, 0.7)
	self.back.scale = v(back_scale, back_scale)

	self:add_child(self.back)

	self.back.alpha = 1

	-- 标题（位置大小均按 rs 缩放）
	local header = GGPanelHeader:new(self.header, 242 * rs)

	header.pos = V.v(240 * rs, CJK(41, 39, nil, 39) * rs)

	self.back:add_child(header)

	-- 控件组：尺寸和位置均按 rs 缩放
	local dg_local_h = 438 * rs

	self.data_group = EditableGroup:new(V.v(self.back.size.x, dg_local_h), keyboard, controller)
	self.data_group.pos = V.v(100 * rs, 100 * rs)
	self.data_group.scale = v(1 / back_scale, 1 / back_scale)

	self.data_group:set_on_data_change_callback(function(key, value, all_data)
	end)
	self.back:add_child(self.data_group)

	-- 按钮 Y：控件组视觉高度 = dg_local_h*(1/back_scale)*back_scale = dg_local_h（rs 已含）
	local GAP_VISUAL = 66
	local controls_y = 100 * rs + math.ceil((dg_local_h + GAP_VISUAL) / back_scale)
	-- 底部按钮（位置按 rs 缩放）
	local cancel_btn = GGOptionsButton:new(CJK("Cancel", "取消"))

	cancel_btn.scale = V.v(0.62, 0.62)
	cancel_btn.anchor = V.v(cancel_btn.size.x / 2, cancel_btn.size.y / 2)
	cancel_btn.pos = V.v(NATIVE_W / 2 * rs - 135 * rs, controls_y)

	function cancel_btn.on_click()
		S:queue("GUIButtonCommon")
		self:hide()
	end

	self.cancel_button = cancel_btn

	self.back:add_child(cancel_btn)

	local reset_btn = GGOptionsButton:new(CJK("Reset", "重置"))

	reset_btn.scale = V.v(0.62, 0.62)
	reset_btn.anchor = V.v(reset_btn.size.x / 2, reset_btn.size.y / 2)
	reset_btn.pos = V.v(NATIVE_W / 2 * rs, controls_y)

	function reset_btn.on_click()
		S:queue("GUIButtonCommon")
		self:reset()
	end

	self.reset_button = reset_btn

	self.back:add_child(reset_btn)

	local done_btn = GGOptionsButton:new(_("BUTTON_DONE"))

	done_btn.scale = V.v(0.62, 0.62)
	done_btn.anchor = V.v(done_btn.size.x / 2, done_btn.size.y / 2)
	done_btn.pos = V.v(NATIVE_W / 2 * rs + 135 * rs, controls_y)

	function done_btn.on_click()
		S:queue("GUIButtonCommon")
		self:save()
		self:hide()
	end

	self.done_button = done_btn

	self.back:add_child(done_btn)
	self:set_default_data(default_data)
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
	if self._fullscreen_style and not self.hidden then
		return
	end

	self:load()
	self:mark_clean()

	if not self._fullscreen_style then
		EditablePanelView.super.show(self)

		return
	end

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

	if not self._fullscreen_style then
		EditablePanelView.super.hide(self)

		return
	end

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
