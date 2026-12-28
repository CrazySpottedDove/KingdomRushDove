-- Markdown 文档查看弹窗
-- 支持 markdown 的简单渲染（标题、加粗、代码块等）
local class = require("middleclass")
local V = require("lib.klua.vector")
local km = require("lib.klua.macros")
local utf8_util = require("lib.utf8_utils")
local components = require("dove_modules.gui.plugin_manager_components")

require("gg_views_custom")

local RS = GGLabel.static.ref_h / REF_H

-- ─────────────────────────────────────────────
-- 颜色常量（与插件管理器保持一致）
-- ─────────────────────────────────────────────
local DEFAULT_COLORS = {
	bg = {26, 27, 30, 255},
	surface = {37, 38, 43, 255},
	border = {55, 58, 64, 255},
	accent = {77, 171, 247, 255},
	title = {242, 247, 252, 255},
	body = {193, 194, 197, 255},
	table = {193, 194, 197, 255},
	quote = {151, 165, 180, 255},
	code = {134, 179, 214, 255},
	empty = {151, 165, 180, 255}
}

--- 详情弹窗配色取自启动器主题；无主题时保留原深色默认值
local function theme_colors(theme)
	if not theme then
		return DEFAULT_COLORS
	end

	return {
		bg = theme.panel,
		surface = theme.surface,
		border = theme.border,
		accent = theme.accent_text,
		title = theme.title,
		body = theme.text,
		table = theme.text,
		quote = theme.muted,
		code = theme.accent_text,
		empty = theme.muted
	}
end

-- ─────────────────────────────────────────────
-- 字号常量
-- ─────────────────────────────────────────────
local FS_HEADING = {24, 21, 19, 17, 16, 14}
local FS_BODY = 16
local FS_CODE = 15
local FS_TABLE = 15
local FS_QUOTE = 14
local FS_EMPTY = 15

-- ─────────────────────────────────────────────
-- Markdown 解析：将 markdown 文本解析为块列表
-- ─────────────────────────────────────────────

local BlockType = {
	HEADING = "heading",
	PARAGRAPH = "paragraph",
	CODE = "code",
	LIST_ITEM = "list_item",
	HORIZONTAL_RULE = "hr",
	BLOCKQUOTE = "blockquote",
	TABLE = "table",
	EMPTY = "empty"
}

local transparent = {1, 1, 1, 0}
local opaque = {1, 1, 1, 1}

