-- chunkname: @./all/game_editor_gui.lua
local log = require("lib.klua.log"):new("game_editor_gui")
local km = require("lib.klua.macros")

require("lib.klua.table")
require("klove.kui")

local kui_db = require("klove.kui_db")
local F = require("lib.klove.font_db")
local LU = require("level_utils")
local GENS = require("generations.registry")
local E = require("entity_db")
local U = require("utils")
local V = require("lib.klua.vector")
local GR = require("grid_db")
local bit = require("bit")
local band = bit.band

require("all.constants")
local timer = require("lib.hump.timer").new()
require("all.game_editor_classes")

local i18n = require("i18n")
local C = KE_CONST.colors

log:set_level("debug")

local gui = {}

gui.required_textures = {}
gui.plugin_required_textures = {}
gui.plugin_required_sounds = {}
gui.plugin_required_exoskeletons = {}

local function wid(id)
	return gui.window:get_child_by_id(id)
end

local function clear_responder(window)
	if window.responder then
		window.responder:set_input_focused(false)
		window:set_responder()
	end
end

local tool_icons = {
	entities = {{
		6,
		0.5,
		11,
		3.25,
		11,
		8.75,
		6,
		11.5,
		1,
		8.75,
		1,
		3.25,
		6,
		0.5
	}, {1, 3.25, 6, 6, 11, 3.25}, {6, 6, 6, 11.5}},
	paths = {{1, 8, 4, 8, 4, 11, 1, 11, 1, 8}, {8, 1, 11, 1, 11, 4, 8, 4, 8, 1}, {
		2.5,
		8,
		2.5,
		7,
		3.5,
		6,
		8.5,
		6,
		9.5,
		5,
		9.5,
		4
	}},
	grid = {{1, 1, 11, 1, 11, 11, 1, 11, 1, 1}, {1, 4.33, 11, 4.33}, {1, 7.67, 11, 7.67}, {4.33, 1, 4.33, 11}, {7.67, 1, 7.67, 11}}
}

--- 关卡下拉文案：序号 + 对应代际的 i18n 标题。
function gui:level_display_text(gen_id, local_idx)
	local key = GENS:level_title_key(gen_id, local_idx)
	local title = key and _(key) or nil

	if not title or title == "" or title == key then
		return tostring(local_idx)
	end

	return string.format("%d  %s", local_idx, title)
end

function gui:set_level_selection(gen_id, local_idx, mode)
	self.selection = {
		gen_id = gen_id,
		level_idx = local_idx,
		mode = mode
	}
	wid("tools_gen_id"):set_value(local_idx and gen_id or i18n:sw("Plugin", "zh-Hans", "插件"), true)
	wid("tools_level_name"):set_value(local_idx and self:level_display_text(gen_id, local_idx) or gen_id, true)
	wid("tools_game_mode"):set_value(self.mode_names[mode], true)

	local store = self.editor.store
	local current = store.custom_map_entry or store.gen_id
	local pending = gen_id ~= current or local_idx ~= (store.gen_id and store.level_idx) or mode ~= store.level_mode
	wid("tools_load").colors.background = pending and C.accent or C.surface
	self.pending_hint = nil
	if pending then
		local level = store.custom_map_entry or current .. "  " .. self:level_display_text(current, store.level_idx)
		self.pending_hint = string.format(i18n:sw("Editing  %s  /  %s      Click Load to switch", "zh-Hans", "正在编辑  %s  /  %s     点击加载切换关卡"), level, self.mode_names[store.level_mode])
	end
	self:set_placement()
end

