local class = require("middleclass")
local V = require("lib.klua.vector")
local F = require("lib.klove.font_db")
local G = love.graphics

require("klove.kui")

local tooltip = class("ControlTooltip", KView)

function tooltip:initialize(size)
	KView.initialize(self, size)
	self.hit_rect = V.r(-1, -1, 0, 0)
	self.font = F:f("body", 14)
	self.target = false
	self.elapsed = 0
	self.touch_id = false
end

function tooltip:navigate(root, key, isrepeat)
	local window = self:get_window()
	if window:keypressed(key, isrepeat) or window.responder then
		return
	end
	if key == "tab" or key == "up" or key == "down" or key == "left" or key == "right" then
		local reverse = love.keyboard.isDown("lshift", "rshift")
		local view = window:find_next_focus(root, window.focused, key, reverse)
		window:focus_view(view)
		local parent = view and view.parent
		while parent and not parent.scroll_to_show_y do
			parent = parent.parent
		end
		if parent then
			local _, y = view:view_to_view(0, 0, parent)
			parent:scroll_to_show_y(y - parent.scroll_origin_y + view.size.y / 2)
		end
	end
end

function tooltip:update(dt)
	local root = self.parent
	if self.hidden or root.hidden then
		return
	end
	local window = self:get_window()
	local touch_id = love.touch.getTouches()[1] or false
	local x, y
	if touch_id then
		x, y = love.touch.getPosition(touch_id)
	else
		x, y = love.mouse.getPosition()
	end
	local wx, wy = window:screen_to_view(x - window.origin.x, y - window.origin.y)
	local target
	for _, view in ipairs(window:hit_all(wx, wy)) do
		if view.hint or view.on_click then
			target = view
			break
		elseif view.scroller_rect and not view.scroller_hidden and view._bottom_y > view.size.y then
			local sx, sy = view:screen_to_view(x - window.origin.x, y - window.origin.y)
			if V.is_inside(V.v(sx, sy), view.scroller_rect) then
				target = view
				break
			end
		elseif view == root or view == self.owner then
			break
		end
	end

	local focused = window.focused
	if not touch_id and focused and self.mouse_x == x and self.mouse_y == y then
		target = focused
	end

	local threshold = (touch_id and self.font:getHeight() / 2 or window.drag_threshold) * window.scale.x
	local moved = not self.start_x or math.abs(x - self.start_x) > threshold or math.abs(y - self.start_y) > threshold
	if target ~= self.target or touch_id ~= self.touch_id or moved then
		self.target = target
		self.touch_id = touch_id
		self.start_x, self.start_y = x, y
		self.elapsed = 0
	end
	self.mouse_x, self.mouse_y = x, y
	self.elapsed = self.elapsed + dt
	self.text = nil
	if target and self.elapsed >= (touch_id and 0.65 or 0.38) then
		local label = target._label or target._lbl or target.label or target.key_label
		local text = target.hint or target._text or target._placeholder or (label and label.text) or target.text
		if target.scroller_rect then
			text = _("LAUNCHER_HINT_SCROLL")
		end
		if type(text) == "string" and text ~= "" then
			self.text = text
			self.x, self.y = root:screen_to_view(x - window.origin.x, y - window.origin.y)
			if not touch_id and target == focused then
				self.x, self.y = target:view_to_view(0, target.size.y, root)
			elseif touch_id then
				window._click_start_view = nil
			end
		end
	end
end

function tooltip:draw()
	if not self.text then
		return
	end
	local font = self.font
	local pad = font:getHeight() / 2
	local width, lines = font:getWrap(self.text, self.size.x / 2)
	local w, h = width + 2 * pad, #lines * font:getHeight() + 2 * pad
	local x = math.max(pad, math.min(self.x, self.size.x - w - pad))
	local y = self.y + 2 * pad
	if y + h > self.size.y - pad or self.touch_id then
		y = math.max(pad, self.y - h - 2 * pad)
	end
	G.push("all")
	G.setColor(0.10, 0.075, 0.045, 0.98)
	G.rectangle("fill", x, y, w, h, pad / 2)
	G.setColor(0.66, 0.51, 0.25)
	G.rectangle("line", x, y, w, h, pad / 2)
	G.setColor(0.99, 0.94, 0.81)
	G.setFont(font)
	G.printf(self.text, x + pad, y + pad, width + 1)
	G.pop()
end

return tooltip
