-- chunkname: @./all/gui_utils.lua
local GU = {}
local E = require("entity_db")
local S = require("sound_db")
local band = require("bit").band
local I = require("lib.klove.image_db")
local V = require("lib.klua.vector")
local v = V.v
local G = love.graphics

local content_bbox_cache = {}

function GU.queue_button_click()
	S:queue("GUIButtonCommon")
end

-- 测量图集帧 ss 中不透明内容（可见像素）相对 quad 的位置与大小（单位：图集像素），并缓存到 ss 上。
-- 带大量透明边的移植图（插件大图、半身像）需要以可见内容为准做缩放/居中，否则会按整个 quad 算错。
-- 返回 {off = v(x, y), visible = v(w, h)}；off 为可见内容左上角相对 quad 原点的偏移。
function GU.measure_sprite_content(ss)
	local cache_key = ss.id and (ss.id * 4294967296 + ss.generation) or ss
	local cached = content_bbox_cache[cache_key]

	if cached then
		return cached
	end

	local _, _, qw, qh = ss.quad:getViewport()
	local image = qw > 0 and qh > 0 and I:i(ss.atlas)
	local off, visible

	if not image then
		off, visible = v(0, 0), v(math.max(1, qw), math.max(1, qh))
	else
		local N = 64
		local sx, sy = N / qw, N / qh
		local prev_canvas = G.getCanvas()
		-- dpiscale=1：安卓高 DPI 下 newCanvas 会产生 N*dpi 的物理缓冲，
		-- 而下面的 getPixel 按 [0,N) 逻辑坐标读取，不加会只扫到左上角一小块，导致测量错误。
		local canvas = G.newCanvas(N, N, {
			dpiscale = 1
		})

		G.push("all")
		G.setCanvas(canvas)
		G.clear(0, 0, 0, 0)
		G.setColor(1, 1, 1, 1)
		G.draw(image, ss.quad, 0, 0, 0, sx, sy)
		G.setCanvas(prev_canvas)
		G.pop()

		local data = G.readbackTexture(canvas)

		canvas:release()

		local x0, y0, x1, y1 = N, N, -1, -1

		for y = 0, N - 1 do
			for x = 0, N - 1 do
				local _, _, _, a = data:getPixel(x, y)

				if a > 0.1 then
					if x < x0 then
						x0 = x
					end
					if x > x1 then
						x1 = x
					end
					if y < y0 then
						y0 = y
					end
					if y > y1 then
						y1 = y
					end
				end
			end
		end

		data:release()

		if x1 < x0 then
			off, visible = v(0, 0), v(qw, qh)
		else
			off = v(x0 / sx, y0 / sy)
			visible = v((x1 - x0 + 1) / sx, (y1 - y0 + 1) / sy)
		end
	end

	cached = {
		off = off,
		visible = visible
	}
	content_bbox_cache[cache_key] = cached

	return cached
end

--- 把 view 的可见内容等比缩放到 box_w x box_h。
--- cover=true 时按铺满目标框缩放（多出的部分由调用方裁剪）；否则按完整放入目标框缩放。
--- 返回渲染后的可见内容尺寸与左上角偏移（偏移已包含 trim，用于把内容居中到目标框）。
---@return number w
---@return number h
---@return number off_x
---@return number off_y
function GU.fit_sprite_content(view, box_w, box_h, cover)
	local ss = view.image_ss or (view.image_name and I:s(view.image_name))

	if not ss then
		return 0, 0, 0, 0
	end

	local b = GU.measure_sprite_content(ss)
	local ref = (ss.ref_scale or 1) * (view.image_scale or 1)
	local vis_w = math.max(1, b.visible.x * ref)
	local vis_h = math.max(1, b.visible.y * ref)
	local s

	if cover then
		s = math.max(box_w / vis_w, box_h / vis_h)
	else
		s = math.min(box_w / vis_w, box_h / vis_h)
	end

	view.scale.x, view.scale.y = s, s

	local trim = ss.trim or {
		[0] = 0,
		[1] = 0
	}
	local off_x = (trim[0] + b.off.x) * ref * s
	local off_y = (trim[1] + b.off.y) * ref * s

	return vis_w * s, vis_h * s, off_x, off_y
end

