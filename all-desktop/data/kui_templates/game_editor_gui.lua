return {
	class = "KWindow",
	r = 0,
	alpha = 1,
	clip = false,
	id = "window",
	anchor = v(0, 0),
	colors = {
		background = {0, 0, 0, 0}
	},
	disabled_tint_color = {150, 150, 150, 255},
	origin = v(0, 0),
	padding = v(0, 0),
	pos = v(0, 0),
	scale = v(1, 1),
	size = v(1440, 1080),
	children = {{
		id = "picker",
		class = "KEPicker",
		colors = {
			background = {0, 0, 0, 0}
		}
	}, {
		can_drag = true,
		class = "KView",
		id = "tools",
		pos = v(100, 100),
		size = v(200, 500),
		colors = {
			background = {200, 200, 200, 255}
		},
		children = {{
			text = "X",
			class = "KButton",
			id = "tools_close",
			colors = {
				background = {120, 120, 120, 255}
			},
			size = v(20, 20),
			pos = v(0, 0),
			text_offset = v(0, 4)
		}, {
			text = _("EDITOR_TPL_TITLE"),
			class = "KLabel",
			id = "tools_title",
			text_align = "left",
			font_name = "h",
			font_size = 12,
			colors = {
				background = {180, 180, 180, 255}
			},
			size = v(180, 20),
			pos = v(20, 0),
			text_offset = v(10, 4)
		}, {
			style = "vertical",
			class = "KELayout",
			pos = v(10, 30),
			children = {
				{
					class = "KEPointerPos",
					id = "tools_pointer_pos"
				},
				{
					class = "KESep",
					title = "Level"
				},
				{
					id = "tools_gen_id",
					title = _("EDITOR_TPL_PROP_GENERATION"),
					class = "KEProp",
					value = "kr1",
					editable = true
				},
				{
					id = "tools_level_name",
					title = _("EDITOR_TPL_PROP_LEVEL"),
					class = "KEProp",
					value = "1"
				},
				{
					id = "tools_game_mode",
					title = _("EDITOR_TPL_PROP_GAME_MODE"),
					class = "KEPropNum",
					value = 1
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "tools_save",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_SAVE"),
						size = v(86, 20)
					}, {
						id = "tools_load",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_LOAD"),
						size = v(86, 20)
					}}
				},
				{
					id = "tools_recover",
					title = _("EDITOR_TPL_BTN_RECOVER"),
					class = "KEButton"
				},
				{
					id = "tools_undo",
					title = _("EDITOR_TPL_BTN_UNDO"),
					class = "KEButton"
				},
				{
					class = "KESep",
					title = "Tools"
				},
				{
					id = "tools_general",
					title = _("EDITOR_TPL_PANEL_GENERAL"),
					class = "KEButton"
				},
				{
					id = "tools_entities",
					title = _("EDITOR_TPL_PANEL_ENTITIES"),
					class = "KEButton"
				},
				{
					id = "tools_paths",
					title = _("EDITOR_TPL_PANEL_PATHS"),
					class = "KEButton"
				},
				{
					id = "tools_grid",
					title = _("EDITOR_TPL_PANEL_GRID"),
					class = "KEButton"
				},
				{
					id = "tools_nav",
					title = _("EDITOR_TPL_PANEL_NAV"),
					class = "KEButton"
				},
				{
					class = "KESep",
					title = "Toggles"
				},
				{
					id = "tg_safe_frame",
					title = _("EDITOR_TPL_BTN_TOGGLE_SAFE_FRAME"),
					class = "KEButton"
				}
			}
		}}
	}, {
		can_drag = true,
		class = "KView",
		id = "general",
		pos = v(300, 100),
		size = v(200, 200),
		colors = {
			background = {220, 220, 220, 255}
		},
		children = {{
			text = "X",
			class = "KButton",
			id = "general_close",
			colors = {
				background = {120, 120, 120, 255}
			},
			size = v(20, 20),
			pos = v(0, 0),
			text_offset = v(0, 4)
		}, {
			text = _("EDITOR_TPL_PANEL_GENERAL"),
			class = "KLabel",
			id = "general_title",
			text_align = "left",
			colors = {
				background = {180, 180, 180, 255}
			},
			size = v(180, 20),
			pos = v(20, 0),
			text_offset = v(10, 4)
		}}
	}, {
		can_drag = true,
		class = "KView",
		id = "entities",
		pos = v(500, 100),
		size = v(200, 500),
		colors = {
			background = {220, 220, 220, 255}
		},
		children = {{
			text = "X",
			class = "KButton",
			id = "entities_close",
			colors = {
				background = {120, 120, 120, 255}
			},
			size = v(20, 20),
			pos = v(0, 0),
			text_offset = v(0, 4)
		}, {
			text = _("EDITOR_TPL_PANEL_ENTITIES"),
			class = "KLabel",
			id = "entities_title",
			text_align = "left",
			colors = {
				background = {180, 180, 180, 255}
			},
			size = v(180, 20),
			pos = v(20, 0),
			text_offset = v(10, 4)
		}, {
			style = "vertical",
			class = "KELayout",
			id = "entities_selected",
			pos = v(10, 30),
			children = {{
				id = "entities_delete",
				title = _("EDITOR_TPL_BTN_DELETE_ENTITY"),
				class = "KEButton"
			}, {
				id = "entities_duplicate",
				title = _("EDITOR_TPL_BTN_DUPLICATE_ENTITY"),
				class = "KEButton"
			}, {
				id = "entities_id",
				title = "Id",
				class = "KEProp",
				prop_name = "id"
			}, {
				id = "entities_template",
				title = _("EDITOR_TPL_PROP_TEMPLATE_NAME"),
				class = "KEProp",
				prop_name = "template_name"
			}, {
				id = "entities_pos",
				title = _("EDITOR_TPL_PROP_COORDS"),
				class = "KEPropCoords",
				prop_name = "pos"
			}, {
				id = "entities_custom_props",
				style = "vertical",
				class = "KELayout"
			}}
		}, {
			style = "vertical",
			class = "KELayout",
			id = "entities_deselected",
			pos = v(10, 30),
			children = {{
				style = "horizontal",
				class = "KELayout",
				children = {{
					id = "entities_show",
					title = _("EDITOR_TPL_BTN_SHOW_ENTITIES"),
					class = "KEButton",
					size = v(88, 20)
				}, {
					id = "entities_hide",
					title = _("EDITOR_TPL_BTN_HIDE_ENTITIES"),
					class = "KEButton",
					size = v(88, 20)
				}}
			}, {
				id = "entities_insert",
				title = _("EDITOR_TPL_BTN_INSERT_ENTITY"),
				class = "KEButton"
			}, {
				id = "entities_insert_template",
				title = _("EDITOR_TPL_PROP_TEMPLATE_NAME"),
				class = "KEProp",
				editable = true
			}}
		}}
	}, {
		can_drag = true,
		class = "KView",
		id = "paths",
		pos = v(700, 100),
		size = v(200, 700),
		colors = {
			background = {220, 220, 220, 255}
		},
		children = {{
			text = "X",
			class = "KButton",
			id = "paths_close",
			colors = {
				background = {120, 120, 120, 255}
			},
			size = v(20, 20),
			pos = v(0, 0),
			text_offset = v(0, 4)
		}, {
			text = _("EDITOR_TPL_PANEL_PATHS"),
			class = "KLabel",
			id = "paths_title",
			text_align = "left",
			colors = {
				background = {180, 180, 180, 255}
			},
			size = v(180, 20),
			pos = v(20, 0),
			text_offset = v(10, 4)
		}, {
			style = "vertical",
			class = "KELayout",
			id = "paths_props",
			pos = v(10, 30),
			children = {{
				style = "vertical",
				class = "KELayout",
				id = "paths_list_section",
				pos = v(10, 30),
				children = {{
					class = "KESep",
					title = _("EDITOR_TPL_SEP_PATH_LIST")
				}, {
					id = "paths_list",
					class = "KEList",
					size = v(0, 80)
				}, {
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "path_create",
						title = _("EDITOR_TPL_BTN_CREATE_PATH"),
						class = "KEButton",
						size = v(88, 20)
					}, {
						id = "path_remove",
						title = _("EDITOR_TPL_BTN_REMOVE_PATH"),
						class = "KEButton",
						size = v(88, 20)
					}}
				}, {
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "path_move_up",
						title = _("EDITOR_TPL_BTN_MOVE_UP"),
						class = "KEButton",
						size = v(88, 20)
					}, {
						id = "path_move_down",
						title = _("EDITOR_TPL_BTN_MOVE_DOWN"),
						class = "KEButton",
						size = v(88, 20)
					}}
				}, {
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "path_duplicate",
						title = _("EDITOR_TPL_BTN_DUPLICATE_PATH"),
						class = "KEButton",
						size = v(88, 20)
					}, {
						id = "path_flip",
						title = _("EDITOR_TPL_BTN_MIRROR"),
						class = "KEButton",
						size = v(88, 20)
					}}
				}, {
					id = "path_preview",
					title = _("EDITOR_TPL_BTN_VIEW_SUBPATHS"),
					class = "KEButton"
				}, {
					id = "path_active",
					class = "KEPropBool",
					value = true,
					title = _("EDITOR_TPL_PROP_ACTIVE"),
					inactive_title = "inactive"
				}, {
					id = "path_connects_to",
					title = _("EDITOR_TPL_PROP_CONNECTS_TO"),
					class = "KEPropNum",
					value = -1
				}}
			}, {
				style = "vertical",
				class = "KELayout",
				id = "paths_node_selected",
				pos = v(10, 30),
				children = {{
					class = "KESep",
					title = _("EDITOR_TPL_SEP_NODES")
				}, {
					id = "path_node_id",
					title = _("EDITOR_TPL_PROP_SELECTED_NODE"),
					class = "KEProp"
				}, {
					id = "path_node_pos",
					title = _("EDITOR_TPL_PROP_COORDS"),
					class = "KEPropCoords"
				}, {
					id = "path_node_width",
					title = _("EDITOR_TPL_PROP_NODE_WIDTH"),
					class = "KEPropNum",
					value = 20
				}, {
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "path_node_subdivide",
						title = _("EDITOR_TPL_BTN_SUBDIVIDE_PATH"),
						class = "KEButton",
						size = v(88, 20)
					}, {
						id = "path_node_extend",
						title = _("EDITOR_TPL_BTN_EXTEND_PATH"),
						class = "KEButton",
						size = v(88, 20)
					}}
				}, {
					id = "path_node_remove",
					title = _("EDITOR_TPL_BTN_REMOVE"),
					class = "KEButton"
				}}
			}}
		}}
	}, {
		can_drag = true,
		class = "KView",
		id = "grid",
		pos = v(900, 100),
		size = v(200, 550),
		colors = {
			background = {220, 220, 220, 255}
		},
		children = {{
			text = "X",
			class = "KButton",
			id = "grid_close",
			colors = {
				background = {120, 120, 120, 255}
			},
			size = v(20, 20),
			pos = v(0, 0),
			text_offset = v(0, 4)
		}, {
			text = _("EDITOR_TPL_PANEL_GRID"),
			class = "KLabel",
			id = "grid_title",
			text_align = "left",
			colors = {
				background = {180, 180, 180, 255}
			},
			size = v(180, 20),
			pos = v(20, 0),
			text_offset = v(10, 4)
		}, {
			style = "vertical",
			class = "KELayout",
			pos = v(10, 30),
			children = {
				{
					class = "KECellInfo",
					id = "cell_info"
				},
				{
					class = "KESep",
					title = _("EDITOR_TPL_SEP_TERRAIN")
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "paint_type_none",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_NONE"),
						size = v(88, 20)
					}, {
						id = "paint_type_land",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_LAND"),
						size = v(88, 20)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "paint_type_water",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_WATER"),
						size = v(88, 20)
					}, {
						id = "paint_type_cliff",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_CLIFF"),
						size = v(88, 20)
					}}
				},
				{
					class = "KESep",
					title = _("EDITOR_TPL_SEP_FLAGS")
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "paint_flag_shallow",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_SHALLOW"),
						size = v(88, 20)
					}, {
						id = "paint_flag_nowalk",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_UNWALKABLE"),
						size = v(88, 20)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "paint_flag_faerie",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_FAERIE"),
						size = v(88, 20)
					}, {
						id = "paint_flag_ice",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_ICE"),
						size = v(88, 20)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "paint_flag_flying_nw",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_FLYING"),
						size = v(88, 20)
					}}
				},
				{
					class = "KESep",
					title = _("EDITOR_TPL_SEP_BRUSH_SIZE")
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "brush_size_inc",
						class = "KEButton",
						title = "+",
						size = v(88, 20)
					}, {
						id = "brush_size_dec",
						class = "KEButton",
						title = "-",
						size = v(88, 20)
					}}
				},
				{
					class = "KESep",
					title = _("EDITOR_TPL_PANEL_GRID")
				},
				{
					style = "vertical",
					class = "KELayout",
					children = {{
						prop_name = "grid_size",
						class = "KEPropCoords",
						id = "grid_size",
						title = _("EDITOR_TPL_PROP_GRID_SIZE"),
						step = 2
					}, {
						prop_name = "grid_offset",
						class = "KEPropCoords",
						id = "grid_offset",
						title = _("EDITOR_TPL_PROP_OFFSET_PX"),
						step = 16
					}}
				},
				{
					class = "KESep",
					title = _("EDITOR_TPL_SEP_GRID_RANGE")
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "grid_left_dec",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_LEFT_DEC"),
						size = v(88, 20)
					}, {
						id = "grid_left_inc",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_LEFT_INC"),
						size = v(88, 20)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "grid_right_dec",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_RIGHT_DEC"),
						size = v(88, 20)
					}, {
						id = "grid_right_inc",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_RIGHT_INC"),
						size = v(88, 20)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "grid_down_dec",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_DOWN_DEC"),
						size = v(88, 20)
					}, {
						id = "grid_down_inc",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_DOWN_INC"),
						size = v(88, 20)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "grid_up_dec",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_UP_DEC"),
						size = v(88, 20)
					}, {
						id = "grid_up_inc",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_UP_INC"),
						size = v(88, 20)
					}}
				}
			}
		}}
	}, {
		can_drag = true,
		class = "KView",
		id = "nav",
		pos = v(300, 100),
		size = v(200, 440),
		colors = {
			background = {220, 220, 220, 255}
		},
		children = {{
			text = "X",
			class = "KButton",
			id = "nav_close",
			colors = {
				background = {120, 120, 120, 255}
			},
			size = v(20, 20),
			pos = v(0, 0),
			text_offset = v(0, 4)
		}, {
			text = _("EDITOR_TPL_PANEL_NAV"),
			class = "KLabel",
			id = "nav_title",
			text_align = "left",
			colors = {
				background = {180, 180, 180, 255}
			},
			size = v(180, 20),
			pos = v(20, 0),
			text_offset = v(10, 4)
		}, {
			style = "vertical",
			class = "KELayout",
			pos = v(10, 30),
			children = {
				{
					class = "KESep",
					title = _("EDITOR_TPL_SEP_MODE")
				},
				{
					id = "nav_mode_override_active",
					class = "KEPropBool",
					value = true,
					title = _("EDITOR_TPL_PROP_NAV_MESH"),
					inactive_title = _("EDITOR_TPL_PROP_NAV_DEFAULT")
				},
				{
					id = "nav_sel_id",
					title = _("EDITOR_TPL_PROP_SELECTED_ID"),
					class = "KEProp",
					prop_name = "nav_sel_id"
				},
				{
					id = "nav_holder_id",
					title = _("EDITOR_TPL_PROP_HOLDER_ID"),
					class = "KEProp",
					prop_name = "nav_holder_id"
				},
				{
					class = "KESep",
					title = _("EDITOR_TPL_SEP_DIRECTIONS")
				},
				{
					class = "KEEnum",
					id = "nav_id_top"
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "nav_id_left",
						style = "half",
						class = "KEEnum"
					}, {
						id = "nav_id_right",
						style = "half",
						class = "KEEnum"
					}}
				},
				{
					class = "KEEnum",
					id = "nav_id_bottom"
				},
				{
					class = "KESep",
					title = "actions"
				},
				{
					id = "nav_adds_missing_numbers",
					title = "adds missing numbers",
					class = "KEButton"
				},
				{
					id = "nav_nearest_sel",
					title = "nearest selected",
					class = "KEButton"
				},
				{
					id = "nav_nearest_all",
					title = "nearest all",
					class = "KEButton"
				},
				{
					id = "nav_clear_all",
					title = "clear all",
					class = "KEButton"
				},
				{
					id = "nav_renumber_holders",
					title = "renumber (WARN!)",
					class = "KEButton"
				}
			}
		}}
	}}
}
