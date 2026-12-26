local E = require("entity_db")
local I = require("lib.klove.image_db")
local GU = require("gui_utils")
local V = require("lib.klua.vector")
local v = V.v
local G = love.graphics
local M = {}

local styles = {
	white = {
		bg_color = {255, 255, 255, 255},
		color = {0, 0, 0, 255},
		shadow = true,
		font = "taunts",
		max_width = 160,
		tail = "bottom-left"
	},
	purple = {
		bg_color = {0, 0, 0, 255},
		color = {200, 60, 255, 255},
		font = "taunts",
		max_width = 160,
		tail = "top"
	},
	dark = {
		bg_color = {37, 43, 47, 255},
		color = {255, 255, 255, 255},
		font = "body",
		max_width = 200,
		tail = "bottom"
	}
}

function M.clear(gui)
	if gui.shoutbox then
		gui.shoutbox:remove(false)
	end
end

function M.remove(self, animated)
	if self.gui.shoutbox == self then
		self.gui.shoutbox = nil
	end
	self.update = KView.update
	if animated then
		self.gui.timer:tween(0.4, self, {
			alpha = 0,
			scale = {
				x = 0.4,
				y = 0.4
			}
		}, "in-back", function()
			self:remove_from_parent()
		end)
	else
		self:remove_from_parent()
	end
end

function M.update(self, dt)
	KView.update(self, dt)
	local gui = self.gui
	self.pos.x, self.pos.y = gui:g2u(self.world_pos)
	self.scale.x, self.scale.y = gui.game.camera.zoom, gui.game.camera.zoom
	if gui.game.store.tick_ts >= self.expires then
		self:remove(true)
	end
end

function M.draw_border(self)
	local width = G.getLineWidth()
	G.setLineWidth(self.border_width)
	KView.draw(self)
	G.setLineWidth(width)
end

function M.show_world(store, opts)
	local style = opts.world
	local shape = style.shape
	local fill, border = shape.fill, shape.border
	local name = table.concat({
		"_shoutbox",
		store.screen_scale,
		shape.width,
		shape.height,
		shape.x,
		shape.y,
		shape.w,
		shape.h,
		shape.tail,
		shape.base,
		shape.length,
		shape.lean,
		fill[1],
		fill[2],
		fill[3],
		border[1],
		border[2],
		border[3]
	}, "_")
	if not I.db_images[name] then
		local canvas = G.newCanvas(shape.width, shape.height, {
			msaa = 4,
			dpiscale = 1
		})
		G.push("all")
		G.reset()
		G.setCanvas(canvas)
		local left = shape.tail == "side-left"
		local top = shape.tail == "top"
		local offset = left and v(shape.w, shape.base) or v(shape.base, 0)
		local radius = shape.h / 5
		local vertices, tip = GU.rounded_rectangle(0, 0, shape.w, shape.h, 5, offset, radius / 6, shape.length, shape.lean)
		G.translate(shape.x + (left and shape.w or 0), shape.y + (top and shape.h or 0))
		G.scale(left and -1 or 1, top and -1 or 1)
		G.setColor(fill[1] / 255, fill[2] / 255, fill[3] / 255)
		G.rectangle("fill", 0, 0, shape.w, shape.h, radius, radius, 5)
		G.polygon("fill", unpack(vertices, tip, tip + 5))
		G.setLineJoin("bevel")
		G.setLineWidth(shape.h / 20)
		G.setColor(border[1] / 255, border[2] / 255, border[3] / 255)
		vertices[1] = "line"
		G.polygon(unpack(vertices))
		G.pop()
		canvas:setFilter("linear", "linear")
		I:add_image(name, canvas, "temp_game_texts", store.screen_scale, true)
	end

	local t = E:create_entity("decal_tween")
	E:add_comps(t, "texts")
	t.pos = V.vclone(opts.pos)
	t.duration = opts.duration or 3
	t.start_ts = store.tick_ts
	t.tween.ts = store.tick_ts
	local label = t.texts.list[1]
	label.text = opts.text or _(opts.text_key)
	label.size = V.vclone(style.size)
	label.font_name = style.font or "taunts"
	label.font_size = opts.font_size or style.font_size
	label.line_height = style.line_height
	label.color = style.text_color
	label.sprite_id = 2
	label.fit_height = true
	local sprites = t.render.sprites
	sprites[1].name = name
	sprites[1].flip_x = opts.flip_x
	sprites[2] = E:clone_c("sprite")
	sprites[2].offset = v(opts.flip_x and -style.offset.x or style.offset.x, style.offset.y)
	local props = t.tween.props
	if style.timed then
		E:add_comps(t, "timed")
		t.timed.duration = t.duration
		t.tween.remove = false
	else
		props[1].keys = {{0, 0}, {0.25, 255}, {t.duration - 0.25, 255}, {t.duration, 0}}
		props[2] = table.deepclone(props[1])
		props[2].sprite_id = 2
	end
	for i = 1, 2 do
		sprites[i].animated = false
		sprites[i].z = Z_BULLETS
		sprites[i].ts = store.tick_ts
		local pulse = E:clone_c("tween_prop")
		pulse.name = "scale"
		pulse.keys = {{0, v(1.01, 1.01)}, {0.4, v(0.99, 0.99)}, {0.8, v(1.01, 1.01)}}
		pulse.loop = true
		pulse.sprite_id = i
		props[style.timed and i or i + 2] = pulse
	end
	simulation:queue_insert_entity(t)
	return t