function GU.lives_desc(v)
	if not v or type(v) ~= "number" then
		return _("None")
	elseif v < 2 then
		return string.format(_("%d Life"), v)
	else
		return string.format(_("%d Lives"), v)
	end
end

-- Only used in dove, so just in Chinese for quickness
function GU.armor_value_desc_detailed(v, immune)
	if immune then
		return _("Immune")
	end
	if not v or type(v) ~= "number" or v <= 0 then
		return _("None")
	end
	return string.format("%d", v * 100)
end

function GU.armor_value_desc(v, short)
	local pref = short and "CArmorSmall" or "CArmor"

	if not v or type(v) ~= "number" then
		return _(pref .. "0")
	elseif v >= 1 then
		return _(pref .. "9")
	elseif v > 0.9 then
		return _(pref .. "4")
	elseif v >= 0.61 then
		return _(pref .. "3")
	elseif v >= 0.31 then
		return _(pref .. "2")
	elseif v >= 0.01 then
		return _(pref .. "1")
	else
		return _(pref .. "0")
	end
end

function GU.cooldown_value_desc(v)
	if not v or type(v) ~= "number" then
		return "-"
	elseif v >= 3 then
		return _("CReload_1")
	elseif v >= 2 then
		return _("CReload0")
	elseif v >= 1.5 then
		return _("CReload1")
	elseif v >= 0.8 then
		return _("CReload2")
	elseif v >= 0.5 then
		return _("CReload3")
	else
		return _("CReload4")
	end
end

function GU.cooldown_value_desc_detailed(v)
	if not v or type(v) ~= "number" then
		return "-"
	else
		return string.format("%.2f s", v)
	end
end

function GU.speed_value_desc(v)
	if not v or type(v) ~= "number" then
		return _("None")
	elseif v >= 80 then
		return _("CSpeed4")
	elseif v >= 60 then
		return _("CSpeed3")
	elseif v >= 45 then
		return _("CSpeed2")
	elseif v >= 21 then
		return _("CSpeed1")
	elseif v >= 16 then
		return _("CSpeed0")
	elseif v >= 12 then
		return _("CSpeed_1")
	else
		return _("CSpeed_2")
	end
end

function GU.range_value_desc(v)
	if not v or type(v) ~= "number" then
		return _("None")
	end

	v = v * 2

	if v >= 520 then
		return _("CRange5")
	elseif v >= 460 then
		return _("CRange4")
	elseif v >= 400 then
		return _("CRange3")
	elseif v >= 360 then
		return _("CRange2")
	elseif v >= 320 then
		return _("CRange1")
	else
		return _("CRange0")
	end
end

function GU.damage_value_desc(min, max)
	if min and max and max > 0 then
		return string.format("%i-%i", min, max)
	else
		return _("None")
	end
end

function GU.damage_value_and_cooldown_desc(min, max, cooldown)
	if not cooldown or cooldown <= 0 then
		if min and max and max > 0 then
			return string.format("%i-%i", min, max)
		else
			return _("None")
		end
	end

	if min and max and max > 0 then
		return string.format("%i-%i / %.1f", min, max, cooldown)
	else
		return string.format(_("GUI_UTILS_NONE_SLASH_FMT"), cooldown)
	end
end

function GU.difficulty_desc(i)
	if i == 1 then
		return _("LEVEL_SELECT_DIFFICULTY_CASUAL")
	elseif i == 2 then
		return _("LEVEL_SELECT_DIFFICULTY_NORMAL")
	elseif i == 3 then
		return _("LEVEL_SELECT_DIFFICULTY_VETERAN")
	elseif i == 4 then
		return _("LEVEL_SELECT_DIFFICULTY_IMPOSSIBLE")
	end
end

function GU.difficulty_completed_desc(i, short_version)
	if short_version then
		return GU.difficulty_desc(i)
	elseif i == 1 then
		return _("C_DIFFICULTY_EASY")
	elseif i == 2 then
		return _("C_DIFFICULTY_NORMAL")
	elseif i == 3 then
		return _("C_DIFFICULTY_HARD")
	elseif i == 4 then
		return _("C_DIFFICULTY_IMPOSSIBLE")
	end
end

