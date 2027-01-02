local BC = {255, 255, 255, 0}
local W, H = ctx.width, ctx.height
local margin = H * 0.05
local side = math.min(W * 0.22, H * 0.44)
local middle = W - 2 * (side + margin)
local right = W - margin - side * 0.5
local stats_width = side * 0.75
local top, bottom = H * 0.12, H * 0.51
local portrait_scale = (bottom - top) / 309
local hero_portraits_pos = v(0, 0)
local hero_portraits_scale = v(0.77, 0.76)
local hero_room_view = {
	class = "HeroRoomViewKR1",
	propagate_on_scroll = false,
	size = v(W, H),
	scale = v(ctx.scale, ctx.scale),
	children = {{
		id = "back",
		class = "KView",
		size = v(W, H),
		anchor = v(W * 0.5, H * 0.5),
		pos = v(W * 0.5, H * 0.5),
		children = {{
			text_key = "HERO ROOM",
			class = "GGPanelHeader",
			pos = v(W * 0.5, H * 0.052),
			size = v(260, 45),
			anchor = v(130, 22.5),
			colors = {
				background = BC
			}
		}, {
			text_key = "Select hero",
			class = "GGPanelHeader",
			pos = v(W * 0.5, H * 0.144),
			size = v(300, 45),
			anchor = v(150, 22.5),
			scale = v(0.58, 0.58),
			colors = {
				background = BC
			}
		}, {
			id = "hero_thumbs",
			class = "KScrollList",
			pos = v(W * 0.5 - middle * 0.45, H * 0.18),
			size = v(middle * 0.9, H * 0.302)
		}, {
			id = "hero_portraits",
			class = "KView",
			pos = v(right, bottom),
			anchor = v(105, 300),
			scale = v(portrait_scale, portrait_scale),
			children = {
				{
					id = "portrait_hero_alleria",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0002"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_malik",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0003"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_bolin",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0004"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_magnus",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0005"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_ignus",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0006"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_denas",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0007"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_elora",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0008"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_ingvar",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0009"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_hacksaw",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0010"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_oni",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0011"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_thor",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0012"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_10yr",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "portrait_notxt_0013"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_mirage",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0002"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_wizard",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0006"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_alric",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0001"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_beastmaster",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0004"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_priest",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0007"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_dracolich",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0014"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_pirate",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0003"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_dragon",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0010"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_van_helsing",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0013"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_alien",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0009"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_monk",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0012"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_voodoo_witch",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0005"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_crab",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0011"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_giant",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0008"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_minotaur",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0015"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_monkey_god",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr2_portrait_notxt_0016"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_elves_archer",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0001"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_arivan",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0002"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_catha",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0003"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_regson",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0004"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_elves_denas",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0005"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_rag",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0006"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_bravebark",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0007"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_veznan",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0008"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_phoenix",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0010"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_xin",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0009"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_durax",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0011"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_lynn",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0012"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_bruce",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0013"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_lilith",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0014"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_wilbur",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0015"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_faustus",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr3_portrait_notxt_0016"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_hunter",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0006"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_space_elf",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0007"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_vesper",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0001"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_raelyn",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0002"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_muyrn",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0003"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_venom",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0004"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_dragon_gem",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0012"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_witch",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0013"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_dragon_bone",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0014"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_lumenir",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0011"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_wukong",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0018"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_dragon_arb",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0015"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_builder",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0005"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_robot",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0010"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_bird",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0008"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_lava",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0016"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_spider",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0017"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_mecha",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0009"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_dragon_sun",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr5_portrait_notxt_0019"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_eiskalt",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0011"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_asra",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0002"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_beresad",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0008"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_dianyun",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0013"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_isfet",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0016"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_orc",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0001"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_oloch",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0003"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_margosa",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0004"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_mortemis",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0005"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_jigou",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0007"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_tramin",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0006"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_tank",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0009"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_naga",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "kr4_portrait_notxt_0010"
					}, {
						id = "name_img",
						image_name = "hero_room_portraits_name_0000",
						class = "KImageView"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_prototype",
					hidden = true,
					class = "KView",
					children = {{
						class = "KImageView",
						image_name = "hero_room_portraits_name_0000"
					}, {
						id = "name_img",
						class = "KImageView",
						image_name = "hero_room_portraits_name_0000"
					}},
					pos = hero_portraits_pos,
					scale = hero_portraits_scale
				},
				{
					id = "portrait_hero_name_label",
					class = "HeroNameLabel",
					pos = v(5, 183),
					size = v(200, 100)
				}
			}
		}, {
			class = "KView",
			id = "hero_room_description_box",
			pos = v(margin + side + middle * 0.015, H * 0.556),
			size = v(middle * 0.985 + side, H * 0.36)
		}, {
			class = "KView",
			id = "hero_room_stats",
			pos = v(W - margin - stats_width, H * 0.615),
			size = v(stats_width, H * 0.265)
		}, {
			class = "KView",
			id = "hero_presets",
			pos = v(margin, top),
			size = v(side, H * 0.796)
		}, {
			id = "hero_room_sel",
			class = "KView",
			pos = v(right, H * 0.555),
			children = {{
				id = "hero_room_sel_deselect",
				class = "GGKR1SelectButton",
				label_text_key = "MAP_HERO_ROOM_DESELECT",
				hidden = true,
				default_image_name = "heroroom_selectBtn_0001",
				click_image_name = "heroroom_selectBtn_0002"
			}, {
				id = "hero_room_sel_select",
				class = "GGKR1SelectButton",
				label_text_key = "MAP_HERO_ROOM_SELECT",
				hidden = false,
				default_image_name = "heroroom_selectBtn_0003",
				hover_image_name = "heroroom_selectBtn_0004",
				click_image_name = "heroroom_selectBtn_0004"
			}, {
				vertical_align = "middle",
				text_shadow = true,
				font_size = 13,
				id = "hero_room_sel_locked",
				image_name = "heroroom_unlock",
				text = "UNLOCKS AT STAGE 4",
				line_height = 0.85,
				class = "GGLabel",
				hidden = true,
				fit_size = true,
				font_name = "sans_bold",
				anchor = v(120, 40),
				text_size = v(108, 36),
				text_offset = v(95, 21),
				colors = {
					text = {240, 240, 240, 255},
					text_shadow = {0, 0, 0, 150}
				}
			}}
		}, {
			class = "GGDoneButton",
			label_text_key = "BUTTON_DONE",
			id = "done_button",
			pos = v(right, H * 0.95),
			anchor = v(71.5, 35.5)
		}}
	}}
}
return hero_room_view
