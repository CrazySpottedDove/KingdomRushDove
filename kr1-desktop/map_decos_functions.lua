-- chunkname: @./kr1-desktop/map_decos_functions.lua
local km = require("lib.klua.macros")
local V = require("lib.klua.vector")
local G = love.graphics
local I = require("lib.klove.image_db")
local v = V.v
local deco_fn = {}

deco_fn.ani_seq = {}

function deco_fn.ani_seq:prepare()
	local d = self.ctx.data
	local timer = self.ctx.timer
	local seq_idx = 1

	self.loop = false

	timer:script(function(wait)
		while true do
			local ani_name, wait_min, wait_max = unpack(d.sequence[seq_idx])

			self.animation = d.animations[ani_name]
			self.ts = 0

			wait((self.animation.to - self.animation.from + 1) / 30)
			wait(math.random(wait_min, wait_max))

			seq_idx = km.zmod(seq_idx + 1, #d.sequence)
		end
	end)
end

deco_fn.path_open = {}

function deco_fn.path_open.unlock(this, wait)
	this.hidden = nil

	if wait then
		this.ts = 0
		this.animation = this.animations

		wait(this.animation.to / 30)
	else
		this.ts = 99
	end
end

deco_fn.kr5_map_state = {}

local function kr5_map_add_animation(parent, id, prefix, frame_count, pos, anchor, scale, loop)
	local view = KImageView:new(string.format("%s_%04d", prefix, 1))

	view.id = id
	view.pos = pos
	view.anchor = anchor or v(0, 0)
	view.scale = scale or v(1, 1)
	view.animation = {
		prefix = prefix,
		from = 1,
		to = frame_count
	}
	view.loop = loop
	view._kr5_prefix = prefix
	parent:add_child(view)

	return view
end

local function kr5_map_set_frame(view, frame)
	view:set_image(string.format("%s_%04d", view._kr5_prefix, frame))
	view.animation = {
		prefix = view._kr5_prefix,
		from = frame,
		to = frame
	}
	view.loop = false
	view.ts = 0
end

function deco_fn.kr5_map_state.prepare(this)
	local map_view = this.ctx.map_view
	local timer = this.ctx.timer

	local root = KView:new()
	root.pos = v(307.65, 1418.7)
	this:add_child(root)

	local bridge = kr5_map_add_animation(root, "timeline_portal_t2", "map_flags_animation_bridge_door", 37, v(1041.85 - 185.8, -222.45 - 11.45), v(-22.95, -1.5), v(1.45, 1.45), false)
	local portal_1 = kr5_map_add_animation(root, "timeline_portal_1", "map_flags_animation_portal", 17, v(1158.65 + 12.7, -540.9 - 12.6), v(48.6, 29.45), nil, true)
	local portal_2 = kr5_map_add_animation(root, "timeline_portal_2", "map_flags_animation_portal", 17, v(1434.35 + 12.7, -730.35 - 12.6), v(48.6, 29.45), nil, true)
	local stones = kr5_map_add_animation(root, "timeline_stones_portal_t3", "map_flags_animation_stones_portal", 32, v(1408.5 - 4.6, -537.15 - 0.9), v(-0.85, 0.95), nil, true)
	local flames = kr5_map_add_animation(root, "timeline_flames", "map_flags_animation_temple_fire", 12, v(1028.6 - 36.45, -116.85 + 2.85), v(-0.15, 19.45), nil, true)

	kr5_map_set_frame(bridge, 1)
	portal_1.hidden = true
	portal_2.hidden = true
	stones.hidden = true
	flames.hidden = true

	local new_level = map_view:new_level()
	local level_8_unlocked = map_view:level_unlocked(8)
	local level_12_unlocked = map_view:level_unlocked(12)

	if new_level == 8 then
		timer:after(15 / 30, function()
			bridge.animation = {
				prefix = bridge._kr5_prefix,
				from = 1,
				to = 37
			}
			bridge.loop = false
			bridge.ts = 0
		end)
		timer:after(50 / 30, function()
			flames.hidden = false
			flames.ts = 0
		end)
	elseif level_8_unlocked then
		kr5_map_set_frame(bridge, 37)
		flames.hidden = false
		flames.ts = 0
	end

	if level_12_unlocked then
		portal_1.hidden = false
		portal_2.hidden = false
		stones.hidden = false
		portal_1.ts = 0
		portal_2.ts = 0
		stones.ts = 0
	end
end

deco_fn.ma_big_boat = {}

function deco_fn.ma_big_boat:prepare()
	local d = self.ctx.data
	local timer = self.ctx.timer
	local v_ship_in = KImageView(d.animations.in_sail.prefix .. "_0001")
	local v_ship_out = KImageView(d.animations.out_sail.prefix .. "_0001")

	v_ship_in.animation = d.animations.in_sail
	v_ship_out.animation = d.animations.out_sail
	v_ship_out.alpha = 1
	v_ship_out.pos = V.v(0, -8)
	v_ship_in.loop = true
	v_ship_out.loop = true

	self:add_child(v_ship_out)
	self:add_child(v_ship_in)
	timer:script(function(wait)
		while true do
			self.pos.x, self.pos.y = d.pos_out.x, d.pos_out.y

			wait(d.wait_out)

			v_ship_in.alpha = 1
			v_ship_out.alpha = 0
			v_ship_in.animation = d.animations.in_sail

			timer:tween(d.sail_time, self.pos, {
				x = d.pos_in.x,
				y = d.pos_in.y
			}, "out-quad")
			wait(0.8 * d.sail_time)

			v_ship_in.animation = d.animations.in_idle
			v_ship_out.animation = d.animations.out_idle

			wait(d.wait_in)

			v_ship_out.ts = 0

			timer:tween(1, v_ship_in, {
				alpha = 0
			})
			timer:tween(1, v_ship_out, {
				alpha = 1
			})
			wait(d.wait_in)

			v_ship_out.ts = 0
			v_ship_out.animation = d.animations.out_sail

			timer:tween(d.sail_time, self.pos, {
				x = d.pos_out.x,
				y = d.pos_out.y
			}, "in-quad")
			wait(d.sail_time)
		end
	end)
-- deco_fn.md_ft_mountain = {}
-- function deco_fn.md_ft_mountain.unlock(this, wait)
--     if wait then
--         this.ctx.timer:tween(2, this, {
--             alpha = 0
--         }, "out-quad")
--         wait(1)
--     else
--         this.alpha = 0
--     end
-- end
-- deco_fn.ma_waterfall1_barrel = {}
-- function deco_fn.ma_waterfall1_barrel:prepare()
--     local d = self.ctx.data
--     local timer = self.ctx.timer
--     timer.script(function(wait)
--         while true do
--             wait(math.random(d.wait_out[1], d.wait_out[2]))
--             local ani_name, pos_to = unpack(d.sequence[1])
--             self.animation = d.animations[ani_name]
--             self.ts = 0
--             self.loop = true
--             self.pos.x, self.pos.y = d.pos.x, d.pos.y
--             local dx = pos_to.x - self.pos.x
--             timer:tween(dx / d.speed_x, self.pos, {
--                 x = pos_to.x
--             })
--             timer:tween(dx / d.speed_x, self.pos, {
--                 y = pos_to.y
--             }, "in-quad")
--             wait(dx / d.speed_x)
--             ani_name, pos_to = unpack(d.sequence[2])
--             self.animation = d.animations[ani_name]
--             self.ts = 0
--             self.loop = false
--             local dx = pos_to.x - self.pos.x
--             timer:tween(dx / d.speed_x, self.pos, {
--                 x = pos_to.x
--             })
--             timer:tween(dx / d.speed_x, self.pos, {
--                 y = pos_to.y
--             }, "in-quad")
--             wait(dx / d.speed_x)
--             ani_name, pos_to = unpack(d.sequence[3])
--             self.animation = d.animations[ani_name]
--             self.ts = 0
--             wait((self.animation.to - self.animation.from + 1) / 30)
--         end
--     end)
-- end
-- deco_fn.ma_ship = {}
-- function deco_fn.ma_ship:prepare()
--     local d = self.ctx.data
--     local timer = self.ctx.timer
--     local v_ship_in = KImageView(d.animations.in_sail.prefix .. "_0001")
--     local v_ship_out = KImageView(d.animations.out_sail.prefix .. "_0001")
--     local v_trail_in = KImageView(d.animations.in_trail.prefix .. "_0001")
--     local v_trail_out = KImageView(d.animations.out_trail.prefix .. "_0001")
--     v_ship_in.animation = d.animations.in_sail
--     v_ship_out.animation = d.animations.out_sail
--     v_trail_in.animation = d.animations.in_trail
--     v_trail_out.animation = d.animations.out_trail
--     v_ship_out.alpha = 1
--     v_trail_out.alpha = 0
--     v_ship_out.pos = V.v(0, -8)
--     v_trail_in.pos = V.v(-20, 10)
--     v_trail_out.pos = V.v(40, 38)
--     v_ship_in.loop = true
--     v_ship_out.loop = true
--     v_trail_in.loop = true
--     v_trail_out.loop = true
--     self:add_child(v_trail_out)
--     self:add_child(v_trail_in)
--     self:add_child(v_ship_out)
--     self:add_child(v_ship_in)
--     timer.script(function(wait)
--         while true do
--             self.pos.x, self.pos.y = d.pos_out.x, d.pos_out.y
--             wait(d.wait_out)
--             v_ship_in.alpha = 1
--             v_ship_out.alpha = 0
--             v_trail_out.alpha = 0
--             v_trail_in.alpha = 1
--             v_ship_in.animation = d.animations.in_sail
--             timer:tween(d.sail_time, self.pos, {
--                 x = d.pos_in.x,
--                 y = d.pos_in.y
--             }, "out-quad")
--             wait(0.8 * d.sail_time)
--             timer:tween(0.2 * d.sail_time, v_trail_in, {
--                 alpha = 0
--             }, "out-quad")
--             v_ship_in.animation = d.animations.in_idle
--             v_ship_out.animation = d.animations.out_idle
--             wait(d.wait_in)
--             v_ship_out.ts = 0
--             timer:tween(1, v_ship_in, {
--                 alpha = 0
--             })
--             timer:tween(1, v_ship_out, {
--                 alpha = 1
--             })
--             wait(d.wait_in)
--             v_ship_out.ts = 0
--             v_ship_out.animation = d.animations.out_sail
--             timer:tween(0.2 * d.sail_time, v_trail_out, {
--                 alpha = 1
--             }, "in-quad")
--             timer:tween(d.sail_time, self.pos, {
--                 x = d.pos_out.x,
--                 y = d.pos_out.y
--             }, "in-quad")
--             wait(d.sail_time)
--         end
--     end)
-- end
-- function deco_fn.ma_ship:update(dt)
--     KView.update(self, dt)
-- end
end

deco_fn.ma_waterfall1_barrel = {}

function deco_fn.ma_waterfall1_barrel:prepare()
	local d = self.ctx.data
	local timer = self.ctx.timer

	timer:script(function(wait)
		while true do
			wait(math.random(d.wait_out[1], d.wait_out[2]))

			local ani_name, pos_to = unpack(d.sequence[1])

			self.animation = d.animations[ani_name]
			self.ts = 0
			self.loop = true
			self.pos.x, self.pos.y = d.pos.x, d.pos.y

			local dx = pos_to.x - self.pos.x

			timer:tween(dx / d.speed_x, self.pos, {
				x = pos_to.x
			})
			timer:tween(dx / d.speed_x, self.pos, {
				y = pos_to.y
			}, "in-quad")
			wait(dx / d.speed_x)

			ani_name, pos_to = unpack(d.sequence[2])
			self.animation = d.animations[ani_name]
			self.ts = 0
			self.loop = false

			local dx = pos_to.x - self.pos.x

			timer:tween(dx / d.speed_x, self.pos, {
				x = pos_to.x
			})
			timer:tween(dx / d.speed_x, self.pos, {
				y = pos_to.y
			}, "in-quad")
			wait(dx / d.speed_x)

			ani_name, pos_to = unpack(d.sequence[3])
			self.animation = d.animations[ani_name]
			self.ts = 0

			wait((self.animation.to - self.animation.from + 1) / 30)
		end
	end)
end

deco_fn.ma_ship = {}

function deco_fn.ma_ship:prepare()
	local d = self.ctx.data
	local timer = self.ctx.timer
	local v_ship_in = KImageView(d.animations.in_sail.prefix .. "_0001")
	local v_ship_out = KImageView(d.animations.out_sail.prefix .. "_0001")
	local v_trail_in = KImageView(d.animations.in_trail.prefix .. "_0001")
	local v_trail_out = KImageView(d.animations.out_trail.prefix .. "_0001")

	v_ship_in.animation = d.animations.in_sail
	v_ship_out.animation = d.animations.out_sail
	v_trail_in.animation = d.animations.in_trail
	v_trail_out.animation = d.animations.out_trail
	v_ship_out.alpha = 1
	v_trail_out.alpha = 0
	v_ship_out.pos = V.v(0, -8)
	v_trail_in.pos = V.v(-20, 10)
	v_trail_out.pos = V.v(40, 38)
	v_ship_in.loop = true
	v_ship_out.loop = true
	v_trail_in.loop = true
	v_trail_out.loop = true

	self:add_child(v_trail_out)
	self:add_child(v_trail_in)
	self:add_child(v_ship_out)
	self:add_child(v_ship_in)
	timer:script(function(wait)
		while true do
			self.pos.x, self.pos.y = d.pos_out.x, d.pos_out.y

			wait(d.wait_out)

			v_ship_in.alpha = 1
			v_ship_out.alpha = 0
			v_trail_out.alpha = 0
			v_trail_in.alpha = 1
			v_ship_in.animation = d.animations.in_sail

			timer:tween(d.sail_time, self.pos, {
				x = d.pos_in.x,
				y = d.pos_in.y
			}, "out-quad")
			wait(0.8 * d.sail_time)
			timer:tween(0.2 * d.sail_time, v_trail_in, {
				alpha = 0
			}, "out-quad")

			v_ship_in.animation = d.animations.in_idle
			v_ship_out.animation = d.animations.out_idle

			wait(d.wait_in)

			v_ship_out.ts = 0

			timer:tween(1, v_ship_in, {
				alpha = 0
			})
			timer:tween(1, v_ship_out, {
				alpha = 1
			})
			wait(d.wait_in)

			v_ship_out.ts = 0
			v_ship_out.animation = d.animations.out_sail

			timer:tween(0.2 * d.sail_time, v_trail_out, {
				alpha = 1
			}, "in-quad")
			timer:tween(d.sail_time, self.pos, {
				x = d.pos_out.x,
				y = d.pos_out.y
			}, "in-quad")
			wait(d.sail_time)
		end
	end)
end

function deco_fn.ma_ship:update(dt)
	KView.update(self, dt)
end

deco_fn.m1 = {}

function deco_fn.m1.unlock(this, wait)
	if wait then
		this.ctx.timer:tween(1, this, {
			alpha = 0
		}, "out-quad")
		wait(1)
	else
		this.alpha = 0
	end
end

deco_fn.m2 = {}

function deco_fn.m2.unlock(this, wait)
	if wait then
		this.ctx.timer:tween(1, this, {
			alpha = 0
		}, "out-quad")
		wait(1)
	else
		this.alpha = 0
	end
end

deco_fn.gate = {}

function deco_fn.gate.unlock(this, wait)
	if wait then
		this.animation = {
			to = 128,
			prefix = "ma_gate",
			from = 1
		}
		this.ts = 0

		wait(4.266666666666667)
	else
		this.animation = nil

		this:set_image("ma_gate_0128")
	end
end

deco_fn.ship = {}

function deco_fn.ship.prepare(this)
	local point = this.ctx.screen_map.map_points.points[6][1]

	this.pos.x, this.pos.y = point.pos.x, point.pos.y
	this.animation = this.animations.down_stopped
	this.ts = 0
	this.anchor = v(this.size.x * 0.5, 2 * this.size.y / 3)
	this.speed = 50
end

function deco_fn.ship.unlock(this, wait)
	if wait then
		this.last_idx = 1
		this.move_ship = true
	else
		this.animation = this.animations.side_stopped

		local points = this.ctx.screen_map.map_points.points[6]
		local point

		for _, p in pairs(points) do
			if p.water then
				point = p
			end
		end

		this.pos = V.vclone(point.pos)
	end
end

function deco_fn.ship:update(dt)
	KView.update(self, dt)

	if self.move_ship then
		local points = self.ctx.screen_map.map_points.points[6]
		local last_point = points[self.last_idx]
		local next_point = points[self.last_idx + 1]

		if not next_point or not next_point.water then
			self.move_ship = false
			self.animation = self.animations.side_stopped

			return
		end

		local next_pos = next_point.pos
		local last_pos = last_point.pos
		local vel = v(0, 0)

		vel.x, vel.y = V.mul(self.speed, V.normalize(next_pos.x - last_pos.x, next_pos.y - last_pos.y))
		self.pos.x, self.pos.y = self.pos.x + vel.x * dt, self.pos.y + vel.y * dt

		if V.dist(self.pos.x, self.pos.y, next_pos.x, next_pos.y) < self.speed * dt then
			self.last_idx = self.last_idx + 1
		end

		local angle = km.unroll(V.angleTo(V.sub(next_pos.x, next_pos.y, last_pos.x, last_pos.y)))
		local pi_8 = math.pi / 8

		if angle > 1 * pi_8 and angle <= 3 * pi_8 then
			self.animation = self.animations.down_side
		elseif angle > 3 * pi_8 and angle <= 5 * pi_8 then
			self.animation = self.animations.down
		else
			self.animation = self.animations.side
		end
	end
end

deco_fn.kr4_map_status = {}

local function kr4_map_set_animation(this, name, loop)
	local animation = this.ctx.data.animations[name]

	this.animation = animation
	this.loop = loop or false
	this.ts = 0
end

function deco_fn.kr4_map_status.prepare(this)
	local data = this.ctx.data
	local unlock_data = this.ctx.screen_map.unlock_data
	local fresh_level = unlock_data.show_stars_level == data.status_level and (unlock_data.star_count_before or 0) == 0

	if fresh_level then
		kr4_map_set_animation(this, data.unlock_animation, data.unlock_loop)

		local duration = (this.animation.to - this.animation.from + 1) / 30

		this.ctx.timer:after(duration, function()
			kr4_map_set_animation(this, data.completed_animation, data.completed_loop)
		end)
	elseif this.ctx.map_view:level_completed(data.status_level) then
		kr4_map_set_animation(this, data.completed_animation, data.completed_loop)
	else
		kr4_map_set_animation(this, data.default_animation, data.default_loop)
	end
end

deco_fn.kr4_map_snow = {}

function deco_fn.kr4_map_snow.prepare(this)
	local frame = I:s("snow_particle")
	local snow = G.newParticleSystem(I:i(frame.atlas), 448)
	local area = this.ctx.data.area

	snow:setQuads(frame.quad)
	snow:setOffset(frame.size[0] * 0.5, frame.size[1] * 0.5)
	snow:setEmissionArea("uniform", area.x, area.y)
	snow:setEmissionRate(30)
	snow:setParticleLifetime(5, 9)
	snow:setDirection(math.pi * 0.36)
	snow:setSpread(math.pi * 0.18)
	snow:setSpeed(12, 27)
	snow:setSizes(0.96 * frame.ref_scale, 0.68 * frame.ref_scale)
	snow:setSizeVariation(0.4)
	snow:setColors(1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 0.95, 1, 1, 1, 0)
	snow:update(9)
	this.snow = snow
end

function deco_fn.kr4_map_snow.update(this, dt)
	this.snow:update(dt)
end

function deco_fn.kr4_map_snow._draw_self(this)
	G.draw(this.snow)
end

deco_fn.md_ft_mountain = {}

function deco_fn.md_ft_mountain.unlock(this, wait)
	if wait then
		this.ctx.timer:tween(2, this, {
			alpha = 0
		}, "out-quad")
		wait(1)
	else
		this.alpha = 0
	end
end

return deco_fn
