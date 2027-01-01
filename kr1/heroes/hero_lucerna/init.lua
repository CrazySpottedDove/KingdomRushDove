local NS = require("heroes.name_style")

return {
	name = "hero_lucerna",
	room = {
		available = {
			mode = "level",
			gen = "kr4",
			level = 39
		},
		stats = {6, 1, 8, 6},
		portrait_image = "kr4_portrait_notxt_0017",
		thumb_image = "kr4_hero_room_thumbs_0017",
		icon_image = "kr4_mapButtons_portrait_hero_0017"
	},
	room_special_order = {"PASSIVE", "SCURVY_VISSAGE", "FIRE_AT_WILL", "DAMNED_CREW", "PIRATES_PILLAGE", "ULTIMATE"},
	resources = {
		game = {
			required_textures = {"go_hero_lucerna"},
			plugin_required_textures = {},
			required_sounds = {"hero_lucerna"},
			plugin_required_sounds = {},
			required_exoskeletons = {},
			plugin_required_exoskeletons = {}
		},
		map = {
			required_textures = {},
			plugin_required_textures = {},
			required_sounds = {},
			plugin_required_sounds = {},
			required_exoskeletons = {},
			plugin_required_exoskeletons = {}
		}
	},
	templates = {"heroes.hero_lucerna.templates"},
	animations = {"heroes.hero_lucerna.animations"},
	sounds = {"heroes.hero_lucerna.sounds"},
	groups = {"heroes.hero_lucerna.groups"},
	name_style = {
		margin = 0,
		p1 = NS.p11,
		p2 = NS.p12,
		c1 = {0, 0, 0, 255},
		c2 = {46, 231, 191, 255},
		c3 = {38, 182, 145, 255},
		outline = {30, 133, 99, 255},
		outline_thickness = 2.5,
		glow = {30, 133, 99, 255},
		glow_thickness = 1
	}
}
