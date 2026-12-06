-- chunkname: @./all-desktop/plugin_manager_view.lua
-- 插件管理器 + 插件商店（游戏内）
local ffi = require("ffi")
local log = require("lib.klua.log"):new("plugin_manager_view")
local class = require("middleclass")
local F = require("lib.klove.font_db")
local V = require("lib.klua.vector")
local FS = love.filesystem
local S = require("sound_db")
local storage = require("all.storage")
local json = require("lib.json")
local persistence = require("lib.klua.persistence")
local configer = require("dove_modules.configer")
local plugin_paths = require("plugin_paths")
local plugin_main = require("plugin.plugin_main")
local markdown_view = require("dove_modules.gui.markdown_view")
local zip = require("lib.zip")
local gitignore = require("dove_modules.gitignore")
local plugin_packs = require("dove_modules.gui.plugin_manager_packs")
local network = require("dove_modules.network")
local version = require("version")
local branch = version.branch or "master"
local km = require("lib.klua.macros")
local G = love.graphics
local utf8_util = require("lib.utf8_utils")

require("lib.klua.string")
require("gg_views_custom")

local ROW_H = REF_H / 5
local STORE_PAGE_SIZE = 20
local COVER_CACHE_DIR = "cache/plugin-covers-v1"
local COVER_CACHE_TTL = 30 * 24 * 60 * 60
local COVER_CACHE_LIMIT = 64 * 1024 * 1024
local COVER_MAX_BODY = 1024 * 1024
local COVER_MAX_HEADER = 1024

ffi.cdef[[
	int WebPGetInfo(const uint8_t*, size_t, int*, int*);
	uint8_t* WebPDecodeRGBAInto(const uint8_t*, size_t, uint8_t*, size_t, int);
]]

local has_webp, webp = pcall(ffi.load, "webp")
-- 大插件走分块上传：避免单次请求体撞到反向代理/CDN 的 100 MB 限制，
-- 也避免服务端一次性把整个包读进 web::Bytes。
local UPLOAD_CHUNK_SIZE = 8 * 1024 * 1024
local UPLOAD_CHUNK_THRESHOLD = 48 * 1024 * 1024
local UPLOAD_CHUNK_TIMEOUT = 180
local UPLOAD_CHUNK_MAX_RETRIES = 3
-- 本地版本高于远端（存在未上传更新）时的开发者提示行背景色
local LOCAL_AHEAD_BG = {74, 36, 22, 225}
local LOCAL_AHEAD_HOVER_BG = {98, 50, 30, 235}
local DEPRECATED_BG = {72, 30, 30, 235}
local DEPRECATED_HOVER_BG = {96, 40, 40, 245}
-- dev 分支插件提示行背景色（蓝色，区别于 master）
local DEV_BG = {30, 52, 86, 235}
local DEV_HOVER_BG = {40, 70, 116, 245}
local STORE_BACKUP_SITES = {"https://krdovedownload6.crazyspotteddove.top:52000/", "https://krdovedownload4.crazyspotteddove.top/"}
local CATEGORY_OPTIONS = {
	{
		label = "PLUGIN_MGR_CATEGORY_ALL",
		value = "all",
		badge_color = {61, 73, 89, 255},
		icon = {{2, 2, 6, 2, 6, 6, 2, 6, 2, 2}, {10, 2, 14, 2, 14, 6, 10, 6, 10, 2}, {2, 10, 6, 10, 6, 14, 2, 14, 2, 10}, {10, 10, 14, 10, 14, 14, 10, 14, 10, 10}}
	},
	{
		label = "PLUGIN_MGR_CATEGORY_GAMEPLAY",
		value = "gameplay",
		badge_color = {43, 94, 142, 255},
		icon = {{
			5,
			4,
			11,
			4,
			13,
			5,
			15,
			10,
			14,
			12,
			12,
			12,
			10,
			10,
			6,
			10,
			4,
			12,
			2,
			12,
			1,
			10,
			3,
			5,
			5,
			4
		}, {3.5, 7, 7.5, 7}, {5.5, 5, 5.5, 9}, {10, 6.5, 11, 6.5}, {12, 8, 13, 8}}
	},
	{
		label = "PLUGIN_MGR_CATEGORY_COSMETIC",
		value = "cosmetic",
		badge_color = {137, 66, 111, 255},
		icon = {{
			6,
			2,
			7.5,
			6.5,
			12,
			8,
			7.5,
			9.5,
			6,
			14,
			4.5,
			9.5,
			1,
			8,
			4.5,
			6.5,
			6,
			2
		}, {11, 4, 15, 4}, {13, 2, 13, 6}}
	},
	{
		label = "PLUGIN_MGR_CATEGORY_DISPLAY",
		value = "display",
		badge_color = {31, 104, 114, 255},
		icon = {{1.5, 3, 14.5, 3, 14.5, 11, 1.5, 11, 1.5, 3}, {8, 11, 8, 14}, {5, 14, 11, 14}}
	},
	{
		label = "Towers",
		value = "tower",
		badge_color = {137, 90, 45, 255},
		icon = {{
			2,
			2,
			5,
			2,
			5,
			5,
			7,
			5,
			7,
			2,
			9,
			2,
			9,
			5,
			11,
			5,
			11,
			2,
			14,
			2,
			14,
			7,
			12,
			9,
			12,
			14,
			4,
			14,
			4,
			9,
			2,
			7,
			2,
			2
		}, {8, 10, 8, 12}}
	},
	{
		label = "Heroes",
		value = "hero",
		badge_color = {145, 109, 35, 255},
		icon = {{
			8,
			2,
			14,
			4,
			13,
			9,
			11,
			12,
			8,
			14,
			5,
			12,
			3,
			9,
			2,
			4,
			8,
			2
		}, {8, 5, 8, 10}, {5.5, 7.5, 10.5, 7.5}}
	},
	{
		label = "Enemies",
		value = "enemy",
		badge_color = {142, 56, 59, 255},
		icon = {{
			3,
			7,
			2,
			2,
			6,
			5,
			10,
			5,
			14,
			2,
			13,
			7,
			14,
			10,
			11,
			14,
			5,
			14,
			2,
			10,
			3,
			7
		}, {5, 8, 6.5, 9}, {11, 8, 9.5, 9}}
	},
	{
		label = "PLUGIN_MGR_CATEGORY_LEVELS",
		value = "level",
		badge_color = {51, 109, 65, 255},
		icon = {{
			3,
			14,
			3,
			2,
			13,
			2,
			10,
			5,
			13,
			8,
			3,
			8
		}}
	},
	{
		label = "PLUGIN_MGR_CATEGORY_UPGRADE",
		value = "upgrade",
		badge_color = {106, 116, 43, 255},
		icon = {{3, 7, 8, 2, 13, 7}, {3, 13, 8, 8, 13, 13}}
	},
	{
		label = "PLUGIN_MGR_CATEGORY_GENERATION",
		value = "generation",
		badge_color = {67, 72, 135, 255},
		icon = {{1.5, 5, 8, 2, 14.5, 5, 8, 8, 1.5, 5}, {1.5, 8, 8, 11, 14.5, 8}, {1.5, 11, 8, 14, 14.5, 11}}
	},
	{
		label = "PLUGIN_MGR_CATEGORY_SPELL",
		value = "spell",
		badge_color = {111, 60, 147, 255},
		icon = {{
			9,
			1.5,
			3,
			9,
			7,
			9,
			6,
			14.5,
			13,
			6.5,
			9,
			6.5,
			9,
			1.5
		}}
	},
	{
		label = "PLUGIN_MGR_CATEGORY_OTHER",
		value = "other",
		badge_color = {91, 92, 100, 255},
		icon = {{2, 8, 4, 8}, {7, 8, 9, 8}, {12, 8, 14, 8}}
	}
}
local CATEGORIES_BY_VALUE = {}

for _, option in ipairs(CATEGORY_OPTIONS) do
	CATEGORIES_BY_VALUE[option.value] = option
end

local SORT_OPTIONS = {{
	label = "PLUGIN_MGR_SORT_TRENDING",
	value = "hot"
}, {
	label = "PLUGIN_MGR_SORT_MOST_DOWNLOADED",
	value = "downloads"
}, {
	label = "PLUGIN_MGR_SORT_NEWEST",
	value = "newest"
}, {
	label = "PLUGIN_MGR_SORT_SIZE_ASC",
	value = "size_asc",
	plugins_only = true
}, {
	label = "PLUGIN_MGR_SORT_SIZE_DESC",
	value = "size_desc",
	plugins_only = true
}}
local LOCAL_FILTER_OPTIONS = {{
	label = "PLUGIN_MGR_CATEGORY_ALL",
	value = "all"
}, {
	label = "PLUGIN_MGR_ENABLED",
	value = "enabled"
}, {
	label = "PLUGIN_MGR_DISABLED",
	value = "disabled"
}}

local function version_parts(v)
	local parts = {}

	for n in tostring(v or ""):gmatch("%d+") do
		parts[#parts + 1] = tonumber(n)
	end

	return parts
end

--- 按数字段比较版本，避免 1.10 被当成 110 / 1.2.3 被当成 123
local function version_lt(v1, v2)
	local a = version_parts(v1)
	local b = version_parts(v2)

	for i = 1, math.max(#a, #b) do
		local x = a[i] or 0
		local y = b[i] or 0

		if x ~= y then
			return x < y
		end
	end

	return false
end

--- 判断商店条目是否因本体版本过低而不可用
---@param item table 商店条目（可选字段 min_version）
---@return boolean 是否被拦截
---@return string|nil 插件要求的 min_version
local function min_version_blocked(item)
	if not item.min_version or item.min_version == "" then
		return false
	end

	return version_lt(version.id, item.min_version)
end

--- 服务端检查失败的插件：禁止新的安装/更新入口。
local function is_deprecated(item)
	return item and item.deprecated == true
end

local function remove_dir_recursive(path)
	local info = FS.getInfo(path)

	if not info then
		return true
	end

	if info.type == "file" then
		return FS.remove(path)
	end

	local items = FS.getDirectoryItems(path) or {}

	for _, name in ipairs(items) do
		remove_dir_recursive(path .. "/" .. name)
	end

	return FS.remove(path)
end

local function copy_dir_recursive(src_dir, dst_dir)
	if not FS.getInfo(dst_dir, "directory") then
		FS.createDirectory(dst_dir)
	end

	local items = FS.getDirectoryItems(src_dir) or {}

	for _, name in ipairs(items) do
		local src_path = src_dir .. "/" .. name
		local dst_path = dst_dir .. "/" .. name
		local info = FS.getInfo(src_path)

		if info then
			if info.type == "directory" then
				copy_dir_recursive(src_path, dst_path)
			else
				FS.write(dst_path, FS.read(src_path) or "")
			end
		end
	end

	return true
end

local function basename(path)
	return (path:match("([^/]+)$") or path)
end

local function merge_missing_or_mismatch_fields(local_cfg, remote_cfg)
	if type(local_cfg) ~= "table" or type(remote_cfg) ~= "table" then
		return
	end

	for k, remote_v in pairs(remote_cfg) do
		local local_v = local_cfg[k]

		if local_v == nil or type(local_v) ~= type(remote_v) then
			local_cfg[k] = table.deepclone(remote_v)
		elseif type(remote_v) == "table" then
			merge_missing_or_mismatch_fields(local_v, remote_v)
		end
	end
end

local function deep_equal(a, b)
	if type(a) ~= "table" then
		return a == b
	end

	for k, v in pairs(a) do
		if not deep_equal(v, b[k]) then
			return false
		end
	end

	for k in pairs(b) do
		if a[k] == nil then
			return false
		end
	end

	return true
end

local preserved_keys = table.to_map({"__default_config", "key_label_map", "key_order_list", "__config_ui", "branch"})

-- 提取配置中的默认数值（排除保留字段本身）
local function extract_default_config(cfg)
	local default = {}

	for k, v in pairs(cfg or {}) do
		if not preserved_keys[k] then
			default[k] = table.deepclone(v)
		end
	end

	return default
end

-- 依据 __default_config 合并远端新配置到本地旧配置：
-- 若本地某条配置与旧的默认配置相同（用户未自定义），且新版本默认值已变化，则采用新版本默认值；
-- 用户自定义过的字段则保留本地值；本地新增字段也保留。
-- 旧版本插件没有 __default_config 记录时，沿用 merge_missing_or_mismatch_fields 策略保留用户配置。
local function merge_plugin_config_with_defaults(preserved_local_cfg, remote_cfg)
	local old_default = preserved_local_cfg and preserved_local_cfg.__default_config
	local new_default = extract_default_config(remote_cfg)
	local result

	if type(old_default) ~= "table" then
		-- 本地不存在默认配置数据：无法判断用户是否自定义，保留本地配置并补充新增字段
		result = table.deepclone(preserved_local_cfg or {})

		merge_missing_or_mismatch_fields(result, remote_cfg)
	else
		result = table.deepclone(remote_cfg)

		for k, v in pairs(preserved_local_cfg) do
			if not preserved_keys[k] then
				if old_default[k] == nil then
					-- 用户新增字段，保留
					result[k] = table.deepclone(v)
				elseif type(v) == type(old_default[k]) and not deep_equal(v, old_default[k]) then
					-- 用户自定义过，保留用户值。这里注意先比较类型，如果类型不同，可能是插件的配置项类型发生了改变，此时应该使用新的配置项。
					result[k] = table.deepclone(v)
				end
			-- 其余：用户未修改，采用新版本默认值
			end
		end
	end

	result.__config_ui = table.deepclone(remote_cfg.__config_ui)
	result.__default_config = new_default

	return result
end

-- 本地配置文件缺少 __default_config 记录时，自动生成并保存
local function ensure_default_config_recorded(config_path)
	local cfg = plugin_paths.load_lua_table(config_path)

	if not cfg or type(cfg) ~= "table" then
		return
	end

	if type(cfg.__default_config) == "table" then
		return
	end

	cfg.__default_config = extract_default_config(cfg)

	storage:write_lua(config_path, cfg)
end

local function url_encode(str)
	return (str:gsub("([^%w%-%.%_%~%/])", function(c)
		return string.format("%%%02X", string.byte(c))
	end))
end

local function get_platform()
	local os = love.system.getOS()

	if os == "Android" then
		return "android"
	elseif os == "Linux" then
		return "linux"
	elseif os == "OS X" then
		return "macos"
	end

	return "windows"
end

local function get_package_size(sizes, platform)
	return sizes.platforms[platform] or sizes.full
end

local function parse_content_range(h)
	if not h then
		return nil
	end

	local _, _, total = h:match("bytes%s+(%d+)%-(%d+)/(%d+)")

	return tonumber(total)
end

local function normalize_headers(h)
	local out = {}

	for k, v in pairs(h or {}) do
		out[string.lower(k)] = v
	end

	return out
end

-- 插件包分块下载：单块失败后重试并沿用当前偏移续传，避免大插件因一次抖动整体失败。
local DOWNLOAD_CHUNK_TIMEOUT = 120
local DOWNLOAD_CHUNK_MAX_RETRIES = 5
local DOWNLOAD_CHUNK_MIN_SIZE = 64 * 1024
local DOWNLOAD_CHUNK_MAX_SIZE = 16 * 1024 * 1024
local DOWNLOAD_CHUNK_TARGET_RATIO = 0.5
local DOWNLOAD_RETRY_DELAY_BASE = 1.5
local DOWNLOAD_RETRY_DELAY_MAX = 8
local DOWNLOAD_RETRY_AFTER_MAX = 30

local function download_retry_delay(attempt, headers)
	local retry_after = headers and tonumber(headers["retry-after"])

	if retry_after and retry_after > 0 then
		return math.min(retry_after, DOWNLOAD_RETRY_AFTER_MAX)
	end

	return math.min(DOWNLOAD_RETRY_DELAY_BASE ^ attempt, DOWNLOAD_RETRY_DELAY_MAX)
end

-- 将字节/秒格式化为可读的速度文本（空或 0 时返回空串）
local function format_speed(bps)
	if bps and bps >= 1024 * 1024 then
		return string.format("%.2f MB/s", bps / 1024 / 1024)
	elseif bps and bps >= 1024 then
		return string.format("%.0f KB/s", bps / 1024)
	elseif bps and bps > 0 then
		return string.format("%.0f B/s", bps)
	end

	return ""
end

local function format_bytes(bytes)
	if bytes >= 1024 * 1024 then
		return string.format("%.2f MB", bytes / 1024 / 1024)
	elseif bytes >= 1024 then
		return string.format("%.0f KB", bytes / 1024)
	end

	return string.format("%d B", bytes)
end

local function format_transfer_metrics(current, total, speed)
	local metrics = format_bytes(current)

	if total > 0 then
		metrics = metrics .. " / " .. format_bytes(total)
	end

	local speed_text = format_speed(speed)

	if speed_text ~= "" then
		metrics = metrics .. "  " .. speed_text
	end

	return metrics
end

local components = require("dove_modules.gui.plugin_manager_components")

-- 只绘制滚动列表里真正可见的行：KScrollList 默认会把全部行都画一遍
-- （靠 stencil 裁掉），插件较多时离屏行的文本排版/换行是开启卡顿和
-- 每帧 GC 的主要来源。
local CULL_MARGIN = 24

local function enable_row_culling(list)
	function list:_draw_children()
		local px, py = 0, 0
		local top = -self.scroll_origin_y
		local bottom = top + self.size.y

		for i = 1, #self.children do
			local c = self.children[i]

			if not c.hidden then
				G.translate(c.pos.x - px, c.pos.y - py)

				local cy = c.pos.y

				if cy + c.size.y >= top - CULL_MARGIN and cy <= bottom + CULL_MARGIN then
					if c.load_cards then
						c:load_cards()
					end

					c:draw()
				end

				px, py = c.pos.x, c.pos.y
			end
		end

		G.translate(-px, -py)
	end
end

--- 将卡片参数按网格排入滚动列表（每行一个容器 KView，卡片作为其子节点）
---@param opts_list table 每个元素是 PluginCard:new 的 opts
---@param with_covers boolean? 是否预留封面
local function add_card_grid(view, opts_list, with_covers)
	local list = view.plugin_list
	local rs = GGLabel.static.ref_h / REF_H
	local unit = F:f("sans", 13 * rs):getHeight()
	local card_gap = unit * 0.75
	local min_w = unit * 13.5 / math.min(1, GGLabel.static.font_scale)
	local wide_layout = view._controller.launcher_wide_layout
	local card_h = PluginCard.get_body_h(wide_layout) * rs
	local list_w = list.size.x - list.scroller_width - 2 * list.scroller_margin - 4
	local cols = math.max(1, math.floor((list_w + card_gap) / (min_w + card_gap)))

	if wide_layout then
		cols = math.min(cols, 3)
	end

	local card_w = (list_w - (cols - 1) * card_gap) / cols
	local cover_h = with_covers and card_w * 9 / 16 or 0

	for first = 1, #opts_list, cols do
		local row = KView:new(V.v(list_w, card_h + cover_h))

		row.cover_h = cover_h
		row.propagate_on_down = true
		row.propagate_on_up = true
		row.propagate_on_touch_down = true
		row.propagate_on_touch_up = true
		row.propagate_on_touch_move = true

		function row:load_cards()
			self.load_cards = nil

			for index = first, math.min(first + cols - 1, #opts_list) do
				local opts = opts_list[index]

				opts.cover_h = cover_h
				opts.cover_cache = view._cover_cache

				if opts.cover_url then
					opts.cover_remote_key = opts.cover_disk_only and ("disk:" .. opts.cover_url) or (opts.cover_url .. "\n" .. tostring(opts.cover_version or ""))
				end

				local card = PluginCard:new(opts, card_w, wide_layout)

				card.pos = V.v((index - first) * (card_w + card_gap), 0)

				self:add_child(card)

				if opts.dimmed then
					card:set_dimmed(true)
				end
			end
		end

		list:add_row(row)
		local gap_row = KVirtualView:new(V.v(list_w, card_gap))
		gap_row.propagate_on_down = true
		gap_row.propagate_on_up = true
		gap_row.propagate_on_touch_down = true
		gap_row.propagate_on_touch_up = true
		gap_row.propagate_on_touch_move = true
		list:add_row(gap_row)
	end
end

-- ─────────────────────────────────────────────
-- 下拉选择面板公共辅助函数
-- ─────────────────────────────────────────────
local function create_dropdown(self, cfg)
	local panel = KView:new(V.v(cfg.width, cfg.height))

	panel.colors.background = cfg.persistent and {26, 27, 30, 255} or {37, 38, 43, 255}
	panel.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, cfg.width, cfg.height, 10, 10}
	}
	panel.hidden = not cfg.persistent

	self.back:add_child(panel)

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

		list.colors.scroller_background = cfg.persistent and {26, 27, 30, 255} or {37, 38, 43, 255}
		list.colors.scroller_foreground = {68, 94, 121, 255}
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
		local btn = PluginActionButton:new(_(opt.label), V.v(btn_w, btn_h))

		btn._label.font_name = "sans"
		btn.pos = V.v(bx, by)

		if cfg.persistent then
			local icon_size = math.min(btn._label.font_size, btn_h / 2)
			local label_x = pad + icon_size + gap

			btn.default_background = {26, 27, 30, 255}
			btn.hover_background = {42, 43, 49, 255}
			btn._label.text_align = "left"
			btn._label.pos.x = label_x
			btn._label.text_size = V.v(btn_w - label_x - pad, btn_h)

			btn._draw_self = function(view)
				KView._draw_self(view)

				if view._is_selected then
					local r, g, b, a = G.getColor()
					G.setColor_old({77, 171, 247, 255})
					G.rectangle("line", 0.5, 0.5, btn_w - 1, btn_h - 1, gap, gap)
					G.setColor(r, g, b, a)
				end

				components.draw_category_icon(opt.icon, pad, (btn_h - icon_size) / 2, icon_size, view._label.colors.text)
			end
		end

		btn._normal_bg, btn._normal_hover = btn.default_background, btn.hover_background

		btn.on_press = function()
			if cfg.get_idx() == i then
				panel.hidden = not cfg.persistent

				return
			end

			cfg.set_idx(i)
			cfg.on_select()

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

local function refresh_dropdown(buttons, get_idx)
	if not buttons then
		return
	end

	for i, btn in ipairs(buttons) do
		local selected = i == get_idx()

		btn._is_selected = selected
		btn.default_background = selected and {28, 49, 80, 255} or btn._normal_bg
		btn.hover_background = selected and {35, 61, 95, 255} or btn._normal_hover
		btn.foreground = selected and {116, 192, 252, 255} or {193, 194, 197, 255}

		btn:_refresh()
	end
end

PluginManagerView = class("PluginManagerView", PopUpView)

function PluginManagerView:initialize(sw, sh, controller, params, on_closed, runtime, on_restart)
	PopUpView.initialize(self, V.v(sw, sh))

	self._controller = controller
	self._sw = sw
	self._sh = sh
	self.params = params
	self.on_closed = on_closed
	self.runtime = runtime
	self.on_restart = on_restart
	self._restart_required = false

	local rs = GGLabel.static.ref_h / REF_H
	local panel_w, panel_h = sw, sh
	local wide_layout = controller.launcher_wide_layout
	local touch_scale = km.clamp(sw / REF_W, 1, wide_layout and 1.4 or 1.3)
	local unit = F:f("sans", 13 * rs):getHeight()
	local gap = unit / 2
	local inset = unit

	self._panel_w = panel_w
	self._panel_h = panel_h
	self._dl_touch_scale = touch_scale

	local header_btn_h = unit * (wide_layout and 2.6 or 1.85)
	local header_btn_w = unit * 6
	local pager_btn_w = unit * 5
	local pager_btn_h = header_btn_h
	local pager_page_w = unit * 4
	local hint_h = unit * 1.3
	local header_h = header_btn_h
	local global_toggle_h = header_btn_h
	local row1_y = inset
	local row2_y = row1_y + header_h + gap
	local status_y = row2_y + header_btn_h + gap
	local list_top_y = status_y + hint_h + gap
	local footer_y = panel_h - inset - header_btn_h
	local scroll_h = footer_y - list_top_y - gap
	local category_pad = gap
	local sidebar_w = km.clamp(unit * 7, unit * 11, panel_w * 0.15)

	sidebar_w = (sidebar_w - 2 * category_pad) * 0.8 + 2 * category_pad

	local sidebar_x = gap
	local search_x = sidebar_x + sidebar_w + gap
	local title_x = inset
	local title_font = F:f("sans_bold", unit * 1.12)
	local title_w = title_font:getWidth(_("PLUGIN_MGR_TITLE")) + gap * 2
	local toolbar_unit = math.min(unit, (panel_w - 2 * inset - title_w - gap * 7) / (5 + 8 + 8 + 7 + 8 + 7 + 9))
	local global_toggle_w = toolbar_unit * 5
	local mode_btn_w = toolbar_unit * 8
	local scope_btn_w = toolbar_unit * 8
	local w_refresh = toolbar_unit * 7
	local w_update_all = toolbar_unit * 8
	local cover_btn_w = toolbar_unit * 7
	local dl_w = toolbar_unit * 9
	local dl_x = panel_w - inset - dl_w
	local cover_btn_x = dl_x - gap - cover_btn_w
	local toggle_x = title_x + title_w + gap
	local mode_x = toggle_x + global_toggle_w + gap
	local scope_x = mode_x + mode_btn_w + gap
	local w_my_plugins = unit * 8
	local w_uninstalled = unit * 8
	local w_sort = unit * 7
	local w_local_filter = unit * 8
	local uninstalled_x = panel_w - inset - w_uninstalled
	local sort_x = uninstalled_x - gap - w_sort
	local local_filter_x = uninstalled_x
	local my_plugins_x = uninstalled_x - gap - w_my_plugins
	local refresh_x = scope_x + scope_btn_w + gap
	local update_all_x = refresh_x + w_refresh + gap
	local search_w = my_plugins_x - gap - search_x
	local apply_w = unit * 8
	local apply_x = panel_w - inset - apply_w
	local pager_w = pager_btn_w * 2 + pager_page_w + 2 * gap
	local prev_x = (panel_w - pager_w) / 2
	local page_x = prev_x + pager_btn_w + gap
	local next_x = page_x + pager_page_w + gap

	-- 视图状态
	self.mode = "local"
	self.sort_idx = 1
	self.pack_sort_idx = 1
	self.category_idx = 1
	self.local_filter_idx = 1
	self._uninstalled_only = true -- 商店默认只看未安装
	self._search_query = ""
	self.store_page = 1
	self.store_total_pages = 1
	self.store_items = {}
	self._store_page_cache = {}
	self._cover_cache = {}
	self._remote_entry_cache = {}
	self._remote_lookup_done = false
	self.remote_by_entry = self._remote_entry_cache
	self.local_plugins = {}
	self.local_by_entry = {}
	self._progress_target = 0
	self._progress_value = 0
	self._status_text = _("PLUGIN_MGR_EMPTY_LOAD_HINT")
	self._cancel_requested = false
	self._active_task = nil
	self._task_result = nil
	self._selected_site = nil
	self._active_download_name = ""
	self._transfer = {
		name = "",
		phase = "",
		current = 0,
		total = 0,
		speed = 0,
		progress = 0,
		indeterminate = false
	}
	-- 下载任务队列（串行）：_dl_queue 是 FIFO 队列，_dl_running 是当前执行中的任务
	self._dl_queue = {}
	self._dl_running = nil
	self._dl_seq = 0
	self._dl_view_open = false
	self._dl_view_dirty = false
	self._dl_row_by_id = {}
	self._unsaved_changes = false
	self._saved_state = {}
	-- 本次打开期间的修改记忆（点「应用」或关闭管理器后清空，避免下次打开污染）。
	-- 三张表都以插件 entry（唯一标识）为键：
	--   plugins[entry] = {config_changed = bool, config = table}  待应用的插件配置修改（延迟写盘）
	--   deleted[entry] = plugin_data                              本会话已删除的插件（运行中则应用时重启）
	--   updated[entry] = true                                     本会话已更新的插件（运行中则应用时重启）
	self._pending = {
		plugins = {},
		deleted = {},
		updated = {}
	}
	-- 作用域（本地与商店共用同一变量）："plugins" 插件 / "packs" 整合包（本地模式=分组）
	self.scope = "plugins"
	-- 本地分组（packs/<entry>/pack.lua；v3 起本地不再落“已装商店包”记录，全部按分组对待）
	self.local_packs = {}
	self.local_pack_by_entry = {} -- entry -> cfg 表（文件损坏时为 nil）
	self._pack_members_by_plugin = {} -- 插件 entry -> {[所属分组 entry]=true}（排他过滤 / 插件行标注）
	self.pack_store_page = 1
	self.pack_store_total_pages = 1
	self.pack_store_items = {}
	self._pack_store_page_cache = {}
	self._pack_op_entry = nil -- 正在“同步成员”的商店整合包 entry（商店行状态显示用）
	-- 自建的轻量 overlay（确认弹层 / 分组编辑器），同一时刻至多一个
	self._pack_confirm_layer = nil
	-- 待汇总的「本体版本不足」插件（同一帧内可命中多个，见 _flush_min_version_blocked）
	self._min_version_blocked = nil
	self._group_editor_layer = nil
	self._group_editor_members = nil
	self._group_editor_order = nil
	self._group_editor_search = ""
	-- 开发者模式
	self._developer_config = {
		account = "",
		password = ""
	}
	self._developer_token = nil
	self._developer_mode = false
	self._upload_pending_data = nil
	self._upload_pending_cover = nil
	self._upload_pending_convert_master = false
	self._my_plugins_only = false
	self._show_covers = configer.plugin_manager_settings().show_covers ~= false

	do
		local dev_chunk = FS.load("developer.lua")

		if dev_chunk then
			local ok, result = pcall(dev_chunk)

			if ok and type(result) == "table" then
				self._developer_config.account = result.account or ""
				self._developer_config.password = result.password or ""
				self._developer_mode = self._developer_config.account ~= "" and self._developer_config.password ~= ""
			end
		end
	end

	self.back = KView:new(V.v(panel_w, panel_h))
	self.back.colors.background = {26, 27, 30, 255}

	self:add_child(self.back)

	local divider = KView:new(V.v(rs, footer_y - row2_y))

	divider.pos = V.v(search_x - gap, row2_y)
	divider.colors.background = {55, 58, 64, 255}

	self.back:add_child(divider)

	local footer_rule = KView:new(V.v(panel_w - inset * 2, rs))

	footer_rule.pos = V.v(inset, footer_y - gap)
	footer_rule.colors.background = divider.colors.background

	self.back:add_child(footer_rule)

	local header = PluginLabel:new(V.v(title_w, header_h))

	header.pos = V.v(title_x, row1_y)
	header.font_name = "sans_bold"
	header.font_size = unit * 1.12
	header.text_align = "left"
	header.vertical_align = "middle"
	header.fit_lines = 1
	header.fit_size = true
	header.colors.text = {242, 247, 252, 255}
	header.text = _("PLUGIN_MGR_TITLE")

	self.back:add_child(header)

	self.header_title = header
	self.global_toggle = PluginToggleButton:new(false, V.v(global_toggle_w, global_toggle_h), 13)
	self.global_toggle.status_colors = true
	self.global_toggle.pos = V.v(toggle_x, row1_y)
	self.global_toggle.hint = _("LAUNCHER_HINT_PLUGIN_MASTER")
	self.global_toggle.on_change = function(_, v)
		self._unsaved_changes = self:_check_unsaved()

		self:_render_current_list()
	end

	self.back:add_child(self.global_toggle)

	-- 头部按钮组（模式/排序/分类/刷新/更新/我的插件）
	local function header_btn(text, x, y, w, h)
		w = w or header_btn_w
		h = h or header_btn_h

		local btn = PluginActionButton:new(text, V.v(w, h))

		btn.pos = V.v(x, y)
		btn._label.font_name = "sans"
		btn.default_background = {37, 38, 43, 255}
		btn.hover_background = {58, 77, 98, 255}
		btn.foreground = {193, 194, 197, 255}
		btn.border_color = {55, 58, 64, 255}

		btn:_refresh()
		self.back:add_child(btn)

		return btn
	end

	self.mode_btn = header_btn(_("LAUNCHER_SOURCE_LOCAL"), mode_x, row1_y, mode_btn_w)
	self.mode_btn.on_press = function()
		self:set_mode(self.mode == "local" and "store" or "local")
	end
	self.sort_btn = header_btn(string.format(_("PLUGIN_MGR_BTN_SORT_FMT"), _("PLUGIN_MGR_SORT_TRENDING_SHORT")), sort_x, row2_y, w_sort)
	self.sort_btn.on_press = function()
		self:_toggle_sort_panel()
	end
	self.uninstalled_btn = header_btn(_("PLUGIN_MGR_BTN_SHOW_UNINSTALLED"), uninstalled_x, row2_y, w_uninstalled)
	self.uninstalled_btn.on_press = function()
		self._uninstalled_only = not self._uninstalled_only

		self:_refresh_header_buttons()

		if self.mode == "store" then
			self:_reset_store_page()
			self:_start_store_refresh()
		end
	end
	self.local_filter_btn = header_btn(string.format(_("PLUGIN_MGR_BTN_FILTER_FMT"), _("PLUGIN_MGR_CATEGORY_ALL")), local_filter_x, row2_y, w_local_filter)
	self.local_filter_btn.on_press = function()
		self:_toggle_local_filter_panel()
	end

	-- 排序选择下拉面板
	local sort_btn_x = sort_x
	local sort_panel_w = unit * 14
	local sort_panel_x = math.min(sort_btn_x, panel_w - inset - sort_panel_w)

	self._sort_panel, self._sort_buttons = create_dropdown(self, {
		options = SORT_OPTIONS,
		width = sort_panel_w,
		height = #SORT_OPTIONS * (header_btn_h + gap) + gap,
		x = sort_panel_x,
		y = row2_y + header_btn_h + gap,
		pad = gap,
		gap = gap,
		btn_h = header_btn_h,
		get_idx = function()
			return self.scope == "packs" and self.pack_sort_idx or self.sort_idx
		end,
		set_idx = function(v)
			if self.scope == "packs" then
				self.pack_sort_idx = v
			else
				self.sort_idx = v
			end
		end,
		on_select = function()
			self:_reset_store_page()
			self:_refresh_header_buttons()

			if self.mode == "store" then
				self:_start_store_refresh()
			end
		end
	})

	-- 本地启用状态筛选下拉面板
	local local_filter_panel_w = unit * 12
	local local_filter_panel_x = math.max(inset, local_filter_x + w_local_filter - local_filter_panel_w)

	self._local_filter_panel, self._local_filter_buttons = create_dropdown(self, {
		options = LOCAL_FILTER_OPTIONS,
		width = local_filter_panel_w,
		height = #LOCAL_FILTER_OPTIONS * (header_btn_h + gap) + gap,
		x = local_filter_panel_x,
		y = row2_y + header_btn_h + gap,
		pad = gap,
		gap = gap,
		btn_h = header_btn_h,
		get_idx = function()
			return self.local_filter_idx
		end,
		set_idx = function(v)
			self.local_filter_idx = v
		end,
		on_select = function()
			self:_render_current_list()
		end
	})

	-- 分类选择下拉面板
	local sidebar_h = footer_y - gap - row2_y

	self._category_panel, self._category_buttons = create_dropdown(self, {
		options = CATEGORY_OPTIONS,
		width = sidebar_w,
		height = sidebar_h,
		x = sidebar_x,
		y = row2_y,
		persistent = true,
		pad = category_pad,
		gap = gap / 2,
		scrollable = true,
		min_btn_h = unit * 1.7,
		btn_h = math.min(header_btn_h, (sidebar_h - gap * (1.5 + #CATEGORY_OPTIONS / 2)) / #CATEGORY_OPTIONS),
		get_idx = function()
			return self.category_idx
		end,
		set_idx = function(v)
			self.category_idx = v
		end,
		on_select = function()
			self:_reset_store_page()
			self:_refresh_header_buttons()

			if self.mode == "store" then
				self:_start_store_refresh()
			else
				self:_render_current_list()
			end
		end
	})
	self.refresh_btn = header_btn(_("PLUGIN_MGR_BTN_REFRESH_STORE"), refresh_x, row1_y, w_refresh)
	self.refresh_btn.on_press = function()
		if self.mode == "store" then
			self:_start_store_refresh()
		elseif self.scope == "packs" then
			-- 本地分组视图不需要联网：从磁盘重新加载（含外部手改/清理后的同步）
			self:_reload_local_packs()
			self:_set_status(_("PLUGIN_MGR_STATUS_LOCAL_GROUPS_REFRESHED"), 0)
			self:_render_current_list()
		else
			self:_start_task(_("PLUGIN_MGR_TASK_QUERY_REMOTE"), function()
				return self:_fetch_remote_entries_for_local()
			end)
		end
	end
	self.new_group_btn = header_btn(_("PLUGIN_MGR_BTN_NEW_GROUP"), inset, footer_y)
	self.new_group_btn.hidden = true
	self.new_group_btn.on_press = function()
		self:_open_group_editor(nil)
	end
	self.update_all_btn = header_btn(_("PLUGIN_MGR_BTN_UPDATE_ALL"), update_all_x, row1_y, w_update_all)
	self.update_all_btn.on_press = function()
		self:_update_all_plugins()
	end
	self.my_plugins_btn = header_btn(_("PLUGIN_MGR_BTN_MY_PLUGINS"), my_plugins_x, row2_y, w_my_plugins)
	self.my_plugins_btn.on_press = function()
		self._my_plugins_only = not self._my_plugins_only

		if self.mode ~= "store" then
			self:_render_current_list()
		end

		self:_refresh_header_buttons()
	end
	self.my_plugins_btn.hidden = not self._developer_mode
	self.cover_btn = header_btn(_("PLUGIN_MGR_BTN_COVERS_ON"), cover_btn_x, row1_y, cover_btn_w)
	self.cover_btn.hint = _("LAUNCHER_HINT_PLUGIN_COVERS")
	self.cover_btn.on_press = function()
		self._show_covers = not self._show_covers

		local settings = configer.plugin_manager_settings()

		settings.show_covers = self._show_covers
		configer.save("plugin_manager_settings")
		self:_render_current_list()
	end
	self.dl_manager_btn = header_btn(_("PLUGIN_MGR_BTN_DOWNLOAD_MANAGER"), dl_x, row1_y, dl_w)
	self.dl_manager_btn.on_press = function()
		self:_toggle_dl_view()
	end
	-- 视图切换按钮：本地=插件/分组；商店=插件/整合包
	self.scope_btn = header_btn(_("LAUNCHER_VIEW_PLUGINS"), scope_x, row1_y, scope_btn_w)
	self.scope_btn.on_press = function()
		self._sort_panel.hidden = true

		if self.scope == "plugins" then
			self.scope = "packs"

			if self.mode == "local" then
				self:_reload_local_packs()
			end
		else
			self.scope = "plugins"
		end

		self:_refresh_header_buttons()
		self:_render_current_list()

		if self.mode == "store" then
			self:_ensure_store_data_if_needed()
		end
	end

	-- 分页控件与状态提示
	local pager_next_x = next_x
	local pager_page_x = page_x
	local pager_prev_x = prev_x

	self.prev_page_btn = header_btn(_("PLUGIN_MGR_BTN_PREV_PAGE"), pager_prev_x, footer_y, pager_btn_w, pager_btn_h)
	self.prev_page_btn.on_press = function()
		if self.mode ~= "store" then
			return
		end

		if self.scope == "packs" then
			if self.pack_store_page <= 1 then
				return
			end

			self.pack_store_page = self.pack_store_page - 1
		else
			if self.store_page <= 1 then
				return
			end

			self.store_page = self.store_page - 1
		end

		self:_start_store_refresh()
	end

	-- 商店搜索框（store 模式显示；本地模式隐藏）
	local search_box_w = search_w

	self.search_box = PluginSearchBox:new({
		width = search_box_w,
		height = header_btn_h,
		controller = self._controller,
		placeholder = _("PLUGIN_MGR_PLACEHOLDER_SEARCH"),
		on_change = function(text)
			self._search_query = text

			-- 本地模式过滤无网络成本，输入即生效；商店模式等待回车提交
			if self.mode == "local" then
				self:_render_current_list()
			end
		end,
		on_submit = function(text)
			self:_on_search_submit(text)
		end
	})
	self.search_box.pos = V.v(search_x, row2_y)
	self.search_box.hint = _("LAUNCHER_HINT_PLUGIN_SEARCH")

	self.back:add_child(self.search_box)

	-- 状态提示文本（列表上方的上栏）
	self.hint_lbl = PluginLabel:new(V.v(panel_w - search_x - inset, hint_h))
	self.hint_lbl.font_name = "sans"
	self.hint_lbl.font_size = 12 * rs
	self.hint_lbl.text_align = "left"
	self.hint_lbl.colors.text = {144, 146, 150, 255}
	self.hint_lbl.vertical_align = "middle"
	self.hint_lbl.fit_lines = 1
	self.hint_lbl.pos = V.v(search_x, status_y)
	self.hint_lbl.text = self._status_text

	self.back:add_child(self.hint_lbl)

	self.page_lbl = PluginLabel:new(V.v(pager_page_w, pager_btn_h))
	self.page_lbl.font_name = "sans"
	self.page_lbl.font_size = 12 * rs
	self.page_lbl.text_align = "center"
	self.page_lbl.vertical_align = "middle"
	self.page_lbl.fit_lines = 1
	self.page_lbl.fit_size = true
	self.page_lbl.colors.text = {116, 192, 252, 255}
	self.page_lbl.pos = V.v(pager_page_x, footer_y)

	self.back:add_child(self.page_lbl)

	self.next_page_btn = header_btn(_("PLUGIN_MGR_BTN_NEXT_PAGE"), pager_next_x, footer_y, pager_btn_w, pager_btn_h)
	self.next_page_btn.on_press = function()
		if self.mode ~= "store" then
			return
		end

		if self.scope == "packs" then
			if self.pack_store_page >= self.pack_store_total_pages then
				return
			end

			self.pack_store_page = self.pack_store_page + 1
		else
			if self.store_page >= self.store_total_pages then
				return
			end

			self.store_page = self.store_page + 1
		end

		self:_start_store_refresh()
	end
	-- 任务进度对话框
	self.task_dialog = KView:new(V.v(math.min(560, panel_w - 80), 150))
	self.task_dialog.anchor = V.v(self.task_dialog.size.x / 2, self.task_dialog.size.y / 2)
	self.task_dialog.pos = V.v(panel_w / 2, panel_h / 2)
	self.task_dialog.colors.background = {22, 34, 49, 250}
	self.task_dialog.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, self.task_dialog.size.x, self.task_dialog.size.y, 12, 12}
	}
	self.task_dialog.hidden = true

	self.back:add_child(self.task_dialog)

	self.task_title_lbl = PluginLabel:new(V.v(self.task_dialog.size.x - 24, 24))
	self.task_title_lbl.font_name = "sans_bold"
	self.task_title_lbl.font_size = 15 * rs
	self.task_title_lbl.text_align = "left"
	self.task_title_lbl.vertical_align = "middle"
	self.task_title_lbl.colors.text = {242, 247, 252, 255}
	self.task_title_lbl.text = _("PLUGIN_MGR_TASK_NETWORK_RUNNING")
	self.task_title_lbl.pos = V.v(12, 10)

	self.task_dialog:add_child(self.task_title_lbl)

	self.task_status_lbl = PluginLabel:new(V.v(self.task_dialog.size.x - 24, 48))
	self.task_status_lbl.font_name = "body"
	self.task_status_lbl.font_size = 12 * rs
	self.task_status_lbl.text_align = "left"
	self.task_status_lbl.vertical_align = "top"
	self.task_status_lbl.fit_lines = 2
	self.task_status_lbl.fit_size = true
	self.task_status_lbl.line_height = 1.2
	self.task_status_lbl.colors.text = {182, 198, 215, 255}
	self.task_status_lbl.text = self._status_text
	self.task_status_lbl.pos = V.v(12, 36)

	self.task_dialog:add_child(self.task_status_lbl)

	self.progress_bg = KView:new(V.v(self.task_dialog.size.x - 24, 10))
	self.progress_bg.colors.background = {42, 62, 82, 255}
	self.progress_bg.pos = V.v(12, 90)
	self.progress_bg.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, self.progress_bg.size.x, 10, 6, 6}
	}

	self.task_dialog:add_child(self.progress_bg)

	self.progress_fill = KView:new(V.v(0, 10))
	self.progress_fill.colors.background = {82, 165, 226, 255}
	self.progress_fill.pos = V.v(0, 0)
	self.progress_fill.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, 0, 10, 6, 6}
	}

	self.progress_bg:add_child(self.progress_fill)

	local task_btn_w = km.clamp(math.floor(110 * touch_scale + 0.5), 110, 150)
	local task_btn_h = km.clamp(math.floor(28 * touch_scale + 0.5), 28, 34)

	self._confirm_btn_h = task_btn_h
	self.task_cancel_btn = PluginActionButton:new(_("PLUGIN_MGR_BTN_ABORT_REQUEST"), V.v(task_btn_w, task_btn_h))
	self.task_cancel_btn.pos = V.v(self.task_dialog.size.x - task_btn_w - 12, self.task_dialog.size.y - task_btn_h - 12)
	self.task_cancel_btn.on_press = function()
		self._cancel_requested = true

		self:_set_status(_("PLUGIN_MGR_STATUS_ABORT_REQUESTED"), nil)
	end

	self.task_dialog:add_child(self.task_cancel_btn)

	local cover_btn_gap = 10

	self._confirm_btn_gap = cover_btn_gap

	local cover_btn_w = math.floor(task_btn_w * 0.8)

	self._confirm_btn_w = cover_btn_w
	self._cover_yes_btn = PluginActionButton:new(_("PLUGIN_MGR_BTN_UPLOAD_COVER"), V.v(cover_btn_w, task_btn_h))
	self._cover_yes_btn.on_press = function()
		S:queue("GUIButtonCommon")

		local plugin_data = self._upload_pending_data
		local has_cover = self._upload_pending_cover ~= nil
		local convert_master = self._upload_pending_convert_master

		self:_reset_cover_prompt()

		if plugin_data then
			self:_start_task(_("PLUGIN_MGR_TASK_UPLOAD_PLUGIN"), function()
				if convert_master then
					local ok, err = self:_convert_plugin_branch_to_master(plugin_data)

					if not ok then
						return false, err
					end
				end

				return self:_upload_plugin(plugin_data, has_cover)
			end)
		end
	end
	self._cover_yes_btn.hidden = true

	self.task_dialog:add_child(self._cover_yes_btn)

	self._cover_no_btn = PluginActionButton:new(_("PLUGIN_MGR_BTN_SKIP_COVER"), V.v(cover_btn_w, task_btn_h))
	self._cover_no_btn.on_press = function()
		S:queue("GUIButtonCommon")

		local plugin_data = self._upload_pending_data

		self:_reset_cover_prompt()

		if plugin_data then
			self:_start_task(_("PLUGIN_MGR_TASK_UPLOAD_PLUGIN"), function()
				return self:_upload_plugin(plugin_data, false)
			end)
		end
	end
	self._cover_no_btn.hidden = true

	self.task_dialog:add_child(self._cover_no_btn)

	self._confirm_cancel_btn = PluginActionButton:new(_("Cancel"), V.v(cover_btn_w, task_btn_h))
	self._confirm_cancel_btn.on_press = function()
		S:queue("GUIButtonCommon")
		self:_reset_cover_prompt()
	end
	self._confirm_cancel_btn.hidden = true

	self.task_dialog:add_child(self._confirm_cancel_btn)

	self.plugin_list = KScrollList:new(V.v(panel_w - search_x - inset, scroll_h))

	enable_row_culling(self.plugin_list)

	self.plugin_list.pos = V.v(search_x, list_top_y)
	self.plugin_list.drag_scroll_threshold = IS_TOUCH_UI and 20 or 6
	self.plugin_list.scroll_amount = ROW_H
	self.plugin_list.colors.scroller_background = self.back.colors.background
	self.plugin_list.colors.scroller_foreground = {104, 110, 121, 255}

	if wide_layout then
		self.plugin_list:set_scroller_size(math.floor(unit * 1.1), math.floor(unit * 0.35))
	else
		self.plugin_list:set_scroller_size(gap, gap / 2)
	end
	self.back:add_child(self.plugin_list)

	self._apply_btn = header_btn(_("PLUGIN_MGR_BTN_APPLY"), apply_x, footer_y, apply_w)
	self._apply_btn.hint = _("LAUNCHER_HINT_PLUGIN_APPLY")
	self._apply_btn.on_press = function()
		self:apply()
	end

	-- 未保存修改确认对话框
	-- 宽度 480 是给中文量的（提示行「已卸载或更新正在运行的插件，退出必须重启游戏：」约 466 单位），
	-- 英文同义句约 673 单位会折行，这里放宽到 620（与删除分组确认弹层一致）再配合 fit_lines 兜底。
	self._confirm_dialog = KView:new(V.v(math.min(620, panel_w - 120), 180))
	self._confirm_dialog.anchor = V.v(self._confirm_dialog.size.x / 2, self._confirm_dialog.size.y / 2)
	self._confirm_dialog.pos = V.v(panel_w / 2, panel_h / 2)
	self._confirm_dialog.colors.background = {37, 38, 43, 245}
	self._confirm_dialog.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, self._confirm_dialog.size.x, self._confirm_dialog.size.y, 12, 12}
	}
	self._confirm_dialog.hidden = true

	self.back:add_child(self._confirm_dialog)

	local confirm_title = PluginLabel:new(V.v(self._confirm_dialog.size.x - 24, 28))

	confirm_title.font_name = "h"
	confirm_title.font_size = 15 * rs
	confirm_title.text_align = "left"
	confirm_title.vertical_align = "middle"
	confirm_title.colors.text = {242, 247, 252, 255}
	confirm_title.text = _("PLUGIN_MGR_CONFIRM_UNSAVED_TITLE")
	confirm_title.pos = V.v(12, 10)

	self._confirm_dialog:add_child(confirm_title)

	local confirm_hint = PluginLabel:new(V.v(self._confirm_dialog.size.x - 24, 28))

	confirm_hint.font_name = "body"
	confirm_hint.font_size = 12 * rs
	confirm_hint.text_align = "left"
	confirm_hint.vertical_align = "middle"
	confirm_hint.colors.text = {193, 194, 197, 255}
	confirm_hint.text = _("PLUGIN_MGR_CONFIRM_UNSAVED_HINT")
	-- 提示文案会在 hide() 里按场景替换，长度随语言变化；fit_lines=1 保证任何译文都保持单行
	-- （文本变化时 GGLabel:_fit_text 会按 _fitted_text 自动重新收缩字号）
	confirm_hint.fit_lines = 1
	confirm_hint.pos = V.v(12, 40)

	self._confirm_dialog:add_child(confirm_hint)

	self._confirm_hint = confirm_hint

	local bw = wide_layout and 132 or 120
	local bh = wide_layout and 44 or 30
	local gap = 16
	local row_y1 = self._confirm_dialog.size.y - bh * 2 - 16
	local row_y2 = self._confirm_dialog.size.y - bh - 8

	local function center_row(buttons)
		local total_w = #buttons * bw + (#buttons - 1) * gap
		local x = (self._confirm_dialog.size.x - total_w) / 2

		for _, b in ipairs(buttons) do
			local btn = PluginActionButton:new(b.text, V.v(bw, bh))

			btn.pos = V.v(x, b.y)
			btn.on_press = function()
				S:queue("GUIButtonCommon")
				b.action()
			end

			self._confirm_dialog:add_child(btn)

			x = x + bw + gap
		end
	end

	center_row({{
		text = _("PLUGIN_MGR_BTN_APPLY"),
		y = row_y1,
		action = function()
			self._confirm_dialog.hidden = true

			if self:apply() then
				self:close()
			end
		end
	}, {
		text = _("PLUGIN_MGR_BTN_EXIT_DIRECTLY"),
		y = row_y1,
		action = function()
			self._confirm_dialog.hidden = true

			-- 卸载/更新了正在运行的插件：磁盘文件已改动，无论是否应用其余修改都必须重启
			local needs_restart = self:_needs_restart()

			-- 舍弃本次全部修改（含未应用的插件配置，配置不写盘）
			self:_clear_pending_changes()

			self._unsaved_changes = false

			if needs_restart then
				self._restart_required = true

				self.on_restart()
			else
				self:close()
			end
		end
	}})
	center_row({{
		text = _("Cancel"),
		y = row_y2,
		action = function()
			self._confirm_dialog.hidden = true
		end
	}})
	self.task_dialog:order_to_front()
	self:_refresh_header_buttons()
