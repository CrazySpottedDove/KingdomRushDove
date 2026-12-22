local G = love.graphics
local class = require("middleclass")
local km = require("lib.klua.macros")
local V = require("lib.klua.vector")
local F = require("lib.klove.font_db")
local E = require("entity_db")
local floor, min, max = math.floor, math.min, math.max

require("gg_views_custom")

local TimeRewindView = class("TimeRewindView", PopUpView)
local filters = {"ALL", "TOWERS", "SKILLS", "WAVES"}
local categories = {
	tower_upgrade = 2,
	tower_sell = 2,
	tower_swap = 2,
	random_towers = 2,
	tower_change_mode = 2,
	tower_power_upgrade = 2,
	barrack_buy_soldier = 2,
	barrack_buy_attack = 2,
	power_fire = 3,
	summon_hero = 3,
	tower_user_point = 3,
	next_wave = 4
}
local interactions = {
	crystal_arcane = "CRYSTAL",
	enemy_mactans = "SPIDER"
}
local panel, surface, well = {26, 27, 30}, {37, 38, 43}, {20, 23, 28}
local title, text, muted = {242, 247, 252}, {193, 198, 207}, {150, 161, 177}
local blue, selected, light = {80, 155, 218}, {32, 49, 66}, {156, 210, 255}
local gold, hover, primary = {242, 173, 56}, {51, 69, 89}, {36, 96, 149}
local accents = {light, blue, {110, 202, 174}, gold}

local function tr(key)
	return _("INGAME_UI_TIME_REWIND_" .. key)
end

local function clock(ts)
	local ticks = floor(ts * 100 + 0.5)
	return string.format("%02d:%02d.%02d", floor(ticks / 6000), floor(ticks / 100) % 60, ticks % 100)
end

local function color(c, a)
	G.setColor(c[1] / 255, c[2] / 255, c[3] / 255, a)
end

local function box(c, a, x, y, w, h, r)
	color(c, a)
	G.rectangle("fill", x, y, w, h, r, r)
end

local function label(s, font, c, a, x, y, w, align)
	local width = font:getWidth(s)
	local scale = min(1, w / max(width, 1))
	color(c, a)
	G.setFont(font)
	G.print(s, floor(x + (w - width * scale) * (align or 0)), floor(y - font:getHeight() * scale / 2), 0, scale, scale)
end

local function entity_name(name)
	local t = E:get_template(name)
	if t and t.tower and t.tower.type == "holder" then
		return tr("SLOT")
	end
	local key = t and t.info and t.info.i18n_key or (t and t.template_name or name):upper()
	return _(key .. "_NAME", "")
end

local function wave_label(waves, i)
	return i > 0 and string.format(tr("WAVE"), waves[i][2]) or tr("PREP")
end

local function index_at(rows, ts, before)
	local lo, hi = 1, #rows
	while lo <= hi do
		local mid = floor((lo + hi) / 2)
		local t = rows[mid][1]
		if t < ts or t == ts and not before then
			lo = mid + 1
		else
			hi = mid - 1
		end
	end
	return hi
end

function TimeRewindView:initialize(sw, sh, gui, rewind)
	PopUpView.initialize(self, V.v(sw, sh))
	self.gui = gui
	self.rewind = rewind
	local u = min(sh / 44, sw / 70)
	self.u = u
	self.x = sw * 0.05
	self.w = sw - 2 * self.x
	self.top = sh * 0.045
	self.bottom = sh - self.top
	self.bar_y = self.top + u * 10
	self.list_y = self.top + u * 18
	self.row_h = u * 2.35
	self.capacity = floor((self.bottom - self.list_y - u * 4.5) / self.row_h)
	self.small = F:f("body", u * 0.9)
	self.body = F:f("body", u * 1.04)
	self.heading = F:f("body", u * 1.42)
	self.big = F:f("body", u * 2)
	self.buttons = {}
	local function button(id, caption, x, y, w)
		self.buttons[#self.buttons + 1] = {
			id = id,
			caption = caption,
			x = x,
			y = y,
			w = w
		}
	end
	local x, w = self.x, self.w
	local gap = u * 0.38
	local actions = {"PREV", "START", -30, -10, -1, 1, "NEXT"}
	for i, id in ipairs(actions) do
		local step = (w + gap) / #actions
		button(id, type(id) == "number" and string.format(tr("SECONDS"), id) or tr(id), x + (i - 1) * step, self.top + u * 12.5, step - gap)
	end
	local widths = {0.105, 0.115, 0.21, 0.11}
	local left = x + w * 0.46
	for i, key in ipairs(filters) do
		local step = w * widths[i]
		button(key, tr(key), left + gap, self.top + u * 16.25, step - gap)
		left = left + step
	end
	button("CANCEL", tr("CANCEL"), x + w * 0.61, self.bottom - u * 2, w * 0.13)
	button("CONFIRM", "", x + w * 0.75, self.bottom - u * 2, w * 0.25)
