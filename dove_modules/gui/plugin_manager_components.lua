-- 插件管理器的 UI 组件（PluginActionButton / PluginToggleButton / PluginCard / PluginSearchBox）
local class = require("middleclass")
local V = require("lib.klua.vector")
local S = require("sound_db")
local storage = require("all.storage")
local plugin_paths = require("plugin_paths")
local km = require("lib.klua.macros")
local F = require("lib.klove.font_db")
local G = love.graphics
local i18n = require("i18n")
local utf8_util = require("lib.utf8_utils")
local utf8 = require("utf8")

require("gg_views_custom")
require("lib.klua.table")

-- ─────────────────────────────────────────────
-- PluginLabel：缓存换行结果
-- GGLabel 在绘制垂直居中的文本时每帧都会调用 get_wrap_lines，
-- LÖVE 的 Font:getWrap 每次返回新的 lines 表，插件管理器同时存在的
-- 标签数量较多，会形成持续的 GC 压力。这里只缓存文本/字体/宽度
-- 未变化时的换行结果，插件管理器内部不会原地修改返回的 lines 表。
-- ─────────────────────────────────────────────
PluginLabel = class("PluginLabel", GGLabel)

function PluginLabel:get_wrap_lines()
	self:_load_font()

	local font = self.font
	local text = self.text
	local wrap_width = self.text_size.x * self._font_scale
	local cache = self._wrap_cache

	if cache and cache.font == font and cache.text == text and cache.width == wrap_width then
		return cache.w, cache.n, cache.lines
	end

	local width, lines = font:getWrap(text, wrap_width)

	width = width / self._font_scale

	local n = #lines

	if not cache then
		cache = {}
		self._wrap_cache = cache
	end

	cache.font, cache.text, cache.width, cache.w, cache.n, cache.lines = font, text, wrap_width, width, n, lines

	return width, n, lines
end

--- 插件管理器标签的自动缩字号。
--- GGLabel 原本从配置字号起每降 0.5 就新建字体并重排一次，首次打开时
--- 大量标签同时触发，字体创建开销非常明显。这里参考 hero_room_view 的
--- do_fit_lines_fast：先用一次测量按线性比例估算目标字号，再用最多几次
--- 迭代收敛，并把结果按 文本/字体/尺寸 缓存，重复文案的标签直接复用。
local CJK_LOCALES = {
	ja = true,
	["zh-Hans"] = true,
	["zh-Hant"] = true
}
local FIT_SPACERS = {" ", ",", "\n", utf8.char(65292), utf8.char(12290)}
local fit_cache = {}
local fit_cache_count = 0
local FIT_CACHE_MAX = 2048

local function fit_key(label, start_size, fit_lines, fit_size)
	return table.concat({label.font_name or "", start_size, label._font_scale or 1, label.text_size.x, label.text_size.y, label.line_height, fit_lines or "", fit_size and 1 or 0, i18n.current_locale or "", label.text}, "\1")
end

local function measure_fit(label, size, fit_lines, fit_size)
	local font = F:f(label.font_name, size * label._font_scale)

	if not font then
		return false, 1
	end

	local avail = label.text_size.x * label._font_scale
	local ratio = 1
	local fits = true

	if fit_lines == 1 then
		local w = font:getWidth(label.text)

		if w > avail then
			fits = false
			ratio = math.min(ratio, avail / w)
		end

		if fit_size then
			-- 单行最终只会占一行，不需要 getWrap
			local h = font:getHeight() * label.line_height / label._font_scale

			if h > label.text_size.y and h > 0 then
				fits = false
				ratio = math.min(ratio, label.text_size.y / h)
			end
		end
	elseif fit_size or (fit_lines and fit_lines > 1) then
		local _, lines = font:getWrap(label.text, avail)
		local line_count = #lines

		if fit_lines and line_count > fit_lines then
			fits = false
			ratio = math.min(ratio, fit_lines / line_count)
		end

		if fit_size then
			local h = line_count * font:getHeight() * label.line_height / label._font_scale

			if h > label.text_size.y and h > 0 then
				fits = false
				ratio = math.min(ratio, label.text_size.y / h)
			end
		end
	end

	return fits, ratio
end

local function apply_fit(label, size, start_size, fit_lines)
	label._fitted_font_size = size
	label.font = nil
	label:_load_font()
	label._fitted_starting_font_size = start_size
	label._fitted_font = label.font
	label._fitted_lines = fit_lines
	label._fitted_fit_size = label.fit_size
	label._fitted_step = label.fit_step
	label._fitted_size = label.text_size
	label._fitted_text = label.text
end

function PluginLabel:_fit_text()
	local fit_lines = self.fit_lines
	local fit_size = self.fit_size

	if not (fit_lines or fit_size) or not self.text or self.text == "" or not self.font_name or not self.font_size or not self.text_size or self.text_size.x <= 0 then
		return GGLabel._fit_text(self)
	end

	if self._fast_fit_text == self.text then
		return GGLabel._fit_text(self)
	end

	self._fast_fit_text = self.text

	local start_size = self.font_size
	local effective_fit_lines = fit_lines

	-- 与 GGLabel:_fit_text 保持一致：非 CJK 环境下没有分隔符的长文本按单行处理
	if fit_lines and fit_lines > 1 and not CJK_LOCALES[i18n.current_locale] then
		for _, v in ipairs(FIT_SPACERS) do
			if string.find(self.text, v) then
				goto has_spacer
			end
		end

		effective_fit_lines = 1
	end

	::has_spacer::

	local key = fit_key(self, start_size, effective_fit_lines, fit_size)
	local cached = fit_cache[key]

	if cached then
		apply_fit(self, cached, start_size, effective_fit_lines)
		return
	end

	local fits, ratio = measure_fit(self, start_size, effective_fit_lines, fit_size)
	local fitted = start_size
	local fitted_ok = fits

	if not fits then
		local size = math.max(1, math.ceil(start_size * ratio))

		if size >= start_size then
			size = math.max(1, start_size - self.fit_step)
		end

		for _ = 1, 4 do
			local ok, r = measure_fit(self, size, effective_fit_lines, fit_size)

			fitted = size
			fitted_ok = ok

			if ok then
				break
			end

			local next_size = math.max(1, math.ceil(size * r))

			if next_size >= size then
				next_size = math.max(1, size - self.fit_step)
			end

			size = next_size
		end
	end

	if not fitted_ok then
		return GGLabel._fit_text(self)
	end

	if fit_cache_count >= FIT_CACHE_MAX then
		fit_cache = {}
		fit_cache_count = 0
	end

	fit_cache[key] = fitted
	fit_cache_count = fit_cache_count + 1
	apply_fit(self, fitted, start_size, effective_fit_lines)
end

-- ─────────────────────────────────────────────
-- PluginActionButton
-- ─────────────────────────────────────────────
PluginActionButton = class("PluginActionButton", KButtonNoText)

function PluginActionButton.static.footer_size(unit)
	return V.v(unit * 10, unit * 2.25)
end

