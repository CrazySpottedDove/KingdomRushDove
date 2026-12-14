-- chunkname: @./lib/klove/kui.lua
local log = require("lib.klua.log"):new("kui")

require("lib.klua.table")
local perf = require("dove_modules.perf.perf")
local km = require("lib.klua.macros")
local KF = require("lib.klove.kui_fast_fn")
local V = require("lib.klua.vector")
local I = require("lib.klove.image_db")
local F = require("lib.klove.font_db")
local SH = require("klove.shader_db")
local A = require("animation_db")
local EXO = require("all.exoskeleton")
local class = require("middleclass")
local G = love.graphics
local _last_id = 99000
local KUI_FPS = 30

M_DOWN = "mouse_down"
M_UP = "mouse_up"
M_SCROLL = "mouse_scroll"
M_ENTER = "mouse_enter"
M_DRAG_ENTER = "mouse_drag_enter"

local function vround(x, y)
	return math.floor(0.5 + x), math.floor(0.5 + y)
end

KMShaderDraw = {}

function KMShaderDraw:redraw()
	self.canvases_drawn = nil
	self.canvases = nil

	if self.font then
		self.font = nil
	end
end

function KMShaderDraw:shader_draw()
	if self.text and self.text ~= self._last_text then
		self:redraw()

		self._last_text = self.text
	end

	local ss = self._font_scale or self.class.font_scale or 1
	local m = math.ceil((self.shader_margin or 0.2 * self.size.y) * ss)

	if not self.canvases then
		self.canvases = {}

		local cw, ch = math.ceil(self.size.x * ss + 2 * m), math.ceil(self.size.y * ss + 2 * m)

		self.canvases[1] = G.newCanvas(cw, ch)

		if self.shaders then
			for i = 1, #self.shaders do
				self.canvases[i + 1] = G.newCanvas(cw, ch)
			end
		end
	end

	if not self.canvases_drawn then
		self.canvases_drawn = true

		local pr, pg, pb, pa = G.getColor()

		G.setColor(1, 1, 1, 1)

		local scx, scy, scw, sch = G.getScissor()

		G.push()
		G.setCanvas(self.canvases[1])
		G.setScissor()
		G.origin()
		G.translate(m, m)
		G.scale(ss)

		local clear_color = self.colors.text or self.colors.background

		if clear_color then
			local r, g, b = unpack(clear_color)

			G.clear(r, g, b, 0)
		else
			G.clear()
		end

		self:_draw_self_original()
		G.setCanvas()
		G.pop()

		if self.shaders then
			local b = G.getBlendMode()

			G.setBlendMode("alpha", "premultiplied")

			for i = 1, #self.shaders do
				local sh = self.shaders and SH:get(self.shaders[i]) or nil
				local in_ca = self.canvases[i]
				local out_ca = self.canvases[i + 1]

				G.push()
				G.setScissor()
				G.setCanvas(out_ca)
				G.clear()
				G.origin()

				if not sh then
					log.warning("error loading shader:%s falling back to p_none", self.shaders[i])

					sh = SH:get("p_none")

					G.setShader(sh)
				else
					G.setShader(sh)

					if self.shader_args and self.shader_args[i] then
						sh:send("c_ss", ss)
						sh:send("c_size", {out_ca:getDimensions()})

						for k, v in pairs(self.shader_args[i]) do
							sh:send(k, v)
						end
					end
				end

				G.draw(in_ca)
				G.setShader()
				G.setCanvas()
				G.pop()
			end

			G.setBlendMode(b)
		end

		G.setScissor(scx, scy, scw, sch)
		G.setColor_old(pr, pg, pb, pa)
	end

	G.draw(self.canvases[#self.canvases], -m / ss, -m / ss, 0, 1 / ss)
end

function KMShaderDraw:included(klass)
	if klass._draw_self then
		klass._draw_self_original = klass._draw_self
		klass._draw_self = klass.shader_draw
	end

	table.insert(klass.static.serialize_keys, "shaders")
	table.insert(klass.static.serialize_keys, "shader_args")
	table.insert(klass.static.serialize_keys, "shader_margin")
end

KObject = class("KObject")
KObject.static.serialize_keys = {"id"}
KObject.static.serialize_children = true
KObject.static.init_arg_names = {}

function KObject.static:append_serialize_keys(...)
	local new_keys = {...}

	if self.super and self.super.serialize_keys then
		self.serialize_keys = table.append(new_keys, self.super.serialize_keys)
	else
		self.serialize_keys = new_keys
	end
end

function KObject.static:get_init_args(t)
	local function nil_unpack(tt, i, maxi)
		i = i or 1

		if i == maxi then
			return tt[i]
		elseif i < maxi then
			return tt[i], nil_unpack(tt, i + 1, maxi)
		end
	end

	local args = {}

	for i, n in ipairs(self.static.init_arg_names) do
		args[i] = t[n]
	end

	return nil_unpack(args, 1, #self.static.init_arg_names)
end

function KObject.static:new_from_table(t)
	local v = self:allocate()

	v._deserialize_table = t

	v:initialize(v.class:get_init_args(t))

	v._deserialize_table = nil

	return v
end

--- KObject 初始化方法，在内部允许使用 deserialize 来实现反序列化
--- self.id string
--- self.children KObject[]
--- self.parent KObject|nil
function KObject:initialize()
	_last_id = _last_id + 1
	self.id = tostring(_last_id)
	self.children = {}
	self.parent = nil

	self:deserialize()
end

function KObject:deserialize()
	local t = self._deserialize_table

	if not t then
		return
	end

	for k, v in pairs(t) do
		if k == "children" then
			for _, ct in pairs(v) do
				local klass_name = ct.class

				if not klass_name then
					log.error("class param not found for %s", getdump(ct))
				else
					local klass = _G[klass_name]

					if not klass then
						log.error("class not found %s", klass_name)
					else
						local c = klass:new_from_table(ct)

						self:add_child(c)
					end
				end
			end
		elseif k == "class" then
		-- block empty
		elseif type(v) == "table" then
			if not self[k] then
				self[k] = {}
			end

			table.deepmerge(self[k], v)
		else
			self[k] = v
		end
	end
end

function KObject:serialize(doing_template)
	local out = {}
	local doing_template_instance = self.template_name and not doing_template

	if doing_template_instance then
		local out_t = self:serialize(true)

		out._template_table = out_t
	end

	out.class = self.class.name

	local keys = doing_template_instance and self.class.static.instance_keys or self.class.static.serialize_keys

	for _, k in pairs(keys) do
		local v = self[k]

		if type(v) == "table" then
			out[k] = table.deepclone(v)
		else
			out[k] = v
		end
	end

	if not doing_template_instance and self.class.static.serialize_children and self.children and #self.children > 0 then
		local children = {}

		for _, c in pairs(self.children) do
			if not c.ephemeral then
				table.insert(children, c:serialize())
			end
		end

		out.children = children
	end

	return out
end

--- 为当前 KObject 添加孩子 c
---@param c table KObject
---@param idx integer|nil 插入位置索引，默认为追加到最后
function KObject:add_child(c, idx)
	c.parent = self

	if idx then
		table.insert(self.children, idx, c)
	else
		table.insert(self.children, c)
	end
end

--- 删除孩子 c。效率较低，遍历了所有孩子。带有 c 的非 nil 检查
---@param c table KObject
function KObject:remove_child(c)
	if not c then
		log.error("Removing nil child from %s", self)

		return
	end

	table.removeobject(self.children, c)

	c.parent = nil
end

--- 删除所有的孩子，并把这些孩子的父亲引用也删除
function KObject:remove_children()
	for i = #self.children, 1, -1 do
		self:remove_child(self.children[i])
	end
end

--- 让父亲删除自己这个孩子，并取消自己对父亲的引用
function KObject:remove_from_parent()
	if self.parent ~= nil then
		self.parent:remove_child(self)
	end
end

--- 递归地查找自己是不是某一个对象的孩子
---@param ancestor table KObject
function KObject:is_child_of(ancestor)
	if self.parent == nil then
		return false
	elseif self.parent == ancestor then
		return true
	else
		return self.parent:is_child_of(ancestor)
	end
end

--- 得到自己是父亲的第几个孩子，通过遍历实现。若父亲为 nil 则返回 nil
function KObject:get_order()
	if not self.parent then
		return nil
	end

	for i = 1, #self.parent.children do
		if self.parent.children[i] == self then
			return i
		end
	end

	return nil
end

--- 如果有父亲，把自己变为父亲所有孩子中的最后面那个
function KObject:order_to_front()
	if self.parent then
		local p = self.parent

		p:remove_child(self)
		p:add_child(self)
	end
end

--- 如果有父亲，把自己变成父亲所有孩子中的第一个
function KObject:order_to_back()
	if self.parent and #self.parent.children > 1 then
		self.parent:remove_child(self)
		self.parent:add_child(self, 1)
	end
end

function KObject:order_above(c)
	local p = self.parent

	if not p or c.parent ~= p then
		return
	end

	p:remove_child(self)

	local idx = c:get_order()

	if idx then
		p:add_child(self, idx + 1)
	end
end

--- 如果自己有父亲，把自己放到父亲的所有孩子中是 c 的前面一个的位置
---@param c any
function KObject:order_below(c)
	local p = self.parent

	if not p or c.parent ~= p then
		return
	end

	p:remove_child(self)

	local idx = c:get_order()

	if idx then
		p:add_child(self, idx)
	end
end

--- 克隆自己
function KObject:clone()
	local o = table.deepclone(self)

	return o
end

--- 递归收集以自己为开始的所有孩子，展成一个一维数组返回
---@param filter function|nil 过滤函数，返回 true 则包含该对象
---@param trim_filter function|nil 裁剪函数，返回 false 则不继续遍历该对象的孩子
function KObject:flatten(filter, trim_filter)
	local o = {}

	if trim_filter and not trim_filter(self) then
		return o
	end

	if not filter or filter(self) then
		table.insert(o, self)
	end

	if self.children and #self.children > 0 then
		for _, cc in pairs(self.children) do
			local l = cc:flatten(filter, trim_filter)

			if #l > 0 then
				table.append(o, l)
			end
		end
	end

	return o
end

KView = class("KView", KObject)

KView:append_serialize_keys("pos", "size", "padding", "anchor", "scale", "r", "hit_rect", "clip", "alpha", "disabled_tint_color", "colors", "image_scale", "image_name", "focus_nav_offset", "focus_nav_dir", "animation")

KView.static.serialize_children = true
KView.static.init_arg_names = {"size"}

function KView:initialize(size, image_name, image_scale)
	self.pos = V.v(0, 0)
	self.size = V.v(0, 0)
	self.padding = V.v(0, 0)
	self.anchor = V.v(0, 0)
	self.scale = V.v(1, 1)
	self.r = 0
	self.hidden = false
	self.can_drag = false
	self.clip = false
	self.clip_view = nil
	self.alpha = 1
	self.disabled_tint_color = {0.58823529411765, 0.58823529411765, 0.58823529411765, 1}
	self.hit_rect = nil
	self.focus_order = 0
	self.focus_nav_dir = nil
	self.focus_nav_offset = nil
	self.focus_nav_ignore = nil
	self.focus_nav_override = nil
	self.propagate_on_up = false
	self.propagate_on_down = false
	self.propagate_on_click = false
	self.propagate_on_drop = true
	self.propagate_on_scroll = true
	self.propagate_on_enter = true
	self.propagate_drag = true
	self.propagate_on_touch_down = true
	self.propagate_on_touch_up = true
	self.propagate_on_touch_move = true
	self.scroll_origin_y = 0
	self.colors = {}
	self.image_scale = image_scale or 1
	self.animation = nil
	self.ts = 0
	self._disabled = false
	self._focused = false

	self:set_image(image_name, size)
	KView.super.initialize(self)
end

function KView:deserialize()
	local t = self._deserialize_table

	if not t then
		return
	end

	t.image_name = nil

	KView.super.deserialize(self)
end

function KView:set_anchor_to_center()
	self.anchor.x = self.size.x * 0.5
	self.anchor.y = self.size.y * 0.5
end

--- 设置 UI 对象的图像资源
---@param image userdata|string|nil
---@param size table|nil
---image 为 userdata 时，若有 size，使用 size 设置 self.size，否则使用 image 的尺寸设置 self.size
---image 为 string 时，若有 size，使用 size 设置 self.size，否则使用 image 数据库中该名称的尺寸设置 self.size
---image 为 nil 时，若有 size，使用 size 设置 self.size，否则 self.size 不变
function KView:set_image(image, size)
	if type(image) == "string" then
		self.image_name = image

		local ss = I:s(image)

		if not ss then
			log.error("Image %s not found in database", image)
		end

		self.image_ss = ss
		self.image = I:i(ss.atlas)

		if size then
			self.size.x, self.size.y = size.x, size.y
		else
			local ref_scale = ss.ref_scale * self.image_scale
			self.size.x, self.size.y = ss.size[0] * ref_scale, ss.size[1] * ref_scale
		end
	elseif size then
		self.size.x, self.size.y = size.x, size.y
	end
end

--- 解引用释放资源
function KView:destroy()
	for i = #self.children, 1, -1 do
		self.children[i]:destroy()
	end

	self.children = nil
	self.parent = nil
	self.image = nil
	self.image_ss = nil
	self.colors = nil
	self.on_click = nil
	self.on_down = nil
	self.on_up = nil
	self.on_drop = nil
	self.on_scroll = nil
	self.on_enter = nil
	self.hit_rect = nil
end

function KView:update(dt)
	if not self.animation or not self.animation.paused then
		self.ts = self.ts + dt
	end

	-- for i = 1, #self.children do
	--     local c = self.children[i]
	--     perf.start(tostring(c))
	-- 	c:update(dt)
	--     perf.stop(tostring(c))
	-- end

	for i = 1, #self.children do
		self.children[i]:update(dt)
	end
end

function KView:draw()
	-- print(self, game and game.simulation and game.simulation.store and game.simulation.store.tick_ts)
	local pr, pg, pb, pa = G.getColor()
	local current_alpha = pa * self.alpha

	G.setColor(1, 1, 1, current_alpha)
	G.push()
	-- 转移坐标系
	G.scale(self.scale.x, self.scale.y)
	G.rotate(-self.r)
	G.translate(-self.anchor.x, -self.anchor.y)

	if self.clip then
		if not self.clip_fn then
			self.clip_fn = function()
				G.rectangle("fill", 0, 0, self.size.x, self.size.y)
			end
		end

		G.stencil(self.clip_fn)
		G.setStencilTest("greater", 0)
	end

	self:_draw_self()

	if self.scroll_origin_y ~= 0 then
		G.push()
		G.translate(0, self.scroll_origin_y)
		self:_draw_children()
		G.pop()
	else
		self:_draw_children()
	end

	if self.clip then
		G.setStencilTest()
	end

	if self._focused then
		if self.draw_focus then
			self:draw_focus()
		end

		if self.colors.focused_outline then
			G.setColor_old(self.colors.focused_outline)
			G.rectangle("line", -1, -1, self.size.x + 1, self.size.y + 1)
		end
	end

	G.pop()
	G.setColor(pr, pg, pb, pa)
end

function KView:_draw_self()
	local pr, pg, pb, pa = G.getColor()

	if self.colors.background then
		G.setColor(self.colors.background[1] / 255, self.colors.background[2] / 255, self.colors.background[3] / 255, self.colors.background[4] * pa / 255)

		if self.shape then
			local fn = G[self.shape.name]

			if fn then
				fn(unpack(self.shape.args))
			else
				log.error("shape %s was not found in love.graphics", self.shape.name)
			end
		else
			G.rectangle("fill", 0, 0, self.size.x, self.size.y)
		end
	end

	if self.colors.tint then
		local tint = self.colors.tint

		G.setColor(tint[1], tint[2], tint[3], tint[4] * pa)
	end

	if self.animation then
		local fn = self:animation_frame(self.animation, self.ts, self.loop, self.fps)

		self.image_ss = I:s(fn)
		self.image = I:i(self.image_ss.atlas)
	end

	if self.image_ss then
		local ss = self.image_ss
		local ref_scale = ss.ref_scale * self.image_scale

		G.draw(self.image, ss.quad, ss.trim[0] * ref_scale, ss.trim[1] * ref_scale, 0, ref_scale)
	end

	G.setColor(pr, pg, pb, pa)
end

function KView:_draw_children()
	local px, py = 0, 0

	for i = 1, #self.children do
		local c = self.children[i]
		if not c.hidden then
			G.translate(c.pos.x - px, c.pos.y - py)
			c:draw()
			px, py = c.pos.x, c.pos.y
		end
	end

	G.translate(-px, -py)
end

function KView:animation_frame(animation, time_offset, loop, fps)
	local a = animation

	fps = fps or animation.fps or KUI_FPS

	local frames = a.frames

	if not frames then
		frames = {}

		if a.pre then
			table.append(frames, a.pre)
		end

		if not a.from then
			a.from = 1
		end

		if a.from and a.to then
			local inc = a.from > a.to and -1 or 1

			for i = a.from, a.to, inc do
				table.insert(frames, i)
			end
		end

		if a.post then
			table.append(frames, a.post)
		end

		a.frames = frames
	end

	local len = #frames
	local elapsed = math.ceil(time_offset * fps)
	-- local runs = math.floor(elapsed / len)
	local idx = loop and km.zmod(elapsed, len) or km.clamp(1, len, elapsed)

	local frame = frames[idx]

	-- return string.format("%s_%04i", a.prefix, frame), runs
	return string.format("%s_%04i", a.prefix, frame)
end

function KView:hit_all(x, y, filter)
	local hits = {}

	if self._disabled or self.hidden then
		return hits
	end

	if self.clip and (x < 0 or x > self.size.x or y < 0 or y > self.size.y) then
		return hits
	end

	for i = #self.children, 1, -1 do
		local c = self.children[i]

		if c.hidden or c._disabled then
		-- block empty
		else
			local cx = (x - c.pos.x + c.anchor.x * c.scale.x) / c.scale.x
			local cy = (y - c.pos.y + c.anchor.y * c.scale.y - self.scroll_origin_y) / c.scale.y
			local c_hits = c:hit_all(cx, cy, filter)

			table.append(hits, c_hits)
		end
	end

	local hr = self.hit_rect

	if ((hr and x >= hr.pos.x and x <= hr.pos.x + hr.size.x and y >= hr.pos.y and y <= hr.pos.y + hr.size.y) or (not hr and x >= 0 and x <= self.size.x and y >= 0 and y <= self.size.y)) and (filter == nil or filter(self)) then
		table.insert(hits, self)
	end

	return hits
end

function KView:hit_topmost(x, y, filter)
	if self.clip and (x < 0 or x > self.size.x or y < 0 or y > self.size.y) then
		return nil
	end

	-- 从最上层的子视图开始检查
	for i = #self.children, 1, -1 do
		local c = self.children[i]
		if not (c.hidden or c._disabled) then
			local hit = c:hit_topmost((x - c.pos.x) / c.scale.x + c.anchor.x, (y - c.pos.y - (self.scroll_origin_y or 0)) / c.scale.y + c.anchor.y, filter)
			if hit then
				-- 如果在子视图中找到命中，立即返回
				return hit
			end
		end
	end

	-- 如果没有子视图命中，再检查自身
	local hr = self.hit_rect
	if filter(self) and ((hr and x >= hr.pos.x and x <= hr.pos.x + hr.size.x and y >= hr.pos.y and y <= hr.pos.y + hr.size.y) or (not hr and x >= 0 and x <= self.size.x and y >= 0 and y <= self.size.y)) then
		return self
	end

	-- 没有任何命中
	return nil
end

--- 通过递归的方式，将坐标从世界坐标转换到相对坐标
---@param x any
---@param y any
function KView:screen_to_view(x, y)
	local this = self
	local view_list = {}
	local view_count = 0

	repeat
		view_count = view_count + 1
		view_list[view_count] = this

		this = this.parent
	until not this

	for i = view_count, 1, -1 do
		local v = view_list[i]

		x = (x - v.pos.x) / v.scale.x + v.anchor.x
		y = (y - v.pos.y) / v.scale.y + v.anchor.y
		if i < view_count and v.parent:isInstanceOf(KScrollList) then
			y = y + v.scroll_origin_y / v.scale.y
		end
	end

	return vround(x, y)
end

--- 通过递归的方式，将坐标从相对坐标转换到世界坐标
---@param x any
---@param y any
function KView:view_to_screen(x, y)
	local this = self

	repeat
		x = (x - this.anchor.x) * this.scale.x + this.pos.x
		y = (y - this.anchor.y) * this.scale.y + this.pos.y
		if this.parent and this.parent:isInstanceOf(KScrollList) then
			y = y - this.scroll_origin_y
		end

		this = this.parent
	until not this

	return vround(x, y)
end

--- 将坐标从一个视图的相对坐标系转换到另一个视图的相对坐标系
function KView:view_to_view(x, y, dest_view)
	local ix, iy = self:view_to_screen(x, y)

	return dest_view:screen_to_view(ix, iy)
end

--- 返回本视图在 LÖVE 窗口坐标下的输入矩形（供系统 IME 候选框定位）
--- view_to_screen 已含 window.scale，结果为 LÖVE 窗口像素（getWidth 空间）
---@return table|nil {x=,y=,w=,h=}
function KView:get_input_rect()
	if not self.size then
		return nil
	end

	local x1, y1 = self:view_to_screen(0, 0)
	local x2, y2 = self:view_to_screen(self.size.x, self.size.y)

	return {
		x = x1,
		y = y1,
		w = math.max(1, x2 - x1),
		h = math.max(1, y2 - y1)
	}
end

--- 向上递归查询 window
function KView:get_window()
	local this = self

	while this do
		if this:isInstanceOf(KWindow) then
			return this
		else
			this = this.parent
		end
	end

	return nil
end

--- 通过 id 递归查询孩子
---@param id any
function KView:get_child_by_id(id)
	if self.id == id then
		return self
	else
		for _, c in ipairs(self.children) do
			local found = c:get_child_by_id(id)

			if found then
				return found
			end
		end
	end

	return nil
end

-- alias
KView.ci = KView.get_child_by_id

-- 禁用视图，可选地应用禁用色调
function KView:disable(tint, color)
	self._disabled = true

	if tint == nil or tint == true then
		self:apply_disabled_tint(color)
	end
end

-- 启用视图，可选地移除禁用色调
function KView:enable(untint)
	self._disabled = false

	if untint == nil or untint == true then
		self:remove_disabled_tint()
	end
end

function KView:is_disabled()
	return self._disabled == true
end

function KView:focus()
	local w = self:get_window()

	if w then
		w:focus_view(self)
	end
end

function KView:defocus()
	local w = self:get_window()

	if w then
		w:focus_view(nil)
	end
end

function KView:is_focused()
	return self._focused == true
end

-- TODO: 这里有一个糟糕的设计，你会发现，_disabled 同时和 tint 与 hit_topmost 相关联。有时我只是想通过 _disabled 来避免 hit_topmost 的检查，但却会导致 tint 应用受影响。
function KView:apply_disabled_tint(color)
	self.colors.tint = color or self.disabled_tint_color

	for _, c in ipairs(self.children) do
		c:apply_disabled_tint(color)
	end
end

function KView:remove_disabled_tint()
	if not self._disabled then
		self.colors.tint = nil
	end

	for _, c in ipairs(self.children) do
		c:remove_disabled_tint()
	end
end

function KView:get_bounds()
	if self.ignore_bounds then
		return V.r(0, 0, 0, 0)
	end

	local xmin, xmax, ymin, ymax = 0, self.size.x, 0, self.size.y

	for _, c in ipairs(self.children) do
		if not c.ignore_bounds then
			local b = c:get_bounds()

			xmin = xmin > b.pos.x and b.pos.x or xmin
			ymin = ymin > b.pos.y and b.pos.y or ymin
			xmax = xmax < b.pos.x + b.size.x and b.pos.x + b.size.x or xmax
			ymax = ymax < b.pos.y + b.size.y and b.pos.y + b.size.y or ymax
		end
	end

	local w, h = (xmax - xmin) * self.scale.x, (ymax - ymin) * self.scale.y
	local x, y

	if self.parent then
		x, y = self:view_to_view(xmin, ymin, self.parent)
	else
		x, y = xmin, ymin
	end

	return V.r(x, y, w, h)
end

-- Static View，不会重绘自己和孩子，用于提供对静态内容或更新不频繁内容的高性能绘制
KStaticView = class("KStaticView", KView)
function KStaticView:initialize(size, image_name, image_scale)
	KStaticView.super.initialize(self, size, image_name, image_scale)
	self.canvas_cache = G.newCanvas(self.size.x, self.size.y)
	self.canvas_cache_dirty = true
end

function KStaticView:draw()
	-- if self.hidden then
	-- 	return
	-- end

	local pr, pg, pb, pa = G.getColor()
	local current_alpha = pa * self.alpha

	G.setColor(1, 1, 1, current_alpha)
	G.push()
	-- 转移坐标系
	G.scale(self.scale.x, self.scale.y)
	G.rotate(-self.r)
	G.translate(-self.anchor.x, -self.anchor.y)

	if not self.canvas_cache_dirty then
		G.draw(self.canvas_cache)
	else
		G.setCanvas(self.canvas_cache)
		G.clear()
		G.push()
		G.origin()

		if self.clip then
			if not self.clip_fn then
				self.clip_fn = function()
					G.rectangle("fill", 0, 0, self.size.x, self.size.y)
				end
			end

			G.stencil(self.clip_fn)
			G.setStencilTest("greater", 0)
		end

		self:_draw_self()

		if self.scroll_origin_y then
			G.push()
			G.translate(0, self.scroll_origin_y)
		end

		self:_draw_children()

		if self.scroll_origin_y then
			G.pop()
		end

		if self.clip then
			G.setStencilTest()
		end

		if self._focused then
			if self.draw_focus then
				self:draw_focus()
			end

			if self.colors.focused_outline then
				G.setColor_old(self.colors.focused_outline)
				G.rectangle("line", -1, -1, self.size.x + 1, self.size.y + 1)
			end
		end

		G.pop()
		G.setCanvas()
		self.canvas_cache_dirty = false

		G.draw(self.canvas_cache)
	end

	G.pop()
	G.setColor(pr, pg, pb, pa)
end

-- KVirtualView，只作为逻辑容器使用，不绘制自己，仅绘制孩子
KVirtualView = class("KVirtualView", KView)
KVirtualView.draw = KF.draw_virtual
KVirtualView.update = KF.update_only_propagate_to_children

KVirtualStaticView = class("KVirtualStaticView", KVirtualView)
function KVirtualStaticView:initialize(size)
	KVirtualStaticView.super.initialize(self, size)
	self.canvas_cache = G.newCanvas()
	self.canvas_cache_dirty = true
end

function KVirtualStaticView:draw()
	-- if self.hidden then
	-- 	return
	-- end
	local pr, pg, pb, pa = G.getColor()
	local current_alpha = pa * self.alpha

	G.setColor(1, 1, 1, current_alpha)
	G.push()
	-- 转移坐标系
	G.scale(self.scale.x, self.scale.y)
	G.rotate(-self.r)
	G.translate(-self.anchor.x, -self.anchor.y)

	if not self.canvas_cache_dirty then
		G.draw(self.canvas_cache)
	else
		G.setCanvas(self.canvas_cache)
		G.clear()
		G.push()
		G.origin()

		self:_draw_children()

		G.pop()
		G.setCanvas()
		self.canvas_cache_dirty = false

		G.draw(self.canvas_cache)
	end

	G.pop()
	G.setColor(pr, pg, pb, pa)
end

KImageView = class("KImageView", KView)
KImageView.static.init_arg_names = {"image_name", "size", "image_scale"}

function KImageView:initialize(image_name, size, image_scale)
	KView.initialize(self, size, image_name, image_scale)

	local dt = self._deserialize_table

	for _, v in pairs({"up", "down", "click"}) do
		local k = "propagate_on_" .. v

		if dt and dt[k] ~= nil then
			self[k] = dt[k]
		else
			self[k] = true
		end
	end
end

-- kui 的顶层模块，无 parent
KWindow = class("KWindow", KView)

KWindow:append_serialize_keys("origin")

function KWindow:initialize(size)
	KWindow.super.initialize(self, size)

	self.origin = V.v(0, 0)
	self._last_mouse_pos = V.v(0, 0)
	self._last_mouse_screen_pos = V.v(0, 0)

	self.drag_threshold = 4
	self.focused = nil
end

function KWindow:draw()
	G.push()
	G.translate(self.origin.x, self.origin.y)
	G.setColor(1, 1, 1, 1)
	KView.draw(self)
	G.pop()
end

function KWindow:draw_child(child)
	G.push()
	G.translate(self.origin.x, self.origin.y)
	G.scale(self.scale.x, self.scale.y)
	G.rotate(-self.r)
	G.translate(-self.anchor.x, -self.anchor.y)
	child:draw()
	G.pop()
end

function KWindow:screen_to_view(x, y)
	return vround((x - self.pos.x) / self.scale.x + self.anchor.x, (y - self.pos.y) / self.scale.y + self.anchor.y)
end

function KWindow:get_mouse_position()
	local x, y = love.mouse.getPosition()

	return x - self.origin.x, y - self.origin.y, love.mouse.isDown(1, 2)
end

function KWindow:mousepressed(x, y, button, istouch)
	x, y = x - self.origin.x, y - self.origin.y
	self._mouse_down_pos = V.v(x, y)

	local wx, wy = self:screen_to_view(x, y)

	log.paranoid("x,y:%s,%s  button:%s, istouch:%s, wx,wy:%s,%s  ", x, y, button, istouch, wx, wy)

	local event_name

	if button == 1 or button == 2 then
		event_name = "on_down"

		local dv = self:hit_topmost(wx, wy, function(v)
			return not v.propagate_drag or v.can_drag
		end)

		self._drag_view = dv and dv.can_drag and dv or nil

		log.paranoid("  _drag_view:%s", self._drag_view)
	elseif button == "wu" or button == "wd" then
		event_name = "on_scroll"
	else
		log.paranoid("button press not handled: %s", button)

		return
	end

	local hl = self:hit_all(wx, wy)

	self._click_start_view = nil

	for _, v in pairs(hl) do
		if v.on_click then
			self._click_start_view = v

			break
		elseif not v.propagate_on_click then
			break
		end
	end

	local responder = self.responder

	if event_name == "on_down" and responder and responder.on_click_outside and self._click_start_view ~= responder then
		responder:on_click_outside()
	end

	for _, v in pairs(hl) do
		log.paranoid(" checking event %s in view %s[%s]", event_name, tostring(v), v.id)

		if v[event_name] then
			log.paranoid(" > handling event %s in view %s[%s]", event_name, tostring(v), v.id)

			local vx, vy = v:screen_to_view(x, y)

			if not v[event_name](v, button, vx, vy, istouch) then
				break
			end
		elseif not v["propagate_" .. event_name] then
			break
		end
	end
end

function KWindow:wheelmoved(dx, dy)
	local x, y = love.mouse.getPosition()

	log.debug("dx:%s dy:%s", dx, dy)

	local button

	if dy > 0 then
		button = "wu"
	elseif dy < 0 then
		button = "wd"
	end

	self:mousepressed(x, y, button)
end

function KWindow:mousereleased(x, y, button, istouch)
	x, y = x - self.origin.x, y - self.origin.y

	log.paranoid("x:%s, y:%s, button:%s istouch:%s", x, y, button, istouch)

	if not self._mouse_down_pos then
		return
	end

	local mth = self.drag_threshold * self.scale.x
	local moved = mth < math.abs(self._mouse_down_pos.x - x) or mth < math.abs(self._mouse_down_pos.y - y)
	local wx, wy = self:screen_to_view(x, y)
	local hl = self:hit_all(wx, wy)

	if moved and self._drag_view then
		for _, v in pairs(hl) do
			if v == self._drag_view then
				if v.on_dropped then
					v:on_dropped(istouch)
				end
			elseif v.on_drop then
				if not v:on_drop(self._drag_view, istouch) then
					break
				end
			elseif not v.propagate_on_drop then
				break
			end
		end
	else
		for _, v in pairs(hl) do
			log.paranoid(" checking event %s in view %s[%s]", "up", tostring(v), v.id)

			if v.on_up then
				log.paranoid(" > handling event %s in view %s[%s]", "up", tostring(v), v.id)

				local vx, vy = v:screen_to_view(x, y)

				if not v:on_up(button, vx, vy, self._drag_view, istouch) then
					break
				end
			elseif not v.propagate_on_up then
				break
			end
		end

		for _, v in pairs(hl) do
			log.paranoid(" checking event %s in view %s[%s]", "click", tostring(v), v.id)

			if v.on_click and v == self._click_start_view then
				log.paranoid(" > handling event %s in view %s[%s]", "click", tostring(v), v.id)

				local vx, vy = v:screen_to_view(x, y)

				if not v:on_click(button, vx, vy, istouch, moved) then
					break
				end
			elseif not v.propagate_on_click then
				break
			end
		end
	end

	self._drag_view = nil
end

function KWindow:touchpressed(id, x, y, dx, dy, pressure)
	x, y = x - self.origin.x, y - self.origin.y

	log.paranoid("x:%s, y:%s, id:%s", x, y, id)

	local wx, wy = self:screen_to_view(x, y)
	local hl = self:hit_all(wx, wy)
	local event_name = "on_touch_down"

	for _, v in pairs(hl) do
		log.paranoid(" checking event %s in view %s", event_name, tostring(v))

		if v[event_name] then
			log.paranoid(" > handling event %s in view %s", event_name, tostring(v))

			local vx, vy = v:screen_to_view(x, y)

			if not v[event_name](v, id, vx, vy, dx, dy, pressure) then
				break
			end
		elseif not v["propagate_" .. event_name] then
			break
		end
	end
end

function KWindow:touchreleased(id, x, y, dx, dy, pressure)
	x, y = x - self.origin.x, y - self.origin.y

	log.paranoid("x:%s, y:%s, id:%s", x, y, id)

	local wx, wy = self:screen_to_view(x, y)
	local hl = self:hit_all(wx, wy)
	local event_name = "on_touch_up"

	for _, v in pairs(hl) do
		log.paranoid(" checking event %s in view %s", event_name, tostring(v))

		if v[event_name] then
			log.paranoid(" > handling event %s in view %s", event_name, tostring(v))

			local vx, vy = v:screen_to_view(x, y)

			if not v[event_name](v, id, vx, vy, dx, dy, pressure) then
				break
			end
		elseif not v["propagate_" .. event_name] then
			break
		end
	end
end

function KWindow:touchmoved(id, x, y, dx, dy, pressure)
	x, y = x - self.origin.x, y - self.origin.y

	local wx, wy = self:screen_to_view(x, y)
	local hl = self:hit_all(wx, wy)
	local event_name = "on_touch_move"

	for _, v in pairs(hl) do
		log.paranoid(" checking event %s in view %s", event_name, tostring(v))

		if v[event_name] then
			log.paranoid(" > handling event %s in view %s", event_name, tostring(v))

			local vx, vy = v:screen_to_view(x, y)

			if not v[event_name](v, id, vx, vy, dx, dy, pressure) then
				break
			end
		elseif not v["propagate_" .. event_name] then
			break
		end
	end
end

local function KWindow_hit_topmost_filter(v)
	return not v.propagate_on_enter or v.on_enter ~= nil or v.on_exit ~= nil
end

KWindow._update_core = KWindow.super.update

function KWindow:update(dt)
	local x, y = 0, 0
	local button_1_down = false
	local touches = love.touch.getTouches()

	if touches and #touches > 0 then
		x, y = love.touch.getPosition(touches[1])
		x, y = x - self.origin.x, y - self.origin.y
		button_1_down = true
	else
		x, y = self:get_mouse_position()
		button_1_down = love.mouse.isDown(1)
	end

	local pmx, pmy = self._last_mouse_pos.x, self._last_mouse_pos.y

	if button_1_down then
		local dx, dy = x - pmx, y - pmy

		if self._mouse_down_pos then
			local mdx, mdy = self._mouse_down_pos.x, self._mouse_down_pos.y
			local mth = self.drag_threshold * self.scale.x

			if mth >= math.abs(mdx - x) and mth >= math.abs(mdy - y) then
				goto label_70_0
			end
		end

		local dv = self._drag_view

		if dv ~= nil then
			local csv = self._click_start_view

			if csv and csv.on_exit then
				csv:on_exit()

				self._click_start_view = nil
			end

			dv.pos.x = dv.pos.x + dx / self.scale.x
			dv.pos.y = dv.pos.y + dy / self.scale.y

			if dv.drag_limits then
				local dl = dv.drag_limits

				dv.pos.x = km.clamp(dl.pos.x, dl.pos.x + dl.size.x, dv.pos.x)
				dv.pos.y = km.clamp(dl.pos.y, dl.pos.y + dl.size.y, dv.pos.y)
			end
		end

		::label_70_0::
	end

	-- 更新鼠标位置，供 update 中的孩子使用
	self._last_mouse_screen_pos.x, self._last_mouse_screen_pos.y = self:screen_to_view(x, y)
	self._last_mouse_pos.x, self._last_mouse_pos.y = x, y
	self._update_core(self, dt)

	-- 常态优化：鼠标未动且未拖拽时跳过 enter/exit 检测（鼠标移动后自动恢复）
	if x ~= pmx or y ~= pmy or self._drag_view then
		local lev = self._last_enter_view
		local nev = self:hit_topmost(self._last_mouse_screen_pos.x, self._last_mouse_screen_pos.y, KWindow_hit_topmost_filter)

		if lev ~= nev then
			if lev and lev.on_exit then
				lev:on_exit(self._drag_view)
			end

			if nev and nev.on_enter and not self.disable_mouse_enter then
				nev:on_enter(self._drag_view)
			end

			self._last_enter_view = nev
		end
	end
end

function KWindow:focus_view(v)
	local c = self.focused

	if c then
		self.focused = nil
		c._focused = nil

		if c.on_defocus then
			c:on_defocus()
		end
	end

	if v then
		self.focused = v
		v._focused = true

		if v.on_focus then
			v:on_focus()
		end
	end
end

function KWindow:find_next_focus(root, focused, key, reverse)
	local function get_dir(vx, vy, restrict_dir, threshold)
		if not restrict_dir or restrict_dir == "+" or restrict_dir == "normal" then
			if vx >= math.abs(vy) then
				return "right"
			elseif vx <= -1 * math.abs(vy) then
				return "left"
			elseif vy >= math.abs(vx) then
				return "down"
			elseif vy <= -1 * math.abs(vx) then
				return "up"
			end
		elseif restrict_dir == "vertical" then
			if threshold < vy then
				return "down"
			elseif vy < -threshold then
				return "up"
			else
				return nil
			end
		elseif restrict_dir == "horizontal" then
			if threshold < vx then
				return "right"
			elseif vx < -threshold then
				return "left"
			else
				return nil
			end
		end
	end

	local all = root:flatten(function(v)
		return v.on_keypressed and not v:is_disabled() and not v.hidden and not v.focus_nav_ignore
	end, function(v)
		return not v:is_disabled() and not v.hidden
	end)

	if #all < 1 then
		log.paranoid("sorted list of views is empty")

		return
	end

	local root_pos_list = {}

	for _, v in pairs(all) do
		local vox, voy = 0, 0

		if v.focus_nav_offset then
			vox, voy = v.focus_nav_offset.x, v.focus_nav_offset.y
		elseif v.anchor then
			vox, voy = v.anchor.x, v.anchor.y
		end

		table.insert(root_pos_list, {v, v:view_to_view(vox, voy, root)})
	end

	table.sort(root_pos_list, function(i1, i2)
		local v1, p1x, p1y = unpack(i1)
		local v2, p2x, p2y = unpack(i2)

		if v1.focus_order == v2.focus_order then
			if p1y == p2y then
				return p1x < p2x
			else
				return p1y < p2y
			end
		else
			return v1.focus_order < v2.focus_order
		end
	end)

	local sorted = table.map(root_pos_list, function(k, v)
		return v[1]
	end)
	local fidx = table.keyforobject(sorted, focused)

	if not fidx then
		fidx = key == "tab" and reverse and #sorted or 1
		focused = sorted[fidx]
	elseif focused.focus_nav_override and focused.focus_nav_override[key] then
		local dest = focused.focus_nav_override[key]

		if dest ~= "none" then
			focused = focused.focus_nav_override[key]
		end
	else
		do
			local fox, foy = 0, 0

			if focused.focus_nav_offset then
				fox, foy = focused.focus_nav_offset.x, focused.focus_nav_offset.y
			elseif focused.anchor then
				fox, foy = focused.anchor.x, focused.anchor.y
			end

			local fposx, fposy = focused:view_to_view(fox, foy, root)

			if key == "tab" then
				fidx = km.zmod(fidx + (reverse and -1 or 1), #sorted)
				focused = sorted[fidx]

				log.paranoid("after tab. fidx:%s focused:%s", fidx, focused)
			elseif table.contains({"up", "down", "left", "right"}, key) then
				local dir_passes

				if focused.focus_nav_dir then
					dir_passes = {focused.focus_nav_dir}
				elseif key == "up" or key == "down" then
					dir_passes = {"+", "vertical"}
				elseif key == "left" or key == "right" then
					dir_passes = {"+", "horizontal"}
				end

				for _, nav_dir in pairs(dir_passes) do
					local fx, fy = 1, 1

					if key == "up" or key == "down" then
						fx = nav_dir == "+" and 3 or 1
					elseif key == "left" or key == "right" then
						fy = nav_dir == "+" and 3 or 1
					end

					table.sort(root_pos_list, function(i1, i2)
						local p1x, p1y, p2x, p2y = i1[2], i1[3], i2[2], i2[3]
						local d1x, d1y = (p1x - fposx) * fx, (p1y - fposy) * fy
						local d2x, d2y = (p2x - fposx) * fx, (p2y - fposy) * fy
						local d1, d2 = d1x * d1x + d1y * d1y, d2x * d2x + d2y * d2y

						return d1 < d2
					end)

					for _, row in pairs(root_pos_list) do
						local v, vx, vy = unpack(row)
						local dir = get_dir(vx - fposx, vy - fposy, nav_dir, 5)

						log.paranoid("key:%s pass:%s fpos:%s,%s  v:%s pos:%s,%s  dir:%s", key, nav_dir, fposx, fposy, v, vx, vy, dir)

						if v ~= focused and dir == key then
							focused = v

							goto label_73_0
						end
					end
				end
			end
		end

		::label_73_0::
	end

	return focused
end

function KWindow:set_responder(view)
	self.responder = view
	-- 输入权交给带 on_textinput 的响应者时才开启系统文本输入（IME），
	-- 否则关闭，避免非英文输入法拦截按键导致 love.keypressed 无法触发。
	-- 虚拟键盘（is_virtual_keyboard）不开启 IME。
	-- SDL UILess 自绘候选：候选框位置由 ime_rect 决定（IME_PositionCandidateList 在矩形下方绘制），
	-- 传输入控件矩形即可让候选跟随输入框（TSF 输入法的系统候选不受控，UILess 自绘才可控）。
	local enable = view ~= nil and view.on_textinput ~= nil and not view.is_virtual_keyboard
	if enable then
		local rect = view.get_input_rect and view:get_input_rect()

		if rect and rect.w and rect.w > 0 then
			-- LÖVE 窗口像素 → SDL 客户区物理像素（LÖVE 的 setTextInput 矩形直接透传 SDL，不含 DPI 换算）
			local dpi = love.window.getDPIScale()
			love.keyboard.setTextInput(true, math.floor(rect.x * dpi + 0.5), math.floor(rect.y * dpi + 0.5), math.max(1, math.floor(rect.w * dpi + 0.5)), math.max(1, math.floor(rect.h * dpi + 0.5)))

			return
		end
	end
	love.keyboard.setTextInput(enable)
end

function KWindow:destroy()
	self.responder = nil
	KWindow.super.destroy(self)
	love.keyboard.setTextInput(false)
end

function KWindow:keypressed(key, isrepeat)
	if self.responder and self.responder.on_keypressed and self.responder:on_keypressed(key) then
		log.paranoid("FOCUS: keypress handled by focused view: %s", self.focused)

		return true
	end

	if self.focused and self.focused.on_keypressed and self.focused:on_keypressed(key) then
		log.paranoid("FOCUS: keypress handled by focused view: %s", self.focused)

		return true
	end

	if self.responder then
		local reverse

		if key == "tab" then
			reverse = love.keyboard.isDown("lshift") or love.keyboard.isDown("rshift")
		end

		local next_view = self:find_next_focus(self.responder, self.focused, key, reverse)

		self:focus_view(next_view)
	end
end

function KWindow:keyreleased(key)
	if self.responder then
		local responder = self.responder

		if responder and responder.on_keyreleased then
			return responder:on_keyreleased(key)
		end
	end
end

function KWindow:textinput(t)
	local r = self.responder

	if r and r.on_textinput then
		r:on_textinput(t)
	end
end

KLabel = class("KLabel", KImageView)

KLabel:append_serialize_keys("text", "text_offset", "text_align", "text_size", "colors", "line_height", "font_name", "font_size")

KLabel.static.init_arg_names = {"size", "image_name"}

function KLabel:initialize(size, image_name)
	self.text = ""
	self.text_offset = V.v(0, 0)
	self.font = nil
	self.font_name = nil
	self.font_size = nil
	self.text_align = "center"
	self.line_height = 1
	self._loaded_font_name = nil
	self._loaded_font_size = nil

	KImageView.initialize(self, image_name, size)

	if not self.text_size then
		self.text_size = self.size
	end

	if not self.colors.text then
		self.colors.text = {0, 0, 0, 255}
	end
end

function KLabel:_draw_self()
	KLabel.super._draw_self(self)
	self:_load_font()

	G.setFont(self.font)
	self.font:setLineHeight(self.line_height)

	local pr, pg, pb, pa = G.getColor()

	if self.colors.text then
		local new_c1, new_c2, new_c3, new_c4 = self.colors.text[1], self.colors.text[2], self.colors.text[3], self.colors.text[4] or 255

		if self.colors.tint then
			local tint_c = self.colors.tint
			new_c1 = new_c1 * tint_c[1]
			new_c2 = new_c2 * tint_c[2]
			new_c3 = new_c3 * tint_c[3]
			new_c4 = new_c4 * tint_c[4]
		end

		new_c4 = new_c4 * self.alpha * pa / 255

		G.setColor_old(new_c1, new_c2, new_c3, new_c4)
	end

	local voff = self.font_adj and self.font_adj.top or 0

	G.printf(self.text, self.text_offset.x, self.text_offset.y + voff, self.text_size.x, self.text_align)
	G.setColor(pr, pg, pb, pa)
end

function KLabel:get_wrap_lines()
	self:_load_font()

	local width, wrapped = self.font:getWrap(self.text, self.text_size.x)

	return width, #wrapped, wrapped
end

function KLabel:_load_font()
	if not self.font or self._loaded_font_name ~= self.font_name or self._loaded_font_size ~= self.font_size then
		self._loaded_font_name = self.font_name
		self._loaded_font_size = self.font_size

		if self.font_name and self.font_size then
			self.font = F:f(self.font_name, self.font_size)
			self.font_adj = F:f_adj(self.font_name, self.font_size)
		else
			log.error("Font not specified for %s", self)

			self.font = G:getFont()
			self.font_adj = {
				size = 1
			}
		end
	end
end

KTextLabel = class("KTextLabel", KView)
KTextLabel:append_serialize_keys("text", "text_offset", "text_align", "text_size", "colors", "line_height", "font_name", "font_size")
KTextLabel.static.init_arg_names = {"size"}

function KTextLabel:initialize(size)
	self.text = ""
	self.text_offset = V.v(0, 0)
	self.font = nil
	self.font_name = nil
	self.font_size = nil
	self.text_align = "center"
	self.line_height = 1
	self._loaded_font_name = nil
	self._loaded_font_size = nil

	KView.initialize(self, size)

	if not self.text_size then
		self.text_size = self.size
	end

	if not self.colors.text then
		self.colors.text = {0, 0, 0, 255}
	end
end

function KTextLabel:_draw_self()
	self:_load_font()

	G.setFont(self.font)
	self.font:setLineHeight(self.line_height)

	local pr, pg, pb, pa = G.getColor()

	local new_c1, new_c2, new_c3, new_c4 = self.colors.text[1], self.colors.text[2], self.colors.text[3], self.colors.text[4]

	if self.colors.tint then
		local tint_c = self.colors.tint
		new_c1 = new_c1 * tint_c[1]
		new_c2 = new_c2 * tint_c[2]
		new_c3 = new_c3 * tint_c[3]
		new_c4 = new_c4 * tint_c[4]
	end

	new_c4 = new_c4 * self.alpha * pa / 255

	G.setColor_old(new_c1, new_c2, new_c3, new_c4)

	local voff = self.font_adj and self.font_adj.top or 0

	G.printf(self.text, self.text_offset.x, self.text_offset.y + voff, self.text_size.x, self.text_align)
	G.setColor(pr, pg, pb, pa)
end

function KTextLabel:get_wrap_lines()
	self:_load_font()

	local width, wrapped = self.font:getWrap(self.text, self.text_size.x)

	return width, #wrapped, wrapped
end

function KTextLabel:_load_font()
	if not self.font or self._loaded_font_name ~= self.font_name or self._loaded_font_size ~= self.font_size then
		self._loaded_font_name = self.font_name
		self._loaded_font_size = self.font_size

		if self.font_name and self.font_size then
			self.font = F:f(self.font_name, self.font_size)
			self.font_adj = F:f_adj(self.font_name, self.font_size)
		else
			log.error("Font not specified for %s", self)

			self.font = G:getFont()
			self.font_adj = {
				size = 1
			}
		end
	end
end

KButton = class("KButton", KLabel)

function KButton:initialize(size, image_name)
	KLabel.initialize(self, size, image_name)

	self.highlighted = false
	self.propagate_on_up = false
	self.propagate_on_down = false
	self.propagate_on_click = false
	self.propagate_on_touch_down = false
	self.propagate_on_touch_up = false
	self.propagate_on_touch_move = false
end

KButtonNoText = class("KButtonNoText", KImageView)
function KButtonNoText:initialize(size, image_name)
	KImageView.initialize(self, image_name, size)

	self.propagate_on_up = false
	self.propagate_on_down = false
	self.propagate_on_click = false
	self.propagate_on_touch_down = false
	self.propagate_on_touch_up = false
	self.propagate_on_touch_move = false
end

KImageButton = class("KImageButton", KButtonNoText)

KImageButton:append_serialize_keys("default_image_name", "hover_image_name", "click_image_name", "disable_image_name")

KImageButton.static.init_arg_names = {"default_image_name", "hover_image_name", "click_image_name", "disable_image_name"}

function KImageButton:initialize(default_image_name, hover_image_name, click_image_name, disable_image_name)
	self.default_image_name = default_image_name
	self.hover_image_name = hover_image_name or default_image_name
	self.click_image_name = click_image_name or hover_image_name or default_image_name
	self.disable_image_name = disable_image_name

	KButtonNoText.initialize(self, nil, default_image_name)
end

function KImageButton:on_enter(drag_view)
	if not self:is_disabled() then
		self:set_image(self.hover_image_name)
	end
end

function KImageButton:on_exit(drag_view)
	if not self:is_disabled() then
		self:set_image(self.default_image_name)
	end
end

function KImageButton:on_down(button, x, y)
	if not self:is_disabled() then
		self:set_image(self.click_image_name)
	end
end

function KImageButton:on_up(button, x, y)
	if not self:is_disabled() then
		self:set_image(self.hover_image_name)
	end
end

function KImageButton:on_focus()
	self:on_enter()
end

function KImageButton:on_defocus()
	self:on_exit()
end

function KImageButton:on_keypressed(key, is_repeat)
	if key == "return" and not self:is_disabled() then
		self:on_click()

		return true
	end
end

function KImageButton:apply_disabled_tint(color)
	if self.disable_image_name then
		self:set_image(self.disable_image_name)
	else
		if self.default_image_name then
			self:set_image(self.default_image_name)
		end

		KImageButton.super.apply_disabled_tint(self, color)
	end
end

function KImageButton:remove_disabled_tint()
	if self.disable_image_name then
		self:set_image(self.default_image_name)
	else
		KImageButton.super.remove_disabled_tint(self)
	end
end

KScrollList = class("KScrollList", KView)

KScrollList:append_serialize_keys("scroll_amount", "scroll_acceleration", "scroller_width", "scroller_margin", "scroller_hidden", "drag_scroll_threshold")

function KScrollList:initialize(size)
	self.scroll_origin_y = 0
	self._bottom_y = 0
	self.scroll_amount = 1
	self.scroll_acceleration = 2
	self.scroller_width = 16
	self.scroller_margin = 4
	self.scroller_hidden = false
	self.drag_scroll_threshold = 0

	KView.initialize(self, size)

	self.clip = true
	self.propagate_on_scroll = false

	if not self.colors.scroller_background then
		self.colors.scroller_background = {220, 220, 220, 255}
	end

	if not self.colors.scroller_foreground then
		self.colors.scroller_foreground = {180, 180, 180, 255}
	end

	self:set_scroller_size()
end

function KScrollList:set_scroller_size(width, margin)
	if width then
		self.scroller_width = width
	end

	if margin then
		self.scroller_margin = margin
	end

	self.scroller_rect = V.r(self.size.x - self.scroller_width - 2 * self.scroller_margin, 0, self.scroller_width + 2 * self.scroller_margin, self.size.y)
end

function KScrollList:draw()
	KScrollList.super.draw(self)
	G.push()
	G.scale(self.scale.x, self.scale.y)
	G.rotate(-self.r)

	if not self.scroller_hidden and self._bottom_y > self.size.y then
		local _, _, _, pa = G.getColor()
		local bg = self.colors.scroller_background
		local fg = self.colors.scroller_foreground
		G.setColor(bg[1] / 255, bg[2] / 255, bg[3] / 255, bg[4] * pa / 255)
		G.rectangle("fill", self.scroller_rect.pos.x, self.scroller_rect.pos.y, self.scroller_rect.size.x, self.scroller_rect.size.y)
		G.setColor(fg[1] / 255, fg[2] / 255, fg[3] / 255, fg[4] * pa / 255)

		local scroller_height = self.size.y / self._bottom_y * (self.size.y - 2 * self.scroller_margin)
		local scroller_offset = -self.scroll_origin_y / self._bottom_y * (self.size.y - 2 * self.scroller_margin)

		G.rectangle("fill", self.size.x - self.scroller_width - self.scroller_margin, scroller_offset + self.scroller_margin, self.scroller_width, scroller_height)
	end

	G.pop()
end

function KScrollList:clear_rows()
	self._bottom_y = 0
	self.scroll_origin_y = 0

	self:remove_children()
end

function KScrollList:add_row(view)
	view.pos.y = self._bottom_y
	self._bottom_y = self._bottom_y + view.size.y

	self:add_child(view)
end

function KScrollList:is_at_bottom()
	return self.size.y - self.scroll_origin_y >= self._bottom_y
end

function KScrollList:is_at_top()
	return self.scroll_origin_y == 0
end

function KScrollList:scroll_to_bottom()
	self.scroll_origin_y = -(self._bottom_y - self.size.y)
end

function KScrollList:scroll_to_top()
	self.scroll_origin_y = 0
end

function KScrollList:scroll_to_show_y(y)
	self.scroll_origin_y = -1 * (y - self.size.y * 0.5)
	self.scroll_origin_y = km.clamp(-(self._bottom_y - self.size.y), 0, self.scroll_origin_y)
end

function KScrollList:update(dt)
	KScrollList.super.update(self, dt)

	local mx, my, any_button_down = self:get_window():get_mouse_position()
	local _, wy = self:screen_to_view(mx, my)

	if not any_button_down and self._down_y then
		-- 兜底：当抬手事件未命中列表时，避免拖拽状态泄漏到下一次点击
		self._down_y = nil
		self._drag_in_scroller = nil
		self._scroll_origin_start = nil
	end

	if any_button_down and self._down_y then
		local a = wy - self._down_y
		if math.abs(a) <= self.drag_scroll_threshold then
			return
		end

		if self._drag_in_scroller then
			-- 滚动条拖拽：比例 1:1 平滑映射到内容滚动量
			local scroller_height = self.size.y / self._bottom_y * (self.size.y - 2 * self.scroller_margin)
			local scroller_range = self.size.y - 2 * self.scroller_margin - scroller_height

			if scroller_range > 0 then
				local content_range = self._bottom_y - self.size.y
				local ratio = content_range / scroller_range

				self.scroll_origin_y = km.clamp(-(self._bottom_y - self.size.y), 0, self._scroll_origin_start - a * ratio)
			end
		else
			-- 内容区拖拽：1:1 跟随鼠标（向下拖 = 向上滚）
			self.scroll_origin_y = km.clamp(-(self._bottom_y - self.size.y), 0, self._scroll_origin_start + a)
			self._target_y = nil -- 拖拽时取消滚轮插值动画
		end
	elseif self._target_y ~= nil then
		-- 平滑插值到滚轮目标位置
		local diff = self._target_y - self.scroll_origin_y

		if math.abs(diff) < 0.5 then
			self.scroll_origin_y = self._target_y
			self._target_y = nil
		else
			self.scroll_origin_y = self.scroll_origin_y + diff * math.min(1, 14 * dt)
		end
	end
end

function KScrollList:on_down(button, x, y)
	-- log.error("button:%s x:%s, y:%s", button, x, y)

	if button == 1 and self._bottom_y > self.size.y then
		self._down_y = y
		self._scroll_origin_start = self.scroll_origin_y
		self._drag_in_scroller = V.is_inside(V.v(x, y), self.scroller_rect)
	end
end

function KScrollList:on_up(button, x, y)
	-- log.error()

	self._down_y = nil
	self._drag_in_scroller = nil
	self._scroll_origin_start = nil
end

function KScrollList:on_exit()
	log.debug()
-- 不在 on_exit 中清除拖拽状态：鼠标离开容器不应中断进行中的拖拽
-- 拖拽状态只在 on_up（鼠标松开）时才清除
end

---按像素滚动内容，实际位置由 update 平滑插值
---@param amount number 正数向上滚，负数向下滚
---@return boolean 是否发生了滚动
function KScrollList:scroll_by(amount)
	if self._bottom_y <= self.size.y then
		return false
	end

	local current = self._target_y ~= nil and self._target_y or self.scroll_origin_y

	self._target_y = km.clamp(-(self._bottom_y - self.size.y), 0, current + amount)

	return true
end

function KScrollList:on_scroll(button)
	-- 累积到目标位置，由 update 做平滑插值
	self:scroll_by((button == "wu" and 1 or -1) * self.scroll_amount)

	return false
end

local EXO_CANVAS

local function exo_canvas()
	if not EXO_CANVAS then
		EXO_CANVAS = G.newCanvas(2, 2)
	end

	return EXO_CANVAS
end

--- 骨骼动画视图。资源（exo / 图集）由 director 按 screen 的 required_exoskeletons 加载，
--- 本类只负责按 exo_name + exo_animation 播放与绘制。
ExoView = class("ExoView", KView)
ExoView.static.init_arg_names = {"exo_name", "exo_animation", "exo_scale_factor"}

function ExoView:initialize(exo_name, exo_animation, exo_scale_factor, overseer)
	KView.initialize(self)

	self.exo_name = exo_name
	self.exo_scale_factor = exo_scale_factor
	self.overseer = overseer
	self.runs = 0

	if overseer then
		self.action_cooldown = 8
		self.tick_ts = 0
		self.action_ts = 0
	end

	self:set_exo_animation(exo_animation or "loop")
end

--- 切换动画并重置时间。
---@param name string
function ExoView:set_exo_animation(name)
	self.exo_animation = name
	self.ts = 0
end

function ExoView:update(dt)
	-- 进度逻辑会直接改 exo_animation，这里按实际值重建动画名
	if self._animation_name ~= self.exo_animation then
		self._animation_name = self.exo_animation
		self._animation_key = self.exo_name .. "_" .. self.exo_animation
	end

	if self.ts <= 0 then
		self.runs = 0
	end

	self.ts = self.ts + dt

	local frame, runs = A:f(self._animation_key, self.ts, self.loop)

	if not frame then
		return
	end

	self._exo_frame = frame

	if not self.loop and self.runs ~= runs and runs > 0 and self.on_exo_finished then
		self:on_exo_finished(runs)
	end

	self.runs = runs

	if self.overseer then
		self.tick_ts = self.tick_ts + dt

		if not self.hidden and self.exo_animation ~= "loop_inactive" and self.tick_ts - self.action_ts >= self.action_cooldown then
			self:set_exo_animation("action")
			self.action_ts = self.tick_ts
			self.loop = false
		end
	end
end

function ExoView:on_exo_finished(runs)
	if self.overseer and self.exo_animation == "action" and runs == 1 then
		self:set_exo_animation("loop_active")
		self.loop = true
	end
end

function ExoView:_ensure_batch(count)
	if self.batch and self.batch_capacity >= count then
		return
	end

	local capacity = 64

	while capacity < count do
		capacity = capacity * 2
	end

	self.batch = G.newSpriteBatch(exo_canvas(), capacity, "stream")
	self.batch_capacity = capacity
end

function ExoView:_draw_self()
	local frame = self._exo_frame

	if not frame then
		return
	end

	local exo = EXO:get_exo_by_frame(frame)

	if not exo then
		return
	end

	self:_ensure_batch(frame.count)

	local buf = exo.floats
	local batch = self.batch
	local batch_count = 0
	local current_atlas
	local last_alpha
	local scale_factor = self.exo_scale_factor

	batch:clear()

	for idx = 0, frame.count - 1 do
		local o = frame.base + idx * 10

		if buf[o] == 1 then
			local part = exo.parts[buf[o + 1]]

			if part then
				local ss = I:s(part[1])

				if ss then
					if ss.atlas and ss.atlas ~= current_atlas then
						if batch_count > 0 then
							G.draw(batch)

							batch_count = 0
						end

						batch:clear()

						last_alpha = nil
						current_atlas = ss.atlas
						batch:setTexture(I:i(current_atlas))
					end

					local alpha = buf[o + 2]

					if alpha ~= last_alpha then
						batch:setColor(1, 1, 1, alpha)

						last_alpha = alpha
					end

					local x, y, sx, sy, r = buf[o + 3], buf[o + 4], buf[o + 5], buf[o + 6], buf[o + 7]
					local ref_scale = ss.ref_scale or 1
					local pox, poy = part[2], part[3]

					if scale_factor then
						x = x * scale_factor
						y = y * scale_factor
						pox = pox * scale_factor
						poy = poy * scale_factor
					end

					local ox = 0.5 * ss.size[0] - ss.trim[0] - pox / ref_scale
					local oy = 0.5 * ss.size[1] - ss.trim[1] - poy / ref_scale

					batch:add(ss.quad, x, y, r, sx * ref_scale, sy * ref_scale, ox, oy, buf[o + 8], buf[o + 9])

					batch_count = batch_count + 1
				end
			end
		end
	end

	if batch_count > 0 then
		G.draw(batch)
	end
end

function ExoView:destroy()
	self.batch = nil
	self._exo_frame = nil

	KView.destroy(self)
end

KVideoView = class("KVideoView", KView)
KVideoView.static.init_arg_names = {"video_name"}

function KVideoView:initialize(video_name)
	self.video_name = video_name
	self.video = love.graphics.newVideo(video_name)

	if not self.video then
		log.error("video not found: %s", video_name)

		return
	end

	local size = V.v(self.video:getWidth(), self.video:getHeight())

	log.debug("video name:%s", video_name)
	log.debug("video size:%s,%s", size.x, size.y)
	KView.initialize(self, size)
end

function KVideoView:_draw_self()
	if self.video then
		G.draw(self.video, 0, 0, 0, 1, 1)
	end
end
