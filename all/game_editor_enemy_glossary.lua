require("klove.kui")
require("gg_views_custom")

local C = KE_CONST.colors
local v = require("lib.klua.vector").v
local i18n = require("i18n")

local EnemyGlossaryView = class("EnemyGlossaryView", PopUpView)

function EnemyGlossaryView:initialize(sw, sh, rows)
	PopUpView.initialize(self, v(sw, sh))
	self.colors.background = C.overlay
	local unit = KE_CONST.PROP_H
	local gap = unit / 2
	local pw, ph = KE_CONST.PROP_W * 4 + unit * 2, unit * 31
	local panel = KEDialogPanel:new(sw, sh, pw, ph)
	self:add_child(panel)
	panel:add_header(_("EDITOR_UI_ENEMY_GLOSSARY"))

	local search = KEProp:new(i18n:sw("Search by name or template     Click a row to copy its template", "zh-Hans", "搜索敌人名称或模板名     点击列表行复制模板名"), "", true)
	search.pos = v(gap, unit * 2)
	search:set_width(pw - unit)
	panel:add_child(search)
	self.search = search

	local row_h = unit + gap / 2
	local header_y = search.pos.y + search.size.y + gap
	local width = pw - unit
	local list_y = header_y + row_h
	local list = KEList:new(v(width, ph - list_y - gap))
	list.pos = v(gap, list_y)
	list.scroll_amount = row_h * 3
	panel:add_child(list)
	self.list_view = list

	local function add_row(parent, name, translation, bg, color)
		local first = KELabel:new(v((width - gap) * 0.6, row_h))
		first.text = name
		first.text_align = "left"
		first.text_offset.x = gap
		first.colors.text = color
		parent:add_child(first)
		local second = KELabel:new(v(width - gap - first.size.x, row_h))
		second.pos.x = first.size.x
		second.text = translation
		second.colors.text = color
		parent:add_child(second)
		parent.colors.background = bg
	end
	local header = KView:new(v(width, row_h))
	header.pos = v(gap, header_y)
	panel:add_child(header)
	add_row(header, _("EDITOR_UI_COL_TEMPLATE_EN"), i18n:sw("Enemy name", "zh-Hans", _("EDITOR_UI_COL_NAME_CN")), C.surface, C.blue)

	local search_title = search.lt.text
	function search.on_change()
		search.lt.text = search_title
		local query = search.value:lower()
		list:clear_rows()
		for _, row in ipairs(rows) do
			if row.search:find(query, 1, true) then
				local item = KView:new(v(width - gap, row_h))
				add_row(item, row.name, row.translated or "-", #list.children % 2 == 0 and C.panel or C.bg, C.text)
				item.background = item.colors.background
				function item:on_enter()
					self.colors.background = C.hover
				end
				function item:on_exit()
					self.colors.background = self.background
				end
				function item:on_click(button, x, y, istouch, moved)
					if not moved then
						love.system.setClipboardText(row.name)
						search.lt.text = i18n:sw("Copied  ", "zh-Hans", "已复制  ") .. row.name
					end
				end
				list:add_row(item)
			end
		end
		if #list.children == 0 then
			search.lt.text = i18n:sw("No matching enemies", "zh-Hans", "未找到匹配的敌人")
		end
	end
	search:on_change()
end

return EnemyGlossaryView