function PluginActionButton:initialize(text, size, theme)
	local rs = GGLabel.static.ref_h / REF_H
	local w = size and size.x or 110
	local h = size and size.y or 34
	KButtonNoText.initialize(self, V.v(w, h))
	self.text = ""
	self._text = utf8_util.sanitize(text or "")
	self.enabled = true
	self._hover = false
	self.theme = theme
	self.colors.focused_outline = theme and theme.focus or {116, 192, 252, 255}
	if theme then
		self.default_background = theme.surface
		self.hover_background = theme.nav_hover
		self.foreground = theme.text
	end
	self.propagate_on_down = true
	self.propagate_on_up = true
	self.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, w, h, 8, 8}
	}
	self._label = PluginLabel:new(self.size)
	self._label.font_name = "body"
	self._label.font_size = 13 * rs
	self._label.text_align = "center"
	self._label.vertical_align = "middle"
	self._label.fit_lines = 1
	self._label.fit_size = true
	self._label.propagate_on_click = true
	self._label.propagate_on_down = true
	self._label.propagate_on_up = true
	self:add_child(self._label)
	self:_refresh()
end

function PluginActionButton:set_text(text)
	self._text = utf8_util.sanitize(text)
	self:_refresh()
end

function PluginActionButton:set_enabled(v)
	self.enabled = v ~= false
	self:_refresh()
end

function PluginActionButton:_draw_self()
	KButtonNoText._draw_self(self)
	if self.border_color then
		G.setColor_old(unpack(self.border_color))
		G.rectangle("line", 0.5, 0.5, self.size.x - 1, self.size.y - 1, self.shape.args[6], self.shape.args[7])
	end
end

function PluginActionButton:_refresh()
	if not self.enabled then
		local theme = self.theme
		self.colors.background = theme and theme.surface or {45, 58, 72, 180}
		self._label.colors.text = theme and theme.disabled_text or {151, 165, 180, 220}
	elseif self._hover then
		self.colors.background = self.hover_background or {43, 87, 127, 255}
		self._label.colors.text = self.foreground or {244, 249, 255, 255}
	else
		self.colors.background = self.default_background or {39, 55, 73, 255}
		self._label.colors.text = self.foreground or {228, 236, 245, 255}
	end
	self._label.text = self._text
end

function PluginActionButton:on_enter()
	if not self.colors then
		return
	end
	self._hover = true
	self:_refresh()
end

function PluginActionButton:on_exit()
	if not self.colors then
		return
	end
	self._hover = false
	self:_refresh()
end

function PluginActionButton:on_click(button, x, y, istouch, moved)
	if not self.enabled or moved then
		return
	end
	S:queue("GUIButtonCommon")
	if self.on_press then
		self:on_press()
	end
end

function PluginActionButton:on_keypressed(key, isrepeat)
	if not isrepeat and (key == "return" or key == "kpenter" or key == "space") then
		self:on_click()
		return true
	end
end

local ButtonStrip = class("ButtonStrip", KView)