end

function PluginManagerView:set_mode(mode)
	if self.mode == mode then
		return
	end

	self._sort_panel.hidden = true
	self._local_filter_panel.hidden = true

	self:_blur_inputs()

	self.mode = mode

	if mode == "local" and self.scope == "packs" then
		self:_reload_local_packs()
	end

	self:_set_status("", 0)
	self:_render_current_list()

	if mode == "store" then
		self:_ensure_store_data_if_needed()
	end
end

function PluginManagerView:_has_pending_changes()
	return self:_check_unsaved() or self:_has_disk_changes()
end

function PluginManagerView:_refresh_apply_buttons()
	local pending = not self:task_running() and self:_has_pending_changes()

	if pending then
		self._apply_btn.default_background = {166, 108, 28, 255}
		self._apply_btn.hover_background = {208, 146, 46, 255}
		self._apply_btn.foreground = {255, 248, 232, 255}
		self._apply_btn.border_color = {232, 178, 82, 255}

		self._apply_btn:set_text(_("PLUGIN_MGR_BTN_APPLY_DIRTY"))
	else
		self._apply_btn.default_background = {37, 38, 43, 255}
		self._apply_btn.hover_background = {58, 77, 98, 255}
		self._apply_btn.foreground = {193, 194, 197, 255}
		self._apply_btn.border_color = {55, 58, 64, 255}

		self._apply_btn:set_text(_("PLUGIN_MGR_BTN_APPLY"))
	end

	self._apply_btn:set_enabled(pending)
end

function PluginManagerView:_refresh_header_buttons()
	self.mode_btn:set_text(self.mode == "local" and _("LAUNCHER_SOURCE_LOCAL") or _("LAUNCHER_SOURCE_STORE"))

	if self._show_covers then
		self.cover_btn:set_text(_("PLUGIN_MGR_BTN_COVERS_ON"))
		self.cover_btn.colors.background = {36, 96, 149, 255}
		self.cover_btn._label.colors.text = {242, 247, 252, 255}
	else
		self.cover_btn:set_text(_("PLUGIN_MGR_BTN_COVERS_OFF"))
		self.cover_btn:_refresh()
	end

	if self.scope == "packs" then
		self.scope_btn:set_text(self.mode == "local" and _("LAUNCHER_VIEW_GROUPS") or _("LAUNCHER_VIEW_PACKS"))
	else
		self.scope_btn:set_text(_("LAUNCHER_VIEW_PLUGINS"))
	end

	local sort_idx = self.scope == "packs" and self.pack_sort_idx or self.sort_idx

	self.sort_btn:set_text(string.format(_("PLUGIN_MGR_BTN_SORT_FMT"), _(SORT_OPTIONS[sort_idx].label)))
	self.local_filter_btn:set_text(string.format(_("PLUGIN_MGR_BTN_FILTER_FMT"), _(LOCAL_FILTER_OPTIONS[self.local_filter_idx].label)))
	refresh_dropdown(self._local_filter_buttons, function()
		return self.local_filter_idx
	end)
	self:_refresh_category_buttons_highlight()

	if self._uninstalled_only then
		self.uninstalled_btn:set_text(_("PLUGIN_MGR_BTN_SHOW_UNINSTALLED"))

		self.uninstalled_btn.colors.background = {36, 96, 149, 255}
		self.uninstalled_btn._label.colors.text = {242, 247, 252, 255}
	else
		self.uninstalled_btn:set_text(_("PLUGIN_MGR_BTN_SHOW_ALL"))
		self.uninstalled_btn:_refresh()
	end

	local in_store = self.mode == "store"
	local in_packs = self.scope == "packs"

	self.header_title.text = _("PLUGIN_MGR_TITLE")
	-- 只看未安装只对插件商店有意义（整合包商店不落本地记录，无“已装”概念）
	self.uninstalled_btn.hidden = not in_store or in_packs

	-- 搜索框常驻：商店模式搜索远端，本地模式过滤本地
	local task_running = self._active_task ~= nil

	self:_refresh_apply_buttons()
	-- 本地分组视图的“刷新”只是重读磁盘（不联网）
	self.refresh_btn:set_text(in_store and _("PLUGIN_MGR_BTN_REFRESH_STORE") or (in_packs and _("PLUGIN_MGR_BTN_REFRESH_GROUPS") or _("PLUGIN_MGR_BTN_QUERY_REMOTE")))

	-- 分类按钮常显：本地插件按分类过滤、商店（插件/整合包）按分类筛选、本地分组按分组 tag 筛选
	self.sort_btn.hidden = not in_store

	self.sort_btn:set_enabled(in_store and not self._active_task)

	self.local_filter_btn.hidden = in_store or in_packs

	if self.local_filter_btn.hidden then
		self._local_filter_panel.hidden = true
	end

	self.refresh_btn:set_enabled(not self._active_task)

	self.prev_page_btn.hidden = not in_store
	self.page_lbl.hidden = not in_store
	self.next_page_btn.hidden = not in_store

	if in_packs then
		self.prev_page_btn:set_enabled(in_store and not task_running and self.pack_store_page > 1)
		self.next_page_btn:set_enabled(in_store and not task_running and self.pack_store_page < self.pack_store_total_pages)

		self.page_lbl.text = string.format(_("PLUGIN_MGR_PAGE_X_OF_Y"), self.pack_store_page, self.pack_store_total_pages)
	else
		self.prev_page_btn:set_enabled(in_store and not task_running and self.store_page > 1)
		self.next_page_btn:set_enabled(in_store and not task_running and self.store_page < self.store_total_pages)

		self.page_lbl.text = string.format(_("PLUGIN_MGR_PAGE_X_OF_Y"), self.store_page, self.store_total_pages)
	end

	self.task_cancel_btn:set_enabled(task_running)

	-- 整合包作用域隐藏单插件类按钮：一键更新全部 / 我的插件；本地分组视图显示“新建分组”
	self.update_all_btn.hidden = in_packs
	self.my_plugins_btn.hidden = not self._developer_mode or in_store or in_packs
	self.new_group_btn.hidden = not (not in_store and in_packs)

	self.update_all_btn:set_enabled(not task_running)

	if not self.my_plugins_btn.hidden then
		if self._my_plugins_only then
			self.my_plugins_btn:set_text(_("PLUGIN_MGR_BTN_SWITCH_LOCAL_PLUGINS"))

			self.my_plugins_btn.colors.background = {36, 96, 149, 255}
			self.my_plugins_btn._label.colors.text = {242, 247, 252, 255}
		else
			self.my_plugins_btn:set_text(_("PLUGIN_MGR_BTN_SWITCH_MY_PLUGINS"))
			self.my_plugins_btn:_refresh()
		end
	end
end

function PluginManagerView:_toggle_sort_panel()
	self._sort_panel.hidden = not self._sort_panel.hidden

	if not self._sort_panel.hidden then
		self._local_filter_panel.hidden = true

		local in_packs = self.scope == "packs"
		local last_visible = self._sort_buttons[1]

		for i, btn in ipairs(self._sort_buttons) do
			btn.hidden = in_packs and SORT_OPTIONS[i].plugins_only == true

			if not btn.hidden then
				last_visible = btn
			end
		end

		local height = last_visible.pos.y + last_visible.size.y + self._sort_buttons[1].pos.y

		self._sort_panel.size.y = height
		self._sort_panel.shape.args[5] = height
		refresh_dropdown(self._sort_buttons, function()
			return in_packs and self.pack_sort_idx or self.sort_idx
		end)
		self._sort_panel:order_to_front()
	end
end

function PluginManagerView:_toggle_local_filter_panel()
	self._local_filter_panel.hidden = not self._local_filter_panel.hidden

	if not self._local_filter_panel.hidden then
		self._sort_panel.hidden = true

		refresh_dropdown(self._local_filter_buttons, function()
			return self.local_filter_idx
		end)
		self._local_filter_panel:order_to_front()
	end
end

function PluginManagerView:_refresh_category_buttons_highlight()
	refresh_dropdown(self._category_buttons, function()
		return self.category_idx
	end)
end

function PluginManagerView:_set_status(text, progress)
	self._status_text = utf8_util.sanitize(text or "")

	local warning = not self.global_toggle.value and self._status_text == ""

	self.hint_lbl.text = warning and _("PLUGIN_MGR_WARN_MASTER_SWITCH_OFF") or self._status_text
	self.hint_lbl.colors.text = warning and {255, 96, 96, 255} or {144, 146, 150, 255}

	if self.task_status_lbl then
		self.task_status_lbl.text = self._status_text
	end

	if progress ~= nil then
		self._progress_target = math.max(0, math.min(100, progress))
	end
end

function PluginManagerView:_set_transfer(name, phase, current, total, speed, progress, indeterminate, task)
	local transfer = self._transfer

	transfer.name = name or ""
	transfer.phase = phase or ""
	transfer.current = current or 0
	transfer.total = total or 0
	transfer.speed = speed or 0
	transfer.progress = progress or 0
	transfer.indeterminate = indeterminate == true

	local metrics = format_transfer_metrics(transfer.current, transfer.total, transfer.speed)
	local text = transfer.phase

	if transfer.name ~= "" then
		text = text .. ": " .. utf8_util.sanitize(transfer.name)
	end

	if metrics ~= "" then
		text = text .. "  " .. metrics
	end

	if transfer.indeterminate then
		text = text .. "  …"
	end

	self:_set_status(text, transfer.indeterminate and nil or progress)

	if task then
		task.transferred = transfer.current
		task.total = transfer.total
		task.speed = transfer.speed
		task.progress = progress or 0
		task.phase = transfer.phase
		task.indeterminate = transfer.indeterminate
	end
end

function PluginManagerView:_render_progress()
	local value = self._progress_value
	local target = self._progress_target

	if value == target then
		return
	end

	value = value + (target - value) * 0.2

	if math.abs(target - value) < 0.1 then
		value = target
	end

	self._progress_value = value

	local w = self.progress_bg.size.x * (value / 100)

	self.progress_fill.shape.args[4] = w
	self.progress_fill.size.x = w
end

function PluginManagerView:_request(url, options, timeout_sec, cancel_fn, on_tick, on_progress)
	timeout_sec = timeout_sec or 20

	return network.request(url, options, timeout_sec, on_progress, on_tick, function()
		return self._cancel_requested or cancel_fn and cancel_fn()
	end)
end

