local V = require("lib.klua.vector")
local v = V.v
local r = V.r
local deco_fn = require("map_decos_functions")
local ani_paths = require("data.map_animations_paths")
local ani_paths2 = require("data.map_animations_paths2")
local i18n = require("i18n")
local function CJK(default, zh, ja, kr)
	return i18n.cjk(i18n, default, zh, ja, kr)
end
local function fc(r, g, b, a)
	return {r / 255, g / 255, b / 255, a / 255}
end
return {
	{
		id = "md_muelle",
		image = "muelle",
		layer = 2,
		pos = v(297, 965)
	},
	{
		id = "md_compass",
		image = "compass",
		layer = 1,
		pos = v(75, 1000)
	},
	{
		id = "md_darkTower",
		image = "darkTower",
		layer = 2,
		pos = v(1735, 673)
	},
	{
		id = "md_cover_swamp",
		image = "map_overFlags_0001",
		layer = 3,
		pos = v(1803, 305)
	},
	{
		id = "md_cover_woods",
		image = "map_overFlags_0002",
		layer = 3,
		pos = v(647, 365)
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_01",
		image = "map_path_1_0010",
		trigger_level = 2,
		pos = v(322, 821),
		animations = {
			to = 10,
			prefix = "map_path_1",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_02",
		image = "map_path_2_0010",
		trigger_level = 3,
		pos = v(415, 783),
		animations = {
			to = 10,
			prefix = "map_path_2",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_03",
		image = "map_path_3_0025",
		trigger_level = 4,
		pos = v(559, 772),
		animations = {
			to = 25,
			prefix = "map_path_3",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_04",
		image = "map_path_4_0030",
		trigger_level = 5,
		pos = v(488, 650),
		animations = {
			to = 30,
			prefix = "map_path_4",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_05",
		image = "map_path_5_0059",
		trigger_level = 6,
		pos = v(426, 394),
		animations = {
			to = 59,
			prefix = "map_path_5",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_06",
		image = "map_path_6_0050",
		trigger_level = 7,
		pos = v(568, 209),
		animations = {
			to = 50,
			prefix = "map_path_6",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_07",
		image = "map_path_7_0034",
		trigger_level = 8,
		pos = v(815, 194),
		animations = {
			to = 34,
			prefix = "map_path_7",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_08",
		image = "map_path_8_0116",
		trigger_level = 9,
		pos = v(953, 185),
		animations = {
			to = 116,
			prefix = "map_path_8",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_09",
		image = "map_path_9_0090",
		trigger_level = 10,
		pos = v(1289, 357),
		animations = {
			to = 90,
			prefix = "map_path_9",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_10",
		image = "map_path_10_0025",
		trigger_level = 11,
		pos = v(1612, 528),
		animations = {
			to = 25,
			prefix = "map_path_10",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_11",
		image = "map_path_11_0071",
		trigger_level = 12,
		pos = v(1747, 668),
		animations = {
			to = 71,
			prefix = "map_path_11",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_23",
		image = "map_path_23_0026",
		trigger_level = 24,
		pos = v(1378, 238),
		animations = {
			to = 26,
			prefix = "map_path_23",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_24",
		image = "map_path_24_0021",
		trigger_level = 25,
		pos = v(1380, 164),
		animations = {
			to = 21,
			prefix = "map_path_24",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	},
	{
		layer = 1,
		hidden = true,
		id = "md_path_25",
		image = "map_path_25_0016",
		trigger_level = 26,
		pos = v(1448, 138),
		animations = {
			to = 16,
			prefix = "map_path_25",
			from = 1
		},
		fns = {
			unlock = deco_fn.path_open.unlock
		}
	}
}