function ButtonStrip:initialize(width, button_h, gap, items, label_key, track_h, configure_button, font_size, theme)
	KView.initialize(self, V.v(width, button_h))
	self.clip = true
	self.content = KView:new(V.v(0, button_h))
	self.content.propagate_on_down = true
	self.content.propagate_on_up = true
	self:add_child(self.content)

	local scale = GGLabel.static.font_scale
	local font = F:f("body", (font_size or 13 * GGLabel.static.ref_h / REF_H) * scale)
	local widths = {}
	local min_total = 0
	for i, item in ipairs(items) do
		local button_w = math.min(width, math.max(button_h, font:getWidth(item[label_key]) / scale + gap * 4))

		widths[i] = button_w
		min_total = min_total + button_w
	end

	local available = width - gap * (#items - 1)
	local fits = min_total <= available
	local shared_width = 0
	if fits then
		local sorted_widths = table.clone(widths)

		table.sort(sorted_widths)
		shared_width = available / #items
		for i = #items, 2, -1 do
			if sorted_widths[i] <= shared_width then
				break
			end

			available = available - sorted_widths[i]
			shared_width = available / (i - 1)
		end
	end

	local x = 0
	for i, item in ipairs(items) do
		local button_w = math.max(widths[i], shared_width)
		local button = PluginActionButton:new(item[label_key], V.v(button_w, button_h), theme)
		button.pos.x = x
		button.on_focus = function(view)
			self:reveal(view)
		end
		configure_button(button, item)
		self.content:add_child(button)
		x = x + button_w + gap
	end

	self.content.size.x = fits and width or x - gap
	self.scroll_range = math.max(0, self.content.size.x - width)
	if self.scroll_range > 0 then
		local bar_h = track_h * 0.5
		local track = KView:new(V.v(width, track_h))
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
			local bg = theme and theme.well or {38, 43, 51}
			local fg = theme and theme.muted or {92, 125, 163}
			G.setColor(bg[1] / 255, bg[2] / 255, bg[3] / 255, a)
			G.rectangle("fill", 0, y, view.size.x, bar_h, radius, radius)
			G.setColor(fg[1] / 255, fg[2] / 255, fg[3] / 255, a)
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
end

function ButtonStrip:set_offset(offset)
	self.content.pos.x = -math.max(0, math.min(self.scroll_range, offset))
end

function ButtonStrip:reveal(button)
	local offset = -self.content.pos.x
	local left = button.pos.x
	local right = left + button.size.x
	self:set_offset(math.max(right - self.size.x, math.min(left, offset)))
end

function ButtonStrip:draw()
	if self.scroll_range == 0 then
		self:_draw_children()
		return
	end

	local scissor = {G.getScissor()}
	local canvas = G.getCanvas()
	local dpi = canvas and canvas:getDPIScale() or love.window.getDPIScale()
	local x, y = G.transformPoint(0, 0)
	local right, bottom = G.transformPoint(self.size.x, self.size.y)
	local left, top = math.floor(x * dpi), math.floor(y * dpi)
	G.intersectScissor(left / dpi, top / dpi, (math.ceil(right * dpi) - left) / dpi, (math.ceil(bottom * dpi) - top) / dpi)
	self:_draw_children()
	G.setScissor(unpack(scissor))
end

function ButtonStrip:on_down(button, x, y)
	if button == 1 and self.scroll_range > 0 then
		self.drag = {
			x = x,
			y = y,
			offset = -self.content.pos.x
		}
	end
	return true
end

function ButtonStrip:on_up()
	self.drag = nil
	return true
end

function ButtonStrip:on_scroll(button)
	local offset = -self.content.pos.x
	local direction = button == "wu" and -1 or 1
	self:set_offset(offset + direction * self.size.x * 0.3)
	return offset == -self.content.pos.x
end

function ButtonStrip:update(dt)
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

local SWITCH_ASPECT = 1.85
local SWITCH_TEXTURE_SIZE = 64
local SWITCH_TEXTURE_HEIGHT = SWITCH_TEXTURE_SIZE * 7 / 8
local switch_images = {}

for state, color in ipairs({{0.12, 0.52, 0.37}, {185 / 255, 50 / 255, 45 / 255}}) do
	local width = SWITCH_TEXTURE_SIZE * 2
	local radius = SWITCH_TEXTURE_HEIGHT / 2
	local end_center = radius * (SWITCH_ASPECT - 1)
	local data = love.image.newImageData(width, SWITCH_TEXTURE_SIZE)
	data:mapPixel(function(x, y)
		local dx = x + 0.5 - width / 2
		local dy = y + 0.5 - SWITCH_TEXTURE_SIZE / 2
		local track_x = math.max(0, math.abs(dx) - end_center)
		local track_alpha = km.clamp(0, 1, radius + 0.5 - math.sqrt(track_x * track_x + dy * dy))
		local dot_x = dx - end_center
		local dot_alpha = km.clamp(0, 1, radius * 0.72 + 0.5 - math.sqrt(dot_x * dot_x + dy * dy))
		return color[1] + (0.95 - color[1]) * dot_alpha, color[2] + (0.97 - color[2]) * dot_alpha, color[3] + (0.99 - color[3]) * dot_alpha, track_alpha
	end)
	local levels = {data}
	while width > 1 do
		local source = levels[#levels]
		local height = source:getHeight()
		width = width / 2
		local level = love.image.newImageData(width, math.max(1, height / 2))
		level:mapPixel(function(x, y)
			local left, top = x * 2, y * 2
			local bottom = math.min(top + 1, height - 1)
			local r1, g1, b1, a1 = source:getPixel(left, top)
			local r2, g2, b2, a2 = source:getPixel(left + 1, top)
			local r3, g3, b3, a3 = source:getPixel(left, bottom)
			local r4, g4, b4, a4 = source:getPixel(left + 1, bottom)
			return (r1 + r2 + r3 + r4) / 4, (g1 + g2 + g3 + g4) / 4, (b1 + b2 + b3 + b4) / 4, (a1 + a2 + a3 + a4) / 4
		end)
		levels[#levels + 1] = level
	end
	local img = G.newImage(levels)
	img:setFilter("linear", "linear")
	img:setMipmapFilter("linear")
	switch_images[state] = img
end

local BooleanSwitch = class("BooleanSwitch", KView)
BooleanSwitch.static.height_scale = 1.2

function BooleanSwitch:initialize(height, value, on_change, theme)
	local scaled_height = height * BooleanSwitch.height_scale
	KView.initialize(self, V.v(scaled_height * SWITCH_ASPECT, scaled_height))
	self.value = value
	self.propagate_on_click = true
	self.propagate_on_down = true
	self.propagate_on_up = true
	if on_change then
		self.colors.focused_outline = theme and theme.focus or {116, 192, 252, 255}
		self.on_click = function(view, button, x, y, istouch, moved)
			if moved then
				return
			end
			S:queue("GUIButtonCommon")
			view.value = not view.value
			on_change(view.value)
		end
		self.on_keypressed = PluginActionButton.on_keypressed
	end
end

function BooleanSwitch:_draw_self()
	local r, g, b, a = G.getColor()
	local scale = self.size.y / SWITCH_TEXTURE_HEIGHT
	local draw_scale_x = self.value and scale or -scale
	G.setColor(1, 1, 1, a)
	G.draw(switch_images[self.value and 1 or 2], self.size.x / 2, self.size.y / 2, 0, draw_scale_x, scale, SWITCH_TEXTURE_SIZE, SWITCH_TEXTURE_SIZE / 2)
	G.setColor(r, g, b, a)
end

local function visible_rows(list)
	local margin = list.cull_margin or 0
	local top = -list.scroll_origin_y - margin
	local bottom = -list.scroll_origin_y + list.size.y + margin
	local first = 1

	for i, row in ipairs(list.children) do
		if row.pos.y >= bottom then
			return first, i - 1
		end
		if row.pos.y + row.size.y <= top then
			first = i + 1
		elseif row.load_cards and not row.hidden then
			row:load_cards()
		end
	end

	return first, #list.children
end

local function draw_visible_rows(self)
	local first, last = visible_rows(self)
	local px, py = 0, 0
	for i = first, last do
		local row = self.children[i]
		if not row.hidden then
			G.translate(row.pos.x - px, row.pos.y - py)
			row:draw()
			px, py = row.pos.x, row.pos.y
		end
	end
	G.translate(-px, -py)
end

---在绘制前集中完成可见文字的排版，避免绘制中反复更新字体纹理。
local function prepare_labels(parent)
	local first, last = 1, #parent.children
	if parent._draw_children == draw_visible_rows then
		first, last = visible_rows(parent)
	end

	for i = first, last do
		local child = parent.children[i]
		if not child.hidden then
			if child:isInstanceOf(GGLabel) then
				child:_load_font()
				child:_fit_text()
			else
				prepare_labels(child)
			end
		end
	end
end

local function add_panel_header(panel, title, on_close, theme)
	local rs = GGLabel.static.ref_h / REF_H
	local width = panel.size.x
	local base_height = 44 * rs
	local size_scale = 1.2
	local height = base_height * size_scale
	local close_h = base_height * 0.7
	local close_w = close_h * 1.6 * size_scale
	local close_x = width - 24 * rs - (close_w - close_h) / 2
	local title_x = 20 * rs
	local title_right = on_close and close_x - close_w / 2 - base_height / 4 or width - title_x
	local surface = theme and theme.surface or {37, 38, 43, 255}
	local border = theme and theme.border or {55, 58, 64, 255}
	local header = KView:new(V.v(width, height))
	local divider = KView:new(V.v(width, rs))
	local label = PluginLabel:new(V.v(title_right - title_x, height))

	header.colors.background = surface
	divider.colors.background = border
	divider.pos.y = height - rs
	header:add_child(divider)

	label.pos.x = title_x
	label.font_name = "sans_bold"
	label.font_size = 18 * rs
	label.text_align = "left"
	label.vertical_align = "middle"
	label.colors.text = theme and theme.title or {242, 247, 252, 255}
	label.text = title
	label.fit_lines = 1
	label.fit_size = true
	header:add_child(label)

	if on_close then
		local close = PluginActionButton:new("×", V.v(close_w, close_h * size_scale), theme)

		close._label.font_size = 13 * rs
		close.hint = _("LAUNCHER_CLOSE")
		close.default_background = theme and theme.surface or {43, 47, 54, 255}
		close.hover_background = theme and theme.nav_hover or {58, 77, 98, 255}
		close.foreground = theme and theme.text or {193, 194, 197, 255}
		close.border_color = border
		close:_refresh()
		close.pos = V.v(close_x, height / 2)
		close:set_anchor_to_center()
		close.on_press = on_close
		header:add_child(close)
	end

	panel:add_child(header)

	return header
end

PluginSegmentedButton = class("PluginSegmentedButton", KView)

function PluginSegmentedButton:initialize(labels, size, on_select, theme)
	KView.initialize(self, size)

	local inset = size.y / 9
	local radius = size.y / 3
	local segment_h = size.y - 2 * inset
	local segment_w = (size.x - 3 * inset) / 2

	self.theme = theme
	self.colors.background = theme and theme.well or {43, 47, 54, 255}
	self.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, size.x, size.y, radius, radius}
	}
	self.segments = {}

	for index, text in ipairs(labels) do
		local segment = PluginActionButton:new(text, V.v(segment_w, segment_h), theme)
		segment.pos = V.v(inset + (index - 1) * (segment_w + inset), inset)
		segment._label.font_name = "sans_bold"
		segment._label.text_offset.x = inset / 2
		segment._label.text_size = V.v(segment_w - inset, segment_h)
		segment.shape.args[6] = segment_h / 3
		segment.shape.args[7] = segment.shape.args[6]
		segment.on_press = function()
			if self.selected ~= index then
				on_select(index)
			end
		end

		self.segments[index] = segment
		self:add_child(segment)
	end

	self:set_selection(1)
end

function PluginSegmentedButton:set_selection(selected)
	if self.selected == selected then
		return
	end

	self.selected = selected

	for index, segment in ipairs(self.segments) do
		local active = index == selected

		local theme = self.theme
		segment.default_background = active and (theme and theme.selected or {34, 105, 177, 255}) or {0, 0, 0, 0}
		segment.hover_background = active and (theme and theme.selected_hover or {39, 111, 184, 255}) or (theme and theme.nav_hover or {62, 69, 81, 255})
		segment.foreground = active and (theme and theme.accent_text or {250, 252, 255, 255}) or (theme and theme.text or {205, 211, 220, 255})
		segment.border_color = active and theme and theme.selected_border or nil
		segment:_refresh()
	end
end

-- ─────────────────────────────────────────────
-- PluginToggleButton
-- ─────────────────────────────────────────────
PluginToggleButton = class("PluginToggleButton", KButtonNoText)

function PluginToggleButton:initialize(initial_value, size, label_font, theme)
	local rs = GGLabel.static.ref_h / REF_H
	local w = size and size.x or 84
	local h = size and size.y or 36
	self._label_font = label_font or 16
	KButtonNoText.initialize(self, V.v(w, h))
	self.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, w, h, 9, 9}
	}
	self.value = initial_value ~= false
	self._hover = false
	self.theme = theme
	self.colors.focused_outline = theme and theme.focus or {116, 192, 252, 255}
	self.propagate_on_down = true
	self.propagate_on_up = true
	self._label = PluginLabel:new(self.size)
	self._label.font_name = "body"
	self._label.font_size = self._label_font * rs
	self._label.text_align = "center"
	self._label.vertical_align = "middle"
	self._label.propagate_on_click = true
	self._label.propagate_on_down = true
	self._label.propagate_on_up = true
	self._enable_text = _("PLUGIN_MGR_ENABLED")
	self._disable_text = _("PLUGIN_MGR_DISABLED")
	self:add_child(self._label)
	self:_refresh()
