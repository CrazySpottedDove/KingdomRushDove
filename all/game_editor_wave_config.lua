require("klove.kui")
require("gg_views_custom")
require("lib.klua.table")

local V = require("lib.klua.vector")
local v = V.v
local interface = require("dove_modules.wave_generator.interface")

local WaveConfigView = class("WaveConfigView", PopUpView)

local C = KE_CONST.colors

function WaveConfigView:initialize(sw, sh, editor)
	PopUpView.initialize(self, V.v(sw, sh))
	self.colors.background = C.overlay
	self.editor = editor
	local unit = KE_CONST.PROP_H
	local pw, ph = KE_CONST.PROP_W * 6, unit * 35
	local panel = KEDialogPanel:new(sw, sh, pw, ph)
	self:add_child(panel)
	panel:add_header(_("EDITOR_UI_WAVE_CONFIG"))
	self.list_view = KEList:new(v(pw - unit, ph - unit * 5))
	self.list_view.pos = v(unit / 2, unit * 2)
	self.list_view.colors.background = C.bg
	panel:add_child(self.list_view)
	self._content = KView:new(v(self.list_view.size.x - unit / 2, 0))
	self.list_view:add_child(self._content)
	self:_build_form()

	panel:add_actions({{_("EDITOR_UI_SAVE_CONFIG"), function()
		self:_save_config()
	end, C.accent}, {_("EDITOR_UI_GENERATE_WAVES"), function()
		self:_generate_waves()
	end}, {_("EDITOR_UI_SAVE_WAVES"), function()
		self:_save_waves()
	end}, {_("EDITOR_UI_WAVE_PREVIEW"), function()
		self:_show_preview()
	end}, {_("EDITOR_UI_ADD_GROUP"), function()
		self:_append_group()
	end}, {_("EDITOR_UI_ENEMY_GLOSSARY"), function()
		editor.gui:show_enemy_glossary()
	end}})
end

function WaveConfigView:_editor_wave_config()
	if type(self.editor.wave_config) ~= "table" or type(self.editor.wave_config.groups) ~= "table" then
		self.editor.wave_config = interface.config_default()
	end
	return self.editor.wave_config
end

function WaveConfigView:_build_form()
	local content = self._content
	content:remove_children()
	local config = self:_editor_wave_config()
	local unit = KE_CONST.PROP_H
	local gap = unit / 2
	local col = (content.size.x - gap) / 5
	local row_h = unit * 2 + gap
	local btn_h = unit + gap / 2
	local btn_w = col * 2 / 3
	local right = content.size.x - gap
	local y = gap

	local function field(title, value, column, span)
		local prop = KEProp:new(title, tostring(value), true)
		prop.pos = v(gap + col * column, y)
		prop:set_width(col * (span or 1) - gap)
		content:add_child(prop)
		return prop
	end
	local function action(text, x, top, color, on_click)
		local btn = KEAction:new(v(btn_w, btn_h))
		btn.pos = v(x, top)
		btn.text = text
		btn.colors.background = color
		btn.on_click = on_click
		content:add_child(btn)
	end

	self._fields = {
		lives = field(_("EDITOR_UI_PROP_LIVES"), config.lives or 20, 0),
		cash = field(_("EDITOR_UI_PROP_CASH"), config.cash or 800, 1),
		groups = {}
	}
	y = y + row_h

	for gi, group in ipairs(config.groups) do
		local sep = KELabel:new(v(right - gap, btn_h))
		sep.pos = v(gap, y)
		sep.text = string.format(_("EDITOR_UI_GROUP_N"), gi)
		sep.text_align = "left"
		sep.text_offset.x = gap
		sep.colors.background = C.surface
		sep.colors.text = C.blue
		content:add_child(sep)
		action(_("EDITOR_UI_ADD_WAVE"), right - btn_w * 2 - gap, y, C.accent, function()
			self:_append_wave(gi)
		end)
		action(_("EDITOR_UI_DELETE_GROUP"), right - btn_w, y, C.danger, function()
			self:_remove_group(gi)
		end)
		y = y + btn_h + gap / 2

		local gf = {
			interval = field(_("EDITOR_UI_PROP_GROUP_INTERVAL"), group.interval, 0),
			total_gold = field(_("EDITOR_UI_PROP_GROUP_GOLD"), group.total_gold, 1),
			waves = {}
		}
		self._fields.groups[gi] = gf
		y = y + row_h

		local function remaining(delay, duration)
			return math.max(0, (tonumber(gf.interval.value) or 0) - (tonumber(delay) or 0) - (tonumber(duration) or 0))
		end
		function gf.interval.on_change()
			for _, wf in ipairs(gf.waves) do
				wf.wave_length:set_value(tostring(remaining(wf.delay.value, wf.rest.value)), true)
			end
		end

		for wi, wave in ipairs(group.waves) do
			local wf = {
				delay = field(string.format(_("EDITOR_UI_PROP_WAVE_DELAY"), wi), wave.delay or 0, 0),
				wave_length = field(string.format(_("EDITOR_UI_PROP_WAVE_LENGTH"), wi), remaining(wave.delay, wave.rest), 1),
				rest = field(string.format(_("EDITOR_UI_PROP_WAVE_REST"), wi), wave.rest or 0, 2),
				path_index = field(string.format(_("EDITOR_UI_PROP_WAVE_PATH"), wi), wave.path_index or 1, 3),
				weight = field(string.format(_("EDITOR_UI_PROP_WAVE_WEIGHT"), wi), wave.weight or 1, 4),
				formation = KEPropBool:new(_("EDITOR_UI_PROP_FORMATION"), wave.formation == true),
				enemies = {}
			}
			gf.waves[wi] = wf
			function wf.wave_length.on_change()
				wf.rest:set_value(tostring(remaining(wf.delay.value, wf.wave_length.value)), true)
			end
			function wf.rest.on_change()
				wf.wave_length:set_value(tostring(remaining(wf.delay.value, wf.rest.value)), true)
			end
			wf.delay.on_change = wf.rest.on_change
			y = y + row_h

			for ei, enemy_name in ipairs(wave.enemies or {"enemy_goblin"}) do
				local prop = field(string.format(_("EDITOR_UI_PROP_WAVE_ENEMY"), wi, ei), enemy_name, 0, 2)
				prop.suggest = "enemy"
				wf.enemies[ei] = prop

				local label = KELabel:new(v(col * 2 - gap, unit))
				label.pos = v(gap + col * 2, y + unit)
				label.text_align = "left"
				content:add_child(label)
				function prop.on_change()
					label.text = self.editor.gui:enemy_name(prop.value) or _("EDITOR_UI_UNKNOWN_ENEMY")
				end
				prop:on_change()
				action(_("EDITOR_UI_DELETE_ENEMY"), right - btn_w, y + unit, C.danger, function()
					self:_remove_enemy(gi, wi, ei)
				end)
				y = y + row_h
			end

			action(_("EDITOR_UI_ADD_ENEMY"), gap, y, C.accent, function()
				self:_append_enemy(gi, wi)
			end)
			wf.formation.pos = v(gap + col, y)
			wf.formation.size = v(col - gap, btn_h)
			content:add_child(wf.formation)
			action(_("EDITOR_UI_DELETE_WAVE"), right - btn_w, y, C.danger, function()
				self:_remove_wave(gi, wi)
			end)
			y = y + btn_h + unit
		end
	end
	content.size.y = y
	self.list_view:set_content_height(y)
