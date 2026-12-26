local width, unit = ctx.PROP_W, ctx.PROP_H
local half = (width - ctx.gap) / 2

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
	size = ctx.size,
	children = {{
		id = "picker",
		class = "KEPicker",
		colors = {
			background = {0, 0, 0, 0}
		}
	}, {
		class = "KView",
		id = "tools",
		children = {
			{
				class = "KELabel",
				id = "tools_title",
				text = _("EDITOR_TPL_TITLE")
			},
			{
				class = "KEProp",
				id = "tools_gen_id",
				title = _("EDITOR_TPL_PROP_GENERATION"),
				value = "kr1"
			},
			{
				class = "KEProp",
				id = "tools_level_name",
				title = _("EDITOR_TPL_PROP_LEVEL"),
				value = "1"
			},
			{
				class = "KEProp",
				id = "tools_game_mode",
				title = _("EDITOR_TPL_PROP_GAME_MODE")
			},
			{
				class = "KEButton",
				id = "tools_load",
				title = _("EDITOR_TPL_BTN_LOAD")
			},
			{
				class = "KEButton",
				id = "tools_undo",
				title = _("EDITOR_TPL_BTN_UNDO")
			},
			{
				class = "KEButton",
				id = "tools_save",
				title = _("EDITOR_TPL_BTN_SAVE")
			},
			{
				class = "KEButton",
				id = "tools_wave_config",
				title = _("EDITOR_UI_WAVE_CONFIG")
			},
			{
				class = "KEButton",
				id = "tools_wave_preview",
				title = _("EDITOR_UI_WAVE_PREVIEW")
			},
			{
				class = "KEButton",
				id = "tools_options",
				title = _("OPTIONS")
			},
			{
				class = "KEButton",
				id = "tools_back_to_map",
				title = _("EDITOR_UI_BACK_TO_MAP")
			}
		}
	}, {
		class = "KView",
		id = "rail",
		children = {{
			class = "KEButton",
			id = "tools_entities",
			title = _("EDITOR_TPL_PANEL_ENTITIES")
		}, {
			class = "KEButton",
			id = "tools_paths",
			title = _("EDITOR_TPL_PANEL_PATHS")
		}, {
			class = "KEButton",
			id = "tools_grid",
			title = _("EDITOR_TPL_PANEL_GRID")
		}, {
			class = "KEButton",
			id = "tools_fold",
			title = "Tab"
		}}
	}, {
		class = "KView",
		id = "status",
		children = {{
			class = "KEPointerPos",
			id = "tools_pointer_pos"
		}, {
			class = "KELabel",
			id = "tools_hint"
		}, {
			class = "KEButton",
			id = "tools_fit",
			title = "100%"
		}}
	}, {
		class = "KView",
		id = "entities",
		children = {{
			class = "KEButton",
			id = "entities_close",
			title = ">"
		}, {
			class = "KELabel",
			id = "entities_title",
			text = _("EDITOR_TPL_PANEL_ENTITIES")
		}, {
			style = "vertical",
			class = "KELayout",
			id = "entities_selected",
			children = {{
				id = "entities_back",
				title = "Esc",
				class = "KEButton"
			}, {
				style = "horizontal",
				class = "KELayout",
				children = {{
					id = "entities_duplicate",
					title = _("EDITOR_TPL_BTN_DUPLICATE_ENTITY"),
					class = "KEButton",
					size = v(half, unit)
				}, {
					id = "entities_delete",
					title = _("EDITOR_TPL_BTN_DELETE_ENTITY"),
					class = "KEButton",
					size = v(half, unit)
				}}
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
			children = {{
				id = "entities_insert_template",
				title = _("EDITOR_TPL_PROP_TEMPLATE_NAME"),
				class = "KEProp",
				editable = true
			}, {
				id = "entities_insert",
				title = _("EDITOR_TPL_BTN_INSERT_ENTITY"),
				class = "KEButton"
			}, {
				id = "entities_filter",
				title = "",
				class = "KEProp",
				editable = true
			}, {
				id = "entities_list",
				class = "KEList",
				size = v(width, unit)
			}}
		}}
	}, {
		class = "KView",
		id = "paths",
		children = {{
			class = "KEButton",
			id = "paths_close",
			title = ">"
		}, {
			class = "KELabel",
			id = "paths_title",
			text = _("EDITOR_TPL_PANEL_PATHS")
		}, {
			style = "vertical",
			class = "KELayout",
			id = "paths_props",
			children = {{
				style = "vertical",
				class = "KELayout",
				id = "paths_list_section",
				children = {{
					class = "KESep",
					title = _("EDITOR_TPL_SEP_PATH_LIST")
				}, {
					id = "paths_list",
					class = "KEList",
					size = v(width, unit * 4)
				}, {
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "path_create",
						title = _("EDITOR_TPL_BTN_CREATE_PATH"),
						class = "KEButton",
						size = v(half, unit)
					}, {
						id = "path_remove",
						title = _("EDITOR_TPL_BTN_REMOVE_PATH"),
						class = "KEButton",
						size = v(half, unit)
					}}
				}, {
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "path_duplicate",
						title = _("EDITOR_TPL_BTN_DUPLICATE_PATH"),
						class = "KEButton",
						size = v(half, unit)
					}, {
						id = "path_flip",
						title = _("EDITOR_TPL_BTN_MIRROR"),
						class = "KEButton",
						size = v(half, unit)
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
				id = "path_node_extend",
				title = _("EDITOR_TPL_BTN_EXTEND_PATH"),
				class = "KEButton"
			}, {
				style = "vertical",
				class = "KELayout",
				id = "paths_node_selected",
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
					id = "path_node_subdivide",
					title = _("EDITOR_TPL_BTN_SUBDIVIDE_PATH"),
					class = "KEButton"
				}, {
					id = "path_node_remove",
					title = _("EDITOR_TPL_BTN_REMOVE"),
					class = "KEButton"
				}}
			}}
		}}
	}, {
		class = "KView",
		id = "grid",
		children = {{
			class = "KEButton",
			id = "grid_close",
			title = ">"
		}, {
			class = "KELabel",
			id = "grid_title",
			text = _("EDITOR_TPL_PANEL_GRID")
		}, {
			style = "vertical",
			class = "KELayout",
			id = "grid_props",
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
						size = v(half, unit)
					}, {
						id = "paint_type_land",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_LAND"),
						size = v(half, unit)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "paint_type_water",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_WATER"),
						size = v(half, unit)
					}, {
						id = "paint_type_cliff",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_CLIFF"),
						size = v(half, unit)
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
						size = v(half, unit)
					}, {
						id = "paint_flag_nowalk",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_UNWALKABLE"),
						size = v(half, unit)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "paint_flag_faerie",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_FAERIE"),
						size = v(half, unit)
					}, {
						id = "paint_flag_ice",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_ICE"),
						size = v(half, unit)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "paint_flag_flying_nw",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_FLYING"),
						size = v(half, unit)
					}}
				},
				{
					class = "KESep",
					id = "brush_size",
					title = _("EDITOR_TPL_SEP_BRUSH_SIZE")
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "brush_size_inc",
						class = "KEButton",
						title = "+",
						size = v(half, unit)
					}, {
						id = "brush_size_dec",
						class = "KEButton",
						title = "-",
						size = v(half, unit)
					}}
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
						size = v(half, unit)
					}, {
						id = "grid_left_inc",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_LEFT_INC"),
						size = v(half, unit)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "grid_right_dec",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_RIGHT_DEC"),
						size = v(half, unit)
					}, {
						id = "grid_right_inc",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_RIGHT_INC"),
						size = v(half, unit)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "grid_down_dec",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_DOWN_DEC"),
						size = v(half, unit)
					}, {
						id = "grid_down_inc",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_DOWN_INC"),
						size = v(half, unit)
					}}
				},
				{
					style = "horizontal",
					class = "KELayout",
					children = {{
						id = "grid_up_dec",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_UP_DEC"),
						size = v(half, unit)
					}, {
						id = "grid_up_inc",
						class = "KEButton",
						title = _("EDITOR_TPL_BTN_GRID_UP_INC"),
						size = v(half, unit)
					}}
				},
				{
					id = "grid_show_mode",
					class = "KEButton",
					title = _("EDITOR_UI_GRID_SHOW_TERRAIN_TAGS")
				}
			}
		}}
	}, {
		can_drag = true,
		class = "KView",
		id = "nav",
		hidden = true,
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