end

function PluginToggleButton:set_value(v)
	self.value = v
	self:_refresh()
	if self.on_change then
		self:on_change(v)
	end
end

function PluginToggleButton:_refresh()
	local theme = self.theme
	if theme then
		self.colors.background = self._hover and theme.nav_hover or theme.surface
		self._label.colors.text = self.value and theme.accent_text or theme.text
	elseif self.value then
		self.colors.background = self._hover and {48, 105, 151, 255} or {34, 75, 112, 255}
		self._label.colors.text = {215, 238, 255, 255}
	else
		self.colors.background = self._hover and {55, 72, 90, 255} or {37, 51, 67, 255}
		self._label.colors.text = {186, 202, 217, 255}
	end
	self._label.text = self.value and self._enable_text or self._disable_text
end

function PluginToggleButton:on_enter()
	if not self.colors then
		return
	end
	self._hover = true
	self:_refresh()
end

function PluginToggleButton:on_exit()
	if not self.colors then
		return
	end
	self._hover = false
	self:_refresh()
end

function PluginToggleButton:on_click(button, x, y, istouch, moved)
	if moved then
		return
	end
	S:queue("GUIButtonCommon")
	self:set_value(not self.value)
end

PluginToggleButton.on_keypressed = PluginActionButton.on_keypressed

-- ─────────────────────────────────────────────
-- PluginCard：插件管理器 / 商店的卡片视图
-- ─────────────────────────────────────────────
local CARD_PAD = 12
local CARD_CONTENT_H = 112
PluginCard = class("PluginCard", KView)

function PluginCard.get_body_h(wide)
	return wide and CARD_CONTENT_H or CARD_CONTENT_H + 3 * CARD_PAD
end

local function open_plugin_config(opts)
	local config_path = plugin_paths.plugin_config_path(opts.plugin_data.config.entry)
	local manager = opts.manager
	local function read_current_config()
		if manager then
			local pending = manager:_get_pending_config(opts.plugin_data.config.entry)
			if pending then
				return pending
			end
		end
		return plugin_paths.load_plugin_config(opts.plugin_data.config.entry)
	end
	local config = read_current_config()
	if not config then
		manager:_set_status(_("LAUNCHER_PLUGIN_CONFIG_INVALID"), 0)
		return
	end
	local controller = opts._controller
	if not manager._keyboard then
		require("dove_modules.gui.numeric_keyboard_view")
		local keyboard = NumericKeyboardView:new(controller.size.x, controller.size.y)
		keyboard.responder_setter = function(view)
			controller:set_responder(view)
		end
		controller:add_child(keyboard)
		manager._keyboard = keyboard
	end
	local editable_panel_view = require("dove_modules.gui.editable_panel_view")
	local config_view = editable_panel_view:new(opts._sw, opts._sh, utf8_util.sanitize(opts.title), manager._keyboard, controller, nil, true, opts.theme)
	config_view._config_path = config_path
	function config_view:load()
		local data = table.clone(read_current_config() or config)
		data.__config_ui = nil
		self.data_group:set_all_data(data)
	end
	function config_view:save()
		local cfg = read_current_config() or {}
		for k, v in pairs(self.data_group:get_all_data()) do
			cfg[k] = v
		end
		if manager then
			local disk_config = plugin_paths.load_plugin_config(opts.plugin_data.config.entry)
			if type(disk_config) == "table" and table.deepequal(cfg, disk_config) then
				manager:_clear_pending_config(opts.plugin_data.config.entry)
			else
				manager:_set_pending_config(opts.plugin_data.config.entry, cfg)
			end
		else
			storage:write_lua(config_path, cfg)
		end
	end
	config_view:set_key_label_map(config.key_label_map or {})
	if type(config.key_order_list) == "table" then
		config_view:set_key_order_list(config.key_order_list)
	end
	if type(config.__config_ui) == "table" then
		config_view:set_config_ui(config.__config_ui)
	end
	if type(config.__default_config) == "table" then
		config_view:set_default_data(config.__default_config)
	end
	manager:add_child(config_view)
	config_view:show()
end

local CATEGORY_ICON_COLOR = {250, 250, 252, 255}

local function draw_category_icon(paths, x, y, size, color)
	local _, _, _, alpha = G.getColor()

	G.push("all")
	G.translate(x, y)
	G.scale(size / 16)
	G.setColor(color[1] / 255, color[2] / 255, color[3] / 255, color[4] * alpha / 255)
	G.setLineWidth(1.5)

	for _, path in ipairs(paths) do
		G.line(path)
	end

	G.pop()
end