function PluginManagerView:_select_store_base_url()
	if self._selected_site == self.params.update_last_site and self._selected_site then
		return self._selected_site:gsub("/+$", "") .. "/plugins"
	end

	local last_site = self.params.update_last_site or STORE_BACKUP_SITES[1]
	local candidates = {last_site}

	for _, site in ipairs(STORE_BACKUP_SITES) do
		if site ~= last_site then
			candidates[#candidates + 1] = site
		end
	end

	for i, site in ipairs(candidates) do
		self:_set_status(string.format(_("PLUGIN_MGR_STATUS_SELECTING_STORE_SITE"), i, #candidates, site), 0)

		local test_url = site:gsub("/+$", "") .. "/plugins/list?page=1&page_size=1&sort=hot&category=all"
		local resp, err = self:_request(test_url, {
			method = "GET"
		}, 10)

		if err then
			self:_set_status(string.format(_("PLUGIN_MGR_ERR_ADDRESS_UNAVAILABLE"), site, err), 0)
		elseif tonumber(resp.code) == 200 then
			self._selected_site = site
			self.params.update_last_site = site

			self:_set_status(string.format(_("PLUGIN_MGR_STATUS_STORE_SITE_SELECTED"), site), 0)

			return site:gsub("/+$", "") .. "/plugins"
		else
			self:_set_status(string.format(_("PLUGIN_MGR_ERR_ADDRESS_UNAVAILABLE_HTTP"), site, tostring(resp.code)), 0)
		end
	end

	return nil
end

function PluginManagerView:_decode_store_page(body, fallback_page)
	local items = body.items or {}
	local filtered = {}
	local by_entry = {}

	for _, item in ipairs(items) do
		filtered[#filtered + 1] = item

		if item.entry and not by_entry[item.entry] then
			by_entry[item.entry] = item
		end
	end

	local page = math.max(1, tonumber(body.page or body.current_page) or fallback_page or 1)
	local total = tonumber(body.total or body.total_count or body.count)
	local total_pages = tonumber(body.total_pages or body.page_count)
	local page_size = tonumber(body.page_size or body.per_page or body.limit) or STORE_PAGE_SIZE
	local has_more = body.has_more

	if has_more == nil then
		has_more = body.has_next
	end

	if type(has_more) ~= "boolean" then
		has_more = #items >= page_size
	end

	if total_pages and total_pages > 0 then
		total_pages = math.max(1, math.floor(total_pages))
	elseif total and total > 0 then
		total_pages = math.max(1, math.ceil(total / math.max(1, page_size)))
	else
		total_pages = math.max(page, has_more and (page + 1) or page)
	end

	return {
		items = filtered,
		by_entry = by_entry,
		page = math.min(page, total_pages),
		total_pages = total_pages,
		page_size = page_size,
		has_more = has_more
	}
end

--- 构造「只看未安装」的 exclude 查询参数（本地已安装 entry 逗号连接）
---@return string 空串或 "&exclude=..."
function PluginManagerView:_build_exclude_param()
	if not self._uninstalled_only then
		return ""
	end

	local entries = {}

	for entry, _ in pairs(self.local_by_entry) do
		entries[#entries + 1] = entry
	end

	if #entries == 0 then
		return ""
	end

	return "&exclude=" .. url_encode(table.concat(entries, ","))
end

function PluginManagerView:_get_store_page(base, sort_val, category_val, page, use_cache)
	local platform = get_platform()
	local exclude_param = self:_build_exclude_param()
	local q_param = ""

	if self._search_query and self._search_query ~= "" then
		q_param = "&q=" .. url_encode(self._search_query)
	end

	local key = table.concat({base or "", sort_val or "", platform, category_val or "", tostring(page or 1), tostring(STORE_PAGE_SIZE), exclude_param, q_param}, "::")

	if use_cache ~= false and self._store_page_cache[key] then
		return true, self._store_page_cache[key], true
	end

	local url = string.format("%s/list?page=%d&page_size=%d&limit=%d&sort=%s&platform=%s&category=%s&branch=%s&core_version=%s%s%s", base, page, STORE_PAGE_SIZE, STORE_PAGE_SIZE, sort_val, platform, category_val, branch, url_encode(version.id or ""), exclude_param, q_param)
	local resp, err = self:_request(url, {
		method = "GET"
	}, 20)

	if err then
		return false, string.format(_("PLUGIN_MGR_ERR_FETCH_PLUGIN_LIST"), err), false
	end

	if tonumber(resp.code) ~= 200 then
		return false, string.format(_("PLUGIN_MGR_ERR_FETCH_PLUGIN_LIST_HTTP"), tostring(resp.code)), false
	end

	local ok, body = pcall(json.decode, resp.body)

	if not ok or type(body) ~= "table" then
		return false, _("PLUGIN_MGR_ERR_PLUGIN_LIST_PARSE"), false
	end

	local parsed = self:_decode_store_page(body, page)

	self._store_page_cache[key] = parsed

	return true, parsed, false
end

--- 搜索提交（回车）：商店模式请求远端，本地模式重绘本地过滤
function PluginManagerView:_on_search_submit(text)
	self._search_query = text

	if self.mode == "store" then
		self:_reset_store_page()
		self:_start_store_refresh()
	elseif self.scope == "packs" then
		-- 本地分组：磁盘数据未变，仅按新关键字过滤重绘
		self:_render_current_list()
	else
		self:_render_current_list()
	end
end

function PluginManagerView:_fetch_store_list()
	self._cancel_requested = false

	local base = self:_select_store_base_url()

	if not base then
		return false, _("PLUGIN_MGR_ERR_NO_STORE_SITE")
	end

	local sort_val = SORT_OPTIONS[self.sort_idx].value
	local category_val = CATEGORY_OPTIONS[self.category_idx].value
	local page = math.max(1, self.store_page)

	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_REFRESHING_STORE"), page), 5)

	local ok, page_data_or_err = self:_get_store_page(base, sort_val, category_val, page, true)

	if not ok then
		return false, page_data_or_err
	end

	local page_data = page_data_or_err

	self.store_page = page_data.page
	self.store_total_pages = page_data.total_pages
	self.store_items = page_data.items

	for entry, item in pairs(page_data.by_entry or {}) do
		self._remote_entry_cache[entry] = item
	end

	self.remote_by_entry = self._remote_entry_cache

	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_STORE_PAGE_REFRESHED"), self.store_page, #self.store_items), 100)
	self:_render_current_list()

	return true, nil
end

function PluginManagerView:_fetch_remote_entries_for_local()
	self._cancel_requested = false

	if #self.local_plugins == 0 then
		self.remote_by_entry = self._remote_entry_cache
		self._remote_lookup_done = true

		self:_set_status(_("PLUGIN_MGR_STATUS_NO_LOCAL_PLUGINS"), 0)
		self:_render_current_list()

		return true, nil
	end

	local base = self:_select_store_base_url()

	if not base then
		return false, _("PLUGIN_MGR_ERR_NO_STORE_SITE")
	end

	-- 收集需要查询的 entry（去重），已命中缓存的直接计入
	local target_entries = {}
	local pending = {}

	for _, plugin_data in ipairs(self.local_plugins) do
		local entry = utf8_util.sanitize(plugin_data.config.entry)

		if entry ~= "" and not target_entries[entry] then
			target_entries[entry] = true

			if not self._remote_entry_cache[entry] then
				pending[#pending + 1] = entry
			end
		end
	end

	local total_targets = 0

	for _ in pairs(target_entries) do
		total_targets = total_targets + 1
	end

	if total_targets == 0 then
		self._remote_lookup_done = true

		self:_set_status(_("PLUGIN_MGR_STATUS_LOCAL_PLUGIN_NO_ENTRY"), 0)
		self:_render_current_list()

		return true, nil
	end

	local found_count = 0

	for entry, _ in pairs(target_entries) do
		if self._remote_entry_cache[entry] then
			found_count = found_count + 1
		end
	end

	-- 批量查询：一次请求查询一批 entry，替代逐页翻完整个商店（减轻服务器带宽压力）
	local BATCH_SIZE = 100

	for i = 1, #pending, BATCH_SIZE do
		if self._cancel_requested then
			return false, "cancelled"
		end

		local batch = {}
		local batch_end = math.min(i + BATCH_SIZE - 1, #pending)

		for j = i, batch_end do
			batch[#batch + 1] = pending[j]
		end

		self:_set_status(string.format(_("PLUGIN_MGR_STATUS_BATCH_QUERYING"), i, #pending), 5)

		local resp, err = self:_request(base .. "/entries", {
			method = "POST",
			headers = {
				["Content-Type"] = "application/json"
			},
			data = json.encode({
				entries = batch,
				branch = branch,
				core_version = version.id
			})
		}, 30)

		if err then
			return false, string.format(_("PLUGIN_MGR_ERR_BATCH_QUERY"), err)
		end

		if tonumber(resp.code) ~= 200 then
			return false, string.format(_("PLUGIN_MGR_ERR_BATCH_QUERY_HTTP"), tostring(resp.code))
		end

		local ok, body = pcall(json.decode, resp.body)

		if not ok or type(body) ~= "table" or type(body.items) ~= "table" then
			return false, _("PLUGIN_MGR_ERR_BATCH_QUERY_PARSE")
		end

		for _, item in ipairs(body.items) do
			if item.entry and not self._remote_entry_cache[item.entry] then
				self._remote_entry_cache[item.entry] = item
				found_count = found_count + 1
			end
		end

		coroutine.yield()
	end

	self.remote_by_entry = self._remote_entry_cache
	self._remote_lookup_done = true

	-- 查询到远端版本后重排：含未上传更新的插件置顶
	self:_sort_local_plugins()
	self:_render_current_list()

	if found_count >= total_targets then
		self:_set_status(string.format(_("PLUGIN_MGR_STATUS_REMOTE_QUERY_DONE"), found_count, total_targets), 100)
	else
		self:_set_status(string.format(_("PLUGIN_MGR_STATUS_REMOTE_QUERY_DONE_MISSING"), found_count, total_targets), 100)
	end

	return true, nil
end

--- 插件记录的构造统一走 plugin_paths.load_plugin（与运行时同一结构、同一构造点）。
--- 记录只有 config / has_plugin_config 两个字段：位置由 entry 现算，优先级取 config.priority。
---@param entry string 插件 entry（唯一标识）
---@return table|nil { config = table, has_plugin_config = boolean }
function PluginManagerView:_load_local_plugin(entry)
	return plugin_paths.load_plugin(entry)
end

function PluginManagerView:_reload_local_plugins()
	plugin_paths.ensure_storage_ready()

	self.local_plugins = {}
	self.local_by_entry = {}
	self._broken_entries = {}

	for _, entry in ipairs(plugin_paths.list_plugin_entries()) do
		local plugin_data = self:_load_local_plugin(entry)

		if plugin_data then
			self.local_plugins[#self.local_plugins + 1] = plugin_data
			self.local_by_entry[plugin_data.config.entry] = plugin_data
		else
			self._broken_entries[entry] = true
		end
	end

	self:_sort_local_plugins()
end

--- 开发者自己的插件：本地未上传时不提示“已下架”。
---@param cfg table 插件 config.lua
---@return boolean
function PluginManagerView:_is_own_plugin(cfg)
	return self._developer_mode and cfg and cfg.by == self._developer_config.account
end

--- 本地版本是否高于远端（作者本地改动尚未上传到商店）
---@param plugin_data table
---@return boolean
function PluginManagerView:_is_local_ahead(plugin_data)
	-- 仅开发者可见本地高于远端的提示（普通用户不会遇到该场景）
	if not self._developer_mode then
		return false
	end

	local remote = self.remote_by_entry and self.remote_by_entry[plugin_data.config.entry]

	if not remote or not remote.version or not plugin_data.config.version then
		return false
	end

	if remote.by ~= self._developer_config.account then
		return false
	end

	return version_lt(remote.version, plugin_data.config.version)
end

function PluginManagerView:_sort_local_plugins()
	table.sort(self.local_plugins, function(a, b)
		-- 含未上传更新的插件排最前，方便开发者一眼看到
		local ahead_a = self:_is_local_ahead(a)
		local ahead_b = self:_is_local_ahead(b)

		if ahead_a ~= ahead_b then
			return ahead_a
		end

		-- dev 分支插件优先于 master 分支（分支优先级先于使用时间）
		local dev_a = (a.config.branch or "master") == "dev"
		local dev_b = (b.config.branch or "master") == "dev"

		if dev_a ~= dev_b then
			return dev_a
		end

		local t_a = a.config.last_used_at or 0
		local t_b = b.config.last_used_at or 0

		if t_a ~= t_b then
			return t_a > t_b
		end

		return a.config.priority < b.config.priority
	end)
end

--- 只刷新指定插件（新增或更新后调用），避免全量 reload 覆盖其他插件未保存的开关状态。
--- 位置由 entry 现算，不需要（也不应该）回头查旧记录的目录名。
---@param entry string 插件 entry（唯一标识）
function PluginManagerView:_reload_local_plugin(entry)
	plugin_paths.ensure_storage_ready()

	local old = self.local_by_entry[entry]

	if old then
		table.removeobject(self.local_plugins, old)

		if self.local_by_entry[old.config.entry] == old then
			self.local_by_entry[old.config.entry] = nil
		end
	end

	local plugin_data = self:_load_local_plugin(entry)

	self._broken_entries[entry] = plugin_data == nil or nil

	if plugin_data then
		self.local_plugins[#self.local_plugins + 1] = plugin_data
		self.local_by_entry[plugin_data.config.entry] = plugin_data
	end

	self:_sort_local_plugins()
end

---@param status_text string|nil
---@param target_entry string|nil 只刷新该 entry；为空则全量重扫
function PluginManagerView:_refresh_local_view(status_text, target_entry)
	if status_text then
		self:_set_status(status_text, 100)
	end

	if target_entry then
		self:_reload_local_plugin(target_entry)
	else
		self:_reload_local_plugins()
	end

	self:_render_current_list()

	self._unsaved_changes = self:_check_unsaved()
end

---@param entry string 插件 entry（唯一标识）
function PluginManagerView:_delete_local_plugin(entry)
	local plugin_data = self.local_by_entry[entry]
	local dir = plugin_paths.plugin_dir(entry)

	if plugin_data then
		self._pending.deleted[entry] = plugin_data
	end

	if not remove_dir_recursive(dir) then
		self._unsaved_changes = self:_check_unsaved()

		return false, string.format(_("PLUGIN_MGR_ERR_DELETE_FAILED"), dir)
	end

	if plugin_data then
		self._pending.plugins[entry] = nil

		table.removeobject(self.local_plugins, plugin_data)

		self.local_by_entry[entry] = nil
	end

	self._broken_entries[entry] = nil

	self:_render_current_list()

	self._unsaved_changes = self:_check_unsaved()

	return true
end

function PluginManagerView:_confirm_delete_plugin(entry, name)
	self:_show_pack_confirm({
		title = _("LAUNCHER_UNINSTALL_TITLE"),
		lines = {name, _("LAUNCHER_UNINSTALL_HINT")},
		buttons = {{
			text = _("PLUGIN_MGR_BTN_DELETE"),
			on_press = function()
				self:_hide_pack_confirm()
				self:_start_task(_("PLUGIN_MGR_TASK_DELETE_PLUGIN"), function()
					local ok, err = self:_delete_local_plugin(entry)

					if ok then
						self:_set_status(string.format(_("PLUGIN_MGR_STATUS_PLUGIN_DELETED"), entry), 0)
					end

					return ok, err
				end)
			end
		}}
	})
end

--- 分块下载 URL 到内存；单块失败时按当前偏移重试（续传）。
---@param url string
---@param opts table|nil { task, estimated_total, active_name, chunk_size, timeout_sec, max_retries, method, headers, data }
---@return string|nil data
---@return string|nil err
function PluginManagerView:_download_url_chunked(url, opts)
	opts = opts or {}

	local task = opts.task
	local active_name = opts.active_name or self._active_download_name or ""
	local chunk_size = math.max(DOWNLOAD_CHUNK_MIN_SIZE, math.min(opts.chunk_size or (1024 * 1024), DOWNLOAD_CHUNK_MAX_SIZE))
	local timeout_sec = opts.timeout_sec or DOWNLOAD_CHUNK_TIMEOUT
	local max_retries = opts.max_retries or DOWNLOAD_CHUNK_MAX_RETRIES
	local method = opts.method or "GET"
	local extra_headers = opts.headers
	local request_data = opts.data
	local chunks = {}
	local downloaded = 0
	local total = nil
	local estimated_total = opts.estimated_total or 0
	local speed_bps = 0
	local transfer_phase = _("PLUGIN_MGR_STATUS_DOWNLOADING")

	local function is_cancelled()
		return (task and task.cancelled) or self._cancel_requested
	end

	local function wait_retry(seconds)
		local deadline = love.timer.getTime() + seconds

		while love.timer.getTime() < deadline do
			if is_cancelled() then
				return false
			end

			coroutine.yield()
		end

		return not is_cancelled()
	end

	if estimated_total > 0 then
		self:_set_transfer(active_name, transfer_phase, 0, estimated_total, 0, 0, false, task)
	end

	while not total or downloaded < total do
		if is_cancelled() then
			if task then
				task.progress = 0
				task.speed = 0
				task.transferred = 0
			end

			return nil, "cancelled"
		end

		local attempt = 0
		local resp, err, code, headers, body
		local chunk_t0
		local current_speed_bps = 0

		while true do
			local end_pos

			if total then
				end_pos = math.min(downloaded + chunk_size - 1, total - 1)
			else
				end_pos = downloaded + chunk_size - 1
			end

			chunk_t0 = love.timer.getTime()

			local progress_received = 0
			local progress_t0 = chunk_t0
			local req_headers = {
				["Range"] = string.format("bytes=%d-%d", downloaded, end_pos)
			}

			if extra_headers then
				for k, v in pairs(extra_headers) do
					req_headers[k] = v
				end
			end

			resp, err = self:_request(url, {
				method = method,
				headers = req_headers,
				data = request_data
			}, timeout_sec, function()
				return is_cancelled()
			end, nil, function(received)
				local current = downloaded + received
				local current_total = total or (current <= estimated_total and estimated_total or 0)
				local percent = current_total > 0 and math.min(100, current * 100 / current_total) or 0
				local now = love.timer.getTime()
				local elapsed = now - progress_t0

				if elapsed >= 0.05 then
					current_speed_bps = (received - progress_received) / elapsed
					progress_received = received
					progress_t0 = now
				end

				self:_set_transfer(active_name, transfer_phase, current, current_total, current_speed_bps, percent, current_total == 0, task)
			end)

			if err == "cancelled" or is_cancelled() then
				if task then
					task.progress = 0
					task.speed = 0
					task.transferred = 0
				end

				return nil, "cancelled"
			end

			code = resp and tonumber(resp.code) or nil
			headers = resp and normalize_headers(resp.headers) or nil
			body = resp and (resp.body or "") or ""

			-- 网络错误、超时、429/408/5xx、空分块都按当前偏移重试（续传）。
			local retryable = err ~= nil or code == 0 or code == 429 or code == 408 or (code ~= nil and code >= 500) or (code == 206 and body == "")

			if not retryable or attempt >= max_retries then
				break
			end

			attempt = attempt + 1
			chunk_size = math.max(DOWNLOAD_CHUNK_MIN_SIZE, math.floor(chunk_size / 2))

			-- local reason = err or ("HTTP " .. tostring(code))
			local delay = download_retry_delay(attempt, headers)
			local percent = total and (downloaded * 100 / math.max(total, 1)) or 0

			self:_set_status(string.format(_("PLUGIN_MGR_STATUS_DOWNLOAD_RETRYING"), attempt, max_retries, percent), percent)

			if not wait_retry(delay) then
				if task then
					task.progress = 0
					task.speed = 0
					task.transferred = downloaded
				end

				return nil, "cancelled"
			end
		end

		if err then
			return nil, string.format(_("PLUGIN_MGR_ERR_DOWNLOAD_FAILED"), err)
		end

		if code ~= 206 and code ~= 200 then
			return nil, string.format(_("PLUGIN_MGR_ERR_DOWNLOAD_FAILED_HTTP"), tostring(code))
		end

		if body == "" then
			return nil, _("PLUGIN_MGR_ERR_DOWNLOAD_EMPTY")
		end

		if code == 200 then
			total = #body
		elseif not total then
			total = parse_content_range(headers["content-range"])
		end

		chunks[#chunks + 1] = body
		downloaded = downloaded + #body

		-- 按分块计算下载速度（含请求等待时间），EMA 平滑避免抖动
		local chunk_elapsed = love.timer.getTime() - chunk_t0

		if chunk_elapsed > 0.02 and #body > 0 then
			local chunk_speed = #body / chunk_elapsed

			speed_bps = speed_bps > 0 and (speed_bps * 0.7 + chunk_speed * 0.3) or chunk_speed

			if current_speed_bps <= 0 then
				current_speed_bps = chunk_speed
			end

			local target_size = math.floor(speed_bps * timeout_sec * DOWNLOAD_CHUNK_TARGET_RATIO / DOWNLOAD_CHUNK_MIN_SIZE) * DOWNLOAD_CHUNK_MIN_SIZE

			target_size = math.max(DOWNLOAD_CHUNK_MIN_SIZE, math.min(target_size, DOWNLOAD_CHUNK_MAX_SIZE))
			chunk_size = target_size
		end

		local percent = total and (downloaded * 100 / math.max(total, 1)) or 0

		self:_set_transfer(active_name, transfer_phase, downloaded, total or 0, current_speed_bps, percent, total == nil, task)

		if code == 200 then
			break
		end
	end

	if total and downloaded ~= total then
		return nil, _("PLUGIN_MGR_ERR_DOWNLOAD_INCOMPLETE")
	end

	return table.concat(chunks), nil
end

function PluginManagerView:_download_zip(item, task)
	local base = self:_select_store_base_url()

	if not base then
		return nil, _("PLUGIN_MGR_ERR_CANNOT_CHOOSE_STORE_SITE")
	end

	local filename = item.filename

	if not filename or filename == "" then
		return nil, _("PLUGIN_MGR_ERR_PLUGIN_NO_FILENAME")
	end

	local item_branch = item.branch or branch
	local platform = get_platform()
	local url = base .. "/download/" .. url_encode(filename) .. "?platform=" .. platform .. "&branch=" .. url_encode(item_branch)

	self._active_download_name = item.name or item.entry or filename

	return self:_download_url_chunked(url, {
		task = task,
		estimated_total = item.package_sizes and get_package_size(item.package_sizes, platform)
	})
end

function PluginManagerView:_collect_plugin_root_candidates(base_dir)
	local candidates = {}
	local visited = {}

	local function walk(dir, depth)
		if depth > 4 or visited[dir] then
			return
		end

		visited[dir] = true

		if FS.getInfo(dir .. "/config.lua", "file") then
			candidates[#candidates + 1] = dir
		end

		for _, name in ipairs(FS.getDirectoryItems(dir) or {}) do
			local child = dir .. "/" .. name

			if FS.getInfo(child, "directory") then
				walk(child, depth + 1)
			end
		end
	end

	walk(base_dir, 0)

	return candidates
end

function PluginManagerView:_install_plugin(item, is_update, task)
	if is_deprecated(item) then
		return false, _("PLUGIN_MGR_STATUS_DEPRECATED_BLOCKED")
	end

	local entry = item.entry

	self:_set_status(string.format(is_update and _("PLUGIN_MGR_STATUS_UPDATING_PLUGIN") or _("PLUGIN_MGR_STATUS_INSTALLING_PLUGIN"), item.name), 0)

	local zip_data, err = self:_download_zip(item, task)

	if not zip_data then
		return false, err
	end

	if (task and task.cancelled) or self._cancel_requested then
		return false, "cancelled"
	end

	local stage_root = "tmp/plugin_store_stage/" .. entry

	remove_dir_recursive("tmp/plugin_store_stage")
	FS.createDirectory("tmp")
	FS.createDirectory("tmp/plugin_store_stage")
	FS.createDirectory(stage_root)
	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_EXTRACTING_PLUGIN"), item.name or entry), 92)

	if task then
		task.progress = 92
	end

	local ok, unzip_err = zip.unzip_to_dir(zip_data, stage_root)

	if not ok then
		return false, unzip_err
	end

	-- 解压后定位插件根目录：优先 config.lua 里 entry 匹配的目录，其次目录名匹配 entry 的
	local candidates = self:_collect_plugin_root_candidates(stage_root)
	local selected_dir = nil

	for _, c in ipairs(candidates) do
		local cfg = plugin_paths.load_lua_table(c .. "/config.lua")
		local c_entry = cfg and utf8_util.sanitize(cfg.entry or "")

		if c_entry == entry or basename(c) == entry then
			selected_dir = c

			break
		end
	end

	if not selected_dir and #candidates == 1 then
		selected_dir = candidates[1]
	end

	if not selected_dir and FS.getInfo(stage_root .. "/" .. entry, "directory") then
		selected_dir = stage_root .. "/" .. entry
	end

	if not selected_dir then
		return false, _("PLUGIN_MGR_ERR_PACKAGE_STRUCTURE")
	end

	-- 安装目录名 = entry（插件唯一标识），不再回退到解压目录名
	local target_dir = plugin_paths.plugin_dir(entry)
	local local_plugin = nil
	local preserved_enabled = nil
	local preserved_local_config = nil

	if is_update then
		-- 记忆更新：应用时若该插件正在运行（文件已替换），无法安全热应用，直接重启
		self._pending.updated[entry] = true
		local_plugin = self.local_by_entry[entry]

		if local_plugin and local_plugin.config then
			preserved_enabled = local_plugin.config.enabled
		else
			local existing_cfg = plugin_paths.load_lua_table(plugin_paths.metadata_path(entry))

			if existing_cfg then
				preserved_enabled = existing_cfg.enabled
			end
		end

		local local_cfg_path = local_plugin and plugin_paths.plugin_config_path(local_plugin.config.entry) or plugin_paths.plugin_config_path(entry)

		if FS.getInfo(local_cfg_path, "file") then
			local local_cfg, read_err = plugin_paths.load_lua_table(local_cfg_path)

			if not local_cfg then
				return false, string.format(_("PLUGIN_MGR_ERR_READ_LOCAL_CONFIG_BEFORE_UPDATE"), local_cfg_path, tostring(read_err))
			end

			preserved_local_config = local_cfg
		end
	end

	remove_dir_recursive(target_dir)
	copy_dir_recursive(selected_dir, target_dir)

	if preserved_enabled ~= nil then
		local installed_cfg = plugin_paths.load_lua_table(plugin_paths.metadata_path(entry))

		if not installed_cfg then
			return false, string.format(_("PLUGIN_MGR_ERR_READ_CONFIG_AFTER_UPDATE"), target_dir)
		end

		installed_cfg.enabled = preserved_enabled

		local wok = storage:write_lua(plugin_paths.metadata_path(entry), installed_cfg)

		if not wok then
			return false, string.format(_("PLUGIN_MGR_ERR_WRITE_CONFIG_AFTER_UPDATE"), target_dir)
		end
	end

	if preserved_local_config then
		local installed_local_cfg_path = plugin_paths.plugin_config_path(entry)

		if FS.getInfo(installed_local_cfg_path, "file") then
			local remote_local_cfg, read_err = plugin_paths.load_lua_table(installed_local_cfg_path)

			if not remote_local_cfg then
				return false, string.format(_("PLUGIN_MGR_ERR_READ_REMOTE_LOCAL_CONFIG"), installed_local_cfg_path, tostring(read_err))
			end

			preserved_local_config = merge_plugin_config_with_defaults(preserved_local_config, remote_local_cfg)
		end

		local wok = storage:write_lua(installed_local_cfg_path, preserved_local_config)

		if not wok then
			return false, string.format(_("PLUGIN_MGR_ERR_WRITE_LOCAL_CONFIG"), installed_local_cfg_path)
		end
	else
		-- 本地不存在配置（或旧配置），为新版本配置记录默认配置数据
		ensure_default_config_recorded(plugin_paths.plugin_config_path(entry))
	end

	remove_dir_recursive("tmp/plugin_store_stage")

	local new_cfg = plugin_paths.load_lua_table(plugin_paths.metadata_path(entry))

	if new_cfg then
		new_cfg.last_used_at = os.time()

		storage:write_lua(plugin_paths.metadata_path(entry), new_cfg)
	end

	self:_refresh_local_view(string.format(is_update and _("PLUGIN_MGR_STATUS_PLUGIN_UPDATED") or _("PLUGIN_MGR_STATUS_PLUGIN_INSTALLED"), item.name or entry), entry)

	self._active_download_name = ""

	if task then
		task.progress = 100
	end

	return true, nil
end

function PluginManagerView:_apply_patch_to_dir(target_dir, patch_data)
	local tmp = "tmp/plugin_patch_apply"

	remove_dir_recursive(tmp)
	FS.createDirectory("tmp")
	FS.createDirectory(tmp)

	local ok, err = zip.unzip_to_dir(patch_data, tmp)

	if not ok then
		remove_dir_recursive(tmp)

		return false, err
	end

	-- 读取 patch manifest
	local patch_manifest_data = FS.read(tmp .. "/_patch_manifest.json")
	local deleted_files = {}

	if patch_manifest_data then
		local ok_m, manifest = pcall(json.decode, patch_manifest_data)

		if ok_m and type(manifest) == "table" and type(manifest.deleted) == "table" then
			deleted_files = manifest.deleted
		end
	end

	-- 覆盖变更文件（跳过 manifest 文件本身）
	local items = FS.getDirectoryItems(tmp) or {}

	for _, name in ipairs(items) do
		if name == "_patch_manifest.json" then
			goto continue
		end

		local src = tmp .. "/" .. name
		local info = FS.getInfo(src)

		if info then
			local dst = target_dir .. "/" .. name

			local function cp_dir(s, d)
				if not FS.getInfo(d, "directory") then
					FS.createDirectory(d)
				end

				local subs = FS.getDirectoryItems(s) or {}

				for _, sub in ipairs(subs) do
					local ss = s .. "/" .. sub
					local sd = d .. "/" .. sub
					local si = FS.getInfo(ss)

					if si then
						if si.type == "directory" then
							cp_dir(ss, sd)
						else
							local data = FS.read(ss)

							if data then
								FS.write(sd, data)
							end
						end
					end
				end
			end

			if info.type == "directory" then
				cp_dir(src, dst)
			else
				local data = FS.read(src)

				if data then
					FS.write(dst, data)
				end
			end
		end

		::continue::
	end

	-- 删除已删除的文件
	for _, del_path in ipairs(deleted_files) do
		remove_dir_recursive(target_dir .. "/" .. del_path)
	end

	remove_dir_recursive(tmp)

	return true, nil
end

function PluginManagerView:_download_patch(entry, platform, version, changed, deleted, target_branch, task)
	local base = self:_select_store_base_url()

	if not base then
		return nil, _("PLUGIN_MGR_ERR_CANNOT_CHOOSE_STORE_SITE")
	end

	self._active_download_name = entry

	local patch_data, err = self:_download_url_chunked(base .. "/download_patch", {
		task = task,
		method = "POST",
		headers = {
			["Content-Type"] = "application/json"
		},
		data = json.encode({
			entry = entry,
			version = version,
			platform = platform,
			branch = target_branch or branch,
			changed = changed,
			deleted = deleted
		})
	})

	if not patch_data then
		if err == "cancelled" then
			return nil, "cancelled"
		end

		return nil, string.format(_("PLUGIN_MGR_ERR_INCREMENTAL_REQUEST"), err)
	end

	return patch_data, nil
end

function PluginManagerView:_install_or_update_item(item, task)
	if task and task.cancelled then
		return false, "cancelled"
	end

	if is_deprecated(item) then
		return false, _("PLUGIN_MGR_STATUS_DEPRECATED_BLOCKED")
	end

	local local_plugin = self.local_by_entry[item.entry]
	local need_update = local_plugin and version_lt(local_plugin.config.version, item.version)

	if not need_update then
		return self:_install_plugin(item, false, task)
	end

	-- 尝试增量更新：现场计算本地文件哈希
	local entry = utf8_util.sanitize(item.entry or "")
	local target_dir = plugin_paths.plugin_dir(entry)

	if FS.getInfo(target_dir, "directory") then
		local local_cfg = plugin_paths.load_lua_table(plugin_paths.metadata_path(entry))
		local dir_info = self:_compute_dir_hashes(target_dir, function()
			coroutine.yield()
		end)
		local item_branch = item.branch or branch
		local hash_ok, hash_resp = self:_hash_check(entry, item.version or "", dir_info.hashes, get_platform(), "download", item_branch)

		if hash_ok and hash_resp and type(hash_resp.changed) == "table" then
			local changed = hash_resp.changed
			local deleted = hash_resp.deleted

			if #changed == 0 and #deleted == 0 then
				self:_set_status(string.format(_("PLUGIN_MGR_STATUS_PLUGIN_UP_TO_DATE"), item.name or item.entry), 100)

				return true, nil
			end

			local patch_data = self:_download_patch(entry, get_platform(), item.version or "", changed, deleted, item_branch, task)

			if task and task.cancelled then
				return false, "cancelled"
			end

			if patch_data then
				local _unused, local_cfg_saved = self:_preserve_local_config(entry)

				self:_set_status(string.format(_("PLUGIN_MGR_STATUS_APPLYING_DELTA"), item.name or item.entry), 90)

				if task then
					task.progress = 90
				end

				local ok_apply = self:_apply_patch_to_dir(target_dir, patch_data)

				if ok_apply then
					-- 记忆更新：应用时若该插件正在运行（文件已替换），直接重启
					self._pending.updated[entry] = true

					if local_cfg_saved then
						self:_restore_local_config(entry, local_cfg_saved)
					else
						-- 本地没有旧配置，为新版本配置记录默认配置数据
						ensure_default_config_recorded(plugin_paths.plugin_config_path(entry))
					end

					local installed_cfg = plugin_paths.load_lua_table(plugin_paths.metadata_path(entry))

					if installed_cfg then
						installed_cfg.enabled = local_plugin and local_plugin.config and local_plugin.config.enabled

						if installed_cfg.enabled == nil then
							installed_cfg.enabled = local_cfg and local_cfg.enabled
						end

						installed_cfg.last_used_at = os.time()

						storage:write_lua(target_dir .. "/config.lua", installed_cfg)
					end

					self:_refresh_local_view(string.format(_("PLUGIN_MGR_STATUS_DELTA_UPDATE_DONE"), item.name), entry)

					if task then
						task.progress = 100
					end

					return true, nil
				end
			end
		end
	end

	-- 回落全量更新
	return self:_install_plugin(item, true, task)
end

-- ─────────────────────────────────────────────
-- 下载任务队列（串行执行，服务器带宽低）
-- ─────────────────────────────────────────────
--- 查找某插件 entry 是否在下载队列中（未终态：排队/下载/取消中）
---@param entry string 插件 entry
---@return table|nil 任务对象
function PluginManagerView:_find_dl_task_by_entry(entry)
	if self._dl_running and self._dl_running.item.entry == entry then
		return self._dl_running
	end

	for _, t in ipairs(self._dl_queue) do
		if t.item.entry == entry and (t.state == "queued" or t.state == "running" or t.state == "cancelling") then
			return t
		end
	end

	return nil
end

--- 收集一个因本体版本不足被拒绝的插件。
--- 批量入口（如「全部更新」）会在同一帧内连续命中多个，先攒起来，
--- 由 _flush_min_version_blocked 合成单个弹窗绘制，避免后一个弹窗顶掉前一个。
---@param item table 商店条目
function PluginManagerView:_queue_min_version_blocked(item)
	if not self._min_version_blocked then
		self._min_version_blocked = {}
	end

	local list = self._min_version_blocked

	list[#list + 1] = item
end

--- 弹出「本体版本不足」汇总弹窗（KScrollList 承载，条目多时可滚动）
---@param items table 商店条目数组
function PluginManagerView:_show_min_version_blocked_dialog(items)
	self:_hide_pack_confirm()

	local rs = GGLabel.static.ref_h / REF_H
	local bw, bh = self.back.size.x, self.back.size.y
	local layer = KView:new(V.v(bw, bh))

	layer.colors.background = {0, 0, 0, 150}
	-- 遮罩与插件管理器主面板同轮廓：圆角矩形，避免直角外露
	layer.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, bw, bh, 20, 20}
	}

	self.back:add_child(layer)

	self._pack_confirm_layer = layer

	local pw = math.min(720, bw - 120)
	local header_h = 46
	local btn_h = 36
	local row_h = 44
	local row_gap = 6
	local list_w = pw - 32
	-- 列表高度随条目数增长，超过面板可用高度后交给 KScrollList 滚动
	local max_list_h = math.max(row_h, bh - 80 - header_h - btn_h - 26)
	local list_h = math.min(#items * (row_h + row_gap), max_list_h)
	local ph = header_h + list_h + 16 + btn_h + 10
	local panel = KView:new(V.v(pw, ph))

	panel.colors.background = {40, 29, 10, 250}
	panel.anchor = V.v(pw / 2, ph / 2)
	panel.pos = V.v(bw / 2, bh / 2)
	panel.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, pw, ph, 14, 14}
	}

	layer:add_child(panel)

	local title = PluginLabel:new(V.v(pw - 60, 30))

	title.font_name = "h"
	title.font_size = 15 * rs
	title.text_align = "left"
	title.vertical_align = "middle"
	title.colors.text = {242, 247, 252, 255}
	title.text = _("PLUGIN_MGR_MIN_VERSION_TITLE")
	title.fit_lines = 1
	title.fit_size = true
	title.pos = V.v(16, 8)

	panel:add_child(title)

	local list = KScrollList:new(V.v(list_w, list_h))

	enable_row_culling(list)

	list.pos = V.v(16, header_h)
	list.colors.scroller_background = {28, 40, 54, 200}
	list.colors.scroller_foreground = {68, 94, 121, 255}
	list.scroller_width = 10
	list.scroller_margin = 4
	list.scroll_amount = 60

	panel:add_child(list)

	-- 行高比卡片高一个 row_gap：add_row 按 size.y 顺序堆叠，多出来的部分就是行间距
	local card_w = list_w - list.scroller_width - 2 * list.scroller_margin

	for _i, item in ipairs(items) do
		local row = KView:new(V.v(card_w, row_h + row_gap))

		row.colors.background = {62, 48, 22, 220}
		row.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, card_w, row_h, 8, 8}
		}

		local lbl = PluginLabel:new(V.v(card_w - 24, row_h))

		lbl.font_name = "body"
		lbl.font_size = 12 * rs
		lbl.text_align = "left"
		lbl.vertical_align = "middle"
		-- 句子较长：固定一行，超宽时自动缩小字号，不截断插件名
		lbl.fit_lines = 1
		lbl.fit_size = true
		lbl.colors.text = {235, 220, 185, 255}
		lbl.text = string.format(_("PLUGIN_MGR_MIN_VERSION_BLOCKED"), utf8_util.sanitize(item.name or item.entry or "?"), utf8_util.sanitize(item.entry or "?"), utf8_util.sanitize(item.min_version or "?"))
		lbl.pos = V.v(12, 0)

		row:add_child(lbl)
		list:add_row(row)
	end

	local ok_btn = PluginActionButton:new(_("BUTTON_CONFIRM"), V.v(112, btn_h))

	ok_btn.pos = V.v(pw - 16 - 112, ph - btn_h - 8)
	ok_btn.on_press = function()
		self:_hide_pack_confirm()
	end

	panel:add_child(ok_btn)
end

--- 把本帧收集到的被拒插件合成一个弹窗（由 update 每帧调用）
function PluginManagerView:_flush_min_version_blocked()
	local items = self._min_version_blocked

	if not items then
		return
	end

	self._min_version_blocked = nil

	if #items > 0 then
		self:_show_min_version_blocked_dialog(items)
	end
end

--- 加入下载队列；同一 entry 已在队列/运行中时忽略
---@param item table 商店条目
---@param is_update boolean 是否更新（用于完成文案）
---@return table|nil 任务对象（重复入队返回 nil）
---@return string|nil 未入队原因（"min_version" 表示本体版本不足）
function PluginManagerView:_enqueue_download(item, is_update)
	if not item or not item.entry then
		return nil
	end

	if is_deprecated(item) then
		self:_set_status(_("PLUGIN_MGR_STATUS_DEPRECATED_BLOCKED"), 0)

		return nil, "deprecated"
	end

	if min_version_blocked(item) then
		-- 只收集不弹窗：批量入口同一帧会连续命中多个，交给 update 统一汇总
		self:_queue_min_version_blocked(item)

		return nil, "min_version"
	end

	local entry = item.entry

	if self._dl_running and self._dl_running.item.entry == entry then
		self:_set_status(string.format(_("PLUGIN_MGR_STATUS_PLUGIN_DOWNLOADING"), item.name or entry), 0)

		return nil
	end

	for _i, t in ipairs(self._dl_queue) do
		if t.item.entry == entry and (t.state == "queued" or t.state == "running") then
			self:_set_status(string.format(_("PLUGIN_MGR_STATUS_PLUGIN_IN_DL_QUEUE"), item.name or entry), 0)

			return nil
		end
	end

	self._dl_seq = self._dl_seq + 1

	local task = {
		id = self._dl_seq,
		item = item,
		is_update = is_update == true,
		state = "queued",
		progress = 0,
		transferred = 0,
		total = 0,
		phase = "",
		speed = 0,
		indeterminate = false,
		error = nil,
		cancelled = false,
		coro = nil
	}

	table.insert(self._dl_queue, task)
	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_ADDED_TO_DL_QUEUE"), item.name or entry, #self._dl_queue), 0)
	self:_refresh_header_buttons()
	self:_render_current_list()

	if self._dl_view_open then
		self._dl_view_dirty = true
	end

	return task
end

--- 启动一个任务（下载+安装协程）
function PluginManagerView:_start_dl_task(task)
	task.state = "running"
	task.coro = coroutine.create(function()
		local ok, err = self:_install_or_update_item(task.item, task)

		return {
			ok = ok,
			err = err,
			cancelled = task.cancelled
		}
	end)
	self._dl_running = task
end

--- 每帧驱动队列：推进运行中任务、启动下一个排队任务
function PluginManagerView:_update_dl_queue()
	if self._dl_running then
		local task = self._dl_running
		local ok, result = coroutine.resume(task.coro)

		if not ok then
			task.state = "failed"
			task.error = tostring(result)
			self._dl_running = nil
			self._dl_view_dirty = true

			log.error("download task failed: %s", tostring(result))
			self:_render_current_list()
		elseif coroutine.status(task.coro) == "dead" then
			if result and result.cancelled then
				task.state = "cancelled"
			elseif result and result.ok then
				task.state = "done"
			else
				task.state = "failed"
				task.error = result and result.err or "unknown"
			end

			self._dl_running = nil
			self._dl_view_dirty = true

			-- 任务终态：刷新主列表，恢复「安装/更新」按钮与状态
			self:_render_current_list()
		end
	end

	if not self._dl_running then
		for _, task in ipairs(self._dl_queue) do
			if task.state == "queued" then
				self:_start_dl_task(task)

				self._dl_view_dirty = true

				break
			end
		end
	end

	if self._dl_view_open then
		if self._dl_view_dirty then
			-- 结构变化（入队/终态/删除）：重建列表，并保持滚动位置
			self._dl_view_dirty = false

			self:_render_dl_task_view()
		elseif self._dl_running then
			-- 下载中：只刷新进度与状态文本，避免重建导致滚动位置丢失
			self:_update_dl_view_progress()
		end
	end
end

--- 取消任务（排队中直接取消；运行中标记取消，协程在下一个网络边界退出）
function PluginManagerView:_cancel_dl_task(task)
	if task.state == "queued" then
		task.state = "cancelled"

		self:_render_current_list()
	elseif task.state == "running" then
		task.cancelled = true
		task.state = "cancelling"
	end

	self:_refresh_header_buttons()

	if self._dl_view_open then
		self._dl_view_dirty = true
	end
end

--- 从队列移除终态任务
function PluginManagerView:_remove_dl_task(task)
	if task.state == "running" or task.state == "queued" or task.state == "cancelling" then
		return false
	end

	for i, t in ipairs(self._dl_queue) do
		if t == task then
			table.remove(self._dl_queue, i)

			break
		end
	end

	self:_refresh_header_buttons()

	if self._dl_view_open then
		self._dl_view_dirty = true
	end

	return true
end

--- 更新前把用户改过的插件配置读出来（路径由 entry 现算）
---@param entry string
---@return string 插件配置文件路径
---@return table|nil 读到的配置
function PluginManagerView:_preserve_local_config(entry)
	local local_cfg = nil
	local local_cfg_path = plugin_paths.plugin_config_path(entry)

	if FS.getInfo(local_cfg_path, "file") then
		local ok, cfg = pcall(FS.load, local_cfg_path)

		if ok and type(cfg()) == "table" then
			local_cfg = cfg()
		end
	end

	return local_cfg_path, local_cfg
end

--- 更新后把用户配置合并回去
---@param entry string
---@param local_cfg table|nil 更新前保留的配置
function PluginManagerView:_restore_local_config(entry, local_cfg)
	local path = plugin_paths.plugin_config_path(entry)

	if not local_cfg then
		return
	end

	-- 读取新安装的配置，将新增字段合并到用户保留的旧配置中
	local new_cfg = nil

	if FS.getInfo(path, "file") then
		local ok, chunk = pcall(FS.load, path)

		if ok and type(chunk) == "function" then
			local ok2, result = pcall(chunk)

			if ok2 and type(result) == "table" then
				new_cfg = result
			end
		end
	end

	if new_cfg then
		local_cfg = merge_plugin_config_with_defaults(local_cfg, new_cfg)
	end

	storage:write_lua(path, local_cfg)
end

function PluginManagerView:_update_all_plugins()
	self._cancel_requested = false

	if #self.local_plugins == 0 then
		self:_set_status(_("PLUGIN_MGR_STATUS_NO_LOCAL_PLUGINS"), 0)

		return true, nil
	end

	local need_remote_lookup = not next(self._remote_entry_cache)

	if not need_remote_lookup then
		for _, plugin_data in ipairs(self.local_plugins) do
			local entry = utf8_util.sanitize(plugin_data.config.entry)

			if entry ~= "" and not self._remote_entry_cache[entry] then
				need_remote_lookup = true

				break
			end
		end
	end

	if need_remote_lookup then
		local ok, err = self:_fetch_remote_entries_for_local()

		if not ok then
			return false, err
		end
	end

	self.remote_by_entry = self._remote_entry_cache

	local pending = {}

	for _, plugin_data in ipairs(self.local_plugins) do
		local remote = self.remote_by_entry[plugin_data.config.entry]

		if remote and not is_deprecated(remote) and version_lt(plugin_data.config.version, remote.version) then
			pending[#pending + 1] = {
				local_plugin = plugin_data,
				remote = remote
			}
		end
	end

	if #pending == 0 then
		self:_set_status(_("PLUGIN_MGR_STATUS_NO_UPDATABLE_PLUGINS"), 0)

		return true, nil
	end

	-- 全部加入下载队列（串行执行，不阻塞 UI）；本体版本不足的插件会被拒绝并汇总到弹窗
	local enqueued = 0
	local blocked_n = 0

	for _, row in ipairs(pending) do
		local _task, reason = self:_enqueue_download(row.remote, true)

		if _task then
			enqueued = enqueued + 1
		elseif reason == "min_version" then
			blocked_n = blocked_n + 1
		end
	end

	local status = string.format(_("PLUGIN_MGR_STATUS_ADDED_TO_UPDATE_QUEUE"), enqueued)

	if blocked_n > 0 then
		status = status .. _("PLUGIN_MGR_SEP_COMMA") .. string.format(_("PLUGIN_MGR_SYNC_PART_BLOCKED"), blocked_n)
	end

	self:_set_status(status, 0)

	return true, nil
end

function PluginManagerView:_start_task(name, fn)
	if self._active_task then
		return
	end

	self._cancel_requested = false
	self._task_result = nil

	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_PROCESSING"), name), 0)
	self.task_dialog:order_to_front()

	self.task_dialog.hidden = false
	self._active_task = coroutine.create(function()
		local ok, err = fn()

		return {
			ok = ok,
			err = err
		}
	end)

	self:_refresh_header_buttons()
end

function PluginManagerView:_render_local_list()
	self.plugin_list:clear_rows()

	local card_opts = {}
	local global_disabled = not self.global_toggle.value
	local platform = get_platform()
	local category_option = CATEGORY_OPTIONS[self.category_idx]
	local filter_option = LOCAL_FILTER_OPTIONS[self.local_filter_idx]
	local query = self._search_query:lower()

	for _i, plugin_data in ipairs(self.local_plugins) do
		local cfg = plugin_data.config
		local plugin_category = cfg.category

		-- 搜索过滤（本地即时）
		if query ~= "" then
			local hit = cfg.name:lower():find(query, 1, true) or cfg.desc:lower():find(query, 1, true) or cfg.by:lower():find(query, 1, true) or cfg.entry:lower():find(query, 1, true)

			if not hit then
				goto continue
			end
		end

		-- 按 config.lua 的 enabled 过滤，和插件管理器总开关无关
		if (filter_option.value == "enabled" and not cfg.enabled) or (filter_option.value == "disabled" and cfg.enabled) then
			goto continue
		end

		-- 过滤分类
		if (category_option.value == "all" or category_option.value == plugin_category) and (not self._my_plugins_only or cfg.by == self._developer_config.account) then
			local remote = self.remote_by_entry[plugin_data.config.entry]
			local package_size = remote and remote.package_sizes and get_package_size(remote.package_sizes, platform)
			local status = ""
			local local_ahead = self:_is_local_ahead(plugin_data)
			local own = self:_is_own_plugin(cfg)
			local missing = self._remote_lookup_done and not remote and not own
			local is_dev = (cfg.branch or "master") == "dev"
			local release_tag = ""

			if is_dev and cfg.release_version and cfg.release_version ~= "" then
				release_tag = string.format(_("PLUGIN_MGR_DEV_RELEASE_VERSION"), utf8_util.sanitize(cfg.release_version))
			end

			if is_deprecated(remote) then
				status = _("PLUGIN_MGR_STATUS_DEPRECATED_LOCAL")
			elseif remote and version_lt(cfg.version, remote.version) then
				status = string.format(_("PLUGIN_MGR_STATUS_UPDATE_AVAILABLE"), utf8_util.sanitize(cfg.version), utf8_util.sanitize(remote.version))
			elseif local_ahead then
				-- 本地版本高于远端：作者本地的改动尚未上传到商店
				status = _("PLUGIN_MGR_STATUS_LOCAL_AHEAD")
			elseif remote then
				status = _("PLUGIN_MGR_STATUS_UP_TO_DATE")
			elseif missing then
				status = _("PLUGIN_MGR_STATUS_MAYBE_DELISTED")
			else
				status = self._remote_lookup_done and _("PLUGIN_MGR_STATUS_REMOTE_NOT_FOUND") or _("PLUGIN_MGR_STATUS_REMOTE_NOT_QUERIED")
			end

			local actions = {}

			if self._developer_mode and cfg.by == self._developer_config.account then
				actions[#actions + 1] = {
					text = _("PLUGIN_MGR_BTN_UPLOAD"),
					on_press = function()
						self:_handle_upload_plugin(plugin_data)
					end
				}
			end

			-- 作者自己的插件：本地视图不提供删除入口，防止误删
			local is_own = self._developer_mode and cfg and cfg.by == self._developer_config.account

			if not is_own then
				actions[#actions + 1] = {
					text = _("PLUGIN_MGR_BTN_DELETE"),
					on_press = function()
						self:_confirm_delete_plugin(plugin_data.config.entry, plugin_data.config.name)
					end
				}
			end

			if (is_deprecated(remote) or missing) and cfg.enabled then
				actions[#actions + 1] = {
					text = _("PLUGIN_MGR_BTN_DISABLE"),
					on_press = function()
						cfg.enabled = false
						self._unsaved_changes = self:_check_unsaved()

						self:_render_current_list()
						-- 一键禁用：立即落盘；能热卸载就热卸载，否则按既有逻辑重启。
						self:apply()
					end
				}
			end

			if remote and not is_deprecated(remote) and version_lt(cfg.version, remote.version) then
				local dl_task = self:_find_dl_task_by_entry(remote.entry)

				actions[#actions + 1] = {
					primary = true,
					text = dl_task and _("PLUGIN_MGR_BTN_UPDATING") or _("UPDATE_POPUP"),
					on_press = function()
						self:_enqueue_download(remote, true)
					end
				}
			end

			card_opts[#card_opts + 1] = {
				plugin_data = plugin_data,
				cover_key = "local:" .. cfg.entry .. ":" .. utf8_util.sanitize(cfg.version),
				cover_entry = cfg.entry,
				cover_url = (not remote or remote.has_cover) and self:_cover_url(cfg.entry) or nil,
				cover_version = remote and remote.version,
				cover_disk_only = not remote,
				title = cfg.name,
				version = "v" .. utf8_util.sanitize(cfg.version),
				package_size = package_size and format_bytes(package_size) or nil,
				meta = utf8_util.sanitize(cfg.by) .. release_tag,
				category = CATEGORIES_BY_VALUE[cfg.category] or CATEGORIES_BY_VALUE.other,
				desc = cfg.desc,
				status = status,
				show_toggle = true,
				enabled = cfg.enabled,
				bg_color = (is_deprecated(remote) or missing) and DEPRECATED_BG or (is_dev and DEV_BG or (local_ahead and LOCAL_AHEAD_BG or nil)),
				hover_bg_color = (is_deprecated(remote) or missing) and DEPRECATED_HOVER_BG or (is_dev and DEV_HOVER_BG or (local_ahead and LOCAL_AHEAD_HOVER_BG or nil)),
				on_toggle = function(v)
					cfg.enabled = v

					if v then
						cfg.last_used_at = os.time()
					end

					self._unsaved_changes = self:_check_unsaved()

					self:_refresh_apply_buttons()

					if self.local_filter_idx ~= 1 then
						self:_render_current_list()
					end
				end,
				manager = self,
				actions = actions,
				on_open = function()
					self:_show_local_plugin_detail(plugin_data)
				end,
				master_off = global_disabled,
				_sw = self._sw,
				_sh = self._sh,
				_controller = self._controller
			}
		end

		::continue::
	end

	add_card_grid(self, card_opts, self._show_covers)

	if category_option.value == "all" and filter_option.value == "all" and not self._my_plugins_only then
		card_opts = {}

		local entries = {}

		for entry in pairs(self._broken_entries) do
			if entry:lower():find(query, 1, true) then
				entries[#entries + 1] = entry
			end
		end

		table.sort(entries)

		for _index, entry in ipairs(entries) do
			card_opts[#card_opts + 1] = {
				title = entry,
				desc = _("LAUNCHER_PLUGIN_INVALID"),
				accent_state = "off",
				bg_color = DEPRECATED_BG,
				hover_bg_color = DEPRECATED_HOVER_BG,
				actions = {{
					text = _("PLUGIN_MGR_BTN_DELETE"),
					on_press = function()
						self:_confirm_delete_plugin(entry, entry)
					end
				}}
			}
		end

		add_card_grid(self, card_opts, self._show_covers)
	end
end

function PluginManagerView:_render_store_list()
	self.plugin_list:clear_rows()

	local card_opts = {}
	local platform = get_platform()

	for _i, item in ipairs(self.store_items) do
		local local_plugin = self.local_by_entry[item.entry]

		-- 只看未安装：本地再过滤一次（防本页请求后刚安装的条目残留）
		if self._uninstalled_only and local_plugin then
			goto continue
		end

		local installed = local_plugin ~= nil
		local own_installed = installed and self:_is_own_plugin(item)
		local deprecated = is_deprecated(item)
		local is_dev = item.branch == "dev"
		local needs_update = installed and not deprecated and version_lt(local_plugin.config.version, item.version)
		local local_ahead = installed and not deprecated and not needs_update and version_lt(item.version, local_plugin.config.version)
		local dl_task = self:_find_dl_task_by_entry(item.entry)
		local status

		if deprecated then
			status = _("PLUGIN_MGR_STATUS_DEPRECATED")
		elseif dl_task then
			if dl_task.state == "running" or dl_task.state == "cancelling" then
				status = _("PLUGIN_MGR_STATUS_DOWNLOADING_ELLIPSIS")
			else
				status = _("PLUGIN_MGR_STATUS_ADDED_TO_DL_QUEUE_SHORT")
			end
		else
			status = ""
		end

		local action_text = _("PLUGIN_MGR_BTN_DOWNLOAD")

		if own_installed then
			action_text = _("PLUGIN_MGR_BTN_OWN_PLUGIN")
		elseif deprecated then
			action_text = _("PLUGIN_MGR_BTN_UNAVAILABLE")
		elseif local_ahead then
			action_text = _("PLUGIN_MGR_BTN_LOCAL_AHEAD")
		elseif installed then
			action_text = needs_update and _("UPDATE_POPUP") or _("PLUGIN_MGR_BTN_REINSTALL")
		end

		local actions = {{
			text = action_text,
			hint = string.format(_("PLUGIN_MGR_META_DOWNLOADS"), tostring(item.downloads or 0)),
			enabled = not own_installed and not deprecated and not local_ahead and not dl_task,
			on_press = function()
				self:_enqueue_download(item, needs_update)
			end
		}}
		local release_version = item.release_version

		if (not release_version or release_version == "") and local_plugin and local_plugin.config then
			release_version = local_plugin.config.release_version
		end

		local release_tag = ""

		if is_dev and release_version and release_version ~= "" then
			release_tag = string.format(_("PLUGIN_MGR_DEV_RELEASE_VERSION"), utf8_util.sanitize(release_version))
		end

		local package_size = item.package_sizes and get_package_size(item.package_sizes, platform)
		local row_opts = {
			title = item.name or item.entry,
			cover_url = item.has_cover and self:_cover_url(item.entry) or nil,
			cover_version = item.version,
			version = "v" .. utf8_util.sanitize(item.version),
			package_size = package_size and format_bytes(package_size) or nil,
			meta = utf8_util.sanitize(item.by) .. release_tag,
			category = CATEGORIES_BY_VALUE[item.category] or CATEGORIES_BY_VALUE.other,
			desc = item.desc or "",
			status = status,
			show_toggle = false,
			bg_color = deprecated and DEPRECATED_BG or (is_dev and DEV_BG or nil),
			hover_bg_color = deprecated and DEPRECATED_HOVER_BG or (is_dev and DEV_HOVER_BG or nil),
			actions = actions,
			store_footer = true,
			on_open = function()
				self:_show_store_plugin_detail(item)
			end
		}

		card_opts[#card_opts + 1] = row_opts

		::continue::
	end

	add_card_grid(self, card_opts, self._show_covers)
end

function PluginManagerView:_render_current_list()
	self:_set_status(self._status_text)

	-- 渲染前后保存/恢复滚动位置，避免重绘列表（如安装/更新完成后）把视野弹回顶部
	local plugin_list = self.plugin_list
	local saved_scroll = plugin_list and plugin_list.scroll_origin_y or 0

	if self.mode == "store" then
		if self.scope == "packs" then
			self:_render_store_packs_list()
		else
			self:_render_store_list()
		end
	elseif self.scope == "packs" then
		self:_render_local_groups_list()
	else
		self:_render_local_list()
	end

	if plugin_list then
		local max_scroll = -(plugin_list._bottom_y - plugin_list.size.y)

		plugin_list.scroll_origin_y = km.clamp(max_scroll, 0, saved_scroll)
		self._next_card_row = 1
	end

	self:_sanitize_view_texts(self.back)
	self:_refresh_header_buttons()
end

function PluginManagerView:_sanitize_view_texts(view)
	if not view then
		return
	end

	if type(view.text) == "string" then
		view.text = utf8_util.sanitize(view.text)
	end

	if type(view._text) == "string" then
		view._text = utf8_util.sanitize(view._text)
	end

	local children = view.children

	if type(children) == "table" then
		for _, child in pairs(children) do
			self:_sanitize_view_texts(child)
		end
	end
end

function PluginManagerView:show()
	self._unsaved_changes = false
	self._cancel_requested = false
	-- 每次打开都清空修改记忆，避免上次会话残留污染
	self._pending = {
		plugins = {},
		deleted = {},
		updated = {}
	}

	-- 从磁盘读取初始状态，但仅在此处（后续 _reload_local_plugins 不会覆盖用户未保存的修改）
	self:_reload_local_plugins()

	local cfg = plugin_paths.load_main_config()
	local saved_cb = self.global_toggle.on_change

	self.global_toggle.on_change = nil

	self.global_toggle:set_value(cfg.enabled)

	self.global_toggle.on_change = saved_cb

	-- 本地分组：从磁盘读取（只刷新分组数据，不覆盖未保存的插件开关）
	self:_reload_local_packs()
	self:_capture_state()
	self:_render_current_list()

	self.task_dialog.hidden = true
	self._sort_panel.hidden = true
	self._local_filter_panel.hidden = true

	self:_set_status("", 0)
	self:order_to_front()

	self.hidden = false

	self._controller:focus_view(nil)
end

function PluginManagerView:has_secondary_view()
	if not self.task_dialog.hidden then
		return true
	end

	if not self._sort_panel.hidden or not self._local_filter_panel.hidden then
		return true
	end

	if self._confirm_dialog and not self._confirm_dialog.hidden then
		return true
	end

	if self._dl_view_open then
		return true
	end

	if self._pack_confirm_layer and not self._pack_confirm_layer.hidden then
		return true
	end

	if self._group_editor_layer and not self._group_editor_layer.hidden then
		return true
	end

	for i = #self.children, 1, -1 do
		local child = self.children[i]

		if child ~= self.back and not child.hidden then
			return true
		end
	end

	return false
end

function PluginManagerView:keypressed(key, isrepeat)
	local window = self._controller
	local root = window

	for i = #self.children, 1, -1 do
		local child = self.children[i]

		if child ~= self.back and not child.hidden then
			root = child

			break
		end
	end

	if key == "escape" and not window.responder then
		if self._confirm_dialog.hidden == false then
			self._confirm_dialog.hidden = true
		elseif not self._sort_panel.hidden then
			self._sort_panel.hidden = true
		elseif not self._local_filter_panel.hidden then
			self._local_filter_panel.hidden = true
		elseif root == self._dl_view then
			self:_toggle_dl_view()
		elseif root == self._pack_confirm_layer then
			self:_hide_pack_confirm()
		elseif root == self._group_editor_layer then
			self:_hide_group_editor()
		elseif root ~= window and root.hide then
			root:hide()
		else
			self:hide()
		end

		window:focus_view(nil)
	elseif not window:keypressed(key, isrepeat) and not window.responder and (key == "tab" or key == "up" or key == "down" or key == "left" or key == "right") then
		if not self._confirm_dialog.hidden then
			root = self._confirm_dialog
		end

		if root == window then
			self:_build_pending_card_rows(math.huge)
		end

		local view = window:find_next_focus(root, window.focused, key, love.keyboard.isDown("lshift", "rshift"))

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

--- 归还输入焦点（关闭管理器/弹确认框时调用，否则 window.responder 会一直拦截快捷键）
function PluginManagerView:_blur_inputs()
	self.search_box:set_focused(false)
	self.search_box:set_text("")
	self:_blur_group_inputs()
end

function PluginManagerView:_cancel_cover_load()
	self._cancel_requested = true

	if self._cover_request then
		coroutine.resume(self._cover_request)

		self._cover_request = nil
	end
end

function PluginManagerView:destroy()
	self:_cancel_cover_load()

	for key, image in pairs(self._cover_cache) do
		if image then
			image:release()
		end

		self._cover_cache[key] = nil
	end

	PluginManagerView.super.destroy(self)
end

function PluginManagerView:close()
	self:_cancel_cover_load()
	self:_blur_inputs()
	self:_hide_group_editor()
	self:_hide_pack_confirm()

	if self._dl_view_open then
		self:_toggle_dl_view()
	end

	for i = #self.children, 1, -1 do
		local child = self.children[i]

		if child ~= self.back and child ~= self._dl_view then
			self:remove_child(child)
			child:destroy()
		end
	end

	self:_reset_cover_prompt()

	self._confirm_dialog.hidden = true

	self:_clear_pending_changes()
	self._controller:set_responder(nil)
	self._controller:focus_view(nil)

	self.hidden = true

	self.on_closed()
end

function PluginManagerView:hide()
	if self:task_running() then
		self:_set_status(_("PLUGIN_MGR_STATUS_TASK_IN_PROGRESS"), 0)
	elseif self:_has_pending_changes() then
		self:_blur_group_inputs()

		self._confirm_hint.text = _(self:_needs_restart() and "PLUGIN_MGR_CONFIRM_RESTART_HINT" or "PLUGIN_MGR_CONFIRM_UNSAVED_HINT")
		self._confirm_dialog.hidden = false

		self._confirm_dialog:order_to_front()
	elseif self._restart_required or self:_needs_restart() then
		self.on_restart()
	else
		self:close()
	end
end

local function decode_cover(data, max_size)
	if data:sub(9, 12) == "WEBP" and has_webp then
		local width, height = ffi.new("int[1]"), ffi.new("int[1]")

		if webp.WebPGetInfo(data, #data, width, height) == 1 and width[0] <= max_size and height[0] <= max_size then
			local size = width[0] * height[0] * 4
			local rgba = ffi.new("uint8_t[?]", size)

			if webp.WebPDecodeRGBAInto(data, #data, rgba, size, width[0] * 4) ~= nil then
				return love.image.newImageData(width[0], height[0], "rgba8", ffi.string(rgba, size))
			end
		end
	else
		local ok, decoded = pcall(love.image.newImageData, love.data.newByteData(data))

		if ok and decoded:getWidth() <= max_size and decoded:getHeight() <= max_size then
			return decoded
		end
	end
end

function PluginManagerView:_cover_url(entry, pack, site)
	local base = (site or self.params.update_last_site or self._selected_site or STORE_BACKUP_SITES[1]):gsub("/+$", "")

	return base .. (pack and "/packs/" or "/plugins/") .. url_encode(entry) .. "/cover?size=thumb&v=3"
end

function PluginManagerView:_cache_cover(key, image_data)
	self._cover_cache[key] = false

	if image_data then
		local image = G.newImage(image_data)
		local w, h = image:getDimensions()
		local scale = math.min(1, 320 / w, 180 / h)

		if scale < 1 then
			local thumbnail = G.newCanvas(math.max(1, math.floor(w * scale)), math.max(1, math.floor(h * scale)))

			G.push("all")
			G.setCanvas(thumbnail)
			G.origin()
			G.setBlendMode("replace")
			G.setColor(1, 1, 1)
			G.draw(image, 0, 0, 0, scale)
			G.pop()
			image:release()

			image = thumbnail
		end

		self._cover_cache[key] = image
	end
end

local function cover_filename(url)
	return love.data.encode("string", "hex", love.data.hash("sha256", url)) .. ".cover"
end

local function read_cover_record(filename)
	local path = COVER_CACHE_DIR .. "/" .. filename
	local info = FS.getInfo(path, "file")

	if info and info.size <= COVER_MAX_BODY + 2 * COVER_MAX_HEADER + 80 then
		local record = FS.read(path)

		if record then
			local revision, size, etag, modified, body = record:match("^([0-9a-f]+)\n(%d+)\n([^\r\n]*)\n([^\r\n]*)\n(.+)$")

			if size and #body == tonumber(size) and #body <= COVER_MAX_BODY and #etag <= COVER_MAX_HEADER and #modified <= COVER_MAX_HEADER then
				local image = decode_cover(body, 320)

				if image then
					FS.write(path .. ".use", "1")

					return {
						image = image,
						body = body,
						revision = revision,
						validated_at = info.modtime,
						etag = etag,
						last_modified = modified
					}
				end
			end
		end
	end
end

local function write_cover_record(filename, revision, body, headers)
	local etag = tostring(headers["etag"] or ""):sub(1, COVER_MAX_HEADER):match("^[^\r\n]*$") or ""
	local modified = tostring(headers["last-modified"] or ""):sub(1, COVER_MAX_HEADER):match("^[^\r\n]*$") or ""
	local path = COVER_CACHE_DIR .. "/" .. filename

	if not FS.createDirectory(COVER_CACHE_DIR) or not FS.write(path, table.concat({revision, tostring(#body), etag, modified, body}, "\n")) then
		return
	end

	FS.write(path .. ".use", "1")

	local bytes = 0
	local files = {}

	for _, name in ipairs(FS.getDirectoryItems(COVER_CACHE_DIR)) do
		if #name == #filename and name:match("^[0-9a-f]+%.cover$") then
			local entry_path = COVER_CACHE_DIR .. "/" .. name
			local info = FS.getInfo(entry_path, "file")

			if info then
				bytes = bytes + info.size + 1

				if name ~= filename then
					files[#files + 1] = {
						path = entry_path,
						size = info.size + 1,
						written = info.modtime
					}
				end
			end
		end
	end

	if bytes <= COVER_CACHE_LIMIT then
		return
	end

	for _, file in ipairs(files) do
		local access = FS.getInfo(file.path .. ".use", "file")

		file.used = access and access.modtime or file.written
	end

	table.sort(files, function(a, b)
		return a.used < b.used or a.used == b.used and a.path < b.path
	end)

	for _, file in ipairs(files) do
		if FS.remove(file.path) then
			FS.remove(file.path .. ".use")

			bytes = bytes - file.size

			if bytes <= COVER_CACHE_LIMIT then
				break
			end
		end
	end
end

function PluginManagerView:_load_remote_cover(opts)
	if self._cancel_requested then
		return
	end

	local key = opts.cover_remote_key
	local filename = cover_filename(opts.cover_url)
	local cached = read_cover_record(filename)

	if opts.cover_disk_only then
		for _, site in ipairs(STORE_BACKUP_SITES) do
			if cached then
				break
			end

			local url = self:_cover_url(opts.cover_entry, false, site)

			if url ~= opts.cover_url then
				cached = read_cover_record(cover_filename(url))
			end
		end

		self:_cache_cover(key, cached and cached.image)

		return
	end

	local revision = love.data.encode("string", "hex", love.data.hash("sha256", key))
	local image_data = cached and cached.image
	local request_headers = {}

	if cached then
		if cached.revision == revision and os.time() - cached.validated_at < COVER_CACHE_TTL then
			self:_cache_cover(key, image_data)

			return
		end

		request_headers["If-None-Match"] = cached.etag ~= "" and cached.etag or nil
		request_headers["If-Modified-Since"] = cached.last_modified ~= "" and cached.last_modified or nil
	end

	local response = self:_request(opts.cover_url, {
		method = "GET",
		headers = request_headers
	}, 4)

	if self._cancel_requested then
		return
	end

	local code = response and tonumber(response.code)

	if code == 304 and cached then
		local headers = normalize_headers(response.headers)

		headers.etag = headers.etag or cached.etag
		headers["last-modified"] = headers["last-modified"] or cached.last_modified

		write_cover_record(filename, revision, cached.body, headers)
	elseif code == 200 and #response.body <= COVER_MAX_BODY then
		local fresh = decode_cover(response.body, 320)

		if fresh then
			image_data = fresh

			write_cover_record(filename, revision, response.body, normalize_headers(response.headers))
		end
	end

	self:_cache_cover(key, image_data)
end

function PluginManagerView:_update_covers()
	if self._cover_request then
		local ok, err = coroutine.resume(self._cover_request)

		if not ok then
			log.warning("plugin cover request failed: %s", tostring(err))
		end

		if not ok or coroutine.status(self._cover_request) == "dead" then
			self._cover_request = nil
		end

		return
	end

	if self:task_running() then
		return
	end

	local list = self.plugin_list
	local top = -list.scroll_origin_y
	local bottom = top + list.size.y

	for _, row in ipairs(list.children) do
		local y = row.pos.y

		if y >= bottom then
			break
		end

		if row.cover_h and row.cover_h > 0 and y + row.cover_h > top then
			for _, card in ipairs(row.children) do
				local opts = card.opts
				local key, remote_key = opts.cover_key, opts.cover_remote_key
				local local_image = self._cover_cache[key]

				if key and local_image == nil then
					local directory = plugin_paths.plugin_dir(opts.cover_entry)
					local image_data

					for _, name in ipairs(FS.getDirectoryItems(directory)) do
						if name:lower():match("^cover%.") then
							local path = directory .. "/" .. name
							local info = FS.getInfo(path, "file")

							if info and info.size <= 8 * 1024 * 1024 then
								local data = FS.read(path)

								if data then
									image_data = decode_cover(data, 4096)
								end

								if image_data then
									break
								end
							end
						end
					end

					self:_cache_cover(key, image_data)

					return
				end

				if not local_image and remote_key and self._cover_cache[remote_key] == nil then
					self._cover_request = coroutine.create(function()
						self:_load_remote_cover(opts)
					end)

					return
				end
			end
		end
	end
end

function PluginManagerView:_build_pending_card_rows(max_rows)
	local rows = self.plugin_list.children

	while self._next_card_row <= #rows and max_rows > 0 do
		local row = rows[self._next_card_row]

		self._next_card_row = self._next_card_row + 1

		if row.load_cards then
			row:load_cards()

			max_rows = max_rows - 1
		end
	end
end

function PluginManagerView:update(dt)
	if self.hidden then
		return
	end

	local scroll_y = self.plugin_list.scroll_origin_y

	PluginManagerView.super.update(self, dt)
	self:_build_pending_card_rows(1)
	-- 本帧被拒的插件统一汇总成一个弹窗（批量入口会在同一帧连续命中多个）
	self:_flush_min_version_blocked()
	self:_render_progress()
	self:_update_dl_queue()

	if self._cover_request or self.plugin_list.scroll_origin_y == scroll_y then
		self:_update_covers()
	end

	if not self._active_task then
		if self._cover_yes_btn.hidden and self._cover_no_btn.hidden then
			self.task_dialog.hidden = true
		end

		return
	end

	local ok, result = coroutine.resume(self._active_task)

	if not ok then
		self._active_task = nil
		self._pack_op_entry = nil
		self.task_dialog.hidden = true

		self:_set_status(string.format(_("PLUGIN_MGR_ERR_OPERATION_FAILED"), tostring(result)), 0)
		log.error("plugin manager task failed: %s", tostring(result))
		self:_render_current_list()
		self:_refresh_header_buttons()

		return
	end

	if coroutine.status(self._active_task) == "dead" then
		self._active_task = nil
		self._pack_op_entry = nil
		self.task_dialog.hidden = true
		self._task_result = result

		if result and result.ok then
			if self._cancel_requested then
				self:_set_status(_("PLUGIN_MGR_STATUS_OPERATION_ABORTED"), 0)
			end
		else
			self:_set_status(string.format(_("PLUGIN_MGR_ERR_OPERATION_FAILED"), tostring(result and result.err or "unknown")), 0)
		end

		self._cancel_requested = false

		-- 任务终态：重绘列表，恢复任务期间被禁用的行内动作按钮
		self:_render_current_list()
		self:_refresh_header_buttons()
	end
end

function PluginManagerView:_reset_cover_prompt()
	self._upload_pending_data = nil
	self._upload_pending_cover = nil
	self._upload_pending_convert_master = false
	self._cover_yes_btn.hidden = true
	self._cover_no_btn.hidden = true
	self._confirm_cancel_btn.hidden = true
	self.task_cancel_btn.hidden = false

	self._cover_yes_btn:set_text(_("PLUGIN_MGR_BTN_UPLOAD_COVER"))
	self._cover_no_btn:set_text(_("PLUGIN_MGR_BTN_SKIP_COVER"))
end

function PluginManagerView:_show_local_plugin_detail(plugin_data)
	-- 读取本地 README.md
	local readme_path = plugin_paths.plugin_dir(plugin_data.config.entry) .. "/README.md"
	local content = nil
	local fallback = plugin_data.config.desc

	if FS.getInfo(readme_path, "file") then
		content = FS.read(readme_path) or nil
	end

	if not content or content == "" then
		content = nil
	end

	local detail = markdown_view:new(self._sw, self._sh, plugin_data.config.name, content, fallback, self._controller.launcher_wide_layout)

	self:add_child(detail)
	detail:show()
end

function PluginManagerView:_show_store_plugin_detail(item)
	-- 网络获取商店插件的 README
	self:_start_task(_("PLUGIN_MGR_TASK_FETCH_PLUGIN_DETAILS"), function()
		local base = self:_select_store_base_url()

		if not base then
			return false, _("PLUGIN_MGR_ERR_CANNOT_CHOOSE_STORE_SITE")
		end

		local entry = utf8_util.sanitize(item.entry or "")

		if entry == "" then
			return false, _("PLUGIN_MGR_ERR_PLUGIN_NO_ENTRY")
		end

		local item_branch = item.branch or branch
		local url = base .. "/" .. url_encode(entry) .. "/readme?branch=" .. url_encode(item_branch)

		self:_set_status(string.format(_("PLUGIN_MGR_STATUS_FETCHING_DETAILS"), item.name or item.entry), 50)

		local resp, err = self:_request(url, {
			method = "GET"
		}, 20)

		if err then
			return false, string.format(_("PLUGIN_MGR_ERR_FETCH_DETAILS"), err)
		end

		if tonumber(resp.code) ~= 200 then
			-- 可能没有 README，使用 item.desc 作为备选
			self:_set_status(_("PLUGIN_MGR_STATUS_NO_README"), 100)

			local detail = markdown_view:new(self._sw, self._sh, item.name or item.entry, nil, item.desc or _("PLUGIN_MGR_NO_DESCRIPTION"), self._controller.launcher_wide_layout)

			self:add_child(detail)
			detail:show()

			return true, nil
		end

		local content = resp.body or ""

		if content == "" then
			content = nil
		end

		self:_set_status(_("PLUGIN_MGR_STATUS_DETAILS_FETCHED"), 100)

		local detail = markdown_view:new(self._sw, self._sh, item.name or item.entry, content, item.desc or _("PLUGIN_MGR_NO_DESCRIPTION"), self._controller.launcher_wide_layout)

		self:add_child(detail)
		detail:show()

		return true, nil
	end)
end

function PluginManagerView:_handle_upload_plugin(plugin_data)
	local is_dev = (plugin_data.config.branch or "master") == "dev"
	local cover_name = nil
	local items = FS.getDirectoryItems(plugin_paths.plugin_dir(plugin_data.config.entry)) or {}

	for _, name in ipairs(items) do
		if name:lower():match("^cover%.") then
			cover_name = name

			break
		end
	end

	self._upload_pending_data = plugin_data
	self._upload_pending_cover = cover_name
	-- dev 插件默认走「转为 master 并上传」，用户也可选择继续以 dev 上传
	self._upload_pending_convert_master = is_dev
	self.task_dialog.hidden = false
	self.task_cancel_btn.hidden = true
	self._confirm_cancel_btn.hidden = false
	self.progress_fill.shape.args[4] = 0
	self.progress_fill.size = V.v(0, self.progress_fill.size.y)

	if is_dev then
		self.task_title_lbl.text = _("PLUGIN_MGR_TASK_UPLOAD_PLUGIN")
		self.task_status_lbl.text = string.format(_("PLUGIN_MGR_CONFIRM_UPLOAD_DEV"), utf8_util.sanitize(plugin_data.config.name))

		self._cover_yes_btn:set_text(_("PLUGIN_MGR_BTN_UPLOAD_AS_MASTER"))

		self._cover_yes_btn.hidden = false

		self._cover_no_btn:set_text(_("PLUGIN_MGR_BTN_UPLOAD_AS_DEV"))

		self._cover_no_btn.hidden = false
	elseif cover_name then
		self.task_title_lbl.text = _("PLUGIN_MGR_TASK_UPLOAD_PLUGIN")
		self.task_status_lbl.text = string.format(_("PLUGIN_MGR_CONFIRM_COVER_FOUND"), utf8_util.sanitize(cover_name))

		self._cover_yes_btn:set_text(_("PLUGIN_MGR_BTN_UPLOAD_COVER"))

		self._cover_yes_btn.hidden = false

		self._cover_no_btn:set_text(_("PLUGIN_MGR_BTN_SKIP_COVER"))

		self._cover_no_btn.hidden = false
	else
		self.task_title_lbl.text = _("PLUGIN_MGR_TASK_UPLOAD_PLUGIN")
		self.task_status_lbl.text = string.format(_("PLUGIN_MGR_CONFIRM_UPLOAD_PLUGIN"), utf8_util.sanitize(plugin_data.config.name))

		self._cover_yes_btn:set_text(_("PLUGIN_MGR_BTN_CONFIRM_UPLOAD"))

		self._cover_yes_btn.hidden = false
		self._cover_no_btn.hidden = true
	end

	local visible = {}

	if not self._cover_yes_btn.hidden then
		visible[#visible + 1] = self._cover_yes_btn
	end

	if not self._cover_no_btn.hidden then
		visible[#visible + 1] = self._cover_no_btn
	end

	if not self._confirm_cancel_btn.hidden then
		visible[#visible + 1] = self._confirm_cancel_btn
	end

	local total_w = #visible * self._confirm_btn_w + (#visible - 1) * self._confirm_btn_gap
	local x = self.task_dialog.size.x - total_w - 12

	for _, btn in ipairs(visible) do
		btn.pos = V.v(x, self.task_dialog.size.y - self._confirm_btn_h - 12)
		x = x + self._confirm_btn_w + self._confirm_btn_gap
	end
end

function PluginManagerView:_authenticate_store(base, username, password)
	self:_set_status(_("PLUGIN_MGR_STATUS_LOGGING_IN"), 5)

	local resp, err = self:_request(base .. "/login", {
		method = "POST",
		headers = {
			["Content-Type"] = "application/json"
		},
		data = json.encode({
			username = username,
			password = password
		})
	}, 15)

	if err then
		return nil, string.format(_("PLUGIN_MGR_ERR_LOGIN"), err)
	end

	if tonumber(resp.code) ~= 200 then
		local message = tonumber(resp.code) == 401 and _("PLUGIN_MGR_BAD_CREDENTIALS") or ""

		return nil, string.format(_("PLUGIN_MGR_ERR_LOGIN_HTTP"), tostring(resp.code), message)
	end

	local ok, body = pcall(json.decode, resp.body)

	if not ok or type(body) ~= "table" or type(body.token) ~= "string" then
		return nil, _("PLUGIN_MGR_ERR_LOGIN_PARSE")
	end

	return body
end

function PluginManagerView:_developer_login()
	local base = self:_select_store_base_url()

	if not base then
		return false, _("PLUGIN_MGR_ERR_CANNOT_CHOOSE_STORE_SITE")
	end

	local body, err = self:_authenticate_store(base, self._developer_config.account, self._developer_config.password)

	if not body then
		return false, err
	end

	self._developer_token = body.token

	return true, nil
end

function PluginManagerView:_compute_dir_hashes(dir, on_progress, respect_gitignore)
	local hashes = {}
	local sizes = {}
	local total_bytes = 0
	local rules = {}

	-- 插件根目录下始终排除的条目，与 .gitignore 共用同一套匹配逻辑
	gitignore.append(rules, "/.git\n/.backup\n/.tmp\n/cover.*", "")

	local function walk(path, prefix)
		local rule_count = #rules

		if respect_gitignore then
			local ignore_path = path .. "/.gitignore"

			if FS.getInfo(ignore_path, "file") then
				gitignore.append(rules, FS.read(ignore_path), prefix)
			end
		end

		local items = FS.getDirectoryItems(path) or {}

		for _, name in ipairs(items) do
			local full_path = path .. "/" .. name
			local rel_path = (prefix ~= "" and prefix .. "/" .. name) or name
			local info = FS.getInfo(full_path)

			if info and not gitignore.ignored(rules, rel_path, info.type == "directory") then
				if info.type == "directory" then
					walk(full_path, rel_path)
				elseif info.type == "file" then
					local data = FS.read(full_path)

					if data then
						local hash_data = love.data.hash("sha256", data)

						hashes[rel_path] = love.data.encode("string", "hex", hash_data)
						sizes[rel_path] = #data
						total_bytes = total_bytes + #data

						if on_progress then
							on_progress(rel_path, total_bytes)
						end
					end
				end
			end
		end

		for i = #rules, rule_count + 1, -1 do
			rules[i] = nil
		end
	end

	walk(dir, "")

	local file_count = 0

	for _ in pairs(hashes) do
		file_count = file_count + 1
	end

	return {
		hashes = hashes,
		sizes = sizes,
		total_bytes = total_bytes
	}
end

function PluginManagerView:_hash_check(entry, version, hashes, platform, mode, target_branch)
	local base = self:_select_store_base_url()

	if not base then
		return false, _("PLUGIN_MGR_ERR_CANNOT_CHOOSE_STORE_SITE")
	end

	local body_data = {
		entry = entry,
		version = version,
		platform = platform,
		branch = target_branch or branch,
		hashes = hashes
	}

	if mode then
		body_data.mode = mode
	end

	local resp, err = self:_request(base .. "/hash_check", {
		method = "POST",
		headers = {
			["Authorization"] = "Bearer " .. (self._developer_token or ""),
			["Content-Type"] = "application/json"
		},
		data = json.encode(body_data)
	}, 60)

	if err then
		return false, string.format(_("PLUGIN_MGR_ERR_HASH_COMPARE"), err)
	end

	if tonumber(resp.code) ~= 200 then
		return false, nil, tonumber(resp.code)
	end

	local ok, body = pcall(json.decode, resp.body)

	if not ok or type(body) ~= "table" then
		return false, _("PLUGIN_MGR_ERR_HASH_COMPARE_PARSE"), tonumber(resp.code)
	end

	return true, body
end

--- 将插件 config.lua 的 branch 直接改为 master 并落盘（用于 dev 插件转正式发布）。
---@param plugin_data table 本地插件记录
---@return boolean ok, string|nil err
function PluginManagerView:_convert_plugin_branch_to_master(plugin_data)
	local cfg = plugin_data and plugin_data.config

	if not cfg or not cfg.entry then
		return false, _("PLUGIN_MGR_ERR_PLUGIN_NO_ENTRY")
	end

	local path = plugin_paths.metadata_path(cfg.entry)
	local disk_cfg = plugin_paths.load_lua_table(path)

	if type(disk_cfg) ~= "table" then
		return false, _("PLUGIN_MGR_ERR_CONFIG_WRITE")
	end

	disk_cfg.branch = "master"
	disk_cfg.release_version = nil

	if not plugin_paths.write_lua_table(path, disk_cfg) then
		return false, _("PLUGIN_MGR_ERR_CONFIG_WRITE")
	end

	cfg.branch = "master"
	cfg.release_version = nil

	return true, nil
end

--- 分块上传完整插件包。
--- 返回 resp, err；服务端不支持分块接口时 err == "unsupported"，由调用方回落旧接口。
---@param base string 已拼接好的 /plugins 地址
---@param data string 完整 zip 内容
---@param opts table { mode, entry, version, branch, async_upload }
function PluginManagerView:_upload_chunked(base, data, opts)
	opts = opts or {}

	local mode = opts.mode or "full"
	local entry = opts.entry or ""
	local version = opts.version or ""
	local target_branch = opts.branch or "master"
	local async_upload = opts.async_upload and true or false
	local transfer_phase = opts.phase or string.format(_("PLUGIN_MGR_STATUS_UPLOADING_PLUGIN"), entry)
	local total_chunks = math.max(1, math.ceil(#data / UPLOAD_CHUNK_SIZE))
	local auth_headers = {
		["Authorization"] = "Bearer " .. self._developer_token
	}

	local function is_cancelled()
		return self._cancel_requested
	end

	local start_resp, start_err = self:_request(base .. "/upload/chunked/start", {
		method = "POST",
		headers = {
			["Authorization"] = "Bearer " .. self._developer_token,
			["Content-Type"] = "application/json"
		},
		data = json.encode({
			mode = mode,
			branch = target_branch,
			entry = entry,
			version = version,
			async_upload = async_upload,
			total_chunks = total_chunks,
			total_size = #data
		})
	}, 30, is_cancelled, function(elapsed)
		self:_set_transfer("", transfer_phase, 0, #data, 0, 40, true)
	end)

	if start_err then
		return nil, start_err
	end

	local start_code = tonumber(start_resp.code)

	if start_code == 404 or start_code == 405 then
		return nil, "unsupported"
	end

	if start_code ~= 200 then
		return nil, string.format("HTTP %s %s", tostring(start_resp.code), tostring(start_resp.body))
	end

	local decoded_ok, start_body = pcall(json.decode, start_resp.body)
	local upload_id = decoded_ok and start_body and start_body.upload_id

	if not upload_id then
		return nil, _("PLUGIN_MGR_ERR_UPLOAD_PARSE")
	end

	local function abort()
		self:_request(base .. "/upload/chunked/" .. upload_id, {
			method = "DELETE",
			headers = auth_headers
		}, 10)
	end

	local sent = 0
	local total = #data
	local speed_bps = 0

	self:_set_transfer("", transfer_phase, 0, total, 0, 40, false)

	for i = 0, total_chunks - 1 do
		if is_cancelled() then
			abort()

			return nil, "cancelled"
		end

		local first = i * UPLOAD_CHUNK_SIZE + 1
		local last = math.min(first + UPLOAD_CHUNK_SIZE - 1, total)
		local chunk = string.sub(data, first, last)
		local chunk_resp, chunk_err
		local chunk_t0 = love.timer.getTime()

		for attempt = 1, UPLOAD_CHUNK_MAX_RETRIES do
			if is_cancelled() then
				abort()

				return nil, "cancelled"
			end

			chunk_resp, chunk_err = self:_request(base .. "/upload/chunked/" .. upload_id .. "/" .. i, {
				method = "PUT",
				headers = {
					["Authorization"] = "Bearer " .. self._developer_token,
					["Content-Type"] = "application/octet-stream"
				},
				data = chunk
			}, UPLOAD_CHUNK_TIMEOUT, is_cancelled, function(elapsed)
				self:_set_transfer("", transfer_phase, sent, total, speed_bps, 40 + 20 * sent / total, false)
			end, function(received)
				local elapsed = love.timer.getTime() - chunk_t0
				local current = sent + received
				local current_speed = elapsed > 0.02 and received / elapsed or speed_bps

				self:_set_transfer("", transfer_phase, current, total, current_speed, 40 + 20 * current / total, false)
			end)

			if not chunk_err and chunk_resp and tonumber(chunk_resp.code) == 200 then
				break
			end

			if attempt < UPLOAD_CHUNK_MAX_RETRIES then
				local deadline = love.timer.getTime() + math.min(attempt * 2, 5)

				while love.timer.getTime() < deadline do
					if is_cancelled() then
						abort()

						return nil, "cancelled"
					end

					coroutine.yield()
				end
			end
		end

		if chunk_err or not chunk_resp or tonumber(chunk_resp.code) ~= 200 then
			abort()

			if chunk_err then
				return nil, chunk_err
			end

			return nil, string.format("HTTP %s %s", tostring(chunk_resp.code), tostring(chunk_resp.body))
		end

		sent = sent + #chunk

		local chunk_elapsed = love.timer.getTime() - chunk_t0

		if chunk_elapsed > 0.02 then
			local chunk_speed = #chunk / chunk_elapsed

			speed_bps = speed_bps > 0 and speed_bps * 0.7 + chunk_speed * 0.3 or chunk_speed
		end

		self:_set_transfer("", transfer_phase, sent, total, speed_bps, 40 + 20 * (i + 1) / total_chunks, false)
		coroutine.yield()
	end

	self:_set_transfer("", transfer_phase, total, total, speed_bps, 65, false)

	local resp, err = self:_request(base .. "/upload/chunked/" .. upload_id .. "/complete", {
		method = "POST",
		headers = auth_headers
	}, 600, is_cancelled, function(elapsed)
		self:_set_transfer("", transfer_phase, total, total, speed_bps, 70, false)
	end)

	return resp, err
end

function PluginManagerView:_upload_patch(plugin_data, entry, version, changed, deleted, upload_cover, changed_bytes)
	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_PATCH_PREPARING"), entry, #changed, (changed_bytes or 0) / 1048576), 25)

	local tmp = "tmp/plugin_patch/" .. entry

	remove_dir_recursive("tmp/plugin_patch")
	FS.createDirectory("tmp")
	FS.createDirectory("tmp/plugin_patch")
	FS.createDirectory(tmp)

	for _, rel_path in ipairs(changed) do
		local src = plugin_paths.plugin_dir(plugin_data.config.entry) .. "/" .. rel_path
		local dst = tmp .. "/" .. rel_path
		local parent = dst:match("^(.*/)")

		if parent and not FS.getInfo(parent, "directory") then
			local parts = {}

			for seg in parent:gmatch("[^/]+") do
				parts[#parts + 1] = seg

				local p = table.concat(parts, "/")

				if not FS.getInfo(p, "directory") then
					FS.createDirectory(p)
				end
			end
		end

		local data = FS.read(src)

		if data then
			FS.write(dst, data)
		end

		if self._cancel_requested then
			return false, "cancelled"
		end

		coroutine.yield()
	end

	FS.write(tmp .. "/_patch_manifest.json", json.encode({
		deleted = deleted
	}))

	local patch_data, patch_err = zip.create_from_dir(tmp, {
		on_progress = function(done, total, phase)
			if self._cancel_requested then
				return false
			end

			if phase == "read" then
				local percent = 30 + 10 * (done - 1) / math.max(total, 1)

				self:_set_status(string.format(_("PLUGIN_MGR_STATUS_COMPRESSING"), entry), percent)
			end

			coroutine.yield()

			return true
		end
	})

	remove_dir_recursive("tmp/plugin_patch")

	if not patch_data then
		if patch_err == "cancelled" then
			return false, "cancelled"
		end

		return false, _("PLUGIN_MGR_ERR_PACK_DELTA")
	end

	local base = self:_select_store_base_url()

	if not base then
		return false, _("PLUGIN_MGR_ERR_CANNOT_CHOOSE_STORE_SITE")
	end

	self:_set_transfer("", string.format(_("PLUGIN_MGR_STATUS_UPLOADING_DELTA"), entry), 0, #patch_data, 0, 40, true)

	local resp, err
	local use_legacy_upload = #patch_data < UPLOAD_CHUNK_THRESHOLD

	if not use_legacy_upload then
		resp, err = self:_upload_chunked(base, patch_data, {
			mode = "patch",
			entry = entry,
			version = version,
			branch = plugin_data.config.branch or "master",
			async_upload = true,
			phase = string.format(_("PLUGIN_MGR_STATUS_UPLOADING_DELTA"), entry)
		})

		if err == "unsupported" then
			log.warning("chunked patch upload unsupported; falling back to single request")

			use_legacy_upload = true
			resp, err = nil, nil
		end
	end

	if use_legacy_upload then
		resp, err = self:_request(base .. "/upload", {
			method = "POST",
			headers = {
				["Authorization"] = "Bearer " .. self._developer_token,
				["Content-Type"] = "application/octet-stream",
				["X-Upload-Mode"] = "patch",
				["X-Plugin-Entry"] = entry,
				["X-Plugin-Version"] = version,
				["X-Plugin-Branch"] = plugin_data.config.branch or "master",
				["X-Upload-Async"] = "1"
			},
			data = patch_data
		}, 600, nil, function(elapsed)
			self:_set_transfer("", string.format(_("PLUGIN_MGR_STATUS_UPLOADING_DELTA"), entry), 0, #patch_data, 0, 40, true)
		end)
	end

	if err then
		return false, string.format(_("PLUGIN_MGR_ERR_DELTA_UPLOAD"), err)
	end

	if not resp then
		return false, _("PLUGIN_MGR_ERR_UPLOAD_PARSE")
	end

	if tonumber(resp.code) == 202 then
		return true, nil, true
	end

	if tonumber(resp.code) ~= 200 then
		return false, string.format(_("PLUGIN_MGR_ERR_DELTA_UPLOAD_HTTP"), tostring(resp.code), tostring(resp.body))
	end

	return true, nil, false
end

function PluginManagerView:_upload_plugin(plugin_data, upload_cover)
	if not self._developer_token then
		local ok, err = self:_developer_login()

		if not ok then
			return false, err
		end
	end

	local entry = plugin_data.config.entry
	local version = plugin_data.config.version
	local target_branch = plugin_data.config.branch or "master"

	-- 上传成功后远端内容即与本地一致：同步刷新远端缓存版本，
	-- 否则本行会继续命中「含未上传更新」的高亮与置顶。
	local function mark_remote_synced()
		local cached = self._remote_entry_cache[entry]

		if cached then
			cached.version = version
		end
	end

	local cover_data = nil
	local cover_ext = nil

	if upload_cover then
		local cover_rules = {}
		local ignore_path = plugin_paths.plugin_dir(entry) .. "/.gitignore"

		if FS.getInfo(ignore_path, "file") then
			gitignore.append(cover_rules, assert(FS.read(ignore_path)), "")
		end

		local items = FS.getDirectoryItems(plugin_paths.plugin_dir(plugin_data.config.entry)) or {}

		for _, name in ipairs(items) do
			if name:lower():match("^cover%.") and not gitignore.ignored(cover_rules, name, false) then
				cover_data = FS.read(plugin_paths.plugin_dir(plugin_data.config.entry) .. "/" .. name)
				cover_ext = name:match("%.([^%.]+)$")

				break
			end
		end
	end

	-- 计算本地文件哈希
	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_COMPUTING_HASH"), entry), 5)

	local hashed_files = 0
	local dir_info = self:_compute_dir_hashes(plugin_paths.plugin_dir(plugin_data.config.entry), function(_unused, hashed_bytes)
		hashed_files = hashed_files + 1

		if hashed_files % 20 == 0 then
			self:_set_status(string.format(_("PLUGIN_MGR_STATUS_COMPUTING_HASH_PROGRESS"), entry, hashed_files, hashed_bytes / 1048576), 5)
		end

		coroutine.yield()
	end, true)

	if dir_info.total_bytes == 0 then
		return false, _("PLUGIN_MGR_ERR_PLUGIN_DIR_EMPTY")
	end

	-- 与服务端比对哈希，决定全量还是增量
	local function wait_seconds(seconds)
		local deadline = love.timer.getTime() + seconds

		while love.timer.getTime() < deadline do
			if self._cancel_requested then
				return false
			end

			coroutine.yield()
		end

		return true
	end

	local use_full = true
	local hash_ok, hash_resp, hash_code

	-- hash_check 的临时超时不应直接升级成全量上传，先重试；
	-- 只有明确的 404（远端没有哈希记录）才说明需要全量上传。
	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_HASH_COMPARING"), entry, hashed_files), 10)

	for attempt = 1, 3 do
		hash_ok, hash_resp, hash_code = self:_hash_check(entry, version, dir_info.hashes, nil, nil, target_branch)

		if hash_ok or hash_code == 404 then
			break
		end

		if attempt < 3 and not wait_seconds(3) then
			return false, "cancelled"
		end
	end

	if hash_ok and hash_resp and type(hash_resp.changed) == "table" and type(hash_resp.deleted) == "table" then
		local changed = {}

		for _, path in ipairs(hash_resp.changed) do
			if dir_info.hashes[path] then
				changed[#changed + 1] = path
			end
		end

		local deleted = hash_resp.deleted
		local changed_bytes = 0

		for _, p in ipairs(changed) do
			changed_bytes = changed_bytes + (dir_info.sizes[p] or 0)
		end

		use_full = changed_bytes > dir_info.total_bytes * 0.6

		if use_full then
			self:_set_status(string.format(_("PLUGIN_MGR_STATUS_FULL_UPLOAD_DECIDED"), entry), 20)
		else
			self:_set_status(string.format(_("PLUGIN_MGR_STATUS_DELTA_DECIDED"), #changed, #deleted, entry), 20)
		end

		if #changed == 0 and #deleted == 0 then
			print(_("PLUGIN_MGR_LOG_NO_CHANGES"))
			mark_remote_synced()
			self:_refresh_local_view(string.format(_("PLUGIN_MGR_STATUS_NO_CHANGES"), entry), plugin_data.config.entry)

			return true, nil
		end

		if not use_full and #changed > 0 then
			local ok_patch, err_patch, accepted = self:_upload_patch(plugin_data, entry, version, changed, deleted, upload_cover, changed_bytes)

			if ok_patch then
				if cover_data and cover_ext then
					self:_upload_cover(entry, cover_data, cover_ext)
				end

				mark_remote_synced()

				if accepted then
					self:_refresh_local_view(string.format(_("PLUGIN_MGR_STATUS_UPLOAD_ACCEPTED"), entry), plugin_data.config.entry)
				else
					self:_refresh_local_view(string.format(_("PLUGIN_MGR_STATUS_DELTA_UPLOAD_SUCCESS"), entry), plugin_data.config.entry)
				end

				return true, nil
			end

			if err_patch == "cancelled" then
				return false, "cancelled"
			end

			-- 超时/网络中断时服务端可能已经应用成功。先核对远端哈希：
			-- 已同步则按成功处理；否则返回错误让用户重试，避免自动全量覆盖。
			local err_text = tostring(err_patch)
			local unknown_outcome = err_text:find("timeout", 1, true) or err_text:find("HTTP 0 ", 1, true) or err_text:find("HTTP 409", 1, true)

			if unknown_outcome then
				log.warning(_("PLUGIN_MGR_LOG_DELTA_UPLOAD_UNKNOWN"), err_text)
				self:_set_status(string.format(_("PLUGIN_MGR_STATUS_VERIFYING_UPLOAD"), entry), 70)

				if not wait_seconds(5) then
					return false, "cancelled"
				end

				local verify_ok, verify_resp = self:_hash_check(entry, version, dir_info.hashes, nil, nil, target_branch)

				if verify_ok and verify_resp and type(verify_resp.changed) == "table" and #verify_resp.changed == 0 and type(verify_resp.deleted) == "table" and #verify_resp.deleted == 0 then
					log.info(_("PLUGIN_MGR_LOG_DELTA_UPLOAD_CONFIRMED"), entry)

					if cover_data and cover_ext then
						self:_upload_cover(entry, cover_data, cover_ext)
					end

					mark_remote_synced()
					self:_refresh_local_view(string.format(_("PLUGIN_MGR_STATUS_DELTA_UPLOAD_SUCCESS"), entry), plugin_data.config.entry)

					return true, nil
				end

				log.error(_("PLUGIN_MGR_LOG_DELTA_UPLOAD_FAILED"), err_text)

				return false, err_patch
			end

			log.warning(_("PLUGIN_MGR_LOG_FULL_UPLOAD_FALLBACK"), err_text)

			use_full = true
		end
	end

	if not hash_ok then
		log.error(_("PLUGIN_MGR_LOG_HASH_CHECK_FAILED"), tostring(hash_resp or hash_code))

		if hash_code ~= 404 then
			return false, hash_resp or string.format(_("PLUGIN_MGR_ERR_HASH_COMPARE"), tostring(hash_code))
		end

		log.warning(_("PLUGIN_MGR_LOG_FULL_UPLOAD_FALLBACK"), "no remote hash record")
	end

	-- 全量上传（增量不可用或变更量过大时回落）
	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_COMPRESSING"), entry), 20)

	local zip_data, zip_err = zip.create_from_dir(plugin_paths.plugin_dir(plugin_data.config.entry), {
		include = function(path)
			return dir_info.hashes[path] ~= nil
		end,
		on_progress = function(done, total, phase)
			if self._cancel_requested then
				return false
			end

			if phase == "read" then
				local percent = 20 + 20 * (done - 1) / math.max(total, 1)

				self:_set_status(string.format(_("PLUGIN_MGR_STATUS_COMPRESSING"), entry), percent)
			end

			coroutine.yield()

			return true
		end
	})

	if not zip_data then
		if zip_err == "cancelled" then
			return false, "cancelled"
		end

		return false, _("PLUGIN_MGR_ERR_PACK_EMPTY_DIR")
	end

	local base = self:_select_store_base_url()

	if not base then
		return false, _("PLUGIN_MGR_ERR_CANNOT_CHOOSE_STORE_SITE")
	end

	-- 新插件的封面接口要求插件记录已存在；带封面时先用同步模式，保证封面能随本次上传生效
	local async_upload = hash_code ~= 404 or not (cover_data and cover_ext)
	local upload_headers = {
		["Authorization"] = "Bearer " .. self._developer_token,
		["Content-Type"] = "application/octet-stream",
		["X-Plugin-Branch"] = target_branch
	}

	if async_upload then
		upload_headers["X-Upload-Async"] = "1"
	end

	self:_set_transfer("", string.format(_("PLUGIN_MGR_STATUS_UPLOADING_PLUGIN"), entry), 0, #zip_data, 0, 40, true)

	local resp, err
	local use_legacy_upload = #zip_data < UPLOAD_CHUNK_THRESHOLD

	if not use_legacy_upload then
		resp, err = self:_upload_chunked(base, zip_data, {
			mode = "full",
			entry = entry,
			version = version,
			branch = target_branch,
			async_upload = async_upload
		})

		if err == "unsupported" then
			-- 兼容尚未部署分块接口的旧服务器/备用站点
			log.warning("chunked upload unsupported; falling back to single request")

			use_legacy_upload = true
			resp, err = nil, nil
		end
	end

	if use_legacy_upload then
		resp, err = self:_request(base .. "/upload", {
			method = "POST",
			headers = upload_headers,
			data = zip_data
		}, 600, nil, function(elapsed)
			self:_set_transfer("", string.format(_("PLUGIN_MGR_STATUS_UPLOADING_PLUGIN"), entry), 0, #zip_data, 0, 40, true)
		end)
	end

	if err then
		return false, string.format(_("PLUGIN_MGR_ERR_UPLOAD"), err)
	end

	if not resp then
		return false, _("PLUGIN_MGR_ERR_UPLOAD_PARSE")
	end

	local accepted = tonumber(resp.code) == 202

	if not accepted and tonumber(resp.code) ~= 200 then
		return false, string.format(_("PLUGIN_MGR_ERR_UPLOAD_HTTP"), tostring(resp.code), tostring(resp.body))
	end

	local ok, body = pcall(json.decode, resp.body)

	if not ok or not body.entry then
		return false, _("PLUGIN_MGR_ERR_UPLOAD_PARSE")
	end

	self:_set_status(_(accepted and "PLUGIN_MGR_STATUS_UPLOAD_ACCEPTED" or "PLUGIN_MGR_STATUS_PLUGIN_UPLOADED"), 80)

	if cover_data and cover_ext then
		self:_upload_cover(entry, cover_data, cover_ext)
	end

	mark_remote_synced()

	if accepted then
		self:_refresh_local_view(string.format(_("PLUGIN_MGR_STATUS_UPLOAD_ACCEPTED"), entry), plugin_data.config.entry)
	else
		self:_refresh_local_view(string.format(_("PLUGIN_MGR_STATUS_UPLOAD_SUCCESS"), entry), plugin_data.config.entry)
	end

	return true, nil
end

function PluginManagerView:_upload_cover(entry, cover_data, cover_ext)
	self:_set_transfer(entry, _("PLUGIN_MGR_STATUS_UPLOADING_COVER"), 0, #cover_data, 0, 90, true)

	local base = self:_select_store_base_url()

	if not base then
		return
	end

	local mime = "application/octet-stream"

	if cover_ext == "png" then
		mime = "image/png"
	elseif cover_ext == "jpg" or cover_ext == "jpeg" then
		mime = "image/jpeg"
	elseif cover_ext == "gif" then
		mime = "image/gif"
	elseif cover_ext == "webp" then
		mime = "image/webp"
	end

	local resp, err = self:_request(base .. "/" .. url_encode(entry) .. "/cover", {
		method = "POST",
		headers = {
			["Authorization"] = "Bearer " .. self._developer_token,
			["Content-Type"] = mime
		},
		data = cover_data
	}, 30)

	if err then
		self:_refresh_local_view(string.format(_("PLUGIN_MGR_ERR_COVER_UPLOAD"), err), entry)
	elseif tonumber(resp.code) ~= 200 then
		self:_refresh_local_view(string.format(_("PLUGIN_MGR_ERR_COVER_UPLOAD_HTTP"), tostring(resp.code)), entry)
	end
end

function PluginManagerView:_capture_state()
	self._saved_state = {
		global_enabled = self.global_toggle.value,
		plugin_enabled = {}
	}

	for _, plugin_data in ipairs(self.local_plugins) do
		self._saved_state.plugin_enabled[plugin_data.config.entry] = plugin_data.config.enabled
	end

	self._unsaved_changes = false
end

function PluginManagerView:_check_unsaved()
	if self.global_toggle.value ~= self._saved_state.global_enabled then
		return true
	end

	for _, plugin_data in ipairs(self.local_plugins) do
		local saved = self._saved_state.plugin_enabled[plugin_data.config.entry]

		if saved ~= nil and plugin_data.config.enabled ~= saved then
			return true
		end
	end

	-- 本会话存在待应用的插件配置修改
	for _, info in pairs(self._pending.plugins) do
		if info.config_changed then
			return true
		end
	end

	-- 本会话卸载/更新过插件：磁盘文件已改动，属于必须处理（应用或重启）的未应用修改
	if next(self._pending.deleted) ~= nil or next(self._pending.updated) ~= nil then
		return true
	end

	return false
end

--- 配置编辑器保存时调用：记忆待应用配置（延迟写盘，点「应用」才落盘并触发 on_config_change）
---@param entry string 插件 entry（唯一标识）
---@param config table 编辑后的完整用户配置（<entry>_config.lua 内容）
function PluginManagerView:_set_pending_config(entry, config)
	local info = self._pending.plugins[entry] or {}

	info.config_changed = true
	info.config = table.deepclone(config or {})
	self._pending.plugins[entry] = info
	self._unsaved_changes = self:_check_unsaved()

	self:_refresh_apply_buttons()
end

--- 清除某插件的待应用配置（编辑结果与磁盘原配置一致时调用，
--- 避免仅打开过配置界面未做修改也提示「有未保存的修改」）
---@param entry string 插件 entry（唯一标识）
function PluginManagerView:_clear_pending_config(entry)
	if self._pending.plugins[entry] then
		self._pending.plugins[entry] = nil
		self._unsaved_changes = self:_check_unsaved()

		self:_refresh_apply_buttons()
	end
end

--- 读取待应用配置（配置编辑器加载时优先显示待定值，未修改则显示磁盘值）
---@param entry string 插件 entry（唯一标识）
---@return table|nil
function PluginManagerView:_get_pending_config(entry)
	local info = self._pending.plugins[entry]

	if info and info.config then
		return info.config
	end

	return nil
end

--- 清空本次修改记忆（应用完成或关闭管理器时调用）
function PluginManagerView:_clear_pending_changes()
	self._pending = {
		plugins = {},
		deleted = {},
		updated = {}
	}
end

--- 汇总本次打开期间的最终修改（按最终状态与运行时加载状态比较，
--- 同一插件多次切换开闭只产生一次有效变更，避免先 reload 后 unload 的无效操作）。
--- 基准使用 plugin_main 的运行时加载状态而非磁盘快照：
--- 新下载/新安装的插件（未应用过）不在运行时加载集合中，点「应用」时会被正确热加载。
--- 注：更新/删除正在运行的插件不在此列——文件已替换/移除，无法安全热应用，统一走重启。
---@return table {unloads=..., reloads=..., configs=...}
function PluginManagerView:_collect_changes()
	local new_global = self.global_toggle.value
	local changes = {
		unloads = {},
		reloads = {},
		configs = {}
	}

	for _, plugin_data in ipairs(self.local_plugins) do
		-- 应用前该插件是否正在运行（运行时真实状态）
		local old_eff = plugin_main:is_loaded(plugin_data)
		local new_eff = new_global and plugin_data.config.enabled

		if old_eff and not new_eff then
			-- 启用 → 未启用：热卸载
			changes.unloads[#changes.unloads + 1] = plugin_data
		elseif not old_eff and new_eff then
			-- 未启用 → 启用：热加载（配置由 reload 自行读取）
			changes.reloads[#changes.reloads + 1] = plugin_data
		elseif new_eff then
			local info = self._pending.plugins[plugin_data.config.entry]

			if info and info.config_changed and info.config then
				-- 保持启用且配置有修改：配置热加载（携带新配置数据）
				changes.configs[#changes.configs + 1] = {
					plugin_data = plugin_data,
					config = info.config
				}
			end
		end
	end

	return changes
end

--- 更新/删除正在运行的插件时无法安全热应用（文件已替换/移除，
--- 热卸载也无法撤销模板注册等全部副作用），应用时直接重启
function PluginManagerView:_needs_restart()
	for _, plugin_data in pairs(self._pending.deleted) do
		if plugin_main:is_loaded(plugin_data) then
			return true
		end
	end

	for entry in pairs(self._pending.updated) do
		local plugin_data = self.local_by_entry[entry]

		if plugin_data and plugin_main:is_loaded(plugin_data) then
			return true
		end
	end

	return false
end

--- 是否存在需要落盘的开关状态修改。
--- 运行时动作（reload/unload/on_config_change）之外，仍需把最终开关状态写入磁盘；
--- 典型场景：新下载的插件被关闭——插件从未加载，没有运行时动作，
--- 但 config.lua 必须写入禁用状态，否则下次打开管理器会显示仍为启用。
function PluginManagerView:_has_disk_changes()
	if self.global_toggle.value ~= self._saved_state.global_enabled then
		return true
	end

	for _, plugin_data in ipairs(self.local_plugins) do
		local saved = self._saved_state.plugin_enabled[plugin_data.config.entry]

		-- saved == nil：本会话新安装的插件（打开管理器时尚不存在），最终状态必须落盘
		if saved == nil or plugin_data.config.enabled ~= saved then
			return true
		end
	end

	return false
end

function PluginManagerView:task_running()
	if self._active_task or self._dl_running then
		return true
	end

	for _, task in ipairs(self._dl_queue) do
		if task.state == "queued" then
			return true
		end
	end

	return false
end

function PluginManagerView:apply()
	if self:task_running() then
		self:_set_status(_("PLUGIN_MGR_STATUS_TASK_IN_PROGRESS"), 0)

		return false
	end

	if self._restart_required then
		self.on_restart()

		return false
	end

	if not self.runtime then
		if (self._unsaved_changes or self:_has_disk_changes()) and not self:save() then
			return false
		end

		self:_clear_pending_changes()
		self:_refresh_apply_buttons()

		return true
	end

	local changes = self:_collect_changes()
	local has_runtime_actions = changes.unloads[1] or changes.reloads[1] or changes.configs[1]
	local needs_restart = self:_needs_restart()

	if not has_runtime_actions and not next(self._pending.plugins) and not next(self._pending.deleted) and not needs_restart and not self:_has_disk_changes() then
		return true
	end

	if not self:save() then
		return false
	end

	if not needs_restart and not has_runtime_actions then
		self:_clear_pending_changes()
		self:_refresh_apply_buttons()

		return true
	end

	if needs_restart or not plugin_main:can_hot_apply(changes) then
		self._restart_required = true

		self.on_restart()

		return false
	end

	local ok, errors = plugin_main:apply_hot(changes)

	self:_clear_pending_changes()
	self:_refresh_apply_buttons()
	self.on_applied()

	if ok then
		self:_set_status(_("PLUGIN_MGR_STATUS_HOT_APPLIED"), 0)
	else
		self:_set_status(string.format(_("PLUGIN_MGR_ERR_HOT_APPLY_PARTIAL"), table.concat(errors, _("PLUGIN_MGR_SEP_SEMICOLON"))), 0)
	end

	return ok
end

function PluginManagerView:save()
	local saved = true
	local base_cfg = plugin_paths.load_main_config()

	base_cfg.enabled = self.global_toggle.value

	if base_cfg.enabled ~= self._saved_state.global_enabled then
		local ok = storage:write_lua(plugin_paths.MAIN_CONFIG_PATH, base_cfg)

		if not ok then
			saved = false

			log.error(_("PLUGIN_MGR_LOG_WRITE_FAILED"), plugin_paths.MAIN_CONFIG_PATH)
		end
	end

	local now = os.time()

	for _i, plugin_data in ipairs(self.local_plugins) do
		local cfg = plugin_data.config or {}
		local entry = plugin_data.config.entry
		local saved_enabled = self._saved_state.plugin_enabled[entry]
		local pending = self._pending.plugins[entry]
		local enabled_changed = saved_enabled == nil or saved_enabled ~= cfg.enabled
		local config_changed = pending and pending.config_changed

		if enabled_changed or config_changed then
			local out = {}

			for k, v in pairs(cfg) do
				out[k] = v
			end

			out.enabled = cfg.enabled

			if out.enabled then
				out.last_used_at = now
				cfg.last_used_at = now
			end

			local wok = storage:write_lua(plugin_paths.metadata_path(entry), out)

			if not wok then
				saved = false

				log.error(_("PLUGIN_MGR_LOG_WRITE_FAILED"), plugin_paths.metadata_path(entry))
			end
		end
	end

	-- 写入本会话待应用的插件用户配置（<name>_config.lua）：延迟到应用时才落盘
	for entry, info in pairs(self._pending.plugins) do
		if info.config then
			local plugin_data = self.local_by_entry[entry]

			if plugin_data then
				local cfg_path = plugin_paths.plugin_config_path(plugin_data.config.entry)
				local wok = storage:write_lua(cfg_path, info.config)

				if not wok then
					saved = false

					log.error(_("PLUGIN_MGR_LOG_WRITE_FAILED"), cfg_path)
				end
			end
		end
	end

	if saved then
		self:_capture_state()
	else
		self:_set_status(_("LAUNCHER_WRITE_FAILED"), 0)
	end

	return saved
end

-- ─────────────────────────────────────────────
-- 下载任务管理视图
-- ─────────────────────────────────────────────
local DL_STATE_TEXT = {
	queued = "PLUGIN_MGR_STATUS_QUEUED",
	running = "PLUGIN_MGR_STATUS_DOWNLOADING",
	cancelling = "PLUGIN_MGR_STATUS_CANCELLING",
	done = "PLUGIN_MGR_STATUS_DONE",
	failed = "PLUGIN_MGR_STATUS_FAILED",
	cancelled = "PLUGIN_MGR_STATUS_CANCELLED"
}

function PluginManagerView:_build_dl_view()
	if self._dl_view then
		return
	end

	local rs = GGLabel.static.ref_h / REF_H
	local vw, vh = self._sw, self._sh

	self._dl_view = KView:new(V.v(vw, vh))
	self._dl_view.colors.background = {0, 0, 0, 150}
	self._dl_view.hidden = true

	self:add_child(self._dl_view)

	local pw, ph = self._panel_w or math.min(880, vw - 60), self._panel_h or math.min(700, vh - 80)
	local us = self._dl_touch_scale or 1
	local panel = KView:new(V.v(pw, ph))

	panel.colors.background = {37, 38, 43, 245}
	panel.anchor = V.v(pw / 2, ph / 2)
	panel.pos = V.v(vw / 2, vh / 2)
	panel.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, pw, ph, 12, 12}
	}

	self._dl_view:add_child(panel)

	local title = PluginLabel:new(V.v(pw - 80, 30))

	title.font_name = "h"
	title.font_size = 16 * rs
	title.text_align = "left"
	title.vertical_align = "middle"
	title.colors.text = {242, 247, 252, 255}
	title.text = _("PLUGIN_MGR_DL_MANAGER_TITLE")
	title.pos = V.v(20, 12)

	panel:add_child(title)

	local hint = PluginLabel:new(V.v(pw - 40, 20))

	hint.font_size = 12 * rs
	hint.font_name = "body"
	hint.text_align = "left"
	hint.vertical_align = "middle"
	hint.colors.text = {144, 146, 150, 255}
	hint.text = _("PLUGIN_MGR_DL_MANAGER_HINT")
	hint.pos = V.v(20, 44)

	panel:add_child(hint)

	local close_btn = PluginActionButton:new("×", V.v(title.size.y, title.size.y))

	close_btn.hint = _("LAUNCHER_CLOSE")
	close_btn.pos = V.v(pw - 23, 23)

	close_btn:set_anchor_to_center()

	close_btn.on_press = function()
		self:_toggle_dl_view()
	end

	panel:add_child(close_btn)

	self._dl_list = KScrollList:new(V.v(pw - 40, ph - 118))

	enable_row_culling(self._dl_list)

	self._dl_list.pos = V.v(20, 74)
	self._dl_list.colors.scroller_background = {26, 27, 30, 255}
	self._dl_list.colors.scroller_foreground = {104, 110, 121, 255}
	self._dl_list.scroller_width = math.max(10, math.floor(14 * us + 0.5))
	self._dl_list.scroll_amount = math.floor(66 * us + 0.5)

	panel:add_child(self._dl_list)
end

function PluginManagerView:_toggle_dl_view()
	self:_build_dl_view()

	self._dl_view_open = not self._dl_view_open
	self._dl_view.hidden = not self._dl_view_open

	if self._dl_view_open then
		self._dl_view_dirty = false

		self:_render_dl_task_view()
		self._dl_view:order_to_front()
	end
end

function PluginManagerView:_render_dl_task_view()
	if not self._dl_view or not self._dl_list then
		return
	end

	local rs = GGLabel.static.ref_h / REF_H
	local us = self._dl_touch_scale or 1
	-- 重建前保存滚动位置（clear_rows 会重置 scroll_origin_y），避免重建弹回顶部
	local saved_scroll = self._dl_list.scroll_origin_y

	self._dl_list:clear_rows()

	self._dl_row_by_id = {}

	local list_w = self._dl_list.size.x - self._dl_list.scroller_width - 2 * self._dl_list.scroller_margin

	if #self._dl_queue == 0 then
		local lbl = PluginLabel:new(V.v(list_w, 40))

		lbl.font_size = 13 * rs
		lbl.text_align = "center"
		lbl.colors.text = {182, 198, 215, 255}
		lbl.font_name = "body"
		lbl.text = _("PLUGIN_MGR_DL_MANAGER_EMPTY")

		self._dl_list:add_row(lbl)

		return
	end

	local row_h = math.floor(66 * us + 0.5)
	local row_gap = math.max(4, math.floor(8 * us + 0.5))

	for _i, task in ipairs(self._dl_queue) do
		local row = KView:new(V.v(list_w, row_h))

		row.colors.background = {26, 27, 30, 255}
		row.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, list_w, row_h, 8, 8}
		}

		-- 名称：固定字号，超长按字符截断，避免 GGLabel fit_lines 自动缩放字体导致各任务字号不一致
		local name_lbl = PluginLabel:new(V.v(list_w - 300 * us, math.floor(22 * us + 0.5)))

		name_lbl.font_size = 13 * rs
		name_lbl.text_align = "left"
		name_lbl.vertical_align = "middle"
		name_lbl.font_name = "body"
		name_lbl.colors.text = {242, 247, 252, 255}
		name_lbl.text = utf8_util.sub(task.item.name or task.item.entry or ("#" .. tostring(task.id)), 22)
		name_lbl.pos = V.v(12, math.floor(6 * us + 0.5))

		row:add_child(name_lbl)

		local state_text = _(DL_STATE_TEXT[task.state] or task.state)

		if task.state == "running" and task.total and task.total > 0 then
			state_text = state_text .. "  " .. format_transfer_metrics(task.transferred or 0, task.total, task.speed)
		end

		if task.state == "running" and task.indeterminate then
			state_text = state_text .. "  …"
		end

		-- 状态列：中文「下载中」+ 速度约 160 单位，英文 "Downloading  2.4 MB/s" 约 213 单位
		-- （极端情况 "Downloading  1234.5 MB/s" 约 245 单位），原来写死 140 会折成两行压到下面的进度条上；
		-- 这里放宽到 260，右边缘仍与列表保持 12 的边距，超出时再由 fit_lines 收缩兜底。
		local state_lbl_w = math.floor(260 * us + 0.5)
		local state_lbl = PluginLabel:new(V.v(state_lbl_w, math.floor(22 * us + 0.5)))

		state_lbl.font_size = 13 * rs
		state_lbl.text_align = "right"
		state_lbl.vertical_align = "middle"
		state_lbl.fit_lines = 1
		state_lbl.colors.text = {144, 146, 150, 255}
		state_lbl.text = state_text
		state_lbl.pos = V.v(list_w - state_lbl_w - math.floor(12 * us + 0.5), math.floor(6 * us + 0.5))
		state_lbl.font_name = "body"

		row:add_child(state_lbl)

		task._state_lbl = state_lbl
		task._error_lbl = nil

		-- 进度条 + 百分比
		local bar_w = list_w - 230 * us
		local bar_h = math.max(4, math.floor(8 * us + 0.5))
		local bar_bg = KView:new(V.v(bar_w, bar_h))

		bar_bg.colors.background = {42, 62, 82, 255}
		bar_bg.pos = V.v(12, math.floor(34 * us + 0.5))
		bar_bg.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, bar_w, bar_h, 4, 4}
		}

		row:add_child(bar_bg)

		local bar_fill = KView:new(V.v(0, bar_h))

		bar_fill.colors.background = {82, 165, 226, 255}
		bar_fill.pos = V.v(0, 0)
		bar_fill.shape = {
			name = "rectangle",
			args = {"fill", 0, 0, 0, bar_h, 4, 4}
		}

		bar_bg:add_child(bar_fill)

		task._bar_fill = bar_fill
		task._bar_w = bar_w
		task._bar_h = bar_h

		local fill_w = bar_w * task.progress / 100

		bar_fill.shape.args[4] = fill_w
		bar_fill.size = V.v(fill_w, bar_h)

		local progress_lbl = PluginLabel:new(V.v(math.floor(60 * us + 0.5), math.floor(20 * us + 0.5)))

		progress_lbl.font_size = 12 * rs
		progress_lbl.text_align = "left"
		progress_lbl.vertical_align = "middle"
		progress_lbl.colors.text = {116, 192, 252, 255}
		progress_lbl.text = (task.state == "done" and "100%" or tostring(math.floor(task.progress + 0.5)) .. "%")
		progress_lbl.pos = V.v(12 + bar_w + math.floor(10 * us + 0.5), math.floor(28 * us + 0.5))
		progress_lbl.font_name = "body"

		row:add_child(progress_lbl)

		task._progress_lbl = progress_lbl

		if task.error and task.error ~= "" then
			local err_lbl = PluginLabel:new(V.v(list_w - 200 * us, math.floor(18 * us + 0.5)))

			err_lbl.font_size = 11 * rs
			err_lbl.text_align = "left"
			err_lbl.colors.text = {255, 150, 130, 255}
			err_lbl.text = utf8_util.sub(utf8_util.sanitize(task.error), 30)
			err_lbl.pos = V.v(12, math.floor(44 * us + 0.5))
			err_lbl.font_name = "body"

			row:add_child(err_lbl)

			task._error_lbl = err_lbl
		end

		local btn

		if task.state == "queued" or task.state == "running" or task.state == "cancelling" then
			btn = PluginActionButton:new(_("Cancel"), V.v(math.floor(64 * us + 0.5), math.floor(28 * us + 0.5)))
			btn.on_press = function()
				self:_cancel_dl_task(task)
			end
		else
			btn = PluginActionButton:new(_("PLUGIN_MGR_BTN_CLEAR_RECORDS"), V.v(math.floor(76 * us + 0.5), math.floor(28 * us + 0.5)))
			btn.on_press = function()
				self:_remove_dl_task(task)
			end
		end

		btn.pos = V.v(list_w - math.floor(84 * us + 0.5), math.floor(30 * us + 0.5))

		row:add_child(btn)
		self._dl_list:add_row(row)
		self._dl_list:add_row(KView:new(V.v(list_w, row_gap)))

		self._dl_row_by_id[task.id] = task
	end

	-- 恢复滚动位置（clamp 到有效范围）
	local max_scroll = -(self._dl_list._bottom_y - self._dl_list.size.y)

	self._dl_list.scroll_origin_y = km.clamp(max_scroll, 0, saved_scroll)
end

--- 每帧刷新管理视图中的进度条与状态文本（不重建行）
function PluginManagerView:_update_dl_view_progress()
	for _index, task in ipairs(self._dl_queue) do
		if task._bar_fill then
			local w = task._bar_w * task.progress / 100

			task._bar_fill.shape.args[4] = w
			task._bar_fill.size = V.v(w, task._bar_h or 8)
		end

		if task._progress_lbl then
			local pct = task.state == "done" and 100 or math.floor(task.progress + 0.5)

			task._progress_lbl.text = pct .. "%"
		end

		if task._state_lbl then
			local state_text = _(DL_STATE_TEXT[task.state] or task.state)

			if task.state == "running" and task.total and task.total > 0 then
				state_text = state_text .. "  " .. format_transfer_metrics(task.transferred or 0, task.total, task.speed)
			end

			if task.state == "running" and task.indeterminate then
				state_text = state_text .. "  …"
			end

			task._state_lbl.text = state_text
		end
	end
end

-- ─────────────────────────────────────────────
-- 整合包商店 / 本地分组（Packs/Groups）作用域（设计稿 v3 简化）
-- ─────────────────────────────────────────────
-- 本地分组：packs/<entry>/pack.lua 一律按本地分组对待；
-- 商店整合包：仅「浏览 + 安装/重新同步」（同步成员插件，不写任何本地包记录）。
-- ─────────────────────────────────────────────
-- 本地分组：数据层
-- ─────────────────────────────────────────────
--- 聚合推导（成员 enabled 聚合 + 缺失成员判定；纯展示）
function PluginManagerView:_aggregate_group(cfg)
	if type(cfg) ~= "table" then
		return {
			state = "off",
			total = 0,
			exist_count = 0,
			on_count = 0,
			missing_entries = {}
		}
	end

	return plugin_packs.aggregate(cfg, function(entry)
		local pd = self.local_by_entry[entry]

		if not pd or not pd.config then
			return nil
		end

		return pd.config.enabled
	end)
end

--- 重建本地分组映射与「插件所属分组」索引（插件 entry -> {[分组 entry]=true}；排他过滤/行标注用）
function PluginManagerView:_rebuild_group_index()
	self.local_pack_by_entry = {}
	self._pack_members_by_plugin = {}

	for _, row in ipairs(self.local_packs) do
		if row.entry then
			self.local_pack_by_entry[row.entry] = row.cfg
		end

		if row.cfg and type(row.cfg.members) == "table" then
			for _, member in ipairs(plugin_packs.entries_of(row.cfg)) do
				local owners = self._pack_members_by_plugin[member]

				if not owners then
					owners = {}
					self._pack_members_by_plugin[member] = owners
				end

				owners[row.entry] = true
			end
		end
	end
end

--- 从磁盘刷新本地分组列表与映射。
--- v3：聚合状态纯展示（渲染时实时推导），不再写回 pack 文件。
--- 只刷新分组数据，绝不触发 _reload_local_plugins（避免覆盖未保存的插件开关修改）。
function PluginManagerView:_reload_local_packs()
	self.local_packs = plugin_packs.list()

	self:_rebuild_group_index()
end

--- 本地插件行 meta 的「所属分组」标记（历史遗留数据可能同属多组，取名前几个）
--- 插件是否属于「其它」分组（用于分组编辑器候选排他；editing_entry 为正在编辑的分组 entry，新建为 nil）
function PluginManagerView:_member_in_other_group(entry, editing_entry)
	local owners = self._pack_members_by_plugin[entry]

	if not owners then
		return false
	end

	for ge in pairs(owners) do
		if ge ~= editing_entry then
			return true
		end
	end

	return false
end

-- ─────────────────────────────────────────────
-- 本地分组：列表渲染
-- ─────────────────────────────────────────────
--- 分组行状态栏文案（成员 enabled 聚合，纯展示）
function PluginManagerView:_build_group_status(cfg, agg)
	if #agg.missing_entries > 0 then
		return string.format(_("PLUGIN_MGR_GROUP_MISSING_MEMBERS"), #agg.missing_entries)
	elseif agg.state == "on" then
		return _("PLUGIN_MGR_GROUP_ALL_ENABLED")
	elseif agg.state == "off" then
		return _("PLUGIN_MGR_GROUP_DISABLED")
	end

	return string.format(_("PLUGIN_MGR_GROUP_PARTIAL"), agg.on_count, agg.exist_count)
end

function PluginManagerView:_render_local_groups_list()
	self.plugin_list:clear_rows()

	local card_opts = {}
	local rs = GGLabel.static.ref_h / REF_H
	local list_w = self.plugin_list.size.x - self.plugin_list.scroller_width - 2 * self.plugin_list.scroller_margin - 4
	local global_disabled = not self.global_toggle.value
	local idle = self._active_task == nil
	local q = self._search_query and self._search_query ~= "" and self._search_query:lower()

	if #self.local_packs == 0 then
		local lbl = PluginLabel:new(V.v(list_w, 60))

		lbl.font_name = "body"
		lbl.font_size = 14 * rs
		lbl.text_align = "center"
		lbl.colors.text = {182, 198, 215, 255}
		lbl.text = _("PLUGIN_MGR_GROUP_LIST_EMPTY")

		self.plugin_list:add_row(lbl)

		return
	end

	for _i, row in ipairs(self.local_packs) do
		local cfg = row.cfg

		if cfg then
			local title = cfg.name or row.entry

			if q and not (tostring(title):lower():find(q, 1, true) or tostring(cfg.desc or ""):lower():find(q, 1, true) or tostring(row.entry):lower():find(q, 1, true)) then
				goto continue
			end

			local gcat = (cfg.category and cfg.category ~= "") and cfg.category or "other"
			local cat_opt = CATEGORY_OPTIONS[self.category_idx]

			if cat_opt.value ~= "all" then
				local gcat_norm = "other"

				for _index, co in ipairs(CATEGORY_OPTIONS) do
					if co.value == gcat then
						gcat_norm = gcat

						break
					end
				end

				if gcat_norm ~= cat_opt.value then
					goto continue
				end
			end

			local agg = self:_aggregate_group(cfg)
			local member_count = #plugin_packs.entries_of(cfg)
			local status = self:_build_group_status(cfg, agg)
			local actions = {}

			actions[#actions + 1] = {
				text = _("PLUGIN_MGR_BTN_EDIT"),
				enabled = idle,
				on_press = function()
					self:_open_group_editor(cfg)
				end
			}
			-- 启用/停用整组始终都提供（成员为 0 时置灰）
			actions[#actions + 1] = {
				text = _("PLUGIN_MGR_BTN_ENABLE_GROUP"),
				enabled = idle and member_count > 0,
				on_press = function()
					self:_set_group_enabled(cfg, true)
				end
			}
			actions[#actions + 1] = {
				text = _("PLUGIN_MGR_BTN_DISABLE_GROUP"),
				enabled = idle and member_count > 0,
				on_press = function()
					self:_set_group_enabled(cfg, false)
				end
			}
			actions[#actions + 1] = {
				text = _("PLUGIN_MGR_BTN_DELETE_GROUP"),
				enabled = idle,
				on_press = function()
					self:_confirm_delete_group(row)
				end
			}

			local meta = string.format(_("PLUGIN_MGR_GROUP_META_MEMBERS"), member_count)

			if gcat ~= "other" then
				local gtag_label = gcat

				for _index, co in ipairs(CATEGORY_OPTIONS) do
					if co.value == gcat then
						gtag_label = _(co.label)

						break
					end
				end

				meta = meta .. " · " .. tostring(gtag_label)
			end

			card_opts[#card_opts + 1] = {
				title = title,
				meta = meta,
				desc = (cfg.desc and cfg.desc ~= "") and cfg.desc or _("PLUGIN_MGR_NO_SUMMARY"),
				status = status,
				show_toggle = false,
				accent_state = agg.state,
				actions = global_disabled and {} or actions,
				on_open = function()
					self:_open_group_editor(cfg)
				end,
				dimmed = global_disabled
			}
		else
			-- 损坏的分组文件行：仅提供删除清理入口
			if q and not tostring(row.entry):lower():find(q, 1, true) then
				goto continue
			end

			card_opts[#card_opts + 1] = {
				title = string.format(_("PLUGIN_MGR_GROUP_TITLE_CORRUPT"), tostring(row.entry)),
				meta = "packs/" .. tostring(row.entry) .. "/pack.lua",
				desc = _("PLUGIN_MGR_GROUP_CORRUPT_DESC"),
				status = _("PLUGIN_MGR_GROUP_STATUS_CORRUPT"),
				show_toggle = false,
				actions = global_disabled and {} or {{
					text = _("PLUGIN_MGR_BTN_DELETE_GROUP"),
					enabled = idle,
					on_press = function()
						self:_confirm_delete_group(row)
					end
				}}
			}
		end

		::continue::
	end

	add_card_grid(self, card_opts)
end

-- ─────────────────────────────────────────────
-- 整合包商店：列表与数据（浏览 + 安装/重新同步；无本地包记录）
-- ─────────────────────────────────────────────
--- 进入商店模式后按当前作用域决定是否自动拉取第一页
function PluginManagerView:_ensure_store_data_if_needed()
	if self._active_task then
		return
	end

	if self.scope == "packs" then
		if #self.pack_store_items == 0 then
			self.pack_store_page = 1

			self:_start_store_refresh()
		end
	elseif #self.store_items == 0 then
		self.store_page = 1

		self:_start_store_refresh()
	end
end

--- 重置当前作用域的商店页码
function PluginManagerView:_reset_store_page()
	if self.scope == "packs" then
		self.pack_store_page = 1
	else
		self.store_page = 1
	end
end

--- 按当前作用域启动商店列表刷新任务（插件商店 / 整合包商店）
function PluginManagerView:_start_store_refresh()
	local label = self.scope == "packs" and _("PLUGIN_MGR_TASK_REFRESH_PACK_LIST") or _("PLUGIN_MGR_TASK_REFRESH_STORE_LIST")

	self:_start_task(label, function()
		if self.scope == "packs" then
			return self:_fetch_pack_store_list()
		end

		return self:_fetch_store_list()
	end)
end

--- 整合包商店站点基址（与插件商店同源，/packs 命名空间）
function PluginManagerView:_select_packs_base_url()
	if self._selected_site == self.params.update_last_site and self._selected_site then
		return self._selected_site:gsub("/+$", "") .. "/packs"
	end

	local last_site = self.params.update_last_site or STORE_BACKUP_SITES[1]
	local candidates = {last_site}

	for _, site in ipairs(STORE_BACKUP_SITES) do
		if site ~= last_site then
			candidates[#candidates + 1] = site
		end
	end

	for i, site in ipairs(candidates) do
		self:_set_status(string.format(_("PLUGIN_MGR_STATUS_SELECTING_PACK_SITE"), i, #candidates, site), 0)

		local test_url = site:gsub("/+$", "") .. "/packs/list?page=1&page_size=1&limit=1&sort=hot"
		local resp, err = self:_request(test_url, {
			method = "GET"
		}, 10)

		if err then
			self:_set_status(string.format(_("PLUGIN_MGR_ERR_ADDRESS_UNAVAILABLE"), site, err), 0)
		elseif tonumber(resp.code) == 200 then
			self._selected_site = site
			self.params.update_last_site = site

			self:_set_status(string.format(_("PLUGIN_MGR_STATUS_PACK_SITE_SELECTED"), site), 0)

			return site:gsub("/+$", "") .. "/packs"
		else
			self:_set_status(string.format(_("PLUGIN_MGR_ERR_ADDRESS_UNAVAILABLE_HTTP"), site, tostring(resp.code)), 0)
		end
	end

	return nil
end

--- 拉取整合包商店分页（decode 复用 _decode_store_page）
function PluginManagerView:_get_pack_store_page(base, sort_val, page, use_cache)
	local q_param = ""

	if self._search_query and self._search_query ~= "" then
		q_param = "&q=" .. url_encode(self._search_query)
	end

	local category_val = CATEGORY_OPTIONS[self.category_idx].value
	local cat_param = (category_val and category_val ~= "all") and ("&category=" .. url_encode(category_val)) or ""
	local key = table.concat({base or "", sort_val or "", category_val or "", tostring(page or 1), tostring(STORE_PAGE_SIZE), q_param}, "::")

	if use_cache ~= false and self._pack_store_page_cache[key] then
		return true, self._pack_store_page_cache[key], true
	end

	local url = string.format("%s/list?page=%d&page_size=%d&limit=%d&sort=%s%s%s", base, page, STORE_PAGE_SIZE, STORE_PAGE_SIZE, sort_val, q_param, cat_param)
	local resp, err = self:_request(url, {
		method = "GET"
	}, 20)

	if err then
		return false, string.format(_("PLUGIN_MGR_ERR_FETCH_PACK_LIST"), err), false
	end

	if tonumber(resp.code) ~= 200 then
		return false, string.format(_("PLUGIN_MGR_ERR_FETCH_PACK_LIST_HTTP"), tostring(resp.code)), false
	end

	local ok, body = pcall(json.decode, resp.body)

	if not ok or type(body) ~= "table" then
		return false, _("PLUGIN_MGR_ERR_PACK_LIST_PARSE"), false
	end

	local parsed = self:_decode_store_page(body, page)

	self._pack_store_page_cache[key] = parsed

	return true, parsed, false
end

--- 刷新整合包商店当前页
function PluginManagerView:_fetch_pack_store_list()
	self._cancel_requested = false

	local base = self:_select_packs_base_url()

	if not base then
		return false, _("PLUGIN_MGR_ERR_NO_PACK_STORE_SITE")
	end

	local sort_val = SORT_OPTIONS[self.pack_sort_idx].value
	local page = math.max(1, self.pack_store_page)

	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_REFRESHING_PACK_STORE"), page), 5)

	local ok, page_data_or_err = self:_get_pack_store_page(base, sort_val, page, true)

	if not ok then
		return false, page_data_or_err
	end

	local page_data = page_data_or_err

	self.pack_store_page = page_data.page
	self.pack_store_total_pages = page_data.total_pages
	self.pack_store_items = page_data.items

	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_PACK_STORE_PAGE_REFRESHED"), self.pack_store_page, #self.pack_store_items), 100)
	self:_render_current_list()

	return true, nil
end

function PluginManagerView:_render_store_packs_list()
	self.plugin_list:clear_rows()

	local card_opts = {}
	local rs = GGLabel.static.ref_h / REF_H
	local list_w = self.plugin_list.size.x - self.plugin_list.scroller_width - 2 * self.plugin_list.scroller_margin - 4
	local idle = self._active_task == nil

	if #self.pack_store_items == 0 then
		local lbl = PluginLabel:new(V.v(list_w, 60))

		lbl.font_name = "body"
		lbl.font_size = 14 * rs
		lbl.text_align = "center"
		lbl.colors.text = {182, 198, 215, 255}
		lbl.text = _("PLUGIN_MGR_PACK_LIST_EMPTY")

		self.plugin_list:add_row(lbl)

		return
	end

	for _i, item in ipairs(self.pack_store_items) do
		-- v3：商店整合包不落本地记录，行状态只表达“同步中”与默认“未处理”
		local syncing = self._pack_op_entry == item.entry
		local status = syncing and _("PLUGIN_MGR_STATUS_SYNCING_MEMBERS") or _("PLUGIN_MGR_STATUS_NOT_PROCESSED")
		local actions = {}

		actions[#actions + 1] = {
			text = syncing and _("PLUGIN_MGR_STATUS_SYNCING") or _("PLUGIN_MGR_BTN_INSTALL"),
			enabled = idle,
			on_press = function()
				self:_start_pack_sync(item)
			end
		}
		card_opts[#card_opts + 1] = {
			title = item.name or item.entry,
			cover_url = item.has_cover and self:_cover_url(item.entry, true) or nil,
			cover_version = item.version,
			meta = string.format(_("PLUGIN_MGR_META_PACK"), utf8_util.sanitize(item.version or ""), tostring(item.plugin_count or "?"), utf8_util.sanitize(tostring(item.downloads or 0)), utf8_util.sanitize(item.by or "")),
			desc = item.desc or "",
			status = status,
			show_toggle = false,
			actions = actions,
			on_open = function()
				self:_show_store_pack_detail(item)
			end
		}

		::continue::
	end

	add_card_grid(self, card_opts, self._show_covers)
end

--- 开始商店整合包的「安装/重新同步」任务（下载 zip 清单 → 同步成员插件）
function PluginManagerView:_start_pack_sync(item)
	if not item or not item.entry then
		return
	end

	if self._active_task then
		self:_set_status(_("PLUGIN_MGR_STATUS_TASK_IN_PROGRESS"), 0)

		return
	end

	self._pack_op_entry = item.entry

	self:_start_task(_("PLUGIN_MGR_TASK_INSTALL_PACK"), function()
		return self:_install_pack_from_item(item)
	end)
	-- 任务进行中：重绘让该行显示“正在同步成员插件…”（行内动作已因 _active_task 禁用）
	self:_render_current_list()
end

--- 下载并解析远端 pack.lua（zip 解压到临时目录即删；不缓存 README、不写任何本地包文件）
function PluginManagerView:_download_pack_lua(item)
	local base = self:_select_packs_base_url()

	if not base then
		return nil, _("PLUGIN_MGR_ERR_CANNOT_CHOOSE_PACK_SITE")
	end

	local filename = item.filename or (tostring(item.entry or "") .. ".zip")

	self._active_download_name = item.name or item.entry or filename

	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_DOWNLOADING_PACK"), self._active_download_name), 10)

	local zip_data, err = self:_download_url_chunked(base .. "/download/" .. url_encode(filename), {})

	if not zip_data then
		if err == "cancelled" then
			return nil, "cancelled"
		end

		return nil, string.format(_("PLUGIN_MGR_ERR_DOWNLOAD_PACK"), err)
	end

	local stage = "tmp/pack_dl"

	remove_dir_recursive(stage)
	FS.createDirectory("tmp")
	FS.createDirectory(stage)

	local ok_uz, unzip_err = zip.unzip_to_dir(zip_data, stage)

	if not ok_uz then
		remove_dir_recursive(stage)

		return nil, string.format(_("PLUGIN_MGR_ERR_UNZIP_PACK"), tostring(unzip_err))
	end

	if not FS.getInfo(stage .. "/pack.lua", "file") then
		remove_dir_recursive(stage)

		return nil, _("PLUGIN_MGR_ERR_PACK_ZIP_NO_MANIFEST")
	end

	local content = FS.read(stage .. "/pack.lua") or ""

	remove_dir_recursive(stage)

	local chunk, load_err = loadstring(content, "@pack.lua")

	if not chunk then
		return nil, string.format(_("PLUGIN_MGR_ERR_PACK_MANIFEST_PARSE"), tostring(load_err))
	end

	local ok, cfg = pcall(chunk)

	if not ok or type(cfg) ~= "table" then
		return nil, _("PLUGIN_MGR_ERR_PACK_MANIFEST_INVALID")
	end

	return cfg, nil
end

--- 批量查询成员插件条目（POST <plugins>/entries），返回 entry -> item
function PluginManagerView:_lookup_remote_plugins(entries)
	local result = {}

	if #entries == 0 then
		return result, nil
	end

	local base = self:_select_store_base_url()

	if not base then
		return nil, _("PLUGIN_MGR_ERR_CANNOT_CHOOSE_STORE_SITE")
	end

	local BATCH_SIZE = 100

	for i = 1, #entries, BATCH_SIZE do
		if self._cancel_requested then
			return nil, "cancelled"
		end

		local batch = {}
		local batch_end = math.min(i + BATCH_SIZE - 1, #entries)

		for j = i, batch_end do
			batch[#batch + 1] = entries[j]
		end

		self:_set_status(string.format(_("PLUGIN_MGR_STATUS_QUERYING_MEMBERS"), i, #entries), 5)

		local resp, err = self:_request(base .. "/entries", {
			method = "POST",
			headers = {
				["Content-Type"] = "application/json"
			},
			data = json.encode({
				entries = batch,
				branch = branch,
				core_version = version.id
			})
		}, 30)

		if err then
			return nil, string.format(_("PLUGIN_MGR_ERR_MEMBER_QUERY"), err)
		end

		if tonumber(resp.code) ~= 200 then
			return nil, string.format(_("PLUGIN_MGR_ERR_MEMBER_QUERY_HTTP"), tostring(resp.code))
		end

		local ok, body = pcall(json.decode, resp.body)

		if not ok or type(body) ~= "table" or type(body.items) ~= "table" then
			return nil, _("PLUGIN_MGR_ERR_MEMBER_QUERY_PARSE")
		end

		for _, ritem in ipairs(body.items) do
			if ritem.entry then
				result[ritem.entry] = ritem
			end
		end

		coroutine.yield()
	end

	return result, nil
end

--- 安装/重新同步整合包主流程（须在 _start_task 协程内运行）。
--- v3 语义：下载 zip → 解析成员 → 逐个成员同步（缺失代装 / 版本不同更新 / 最新与商店缺失跳过）；
--- 不创建/更新 packs/ 下任何记录文件，不缓存 README，不维护 installed/state。
function PluginManagerView:_install_pack_from_item(item)
	if self._cancel_requested then
		return false, "cancelled"
	end

	local cfg, dl_err = self:_download_pack_lua(item)

	if not cfg then
		return false, dl_err or _("PLUGIN_MGR_ERR_DOWNLOAD_PACK_SHORT")
	end

	local members = plugin_packs.entries_of(cfg)

	if #members == 0 then
		return false, string.format(_("PLUGIN_MGR_ERR_PACK_NO_MEMBERS"), tostring(cfg.name or item.name or item.entry))
	end

	local remote_map, lookup_err = self:_lookup_remote_plugins(members)

	if not remote_map then
		return false, lookup_err or _("PLUGIN_MGR_ERR_MEMBER_QUERY_SHORT")
	end

	local installed_n = 0 -- 代装
	local updated_n = 0 -- 更新
	local latest_n = 0 -- 跳过最新
	local gone_n = 0 -- 商店缺失
	local blocked_n = 0 -- 本体版本不足
	local deprecated_n = 0 -- 服务端检查失败

	for _i, member in ipairs(members) do
		if self._cancel_requested then
			return false, "cancelled"
		end

		local local_pd = self.local_by_entry[member]
		local ritem = remote_map[member]
		local blocked = ritem and min_version_blocked(ritem) or false

		if not ritem then
			-- 商店已下架/不存在：无论本地是否存在都跳过并计数
			gone_n = gone_n + 1
		elseif is_deprecated(ritem) then
			deprecated_n = deprecated_n + 1
		elseif blocked then
			-- 成员要求更高本体版本：跳过（其余成员照常同步）
			blocked_n = blocked_n + 1
		elseif not local_pd then
			-- 本地缺失且商店存在：代装（走既有单插件安装流程）
			local ok_install, install_err = self:_install_plugin(ritem, false, nil)

			if not ok_install then
				return false, string.format(_("PLUGIN_MGR_ERR_MEMBER_AUTO_INSTALL"), tostring(member), tostring(install_err or _("PLUGIN_MGR_ERR_UNKNOWN")))
			end

			installed_n = installed_n + 1
		elseif version_lt(local_pd.config.version, ritem.version) then
			-- 本地已有但商店版本不同：自动更新（复用单插件更新机制：保留本地配置与 enabled）
			local ok_up, up_err = self:_install_or_update_item(ritem, nil)

			if not ok_up then
				return false, string.format(_("PLUGIN_MGR_ERR_MEMBER_UPDATE"), tostring(member), tostring(up_err or _("PLUGIN_MGR_ERR_UNKNOWN")))
			end

			updated_n = updated_n + 1
		else
			-- 本地已有且版本一致：跳过
			latest_n = latest_n + 1
		end
	end

	self:_render_current_list()

	local parts = {}

	if installed_n > 0 then
		parts[#parts + 1] = string.format(_("PLUGIN_MGR_SYNC_PART_INSTALLED"), installed_n)
	end

	if updated_n > 0 then
		parts[#parts + 1] = string.format(_("PLUGIN_MGR_SYNC_PART_UPDATED"), updated_n)
	end

	if latest_n > 0 then
		parts[#parts + 1] = string.format(_("PLUGIN_MGR_SYNC_PART_SKIPPED"), latest_n)
	end

	if gone_n > 0 then
		parts[#parts + 1] = string.format(_("PLUGIN_MGR_SYNC_PART_MISSING"), gone_n)
	end

	if blocked_n > 0 then
		parts[#parts + 1] = string.format(_("PLUGIN_MGR_SYNC_PART_BLOCKED"), blocked_n)
	end

	if deprecated_n > 0 then
		parts[#parts + 1] = string.format(_("PLUGIN_MGR_SYNC_PART_DEPRECATED"), deprecated_n)
	end

	if #parts == 0 then
		parts[#parts + 1] = _("PLUGIN_MGR_SYNC_PART_NONE")
	end

	-- v3：不写本地包记录；再次点「安装」即为重新同步
	self:_set_status(string.format(_("PLUGIN_MGR_STATUS_PACK_SYNC_DONE"), tostring(cfg.name or item.name or item.entry), table.concat(parts, _("PLUGIN_MGR_SEP_COMMA"))), 100)

	return true, nil
end

--- 商店整合包详情：GET <site>/packs/{entry} → pack(readme) + members JOIN 信息
function PluginManagerView:_show_store_pack_detail(item)
	self:_start_task(_("PLUGIN_MGR_TASK_FETCH_PACK_DETAILS"), function()
		local base = self:_select_packs_base_url()

		if not base then
			return false, _("PLUGIN_MGR_ERR_CANNOT_CHOOSE_PACK_SITE")
		end

		local entry = utf8_util.sanitize(item.entry or "")

		if entry == "" then
			return false, _("PLUGIN_MGR_ERR_PACK_NO_ENTRY")
		end

		self:_set_status(string.format(_("PLUGIN_MGR_STATUS_FETCHING_PACK_DETAILS"), item.name or entry), 50)

		local resp, err = self:_request(base .. "/" .. url_encode(entry), {
			method = "GET"
		}, 20)

		if err then
			return false, string.format(_("PLUGIN_MGR_ERR_FETCH_DETAILS"), err)
		end

		if tonumber(resp.code) ~= 200 then
			self:_set_status(_("PLUGIN_MGR_STATUS_PACK_DETAILS_UNAVAILABLE"), 100)

			local detail = markdown_view:new(self._sw, self._sh, item.name or entry, nil, item.desc or _("PLUGIN_MGR_NO_DESCRIPTION"), self._controller.launcher_wide_layout)

			self:add_child(detail)
			detail:show()

			return true, nil
		end

		local ok, body = pcall(json.decode, resp.body)

		if not ok or type(body) ~= "table" then
			return false, _("PLUGIN_MGR_ERR_PACK_DETAILS_PARSE")
		end

		local pack = (type(body.pack) == "table" and body.pack) or body
		local md_lines = {}
		local readme = pack and pack.readme or ""
		local desc = pack and pack.desc or ""

		if readme ~= "" then
			md_lines[#md_lines + 1] = readme
		elseif desc ~= "" then
			md_lines[#md_lines + 1] = desc
		end

		local members = type(body.members) == "table" and body.members or {}

		if #members > 0 then
			md_lines[#md_lines + 1] = _("PLUGIN_MGR_MD_MEMBER_LIST")

			for _i, m in ipairs(members) do
				local m_entry = tostring(m.entry or "")
				local m_name = tostring(m.name or m_entry or "?")
				local m_ver = utf8_util.sanitize(m.version or "")
				local m_meta = m_entry ~= "" and (string.format(_("PLUGIN_MGR_MD_MEMBER_META"), m_entry, m_ver ~= "" and (" v" .. m_ver) or "")) or ""
				local m_state = (m.exists == false) and _("PLUGIN_MGR_MD_MEMBER_GONE") or ""

				md_lines[#md_lines + 1] = string.format("- **%s**%s%s", m_name, m_meta, m_state)
			end
		end

		local content = table.concat(md_lines, "\n")

		if content == "" then
			content = nil
		end

		self:_set_status(_("PLUGIN_MGR_STATUS_PACK_DETAILS_FETCHED"), 100)

		local detail = markdown_view:new(self._sw, self._sh, (pack and (pack.name or entry)) or (item.name or entry), content, (desc ~= "" and desc) or item.desc or _("PLUGIN_MGR_NO_DESCRIPTION"), self._controller.launcher_wide_layout)

		self:add_child(detail)
		detail:show()

		return true, nil
	end)
end

-- ─────────────────────────────────────────────
-- 本地分组：整组启停 / 删除
-- ─────────────────────────────────────────────
--- 启用/停用整组：遍历组内本地存在的成员改内存 enabled（启用时顺带 last_used_at）+ _unsaved_changes。
--- 缺失成员跳过并在状态里提示；不写盘（统一走「应用」）。
--- 因分组间排他，组间无交叉引用，无需跨组决策弹窗。
function PluginManagerView:_set_group_enabled(cfg, enable)
	local members = plugin_packs.entries_of(cfg)
	local changed = 0
	local missing = 0

	for _, entry in ipairs(members) do
		local pd = self.local_by_entry[entry]

		if pd and pd.config then
			if pd.config.enabled ~= enable then
				changed = changed + 1
			end

			pd.config.enabled = enable

			if enable then
				pd.config.last_used_at = os.time()
			end
		else
			missing = missing + 1
		end
	end

	self._unsaved_changes = self:_check_unsaved()

	local msg = string.format(_("PLUGIN_MGR_STATUS_GROUP_TOGGLED"), enable and _("PLUGIN_MGR_ENABLED") or _("PLUGIN_MGR_GROUP_DISABLED"), changed)

	if missing > 0 then
		msg = msg .. string.format(_("PLUGIN_MGR_STATUS_SKIPPED_MISSING"), missing)
	end

	self:_after_group_toggled(msg)
end

--- 整组启停后的收敛：提示 + 重绘（分组状态纯展示，无需写盘）
function PluginManagerView:_after_group_toggled(msg)
	self:_set_status(msg, 0)
	self:_render_current_list()
end

--- 删除本地分组确认（只删分组文件，绝不触碰插件；同一确认组件也用于损坏分组文件清理）
function PluginManagerView:_confirm_delete_group(row)
	local cfg = row.cfg
	local name = (cfg and (cfg.name or cfg.entry)) or row.entry
	local lines = {string.format(_("PLUGIN_MGR_CONFIRM_DELETE_GROUP"), tostring(name)), _("PLUGIN_MGR_CONFIRM_DELETE_GROUP_HINT")}

	if not cfg then
		lines[#lines + 1] = _("PLUGIN_MGR_CONFIRM_DELETE_GROUP_CORRUPT_HINT")
	end

	self:_show_pack_confirm({
		title = _("PLUGIN_MGR_CONFIRM_DELETE_GROUP_TITLE"),
		lines = lines,
		buttons = {{
			text = _("PLUGIN_MGR_BTN_DELETE_GROUP"),
			on_press = function()
				self:_hide_pack_confirm()
				self:_remove_group(row)
			end
		}}
	})
end

--- 执行删除分组文件（不触碰插件目录）
function PluginManagerView:_remove_group(row)
	local label = tostring(row.cfg and (row.cfg.name or row.entry) or row.entry)
	local ok = plugin_packs.remove(row.entry)

	self:_reload_local_packs()
	self:_render_current_list()

	if ok then
		self:_set_status(string.format(_("PLUGIN_MGR_STATUS_GROUP_DELETED"), label), 0)
	else
		self:_set_status(string.format(_("PLUGIN_MGR_ERR_GROUP_DELETE"), label), 0)
	end
end

-- ─────────────────────────────────────────────
-- 轻量确认/选择弹层（自包含 overlay：遮罩 + 圆角面板 + 多行消息 + 按钮）
-- ─────────────────────────────────────────────
--- 展示确认弹层；opts = {title, lines={}, buttons={{text=, enabled=?, on_press=}}}
--- 自动追加「取消」按钮；遮罩铺满主面板，未关闭前阻挡下层交互
function PluginManagerView:_show_pack_confirm(opts)
	self:_hide_pack_confirm()

	local rs = GGLabel.static.ref_h / REF_H
	local bw, bh = self.back.size.x, self.back.size.y
	local layer = KView:new(V.v(bw, bh))

	layer.colors.background = {0, 0, 0, 150}
	-- 遮罩与插件管理器主面板同轮廓：圆角矩形，避免直角外露
	layer.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, bw, bh, 20, 20}
	}

	self.back:add_child(layer)

	self._pack_confirm_layer = layer

	local pw = math.min(620, bw - 120)
	local lines = opts.lines or {}
	local max_lines = 13
	local truncated = #lines > max_lines
	local shown_lines = math.min(max_lines, #lines)

	if truncated then
		shown_lines = shown_lines + 1 -- 追加“…等 N 行”汇总行
	end

	local wide_layout = self._controller.launcher_wide_layout
	local line_h = wide_layout and 28 or 23
	local header_h = wide_layout and 50 or 42
	local btn_h = wide_layout and 44 or 36
	local ph = header_h + 10 + shown_lines * line_h + 10 + btn_h + 10

	ph = math.max(170, math.min(ph, bh - 80))

	local panel = KView:new(V.v(pw, ph))

	panel.colors.background = {37, 38, 43, 250}
	panel.anchor = V.v(pw / 2, ph / 2)
	panel.pos = V.v(bw / 2, bh / 2)
	panel.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, pw, ph, 14, 14}
	}

	layer:add_child(panel)

	local title = PluginLabel:new(V.v(pw - 90, 30))

	title.font_name = "h"
	title.font_size = 15 * rs
	title.text_align = "left"
	title.vertical_align = "middle"
	title.colors.text = {242, 247, 252, 255}
	title.text = utf8_util.sanitize(opts.title or _("BUTTON_CONFIRM"))
	title.fit_lines = 1
	title.fit_size = true
	title.pos = V.v(16, 6)

	panel:add_child(title)

	local close_size = wide_layout and 40 or title.size.y
	local close_btn = PluginActionButton:new("×", V.v(close_size, close_size))

	close_btn._label.font_size = wide_layout and 20 or 13
	close_btn.hint = _("LAUNCHER_CLOSE")
	close_btn.pos = V.v(pw - 12 - close_size / 2, header_h / 2)

	close_btn:set_anchor_to_center()

	close_btn.on_press = function()
		self:_hide_pack_confirm()
	end

	panel:add_child(close_btn)

	local line_top = header_h

	for i = 1, shown_lines do
		local text

		if i > #lines then
			text = string.format(_("PLUGIN_MGR_CONFIRM_MORE_LINES"), #lines)
		else
			text = lines[i]
		end

		local lbl = PluginLabel:new(V.v(pw - 56, line_h))

		lbl.font_name = "body"
		lbl.font_size = 12 * rs
		lbl.text_align = "left"
		lbl.vertical_align = "top"
		lbl.colors.text = {193, 194, 197, 255}
		lbl.text = utf8_util.sub(utf8_util.sanitize(text), 46)
		lbl.pos = V.v(28, line_top)

		panel:add_child(lbl)

		line_top = line_top + line_h
	end

	-- 底部按钮行（右侧：动作按钮 → 取消）
	local buttons = {}

	for _, b in ipairs(opts.buttons or {}) do
		buttons[#buttons + 1] = b
	end

	buttons[#buttons + 1] = {
		text = _("Cancel"),
		on_press = function()
			self:_hide_pack_confirm()
		end
	}

	local btn_w = wide_layout and 132 or 112
	local btn_gap = 10
	local total_w = #buttons * btn_w + (#buttons - 1) * btn_gap
	local x = pw - 16 - total_w
	local y = ph - btn_h - 8

	for _, b in ipairs(buttons) do
		local btn = PluginActionButton:new(b.text, V.v(btn_w, btn_h))

		btn.pos = V.v(x, y)
		btn.default_background = {39, 55, 73, 255}
		btn.hover_background = {43, 87, 127, 255}
		btn.border_color = {55, 58, 64, 255}

		if b.enabled == false then
			btn:set_enabled(false)
		end

		btn.on_press = function()
			if b.on_press then
				b.on_press()
			end
		end

		panel:add_child(btn)

		x = x + btn_w + btn_gap
	end
end

function PluginManagerView:_hide_pack_confirm()
	if self._pack_confirm_layer then
		local parent = self._pack_confirm_layer.parent

		if parent then
			parent:remove_child(self._pack_confirm_layer)
		end

		self._pack_confirm_layer = nil
	end
end

-- ─────────────────────────────────────────────
-- 本地分组创建/编辑弹层（两栏编辑器：候选栏 + 已选栏 + 搜索 + 排他）
-- ─────────────────────────────────────────────
--- 打开分组编辑器（pack_cfg=nil 表示新建本地分组）
function PluginManagerView:_open_group_editor(pack_cfg)
	self:_hide_group_editor()

	local rs = GGLabel.static.ref_h / REF_H
	local bw, bh = self.back.size.x, self.back.size.y
	local layer = KView:new(V.v(bw, bh))

	self.back:add_child(layer)

	self._group_editor_layer = layer
	self._group_editor_base = pack_cfg
	self._group_editor_entry = (pack_cfg and pack_cfg.entry) or nil
	self._group_editor_name = (pack_cfg and pack_cfg.name) or ""
	self._group_editor_members = {}
	self._group_editor_order = {}

	if pack_cfg then
		for _, entry in ipairs(plugin_packs.entries_of(pack_cfg)) do
			self._group_editor_members[entry] = true
			self._group_editor_order[#self._group_editor_order + 1] = entry
		end
	end

	self._group_editor_search = ""
	self._group_editor_cat = "all"
	self._group_editor_tag = "other"

	if pack_cfg and type(pack_cfg.category) == "string" and pack_cfg.category ~= "" then
		for _, tag_opt in ipairs(CATEGORY_OPTIONS) do
			if tag_opt.value == pack_cfg.category then
				self._group_editor_tag = pack_cfg.category

				break
			end
		end
	end

	local ts = self._dl_touch_scale or 1
	local pad = 18
	local pw = bw
	local ph = bh
	local title_h = math.max(30, math.floor(34 * ts + 0.5))
	local name_h = math.max(36, math.floor(42 * ts + 0.5))
	local err_h = 24
	local search_h = math.max(30, math.floor(36 * ts + 0.5))
	local header_h = math.max(22, math.floor(26 * ts + 0.5))
	local btn_h = math.max(36, math.floor(42 * ts + 0.5))
	local y = 12
	local title_y = y
	local name_y = title_y + title_h + 6
	local gcat_h = math.max(24, math.floor(28 * ts + 0.5))
	local gcat_y = name_y + name_h + 6
	local err_y = gcat_y + gcat_h + 2
	local search_y = err_y + err_h + 2
	local cat_h = math.max(26, math.floor(30 * ts + 0.5))
	local cat_y = search_y + search_h + 8
	local header_y = cat_y + cat_h + 8
	local list_top = header_y + header_h + 6
	local bar_h = btn_h + 22
	local list_h = math.max(160, ph - list_top - bar_h)
	local panel = KView:new(V.v(pw, ph))

	panel.colors.background = {26, 27, 30, 255}
	panel.anchor = V.v(0, 0)
	panel.pos = V.v(0, 0)
	panel.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, pw, ph, 0, 0}
	}

	layer:add_child(panel)

	self._group_editor_panel = panel

	local is_new = pack_cfg == nil
	local title = PluginLabel:new(V.v(pw - 120, title_h))

	title.font_name = "h"
	title.font_size = 15 * rs
	title.text_align = "left"
	title.vertical_align = "middle"
	title.colors.text = {242, 247, 252, 255}
	title.text = is_new and _("PLUGIN_MGR_GROUP_EDITOR_NEW_TITLE") or _("PLUGIN_MGR_GROUP_EDITOR_EDIT_TITLE")
	title.pos = V.v(pad, title_y)

	panel:add_child(title)

	local header_rule = KView:new(V.v(pw - pad * 2, 1))

	header_rule.pos = V.v(pad, title_y + title_h + 2)
	header_rule.colors.background = {55, 58, 64, 255}

	panel:add_child(header_rule)

	local close_btn = PluginActionButton:new("×", V.v(title.size.y, title.size.y))

	close_btn.hint = _("LAUNCHER_CLOSE")
	close_btn.pos = V.v(pw - pad - title_h / 2, title_y + title_h / 2)

	close_btn:set_anchor_to_center()

	close_btn.on_press = function()
		self:_hide_group_editor()
	end

	panel:add_child(close_btn)

	-- 分组名称输入框（responder 归还规范与 PluginSearchBox 一致）
	self._group_name_box = PluginSearchBox:new({
		width = pw - pad * 2,
		height = name_h,
		controller = self._controller,
		placeholder = _("PLUGIN_MGR_GROUP_EDITOR_NAME_HINT"),
		on_change = function(text)
			self._group_editor_name = utf8_util.sub(utf8_util.sanitize(text), 40)

			if self._group_editor_error then
				self._group_editor_error.text = ""
			end
		end,
		on_submit = nil
	})
	self._group_name_box.pos = V.v(pad, name_y)

	panel:add_child(self._group_name_box)
	self._group_name_box:set_text(self._group_editor_name)

	-- 可选中 chip 的蓝色高亮：选中态主色；悬停时背景变亮（利用按钮自身 _hover）
	local function chip_sel(btn, sel)
		btn._chip_selected = sel

		if sel then
			btn.colors.background = btn._hover and {52, 124, 182, 255} or {36, 96, 149, 255}
			btn._label.colors.text = {244, 249, 255, 255}
		else
			btn:_refresh()
		end
	end

	local function bind_chip(btn)
		function btn:on_enter()
			btn._hover = true

			chip_sel(btn, btn._chip_selected == true)
		end

		function btn:on_exit()
			btn._hover = false

			chip_sel(btn, btn._chip_selected == true)
		end
	end

	-- 分组分类标签（tag）：左侧小字标签与 chips 同一行（不换行）
	-- 中文「分类」约 37 单位；英文 "Category" 约 69 单位，56 会让它被 fit 缩字号，故按文本实测宽度留位
	local gcat_lbl_w = 56
	local gcat_lbl = PluginLabel:new(V.v(gcat_lbl_w, gcat_h))

	gcat_lbl.font_name = "body"
	gcat_lbl.font_size = 11 * rs
	gcat_lbl.text_align = "left"
	gcat_lbl.vertical_align = "middle"
	gcat_lbl.fit_lines = 1
	gcat_lbl.fit_size = true
	gcat_lbl.colors.text = {182, 198, 215, 255}
	gcat_lbl.text = _("PLUGIN_MGR_GROUP_EDITOR_CATEGORY_LABEL")
	-- 分类标签按文本实测宽度留位（KLabel 里 text_size 与 size 是同一张量，
	-- 与 all/gg_views.lua:800 的 `l.size.x = l:get_text_width(l.text)` 做法一致）
	gcat_lbl_w = math.max(gcat_lbl_w, math.ceil(gcat_lbl:get_text_width(gcat_lbl.text) + 6))
	gcat_lbl.size.x = gcat_lbl_w
	gcat_lbl.pos = V.v(pad, gcat_y)

	panel:add_child(gcat_lbl)

	local gcat_opts = {}

	for _index, o in ipairs(CATEGORY_OPTIONS) do
		if o.value ~= "all" then
			gcat_opts[#gcat_opts + 1] = o
		end
	end

	local gcat_gap = 4
	local gcat_btn_w = math.max(40, math.floor((pw - pad * 2 - gcat_lbl_w - (#gcat_opts - 1) * gcat_gap) / #gcat_opts))
	local gcat_btns = {}

	local function refresh_gcat()
		for _, b in ipairs(gcat_btns) do
			chip_sel(b, b._gcat_value == self._group_editor_tag)
		end
	end

	do
		local gx = pad + gcat_lbl_w

		for _index, o in ipairs(gcat_opts) do
			local b = PluginActionButton:new(_(o.label), V.v(gcat_btn_w, gcat_h))

			b.pos = V.v(gx, gcat_y)
			b._gcat_value = o.value

			bind_chip(b)

			b.on_press = function()
				S:queue("GUIButtonCommon")
				self:_blur_group_inputs()

				self._group_editor_tag = b._gcat_value

				refresh_gcat()
			end

			panel:add_child(b)

			gcat_btns[#gcat_btns + 1] = b
			gx = gx + gcat_btn_w + gcat_gap
		end
	end

	refresh_gcat()

	self._refresh_tag_cats = refresh_gcat
	-- 校验错误提示
	self._group_editor_error = PluginLabel:new(V.v(pw - pad * 2, err_h))
	self._group_editor_error.font_name = "body"
	self._group_editor_error.font_size = 12 * rs
	self._group_editor_error.text_align = "left"
	self._group_editor_error.vertical_align = "middle"
	self._group_editor_error.colors.text = {255, 150, 130, 255}
	self._group_editor_error.text = ""
	self._group_editor_error.pos = V.v(pad, err_y)

	panel:add_child(self._group_editor_error)

	-- 候选过滤搜索框（过滤左栏候选，口径与本地插件列表一致：名称/简介/作者/entry）
	self._group_search_box = PluginSearchBox:new({
		width = pw - pad * 2,
		height = search_h,
		controller = self._controller,
		placeholder = _("PLUGIN_MGR_GROUP_EDITOR_SEARCH_HINT"),
		on_change = function(text)
			self._group_editor_search = string.lower(utf8_util.sanitize(text or ""))

			self:_render_group_candidates()
		end,
		on_submit = nil
	})
	self._group_search_box.pos = V.v(pad, search_y)

	panel:add_child(self._group_search_box)

	-- 两个输入框互斥：任一获焦时另一失焦；任何离开输入的操作统一失焦，避免光标闪烁
	self._group_name_box._group_sibling_box = self._group_search_box
	self._group_search_box._group_sibling_box = self._group_name_box

	for _, box in ipairs({self._group_name_box, self._group_search_box}) do
		local orig_click = box.on_click

		box.on_click = function(sb)
			local sib = sb._group_sibling_box

			if sib then
				sib:set_focused(false)
			end

			if orig_click then
				orig_click(sb)
			end
		end
	end

	-- 分类筛选行：按插件分类过滤左栏候选（与本地插件列表的分类口径一致）
	local cat_gap = 4
	local cat_btn_w = math.max(42, math.floor((pw - pad * 2 - (#CATEGORY_OPTIONS - 1) * cat_gap) / #CATEGORY_OPTIONS))
	local cat_btns = {}

	local function refresh_cat_btns()
		for _, b in ipairs(cat_btns) do
			chip_sel(b, b._cat_value == self._group_editor_cat)
		end
	end

	do
		local cx = pad

		for _index, opt in ipairs(CATEGORY_OPTIONS) do
			local b = PluginActionButton:new(_(opt.label), V.v(cat_btn_w, cat_h))

			b.pos = V.v(cx, cat_y)
			b._cat_value = opt.value

			bind_chip(b)

			b.on_press = function()
				S:queue("GUIButtonCommon")
				self:_blur_group_inputs()

				self._group_editor_cat = b._cat_value

				refresh_cat_btns()
				self:_render_group_candidates()
			end

			panel:add_child(b)

			cat_btns[#cat_btns + 1] = b
			cx = cx + cat_btn_w + cat_gap
		end
	end

	refresh_cat_btns()

	self._refresh_pick_cats = refresh_cat_btns

	-- 两栏布局：左「可加入的插件」/ 右「已在分组中的插件」
	local col_gap = 16
	local col_w = math.floor((pw - pad * 2 - col_gap) / 2)
	local col_lx = pad
	local col_rx = col_lx + col_w + col_gap

	local function col_header(text, x)
		local lbl = PluginLabel:new(V.v(col_w, header_h))

		lbl.font_name = "body"
		lbl.font_size = 12 * rs
		lbl.text_align = "left"
		lbl.vertical_align = "middle"
		lbl.colors.text = {182, 198, 215, 255}
		lbl.text = text
		lbl.pos = V.v(x, header_y)

		panel:add_child(lbl)
	end

	col_header(_("PLUGIN_MGR_GROUP_EDITOR_AVAILABLE"), col_lx)
	col_header(_("PLUGIN_MGR_GROUP_EDITOR_MEMBERS"), col_rx)

	local function make_list(x)
		local list = KScrollList:new(V.v(col_w, list_h))

		enable_row_culling(list)

		list.pos = V.v(x, list_top)
		list.drag_scroll_threshold = IS_TOUCH_UI and 20 or 6
		list.scroll_amount = 50
		list.colors.scroller_background = {26, 27, 30, 255}
		list.colors.scroller_foreground = {104, 110, 121, 255}

		if self._controller.launcher_wide_layout then
			list:set_scroller_size(20, 6)
		else
			list:set_scroller_size(16, 4)
		end

		panel:add_child(list)

		return list
	end

	self._group_editor_list_l = make_list(col_lx)
	self._group_editor_list_r = make_list(col_rx)

	-- 底部按钮：取消居左下角、保存居右下角
	local bottom_y = ph - 12 - btn_h
	local footer_rule = KView:new(V.v(pw - pad * 2, 1))

	footer_rule.pos = V.v(pad, bottom_y - 10)
	footer_rule.colors.background = {55, 58, 64, 255}

	panel:add_child(footer_rule)

	local btn_w = 112
	local cancel_btn = PluginActionButton:new(_("Cancel"), V.v(btn_w, btn_h))

	cancel_btn.pos = V.v(pad, bottom_y)
	cancel_btn.on_press = function()
		S:queue("GUIButtonCommon")
		self:_hide_group_editor()
	end

	panel:add_child(cancel_btn)

	local save_btn = PluginActionButton:new(_("PLUGIN_MGR_BTN_SAVE"), V.v(btn_w, btn_h))

	save_btn.pos = V.v(pw - pad - btn_w, bottom_y)
	save_btn.default_background = {36, 96, 149, 255}
	save_btn.hover_background = {52, 124, 182, 255}
	save_btn.foreground = {255, 255, 255, 255}
	save_btn:_refresh()
	save_btn.on_press = function()
		S:queue("GUIButtonCommon")
		self:_group_editor_save()
	end

	panel:add_child(save_btn)
	self:_render_group_candidates()
	self:_render_group_members()
end

--- 生成不冲突的分组 entry（"group_" + 时间戳；冲突追加序号，保证不与任何分组/插件 entry 冲突）
function PluginManagerView:_gen_group_entry()
	local base = "group_" .. tostring(os.time())

	local function taken(entry)
		if self.local_by_entry[entry] then
			return true
		end

		for _, r in ipairs(self.local_packs) do
			if r.entry == entry then
				return true
			end
		end

		return false
	end

	local candidate = base
	local n = 0

	while taken(candidate) do
		n = n + 1
		candidate = base .. "_" .. n
	end

	return candidate
end

--- 构建单行成员/候选行（两栏共用：显示名 + entry + 右侧动作按钮）
function PluginManagerView:_make_group_pick_row(opts)
	local rs = GGLabel.static.ref_h / REF_H
	local row_h = opts.row_h or 46
	local is_member = opts.member == true
	-- 右区宽度：member 模式 = 启用态开关(92) + 移除(72)；普通模式 = 单一动作按钮
	local right_zone = is_member and 172 or (opts.btn_w + 24)
	local row = KView:new(V.v(opts.list_w, row_h))

	row.colors.background = {37, 38, 43, 255}
	row.shape = {
		name = "rectangle",
		args = {"fill", 0, 0, opts.list_w, row_h, 8, 8}
	}
	row.propagate_on_down = true
	row.propagate_on_up = true
	row.propagate_on_touch_down = true
	row.propagate_on_touch_up = true
	row.propagate_on_touch_move = true

	local text_w = math.max(120, opts.list_w - right_zone - 22)
	local name_y = is_member and 5 or 3
	local name_lbl = PluginLabel:new(V.v(text_w, 22))

	name_lbl.font_name = "body"
	name_lbl.font_size = 13 * rs
	name_lbl.text_align = "left"
	name_lbl.vertical_align = "middle"
	name_lbl.colors.text = {242, 247, 252, 255}
	name_lbl.text = utf8_util.sanitize(opts.name)
	name_lbl.fit_lines = 1
	name_lbl.fit_size = true
	name_lbl.pos = V.v(14, name_y)

	row:add_child(name_lbl)

	local entry_y = is_member and 27 or 27
	local entry_lbl = PluginLabel:new(V.v(text_w, 16))

	entry_lbl.font_name = "body"
	entry_lbl.font_size = 10 * rs
	entry_lbl.text_align = "left"
	entry_lbl.vertical_align = "middle"
	entry_lbl.colors.text = {144, 146, 150, 255}
	entry_lbl.text = utf8_util.sanitize(opts.entry)
	entry_lbl.fit_lines = 1
	entry_lbl.fit_size = true
	entry_lbl.pos = V.v(14, entry_y)

	row:add_child(entry_lbl)

	if is_member then
		-- 成员行：顶部为启用/停用开关（同时展示插件当前开关状态），底部为移除
		local state_toggle = PluginToggleButton:new(opts.member_enabled ~= false, V.v(92, 26), 14)

		state_toggle.pos = V.v(opts.list_w - 12 - 92, 4)
		state_toggle.anchor = V.v(0, 0)
		state_toggle.on_change = function(_, v)
			if opts.on_toggle then
				opts.on_toggle(v)
			end
		end

		row:add_child(state_toggle)

		local remove_btn = PluginActionButton:new(_("PLUGIN_MGR_BTN_REMOVE"), V.v(72, 26))

		remove_btn.pos = V.v(opts.list_w - 12 - 72, row_h - 26 - 4)
		remove_btn.on_press = function()
			if opts.on_press then
				opts.on_press()
			end
		end

		row:add_child(remove_btn)
	else
		local btn = PluginActionButton:new(opts.btn_text, V.v(opts.btn_w, 30))

		btn.pos = V.v(opts.list_w - opts.btn_w - 12, (row_h - 30) / 2)
		btn.on_press = function()
			if opts.on_press then
				opts.on_press()
			end
		end

		row:add_child(btn)
	end

	return row
end

--- 重建左栏候选（搜索过滤 + 排他：已在其它分组的本地插件不出现；本组已有成员不出现）
function PluginManagerView:_render_group_candidates()
	local list = self._group_editor_list_l

	if not list or not self._group_editor_layer then
		return
	end

	if self._refresh_tag_cats then
		self._refresh_tag_cats()
	end

	if self._refresh_pick_cats then
		self._refresh_pick_cats()
	end

	local rs = GGLabel.static.ref_h / REF_H
	local saved_scroll = list.scroll_origin_y or 0

	list:clear_rows()

	local list_w = list.size.x - list.scroller_width - 2 * list.scroller_margin

	if #self.local_plugins == 0 then
		local lbl = PluginLabel:new(V.v(list_w, 40))

		lbl.font_name = "body"
		lbl.font_size = 13 * rs
		lbl.text_align = "center"
		lbl.colors.text = {182, 198, 215, 255}
		lbl.text = _("PLUGIN_MGR_GROUP_EDITOR_NO_LOCAL_PLUGINS")

		list:add_row(lbl)

		return
	end

	local editing_entry = self._group_editor_entry
	local q = self._group_editor_search and self._group_editor_search ~= "" and self._group_editor_search
	local candidates = {}

	for _, pd in ipairs(self.local_plugins) do
		local entry = utf8_util.sanitize(pd.config.entry)

		if entry ~= "" and not self._group_editor_members[entry] then
			-- 排他性：已属于其它分组的本地插件不进入候选
			if not self:_member_in_other_group(entry, editing_entry) then
				local pcfg = pd.config or {}
				local cat = pcfg.category

				if self._group_editor_cat and self._group_editor_cat ~= "all" and cat ~= self._group_editor_cat then
					goto continue
				end

				if q then
					local cfg = pcfg

					local function mhit(v)
						return v and (string.lower(utf8_util.sanitize(tostring(v))):find(q, 1, true)) ~= nil
					end

					local hit = mhit(cfg.name) or mhit(cfg.desc) or mhit(cfg.by) or mhit(entry)

					if not hit then
						goto continue
					end
				end

				candidates[#candidates + 1] = {
					pd = pd,
					entry = entry
				}
			end
		end

		::continue::
	end

	table.sort(candidates, function(a, b)
		local na = (a.pd.config and a.pd.config.name) or a.entry
		local nb = (b.pd.config and b.pd.config.name) or b.entry

		if tostring(na) ~= tostring(nb) then
			return tostring(na) < tostring(nb)
		end

		return a.entry < b.entry
	end)

	if #candidates == 0 then
		local lbl = PluginLabel:new(V.v(list_w, 40))

		lbl.font_name = "body"
		lbl.font_size = 13 * rs
		lbl.text_align = "center"
		lbl.colors.text = {182, 198, 215, 255}
		lbl.text = q and _("PLUGIN_MGR_GROUP_EDITOR_NO_MATCH") or _("PLUGIN_MGR_GROUP_EDITOR_NO_AVAILABLE")

		list:add_row(lbl)

		return
	end

	local ts_row = self._dl_touch_scale or 1
	local row_h = math.max(46, math.floor(50 * ts_row + 0.5))

	for _i, cand in ipairs(candidates) do
		local pd = cand.pd
		local name = (pd.config and pd.config.name) or cand.entry
		local row = self:_make_group_pick_row({
			list_w = list_w,
			row_h = row_h,
			name = tostring(name),
			entry = cand.entry,
			btn_text = _("PLUGIN_MGR_BTN_ADD"),
			btn_w = 76,
			on_press = function()
				self:_blur_group_inputs()

				self._group_editor_members[cand.entry] = true
				self._group_editor_order[#self._group_editor_order + 1] = cand.entry

				self:_render_group_candidates()
				self:_render_group_members()
			end
		})

		list:add_row(row)
		list:add_row(KVirtualView:new(V.v(list_w, 4)))
	end

	local max_scroll = -(list._bottom_y - list.size.y)

	list.scroll_origin_y = km.clamp(max_scroll, 0, saved_scroll)
end

--- 重建右栏成员（按 _group_editor_order 即加入顺序展示）
function PluginManagerView:_render_group_members()
	local list = self._group_editor_list_r

	if not list or not self._group_editor_layer then
		return
	end

	if self._refresh_tag_cats then
		self._refresh_tag_cats()
	end

	if self._refresh_pick_cats then
		self._refresh_pick_cats()
	end

	local rs = GGLabel.static.ref_h / REF_H
	local saved_scroll = list.scroll_origin_y or 0

	list:clear_rows()

	local list_w = list.size.x - list.scroller_width - 2 * list.scroller_margin
	local order = self._group_editor_order or {}

	if #order == 0 then
		local lbl = PluginLabel:new(V.v(list_w, 40))

		lbl.font_name = "body"
		lbl.font_size = 13 * rs
		lbl.text_align = "center"
		lbl.colors.text = {182, 198, 215, 255}
		lbl.text = _("PLUGIN_MGR_GROUP_EDITOR_NO_MEMBERS")

		list:add_row(lbl)

		return
	end

	local ts_row = self._dl_touch_scale or 1
	local row_h = math.max(66, math.floor(70 * ts_row + 0.5))

	for _, entry in ipairs(order) do
		local pd = self.local_by_entry[entry]
		local name = (pd and pd.config and pd.config.name) or entry
		local enabled = pd and pd.config and pd.config.enabled or false
		local row = self:_make_group_pick_row({
			list_w = list_w,
			row_h = row_h,
			name = tostring(name),
			entry = entry,
			member = true,
			member_enabled = enabled,
			on_toggle = function(v)
				self:_blur_group_inputs()

				-- 直接修改该成员插件的开关（内存 + unsaved，主界面点「应用」生效）
				local mpd = self.local_by_entry[entry]

				if mpd and mpd.config then
					mpd.config.enabled = v

					if v then
						mpd.config.last_used_at = os.time()
					end

					self._unsaved_changes = self:_check_unsaved()

					self:_refresh_apply_buttons()
				end
			end,
			on_press = function()
				self:_blur_group_inputs()

				self._group_editor_members[entry] = nil

				table.removeobject(self._group_editor_order, entry)
				self:_render_group_candidates()
				self:_render_group_members()
			end
		})

		list:add_row(row)
		list:add_row(KVirtualView:new(V.v(list_w, 4)))
	end

	local max_scroll = -(list._bottom_y - list.size.y)

	list.scroll_origin_y = km.clamp(max_scroll, 0, saved_scroll)
end

--- 编辑器内统一失焦（点按钮/动作前调用，防止输入条残留闪烁）
function PluginManagerView:_blur_group_inputs()
	if self._group_name_box then
		self._group_name_box:set_focused(false)
	end

	if self._group_search_box then
		self._group_search_box:set_focused(false)
	end
end

--- 保存分组（新建/改名/成员更新）→ 写 packs/<entry>/pack.lua → 收敛
function PluginManagerView:_group_editor_save()
	self:_blur_group_inputs()

	local name = self._group_editor_name or ""

	name = string.trim(name)

	if name == "" then
		self._group_editor_error.text = _("PLUGIN_MGR_GROUP_EDITOR_ERR_NAME_REQUIRED")

		return
	end

	if utf8_util.sub(name, 41) ~= name then
		self._group_editor_error.text = _("PLUGIN_MGR_GROUP_EDITOR_ERR_NAME_TOO_LONG")

		return
	end

	local entry = self._group_editor_entry

	-- 重名校验（分组间唯一）
	for _i, row in ipairs(self.local_packs) do
		local cfg = row.cfg

		if cfg and row.entry ~= entry and (cfg.name or "") == name then
			self._group_editor_error.text = string.format(_("PLUGIN_MGR_GROUP_EDITOR_ERR_NAME_EXISTS"), utf8_util.sub(name, 20))

			return
		end
	end

	-- 收集成员：按右栏当前顺序（过滤掉编辑期间已不存在的插件目录）
	local order = {}

	for _, mentry in ipairs(self._group_editor_order or {}) do
		local pd = self.local_by_entry[mentry]

		if pd then
			order[#order + 1] = mentry
		end
	end

	local is_new = entry == nil

	if is_new then
		entry = self:_gen_group_entry()
	end

	-- 精简 schema：entry + name + members 有序数组（冗余字段不再写入）
	local cfg = {
		entry = entry,
		name = name,
		members = order
	}

	-- 编辑旧文件时若带简介，保留展示（新格式不再写 desc）
	if not is_new and type(self._group_editor_base) == "table" and type(self._group_editor_base.desc) == "string" and self._group_editor_base.desc ~= "" then
		cfg.desc = self._group_editor_base.desc
	end

	-- 分组分类 tag：仅非 other 时写入（缺省视为 other）
	if self._group_editor_tag and self._group_editor_tag ~= "other" then
		cfg.category = self._group_editor_tag
	end

	local wok = plugin_packs.save(entry, cfg)

	if not wok then
		self._group_editor_error.text = _("PLUGIN_MGR_GROUP_EDITOR_ERR_WRITE")

		return
	end

	self:_hide_group_editor()
	self:_reload_local_packs()
	self:_render_current_list()
	self:_set_status(string.format(is_new and _("PLUGIN_MGR_STATUS_GROUP_CREATED") or _("PLUGIN_MGR_STATUS_GROUP_SAVED"), name), 0)
end

--- 关闭分组编辑器（归还键盘/搜索框 responder）
function PluginManagerView:_hide_group_editor()
	self._refresh_tag_cats = nil
	self._refresh_pick_cats = nil

	self:_blur_group_inputs()

	if self._group_name_box then
		self._group_name_box = nil
	end

	if self._group_search_box then
		self._group_search_box = nil
	end

	if self._group_editor_layer then
		local parent = self._group_editor_layer.parent

		if parent then
			parent:remove_child(self._group_editor_layer)
		end

		self._group_editor_layer = nil
	end

	self._group_editor_base = nil
	self._group_editor_entry = nil
	self._group_editor_members = nil
	self._group_editor_order = nil
	self._group_editor_search = ""
	self._group_editor_list = nil
	self._group_editor_list_l = nil
	self._group_editor_list_r = nil
	self._group_editor_panel = nil
	self._group_editor_error = nil
end

return PluginManagerView
