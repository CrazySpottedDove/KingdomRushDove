local d = {}
d.item_props = {
	credits = {
		src = "screen_credits",
		next = "map",
		type = "screen"
	},
	map = {
		src = "screen_map",
		show_loading = true,
		type = "screen"
	},
	game = {
		show_loading = true,
		next = "map",
		type = "game"
	},
	kr1_end = {
		src = "screen_kr1_end",
		next = "map",
		type = "screen"
	},
	kr2_end = {
		src = "screen_kr2_end",
		next = "map",
		type = "screen"
	},
	game_editor = {
		src = "game_editor",
		show_loading = true,
		scissor = false,
		type = "screen"
	},
	atlas_manager = {
		src = "dove_modules.atlas_manager.atlas_manager",
		show_loading = false,
		next = "map",
		type = "screen"
	}
}
return d