local function fit_card_text(label, text, line_count, suffix)
	local scale = GGLabel.static.font_scale
	local font = F:f(label.font_name, label.font_size * scale)
	local width = label.text_size.x * scale
	if line_count == 1 then
		if suffix then
			width = width - font:getWidth("  " .. suffix)
		end
		local line = text:match("^[^\n]*")
		if line ~= text or font:getWidth(line) > width then
			while line ~= "" and font:getWidth(line .. "…") > width do
				line = line:sub(1, utf8.offset(line, -1) - 1)
			end
			if suffix and line == "" then
				label.fit_lines = 1
				label.text = suffix
				return
			end
			line = line .. "…"
		end
		label.text = suffix and line .. "  " .. suffix or line
		return
	end
	local _, lines = font:getWrap(text, width)
	if #lines > line_count then
		local line = lines[line_count]
		while line ~= "" and font:getWidth(line .. "…") > width do
			line = line:sub(1, utf8.offset(line, -1) - 1)
		end
		lines[line_count] = line .. "…"
	end
	label.text = table.concat(lines, "\n", 1, math.min(line_count, #lines))
end

local function blend_card_color(base, status, weight)
	local color = {}
	for channel = 1, 4 do
		color[channel] = base[channel] + (status[channel] - base[channel]) * weight
	end
	return color
end

function PluginCard:initialize(opts, w, wide)
	local theme = opts.theme
	local rs = GGLabel.static.ref_h / REF_H
	local body_y = opts.cover_h
	local h = PluginCard.get_body_h(wide) * rs + body_y
	local pad = CARD_PAD * rs
	local cover_h = opts.side_cover and h - 2 * pad or body_y
	local cover_w = opts.side_cover and math.min(cover_h * 16 / 9, w / 4) or w
	local text_x = opts.side_cover and cover_w + 2 * pad or pad
	local actions = {}
	if opts.show_toggle and opts.plugin_data.has_plugin_config then
		actions[#actions + 1] = {
			text = _("PLUGIN_MGR_BTN_CONFIGURE"),
			on_press = function()
				open_plugin_config(opts)
			end
		}
	end
	for _, action in ipairs(opts.actions or {}) do
		actions[#actions + 1] = action
	end
	local has_controls = opts.show_toggle or #actions > 0
	local side_controls = wide and has_controls
	local controls_x = w * 2 / 3
	local text_right = (side_controls and controls_x or w) - pad
	KView.initialize(self, V.v(w, h))
	self.opts = opts
	self._base_bg = opts.bg_color or {37, 38, 43, 255}
	self._hover_bg = opts.hover_bg_color or {42, 43, 49, 255}
	if theme then
		local weight = theme.title[1] < theme.surface[1] and 0.25 or 0.65
		self._base_bg = opts.bg_color and blend_card_color(theme.surface, opts.bg_color, weight) or theme.surface
		self._hover_bg = opts.hover_bg_color and blend_card_color(theme.card_hover, opts.hover_bg_color, weight) or theme.card_hover
	end
	self._default_hover_bg = self._hover_bg
	self.colors.background = {self._base_bg[1], self._base_bg[2], self._base_bg[3], self._base_bg[4]}
	self.propagate_on_down = true
	self.propagate_on_up = true
	self.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, w, h, 10 * rs, 10 * rs}
	}
	if opts.on_open then
		self.on_click = function(_, _, _, _, _, moved)
			if moved then
				return
			end
			S:queue("GUIButtonCommon")
			opts.on_open()
		end
	end

	if cover_h > 0 then
		local cover = KView:new(V.v(cover_w, cover_h))
		if opts.side_cover then
			cover.pos = V.v(pad, pad)
		end
		cover.propagate_on_click = true
		cover.propagate_on_down = true
		cover.propagate_on_up = true
		cover.colors.background = theme and theme.well or {26, 27, 32, 255}
		cover._draw_self = function(view)
			KView._draw_self(view)
			local local_image = opts.cover_cache[opts.cover_key]
			local image = local_image or ((not opts.cover_key or local_image == false) and opts.cover_cache[opts.cover_remote_key])
			if image then
				local iw, ih = image:getDimensions()
				G.setColor(1, 1, 1)
				if opts.side_cover then
					local scale = math.min(cover_w / iw, cover_h / ih)
					G.draw(image, (cover_w - iw * scale) / 2, (cover_h - ih * scale) / 2, 0, scale)
				else
					local scale = math.max(cover_w / iw, cover_h / ih)
					local crop_w, crop_h = cover_w / scale, cover_h / scale
					view.quad:setViewport((iw - crop_w) / 2, (ih - crop_h) / 2, crop_w, crop_h, iw, ih)
					G.draw(image, view.quad, 0, 0, 0, scale)
				end
			else
				local x, y = cover_w / 2, cover_h / 2
				local d = math.min(cover_w, cover_h) / 11
				G.setColor_old(unpack(theme and theme.muted or {104, 110, 121, 255}))
				G.rectangle("line", x - d, y - d * 0.72, d * 2, d * 1.44, d / 5)
				G.line(x - d * 0.75, y + d * 0.39, x - d * 0.28, y - d * 0.14, x + d * 0.08, y + d * 0.21, x + d * 0.41, y - d * 0.11, x + d * 0.75, y + d * 0.39)
				G.circle("fill", x + d * 0.45, y - d * 0.38, d / 10)
			end
			if not opts.side_cover then
				local radius = 10 * rs
				G.setColor_old(unpack(theme and theme.panel or {26, 27, 30, 255}))
				for side = 1, -1, -2 do
					local edge = side == 1 and 0 or cover_w
					local corner = side * radius
					G.polygon("fill", edge, 0, edge, radius, edge + corner * 0.134, radius / 2, edge + corner * 0.293, radius * 0.293, edge + corner / 2, radius * 0.134, edge + corner, 0)
				end
			end
		end
		if not opts.side_cover then
			cover.quad = G.newQuad(0, 0, 1, 1, 1, 1)
		end
		self.cover = cover
		self:add_child(cover)
	end

	local accent = KView:new(V.v(3 * rs, 15 * rs))
	accent.pos = V.v(text_x, body_y + 92 * rs)
	accent.hidden = not opts.accent_state
	if opts.accent_state == "on" then
		accent.colors.background = {55, 185, 80, 235}
	elseif opts.accent_state == "off" then
		accent.colors.background = {185, 50, 45, 210}
	elseif opts.accent_state then
		accent.colors.background = {227, 190, 68, 235}
	end
	self:add_child(accent)
	self._accent = accent

	local small_font = F:f("sans", 12 * GGLabel.static.font_scale * rs)
	local right = table.concat({opts.version or "", opts.package_size or ""}, "  "):match("^%s*(.-)%s*$")
	local text_w = text_right - text_x
	local store_card = opts.version and not opts.show_toggle
	local title_right = store_card and w - pad or text_right
	local title_w = title_right - text_x
	local right_w = right ~= "" and math.min(title_w * 0.45, small_font:getWidth(right) / GGLabel.static.font_scale + pad / 2) or 0
	local name_w = title_w - right_w - (store_card and pad / 2 or 0)
	local name_lbl = PluginLabel:new(V.v(name_w, 23 * rs))
	name_lbl.font_name = "sans_bold"
	name_lbl.font_size = 16 * rs
	name_lbl.text_align = "left"
	name_lbl.vertical_align = "middle"
	name_lbl.colors.text = theme and theme.title or {242, 247, 252, 255}
	fit_card_text(name_lbl, utf8_util.sanitize(opts.title or "?"), 1)
	name_lbl.pos = V.v(text_x, body_y + 8 * rs)
	name_lbl.propagate_on_click = true
	self:add_child(name_lbl)

	if right ~= "" then
		local detail_lbl = PluginLabel:new(V.v(right_w, 23 * rs))
		detail_lbl.font_name = "sans"
		detail_lbl.font_size = 12 * rs
		detail_lbl.text_align = "right"
		detail_lbl.vertical_align = "middle"
		detail_lbl.colors.text = theme and theme.muted or {144, 146, 150, 255}
		detail_lbl.pos = V.v(title_right - right_w, body_y + 8 * rs)
		detail_lbl.propagate_on_click = true
		fit_card_text(detail_lbl, store_card and opts.version or right, 1, store_card and opts.package_size)
		self:add_child(detail_lbl)
	end

	local meta_h = 17 * rs
	local meta_x, meta_y = text_x, body_y + 32 * rs

	if opts.category then
		local category = opts.category
		local chip = KView:new(V.v(meta_h, meta_h))
		local radius = meta_h / 4
		local icon_inset = meta_h / 10

		chip.pos = V.v(text_x, meta_y)
		chip.colors.background = category.badge_color
		chip.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, meta_h, meta_h, radius, radius}
		}
		chip.propagate_on_click = true
		chip.propagate_on_down = true
		chip.propagate_on_up = true
		chip._draw_self = function(view)
			KView._draw_self(view)
			draw_category_icon(category.icon, icon_inset, icon_inset, meta_h - 2 * icon_inset, CATEGORY_ICON_COLOR)
		end

		self:add_child(chip)
		meta_x = text_x + meta_h + pad / 3
	end

	local meta_lbl = PluginLabel:new(V.v(text_right - meta_x, meta_h))
	meta_lbl.font_name = "sans"
	meta_lbl.font_size = 12 * rs
	meta_lbl.text_align = "left"
	meta_lbl.vertical_align = "middle"
	meta_lbl.colors.text = theme and theme.text or {154, 204, 163, 255}
	fit_card_text(meta_lbl, utf8_util.sanitize(opts.meta or ""), 1)
	meta_lbl.pos = V.v(meta_x, meta_y)
	meta_lbl.propagate_on_click = true
	self:add_child(meta_lbl)

	local desc_lbl = PluginLabel:new(V.v(text_w, 36 * rs))
	desc_lbl.font_name = "sans"
	desc_lbl.font_size = 13 * rs
	desc_lbl.text_align = "left"
	desc_lbl.vertical_align = "top"
	desc_lbl.colors.text = theme and theme.text or {193, 194, 197, 255}
	desc_lbl.line_height = 1.2
	fit_card_text(desc_lbl, utf8_util.safe_label_desc(opts.desc or ""), 2)
	desc_lbl.pos = V.v(text_x, body_y + 50 * rs)
	desc_lbl.propagate_on_click = true
	self:add_child(desc_lbl)

	local status_indent = accent.hidden and text_x or text_x + 6 * rs
	local status_lbl = PluginLabel:new(V.v(text_right - status_indent, 16 * rs))
	status_lbl.font_name = "sans"
	status_lbl.font_size = 12 * rs
	status_lbl.text_align = "left"
	status_lbl.vertical_align = "middle"
	status_lbl.colors.text = theme and theme.muted or {144, 146, 150, 255}
	local status = opts.status and opts.status ~= "" and opts.status or opts.activity or ""
	fit_card_text(status_lbl, utf8_util.sanitize(status), 1)
	status_lbl.pos = V.v(status_indent, body_y + 91 * rs)
	status_lbl.propagate_on_click = true
	self:add_child(status_lbl)

	local footer_y = body_y + CARD_CONTENT_H * rs
	if not wide then
		local width = w - 2 * rs
		local controls_h = has_controls and h - footer_y - rs or rs
		local controls = KView:new(V.v(width, controls_h))
		controls.pos = V.v(rs, footer_y)
		controls.colors.background = theme and theme.panel or {55, 58, 64, 255}
		controls.propagate_on_click = true
		controls.propagate_on_down = true
		controls.propagate_on_up = true
		if has_controls then
			local radius = self.shape.args[6] - rs
			local vertices = {0, 0, width, 0}
			for side = 0, 1 do
				local center_x = side == 0 and width - radius or radius
				for segment = 0, 6 do
					local angle = (side + segment / 6) * math.pi / 2
					vertices[#vertices + 1] = center_x + math.cos(angle) * radius
					vertices[#vertices + 1] = controls_h - radius + math.sin(angle) * radius
				end
			end
			controls.shape = {
				name = "polygon",
				args = {"fill", vertices}
			}
		end
		self:add_child(controls)
	end

	local action_gap = pad / 3
	local action_h = side_controls and pad * 3 or 21 * rs
	local action_left = side_controls and controls_x + pad / 2 or pad
	local action_right = w - pad
	local action_y = side_controls and h - action_h - pad - action_gap or footer_y + 7 * rs
	local track_h = side_controls and pad / 2 or h - action_y - action_h - action_gap / 2 - rs
	if opts.show_toggle then
		local toggle = BooleanSwitch:new(side_controls and action_h * 0.75 or action_h, opts.enabled ~= false, opts.on_toggle, theme)
		toggle.hint = _("LAUNCHER_HINT_PLUGIN_TOGGLE")
		if side_controls then
			toggle.pos = V.v(action_right - toggle.size.x, pad)
		else
			toggle.pos = V.v(action_right - toggle.size.x, action_y + (action_h - toggle.size.y) / 2)
			action_right = toggle.pos.x - action_gap
		end
		self:add_child(toggle)
	end

	if #actions > 0 then
		local strip = ButtonStrip:new(action_right - action_left, action_h, action_gap, actions, "text", track_h, function(btn, action)
			btn.default_background = theme and (action.primary and theme.accent or theme.surface) or {37, 38, 43, 255}
			btn.hover_background = theme and theme.nav_hover or {44, 58, 75, 255}
			btn.foreground = action.primary and (theme and theme.title or {116, 192, 252, 255}) or (theme and theme.text or {193, 194, 197, 255})
			btn.border_color = theme and theme.border or {55, 58, 64, 255}
			btn.hint = action.hint
			btn:set_enabled(action.enabled ~= false)
			btn.on_press = action.on_press
		end, nil, theme)
		strip.pos = V.v(action_left, action_y)
		self:add_child(strip)
	end

	for _, child in ipairs(self.children) do
		local stack = {child}

		while #stack > 0 do
			local view = table.remove(stack)
			view.propagate_on_down = true
			view.propagate_on_up = true
			view.propagate_on_touch_down = true
			view.propagate_on_touch_up = true
			view.propagate_on_touch_move = true

			for _, nested in ipairs(view.children or {}) do
				stack[#stack + 1] = nested
			end
		end
	end
end

function PluginCard:_draw_children()
	KView._draw_children(self)
	local rs = GGLabel.static.ref_h / REF_H
	local theme = self.opts.theme
	local color = self._hovered and (theme and theme.selected_border or {77, 131, 177, 255}) or (theme and theme.border or {62, 64, 72, 255})
	G.setColor_old(unpack(color))
	G.rectangle("line", rs / 2, rs / 2, self.size.x - rs, self.size.y - rs, 10 * rs, 10 * rs)
end

function PluginCard:set_dimmed(dimmed)
	local theme = self.opts.theme
	if dimmed then
		self._accent.colors.background = {80, 72, 58, 200}
		self.colors.background = theme and theme.well or {22, 32, 45, 255}
	else
		self.colors.background = {self._base_bg[1], self._base_bg[2], self._base_bg[3], self._base_bg[4]}
	end
	self._hover_bg = dimmed and (theme and theme.nav_hover or {18, 14, 10, 200}) or self._default_hover_bg
end

function PluginCard:on_enter()
	if not self.colors then
		return
	end
	self._hovered = true
	self.colors.background = {self._hover_bg[1], self._hover_bg[2], self._hover_bg[3], self._hover_bg[4]}
end

function PluginCard:on_exit()
	if not self.colors then
		return
	end
	self._hovered = false
	self.colors.background = {self._base_bg[1], self._base_bg[2], self._base_bg[3], self._base_bg[4]}
end

-- ─────────────────────────────────────────────
-- PluginSearchBox：商店搜索框（单行文本输入）
-- 走系统 IME（is_virtual_keyboard = false → setTextInput(true)），
-- 桌面端支持中文输入法选字，手机端弹出系统软键盘。
-- ─────────────────────────────────────────────
PluginSearchBox = class("PluginSearchBox", KView)

function PluginSearchBox:initialize(opts)
	local theme = opts.theme
	self.theme = theme
	local rs = GGLabel.static.ref_h / REF_H
	local w = opts.width or 320
	local h = opts.height or 32
	KView.initialize(self, V.v(w, h))
	self.colors.background = theme and theme.well or {26, 27, 30, 255}
	self.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, w, h, 6, 6}
	}
	self._controller = opts.controller
	self._placeholder = opts.placeholder or _("PLUGIN_MGR_SEARCH_PLACEHOLDER")
	self._masked = opts.masked
	self._text = ""
	self._focused = false
	self._cursor_visible = true
	self._cursor_timer = 0
	self.on_change = opts.on_change
	self.on_submit = opts.on_submit

	self._label = PluginLabel:new(V.v(w - 28, h))
	self._label.font_name = "sans"
	self._label.font_size = 13 * rs
	self._label.text_align = "left"
	self._label.vertical_align = "middle"
	self._label.fit_lines = nil
	self._label.colors.text = theme and theme.title or {241, 247, 253, 255}
	self._label.pos = V.v(10, 0)
	self._label.propagate_on_click = true
	self:add_child(self._label)
	self:_refresh()
end

function PluginSearchBox:get_text()
	return self._text
end

function PluginSearchBox:set_text(text)
	self._text = text or ""
	self:_refresh()
	if self.on_change then
		self.on_change(self._text)
	end
end

function PluginSearchBox:_refresh()
	local theme = self.theme
	if self._text ~= "" then
		self._label.colors.text = theme and theme.title or {241, 242, 245, 255}
		local text = self._masked and string.rep("•", utf8.len(self._text)) or self._text
		fit_card_text(self._label, text .. (self._focused and self._cursor_visible and "|" or ""), 1)
	elseif self._focused then
		self._label.colors.text = theme and theme.text or {193, 194, 197, 255}
		self._label.text = self._cursor_visible and "|" or ""
	else
		self._label.colors.text = theme and theme.muted or {144, 146, 150, 255}
		self._label.text = self._placeholder
	end
end

function PluginSearchBox:set_focused(focused)
	local theme = self.theme
	self._focused = focused
	self:_refresh()
	if focused then
		self.colors.background = theme and theme.well or {28, 49, 80, 255}
		if self._controller and self._controller.set_responder then
			self._controller:set_responder(self)
		end
	else
		self.colors.background = theme and theme.well or {26, 27, 30, 255}
		-- 归还 IME 焦点（关闭系统输入法，避免拦截游戏快捷键）
		if self._controller and self._controller.responder == self then
			self._controller:set_responder()
		end
	end
end

function PluginSearchBox:_draw_self()
	KView._draw_self(self)
	local theme = self.theme
	local color = self._focused and (theme and theme.selected_border or {77, 171, 247, 255}) or (theme and theme.border or {55, 58, 64, 255})
	G.setColor_old(unpack(color))
	G.rectangle("line", 0.5, 0.5, self.size.x - 1, self.size.y - 1, 6, 6)
end

function PluginSearchBox:on_click()
	S:queue("GUIButtonCommon")
	self:set_focused(true)
end

function PluginSearchBox:on_textinput(t)
	self._text = utf8_util.sub(self._text .. t, self._masked and 256 or 60)
	self:_refresh()
	if self.on_change then
		self.on_change(self._text)
	end
	return true
end

function PluginSearchBox:on_keypressed(key)
	if key == "backspace" then
		local text = self._text
		local byteoffset = utf8.offset(text, -1)

		if byteoffset then
			if byteoffset > 1 then
				self._text = string.sub(text, 1, byteoffset - 1)
			else
				self._text = ""
			end
		end
		self:_refresh()
		if self.on_change then
			self.on_change(self._text)
		end
		return true
	elseif key == "return" or key == "kpenter" then
		if not self._focused then
			self:on_click()
			return true
		end
		S:queue("GUIButtonCommon")
		self:set_focused(false)
		if self.on_submit then
			self.on_submit(self._text)
		end
		return true
	elseif key == "escape" then
		if self._text ~= "" then
			self:set_text("")
		end
		self:set_focused(false)
		return true
	end
	return false
end

function PluginSearchBox:update(dt)
	PluginSearchBox.super.update(self, dt)
	if self._focused then
		self._cursor_timer = self._cursor_timer + dt

		if self._cursor_timer >= 0.5 then
			self._cursor_timer = 0
			self._cursor_visible = not self._cursor_visible
			self:_refresh()
		end
	end
end

local function clear_hover(window)
	local view = window._last_enter_view
	window._last_enter_view = nil
	if view and view.on_exit then
		view:on_exit(window._drag_view)
	end
end

local function create_dropdown(parent, cfg)
	local theme = cfg.theme
	local panel = KView:new(V.v(cfg.width, cfg.height))

	panel.colors.background = theme and (cfg.persistent and theme.panel or theme.surface) or (cfg.persistent and {26, 27, 30, 255} or {37, 38, 43, 255})
	panel.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, cfg.width, cfg.height, 10, 10}
	}
	panel.hidden = not cfg.persistent
	panel.propagate_on_enter = cfg.persistent == true

	parent:add_child(panel)

	panel.pos = V.v(cfg.x, cfg.y)

	local cols = cfg.columns or 1
	local gap = cfg.gap or 6
	local pad = cfg.pad or 12
	local btn_h = cfg.btn_h or 32
	local min_btn_h = cfg.min_btn_h or 0
	local scroll = cfg.scrollable and btn_h < min_btn_h
	local list
	local content_w = cfg.width - pad * 2

	if scroll then
		btn_h = min_btn_h

		local list_w = cfg.width - pad * 2
		local list_h = cfg.height - pad * 2

		list = KScrollList:new(V.v(list_w, list_h))
		list.pos = V.v(pad, pad)
		list.drag_scroll_threshold = gap
		list.scroll_amount = btn_h + gap

		list:set_scroller_size(math.max(6, gap), math.max(2, gap / 2))

		list.colors.scroller_background = panel.colors.background
		list.colors.scroller_foreground = theme and theme.muted or {68, 94, 121, 255}
		content_w = list_w - list.scroller_width - 2 * list.scroller_margin - 4

		panel:add_child(list)
	end

	local btn_w

	if cols > 1 then
		btn_w = math.floor((content_w - gap * (cols - 1)) / cols)
	else
		btn_w = content_w
	end

	local buttons = {}

	for i, opt in ipairs(cfg.options) do
		local col = (i - 1) % cols
		local row = math.floor((i - 1) / cols)
		local bx = pad + col * (btn_w + gap)
		local by = pad + row * (btn_h + gap)
		local btn = PluginActionButton:new(_(opt.label), V.v(btn_w, btn_h), theme)

		btn._label.font_name = "sans"
		btn.pos = V.v(bx, by)

		if cfg.persistent then
			local icon_size = math.min(btn._label.font_size, btn_h / 2)
			local label_x = pad + icon_size + gap

			btn.default_background = theme and theme.panel or {26, 27, 30, 255}
			btn.hover_background = theme and theme.card_hover or {42, 43, 49, 255}
			btn._label.text_align = "left"
			btn._label.pos.x = label_x
			btn._label.text_size = V.v(btn_w - label_x - pad, btn_h)

			btn._draw_self = function(view)
				KView._draw_self(view)

				if view._is_selected then
					local r, g, b, a = G.getColor()
					G.setColor_old(unpack(theme and theme.selected_border or {77, 171, 247, 255}))
					G.rectangle("line", 0.5, 0.5, btn_w - 1, btn_h - 1, gap, gap)
					G.setColor(r, g, b, a)
				end

				draw_category_icon(opt.icon, pad, (btn_h - icon_size) / 2, icon_size, view._label.colors.text)
			end
		end

		btn._normal_bg, btn._normal_hover = btn.default_background, btn.hover_background
		if opt.foreground then
			btn.foreground = opt.foreground
			btn:_refresh()
		end

		local on_select = opt.on_select or cfg.on_select
		btn.on_press = function()
			if not cfg.get_idx or cfg.get_idx() ~= i then
				on_select(i)
			end

			panel.hidden = not cfg.persistent
		end

		if scroll then
			btn.pos = V.v(0, 0)

			list:add_row(btn)
			list:add_row(KVirtualView:new(V.v(btn_w, gap)))
		else
			panel:add_child(btn)
		end

		buttons[i] = btn
	end

	return panel, buttons
