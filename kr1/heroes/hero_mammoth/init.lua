local NS = require("heroes.name_style")

return {
	name = "hero_mammoth",
	room = {
		available = {
			mode = "level",
			gen = "kr4",
			level = 31
		},
		stats = {8, 5, 0, 7},
		portrait_image = "kr4_portrait_notxt_0015",
		thumb_image = "kr4_hero_room_thumbs_0015",
		icon_image = "kr4_mapButtons_portrait_hero_0015"
	},
	room_special_order = {"PASSIVE", "FISSURE", "FRENZY", "WHIRLWIND", "LEGACY", "ULTIMATE"},
	resources = {
		game = {
			required_textures = {"go_hero_mammoth"},
			plugin_required_textures = {},
			required_sounds = {"hero_mammoth"},
			plugin_required_sounds = {},
			required_exoskeletons = {
				"hero_mammoth",
				"hero_mammoth_ancestral_back",
				"hero_mammoth_ancestral_decal",
				"hero_mammoth_ancestral_force_fear",
				"hero_mammoth_ancestral_front",
				"hero_mammoth_ancestral_hit",
				"hero_mammoth_frency_fire",
				"hero_mammoth_legacy_back_1",
				"hero_mammoth_legacy_back_2",
				"hero_mammoth_legacy_floor",
				"hero_mammoth_legacy_front",
				"hero_mammoth_legacy_middle",
				"hero_mammoth_lone_wolf_decal",
				"hero_mammoth_ultimate_back",
				"hero_mammoth_ultimate_front",
				"hero_mammoth_whirlwind_hit"
			},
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
	templates = {"heroes.hero_mammoth.templates"},
	animations = {"heroes.hero_mammoth.animations"},
	sounds = {"heroes.hero_mammoth.sounds"},
	groups = {"heroes.hero_mammoth.groups"},
	name_style = {
		margin = 0,
		p1 = NS.p11,
		p2 = NS.p12,
		c1 = {0, 0, 0, 255},
		c2 = {252, 160, 51, 255},
		c3 = {211, 119, 20, 255},
		outline = {170, 78, 0, 255},
		outline_thickness = 2.5,
		glow = {170, 78, 0, 255},
		glow_thickness = 1
	}
}