function gui:show_selector(caption, rows, select_row)
	local popup = PopUpView:new(V.v(self.sw, self.sh))
	popup.colors.background = C.overlay
	self.window:add_child(popup)
	local unit = KE_CONST.PROP_H
	local gap = unit / 2
	local header = unit * 2
	local row_height = unit + KE_CONST.font_size
	local width = math.min(self.sw - unit, KE_CONST.PROP_W * 2 + header * 2)
	local height = math.min(self.sh - unit, header + gap + math.min(#rows, 14) * row_height)
	local panel = KEDialogPanel:new(self.sw, self.sh, width, height)
	popup:add_child(panel)
	function popup.on_click()
		popup:hide()
	end
	panel:add_header(caption)
	local list = KEList:new(V.v(width - unit, height - header - gap))
	list.pos = V.v(gap, header)
	list.scroll_amount = row_height * 2
	panel:add_child(list)
	popup.list_view = list
	local selected_y = 0
	for _, row in ipairs(rows) do
		local btn = KEAction:new(V.v(list.size.x - unit, row_height))
		btn.text = row.text
		btn.text_align = "left"
		btn.text_offset.x = gap
		btn.font_size = KE_CONST.font_size + gap / 5
		list:add_row(btn)
		if row.selected then
			btn.colors.background = C.accent
			selected_y = btn.pos.y + row_height / 2
		end
		function btn.on_click(this, button, x, y, istouch, moved)
			if not moved then
				popup:hide()
				select_row(row.value)
			end
		end
	end
	if list._bottom_y > list.size.y then
		list:scroll_to_show_y(selected_y)
	end
	popup:show()
end

function gui:show_level_selector()
	if not self.selection.level_idx then
		self:show_plugin_level_selector()
		return
	end
	local gen_id = self.selection.gen_id
	local gen = GENS:get(gen_id)
	local count = gen and gen.levels and gen.levels.count or 0
	local current = self.selection.level_idx
	local rows = {}
	for idx = 1, count do
		rows[idx] = {
			text = self:level_display_text(gen_id, idx),
			value = idx,
			selected = idx == current
		}
	end
	if #rows > 0 then
		self:show_selector(_("EDITOR_TPL_PROP_LEVEL") .. "  /  " .. gen_id, rows, function(idx)
			self:set_level_selection(gen_id, idx, self.selection.mode)
		end)
	end
end

function gui:show_generation_selector()
	local rows = {}
	local current = self.selection.gen_id
	for i, gen in ipairs(GENS:all()) do
		if gen.kind == "standard" then
			local label = gen.label_key and _(gen.label_key) or gen.name
			rows[#rows + 1] = {
				text = gen.name .. "    " .. label,
				value = gen.name,
				selected = gen.name == current
			}
		end
	end
	if #rows > 0 then
		self:show_selector(_("EDITOR_TPL_PROP_GENERATION"), rows, function(name)
			local idx = math.min(self.selection.level_idx or 1, GENS:get(name).levels.count)
			self:set_level_selection(name, idx, self.selection.mode)
		end)
	end
end

function gui:show_plugin_level_selector()
	local rows = {}
	for _, md in ipairs(require("plugin_db").plugins_datas or {}) do
		local cfg = md.config
		if cfg and cfg.category == "level" then
			rows[#rows + 1] = {
				text = cfg.name .. "    " .. cfg.entry,
				value = cfg.entry,
				selected = not self.selection.level_idx and cfg.entry == self.selection.gen_id
			}
		end
	end
	if #rows == 0 then
		self:show_save_notification(_("EDITOR_UI_PLUGIN_LEVEL_NOT_FOUND"), false)
		return
	end
	self:show_selector(_("EDITOR_UI_SELECT_PLUGIN_LEVEL"), rows, function(entry)
		self:set_level_selection(entry, nil, self.selection.mode)
	end)
end

function gui:init(w, h, editor)
	self.editor = editor
	self.w = w
	self.h = h
	self.sw = w
	self.sh = h
	self.scale = 1
	self.active_tool = nil
	self.tool_names = {"entities", "paths", "grid"}
	self.mode_names = {_("LEVEL_MODE_CAMPAIGN"), _("LEVEL_MODE_HEROIC"), _("LEVEL_MODE_IRON")}
	self.pending_hint = nil
	self.settings = {}
	self.settings.grid = {}
	self.settings.grid.brush_size = 1
	self.settings.grid.paint = TERRAIN_NONE
	self.settings.grid.show_terrain = true
	self.settings.grid.show_tags = true
	self.tool_shortcuts = {}

	local tt = kui_db:get_table("game_editor_gui", {
		PROP_W = KE_CONST.PROP_W,
		PROP_H = KE_CONST.PROP_H,
		gap = KE_CONST.gap,
		size = V.v(w, h)
	})
	local window = KWindow:new_from_table(tt)

	window.scale = V.v(self.scale, self.scale)
	window.timer = timer
	self.window = window

	self.folded = false
	self.placement = nil
	self.display_zoom = nil
	self.path_nodes_selected = nil
	self.path_dragging = false
	self.blocked_keys = {}
	wid("tools_back_to_map").on_click = function()
		editor.done_callback({
			next_item_name = "map"
		})
	end
	wid("tools_wave_config").on_click = function()
		self:show_wave_config()
	end
	wid("tools_wave_preview").on_click = function()
		self:show_wave_editor()
	end
	wid("tools_options").on_click = function()
		self:show_options()
	end
	wid("tools_fit").on_click = function()
		editor:fit_map_view()
	end
	wid("tools_fold").on_click = function()
		clear_responder(window)
		self.folded = not self.folded
		self:update_dock()
	end

	self.picker = wid("picker")
	wid("picker").size = V.v(self.sw, self.sh)
	wid("picker").gui = self
	wid("tools_save").on_click = function()
		local ok = editor:level_save()
		if ok then
			self:show_save_notification(_("EDITOR_UI_SAVE_SUCCESS"), true)
		else
			self:show_save_notification(_("EDITOR_UI_SAVE_FAILED"), false)
		end
	end
	wid("tools_load").on_click = function()
		local selected = self.selection
		if selected.level_idx then
			editor:load_level(selected.gen_id, selected.level_idx, selected.mode)
		else
			editor:load_plugin_level(selected.gen_id, selected.mode)
		end
	end
	wid("tools_undo").on_click = function()
		self:undo()
	end
	wid("tools_pointer_pos").update = function(this, dt)
		self:pointer_pos_label_update(this, dt)
	end

	for _, name in ipairs(self.tool_names) do
		wid("tools_" .. name).on_click = function()
			if self.active_tool == name and self.folded then
				wid("tools_fold").on_click()
			else
				self:toggle_tool(name)
			end
		end
		wid(name .. "_close").on_click = wid("tools_fold").on_click
	end

	wid("cell_info").update = function(this, dt)
		self:grid_cell_info_update(this, dt)
	end

	self:set_grid_paint_type(TERRAIN_NONE)
	self:grid_brush_size_change(0)

	wid("paint_type_none").on_click = function()
		self:set_grid_paint_type(TERRAIN_NONE)
	end
	wid("paint_type_land").on_click = function()
		self:set_grid_paint_type(TERRAIN_LAND)
	end
	wid("paint_type_water").on_click = function()
		self:set_grid_paint_type(TERRAIN_WATER)
	end
	wid("paint_type_cliff").on_click = function()
		self:set_grid_paint_type(TERRAIN_CLIFF)
	end
	wid("paint_flag_shallow").on_click = function()
		self:toggle_grid_paint_flag(TERRAIN_SHALLOW)
	end
	wid("paint_flag_nowalk").on_click = function()
		self:toggle_grid_paint_flag(TERRAIN_NOWALK)
	end
	wid("paint_flag_faerie").on_click = function()
		self:toggle_grid_paint_flag(TERRAIN_FAERIE)
	end
	wid("paint_flag_ice").on_click = function()
		self:toggle_grid_paint_flag(TERRAIN_ICE)
	end
	wid("paint_flag_flying_nw").on_click = function()
		self:toggle_grid_paint_flag(TERRAIN_FLYING_NOWALK)
	end
	wid("brush_size_inc").on_click = function()
		self:grid_brush_size_change(2)
	end
	wid("brush_size_dec").on_click = function()
		self:grid_brush_size_change(-2)
	end
	wid("grid_size").on_change = function(this)
		self:update_grid_prop(this)
	end
	wid("grid_offset").on_change = function(this)
		self:update_grid_prop(this)
	end
	for id, delta in pairs({
		grid_left_dec = {-1, 0, 0, 0},
		grid_left_inc = {1, 0, 0, 0},
		grid_right_dec = {0, -1, 0, 0},
		grid_right_inc = {0, 1, 0, 0},
		grid_down_dec = {0, 0, -1, 0},
		grid_down_inc = {0, 0, 1, 0},
		grid_up_dec = {0, 0, 0, -1},
		grid_up_inc = {0, 0, 0, 1}
	}) do
		wid(id).on_click = function()
			self:grid_resize(delta[1], delta[2], delta[3], delta[4])
		end
	end
	wid("grid_show_mode").on_click = function()
		local grid = self.settings.grid
		if grid.show_terrain and grid.show_tags then
			grid.show_tags = false
		elseif grid.show_terrain then
			grid.show_terrain, grid.show_tags = false, true
		else
			grid.show_terrain = true
		end
		self:update_grid_layer_toggle_state()
		self.editor.grid_dirty = true
	end
	self.tool_shortcuts.grid = {
		["-"] = function()
			self:grid_brush_size_change(-2)
		end,
		["="] = function()
			self:grid_brush_size_change(2)
		end,
		q = function()
			self:set_grid_paint_type(TERRAIN_NONE)
		end,
		e = function()
			self:set_grid_paint_type(TERRAIN_LAND)
		end,
		w = function()
			self:set_grid_paint_type(TERRAIN_WATER)
		end,
		c = function()
			self:set_grid_paint_type(TERRAIN_CLIFF)
		end,
		s = function()
			self:toggle_grid_paint_flag(TERRAIN_SHALLOW)
		end,
		d = function()
			self:toggle_grid_paint_flag(TERRAIN_NOWALK)
		end,
		f = function()
			self:toggle_grid_paint_flag(TERRAIN_FAERIE)
		end,
		g = function()
			self:toggle_grid_paint_flag(TERRAIN_ICE)
		end
	}

	wid("entities_insert_template").suggest = "entity"
	wid("entities_back").text = i18n:sw("Back to list   [Esc]", "zh-Hans", "返回实体列表   [Esc]")
	wid("entities_filter").lt.colors.text = C.blue
	wid("entities_filter").on_change = function()
		self:update_entities_list()
	end
	self.suggestions = KView:new()
	self.suggestions.colors.background = C.panel
	self.suggestions.hidden = true
	window:add_child(self.suggestions)
	wid("entities_duplicate").on_click = function()
		gui:duplicate_entity()
	end
	wid("entities_delete").on_click = function()
		gui:delete_entity()
	end
	wid("entities_delete").text = _("EDITOR_UI_DELETE_ENTITY_SHORTCUT")
	wid("entities_pos").on_change = function(this)
		gui:update_entity_prop(this)
	end
	self.tool_shortcuts.entities = {
		up = function()
			self:move_entity("up")
		end,
		down = function()
			self:move_entity("down")
		end,
		left = function()
			self:move_entity("left")
		end,
		right = function()
			self:move_entity("right")
		end,
		d = function()
			self:delete_entity()
		end,
		escape = function()
			self:select_entity(nil)
		end
	}
	wid("entities_back").on_click = self.tool_shortcuts.entities.escape
	wid("path_create").on_click = function(this)
		gui:create_path()
	end
	wid("path_remove").on_click = function(this)
		gui:remove_path()
	end
	wid("path_duplicate").on_click = function(this)
		gui:duplicate_path()
	end
	wid("path_flip").on_click = function(this)
		gui:flip_path()
	end
	wid("path_preview").on_click = function(this)
		gui:preview_path()
	end
	wid("path_active").on_change = function(this)
		gui:path_active_change(this)
	end
	wid("path_connects_to").on_change = function(this)
		gui:path_connects_to_change(this)
	end
	wid("path_node_pos").on_change = function(this)
		gui:path_node_pos_change(this)
	end
	wid("path_node_id").editable = true
	wid("path_node_id").defer_change = true
	wid("path_node_id").on_change = function(this)
		gui:path_node_id_change(this)
	end
	wid("path_node_width").on_change = function(this)
		gui:path_node_width_change(this)
	end
	wid("path_node_remove").on_click = function()
		self:path_node_remove()
	end
	wid("path_node_remove").text = _("EDITOR_UI_REMOVE_SHORTCUT")
	self.tool_shortcuts.paths = {
		up = function()
			self:path_nodes_move(0, 1, true)
		end,
		down = function()
			self:path_nodes_move(0, -1, true)
		end,
		left = function()
			self:path_nodes_move(-1, 0, true)
		end,
		right = function()
			self:path_nodes_move(1, 0, true)
		end,
		d = function()
			self:path_node_remove()
		end,
		v = function()
			self:preview_path()
		end
	}
	for _, action in ipairs({{"entities_insert", "entities", "a", self.insert_entity}, {"path_node_extend", "paths", "a", self.path_node_add}, {"path_node_subdivide", "paths", "w", self.path_node_subdivide}}) do
		local id, tool, key, place = unpack(action)
		local btn = wid(id)
		btn.text = btn.text .. "  [" .. key:upper() .. "]"
		btn.place = place
		btn.on_click = function()
			self:set_placement(btn)
		end
		self.tool_shortcuts[tool][key] = function()
			local x, y = love.mouse.getPosition()
			if not self:pointer_over_gui(x, y) then
				self:set_placement()
				place(self, x, y)
			end
		end
	end
	wid("nav_id_top").on_change = function(this)
		gui.set_nav_mesh(this, 2)
	end
	wid("nav_id_left").on_change = function(this)
		gui.set_nav_mesh(this, 3)
	end
	wid("nav_id_right").on_change = function(this)
		gui.set_nav_mesh(this, 1)
	end
	wid("nav_id_bottom").on_change = function(this)
		gui.set_nav_mesh(this, 4)
	end
	wid("nav_nearest_sel").on_click = function(this)
		gui.assign_nearest_selected(gui.editor.nav_entity_selected)
		gui:select_entity_nav(gui.editor.nav_entity_selected)
	end
	wid("nav_nearest_all").on_click = function(this)
		if not gui.editor.nav_entity_selected then
			return
		end

		gui.assign_nearest_all()
		gui:select_entity_nav(gui.editor.nav_entity_selected)
	end
	wid("nav_clear_all").on_click = function(this)
		gui.clear_nav_all()
	end
	wid("nav_renumber_holders").on_click = function(this)
		gui.renumber_holders()
	end
	wid("nav_adds_missing_numbers").on_click = function(this)
		gui.adds_missing_numbers()
	end
	wid("tools_gen_id").on_click = function()
		self:show_generation_selector()
	end
	wid("tools_level_name").on_click = function()
		self:show_level_selector()
	end
	wid("tools_game_mode").on_click = function()
		local selected = self.selection
		local rows = {}
		for i, name in ipairs(self.mode_names) do
			rows[i] = {
				text = name,
				value = i,
				selected = i == selected.mode
			}
		end
		self:show_selector(_("EDITOR_TPL_PROP_GAME_MODE"), rows, function(mode)
			self:set_level_selection(selected.gen_id, selected.level_idx, mode)
		end)
	end

	wid("entities_insert_template"):set_value("tower_holder")
	self:layout_workspace()
end

function gui:layout_workspace()
	local unit = KE_CONST.PROP_H
	local gap = KE_CONST.gap
	local font = F:f(KE_CONST.font_name, KE_CONST.font_size)
	local scale = math.max(1, math.min(self.sw / (KE_CONST.PROP_W * 6), self.sh / (unit * 30)))
	self.ui_scale = scale
	self.node_radius = KE_CONST.font_size * scale * 5 / 6
	local tools = wid("tools")
	local title = wid("tools_title")
	title.font_name = "sans_bold"
	title.font_size = KE_CONST.font_size + gap
	title.colors.text = C.title
	title:_load_font()
	title.size = V.v(title.font:getWidth(title.text) + unit, unit * 2)
	local x = gap + title.size.x
	title.pos = V.v(gap, gap)
	for _, id in ipairs({"tools_gen_id", "tools_level_name", "tools_game_mode"}) do
		local prop = wid(id)
		local width = math.max(unit * 3, font:getWidth(prop.lt.text) + gap * 2)
		if id == "tools_level_name" then
			width = KE_CONST.PROP_W
		elseif id == "tools_game_mode" then
			for _, name in ipairs(self.mode_names) do
				width = math.max(width, font:getWidth(name) + unit + gap)
			end
		end
		prop.lv.selector = true
		prop.pos = V.v(x, gap)
		prop.lt.colors.text = C.blue
		prop:set_width(width)
		x = x + width + gap
	end
	local actions = {"tools_load", "tools_undo", "tools_save", "tools_wave_config", "tools_wave_preview", "tools_options", "tools_back_to_map"}
	for _, id in ipairs(actions) do
		local btn = wid(id)
		local w = math.max(unit * 3, font:getWidth(btn.text) + unit)
		btn.size = V.v(w, unit + gap * 2)
		btn.pos = V.v(x, gap + math.floor((unit * 2 - btn.size.y) / 2))
		x = x + w + gap
	end
	local top_scale = math.min(scale, self.sw / x)
	local extra = (self.sw / top_scale - x) / 2
	for _, id in ipairs({"tools_wave_config", "tools_wave_preview", "tools_options", "tools_back_to_map"}) do
		local btn = wid(id)
		btn.pos.x = btn.pos.x + extra
	end
	for _, id in ipairs({"tools_options", "tools_back_to_map"}) do
		local btn = wid(id)
		btn.pos.x = btn.pos.x + extra
	end
	tools.colors.background = C.panel
	tools.scale = V.v(top_scale, top_scale)
	tools.size = V.v(self.sw / top_scale, unit * 2 + gap * 2)
	wid("tools_save").colors.background = C.accent
	for _, id in ipairs({"entities_delete", "path_remove", "path_node_remove"}) do
		wid(id).colors.background = C.danger
	end
	local status = wid("status")
	local status_h = unit + gap * 2
	status.scale = V.v(scale, scale)
	status.size = V.v(self.sw / scale, status_h)
	status.pos.y = self.sh - status_h * scale
	status.colors.background = C.panel
	local pointer = wid("tools_pointer_pos")
	pointer.pos = V.v(unit, gap)
	pointer.lt.colors.text = C.blue
	local fit = wid("tools_fit")
	fit.size = V.v(KE_CONST.PROP_W, unit)
	fit.pos = V.v(status.size.x - fit.size.x - gap, gap)
	local hint = wid("tools_hint")
	self.default_hint = i18n:sw("Wheel  Zoom     Space + Drag  Pan     Tab  Panel", "zh-Hans", "滚轮缩放     空格 + 拖动平移     Tab 收起或展开属性")
	hint.size = V.v(fit.pos.x - pointer.size.x - unit, unit)
	hint.pos = V.v(pointer.size.x + unit, gap)
	hint.font_name = KE_CONST.font_name
	hint.font_size = KE_CONST.font_size
	self:set_placement()
	local rail = wid("rail")
	local top = tools.size.y * top_scale
	local height = status.pos.y - top
	local width = unit * 3
	rail.pos.y = top
	rail.scale = V.v(scale, scale)
	rail.size = V.v(width + gap * 2, height / scale)
	rail.colors.background = C.panel
	for i, name in ipairs(self.tool_names) do
		local btn = wid("tools_" .. name)
		btn.size = V.v(width, width)
		btn.icon = tool_icons[name]
		btn.text_offset.y = unit * 2 / 3
		btn.pos = V.v(gap, gap + (i - 1) * (btn.size.y + gap))
		btn.text = btn.text .. "  " .. i
	end
	local fold = wid("tools_fold")
	fold.size = V.v(width, unit + gap)
	fold.pos = V.v(gap, rail.size.y - fold.size.y - gap)
	local inset = unit / 2
	local panel_width = KE_CONST.PROP_W + unit
	local header = unit + gap * 2
	local panel_scale = math.min(scale, height / (math.max(wid("grid_props").size.y, wid("paths_props").size.y) + header + inset * 2))
	self.dock_width = panel_width * panel_scale
	for _, name in ipairs(self.tool_names) do
		local panel = wid(name)
		panel.scale = V.v(panel_scale, panel_scale)
		panel.size = V.v(panel_width, height / panel_scale)
		panel.pos = V.v(self.sw - self.dock_width, top)
		panel.colors.background = C.panel
		local close = wid(name .. "_close")
		close.size = V.v(unit, unit)
		close.pos = V.v(panel_width - unit - inset, gap)
		local label = wid(name .. "_title")
		label.size = V.v(panel_width - unit - inset * 3, header)
		label.text_align = "left"
		label.font_name = "sans_bold"
		label.font_size = KE_CONST.font_size + gap / 2
		label.colors.text = C.title
		label.pos.x = inset
		for i = 3, #panel.children do
			panel.children[i].pos = V.v(inset, header + inset)
		end
	end
	local entities = wid("entities")
	local browser = wid("entities_deselected")
	local rows = wid("entities_list")
	rows.size.y = entities.size.y - browser.pos.y - rows.pos.y - inset
	rows:set_scroller_size()
	browser:update_layout()
	local selected = wid("entities_selected")
	entities:remove_child(selected)
	local list = KEList:new(V.v(panel_width, entities.size.y - header - inset))
	list.pos.y = header + gap
	list.colors.background = C.panel
	list.hidden = true
	selected.pos.y = gap
	selected.hidden = false
	list:add_child(selected)
	entities:add_child(list)
	self.viewport = {
		left = rail.size.x * scale,
		top = top,
		bottom = status.pos.y,
		right = self.sw,
		padding = gap * scale
	}
	self:update_dock()
end

function gui:update_dock()
	local visible = self.active_tool and not self.folded
	for _, name in ipairs(self.tool_names) do
		wid(name).hidden = not visible or name ~= self.active_tool
	end
	local fold = wid("tools_fold")
	fold.hidden = not self.active_tool
	fold.text = visible and "Tab  >" or "<  Tab"
	local right = visible and self.sw - self.dock_width or self.sw
	if right ~= self.viewport.right then
		self.viewport.right = right
		if self.editor.view_fitted then
			self.editor:fit_map_view()
		end
	end
end

function gui:show_options()
	local popup = PopUpView:new(V.v(self.sw, self.sh))
	self.window:add_child(popup)
	local gap = KE_CONST.PROP_H / 2
	local row = KE_CONST.PROP_H + gap
	local options = {{_("EDITOR_UI_PLUGIN_LEVELS"), function()
		self:show_plugin_level_selector()
	end}, {_("EDITOR_UI_INIT_PLUGIN"), function()
		self:show_init_plugin_dialog()
	end}}
	local store = self.editor.store
	if not store.custom_map_entry then
		options[#options + 1] = {_("EDITOR_TPL_BTN_RECOVER"), function()
			self.editor:load_level(store.gen_id, store.level_idx, store.level_mode, true)
		end, C.danger}
	end
	local panel = KEDialogPanel:new(self.sw, self.sh, KE_CONST.PROP_W + gap * 2, (row + gap) * #options + gap)
	local x = wid("tools_options"):view_to_screen(0, 0)
	panel.anchor = V.v(0, 0)
	panel.pos = V.v(math.min(x, self.sw - panel.size.x * panel.scale.x - gap), self.viewport.top)
	popup:add_child(panel)
	for i, item in ipairs(options) do
		local btn = KEButton:new(item[1])
		btn.pos = V.v(gap, gap + (i - 1) * (row + gap))
		btn.size.y = row
		btn.colors.background = item[3] or C.surface
		function btn.on_click()
			popup:hide()
			item[2]()
		end
		panel:add_child(btn)
	end
	function popup.on_click()
		popup:hide()
	end
	popup:show()
end

function gui:update_drop_import_buttons()
	local active_mode = self.editor and self.editor.drop_import_mode or nil
	local button_modes = {
		tools_import_bg = "background",
		tools_import_battle_prep_music = "battle_prep_music",
		tools_import_battle_music = "battle_music"
	}

	for id, mode in pairs(button_modes) do
		local button = wid(id)
		if button then
			if active_mode == mode then
				button:activate()
			else
				button:deactivate()
			end
		end
	end
end

function gui:destroy()
	self.window:destroy()

	self.window = nil
	self.suggestions = nil
	self.template_cache = nil
	self.picker = nil
	self._save_notification = nil
end

function gui:update(dt)
	if self.refresh_entities and self.active_tool == "entities" and not self.editor.entities_selected then
		self:update_entities_list()
	end
	self.window:update(dt)
	-- 更新 hump timer（PopUpView 动画需要）
	self.window.timer:update(dt)
	for i = #self.window.children, 1, -1 do
		local view = self.window.children[i]
		if view.hidden and view._disabled and view:isInstanceOf(PopUpView) then
			self.window:remove_child(view)
		end
	end

	if self._save_notification and self._save_notification_ts then
		if love.timer.getTime() - self._save_notification_ts > 2.5 then
			local notif = self._save_notification
			notif.hidden = true
			self.window:remove_child(notif)
			self._save_notification = nil
			self._save_notification_ts = nil
		end
	end

	self:update_suggestions()
end

function gui:draw()
	self.window:draw()
end

function gui:top_popup()
	for i = #self.window.children, 1, -1 do
		local view = self.window.children[i]
		if not view.hidden and not view._disabled and view:isInstanceOf(PopUpView) then
			return view
		end
	end
end

function gui:keypressed(key, isrepeat)
	local popup = self:top_popup()
	if self.window.responder then
		self.blocked_keys[key] = true
		if key == "tab" then
			local input = self.window.responder
			local fields = input.parent.children
			local step = love.keyboard.isDown("lshift", "rshift") and -1 or 1
			local start = table.keyforobject(fields, input)
			clear_responder(self.window)
			for i = 1, #fields - 1 do
				local field = fields[(start - 1 + step * i) % #fields + 1]
				if not field.hidden and (field.editable or field:isInstanceOf(KENum)) then
					if popup and popup.list_view and field:is_child_of(popup.list_view) then
						popup.list_view:reveal(field)
					end
					field:on_click()
					field.cursor.mark = 1
					break
				end
			end
			self:update_suggestions()
			return
		end
		self:update_suggestions()
		local list = self.suggestions
		if not list.hidden and (key == "down" or key == "up") then
			self:select_suggestion(list.index + (key == "down" and 1 or -1))
			return
		elseif not list.hidden and (key == "return" or key == "kpenter") then
			self:accept_suggestion(list.index)
			return
		end
		self.window:keypressed(key, isrepeat)
		if key == "escape" or key == "return" or key == "kpenter" then
			clear_responder(self.window)
			self:update_suggestions()
		end
	elseif popup then
		self.blocked_keys[key] = true
		if key == "escape" and not isrepeat then
			popup:hide()
		end
	elseif love.keyboard.isDown("lctrl", "rctrl", "lgui", "rgui") then
		self.blocked_keys[key] = true
		if not isrepeat then
			if key == "s" then
				wid("tools_save").on_click()
			elseif key == "z" then
				self:undo()
			end
		end
	else
		self.window:keypressed(key, isrepeat)
	end
end

function gui:keyreleased(key)
	if self.blocked_keys[key] then
		self.blocked_keys[key] = nil
		return
	end
	if self.window:keyreleased(key) or self.window.responder or self:top_popup() then
		return
	end
	local name = self.tool_names[tonumber(key)]
	local shortcuts = self.tool_shortcuts[self.active_tool]
	if name then
		wid("tools_" .. name).on_click()
	elseif key == "escape" and self.placement then
		self:set_placement()
	elseif key == "tab" and self.active_tool then
		wid("tools_fold").on_click()
	elseif key == "0" then
		self.editor:fit_map_view()
	elseif shortcuts and shortcuts[key] then
		shortcuts[key]()
	end
end

function gui:textinput(t)
	self.window:textinput(t)
end

function gui:mousepressed(x, y, button)
	local responder = self.window.responder
	if responder and not self:over_suggestions(x, y) then
		local target = self.window:hit_topmost(x, y, function()
			return true
		end) or self.window
		if target ~= responder and not target:is_child_of(responder) then
			clear_responder(self.window)
			self:update_suggestions()
		end
	end
	if button == 1 or button == 2 and not self:pointer_over_gui(x, y) then
		self.window:mousepressed(x, y, button)
	end
end

function gui:mousereleased(x, y, button)
	local picker = self.picker
	if button == 1 or button == picker.tracking then
		self.window:mousereleased(x, y, button)
	end
	if button == picker.tracking then
		picker.tracking = nil
		picker.dragging = false
		picker.last_x, picker.last_y = nil, nil
		self.path_dragging = false
		local last = self.editor.undo_stack[#self.editor.undo_stack]
		if last then
			last.from_drag = false
		end
	end
end

function gui:pointer_over_gui(x, y)
	local area = self.viewport
	local notif = self._save_notification
	return x < area.left or x >= area.right or y < area.top or y >= area.bottom or self:top_popup() ~= nil or self:over_suggestions(x, y) or notif and x >= notif.pos.x and x < notif.pos.x + notif.size.x and y >= notif.pos.y and y < notif.pos.y + notif.size.y
end

function gui:wheelmoved(dx, dy)
	local x, y = love.mouse.getPosition()
	local popup = self:top_popup()
	if self:over_suggestions(x, y) then
		self:select_suggestion(self.suggestions.index - (dy > 0 and 1 or -1))
	elseif popup then
		if popup.list_view then
			if self.window.responder and self.window.responder:is_child_of(popup.list_view) then
				clear_responder(self.window)
				self:update_suggestions()
			end
			popup.list_view:scroll_by(popup.list_view.scroll_amount * dy)
		end
	elseif not self:pointer_over_gui(x, y) then
		self.editor:zoom_at(x, y, dy)
	else
		self.window:wheelmoved(dx, dy)
	end
end

function gui:show_wave_editor()
	if not self.editor.store.level then
		self:show_save_notification(_("EDITOR_UI_LOAD_LEVEL_FIRST"))
		return
	end
	local WaveEditorView = require("game_editor_wave_editor")
	local view = WaveEditorView:new(self.sw, self.sh, self.editor)
	self.window:add_child(view)
	view:show()
end

function gui:show_wave_config()
	if not self.editor.store.level then
		self:show_save_notification(_("EDITOR_UI_LOAD_LEVEL_FIRST"))
		return
	end
	local WaveConfigView = require("game_editor_wave_config")
	local view = WaveConfigView:new(self.sw, self.sh, self.editor)
	self.window:add_child(view)
	view:show()
end

function gui:show_export_view()
	if not self.editor.store.level then
		self:show_save_notification(_("EDITOR_UI_LOAD_LEVEL_FIRST"))
		return
	end
	local EditorExportView = require("game_editor_export")
	local view = EditorExportView:new(self.sw, self.sh, self.editor)
	self.window:add_child(view)
	view:show()
end

function gui:g2u(p, snap)
	local sx = (p.x * self.editor.game_scale + self.editor.game_ref_origin.x - self.window.origin.x) / self.scale
	local sy = (-1 * (p.y * self.editor.game_scale + self.editor.game_ref_origin.y - self.sh * self.scale) - self.window.origin.y) / self.scale

	if snap then
		sx, sy = math.floor(sx + 0.5), math.floor(sy + 0.5)
	end

	return sx, sy
end

function gui:u2g(s)
	local px = (s.x * self.scale + self.window.origin.x - self.editor.game_ref_origin.x) / self.editor.game_scale
	local py = (self.sh * self.scale - (s.y * self.scale + self.window.origin.y) - self.editor.game_ref_origin.y) / self.editor.game_scale

	return px, py
end

function gui:level_loaded(gen_id, local_idx)
	self.template_cache = {}
	self:set_level_selection(gen_id, local_idx, self.editor.store.level_mode)
	wid("entities_filter"):set_value("", true)
	wid("entities_list"):clear_rows()
	self:select_entity()
	self:select_node()
	self.editor.path_selected = nil
	self:update_paths_list()
	self:update_grid_tool()
	self:refresh_nav_tool()
end

function gui:pointer_pos_label_update(this, dt)
	local x, y = love.mouse.getPosition()
	x, y = self:u2g(V.v(x, y))
	this.lt.text = string.format("X  %.1f     Y  %.1f", x, y)
	local zoom = math.floor(self.editor.game_scale * 100 + 0.5)
	if self.display_zoom ~= zoom then
		self.display_zoom = zoom
		wid("tools_fit").text = string.format("%d%%     %s  [0]", zoom, i18n:sw("Fit map", "zh-Hans", "适应地图"))
	end
end

function gui:hide_tool(name)
	self:set_placement()
	clear_responder(self.window)
	wid("tools_" .. name):deactivate()
	if name == "grid" then
		self.editor.grid_brush = nil
		self.editor.grid_visible = nil
		self.editor.grid_dirty = nil
	elseif name == "entities" then
		self.editor.entities_visible = nil
		self.editor.entities_dirty = nil
	elseif name == "paths" then
		self.editor.paths_visible = nil
		self.editor.paths_dirty = nil
	elseif name == "nav" then
		self.editor.nav_visible = nil
		self.editor.nav_dirty = nil
		self.editor.nav_entity_selected = nil
	end

	self.active_tool = nil
end

function gui:show_tool(name)
	if not self.editor.store.level then
		return
	end

	if self.active_tool and self.active_tool ~= name then
		self:hide_tool(self.active_tool)
	end

	self.folded = false
	self.active_tool = name
	wid("tools_" .. name):activate()

	if name == "grid" then
		self.editor.grid_visible = true
		self.editor.grid_dirty = true

		self:update_grid_tool()
	elseif name == "entities" then
		self.editor.entities_visible = true
		self.editor.entities_dirty = true
	elseif name == "paths" then
		self.editor.paths_visible = true
		self.editor.paths_dirty = true

		self:update_paths_list()
	elseif name == "nav" then
		self.editor.nav_visible = true
		self.editor.nav_dirty = true
	end

	self:update_dock()
end

function gui:toggle_tool(name)
	if self.active_tool == name then
		self:hide_tool(name)
		self:update_dock()
	else
		self:show_tool(name)
	end
end

function gui:set_placement(button)
	local prev = self.placement
	if prev then
		prev:deactivate()
	end
	local hint = wid("tools_hint")
	if button and button ~= prev then
		self.placement = button
		button:activate()
		hint.text = button.text .. i18n:sw("     Click map to place     Right click / Esc to cancel", "zh-Hans", "     点击地图放置     右键 / Esc 取消")
		hint.colors.text = C.blue
	else
		self.placement = nil
		hint.text = self.pending_hint or self.default_hint
		hint.colors.text = self.pending_hint and C.blue or C.text
	end
	hint.font_size = KE_CONST.font_size
end

function gui:down_tool(btn, x, y)
	if self.placement then
		return
	end
	local wx, wy = self:u2g(V.v(x, y))
	if self.active_tool == "grid" then
		self:move_tool(x, y, btn)
	elseif self.active_tool == "entities" then
		if btn == 2 then
			self:select_entity()
		else
			self:entities_select(wx, wy, self.select_entity, self.node_radius / self.editor.game_scale)
		end
	elseif self.active_tool == "paths" then
		if btn == 2 then
			self.editor.path_selected = nil
			self:select_list_path()
			self:select_node()
		else
			self.path_dragging = self:path_nodes_select(wx, wy)
		end
	elseif self.active_tool == "nav" then
		self:entities_select(wx, wy, self.select_entity_nav, 24)
	end
end

function gui:move_tool(x, y, down)
	if self.placement then
		return
	end
	local wx, wy = self:u2g(V.v(x, y))
	if self.active_tool == "grid" then
		local pointer = self.editor.tool_pointer
		local i = math.ceil((wx - GR.ox) / GR.cell_size)
		local j = math.ceil((wy - GR.oy) / GR.cell_size)
		if i < 1 or j < 1 or i > GR.grid_w or j > GR.grid_h then
			pointer.tool = nil
			return
		end
		if down then
			self:grid_paint(i, j, down)
		end
		pointer.tool = "grid"
		pointer.i, pointer.j = i, j
		pointer.x, pointer.y = GR:cell_pos(i, j)
		pointer.size = self.settings.grid.brush_size
	elseif self.active_tool == "entities" and down == 1 and self.editor.entities_selected then
		wid("entities_pos"):set_value(V.v(wx, wy))
	elseif self.active_tool == "paths" and down == 1 and self.path_dragging then
		self:path_nodes_move(wx, wy)
	end
end

function gui:undo()
	self:set_placement()
	self:select_entity()
	self:select_node()
	self.editor:undo_pop()
	self.editor.path_selected = nil

	if self.active_tool == "paths" then
		self:update_paths_list()
	elseif self.active_tool == "grid" then
		self:update_grid_tool()
	end
end

function gui:grid_cell_info_update(this, dt)
	local x, y = love.mouse.getPosition()
	local wx, wy = self:u2g(V.v(x, y))
	local ct, i, j = GR:cell_type(wx, wy)
	local terrain = band(ct, TERRAIN_TYPES_MASK)
	local terrain_name = ({
		[TERRAIN_NONE] = _("None"),
		[TERRAIN_LAND] = _("EDITOR_UI_TERRAIN_LAND"),
		[TERRAIN_WATER] = _("EDITOR_UI_TERRAIN_WATER"),
		[TERRAIN_CLIFF] = _("EDITOR_UI_TERRAIN_CLIFF")
	})[terrain] or _("EDITOR_UI_TERRAIN_UNKNOWN")
	local tags = {}

	if band(ct, TERRAIN_NOWALK) ~= 0 then
		tags[#tags + 1] = _("EDITOR_UI_FLAG_NOWALK")
	end
	if band(ct, TERRAIN_SHALLOW) ~= 0 then
		tags[#tags + 1] = _("EDITOR_UI_FLAG_SHALLOW")
	end
	if band(ct, TERRAIN_FAERIE) ~= 0 then
		tags[#tags + 1] = _("EDITOR_UI_FLAG_FAERIE")
	end
	if band(ct, TERRAIN_ICE) ~= 0 then
		tags[#tags + 1] = _("EDITOR_UI_FLAG_ICE")
	end
	if band(ct, TERRAIN_FLYING_NOWALK) ~= 0 then
		tags[#tags + 1] = _("EDITOR_UI_FLAG_FLYING_NOWALK")
	end
	if #tags == 0 then
		tags[1] = _("None")
	end

	this.lt.text = string.format("%s,%s", i, j)
	this.gt.text = string.format("%s|%s", terrain_name, table.concat(tags, "+"))
end

function gui:set_grid_paint_type(type)
	local buttons = {
		[TERRAIN_NONE] = "none",
		[TERRAIN_LAND] = "land",
		[TERRAIN_WATER] = "water",
		[TERRAIN_CLIFF] = "cliff"
	}

	for k, n in pairs(buttons) do
		if k == type then
			self.window:get_child_by_id("paint_type_" .. n):activate()
		else
			self.window:get_child_by_id("paint_type_" .. n):deactivate()
		end
	end

	local p = self.settings.grid.paint

	p = bit.band(p, TERRAIN_PROPS_MASK)
	self.settings.grid.paint = bit.bor(type, p)
end

function gui:toggle_grid_paint_flag(flag)
	local buttons = {
		[TERRAIN_SHALLOW] = "shallow",
		[TERRAIN_NOWALK] = "nowalk",
		[TERRAIN_FAERIE] = "faerie",
		[TERRAIN_ICE] = "ice",
		[TERRAIN_FLYING_NOWALK] = "flying_nw"
	}

	for k, n in pairs(buttons) do
		if k == flag then
			local b = self.window:get_child_by_id("paint_flag_" .. n)

			if b.active then
				b:deactivate()

				self.settings.grid.paint = bit.band(self.settings.grid.paint, bit.bnot(flag))
			else
				b:activate()

				self.settings.grid.paint = bit.bor(self.settings.grid.paint, flag)
			end
		end
	end
end

function gui:grid_brush_size_change(value)
	local b = km.clamp(1, 21, self.settings.grid.brush_size + value)
	self.settings.grid.brush_size = b
	wid("brush_size").text = string.format("%s   %d × %d", _("EDITOR_TPL_SEP_BRUSH_SIZE"), b, b)
end

function gui:grid_paint(i, j, btn)
	local pointer = self.editor.tool_pointer
	local dx, dy = 0, 0
	if self.picker.dragging and pointer.tool == "grid" then
		dx, dy = i - pointer.i, j - pointer.j
		if dx == 0 and dy == 0 then
			return
		end
	end
	local grid = self.settings.grid
	local radius = (grid.brush_size - 1) / 2
	local paint = btn == 2 and bit.bxor(grid.paint, TERRAIN_NOWALK) or grid.paint
	self.editor:undo_push_grid(true)
	local steps = math.max(1, math.abs(dx), math.abs(dy))
	for step = 1, steps do
		local x = i - dx + math.floor(dx * step / steps + 0.5)
		local y = j - dy + math.floor(dy * step / steps + 0.5)
		for ix = math.max(1, x - radius), math.min(GR.grid_w, x + radius) do
			for iy = math.max(1, y - radius), math.min(GR.grid_h, y + radius) do
				GR:set_cell(ix, iy, paint)
			end
		end
	end
	self.editor.grid_dirty = true
end

function gui:grid_resize(dl, dr, dd, du)
	local nw = GR.grid_w + dl + dr
	local nh = GR.grid_h + dd + du

	if nw < 1 or nh < 1 then
		return
	end

	self.editor:undo_push_grid(false)
	GR:resize_grid(dl, dr, dd, du)
	self.editor.grid_dirty = true
	self:update_grid_tool()
end

function gui:update_grid_prop(prop_view)
	local prop_name = prop_view.prop_name

	if prop_name == "grid_size" then
		local nw = math.floor(prop_view.value.x)
		local nh = math.floor(prop_view.value.y)

		if nw < 1 or nh < 1 then
			self:update_grid_tool()
			return
		end

		self.editor:undo_push_grid(false)
		GR:set_grid_size(nw, nh)
	elseif prop_name == "grid_offset" then
		self.editor:undo_push_grid(false)
		GR:set_grid_offset(prop_view.value.x, prop_view.value.y)
	end

	self.editor.grid_dirty = true
	self:update_grid_tool()
end

function gui:update_grid_layer_toggle_state()
	local mode = wid("grid_show_mode")
	local grid = self.settings.grid
	if grid.show_terrain and grid.show_tags then
		mode.text = _("EDITOR_UI_GRID_SHOW_TERRAIN_TAGS")
	elseif grid.show_terrain then
		mode.text = _("EDITOR_UI_GRID_SHOW_TERRAIN_ONLY")
	else
		mode.text = _("EDITOR_UI_GRID_SHOW_TAGS_ONLY")
	end
	mode:activate()
end

function gui:update_grid_tool()
	wid("grid_size"):set_value(V.v(GR.grid_w, GR.grid_h), true)
	wid("grid_offset"):set_value(V.v(GR.ox, GR.oy), true)
	self:update_grid_layer_toggle_state()
end

function gui:refresh_nav_tool()
	local editor = self.editor

	if editor.store.level_mode == 1 then
		wid("nav_mode_override_active").on_change = nil

		wid("nav_mode_override_active"):set_value(false)
		wid("nav_mode_override_active"):disable()
	else
		wid("nav_mode_override_active").active_title = "mesh for mode " .. editor.store.level_mode
		wid("nav_mode_override_active").on_change = nil

		if editor.store.level.data.level_mode_overrides[editor.store.level_mode].nav_mesh then
			wid("nav_mode_override_active"):set_value(true)
		else
			wid("nav_mode_override_active"):set_value(false)
		end

		wid("nav_mode_override_active").on_change = function(this)
			gui:nav_mode_override_change(this)
		end

		wid("nav_mode_override_active"):enable()
	end
end

function gui:entities_select(wx, wy, callback, size)
	local e
	local es = self.editor:entities_at_pos(wx, wy, size)

	log.debug("es:%s", es and getdump(es) or "-")

	if es and #es > 0 then
		local idx = 1
		local prev = self.editor.entities_selected and self.editor.store.entities[self.editor.entities_selected[1]] or nil

		if prev then
			local prev_idx = table.keyforobject(es, prev)

			if prev_idx ~= nil then
				idx = km.zmod(prev_idx + 1, #es)
			end
		end

		e = es[idx]
	end

	callback(self, e, es)
end

function gui:update_entities_list()
	local filter = wid("entities_filter")
	local query = filter.value:lower()
	local id = tonumber(query)
	local list = wid("entities_list")
	local origin = self.refresh_entities and list.scroll_origin_y or 0
	self.refresh_entities = false
	list:clear_rows()
	local matches = {}
	for _, e in pairs(self.editor.store.entities) do
		if e.pos and (e.id == id or not id and e.template_name:lower():find(query, 1, true)) then
			matches[#matches + 1] = e
		end
	end
	table.sort(matches, function(a, b)
		return a.id < b.id
	end)
	filter.lt.text = i18n:sw("Find by template / ID", "zh-Hans", "按模板名或 ID 查找") .. "   (" .. #matches .. ")"
	local unit = KE_CONST.PROP_H
	for i, entity in ipairs(matches) do
		local row = KEAction:new(V.v(list.size.x - unit / 2, unit + KE_CONST.gap))
		row.text = string.format("%02d    %s", entity.id, entity.template_name)
		row.text_align = "left"
		row.text_offset.x = KE_CONST.gap
		row.colors.background = i % 2 == 0 and C.panel or C.well
		function row.on_click(this, button, x, y, istouch, moved)
			if not moved then
				self:set_placement()
				self:select_entity(entity)
				list:reveal(row)
				local sx, sy = self:g2u(entity.pos)
				local area = self.viewport
				local r = self.node_radius
				if sx < area.left + r or sx > area.right - r or sy < area.top + r or sy > area.bottom - r then
					self.editor:pan_by((area.left + area.right) / 2 - sx, (area.top + area.bottom) / 2 - sy)
				end
			end
		end
		list:add_row(row)
	end
	list.scroll_origin_y = math.max(origin, math.min(0, list.size.y - list._bottom_y))
end

function gui:select_entity(e)
	local get_prop = LU.eval_get_prop
	local vs = wid("entities_selected")
	local vd = wid("entities_deselected")
	local list = vs.parent

	if e then
		self.editor.entities_selected = {e.id}
		vd.hidden = true
		list.hidden = false

		wid("entities_id"):set_value(e.id)
		wid("entities_template"):set_value(e.template_name)

		if e.pos then
			wid("entities_pos"):set_value(e.pos, true)
		end

		local cv = wid("entities_custom_props")

		cv:remove_children()

		if e.editor and e.editor.props then
			for _, prop in pairs(e.editor.props) do
				local prop_name, prop_type, prop_custom = unpack(prop)
				local v

				if prop_type == PT_STRING then
					v = KEProp:new(prop_name, get_prop(e, prop_name))
				elseif prop_type == PT_COORDS then
					v = KEPropCoords:new(prop_name, get_prop(e, prop_name))
				elseif prop_type == PT_NUMBER then
					v = KEPropNum:new(prop_name, get_prop(e, prop_name), prop_custom)
				else
					log.error("Property:%s unknown property type: %s", prop_name, prop_type)
				end

				if v then
					v.prop_name = prop_name

					function v.on_change(this)
						gui:update_entity_prop(this)
					end

					cv:add_child(v)
				end
			end

		end
		cv:update_layout()
		vs:update_layout()
		list:set_content_height(vs.size.y + vs.pos.y * 2)
		list:scroll_to_top()
	else
		self.editor.entities_selected = nil
		self.refresh_entities = true
		list.hidden = true
		vd.hidden = false
	end
	clear_responder(self.window)
	self.editor.entities_dirty = true
end

function gui:update_entity_prop(prop_view)
	local set_prop = LU.eval_set_prop
	local get_prop = LU.eval_get_prop
	local prop_name = prop_view.prop_name
	local prop_type = prop_view.prop_type

	if not prop_name or not prop_type then
		log.error("Property view %s has no prop_name or prop_type", prop_view)

		return
	end

	local eid = self.editor.entities_selected and self.editor.entities_selected[1]

	if not eid then
		return
	end

	local e = self.editor.store.entities[eid]

	if not e then
		return
	end

	local prop_value = prop_view.value

	if prop_type == PT_COORDS then
		self.editor:undo_push_entity(self.picker.dragging, e.id, prop_name .. ".x", get_prop(e, prop_name .. ".x"), prop_name .. ".y", get_prop(e, prop_name .. ".y"))
		set_prop(e, prop_name .. ".x", prop_value.x)
		set_prop(e, prop_name .. ".y", prop_value.y)
	else
		self.editor:undo_push_entity(false, e.id, prop_name, get_prop(e, prop_name))
		set_prop(e, prop_name, prop_value)
	end

	self.editor.entities_dirty = true
end

function gui:move_entity(direction)
	local eid = self.editor.entities_selected and self.editor.entities_selected[1]

	if not eid then
		return
	end

	local step = love.keyboard.isDown("lshift", "rshift") and 10 or 1
	local dx = direction == "left" and -step or direction == "right" and step or 0
	local dy = direction == "down" and -step or direction == "up" and step or 0
	local p = wid("entities_pos")

	p:set_value(V.v(V.add(p.value.x, p.value.y, dx, dy)))
end

function gui:hide_template()
	local template = wid("entities_insert_template").value

	if not template or not E:get_template(template) then
		return
	end

	for _, e in pairs(self.editor.store.entities) do
		if e.template_name == template and e.render then
			U.sprites_hide(e)
		end
	end

	self.editor.entities_dirty = true
end

function gui:show_template()
	local template = wid("entities_insert_template").value

	if not template or not E:get_template(template) then
		return
	end

	for _, e in pairs(self.editor.store.entities) do
		if e.template_name == template and e.render then
			U.sprites_show(e)
		end
	end

	self.editor.entities_dirty = true
end

function gui:show_save_notification(text, is_success)
	if self._save_notification then
		self._save_notification.hidden = true
		self.window:remove_child(self._save_notification)
		self._save_notification = nil
	end

	local padding = KE_CONST.PROP_H
	local width = math.min(self.sw, F:f(KE_CONST.font_name, KE_CONST.font_size):getWidth(text) + padding * 2)
	local notif = KView:new(V.v(width, padding * 2))
	notif.colors.background = is_success and {28, 125, 66, 230} or {170, 64, 64, 230}
	notif.pos = V.v(math.floor((self.sw - width) / 2), self.viewport.top + padding / 2)
	notif.anchor = V.v(0, 0)

	local label = KELabel:new(notif.size)
	label.text = text
	label.text_align = "center"
	label.font_name = KE_CONST.font_name
	label.font_size = KE_CONST.font_size
	label.colors.text = C.title
	notif:add_child(label)

	self.window:add_child(notif)
	self._save_notification = notif
	self._save_notification_ts = love.timer.getTime()
end

function gui:enemy_name(name)
	local tpl = E.entities[name]
	local key = tpl and tpl.info and tpl.info.i18n_key or name
	local label = _(key:upper() .. "_NAME")
	if label == key:upper() .. "_NAME" then
		label = _(name:upper())
	end
	if label ~= name and label ~= "" and label ~= name:upper() then
		return label
	end
end

function gui:template_rows(kind)
	if not self.template_cache[kind] then
		E:ensure_loaded()
		local rows = {}
		for name, tpl in pairs(E.entities) do
			if kind == "entity" and tpl.pos or kind == "enemy" and tpl.enemy then
				local translated = tpl.enemy and self:enemy_name(name)
				local label = translated and name .. "  (" .. translated .. ")" or name
				rows[#rows + 1] = {
					name = name,
					label = label,
					search = label:lower(),
					translated = translated
				}
			end
		end
		table.sort(rows, function(a, b)
			return a.name < b.name
		end)
		self.template_cache[kind] = rows
	end
	return self.template_cache[kind]
end

function gui:show_enemy_glossary()
	local EnemyGlossaryView = require("game_editor_enemy_glossary")
	local view = EnemyGlossaryView:new(self.sw, self.sh, self:template_rows("enemy"))
	self.window:add_child(view)
	view:show()
end

function gui:update_suggestions()
	local prop = self.window.responder
	local list = self.suggestions
	if not prop or not prop.suggest then
		list.hidden = true
		list.prop = nil
		return
	end
	if list.prop == prop and list.query == prop.value then
		return
	end
	list.prop = prop
	list.query = prop.value
	local query = prop.value:lower()
	list.rows = {}
	if query ~= "" then
		local matches = {}
		for _, row in ipairs(self:template_rows(prop.suggest)) do
			local offset = row.search:find(query, 1, true)
			if offset == 1 then
				list.rows[#list.rows + 1] = row
			elseif offset then
				matches[#matches + 1] = row
			end
		end
		for _, row in ipairs(matches) do
			list.rows[#list.rows + 1] = row
		end
	end
	list.hidden = #list.rows == 0
	if list.hidden then
		return
	end

	local gap = math.floor(KE_CONST.font_size / 3)
	local row_h = KE_CONST.PROP_H + gap * 2
	local rect = prop:get_input_rect()
	local x, y, bottom = rect.x, rect.y, rect.y + rect.h
	local scale = math.max(1, rect.h / prop.lv.size.y)
	local below = self.sh - bottom
	local count = math.min(#list.rows, 6, math.floor((math.max(y, below) / scale - gap * 3) / row_h))
	local width = math.min(self.sw / scale, math.max(KE_CONST.PROP_W * 2, prop.lv.size.x))
	list.scale = V.v(scale, scale)
	list.size = V.v(width, count * row_h + gap * 2)
	list.pos.x = math.min(x, self.sw - width * scale)
	list.pos.y = below >= (list.size.y + gap) * scale and bottom + gap * scale or y - (list.size.y + gap) * scale
	list:order_to_front()
	list:remove_children()
	for i = 1, count do
		local btn = KEAction:new(V.v(width - gap * 2, row_h - gap / 2))
		btn.pos = V.v(gap, gap + (i - 1) * row_h)
		btn.text_align = "left"
		btn.text_offset.x = gap
		function btn.on_click()
			self:accept_suggestion(list.first + i - 1)
		end
		list:add_child(btn)
	end
	list.first = 1
	self:select_suggestion(1)
end

function gui:select_suggestion(index)
	local list = self.suggestions
	list.index = km.clamp(1, #list.rows, index)
	list.first = km.clamp(list.index - #list.children + 1, list.index, list.first)
	for i, btn in ipairs(list.children) do
		local idx = list.first + i - 1
		btn.text = list.rows[idx].label
		btn.colors.background = idx == list.index and C.accent or C.surface
	end
end

function gui:accept_suggestion(index)
	local list = self.suggestions
	list.prop:set_value(list.rows[index].name)
	clear_responder(self.window)
	list.hidden = true
	list.prop = nil
end

function gui:over_suggestions(x, y)
	local list = self.suggestions
	return not list.hidden and x >= list.pos.x and x < list.pos.x + list.size.x * list.scale.x and y >= list.pos.y and y < list.pos.y + list.size.y * list.scale.y
end

function gui:insert_entity(x, y)
	local template = wid("entities_insert_template").value
	local tpl = E:get_template(template)

	if not tpl or not tpl.pos then
		self:show_save_notification(_("EDITOR_UI_TEMPLATE_NOT_FOUND"), false)
		return
	end

	local e = E:create_entity(template)
	local wx, wy = self:u2g(V.v(x, y))

	e.pos.x, e.pos.y = wx, wy

	self.editor:undo_push_entity_insert(e.id)
	LU.queue_insert(self.editor.store, e)
	self.editor.entities_dirty = true
	self:select_entity(e)
end

function gui:delete_entity()
	local eid = self.editor.entities_selected and self.editor.entities_selected[1]

	if not eid then
		return
	end

	local e = self.editor.store.entities[eid]

	if not e then
		return
	end

	self.editor:undo_push_entity_delete(e)
	LU.queue_remove(self.editor.store, e)

	local list = self.editor.store.level.data.entities_list
	if list then
		if not list._idx then
			list._idx = {}
			for _, item in pairs(list) do
				local iid = item and (item._id or item.id)
				if iid then
					list._idx[iid] = item
				end
			end
		end

		local le = list._idx[e.id]
		if le then
			table.removeobject(list, le)
			list._idx[e.id] = nil
		end
	end

	self:select_entity(nil)
end

function gui:duplicate_entity()
	local eid = self.editor.entities_selected and self.editor.entities_selected[1]

	if not eid then
		return
	end

	local e = self.editor.store.entities[eid]

	if not e then
		return
	end

	local de = E:create_entity(e.template_name)

	de.pos = V.v(e.pos.x, e.pos.y - 50)

	if e.editor and e.editor.props then
		for _, item in pairs(e.editor.props) do
			local k, kt = unpack(item)

			if kt == PT_COORDS then
				local x = LU.eval_get_prop(e, k .. ".x")
				local y = LU.eval_get_prop(e, k .. ".y")

				LU.eval_set_prop(de, k .. ".x", x)
				LU.eval_set_prop(de, k .. ".y", y)
			else
				local v = LU.eval_get_prop(e, k)

				LU.eval_set_prop(de, k, v)
			end
		end
	end

	self.editor:undo_push_entity_insert(de.id)
	LU.queue_insert(self.editor.store, de)
	self:select_entity(de)
end

function gui:update_paths_list()
	local list = wid("paths_list")

	list:clear_rows()

	local paths = self.editor.path_curves

	if not paths then
		return
	end

	for i = 1, #paths do
		local row = KEAction:new(V.v(list.size.x - KE_CONST.PROP_H / 2, KE_CONST.PROP_H))
		row.text_align = "left"
		row.text_offset.x = KE_CONST.gap
		function row.on_click(this, button, x, y, istouch, moved)
			if not moved then
				self:select_node(i, 1)
			end
		end
		list:add_row(row)
	end
	self:select_list_path(self.editor.path_selected)
end

function gui:select_list_path(pi)
	local list = wid("paths_list")

	for i, v in ipairs(list.children) do
		v.text = string.format("%02d     %d %s", i, math.ceil(#self.editor.path_curves[i].nodes / 3), i18n:sw("nodes", "zh-Hans", "个节点"))
		if i == pi then
			v.colors.background = C.accent
			list:reveal(v)
		else
			v.colors.background = C.well
		end
	end
end

function gui:select_node(pi, ni)
	if pi and ni then
		self.path_nodes_selected = {{pi, ni}}
		self:select_list_path(pi)
		self:show_path_node(pi, ni)

		self.editor.path_selected = pi
	else
		self.path_nodes_selected = nil
		self.path_dragging = false

		self:show_path_node()
	end

	self.editor.paths_dirty = true
end

function gui:path_nodes_select(x, y)
	local min_dist = (self.node_radius / self.editor.game_scale) ^ 2
	local selected = self.editor.path_selected
	local path_idx, node_idx
	for pi, path in ipairs(self.editor.path_curves) do
		for ni = 1, #path.nodes, 3 do
			local node = path.nodes[ni]
			local dist = (node.x - x) ^ 2 + (node.y - y) ^ 2
			if dist < min_dist or dist == min_dist and pi == selected then
				path_idx, node_idx = pi, ni
				min_dist = dist
			end
		end
	end
	self:select_node(path_idx, node_idx)
	return path_idx ~= nil
end

function gui:show_path_node(pi, ni)
	if not pi or not ni then
		wid("paths_node_selected").hidden = true

		wid("paths_props"):update_layout()

		return
	end

	local path = self.editor.path_curves[pi]

	local p = path.nodes[ni]

	if not p then
		log.error("Path node id not found:%s", ni)

		return
	end

	local node_type = (ni - 1) % 3 == 0 and "node" or "handle"
	local node_width

	if node_type == "node" then
		local wi = (ni - 1) / 3 + 1

		node_width = path.widths[wi]
	end

	wid("path_active"):set_value(self.editor.active_paths[pi], true)

	local cpi = -1

	if self.editor.path_connections and self.editor.path_connections[pi] then
		cpi = self.editor.path_connections[pi]
	end

	wid("path_connects_to"):set_value(cpi, true)
	local knot_idx = math.floor((ni - 1) / 3) + 1
	wid("path_node_id"):set_value(tostring(knot_idx), true)
	wid("path_node_pos"):set_value(p, true)

	if node_width then
		wid("path_node_width"):set_value(node_width, true)
	end

	wid("path_node_width").hidden = node_width == nil
	wid("paths_node_selected").hidden = false

	wid("paths_node_selected"):update_layout()
	wid("paths_props"):update_layout()
end

function gui:path_node_id_change(prop_view)
	if not self.path_nodes_selected or #self.path_nodes_selected < 1 then
		return
	end

	local pi = self.path_nodes_selected[1][1]
	local path = self.editor.path_curves[pi]
	if not path or not path.nodes or #path.nodes == 0 then
		return
	end

	local knot_idx = tonumber(prop_view.value)
	if not knot_idx then
		knot_idx = 1
	end

	local ni = (math.floor(knot_idx) - 1) * 3 + 1
	if ni < 1 or not path.nodes[ni] then
		ni = 1
	end

	self:select_node(pi, ni)
end

function gui:path_connects_to_change(prop_view)
	log.debug("prop_view:%s  value:%s", prop_view, prop_view.value)

	if not self.path_nodes_selected or #self.path_nodes_selected < 1 then
		return
	end

	local pi = unpack(self.path_nodes_selected[1])
	local cpi = prop_view.value
	local current = self.editor.path_connections and self.editor.path_connections[pi] or nil
	if cpi < 1 or cpi > #self.editor.path_curves then
		cpi = nil
	end
	if current == cpi then
		return
	end

	self.editor:undo_push_paths(false)
	self.editor:set_path_connection(pi, cpi or -1)
end

function gui:path_active_change(prop_view)
	log.debug("prop_view:%s  value:%s", prop_view, prop_view.value)

	if not self.path_nodes_selected or #self.path_nodes_selected < 1 then
		return
	end

	local pi = unpack(self.path_nodes_selected[1])
	local current = self.editor.active_paths and self.editor.active_paths[pi]
	if current == prop_view.value then
		return
	end

	self.editor:undo_push_paths(false)
	self.editor:set_path_active(pi, prop_view.value)
end

function gui:path_node_pos_change(prop_view)
	log.debug("prop_view:%s  value:%s", prop_view, getdump(prop_view.value))

	if not self.path_nodes_selected or #self.path_nodes_selected < 1 then
		return
	end

	local pi, ni = unpack(self.path_nodes_selected[1])
	if (ni - 1) % 3 ~= 0 then
		return
	end

	self.editor:undo_push_paths(false)
	self.editor:set_node_pos(pi, ni, prop_view.value.x, prop_view.value.y)
end

function gui:path_node_width_change(view)
	if not self.path_nodes_selected or #self.path_nodes_selected ~= 1 then
		return
	end

	local pi, ni = unpack(self.path_nodes_selected[1])

	self.editor:undo_push_paths(false)
	self.editor:set_node_width(pi, ni, view.value)
end

function gui:path_nodes_move(x, y, delta)
	log.debug()

	if not self.path_nodes_selected or #self.path_nodes_selected < 1 then
		return
	end

	self.editor:undo_push_paths(not delta and self.picker.dragging)

	if delta then
		local step = love.keyboard.isDown("lshift", "rshift") and 10 or 1

		for _, item in pairs(self.path_nodes_selected) do
			local pi, ni = unpack(item)
			if (ni - 1) % 3 ~= 0 then
				goto continue
			end
			local n = self.editor.path_curves[pi].nodes[ni]
			local nx, ny = n.x + x * step, n.y + y * step

			self.editor:set_node_pos(pi, ni, nx, ny)
			wid("path_node_pos"):set_value(V.v(nx, ny), true)
			::continue::
		end
	else
		local pi, ni = unpack(self.path_nodes_selected[1])
		if (ni - 1) % 3 ~= 0 then
			return
		end

		self.editor:set_node_pos(pi, ni, x, y)
		wid("path_node_pos"):set_value(V.v(x, y), true)
	end
end

function gui:path_node_modify(view, x, y)
	if not self.path_nodes_selected or #self.path_nodes_selected ~= 1 then
		return
	end

	local pi, ni = unpack(self.path_nodes_selected[1])
	local path = self.editor.path_curves[pi]

	if path and path.nodes and path.nodes[ni] then
		if ni == 1 or ni == #path.nodes then
			self.editor:extend_path(pi, ni, x, y)

			local nni = ni == 1 and 1 or #path.nodes

			self.path_nodes_selected = {{pi, nni}}

			self:show_path_node(pi, nni)
		else
			self.editor:subdivide_path(pi, ni, x, y)

			local nni = ni + 1

			self.path_nodes_selected = {{pi, nni}}

			self:show_path_node(pi, nni)
		end
	end
end

function gui:path_node_add(x, y)
	local pi = self.editor.path_selected

	if not pi and self.path_nodes_selected and self.path_nodes_selected[1] then
		pi = self.path_nodes_selected[1][1]
	end

	self.editor:undo_push_paths(false)

	if not pi or not self.editor.path_curves[pi] then
		pi = self.editor:create_path()
		self.editor:clear_path_points(pi)
		self:update_paths_list()
	end

	local wpx, wpy = self:u2g(V.v(x, y))

	local ni = self.editor:add_smooth_point(pi, wpx, wpy)
	self:select_node(pi, ni)
end

function gui:path_node_subdivide(x, y)
	if not self.path_nodes_selected or #self.path_nodes_selected ~= 1 then
		self:show_save_notification(_("EDITOR_UI_SELECT_PATH_NODE_FIRST"))
		return
	end
	local pi, ni = unpack(self.path_nodes_selected[1])
	local wx, wy = self:u2g(V.v(x, y))
	self.editor:undo_push_paths(false)
	local new_ni = self.editor:add_smooth_point(pi, wx, wy, (ni - 1) / 3 + 1)
	self:select_node(pi, new_ni)
end

function gui:path_node_remove()
	if not self.path_nodes_selected or #self.path_nodes_selected ~= 1 then
		return
	end
	local pi, ni = unpack(self.path_nodes_selected[1])
	if #self.editor.path_curves[pi].nodes <= 4 then
		return
	end
	self.editor:undo_push_paths(false)
	self:select_node(pi, self.editor:remove_path_node(pi, ni))
end

function gui:flip_path()
	if not self.path_nodes_selected or #self.path_nodes_selected ~= 1 then
		return
	end

	local pi = unpack(self.path_nodes_selected[1])

	self.editor:undo_push_paths(false)
	self.editor:flip_path(pi)

	self.path_nodes_selected = {{pi, 1}}

	self:show_path_node(pi, 1)
end

function gui:move_path(inc)
	if not self.path_nodes_selected or #self.path_nodes_selected ~= 1 then
		return
	end

	local pi = unpack(self.path_nodes_selected[1])

	if pi + inc < 1 or pi + inc > #self.editor.path_curves then
		return
	end

	self.editor:undo_push_paths(false)
	self.editor:change_path_idx(pi, pi + inc)
	self:update_paths_list()
	self:select_node(pi + inc, 1)
end

function gui:create_path()
	self.editor:undo_push_paths(false)
	local pi = self.editor:create_path()

	self:update_paths_list()
	self:select_node(pi, 1)
end

function gui:duplicate_path()
	if not self.path_nodes_selected or #self.path_nodes_selected ~= 1 then
		return
	end

	self.editor:undo_push_paths(false)
	local pi = unpack(self.path_nodes_selected[1])
	local npi = self.editor:duplicate_path(pi)
	self:update_paths_list()
	self:select_node(npi, 1)
end

function gui:remove_path()
	if not self.path_nodes_selected or #self.path_nodes_selected ~= 1 then
		return
	end

	self.editor:undo_push_paths(false)
	local pi = unpack(self.path_nodes_selected[1])

	self.editor:remove_path(pi)
	self.editor.path_selected = nil
	self:update_paths_list()
	self:select_node()
end

function gui:preview_path(view)
	if not self.path_nodes_selected or #self.path_nodes_selected ~= 1 then
		return
	end

	local pi = unpack(self.path_nodes_selected[1])

	self.editor:preview_path_points(pi)
end

function gui:nav_mode_override_change(prop_view)
	log.debug("prop view:%s value:%s", prop_view, prop_view.value)

	local ov = self.editor.store.level.data.level_mode_overrides

	if prop_view.value then
		if not ov[self.editor.store.level_mode].nav_mesh then
			self.editor.store.level.data._before_ov.nav_mesh = table.deepclone(self.editor.store.level.nav_mesh)
		end

		ov[self.editor.store.level_mode].nav_mesh = self.editor.store.level.nav_mesh
	else
		ov[self.editor.store.level_mode].nav_mesh = nil
		self.editor.store.level.nav_mesh = self.editor.store.level.data._before_ov.nav_mesh

		self.editor:sanitize_nav_mesh(self.editor.store.level.nav_mesh)

		self.editor.nav_dirty = true
	end
end

function gui:select_entity_nav(e, es)
	if not e or not es then
		return
	end

	local v_dir_ids = {"nav_id_right", "nav_id_top", "nav_id_left", "nav_id_bottom"}

	if not e or not e.ui or not e.ui.nav_mesh_id then
		for _, ee in pairs(es) do
			if ee and ee.ui and ee.ui.nav_mesh_id then
				e = ee
			end
		end
	end

	if e and e.ui and e.ui.nav_mesh_id then
		self.editor.nav_entity_selected = e

		wid("nav_sel_id"):set_value(e.id)

		local lt_hid = tonumber(e.ui.nav_mesh_id)

		wid("nav_holder_id"):set_value(lt_hid)

		local nav_mesh = self.editor.store.level.nav_mesh

		self.editor:sanitize_nav_mesh(nav_mesh)

		local edges = nav_mesh[lt_hid]

		for i, n in pairs(v_dir_ids) do
			local w = wid(n)

			w.list = table.keys(nav_mesh)

			table.sort(w.list)

			local idx = table.keyforobject(w.list, edges[i] or -1)

			w:set_value(idx)
		end
	else
		self.editor.nav_entity_selected = nil

		wid("nav_sel_id"):set_value("")
		wid("nav_holder_id"):set_value("")

		for _, n in pairs(v_dir_ids) do
			local w = wid(n)

			w.list = {}

			w:set_value(nil)
		end
	end

	self.editor.nav_dirty = true
end

function gui.set_nav_mesh(view, edge_idx)
	local e = gui.editor.nav_entity_selected

	if not e or not e.ui then
		return
	end

	local nav_mesh = gui.editor.store.level.nav_mesh
	local nav_mesh_id = e.ui.nav_mesh_id

	if not nav_mesh_id then
		log.error("invalid nav_mesh_id:%s for entity (%s)%s", nav_mesh_id, e.id, e.template_name)

		return
	end

	local edge_value = view:get_value()

	if not edge_idx then
		log.error("invalid edge_idx:%s", edge_idx)

		return
	end

	nav_mesh_id = tonumber(nav_mesh_id)
	edge_idx = tonumber(edge_idx)
	nav_mesh[nav_mesh_id][edge_idx] = edge_value
	gui.editor.nav_dirty = true
end

function gui.assign_nearest_selected(e)
	return
end

function gui.assign_nearest_all()
	for _, e in pairs(gui.editor.store.entities) do
		if e.ui and e.ui.nav_mesh_id then
			gui.assign_nearest_selected(e)
		end
	end
end

function gui.clear_nav_all()
	for _, v in pairs(gui.editor.store.level.nav_mesh) do
		v = {}
	end

	gui.editor.nav_dirty = true
end

function gui.renumber_holders()
	local last_id = 0
	local pos_ids = {}

	for _, e in pairs(gui.editor.store.entities) do
		if e and e.ui and e.ui.has_nav_mesh then
			local se = string.format("%d,%d", e.pos.x, e.pos.y)

			if pos_ids[se] then
				e.ui.nav_mesh_id = pos_ids[se]
			else
				last_id = last_id + 1
				e.ui.nav_mesh_id = tostring(last_id)
				pos_ids[se] = tostring(last_id)
			end
		end
	end

	gui.clear_nav_all()
	gui.editor:sanitize_nav_mesh(gui.editor.store.level.nav_mesh)
end

function gui.adds_missing_numbers()
	local last_id = 0
	local pos_ids = {}

	for _, e in pairs(gui.editor.store.entities) do
		if e and e.ui and e.ui.has_nav_mesh and e.ui.nav_mesh_id then
			local id = tonumber(e.ui.nav_mesh_id)

			last_id = math.max(id, last_id)

			local se = string.format("%d,%d", e.pos.x, e.pos.y)

			if not pos_ids[se] then
				pos_ids[se] = tostring(last_id)
			end
		end
	end

	for _, e in pairs(gui.editor.store.entities) do
		if e and e.ui and e.ui.has_nav_mesh and not e.ui.nav_mesh_id then
			local se = string.format("%d,%d", e.pos.x, e.pos.y)

			if pos_ids[se] then
				e.ui.nav_mesh_id = pos_ids[se]
			else
				last_id = last_id + 1
				e.ui.nav_mesh_id = tostring(last_id)
				pos_ids[se] = tostring(last_id)
			end
		end
	end

	gui.editor.nav_dirty = true
end

function gui:valid_plugin_entry(entry)
	if not entry:find("%S") or entry:find("[/\\%c]") or entry == "." or entry == ".." then
		self:show_save_notification(_("EDITOR_UI_INVALID_ENTRY"), false)
		return false
	end
	return true
end

function gui:show_init_plugin_dialog()
	local sw, sh = self.window.size.x, self.window.size.y
	local popup = PopUpView:new(V.v(sw, sh))
	popup.colors.background = C.overlay
	self.window:add_child(popup)

	local unit = KE_CONST.PROP_H
	local pw, ph = KE_CONST.PROP_W * 2 + unit, unit * 8
	local panel = KEDialogPanel:new(sw, sh, pw, ph)
	popup:add_child(panel)

	panel:add_header(_("EDITOR_UI_INIT_PLUGIN"))

	local entry_prop = KEProp:new(_("EDITOR_UI_FIELD_ENTRY"), "", true)
	entry_prop.pos = V.v(unit / 2, unit * 2.5)
	entry_prop:set_width(pw - unit)
	panel:add_child(entry_prop)

	panel:add_actions({{_("EDITOR_UI_CREATE"), function()
		local entry = entry_prop.value
		if not self:valid_plugin_entry(entry) then
			return
		end
		local FS = love.filesystem
		if FS.getInfo("plugins/" .. entry) then
			self:show_save_notification(string.format(_("EDITOR_UI_PLUGIN_EXISTS"), entry), false)
			return
		end
		local ok = self.editor:create_plugin(entry)
		if ok then
			popup:hide()
			self:show_save_notification(string.format(_("EDITOR_UI_PLUGIN_CREATED"), entry), true)
			self.editor:load_plugin_level(entry, self.selection.mode)
		else
			self:show_save_notification(_("EDITOR_UI_CREATE_FAILED"), false)
		end
	end, C.accent}, {_("Cancel"), function()
		popup:hide()
	end}})

	popup:show()
end

return gui
