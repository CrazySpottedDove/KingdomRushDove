local BC = {255, 255, 255, 0}
local W, H = 920, 752
local portrait_area_pos = v(227, 152)
local portrait_area_size = v(211, 293)
local spell_select_view = {
	class = "SpellSelectView",
	colors = {
		background = {0, 0, 0, 80}
	},
	size = v(1920, 1080),
	scale = v(1.35, 1.35),
	children = {{
		id = "back",
		image_name = "heroroom_bg",
		class = "KImageView",
		size = v(W, H),
		anchor = v(W * 0.5, H * 0.5),
		pos = v(960, 540),
		children = {{
			text_key = "SPELLS",
			class = "GGPanelHeader",
			pos = v(W * 0.5 + 5, 30),
			size = v(260, 45),
			anchor = v(130, 0),
			colors = {
				background = BC
			}
		}, {
			text_key = "SPELL_SELECT_SUBTITLE",
			class = "GGPanelHeader",
			pos = v(307, 112),
			size = v(300, 45),
			anchor = v(150, 0),
			scale = v(0.5, 0.5),
			colors = {
				background = BC
			}
		}, {
			id = "spell_thumbs",
			class = "KScrollList",
			pos = v(128, 146),
			size = v(355, 180)
		}, {
			id = "spell_portraits",
			class = "KView",
			pos = v(358, -40),
			children = {{
				id = "spell_portrait_area",
				class = "KView",
				pos = portrait_area_pos,
				size = portrait_area_size,
				children = {{
					id = "spell_portrait_background",
					class = "KView",
					pos = v(-10, -10),
					size = v(portrait_area_size.x + 20, portrait_area_size.y + 20),
					colors = {
						background = {21, 17, 13, 200}
					},
					shape = {
						name = "rectangle",
						args = {"fill", 0, 0, portrait_area_size.x + 20, portrait_area_size.y + 20, 16, 16}
					}
				}, {
					id = "spell_portrait",
					hidden = true,
					class = "KImageView",
					size = v(1, 1)
				}}
			}, {
				id = "spell_name_label",
				hidden = true,
				class = "GGShaderLabel",
				pos = v(230, 335),
				size = v(200, 100),
				font_name = "h",
				font_size = 30,
				text_align = "center",
				vertical_align = "middle",
				fit_lines = 2,
				fit_size = true,
				colors = {
					background = BC,
					text = {250, 240, 200, 255}
				}
			}}
		}, {
			id = "spell_text_panel",
			class = "KView",
			pos = v(89, 432),
			size = v(705, 240),
			colors = {
				background = {21, 17, 13, 200}
			},
			shape = {
				name = "rectangle",
				args = {"fill", 0, 0, 705, 240, 12, 12}
			},
			children = {{
				id = "spell_desc_title",
				class = "GGLabel",
				text_key = "SPELL_SELECT_BIO",
				pos = v(47, 10),
				size = v(460, 24),
				vertical_align = "bottom",
				font_size = 17,
				text_align = "left",
				fit_size = true,
				font_name = "body_bold",
				colors = {
					background = BC,
					text = {245, 203, 6, 255}
				}
			}, {
				id = "spell_desc",
				class = "GGLabel",
				pos = v(47, 36),
				size = v(460, 60),
				font_size = 15,
				text_align = "left",
				fit_size = true,
				font_name = "body",
				colors = {
					background = BC,
					text = {231, 225, 181, 255}
				},
				line_height = 0.85,
				fit_lines = 3
			}, {
				id = "spell_max_title",
				class = "GGLabel",
				text_key = "SPELL_SELECT_MAX_LEVEL_EFFECT",
				pos = v(47, 104),
				size = v(460, 24),
				vertical_align = "bottom",
				font_size = 17,
				text_align = "left",
				fit_size = true,
				font_name = "body_bold",
				colors = {
					background = BC,
					text = {245, 203, 6, 255}
				}
			}, {
				id = "spell_max_desc",
				class = "GGLabel",
				pos = v(47, 130),
				size = v(600, 90),
				font_size = 15,
				text_align = "left",
				fit_size = true,
				font_name = "body",
				colors = {
					background = BC,
					text = {231, 225, 181, 255}
				},
				line_height = 0.85,
				fit_lines = 5
			}}
		}, {
			id = "spell_sel",
			class = "KView",
			pos = v(687, 436),
			children = {{
				id = "spell_sel_deselect",
				hidden = true,
				label_text_key = "MAP_HERO_ROOM_DESELECT",
				default_image_name = "heroroom_selectBtn_0001",
				class = "GGKR1SelectButton",
				click_image_name = "heroroom_selectBtn_0002"
			}, {
				id = "spell_sel_select",
				hidden = false,
				label_text_key = "MAP_HERO_ROOM_SELECT",
				default_image_name = "heroroom_selectBtn_0003",
				class = "GGKR1SelectButton",
				click_image_name = "heroroom_selectBtn_0004"
			}}
		}, {
			id = "done_button",
			label_text_key = "BUTTON_DONE",
			class = "GGDoneButton",
			pos = v(737, 698),
			anchor = v(71.5, 35.5)
		}, {
			id = "close_button",
			class = "KImageButton",
			pos = v(886, 39),
			anchor = v(17, 16),
			default_image_name = "levelSelect_closeBtn_0001",
			hover_image_name = "levelSelect_closeBtn_0002",
			click_image_name = "levelSelect_closeBtn_0003"
		}}
	}}
}
return spell_select_view
