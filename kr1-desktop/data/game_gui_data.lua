local V = require("lib.klua.vector")
local v = V.v
local i18n = require("i18n")
local function CJK(default, zh, ja, kr)
	return i18n.cjk(i18n, default, zh, ja, kr)
end
local TOWER_MENU_BUTTON_X_UNIT = 56
local TOWER_MENU_BUTTON_Y_UNIT = 62
local TOWER_MENU_CENTER_X = 74
local TOWER_MENU_CENTER_Y = 98
local function tower_menu_button_pos(x, y)
	return v(74 + x * TOWER_MENU_BUTTON_X_UNIT, (x % 2 == 0 and 130 or 98) - y * TOWER_MENU_BUTTON_Y_UNIT)
end
local TOWER_MENU_GRID_CENTER_X = 74
local TOWER_MENU_GRID_LAST_ROW_Y = 58
local TOWER_MENU_GRID_Y_UNIT = TOWER_MENU_BUTTON_Y_UNIT
local TOWER_MENU_GRID_BOTTOM_PADDING = 6
local TOWER_MENU_GRID_PAGE_BUTTON_SIZE = v(60, 60)
return {
	tutorial_balloons = {
		TB_BUILD = {
			origin = "world",
			image = "balloon_buildhere_bg",
			hide_cond = "tower_built",
			offset = v(383, 440)
		},
		TB_POWER1 = {
			hide_cond = "power_selected_1",
			balloon = "TB_ROAD",
			origin = "bottom-left",
			image = "balloon_newpower_bg",
			offset = v(251, -104)
		},
		TB_POWER2 = {
			hide_cond = "power_selected_2",
			balloon = "TB_ROAD",
			origin = "bottom-left",
			image = "balloon_newpower_bg",
			offset = v(317, -104)
		},
		TB_ROAD = {
			origin = "world",
			image = "balloon_taphere_bg",
			hide_cond = "power_used",
			offset = v(283, 350)
		},
		TB_NOTI = {
			origin = "top-left",
			image = "balloon_clickhere_bg",
			hide_cond = "noti_shown",
			offset = v(238, 105)
		},
		TB_START = {
			origin = "bottom-right",
			image = "balloon_startbattle_bg",
			hide_cond = "wave_sent",
			offset = v(-120, -88)
		},
		TB_WAVE = {
			origin = "world",
			image = "balloon_nextwave_bg",
			hide_cond = "wave_sent",
			offset = v(650, 720)
		}
	},
	notification_slides = {
		TB_BUILD = {{
			vertical_align = "middle",
			fit_lines = 1,
			text = "BUILD HERE!",
			text_align = "center",
			pos = v(10, 6),
			size = v(160, 36),
			font_size = CJK(20, 24, nil, 28)
		}},
		TB_POWER1 = {{
			vertical_align = "middle",
			fit_lines = 1,
			text = "NEW POWER!",
			text_align = "center",
			pos = v(13, 6),
			size = v(156, 36),
			font_size = CJK(20, 24, nil, 28)
		}},
		TB_POWER2 = {{
			vertical_align = "middle",
			fit_lines = 1,
			text = "NEW POWER!",
			text_align = "center",
			pos = v(13, 6),
			size = v(156, 36),
			font_size = CJK(20, 24, nil, 28)
		}},
		TB_POWER3 = {{
			vertical_align = "middle",
			fit_lines = 1,
			text = "NEW POWER!",
			text_align = "center",
			pos = v(13, 6),
			size = v(156, 36),
			font_size = CJK(20, 24, nil, 28)
		}},
		TB_ROAD = {{
			vertical_align = "middle",
			fit_lines = 1,
			text = "CLICK ON THE ROAD",
			text_align = "center",
			pos = v(7, 6),
			size = v(176, 36),
			font_size = CJK(18, 21, nil, 25)
		}},
		TB_NOTI = {{
			vertical_align = "middle",
			fit_lines = 1,
			text = "CLICK HERE!",
			text_align = "center",
			pos = v(27, 7),
			size = v(155, 36),
			font_size = CJK(20, 24, nil, 28)
		}},
		TB_START = {{
			vertical_align = "middle",
			fit_lines = 2,
			line_height = 0.8,
			text_align = "center",
			text = "START BATTLE!",
			pos = v(8, 6),
			size = v(150, 36),
			font_size = CJK(18, 21, nil, 25)
		}},
		TB_WAVE = {{
			vertical_align = "middle",
			fit_lines = 1,
			text = "INCOMING NEXT WAVE!",
			text_align = "left",
			pos = v(28, 6),
			size = v(234, 34),
			font_size = CJK(18, 21, nil, 25)
		}, {
			vertical_align = "middle",
			fit_lines = 1,
			text = "CLICK TO CALL IT EARLY",
			text_align = "left",
			pos = v(28, 40),
			size = v(234, 18),
			font_size = CJK(10, 14, nil, 20)
		}},
		TUTORIAL_1 = {{
			vertical_align = "middle",
			text = "Objective",
			font_size = 22,
			text_align = "center",
			pos = v(52, 60),
			size = v(380, 30),
			anchor = v(0, 30)
		}, {
			vertical_align = "middle",
			fit_lines = 1,
			text = "protect your lands from the enemy attacks.",
			font_size = 16,
			text_align = "center",
			line_height = 0.8,
			color = "gray",
			pos = v(47, 58),
			size = v(390, 18)
		}, {
			vertical_align = "middle",
			fit_lines = 2,
			text = "build defensive towers along the road to stop them.",
			font_size = 12,
			text_align = "center",
			line_height = 0.8,
			color = "gray",
			pos = v(47, 78),
			size = v(390, 26)
		}, {
			vertical_align = "middle",
			color = "black",
			font_size = 12,
			text_align = "center",
			text = "don't let enemies past this point.",
			pos = v(220, 123),
			size = v(148, 36),
			line_height = CJK(0.8, nil, 1.1)
		}, {
			vertical_align = "middle",
			color = "black",
			font_size = 10,
			text_align = "center",
			text = "build towers to defend the road.",
			pos = v(270, 231),
			size = v(117, 27),
			line_height = CJK(0.8, nil, 1.1)
		}, {
			vertical_align = "middle",
			color = "black",
			font_size = 11,
			text_align = "center",
			text = "earn gold by killing enemies.",
			pos = v(178, 274),
			size = v(117, 27),
			line_height = CJK(0.8, nil, 1.1)
		}},
		TUTORIAL_2 = {{
			text = "Tower construction",
			text_align = "center",
			r = 0,
			font_size = 22,
			pos = v(38, 50),
			size = v(389, 30),
			anchor = v(0, 30)
		}, {
			text = "Build towers on strategic points to stop the enemy hordes from getting through.",
			color = "gray",
			text_align = "center",
			r = 0,
			font_size = 14,
			pos = v(46, 52),
			size = v(373, 52)
		}, {
			vertical_align = "middle",
			text_align = "center",
			text = "click these!",
			r = 0.174533,
			font_size = 13,
			color = "dark_red",
			pos = v(26, 126),
			size = v(135, 30),
			line_height = CJK(0.8, nil, 1.1)
		}, {
			vertical_align = "middle",
			text_align = "center",
			text = "this is a strategic point.",
			r = 0,
			font_size = 11,
			line_height = 0.8,
			color = "dark_red",
			pos = v(35, 195),
			size = v(123, 30)
		}, {
			vertical_align = "middle",
			text_align = "center",
			text = "select the tower you want to build!",
			r = 0.087266,
			font_size = 10,
			line_height = 0.8,
			color = "dark_red",
			pos = v(154, 244),
			size = v(154, 34)
		}, {
			vertical_align = "middle",
			text_align = "center",
			text = "wOOt!",
			r = 0.174533,
			font_size = 11,
			line_height = 0.8,
			color = "dark_red",
			pos = v(310, 126),
			size = v(135, 30)
		}, {
			vertical_align = "middle",
			text_align = "center",
			text = "ready for action!",
			r = 0.174533,
			font_size = 12,
			line_height = 0.8,
			color = "dark_red",
			pos = v(310, 221),
			size = v(135, 30)
		}},
		TUTORIAL_3 = {{
			text = "Basic Tower Types",
			font_size = 22,
			text_align = "center",
			pos = v(54, 55),
			size = v(482, 28),
			anchor = v(0, 30)
		}, {
			text = "There are four basic types of towers available.",
			color = "gray",
			fit_lines = 1,
			font_size = 16,
			text_align = "center",
			pos = v(54, 55),
			size = v(482, 22)
		}, {
			text = "ARCHER TOWER",
			color = "dark_red",
			fit_lines = 1,
			font_size = 14,
			text_align = "center",
			pos = v(24, 94),
			size = v(127, 30)
		}, {
			text = "BARRACKS",
			color = "dark_red",
			fit_lines = 1,
			font_size = 14,
			text_align = "center",
			pos = v(162, 94),
			size = v(127, 30)
		}, {
			text = "MAGES’ GUILD",
			color = "dark_red",
			fit_lines = 1,
			font_size = 14,
			text_align = "center",
			pos = v(301, 94),
			size = v(127, 30)
		}, {
			text = "ARTILLERY",
			color = "dark_red",
			fit_lines = 1,
			font_size = 14,
			text_align = "center",
			pos = v(441, 94),
			size = v(126, 30)
		}, {
			vertical_align = "middle",
			fit_lines = 3,
			text = "good rate of fire",
			font_size = 12,
			text_align = "center",
			color = "gray",
			pos = v(33, 219),
			size = v(108, 30),
			line_height = CJK(0.7, nil, 1)
		}, {
			vertical_align = "middle",
			fit_lines = 3,
			text = "soldiers block enemies",
			font_size = 12,
			text_align = "center",
			color = "gray",
			pos = v(170, 218),
			size = v(113, 32),
			line_height = CJK(0.7, nil, 1)
		}, {
			vertical_align = "middle",
			fit_lines = 3,
			text = "high damage, armor piercing",
			font_size = 12,
			text_align = "center",
			color = "gray",
			pos = v(310, 219),
			size = v(110, 31),
			line_height = CJK(0.7, nil, 1)
		}, {
			vertical_align = "middle",
			fit_lines = 3,
			text = "deals area damage",
			font_size = 12,
			text_align = "center",
			color = "gray",
			pos = v(450, 218),
			size = v(109, 31),
			line_height = CJK(0.7, nil, 1)
		}},
		TIP_ARMOR = {{
			text = "ARMORED ENEMIES!",
			fit_lines = 1,
			font_size = 24,
			pos = v(130, 50),
			size = v(320, 30)
		}, {
			text = "some enemies wear armor of different strengths that protects them against non-magical attacks.",
			font_size = 16,
			fit_lines = 4,
			color = "gray",
			pos = v(130, CJK(80, nil, nil, 91)),
			size = v(320, 80)
		}, {
			text = "resists damage from",
			text_align = "center",
			font_size = 15,
			color = "red",
			pos = v(113, 170),
			size = v(117, 42)
		}, {
			text = "Armored enemies take less damage from marksmen, soldiers and artilleries.",
			text_align = "center",
			fit_lines = 3,
			font_size = 18,
			color = "gray",
			pos = v(44, 286),
			size = v(416, 70)
		}},
		TIP_ARMOR_MAGIC = {{
			text = "MAGIC RESISTANT ENEMIES!",
			fit_lines = 1,
			font_size = 24,
			pos = v(118, 81),
			size = v(337, 30),
			anchor = v(0, 30)
		}, {
			color = "gray",
			fit_lines = 4,
			text = "some enemies enjoy different levels of magic resistance that protects them against magical attacks.",
			font_size = 16,
			pos = v(118, CJK(78, 84, nil, 91)),
			size = v(338, 80),
			line_height = CJK(0.9, nil, 1)
		}, {
			text = "resist damage from",
			text_align = "center",
			font_size = 15,
			color = "red",
			pos = v(196, 169),
			size = v(117, 42)
		}, {
			text = "Magic resistant enemies take less damage from wizards.",
			text_align = "center",
			fit_lines = 3,
			font_size = 18,
			color = "gray",
			pos = v(54, 286),
			size = v(400, 70)
		}},
		TIP_RALLY = {{
			text = "COMMAND YOUR TROOPS!",
			fit_lines = 1,
			font_size = 24,
			pos = v(118, 83),
			size = v(337, 30),
			anchor = v(0, 30)
		}, {
			color = "gray",
			fit_lines = 4,
			text = "you can adjust your soldiers rally point to make them defend a different area.",
			font_size = 16,
			pos = v(118, CJK(80, 86, nil, 91)),
			size = v(338, 80),
			line_height = CJK(0.9, nil, 1.1)
		}, {
			text = "rally range",
			color = "blue",
			font_size = 13,
			text_align = "center",
			pos = v(254, 139),
			size = v(168, 21)
		}, {
			color = "red",
			text = "select the rally point control",
			font_size = 12,
			text_align = "center",
			pos = v(71, 319),
			size = v(202, 42),
			line_height = CJK(0.9, nil, 1.1)
		}, {
			color = "red",
			text = "select where you want to move your soldiers",
			font_size = 12,
			text_align = "center",
			pos = v(292, 319),
			size = v(173, 42),
			line_height = CJK(0.9, nil, 1.1)
		}},
		TIP_STRATEGY = {{
			text = "STRATEGY BASICS!",
			font_size = 24,
			text_align = "center",
			pos = v(53, 64),
			size = v(408, 34),
			anchor = v(0, 34)
		}, {
			color = "gray",
			fit_lines = 4,
			text = "Barracks are good for blocking the enemy but lack in attack power. Make sure you have enough firepower to support them!",
			font_size = 16,
			pos = v(60, 66),
			size = v(399, 66),
			line_height = CJK(0.9, nil, 1.1)
		}, {
			vertical_align = "middle",
			text_align = "center",
			text = "Support your soldiers with ranged towers!",
			r = 0.176,
			font_size = 13,
			color = "black",
			pos = v(245, 281),
			size = v(133, 54),
			line_height = CJK(0.8, nil, 1.1)
		}},
		TIP_ARMOR_HARD = {{
			vertical_align = "middle",
			text = "HEAVILY ARMORED ENEMIES!",
			font_size = 22,
			text_align = "center",
			pos = v(60, 30),
			size = v(392, 54)
		}, {
			text = "Some enemies wear heavy armor and are almost impervious to physical damage. In order to kill them hit them with magic attacks!",
			font_size = 18,
			text_align = "center",
			pos = v(60, 75),
			size = v(392, 60)
		}, {
			text = "Use the highest levels of wizards available!",
			font_size = 16,
			text_align = "center",
			pos = v(196, 287),
			size = v(141, 59)
		}},
		TIP_HEROES = {{
			vertical_align = "middle",
			text = "Hero at your command!",
			font_size = 23,
			text_align = "center",
			pos = v(53, 60),
			size = v(408, 38),
			anchor = v(0, 38)
		}, {
			fit_lines = 3,
			color = "gray",
			font_size = 15,
			text_align = "center",
			text = "Heroes are elite units that can face strong enemies and support your forces.",
			pos = v(50, 62),
			size = v(408, 44),
			line_height = CJK(0.75, nil, 1.1)
		}, {
			vertical_align = "middle",
			color = "black",
			font_size = 14,
			text_align = "center",
			text = "Select by clicking on the portrait or hero unit. Hotkey: space bar",
			pos = v(136, 118),
			size = v(189, 49),
			line_height = CJK(0.8, nil, 1.1)
		}, {
			vertical_align = "middle",
			color = "black",
			font_size = 14,
			text_align = "center",
			text = "Click on the path to move the hero.",
			pos = v(296, 255),
			size = v(146, 40),
			line_height = CJK(0.8, nil, 1.1)
		}, {
			color = "black",
			text = "Shows level, health and experience.",
			font_size = 15,
			text_align = "center",
			pos = v(37, 224),
			size = v(102, 68),
			line_height = CJK(0.8, nil, 1.1)
		}, {
			fit_lines = 2,
			color = "gray",
			font_size = 17,
			text_align = "center",
			text = "Heroes gain experience every time they damage an enemy or use an ability.",
			pos = v(54, 310),
			size = v(405, 54),
			line_height = CJK(0.75, nil, 1.1)
		}},
		TIP_UPGRADES = {{
			vertical_align = "middle",
			text = "UPGRADES AND HEROES RESTRICTIONS!",
			font_size = 25,
			text_align = "left",
			pos = v(114, 35),
			size = v(331, 52)
		}, {
			text = "iron and heroic challenges may have restrictions on upgrades!",
			font_size = 18,
			text_align = "center",
			pos = v(40, 108),
			size = v(194, 100)
		}, {
			text = "check the stage description to see:",
			font_size = 17,
			text_align = "left",
			pos = v(48, 288),
			size = v(314, 26)
		}, {
			text = "- max upgrade level allowed",
			font_size = 16,
			text_align = "left",
			pos = v(50, 310),
			size = v(286, 24)
		}, {
			text = "- if heroes are allowed",
			font_size = 16,
			text_align = "left",
			pos = v(50, 328),
			size = v(286, 24)
		}, {
			color = "red",
			text = "max lvl allowed",
			font_size = 10,
			text_align = "center",
			pos = v(400, 316),
			size = v(68, 20),
			line_height = CJK(0.8, nil, 1.1)
		}, {
			color = "red",
			text = "no heroes",
			font_size = 10,
			text_align = "center",
			pos = v(406, 335),
			size = v(57, 19),
			line_height = CJK(0.8, nil, 1.1)
		}},
		TIP_ELITE = {{
			vertical_align = "middle",
			color = "red",
			text = "ELITE STAGE!",
			font_size = 28,
			text_align = "center",
			pos = v(60, 37),
			size = v(392, 50)
		}, {
			text = "This is a stage of extreme difficulty.",
			font_size = 23,
			text_align = "center",
			pos = v(60, 86),
			size = v(392, 60)
		}, {
			text = "Over 50 stars are recommended to face this stage.",
			font_size = 18,
			text_align = "left",
			pos = v(243, 231),
			size = v(218, 108)
		}}
	},
	tower_menu_button_places = {
		v(24, 20),
		v(124, 20),
		v(24, 120),
		v(124, 120),
		tower_menu_button_pos(0, 2),
		tower_menu_button_pos(-1, 1),
		tower_menu_button_pos(1, 1),
		v(128, 118),
		v(74, 140),
		tower_menu_button_pos(-2, 2),
		tower_menu_button_pos(2, 2),
		tower_menu_button_pos(-2, 1),
		tower_menu_button_pos(2, 1),
		tower_menu_button_pos(-3, 1),
		tower_menu_button_pos(3, 1),
		tower_menu_button_pos(-1, 2),
		tower_menu_button_pos(1, 2),
		tower_menu_button_pos(-3, 2),
		tower_menu_button_pos(3, 2),
		tower_menu_button_pos(0, 3),
		tower_menu_button_pos(-2, 3),
		tower_menu_button_pos(2, 3),
		tower_menu_button_pos(-4, 2),
		tower_menu_button_pos(4, 2)
	},
	tower_menu_grid = function(ui_settings)
		local cols = math.max(1, math.floor(ui_settings.tower_menu_grid_cols))
		local rows = math.max(1, math.floor(ui_settings.tower_menu_grid_rows))
		local view_size = v(cols * TOWER_MENU_BUTTON_X_UNIT, rows * TOWER_MENU_GRID_Y_UNIT + TOWER_MENU_GRID_BOTTOM_PADDING)
		local view_pos = v(TOWER_MENU_GRID_CENTER_X - view_size.x * 0.5, TOWER_MENU_GRID_LAST_ROW_Y - (rows - 0.5) * TOWER_MENU_GRID_Y_UNIT)
		local page_y = view_pos.y + view_size.y + TOWER_MENU_GRID_PAGE_BUTTON_SIZE.y * 0.5 + 6
		return {
			cols = cols,
			rows = rows,
			x_unit = TOWER_MENU_BUTTON_X_UNIT,
			y_unit = TOWER_MENU_GRID_Y_UNIT,
			view_pos = view_pos,
			view_size = view_size,
			view_bottom_padding = TOWER_MENU_GRID_BOTTOM_PADDING,
			page_button_size = TOWER_MENU_GRID_PAGE_BUTTON_SIZE,
			background_color = {47, 34, 6, 100},
			background_radius = 10,
			background_padding = 6,
			page_prev_pos = v(TOWER_MENU_GRID_CENTER_X - (cols - 1) * 0.5 * TOWER_MENU_BUTTON_X_UNIT, page_y),
			page_next_pos = v(TOWER_MENU_GRID_CENTER_X + (cols - 1) * 0.5 * TOWER_MENU_BUTTON_X_UNIT, page_y),
			page_prev_image = "options_difArrows_0001",
			page_next_image = "options_difArrows_0002"
		}
	end,
	tower_menu_power_offset = {v(7, -16), v(25, -9), v(31, 8)},
	range_center_offset = v(0, -12),
	tower_menu_center_x = TOWER_MENU_CENTER_X,
	tower_menu_center_y = TOWER_MENU_CENTER_Y,
	power_button_block_styles = {
		kr4_041_ghost = {
			image = "kr4_p_boss_ghost_ui_block_0001",
			animations = {
				block = {
					from = 1,
					to = 18,
					prefix = "kr4_p_boss_ghost_ui_block"
				},
				unblock = {
					from = 21,
					to = 40,
					prefix = "kr4_p_boss_ghost_ui_block",
					sound = "krv_sfx_ghost_captain_power_unlock"
				}
			}
		},
		drow_queen = {
			image = "malicia_powerNet_0001",
			animations = {
				block = {
					to = 14,
					prefix = "malicia_powerNet",
					from = 1
				},
				unblock = {
					to = 20,
					prefix = "malicia_powerNet",
					from = 15
				}
			}
		},
		eb_spider = {
			image = "spiderQueen_powerNet_0001",
			animations = {
				block = {
					to = 14,
					prefix = "spiderQueen_powerNet",
					from = 1
				},
				unblock = {
					to = 20,
					prefix = "spiderQueen_powerNet",
					from = 15
				}
			}
		},
		dragon_boss = {
			image = "ui_redboy_image_0001",
			animations = {
				block = {
					to = 23,
					prefix = "ui_redboy_image",
					from = 1
				},
				unblock = {
					to = 40,
					prefix = "ui_redboy_image",
					from = 24
				}
			}
		}
	},
	hero_portrait_block_styles = {
		boss_princess = {
			image = "hero_stun_fire_0001",
			animations = {
				block = {
					to = 16,
					prefix = "hero_stun_fire",
					from = 1
				},
				loop = {
					to = 26,
					prefix = "hero_stun_fire",
					from = 17
				},
				unblock = {
					to = 43,
					prefix = "hero_stun_fire",
					from = 27
				}
			}
		}
	}
}