local function parse_inline(raw)
	local literals = {}
	local function protect(value)
		literals[#literals + 1] = value
		return "\2" .. #literals .. "\2"
	end

	local text = utf8_util.sanitize(raw):gsub("[\1\2]", "")
	text = text:gsub("`([^`]+)`", protect):gsub("\\([*_])", protect)
	text = text:gsub("%[([^%]]*)%]%([^%)]*%)", "%1")
	text = text:gsub("<[^>]+>", "")
	text = text:gsub("%*%*(.-)%*%*", "\1%1\1")
	text = text:gsub("__(.-)__", "\1%1\1")
	text = text:gsub("%*([^*]+)%*", "%1")
	text = text:gsub("([^%w])_([^_]-)_([^%w])", "%1%2%3")
	text = text:gsub("^_([^_]-)_([^%w])", "%1%2")
	text = text:gsub("([^%w])_([^_]-)_$", "%1%2")
	text = text:gsub("^_([^_]-)_$", "%1")
	text = text:gsub("~~(.-)~~", "%1")
	text = text:gsub("\2(%d+)\2", function(i)
		return literals[tonumber(i)]
	end)

	local inline = {
		text = text:gsub("\1", "")
	}
	if text:find("\1", 1, true) then
		local overlay = {}
		local bold = false
		for run in (text .. "\1"):gmatch("(.-)\1") do
			if run ~= "" then
				overlay[#overlay + 1] = bold and opaque or transparent
				overlay[#overlay + 1] = run
			end
			bold = not bold
		end
		inline.overlay = overlay
	end
	return inline
end

local function draw_bold_label(self)
	GGLabel._draw_self(self)
	local G = love.graphics
	local scale = self._font_scale
	local height = self:get_font_height()
	local y = self.text_offset.y + (self.font_adj[self.vertical_align] or 0) / scale
	if self.vertical_align == "middle" then
		local _, lines = self:get_wrap_lines()
		y = y + math.floor((self.text_size.y - height * (1 + (lines - 1) * self.font:getLineHeight())) * 0.5)
	end

	local r, g, b, a = G.getColor()
	local c = self.colors.text
	G.setColor_old(c[1], c[2], c[3], (c[4] or 255) / 255 * self.alpha * a)
	G.printf(self.bold_overlay, self.text_offset.x + height * 0.045, y, self.text_size.x * scale, self.text_align, 0, 1 / scale)
	G.setColor(r, g, b, a)
end

local function inline_label(size, inline)
	local lbl = GGLabel:new(size)
	lbl.text = inline.text
	if inline.overlay then
		lbl.bold_overlay = inline.overlay
		lbl._draw_self = draw_bold_label
	end
	return lbl
end

local function is_all_same_char(s)
	if #s < 3 then
		return false
	end
	local c = s:sub(1, 1)
	if c ~= "-" and c ~= "_" and c ~= "*" then
		return false
	end
	for i = 2, #s do
		if s:sub(i, i) ~= c then
			return false
		end
	end
	return true
end

local function fence_prefix(s)
	if #s == 0 then
		return nil
	end
	local c = s:sub(1, 1)
	if c ~= "`" and c ~= "~" then
		return nil
	end
	local n = 0
	for i = 1, #s do
		if s:sub(i, i) == c then
			n = n + 1
		else
			break
		end
	end
	if n >= 3 then
		return s:sub(1, n)
	end
	return nil
end

local function is_table_sep(s)
	if s:sub(1, 1) ~= "|" then
		return false
	end
	if s:sub(-1, -1) ~= "|" then
		return false
	end
	if #s < 3 then
		return false
	end
	for i = 2, #s - 1 do
		local c = s:sub(i, i)
		if c ~= "-" and c ~= ":" and c ~= " " and c ~= "|" then
			return false
		end
	end
	return true
end

local function parse_markdown(text)
	if not text or text == "" then
		return {}
	end

	text = text:gsub("\r\n?", "\n")
	local raw = {}
	local pos = 1
	local len = #text
	while pos <= len do
		local next_nl = text:find("\n", pos)
		if next_nl then
			raw[#raw + 1] = text:sub(pos, next_nl - 1)
			pos = next_nl + 1
		else
			raw[#raw + 1] = text:sub(pos)
			break
		end
	end
	if #raw == 0 then
		return {{
			block_type = BlockType.PARAGRAPH,
			text = parse_inline(text)
		}}
	end
	while #raw > 0 and raw[#raw]:match("^%s*$") do
		raw[#raw] = nil
	end
	if #raw == 0 then
		return {}
	end

	local blocks = {}
	local in_code = false
	local c_marker = nil
	local c_lines = {}
	local idx = 1

	while idx <= #raw do
		local l = raw[idx]

		if in_code then
			local trimmed_close = l:match("^%s*(.-)%s*$")
			if trimmed_close and trimmed_close == c_marker then
				local ct = table.concat(c_lines, "\n")
				if ct ~= "" then
					blocks[#blocks + 1] = {
						block_type = BlockType.CODE,
						text = ct
					}
				end
				in_code = false
				c_marker = nil
				c_lines = {}
			else
				c_lines[#c_lines + 1] = l
			end
			idx = idx + 1

		else
			local fp = fence_prefix(l)
			if fp then
				c_marker = fp
				in_code = true
				c_lines = {}
				idx = idx + 1

			elseif l:match("^%s*$") then
				blocks[#blocks + 1] = {
					block_type = BlockType.EMPTY
				}
				idx = idx + 1

			else
				local trimmed = l:match("^%s*(.-)%s*$")
				if trimmed and is_all_same_char(trimmed) then
					blocks[#blocks + 1] = {
						block_type = BlockType.HORIZONTAL_RULE
					}
					idx = idx + 1

				else
					local hash = 0
					for i = 1, (#l) do
						if l:sub(i, i) == "#" then
							hash = hash + 1
						else
							break
						end
					end
					if hash >= 1 and hash < #l and l:sub(hash + 1, hash + 1) == " " then
						local h_text = l:sub(hash + 2)
						blocks[#blocks + 1] = {
							block_type = BlockType.HEADING,
							text = parse_inline(h_text),
							level = math.min(hash, 6)
						}
						idx = idx + 1

					elseif l:sub(1, 1) == ">" then
						local bq = l:match("^%>%s?(.+)$")
						blocks[#blocks + 1] = {
							block_type = BlockType.BLOCKQUOTE,
							text = parse_inline(bq or l:sub(2))
						}
						idx = idx + 1

					else
						local li_ws, li_t = l:match("^(%s*)[%*%+%-]%s+(.+)$")
						if not li_t then
							li_ws, li_t = l:match("^(%s*)%d+[%.%)]%s+(.+)$")
						end
						if li_t then
							blocks[#blocks + 1] = {
								block_type = BlockType.LIST_ITEM,
								text = parse_inline("• " .. li_t),
								indent = math.floor(#li_ws / 2)
							}
							idx = idx + 1

						elseif l:sub(1, 1) == "|" then
							local table_rows = {}
							local sep_found = false
							while idx <= #raw do
								local tl = raw[idx]
								local ttrimmed = tl:match("^%s*(.-)%s*$") or tl

								if tl:match("^%s*$") then
									local peek = idx + 1
									local has_more_table = false
									while peek <= #raw do
										local pl = raw[peek]
										if pl:match("^%s*$") then
											peek = peek + 1
										elseif pl:sub(1, 1) == "|" then
											has_more_table = true
											break
										else
											break
										end
									end
									if has_more_table then
										idx = idx + 1
									else
										break
									end

								elseif tl:sub(1, 1) == "|" then
									if is_table_sep(ttrimmed) then
										sep_found = true
									else
										local cells = {}
										local inner = ttrimmed:match("^|%s*(.-)%s*|$") or ttrimmed:match("^|%s*(.+)$") or ttrimmed
										for cell in inner:gmatch("([^|]+)") do
											local c = cell:match("^%s*(.-)%s*$") or cell
											cells[#cells + 1] = parse_inline(c)
										end
										table_rows[#table_rows + 1] = cells
									end
									idx = idx + 1

								else
									break
								end
							end
							if #table_rows > 0 then
								blocks[#blocks + 1] = {
									block_type = BlockType.TABLE,
									rows = table_rows,
									header_count = sep_found and 1 or 0
								}
							end

						else
							blocks[#blocks + 1] = {
								block_type = BlockType.PARAGRAPH,
								text = parse_inline(l)
							}
							idx = idx + 1
						end
					end
				end
			end
		end
	end

	if in_code and #c_lines > 0 then
		blocks[#blocks + 1] = {
			block_type = BlockType.CODE,
			text = table.concat(c_lines, "\n")
		}
	end

	return blocks
end

-- ─────────────────────────────────────────────
-- MarkdownView
-- ─────────────────────────────────────────────
MarkdownView = class("MarkdownView", KView)

function MarkdownView:initialize(sw, sh, title, content, fallback_text, theme)
	KView.initialize(self, V.v(sw, sh))
	self._content = content or ""
	self._fallback_text = fallback_text or _("MARKDOWN_UI_NO_DOC")
	self._title = utf8_util.sanitize(title or _("MARKDOWN_UI_DETAILS"))
	self._colors = theme_colors(theme)

	local panel_w, panel_h = sw, sh

	self.colors.background = self._colors.bg

	self._panel = KView:new(V.v(panel_w, panel_h))
	self._panel.colors.background = self._colors.bg
	self._panel.anchor = V.v(panel_w / 2, panel_h / 2)
	self._panel.pos = V.v(sw / 2, sh / 2)
	self:add_child(self._panel)

	local header = components.add_panel_header(self._panel, self._title .. " - " .. _("MARKDOWN_UI_DETAILS"), function()
		self:hide()
	end, theme)
	local scroll_top = header.size.y + 16
	local scroll_bottom = 20
	local scroll_w = panel_w - 80
	local scroll_h = panel_h - scroll_top - scroll_bottom

	self._scroll = KScrollList:new(V.v(scroll_w, scroll_h))
	self._scroll.pos = V.v(40, scroll_top)
	self._scroll.drag_scroll_threshold = 8
	self._scroll.scroll_amount = 60
	self._scroll.colors.scroller_background = self._colors.bg
	self._scroll.colors.scroller_foreground = self._colors.quote
	self._scroll.scroller_width = 18

	local orig_add_row = self._scroll.add_row
	function self._scroll:add_row(view)
		local function set_propagate(v)
			v.propagate_on_down = true
			v.propagate_on_up = true
			for _, child in ipairs(v.children or {}) do
				set_propagate(child)
			end
		end
		set_propagate(view)
		orig_add_row(self, view)
	end

	self._panel:add_child(self._scroll)

	self:_render_content(content)
end

function MarkdownView:show()
end

function MarkdownView:hide()
	self.parent:remove_child(self)
end

function MarkdownView:_render_content(content)
	self._scroll:clear_rows()

	local has_content = content and content ~= ""
	if not has_content then
		self:_add_empty_row(self._fallback_text)
		return
	end

	local scroll_w = self._scroll.size.x - self._scroll.scroller_width - 2 * self._scroll.scroller_margin - 4
	local blocks = parse_markdown(content)

	for _, block in ipairs(blocks) do
		if block.block_type == BlockType.EMPTY then
			self:_add_spacer_row(12)
		elseif block.block_type == BlockType.HORIZONTAL_RULE then
			self:_add_hr_row(scroll_w)
		elseif block.block_type == BlockType.HEADING then
			self:_add_heading_row(block.text, block.level, scroll_w)
		elseif block.block_type == BlockType.CODE then
			self:_add_code_row(block.text, scroll_w)
		elseif block.block_type == BlockType.BLOCKQUOTE then
			self:_add_quote_row(block.text, scroll_w)
		elseif block.block_type == BlockType.TABLE then
			self:_add_table_block(block, scroll_w)
		elseif block.block_type == BlockType.LIST_ITEM then
			self:_add_list_item_row(block.text, block.indent or 0, scroll_w)
		else
			self:_add_paragraph_row(block.text, scroll_w)
		end
	end
end

function MarkdownView:_add_empty_row(message)
	local scroll_w = self._scroll.size.x - self._scroll.scroller_width - 2 * self._scroll.scroller_margin - 4
	local row = KView:new(V.v(scroll_w, 50))
	local lbl = GGLabel:new(V.v(scroll_w, 50))
	lbl.font_name = "body"
	lbl.font_size = FS_EMPTY * RS
	lbl.text_align = "center"
	lbl.vertical_align = "middle"
	lbl.colors.text = self._colors.empty
	lbl.text = utf8_util.sanitize(message or _("MARKDOWN_UI_NO_CONTENT"))
	lbl.fit_lines = 2
	lbl.fit_size = true
	lbl.line_height = 1.4
	lbl.pos = V.v(0, 0)
	row:add_child(lbl)
	self._scroll:add_row(row)
end

function MarkdownView:_add_spacer_row(height)
	local scroll_w = self._scroll.size.x - self._scroll.scroller_width - 2 * self._scroll.scroller_margin - 4
	self._scroll:add_row(KView:new(V.v(scroll_w, height)))
end

function MarkdownView:_add_hr_row(scroll_w)
	self:_add_spacer_row(6)
	local hr = KView:new(V.v(scroll_w, 3))
	hr.colors.background = self._colors.border
	hr.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, scroll_w, 3, 2, 2}
	}
	self._scroll:add_row(hr)
	self:_add_spacer_row(6)
end

function MarkdownView:_add_heading_row(text, level, scroll_w)
	local font_size_map = FS_HEADING
	local paddings = {8, 6, 4, 3, 2, 2}
	local fs = font_size_map[level] or FS_BODY
	local padding = paddings[level] or 4
	local row = KView:new(V.v(scroll_w, fs * 1.5 + padding * 2))

	local lbl = inline_label(V.v(scroll_w, fs * 1.5 + padding * 2), text)
	lbl.font_name = "h"
	lbl.font_size = fs * RS
	lbl.text_align = "left"
	lbl.vertical_align = "middle"
	lbl.colors.text = self._colors.title
	lbl.fit_lines = 2
	lbl.fit_size = true
	lbl.line_height = 1.3
	lbl.pos = V.v(0, padding)
	row:add_child(lbl)
	self._scroll:add_row(row)
	self:_add_spacer_row(4)
end

function MarkdownView:_add_paragraph_row(text, scroll_w)
	if text.text == "" then
		return
	end
	local lbl = inline_label(V.v(scroll_w, 200), text)
	lbl.font_name = "body"
	lbl.font_size = FS_BODY * RS
	lbl.text_align = "left"
	lbl.vertical_align = "top"
	lbl.colors.text = self._colors.body
	lbl.fit_lines = 9999
	lbl.line_height = 1.45

	local _, wrapped_lines = lbl:get_wrap_lines()
	local font_height = lbl:get_font_height()
	local text_h = math.max(font_height, wrapped_lines * font_height * lbl.line_height)
	local h = math.ceil(text_h) + 4

	local row = KView:new(V.v(scroll_w, h))
	lbl.size = V.v(scroll_w, h)
	lbl.pos = V.v(0, 2)
	row:add_child(lbl)
	self._scroll:add_row(row)
end

function MarkdownView:_add_code_row(text, scroll_w)
	local padding_v = 10
	local padding_h = 16
	local code_lbl = GGLabel:new(V.v(scroll_w - padding_h - 8, 200))
	code_lbl.font_name = "body"
	code_lbl.font_size = FS_CODE * RS
	code_lbl.text_align = "left"
	code_lbl.vertical_align = "top"
	code_lbl.colors.text = self._colors.code
	code_lbl.text = utf8_util.sanitize(text)
	code_lbl.fit_lines = 9999
	code_lbl.line_height = 1.35

	local _, wrapped_lines = code_lbl:get_wrap_lines()
	local font_height = code_lbl:get_font_height()
	local text_h = math.max(font_height, wrapped_lines * font_height * code_lbl.line_height)
	local h = math.ceil(text_h) + padding_v * 2 + 2
	code_lbl.size = V.v(scroll_w - padding_h - 8, h)

	local row = KView:new(V.v(scroll_w, h))
	row.colors.background = self._colors.surface
	row.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, scroll_w, h, 8, 8}
	}

	local accent_bar = KView:new(V.v(5, h))
	accent_bar.colors.background = self._colors.accent
	accent_bar.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, 5, h, 2, 2, 0, 0}
	}
	row:add_child(accent_bar)

	code_lbl.pos = V.v(padding_h, padding_v)
	row:add_child(code_lbl)
	self._scroll:add_row(row)
	self:_add_spacer_row(8)
end

function MarkdownView:_add_table_block(block, scroll_w)
	local rows = block.rows
	if not rows or #rows == 0 then
		return
	end

	local header_count = block.header_count or 0

	local max_cells = 0
	for _, row in ipairs(rows) do
		max_cells = math.max(max_cells, #row)
	end
	if max_cells == 0 then
		return
	end

	local cell_w = math.floor((scroll_w - 2) / max_cells)
	local font_size = FS_TABLE * RS
	local line_height_v = font_size * 1.35

	for row_idx, cells in ipairs(rows) do
		local max_cell_lines = 1
		for _, c in ipairs(cells) do
			local approx_lines = math.max(1, math.ceil(#c.text / math.max(1, math.floor(cell_w / (font_size * 0.65)))))
			max_cell_lines = math.max(max_cell_lines, approx_lines)
		end

		local row_h = math.max(26, max_cell_lines * line_height_v + 12)
		local row = KView:new(V.v(scroll_w, row_h))

		local bottom_line = KView:new(V.v(scroll_w, 1))
		bottom_line.colors.background = self._colors.border
		bottom_line.pos = V.v(0, row_h - 2)
		row:add_child(bottom_line)

		local is_header = row_idx <= header_count

		for idx, cell_text in ipairs(cells) do
			local lbl = inline_label(V.v(cell_w - 4, row_h), cell_text)
			if is_header then
				lbl.font_name = "h"
				lbl.font_size = font_size
				lbl.colors.text = self._colors.title
			else
				lbl.font_name = "body"
				lbl.font_size = font_size
				lbl.colors.text = self._colors.table
			end
			lbl.text_align = "left"
			lbl.vertical_align = "middle"
			lbl.fit_lines = 3
			lbl.fit_size = true
			lbl.pos = V.v((idx - 1) * cell_w + 2, 0)
			row:add_child(lbl)
		end

		self._scroll:add_row(row)
	end
end

function MarkdownView:_add_quote_row(text, scroll_w)
	local lbl = inline_label(V.v(scroll_w - 20, 200), text)
	lbl.font_name = "body"
	lbl.font_size = FS_QUOTE * RS
	lbl.text_align = "left"
	lbl.vertical_align = "top"
	lbl.colors.text = self._colors.quote
	lbl.fit_lines = 9999
	lbl.line_height = 1.4

	local _, wrapped_lines = lbl:get_wrap_lines()
	local font_height = lbl:get_font_height()
	local text_h = math.max(font_height, wrapped_lines * font_height * lbl.line_height)
	local h = math.ceil(text_h) + 4
	local row = KView:new(V.v(scroll_w, h))

	lbl.size = V.v(scroll_w - 20, h)

	local quote_bar = KView:new(V.v(4, h))
	quote_bar.colors.background = self._colors.accent
	quote_bar.pos = V.v(0, 0)
	row:add_child(quote_bar)

	lbl.pos = V.v(14, 2)
	row:add_child(lbl)
	self._scroll:add_row(row)
end

function MarkdownView:_add_list_item_row(text, indent, scroll_w)
	local lbl = inline_label(V.v(scroll_w - indent * 20 - 20, 200), text)
	lbl.font_name = "body"
	lbl.font_size = FS_BODY * RS
	lbl.text_align = "left"
	lbl.vertical_align = "top"
	lbl.colors.text = self._colors.body
	lbl.fit_lines = 9999
	lbl.line_height = 1.4

	local _, wrapped_lines = lbl:get_wrap_lines()
	local font_height = lbl:get_font_height()
	local text_h = math.max(font_height, wrapped_lines * font_height * lbl.line_height)
	local h = math.ceil(text_h) + 4

	local row = KView:new(V.v(scroll_w, h))
	lbl.size = V.v(scroll_w - indent * 20 - 20, h)
	lbl.pos = V.v(indent * 20, 2)
	row:add_child(lbl)
	self._scroll:add_row(row)
end

return MarkdownView