function GU.incoming_wave_report(group, path_index, game_mode)
	local creep_count = {}

	for _, wave in pairs(group.waves) do
		if wave.path_index == path_index then
			for _, spawn in pairs(wave.spawns) do
				local ce, cc = spawn.creep, 0

				if spawn.creep_aux and spawn.max_same > 0 then
					for j = 1, spawn.max do
						if cc >= spawn.max_same then
							if not creep_count[ce] then
								creep_count[ce] = 0
							end

							creep_count[ce] = creep_count[ce] + cc
							ce = spawn.creep == ce and spawn.creep_aux or spawn.creep
							cc = 0
						end

						cc = cc + 1
					end
				else
					cc = spawn.max
				end

				if not creep_count[ce] then
					creep_count[ce] = 0
				end

				creep_count[ce] = creep_count[ce] + cc
			end
		end
	end

	local count = {}
	local has_flying = false

	for k, v in pairs(creep_count) do
		if v > 0 then
			local tpl = E:get_template(k)
			local i18n_key = (tpl.info.i18n_key or string.upper(k)) .. "_NAME"

			has_flying = has_flying or band(tpl.vis.flags, F_FLYING) ~= 0
			count[i18n_key] = (count[i18n_key] or 0) + v
		end
	end

	local out = {}

	for k, v in pairs(count) do
		if game_mode == GAME_MODE_IRON then
			table.insert(out, string.format("%s ??", _(k)))
		else
			table.insert(out, string.format("%s x %i", _(k), v))
		end
	end

	return table.concat(out, "\n"), has_flying
end

local V = require("lib.klua.vector")
local v = V.v

function GU.rounded_rectangle(x, y, width, height, segments, tip_offset, custom_scale, tip_length, tip_lean)
	local border = 6 * custom_scale
	local vector = v(-border, 0)
	local angle_steps = math.pi * 0.5 / segments
	local asCos = math.cos(angle_steps)
	local asSin = math.sin(angle_steps)
	local corner_x = x + border
	local corner_y = y + border
	local vertices = {"fill"}
	local tip_start

	local function roundedCorner()
		table.insert(vertices, vector.x + corner_x)
		table.insert(vertices, vector.y + corner_y)

		for i = 1, segments do
			asCos = math.cos(angle_steps * i)
			asSin = math.sin(angle_steps * i)

			local rx = vector.x * asCos - vector.y * asSin
			local ry = vector.x * asSin + vector.y * asCos

			table.insert(vertices, rx + corner_x)
			table.insert(vertices, ry + corner_y)
		end
	end

	if tip_offset and tip_offset.y == 0 then
		table.insert(vertices, x + tip_offset.x)
	else
		table.insert(vertices, x + width * 0.5)
	end

	table.insert(vertices, y)

	corner_x = x + width - border
	corner_y = y + border
	vector.x = 0
	vector.y = -border

	roundedCorner()

	if tip_offset then
		local tip_radius = 4 * custom_scale
		local tip_height = tip_length or 9 * custom_scale

		corner_x = x + width - border
		corner_y = y + height - border
		vector.x = border
		vector.y = 0

		if tip_offset.y ~= 0 then
			tip_start = #vertices + 1
			table.insert(vertices, x + width)
			table.insert(vertices, y + tip_offset.y - tip_radius)
			table.insert(vertices, x + width + tip_height)
			table.insert(vertices, y + tip_offset.y + (tip_lean or 0))
			table.insert(vertices, x + width)
			table.insert(vertices, y + tip_offset.y + tip_radius)
			roundedCorner()
		else
			roundedCorner()
			tip_start = #vertices + 1
			table.insert(vertices, x + tip_offset.x + tip_radius)
			table.insert(vertices, y + height)
			table.insert(vertices, x + tip_offset.x + (tip_lean or 0))
			table.insert(vertices, y + height + tip_height)
			table.insert(vertices, x + tip_offset.x - tip_radius)
			table.insert(vertices, y + height)
		end
	else
		table.insert(vertices, x + width)
		table.insert(vertices, y + height - 7 * custom_scale)
		table.insert(vertices, x + width + 3 * custom_scale)
		table.insert(vertices, y + height + 3 * custom_scale)
		table.insert(vertices, x + width - 7 * custom_scale)
		table.insert(vertices, y + height)
	end

	corner_x = x + border
	corner_y = y + height - border
	vector.x = 0
	vector.y = border

	roundedCorner()

	corner_x = x + border
	corner_y = y + border
	vector.x = -border
	vector.y = 0

	roundedCorner()

	return vertices, tip_start
end

return GU