end

function TimeRewindView:show()
	local r = self.rewind
	self.groups = {{}, {}, {}, {}}
	self.filter = 1
	self.pressed = nil
	self.mx, self.my = -1, -1
	for i = 1, r.event_count() do
		local ts, kind, a, b, c, d, e = r.event_at(i)
		local interaction = kind == "world_click" and interactions[b]
		local group = interaction and 3 or categories[kind]
		if group then
			local name = tr(interaction or "K_" .. kind:upper())
			local detail = ""
			if kind == "tower_upgrade" then
				detail = entity_name(b)
				if d == "tw_unblock" then
					name, detail = tr("UNBLOCK"), ""
				elseif E:get_template(c).tower.type == "holder" then
					name = tr("K_TOWER_BUILD")
				else
					detail = entity_name(c) .. " → " .. detail
				end
			elseif kind == "tower_sell" then
				detail = entity_name(b)
			elseif kind == "tower_swap" then
				detail = entity_name(c) .. " ←→ " .. entity_name(d)
			elseif kind == "tower_change_mode" then
				detail = entity_name(d)
			elseif kind == "summon_hero" then
				detail = entity_name(a)
			elseif kind == "power_fire" then
				detail = entity_name("user_power_" .. a)
			elseif kind == "tower_power_upgrade" then
				if c == 1 then
					name, detail = tr("UNLOCK_SKILL"), e
				else
					detail = string.format(tr("LEVEL"), e, c - 1, c)
				end
			end
			local wave = index_at(r.waves, ts)
			if kind == "next_wave" and r.waves[wave + 1] then
				detail = wave_label(r.waves, wave + 1)
			end
			local row = {ts, group, name, detail, clock(ts), wave_label(r.waves, wave)}
			table.insert(self.groups[1], row)
			if group ~= 4 then
				table.insert(self.groups[group], row)
			end
		end
	end
	for i, wave in ipairs(r.waves) do
		self.groups[4][i] = {wave[1], 4, tr("WAVE_START"), "", clock(wave[1]), wave_label(r.waves, i)}
	end
	self:select_time(r.now_time)
	TimeRewindView.super.show(self)
end

function TimeRewindView:scroll(delta)
	self.offset = km.clamp(0, self.scroll_max, self.offset + delta)
end

