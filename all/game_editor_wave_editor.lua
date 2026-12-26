require("klove.kui")
require("gg_views_custom")

local V = require("lib.klua.vector")
local v = V.v

local WaveEditorView = class("WaveEditorView", PopUpView)

local C = KE_CONST.colors
local enemy_name_label = require("i18n"):sw("Enemy name", "zh-Hans", _("EDITOR_UI_PROP_CREEP_CN"))

function WaveEditorView:initialize(sw, sh, editor)
	PopUpView.initialize(self, V.v(sw, sh))
	self.colors.background = C.overlay
	self.editor = editor
	local unit = KE_CONST.PROP_H
	local gap = unit / 2
	local pw = KE_CONST.PROP_W * 7
	local ph = unit * 35
	local panel = KEDialogPanel:new(sw, sh, pw, ph)
	self:add_child(panel)
	panel:add_header(_("EDITOR_UI_WAVE_PREVIEW_EDIT"))

	local side_width = KE_CONST.PROP_W * 1.7
	local list_width = pw - side_width - gap * 3
	local height = ph - unit * 5
	self.list_header = KView:new(v(list_width, unit + gap))
	self.list_header.pos = v(gap, unit * 2)
	self.list_header.colors.background = C.surface
	panel:add_child(self.list_header)
	self.list_view = KEList:new(v(list_width, height - self.list_header.size.y))
	self.list_view.pos = v(gap, self.list_header.pos.y + self.list_header.size.y)
	self.list_view.colors.background = C.bg
	panel:add_child(self.list_view)
	self.side = KView:new(v(side_width, height))
	self.side.pos = v(pw - side_width - gap, unit * 2)
	self.side.colors.background = C.bg
	panel:add_child(self.side)

	self:_build_side_panel()
	self:_build_rows()
	panel:add_actions({{_("EDITOR_UI_SAVE_WAVE_FILE"), function()
		self:_save_wave_data()
	end, C.accent}, {_("EDITOR_UI_ENEMY_GLOSSARY"), function()
		editor.gui:show_enemy_glossary()
	end}})
end

function WaveEditorView:_build_side_panel()
	local unit = KE_CONST.PROP_H
	local gap = unit / 2
	local y = gap
	local width = self.side.size.x - unit
	local function add_prop(title, value, editable)
		local prop = KEProp:new(title, tostring(value), editable)
		prop:set_width(width)
		prop.pos = v(gap, y)
		self.side:add_child(prop)
		y = y + prop.size.y + gap
		return prop
	end
	local data = self.editor.wave_data
	self.p_lives = add_prop(_("EDITOR_UI_PROP_LIVES"), data.lives or 20, true)
	self.p_cash = add_prop(_("EDITOR_UI_PROP_CASH"), data.cash or 800, true)
	function self.p_lives.on_change(prop)
		data.lives = tonumber(prop.value) or data.lives
	end
	function self.p_cash.on_change(prop)
		data.cash = tonumber(prop.value) or data.cash
	end

	local sep = KELabel:new(v(width, unit + gap))
	sep.pos = v(gap, y)
	sep.text = _("EDITOR_UI_CURRENT_SPAWN_ITEM")
	sep.colors.background = C.panel
	sep.colors.text = C.blue
	self.side:add_child(sep)
	y = y + sep.size.y + gap

	local function add_number(title, owner, key, column)
		local prop = add_prop(title, "", true)
		function prop.on_change()
			local selected = self._selected[owner]
			selected[key] = tonumber(prop.value) or 0
			for _, row in ipairs(self.list_view.children) do
				if row[owner] == selected then
					row.children[column].text = tostring(selected[key])
				end
			end
		end
		return prop
	end
	self.p_group_interval = add_number(_("EDITOR_UI_PROP_GROUP_INTERVAL_FRAMES"), "group", "interval", 2)
	self.p_wave_delay = add_number(_("EDITOR_UI_PROP_WAVE_DELAY_FRAMES"), "wave", "delay", 4)
	self.p_wave_path = add_number(_("EDITOR_UI_PROP_PATH"), "wave", "path_index", 3)
	self.p_spawn_creep = add_prop(_("EDITOR_UI_PROP_CREEP"), "", true)
	self.p_spawn_creep_cn = add_prop(enemy_name_label, "", false)
	self.p_spawn_creep.suggest = "enemy"
	function self.p_spawn_creep.on_change(prop)
		local row = self._selected
		local name = self.editor.gui:enemy_name(prop.value) or "-"
		row.spawn.creep = prop.value
		self.p_spawn_creep_cn:set_value(name, true)
		row.children[5].text = prop.value
		row.children[6].text = name
	end
	self.p_spawn_max = add_number(_("EDITOR_UI_PROP_MAX"), "spawn", "max", 7)
	self.p_spawn_interval = add_number(_("EDITOR_UI_PROP_INTERVAL"), "spawn", "interval", 8)
	self.p_spawn_interval_next = add_number(_("EDITOR_UI_PROP_INTERVAL_NEXT"), "spawn", "interval_next", 9)