end

---在世界坐标 pos 显示气泡。width 和 height 含内边距，max_width 限制自动布局的文字宽度。
---style 默认 white，可选 purple、dark。单独传入的样式参数优先。
---@param store table
---@param opts table pos、text 或 text_key、duration、width、height、max_width、padding、padding_y、font、font_size、line_height、align、text_color、bg_color、border_color、border_width、radius、tail、shadow。颜色使用 RGBA 0–255，时长单位为秒。
---@return table
function M.show(store, opts)
	if opts.world then
		return M.show_world(store, opts)
	end
	local gui = store.game_gui
	local style = styles[opts.style or (opts.dialog and "dark" or "white")]
	local color = opts.dialog or style.color
	local padding = opts.padding or 40
	local py = opts.padding_y or 15
	local size = opts.font_size or 17
	local width = opts.width and opts.width - 2 * padding or opts.max_width or style.max_width
	local label = GGLabel:new(v(math.max(size, width), 0))
	label.text = opts.text or _(opts.text_key)
	label.font_name = opts.font or style.font
	label.font_size = size
	label.text_align = opts.align or "center"
	label.vertical_align = "middle"
	label.line_height = opts.line_height or 0.85
	label.colors.text = opts.text_color or color
	local tw, lines = label:get_wrap_lines()
	local th = math.ceil(lines * label:get_font_height() * label.line_height)
	label.size.x, label.size.y = tw, th
	local w, h = math.max(opts.width or 0, tw + 2 * padding), math.max(opts.height or 0, th + 2 * py)
	local box = KView:new(v(w, h))
	local tail = opts.tail or style.tail
	local side = tail:find("side")
	local left = tail:find("left")
	local right = tail:find("right")
	local top = tail:find("top")
	local bottom = tail:find("bottom")
	local scale = math.min(opts.radius and opts.radius / 6 or 1.6, w / 12, h / 12)
	local tip = math.ceil(9 * scale)
	local anchor = box.anchor
	local offset
	if side then
		anchor.x = left and -tip or w + tip
		anchor.y = top and h / 4 or bottom and h * 0.75 or h / 2
		offset = v(w, top and h - anchor.y or anchor.y)
	elseif tail == "none" then
		anchor.x, anchor.y = w / 2, h / 2
	else
		anchor.x = left and w / 4 or right and w * 0.75 or w / 2
		anchor.y = top and -tip or bottom and h + tip or h / 2
		offset = v((left or right) and w * 0.75 or w / 2, 0)
	end
	local vertices = GU.rounded_rectangle(0, 0, w, h, 5, offset, scale)
	local bg = KView:new(v(w, h))
	bg.scale = v(left and -1 or 1, top and -1 or 1)
	bg.anchor = v(w / 2, h / 2)
	bg.pos = v(w / 2, h / 2)
	bg.shape = {
		name = "polygon",
		args = vertices
	}
	bg.colors.background = opts.bg_color or style.bg_color
	bg.propagate_on_click = true
	if opts.shadow or (opts.shadow == nil and style.shadow) then
		local shadow = KView:new(v(w, h))
		shadow.scale = bg.scale
		shadow.shape = bg.shape
		shadow.colors.background = {0, 0, 0, 255}
		shadow.propagate_on_click = true
		shadow.anchor = bg.anchor
		shadow.pos = v(w / 2, h * 0.55)
		box:add_child(shadow)
	end
	box:add_child(bg)
	if opts.border_width ~= 0 then
		local border = KView:new(v(w, h))
		local outline = table.clone(vertices)
		outline[1] = "line"
		border.colors.background = opts.border_color or color
		border.shape = {
			name = "polygon",
			args = outline
		}
		border.propagate_on_click = true
		if opts.border_width then
			border.border_width = opts.border_width
			border.draw = M.draw_border
		end
		bg:add_child(border)
	end
	label.pos = v(math.floor((w - tw) / 2), math.floor((h - th) / 2))
	box:add_child(label)
	box.propagate_on_click = true
	box.propagate_on_down = true
	box.propagate_on_up = true
	box.gui = gui
	box.expires = store.tick_ts + (opts.duration or 3)
	box.world_pos = V.vclone(opts.pos)
	box.update = M.update
	box.remove = M.remove
	M.clear(gui)
	gui.shoutbox = box
	gui.layer_gui_game:add_child(box)
	box:update(0)
	return box
end

return M
