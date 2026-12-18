local NS = require("heroes.name_style")

return {
	name = "hero_faustus_kr6",
	room = {
		available = {
			mode = "level",
			gen = "kr6",
			level = 22
		},
		stats = {10, 0, 8.5, 3.5},
		portrait_image = "hero_faustus_kr6_portrait",
		thumb_image = "hero_faustus_kr6_thumb",
		icon_image = "hero_faustus_kr6_icon"
	},
	room_special_order = {"ENERVATION", "UNNATURAL_BREATH", "DEADLY_RAGE", "HALF_DEAD", "VIRULENT", "PATH_OF_THE_UNLIVING"},
	resources = {
		game = {
			required_textures = {"go_hero_faustus_kr6"},
			plugin_required_textures = {},
			required_sounds = {"hero_faustus_kr6"},
			plugin_required_sounds = {},
			required_exoskeletons = {"hero_faustusDef", "hero_faustus_bodyDef", "hero_faustus_overlayDef"},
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
	templates = {"heroes.hero_faustus_kr6.templates"},
	animations = {"heroes.hero_faustus_kr6.animations"},
	sounds = {"heroes.hero_faustus_kr6.sounds"},
	groups = {"heroes.hero_faustus_kr6.groups"},
	name_style = {
		margin = 0,
		p1 = NS.p11,
		p2 = NS.p12,
		c1 = {0, 0, 0, 255},
		c2 = {195, 255, 82, 255},
		c3 = {80, 197, 85, 255},
		outline = {37, 16, 64, 255},
		outline_thickness = 2.5,
		glow = {37, 16, 64, 255},
		glow_thickness = 1
	}
}