end

--- 创建覆盖父视图的确认弹窗。
---@param parent table 父视图
---@param controller table 窗口控制器
---@param opts table 标题、正文、可选输入文本和操作按钮
---@param close function 关闭回调
---@return table
local function confirm_dialog(parent, controller, opts, close, theme)
	local unit = F:f("body", 13):getHeight()
	local gap = unit * 0.6
	local w, h = parent.size.x, parent.size.y
	local layer = KView:new(V.v(w, h))
	local radius = unit * 0.8
	layer.colors.background = {0, 0, 0, 150}
	layer.propagate_on_enter = false
	layer.propagate_on_scroll = false
	layer.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, w, h, radius, radius}
	}
	parent:add_child(layer)

	local panel_w = math.min(unit * 36, w - gap * 4)
	local lines = opts.lines
	local shown = math.min(#lines, 13)
	local line_h, title_h, button_h = unit * 1.35, unit * 2.4, unit * 2.1
	local input_h = opts.input_text and button_h + gap or 0
	local fixed_h = title_h + input_h + button_h + gap * 3
	local row_h = line_h + gap
	local list_h = opts.list_count and math.min(opts.list_count * row_h, h - fixed_h - gap * 4) or 0
	local panel_h = math.max(unit * 10, fixed_h + list_h + (shown + (#lines > shown and 1 or 0)) * line_h)
	local panel = KView:new(V.v(panel_w, panel_h))

	panel.pos = V.v((w - panel_w) / 2, (h - panel_h) / 2)
	panel.colors.background = theme and theme.panel or {37, 38, 43, 250}
	panel.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, panel_w, panel_h, radius, radius}
	}
	layer._panel = panel
	layer:add_child(panel)

	local title = PluginLabel:new(V.v(panel_w - gap * 5, title_h))
	title.pos = V.v(gap * 1.6, 0)
	title.font_name = "h"
	title.font_size = unit * 0.9
	title.text_align = "left"
	title.vertical_align = "middle"
	title.colors.text = theme and theme.title or {242, 247, 252, 255}
	title.text = utf8_util.sanitize(opts.title)
	title.fit_lines = 1
	title.fit_size = true
	panel:add_child(title)

	local close_size = unit * 1.65
	local close_btn = PluginActionButton:new("×", V.v(close_size, close_size), theme)
	close_btn.hint = _("LAUNCHER_CLOSE")
	close_btn.pos = V.v(panel_w - gap - close_size, (title_h - close_size) / 2)
	close_btn.on_press = close
	layer._close = close
	layer._close_btn = close_btn
	panel:add_child(close_btn)

	local content_x = gap * 1.6
	local content_w = panel_w - content_x * 2
	local line_y = title_h
	if opts.input_text then
		local input = PluginSearchBox:new({
			width = content_w,
			height = button_h,
			controller = controller,
			theme = theme,
			placeholder = "",
			on_submit = function()
				opts.buttons[1].on_press(layer)
			end
		})
		input.pos = V.v(content_x, line_y)
		input:set_text(utf8_util.sanitize(opts.input_text))
		panel:add_child(input)
		layer._input = input
		line_y = line_y + input_h
	end

	for i = 1, shown + (#lines > shown and 1 or 0) do
		local line = PluginLabel:new(V.v(content_w, opts.progress and line_h * 2 or line_h))
		line.pos = V.v(content_x, line_y)
		line.font_name = "body"
		line.font_size = unit * 0.72
		line.text_align = "left"
		line.vertical_align = "middle"
		line.colors.text = theme and theme.text or {193, 194, 197, 255}
		line.text = utf8_util.sanitize(lines[i] or string.format(_("PLUGIN_MGR_CONFIRM_MORE_LINES"), #lines))
		line.fit_lines = opts.progress and 2 or 1
		line.fit_size = true
		panel:add_child(line)
		layer._message = line
		line_y = line_y + line.size.y
	end

	if opts.list_count then
		local list = KScrollList:new(V.v(content_w, list_h))
		list.pos = V.v(content_x, line_y)
		list:set_scroller_size(gap, gap / 2)
		list.scroll_amount = row_h
		list.colors.scroller_background = panel.colors.background
		list.colors.scroller_foreground = theme and theme.muted or {104, 110, 121, 255}
		panel:add_child(list)
		layer._list = list
	elseif opts.progress then
		local track = KView:new(V.v(content_w, gap))
		track.pos = V.v(content_x, line_y + gap)
		track.colors.background = theme and theme.well or {55, 58, 64, 255}
		track.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, content_w, gap, gap / 2, gap / 2}
		}
		panel:add_child(track)

		local fill = KView:new(V.v(content_w / 4, gap))
		fill.colors.background = theme and theme.selected_border or {82, 165, 226, 255}
		fill.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, fill.size.x, gap, gap / 2, gap / 2}
		}
		track:add_child(fill)
		layer._progress = fill
	end

	local buttons = table.clone(opts.buttons)
	buttons[#buttons + 1] = {
		text = opts.close_text or _("Cancel"),
		on_press = close
	}
	local button_w = math.min(unit * 6.5, (content_w - (#buttons - 1) * gap) / #buttons)
	local button_x = panel_w - content_x - #buttons * button_w - (#buttons - 1) * gap

	layer._buttons = {}
	for i, action in ipairs(buttons) do
		local btn = PluginActionButton:new(action.text, V.v(button_w, button_h), theme)
		btn.pos = V.v(button_x, panel_h - button_h - gap)
		btn.border_color = theme and theme.border or {55, 58, 64, 255}
		btn:set_enabled(action.enabled ~= false)
		btn.on_press = function()
			action.on_press(layer)
		end
		panel:add_child(btn)
		layer._buttons[i] = btn
		button_x = button_x + button_w + gap
	end

	clear_hover(controller)
	controller:focus_view(nil)
	if opts.input_text then
		layer._input:set_focused(true)
	end

	return layer
end

return {
	add_panel_header = add_panel_header,
	draw_visible_rows = draw_visible_rows,
	prepare_labels = prepare_labels,
	clear_hover = clear_hover,
	confirm_dialog = confirm_dialog,
	create_dropdown = create_dropdown,
	draw_category_icon = draw_category_icon,
	ButtonStrip = ButtonStrip,
	BooleanSwitch = BooleanSwitch
}
