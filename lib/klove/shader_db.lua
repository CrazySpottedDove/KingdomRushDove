-- chunkname: @./lib/klove/shader_db.lua
local log = require("lib.klua.log"):new("shader_db")
local FS = love.filesystem
local shader_db = {}

local function is_file(path)
	local info = love.filesystem.getInfo(path)

	return info and info.type == "file"
end

function shader_db:init(shader_path, preload)
	self.path = shader_path
	self.shaders = {}
	self.names = {}
	self.programs = {}
	self.sources = {}

	if preload then
		local files = FS.getDirectoryItems(self.path)

		for i = 1, #files do
			local name = files[i]
			local f = self.path .. "/" .. name

			if is_file(f) and string.match(f, ".c$") then
				self:get(string.gsub(name, ".c$", ""))
			end
		end
	end
end

function shader_db:get(name)
	return self.shaders[name] or self:clone(name, name)
end

function shader_db:clone(name, new_name)
	if self.shaders[new_name] then
		return self.shaders[new_name]
	end

	local filename = self.path .. "/" .. name .. ".c"
	local source = self.sources[name] or FS.read(filename)
	if not source then
		log.error("error reading shader %s", filename)
		return nil
	end

	local ok, sh = pcall(love.graphics.newShader, source)

	if not ok then
		log.error("error loading shader:%s from file:%s\n%s", name, filename, tostring(sh))

		return nil
	end

	self.shaders[new_name] = sh
	if source:find("\n%s*#ifndef%s+KRD_COMPOSE%s") and source:find("vec4%s+apply_effect%s*%(") then
		self.sources[name] = source
		self.names[sh] = name
	end

	return sh
end

local defaults = {
	number = 0,
	float = 0,
	vec2 = {0, 0},
	vec3 = {0, 0, 0},
	vec4 = {0, 0, 0, 0}
}
local empty = {}

--- 用 #ifndef KRD_COMPOSE 包住独立入口。apply_effect 接收上一层颜色和屏幕坐标，可再接收纹理、UV 和顶点色。
---@param strict boolean|nil 无法组合时放弃覆盖。
function shader_db:compose(layers, base, strict)
	local top = layers[#layers]
	local include_base = base and (base.shader ~= layers[1].shader or base.args ~= layers[1].args)
	if #layers == 1 and not include_base then
		return top.shader
	end
	local fallback = not strict and top.shader or nil
	local names, args = {}, {}
	for i = include_base and 0 or 1, #layers do
		local layer = i == 0 and base or layers[i]
		local name = self.names[layer.shader]
		if not name then
			return fallback
		end
		names[#names + 1] = name
		args[#args + 1] = layer.args or empty
	end

	local key = table.concat(names, "\0")
	local program = self.programs[key]
	if program == nil then
		local src = {"#define KRD_COMPOSE"}
		local uniforms = {}
		local value = "Texel(texture, texture_coords) * color"
		for i, name in ipairs(names) do
			local source = self.sources[name]:gsub("//[^\n]*", ""):gsub("/%*.-%*/", "")
			source = source:gsub("%f[%w_]uniform%f[^%w_]", "extern")
			local prefix = "layer" .. i .. "_"
			local symbols = {}
			for symbol in source:gmatch("%f[%w_]apply_[%w_]+") do
				symbols[symbol] = prefix .. symbol
			end
			for declaration in source:gmatch("%f[%w_]extern%s+([^;]+);") do
				local kind, field = declaration:match("^(%w+)%s+([%w_]+)%s*$")
				if not defaults[kind] then
					self.programs[key] = false
					return fallback
				end
				symbols[field] = prefix .. field
				uniforms[#uniforms + 1] = {
					layer = i,
					field = field,
					name = symbols[field],
					default = defaults[kind]
				}
			end
			src[#src + 1] = source:gsub("%.?[%a_][%w_]*", symbols)
			local inputs = source:find("apply_effect%s*%([^)]-Image%s+") and ", texture, texture_coords, color" or ""
			value = prefix .. "apply_effect(" .. value .. ", screen_coords" .. inputs .. ")"
		end
		src[#src + 1] = "vec4 effect(vec4 color, Image texture, vec2 texture_coords, vec2 screen_coords) { return " .. value .. "; }"
		local ok, shader = pcall(love.graphics.newShader, table.concat(src, "\n"))
		if ok then
			for i = #uniforms, 1, -1 do
				if not shader:hasUniform(uniforms[i].name) then
					table.remove(uniforms, i)
				end
			end
			program = {
				shader = shader,
				uniforms = uniforms
			}
		else
			log.error("error composing shaders %s: %s", table.concat(names, " + "), shader)
			program = false
		end
		self.programs[key] = program
	end
	if program then
		return program.shader, {
			args = args,
			program = program
		}
	end
	return fallback
end

return shader_db