function TimeRewindView:select_time(ts, before)
	local r = self.rewind
	self.target_time = r.resolve_time(km.clamp(0, r.now_time, ts))
	self.before_action = before
	self.wave = index_at(r.waves, self.target_time)
	self.can_confirm = before or self.target_time < r.now_time
	local rows = self.groups[self.filter]
	self.keep = self.filter == 4 and self.wave or index_at(rows, self.target_time, before)
	self.offset = #rows - self.keep - floor(self.capacity / 2)
	self.scroll_max = max(0, #rows - self.capacity)
	if self.scroll_max > 0 then
		local h = self.capacity * self.row_h
		self.thumb = max(self.u * 2, h * self.capacity / #rows)
		self.travel = h - self.thumb
	end
	self:scroll(0)
end

function TimeRewindView:activate(id)
	local waves = self.rewind.waves
	if type(id) == "number" then
		self:select_time(self.target_time + id)
	elseif id == "CONFIRM" then
		if self.can_confirm then
			self.rewind:start(self.gui.game, self.target_time, self.before_action, true)
		end
	elseif id == "CANCEL" then
		self.rewind:close(self.gui)
	elseif id == "NEXT" then
		local wave = waves[self.wave + 1]
		self:select_time(wave and wave[1] or self.rewind.now_time)
	elseif id == "PREV" or id == "START" then
		local wave = waves[self.wave - (id == "PREV" and 1 or 0)]
		self:select_time(wave and wave[1] or 0)
	else
		for i, key in ipairs(filters) do
			if key == id then
				self.filter = i
				self:select_time(self.target_time, self.before_action)
			end
		end
	end
end

function TimeRewindView:keypressed(key, repeated)
	if key == "home" then
		self:select_time(0)
	elseif key == "end" then
		self:select_time(self.rewind.now_time)
	elseif not repeated and (key == "return" or key == "kpenter") then
		self:activate("CONFIRM")
	end
end

function TimeRewindView:pick_time(x)
	local r = self.rewind
	local pos = km.clamp(0, self.w, x - self.x)
	local ts = pos / self.w * r.now_time
	local best = min(self.u * 0.55, pos, self.w - pos)
	for _, wave in ipairs(r.waves) do
		local distance = math.abs(pos - wave[1] / r.now_time * self.w)
		if distance < best then
			ts, best = wave[1], distance
		end
	end
	self:select_time(ts)
end

function TimeRewindView:drag_scrollbar(y)
	self.offset = floor(km.clamp(0, self.scroll_max, (y - self.list_y - self.grab) * self.scroll_max / self.travel) + 0.5)
end

function TimeRewindView:hit(x, y)
	for _, b in ipairs(self.buttons) do
		if x >= b.x and x <= b.x + b.w and math.abs(y - b.y) < self.u * 1.12 then
			return b.id
		end
	end
	if x >= self.x - self.u and x <= self.x + self.w + self.u then
		if y >= self.bar_y - self.u * 2.1 and y <= self.bar_y + self.u then
			return "track"
		elseif y >= self.list_y and y < self.list_y + self.capacity * self.row_h then
			if self.scroll_max > 0 and x >= self.x + self.w - self.u * 1.55 then
				return "scrollbar"
			end
			return "list"
		end
	end
end

function TimeRewindView:on_down(button, x, y)
	if button == 1 then
		self.pressed = self:hit(x, y)
		self.start_y, self.start_offset = y, self.offset
		self.moved = false
		if self.pressed == "scrollbar" then
			local grab = y - self.list_y - self.offset * self.travel / self.scroll_max
			self.grab = grab >= 0 and grab <= self.thumb and grab or self.thumb / 2
			self:drag_scrollbar(y)
		elseif self.pressed == "track" then
			self:pick_time(x)
		end
	end
end

function TimeRewindView:on_up(button, x, y)
	if button ~= 1 then
		return
	end
	local id = self.pressed
	self.pressed = nil
	if id == "scrollbar" then
		self:drag_scrollbar(y)
	elseif id == "track" then
		self:pick_time(x)
	elseif id and id == self:hit(x, y) then
		if id == "list" then
			local rows = self.groups[self.filter]
			local row = rows[#rows - floor(self.offset) - floor((y - self.list_y) / self.row_h)]
			if row and not self.moved and math.abs(self.start_y - y) < self.u * 0.45 then
				self:select_time(row[1], self.filter ~= 4)
			end
		else
			self:activate(id)
		end
	end
end

function TimeRewindView:update(dt)
	PopUpView.update(self, dt)
	if self.hidden or not self.rewind.panel_open then
		return
	end
	local mx, my, down = self:get_window():get_mouse_position()
	self.mx, self.my = self:screen_to_view(mx, my)
	if down and self.pressed == "scrollbar" then
		self:drag_scrollbar(self.my)
	elseif down and self.pressed == "track" then
		self:pick_time(self.mx)
	elseif down and self.pressed == "list" and math.abs(self.start_y - self.my) > self.u * 0.45 then
		self.moved = true
		self.offset = self.start_offset
		self:scroll((self.start_y - self.my) / self.row_h)
	end
end

function TimeRewindView:_draw_self()
	local r, u, a = self.rewind, self.u, self.alpha
	local x, y, w = self.x, self.top, self.w
	local now, target = r.now_time, self.target_time
	local waves = r.waves
	local hot = self:hit(self.mx, self.my)
	local radius = u * 0.48
	G.push("all")
	box(well, a * 0.72, 0, 0, self.sw, self.sh, 0)
	box(panel, a, x - u, y - u * 0.4, w + u * 2, self.bottom - y + u * 0.8, u)
	local cx, cy = x + u, y + u * 1.65
	color(light, a)
	G.setLineWidth(u * 0.13)
	G.arc("line", "open", cx, cy, u * 0.72, -math.pi * 0.95, math.pi * 0.78)
	G.line(x + u * 0.17, cy - u * 0.66, x + u * 0.26, cy, x + u * 0.86, cy - u * 0.24)
	G.line(cx, cy - u * 0.44, cx, cy, cx + u * 0.3, cy + u * 0.18)
	label(_("INGAME_UI_TIME_REWIND"), self.heading, title, a, x + u * 2.5, cy, w * 0.19)
	label(tr("HINT"), self.small, muted, a, x + w * 0.24, cy, w * 0.52)
	box(surface, a, x - u * 0.3, y + u * 3.45, w + u * 0.6, u * 7.6, radius)
	local middle = y + u * 5.75
	label(tr("NOW_LABEL"), self.small, muted, a, x + w * 0.025, middle, w * 0.12)
	label(clock(now), self.heading, text, a, x + w * 0.15, middle, w * 0.13)
	box(selected, a, x + w * 0.3, middle - u * 1.55, w * 0.4, u * 3.1, radius)
	label(tr("TARGET"), self.body, light, a, x + w * 0.315, middle, w * 0.1, 0.5)
	label(clock(target), self.big, title, a, x + w * 0.42, middle, w * 0.16, 0.5)
	label(wave_label(waves, self.wave), self.body, light, a, x + w * 0.59, middle, w * 0.095, 0.5)
	label(tr("BACK"), self.small, muted, a, x + w * 0.725, middle, w * 0.12, 1)
	label(clock(now - target), self.heading, gold, a, x + w * 0.85, middle, w * 0.125, 1)
	local bar, point = self.bar_y, x + w * target / now
	box(well, a, x, bar - u * 0.21, w, u * 0.42, u * 0.2)
	box(blue, a, x, bar - u * 0.21, point - x, u * 0.42, u * 0.2)
	local edge = x - u
	local hovered
	for i, wave in ipairs(waves) do
		local px = x + w * wave[1] / now
		if hot == "track" and math.abs(self.mx - px) < u * 0.55 then
			hovered = i
		end
		local c = i <= self.wave and light or muted
		box(c, a, px, bar - u * 0.47, u * 0.08, u * 0.94, 0)
		if px > edge then
			label(tostring(wave[2]), self.small, c, a, px - u, bar - u * 1.25, u * 2, 0.5)
			edge = px + u * 2.2
		end
	end
	if hovered then
		local wave = waves[hovered]
		local width = u * 12
		local left = km.clamp(x, x + w - width, x + w * wave[1] / now - width / 2)
		box(primary, a, left, bar - u * 2.65, width, u * 1.95, radius)
		label(wave_label(waves, hovered) .. "   " .. clock(wave[1]), self.small, title, a, left, bar - u * 1.68, width, 0.5)
	end
	color(light, a)
	G.circle("fill", point, bar, u * 0.49)
	color(primary, a)
	G.circle("fill", point, bar, u * 0.26)
	label(tr("EVENTS"), self.heading, title, a, x, y + u * 16.25, w * 0.17)
	label(tr(self.filter == 4 and "PICK_WAVE" or "PICK"), self.small, muted, a, x + w * 0.18, y + u * 16.25, w * 0.265)
	local rows = self.groups[self.filter]
	local h = self.capacity * self.row_h
	box(well, a, x, self.list_y, w, h, radius)
	if #rows == 0 then
		label(tr("EMPTY"), self.body, muted, a, x, self.list_y + h / 2, w, 0.5)
	end
	for n = 1, self.capacity do
		local i = #rows - floor(self.offset) - n + 1
		local row = rows[i]
		if not row then
			break
		end
		local top = self.list_y + (n - 1) * self.row_h
		local center = top + self.row_h / 2
		local drop = i > self.keep
		local active = self.filter == 4 and self.wave == i or self.filter ~= 4 and self.before_action and row[1] == target
		if active or hot == "list" and math.abs(self.my - center) < self.row_h / 2 then
			box(active and selected or hover, a, x, top, w, self.row_h, radius)
		elseif i % 2 == 0 then
			box(surface, a * 0.45, x, top, w, self.row_h, 0)
		end
		if i == self.keep + 1 then
			box(blue, a, x, top + self.row_h - u * 0.09, w, u * 0.09, 0)
		end
		local opacity = drop and not active and a * 0.66 or a
		label(row[5], self.body, light, opacity, x + w * 0.02, center, w * 0.1)
		label(row[6], self.small, muted, opacity, x + w * 0.14, center, w * 0.12)
		color(accents[row[2]], opacity)
		G.circle("fill", x + w * 0.278, center, u * 0.19)
		label(row[3], self.body, title, opacity, x + w * 0.295, center, w * 0.205)
		label(row[4], self.body, text, opacity, x + w * 0.51, center, w * 0.34)
		if self.filter ~= 4 then
			label(tr(drop and "DROP" or "KEEP"), self.small, drop and gold or muted, a, x + w * 0.86, center, w * 0.105, 1)
		end
	end
	if self.scroll_max > 0 then
		local left = x + w - u * 1.15
		box(surface, a, left, self.list_y, u, h, radius)
		local tint = (hot == "scrollbar" or self.pressed == "scrollbar") and light or muted
		box(tint, a, left, self.list_y + self.offset * self.travel / self.scroll_max, u, self.thumb, radius)
	end
	local fy = self.bottom - u * 2
	if self.can_confirm then
		label(tr(self.before_action and "BEFORE" or "WARN"), self.body, gold, a, x, fy, w * 0.59)
	end
	for _, b in ipairs(self.buttons) do
		local confirm = b.id == "CONFIRM"
		local disabled = confirm and not self.can_confirm
		local chosen = filters[self.filter] == b.id
		local bg = hot == b.id and (confirm and blue or hover) or confirm and primary or chosen and selected or surface
		box(bg, disabled and a * 0.45 or a, b.x, b.y - u * 1.1, b.w, u * 2.2, radius)
		local caption = confirm and string.format(tr("CONFIRM"), clock(target)) or b.caption
		label(caption, self.body, disabled and muted or chosen and light or title, a, b.x + u * 0.4, b.y, b.w - u * 0.8, 0.5)
	end
	G.pop()
end

function TimeRewindView:draw_progress()
	local game, r = self.gui.game, self.rewind
	local sw, sh = game.screen_w, game.screen_h
	local u, w = min(sw / 70, sh / 44), sw * 0.54
	local x, y = (sw - w) / 2, sh / 2
	local phase = r.phase == 1 and "REBUILD" or "REPLAY"
	local progress = km.clamp(0, 1, r.progress)
	G.push("all")
	box(well, 1, 0, 0, sw, sh, 0)
	box(panel, 1, x - u * 2, y - u * 5, w + u * 4, u * 10, u)
	label(string.format(tr("CONFIRM"), clock(r.target_time)), F:f("body", u * 1.65), title, 1, x, y - u * 2.6, w, 0.5)
	local font = F:f("body", u)
	label(tr(phase), font, text, 1, x, y, w * 0.75)
	label(string.format("%d%%", floor(progress * 100)), font, gold, 1, x + w * 0.75, y, w * 0.25, 1)
	box(surface, 1, x, y + u * 1.6, w, u * 0.45, u * 0.2)
	box(blue, 1, x, y + u * 1.6, w * progress, u * 0.45, u * 0.2)
	G.pop()
end

return TimeRewindView