end

function WaveConfigView:_read_config_from_form()
	local cfg = {
		lives = tonumber(self._fields.lives.value) or 20,
		cash = tonumber(self._fields.cash.value) or 800,
		groups = {}
	}

	for gi, gf in ipairs(self._fields.groups) do
		local g = {
			interval = tonumber(gf.interval.value) or 30,
			total_gold = tonumber(gf.total_gold.value) or 300,
			waves = {}
		}
		for wi, wf in ipairs(gf.waves) do
			g.waves[#g.waves + 1] = {
				delay = tonumber(wf.delay.value) or 0,
				rest = tonumber(wf.rest.value) or 0,
				path_index = tonumber(wf.path_index.value) or 1,
				weight = tonumber(wf.weight.value) or 1,
				formation = wf.formation and wf.formation.value == true or false,
				enemies = {}
			}
			for _, enemy_prop in ipairs(wf.enemies or {}) do
				local enemy_name = (enemy_prop.value or ""):gsub("^%s+", ""):gsub("%s+$", "")
				if enemy_name ~= "" then
					g.waves[#g.waves].enemies[#g.waves[#g.waves].enemies + 1] = enemy_name
				end
			end
			if #g.waves[#g.waves].enemies == 0 then
				g.waves[#g.waves].enemies = {"enemy_goblin"}
			end
		end
		cfg.groups[#cfg.groups + 1] = g
	end

	return cfg
end

function WaveConfigView:_config_issues(cfg)
	local issues = {}
	for gi, group in ipairs(cfg.groups or {}) do
		local interval = tonumber(group.interval) or 0
		for wi, wave in ipairs(group.waves or {}) do
			local delay = tonumber(wave.delay) or 0
			local rest = tonumber(wave.rest) or 0
			if delay + rest > interval then
				issues[#issues + 1] = string.format(_("EDITOR_UI_ISSUE_WAVE_TIME"), gi, wi, delay, rest, delay + rest, interval)
			end
		end
	end
	return issues
end

function WaveConfigView:_show_config_issues(issues)
	local gui = self.editor.gui
	local popup = PopUpView:new(v(gui.sw, gui.sh))
	popup.colors.background = C.overlay
	gui.window:add_child(popup)
	local unit = KE_CONST.PROP_H
	local row_h = unit * 1.5
	local pw = KE_CONST.PROP_W * 4
	local h = math.min(#issues * row_h, gui.sh / 2)
	local panel = KEDialogPanel:new(gui.sw, gui.sh, pw, h + unit * 5)
	popup:add_child(panel)
	panel:add_header(_("EDITOR_UI_CONFIG_INVALID"))
	local list = KEList:new(v(pw - unit, h))
	list.pos = v(unit / 2, unit * 2)
	panel:add_child(list)
	popup.list_view = list
	for _, issue in ipairs(issues) do
		local label = KELabel:new(v(list.size.x - unit, row_h))
		label.text = issue
		list:add_row(label)
	end
	panel:add_actions({{_("EDITOR_UI_OK_GOT_IT"), function()
		popup:hide()
	end, C.accent}})
	popup:show()
end

function WaveConfigView:_save_config()
	local cfg = self:_read_config_from_form()
	local issues = self:_config_issues(cfg)
	if #issues > 0 then
		self:_show_config_issues(issues)
		return
	end
	self.editor.wave_config = cfg
	if self.editor:save_wave_assets() then
		self.editor.gui:show_save_notification(_("EDITOR_UI_WAVE_CONFIG_SAVED"), true)
	else
		self.editor.gui:show_save_notification(_("EDITOR_UI_WAVE_CONFIG_SAVE_FAILED"), false)
	end
end

function WaveConfigView:_generate_waves()
	local cfg = self:_read_config_from_form()
	self.editor.wave_config = cfg
	self.editor.wave_data = self.editor:generate_wave_data_from_config(self.editor.wave_config)
	self.editor.gui:show_save_notification(_("EDITOR_UI_GENERATE_WAVES_SUCCESS"), true)
end

function WaveConfigView:_save_waves()
	local cfg = self:_read_config_from_form()
	self.editor.wave_config = cfg
	self.editor.wave_data = self.editor:generate_wave_data_from_config(self.editor.wave_config)
	if self.editor:save_wave_assets() then
		self.editor.gui:show_save_notification(_("EDITOR_UI_WAVE_FILE_SAVED"), true)
	else
		self.editor.gui:show_save_notification(_("EDITOR_UI_WAVE_FILE_SAVE_FAILED"), false)
	end
end

function WaveConfigView:_show_preview()
	local WaveEditorView = require("game_editor_wave_editor")
	local cfg = self:_read_config_from_form()
	self.editor.wave_config = cfg
	self.editor.wave_data = self.editor:generate_wave_data_from_config(self.editor.wave_config)
	local preview = WaveEditorView:new(self.editor.gui.sw, self.editor.gui.sh, self.editor)
	self.editor.gui.window:add_child(preview)
	preview:show()
end

function WaveConfigView:_append_group()
	local cfg = self:_read_config_from_form()
	cfg.groups[#cfg.groups + 1] = {
		interval = 30,
		total_gold = 300,
		waves = {{
			delay = 0,
			rest = 5,
			path_index = 1,
			weight = 1,
			formation = false,
			enemies = {"enemy_goblin"}
		}}
	}
	self.editor.wave_config = cfg
	self:_build_form()
	if self._content.size.y > self.list_view.size.y then
		self.list_view:scroll_to_bottom()
	end
end

function WaveConfigView:_remove_group(gi)
	self.editor.wave_config = self:_read_config_from_form()
	local config = self:_editor_wave_config()
	if not config.groups or #config.groups <= 1 then
		self.editor.gui:show_save_notification(_("EDITOR_UI_KEEP_ONE_GROUP"), false)
		return
	end
	table.remove(config.groups, gi)
	self:_build_form()
end

function WaveConfigView:_append_wave(gi)
	self.editor.wave_config = self:_read_config_from_form()
	local config = self:_editor_wave_config()
	local group = config.groups[gi]
	group.waves[#group.waves + 1] = {
		delay = 0,
		rest = 5,
		path_index = 1,
		weight = 1,
		formation = false,
		enemies = {"enemy_goblin"}
	}
	self:_build_form()
	self.list_view:reveal(self._fields.groups[gi].waves[#group.waves].formation)
end

function WaveConfigView:_remove_wave(gi, wi)
	self.editor.wave_config = self:_read_config_from_form()
	local config = self:_editor_wave_config()
	local group = config.groups[gi]
	if not group or #group.waves <= 1 then
		self.editor.gui:show_save_notification(_("EDITOR_UI_KEEP_ONE_WAVE"), false)
		return
	end
	table.remove(group.waves, wi)
	self:_build_form()
end

function WaveConfigView:_append_enemy(gi, wi)
	self.editor.wave_config = self:_read_config_from_form()
	local config = self:_editor_wave_config()
	local wave = config.groups[gi] and config.groups[gi].waves[wi]
	if not wave then
		return
	end
	wave.enemies[#wave.enemies + 1] = "enemy_goblin"
	self:_build_form()
	self.list_view:reveal(self._fields.groups[gi].waves[wi].enemies[#wave.enemies])
end

function WaveConfigView:_remove_enemy(gi, wi, ei)
	self.editor.wave_config = self:_read_config_from_form()
	local config = self:_editor_wave_config()
	local wave = config.groups[gi] and config.groups[gi].waves[wi]
	if not wave or #wave.enemies <= 1 then
		self.editor.gui:show_save_notification(_("EDITOR_UI_KEEP_ONE_ENEMY"), false)
		return
	end
	table.remove(wave.enemies, ei)
	self:_build_form()
end

return WaveConfigView
