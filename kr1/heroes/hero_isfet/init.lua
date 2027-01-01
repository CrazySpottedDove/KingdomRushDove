local NS = require("heroes.name_style")

return {
	name = "hero_isfet",
	room = {
		available = {
			mode = "level",
			gen = "kr4",
			level = 35
		},
		stats = {5, 0, 8, 5},
		portrait_image = "kr4_portrait_notxt_0016",
		thumb_image = "kr4_hero_room_thumbs_0016",
		icon_image = "kr4_mapButtons_portrait_hero_0016"
	},
	room_special_order = {"BLACK_CLOUD", "FROG_CURSE", "RAIN", "BLOOD_POOL", "ULTIMATE", "ULTIMATE_2"},
	resources = {
		game = {
			required_textures = {"go_hero_isfet"},
			plugin_required_textures = {},
			required_sounds = {"hero_isfet"},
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
	templates = {"heroes.hero_isfet.templates"},
	animations = {"heroes.hero_isfet.animations"},
	sounds = {"heroes.hero_isfet.sounds"},
	groups = {"heroes.hero_isfet.groups"},

	name_style = {
		margin = 0,
		p1 = NS.p11,
		p2 = NS.p12,
		c1 = {0, 0, 0, 255},
		c2 = {158, 83, 255, 255},
		c3 = {112, 55, 178, 255},
		outline = {66, 27, 99, 255},
		outline_thickness = 2.5,
		glow = {66, 27, 99, 255},
		glow_thickness = 1
	}
}