end

function WaveEditorView:_build_rows()
	local cols = {{_("EDITOR_UI_COL_GROUP"), 4}, {_("EDITOR_UI_COL_GROUP_INTERVAL"), 8}, {_("EDITOR_UI_COL_PATH"), 5}, {_("EDITOR_UI_COL_DELAY"), 6}, {_("EDITOR_UI_COL_ENEMY_EN"), 22}, {enemy_name_label, 18}, {_("EDITOR_UI_COL_MAX"), 6}, {_("EDITOR_UI_COL_INTERVAL"), 6}, {_("EDITOR_UI_COL_INTERVAL_NEXT"), 7}}
	local total = 0
	for _, col in ipairs(cols) do
		total = total + col[2]
	end
	local width = self.list_view.size.x - KE_CONST.PROP_H / 2
	local function add_cells(parent, values, color)
		local x = 0
		for i, col in ipairs(cols) do
			local label = KELabel:new(v(width * col[2] / total, parent.size.y))
			label.pos.x = x
			label.text = values and tostring(values[i]) or col[1]
			label.colors.text = color
			parent:add_child(label)
			x = x + label.size.x
		end
	end
	add_cells(self.list_header, nil, C.blue)
	local row_h = KE_CONST.PROP_H + KE_CONST.font_size / 2
	local list = self.list_view
	for gi, group in ipairs(self.editor.wave_data.groups or {}) do
		for _, wave in ipairs(group.waves or {}) do
			for _, spawn in ipairs(wave.spawns or {}) do
				local row = KView:new(v(width, row_h))
				row.group, row.wave, row.spawn = group, wave, spawn
				row.background = #list.children % 2 == 0 and C.panel or C.bg
				row.colors.background = row.background
				local name = self.editor.gui:enemy_name(spawn.creep or "") or "-"
				add_cells(row, {gi, group.interval or 0, wave.path_index or 1, wave.delay or 0, spawn.creep or "", name, spawn.max or 0, spawn.interval or 0, spawn.interval_next or 0}, C.text)
				function row.on_click(this, button, x, y, istouch, moved)
					if not moved then
						self:_select_spawn(row)
					end
				end
				list:add_row(row)
			end
		end
	end

	if #list.children > 0 then
		self:_select_spawn(list.children[1])
	else
		for _, prop in ipairs(self.side.children) do
			prop.hidden = prop ~= self.p_lives and prop ~= self.p_cash
		end
	end
end

function WaveEditorView:_select_spawn(row)
	if self._selected then
		self._selected.colors.background = self._selected.background
	end
	self._selected = row
	row.colors.background = C.accent
	local group, wave, spawn = row.group, row.wave, row.spawn
	self.p_group_interval:set_value(tostring(group.interval or 0), true)
	self.p_wave_delay:set_value(tostring(wave.delay or 0), true)
	self.p_wave_path:set_value(tostring(wave.path_index or 1), true)
	self.p_spawn_creep:set_value(tostring(spawn.creep or ""), true)
	self.p_spawn_creep_cn:set_value(self.editor.gui:enemy_name(spawn.creep or "") or "-", true)
	self.p_spawn_max:set_value(tostring(spawn.max or 0), true)
	self.p_spawn_interval:set_value(tostring(spawn.interval or 0), true)
	self.p_spawn_interval_next:set_value(tostring(spawn.interval_next or 0), true)
end

function WaveEditorView:_save_wave_data()
	if self.editor:save_wave_assets() then
		self.editor.gui:show_save_notification(_("EDITOR_UI_WAVE_FILE_SAVED"), true)
	else
		self.editor.gui:show_save_notification(_("EDITOR_UI_WAVE_FILE_SAVE_FAILED"), false)
	end
end

return WaveEditorView
