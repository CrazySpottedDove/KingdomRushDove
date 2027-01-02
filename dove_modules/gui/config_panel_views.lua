local class = require("middleclass")
local EditablePanelView = require("dove_modules.gui.editable_panel_view")
local configer = require("dove_modules.configer")

local ConfigPanelView = class("ConfigPanelView", EditablePanelView)

function ConfigPanelView:initialize(sw, sh, keyboard, controller, theme)
	local default = configer.default("config")

	default.on = configer.default("criket").on

	EditablePanelView.initialize(self, sw, sh, _("MAP_UI_CUSTOM_CONFIG_TITLE"), keyboard, controller, default, nil, theme)
	self:set_key_label_map({
		hero_level_at_start = _("MAP_UI_CFG_HERO_LEVEL_AT_START"),
		reverse_path = _("MAP_UI_CFG_REVERSE_PATH"),
		enabled = _("MAP_UI_CFG_ENABLED"),
		enemy_count_multiplier = _("MAP_UI_CFG_ENEMY_COUNT_MULTIPLIER"),
		enemy_gold_multiplier = _("MAP_UI_CFG_ENEMY_GOLD_MULTIPLIER"),
		enemy_health_multiplier = _("MAP_UI_CFG_ENEMY_HEALTH_MULTIPLIER"),
		enemy_damage_multiplier = _("MAP_UI_CFG_ENEMY_DAMAGE_MULTIPLIER"),
		enemy_health_damage_multiplier = _("MAP_UI_CFG_ENEMY_HEALTH_DAMAGE_MULTIPLIER"),
		enemy_speed_multiplier = _("MAP_UI_CFG_ENEMY_SPEED_MULTIPLIER"),
		gold_multiplier = _("MAP_UI_CFG_GOLD_MULTIPLIER"),
		hero_damage_multiplier = _("MAP_UI_CFG_HERO_DAMAGE_MULTIPLIER"),
		hero_xp_gain_multiplier = _("MAP_UI_CFG_HERO_XP_GAIN_MULTIPLIER"),
		hero_health_damage_multiplier = _("MAP_UI_CFG_HERO_HEALTH_DAMAGE_MULTIPLIER"),
		ban_random_towers = _("MAP_UI_CFG_BAN_RANDOM_TOWERS"),
		random_creeps = _("MAP_UI_CFG_RANDOM_CREEPS"),
		build_random_towers = _("MAP_UI_CFG_BUILD_RANDOM_TOWERS"),
		random_hero = _("MAP_UI_CFG_RANDOM_HERO"),
		tower_cooldown_divider = _("MAP_UI_CFG_TOWER_COOLDOWN_DIVIDER"),
		tower_damage_multiplier = _("MAP_UI_CFG_TOWER_DAMAGE_MULTIPLIER"),
		tower_range_multiplier = _("MAP_UI_CFG_TOWER_RANGE_MULTIPLIER"),
		extra_soldiers = _("MAP_UI_CFG_EXTRA_SOLDIERS"),
		on = _("MAP_UI_CRIKET_ENABLED")
	})
	self:set_config_ui({
		fields = {
			on = {
				description = _("MAP_UI_CRIKET_ENABLED_DESC")
			}
		},
		order = {"enabled", "on", {
			group = "custom_config"
		}},
		groups = {
			custom_config = {{
				title = _("MAP_UI_CFG_GROUP_ENEMIES"),
				keys = {"enemy_count_multiplier", "enemy_health_multiplier", "enemy_damage_multiplier", "enemy_health_damage_multiplier", "enemy_speed_multiplier", "enemy_gold_multiplier"}
			}, {
				title = _("MAP_UI_CFG_GROUP_HEROES"),
				keys = {"hero_level_at_start", "hero_damage_multiplier", "hero_health_damage_multiplier", "hero_xp_gain_multiplier", "extra_soldiers"}
			}, {
				title = _("MAP_UI_CFG_GROUP_TOWERS"),
				keys = {"tower_damage_multiplier", "tower_range_multiplier", "tower_cooldown_divider", "gold_multiplier", "enemy_gold_multiplier"}
			}, {
				title = _("MAP_UI_CFG_GROUP_RANDOM"),
				keys = {"reverse_path", "random_creeps", "build_random_towers", "ban_random_towers", "random_hero"}
			}}
		}
	})
end

function ConfigPanelView:load()
	local config = table.clone(configer.config())

	config.on = configer.criket().on
	self.data_group:set_all_data(config)
end

function ConfigPanelView:save()
	local data = self.data_group:get_all_data()

	if data.on ~= configer.criket().on then
		configer.reload("criket").on = data.on
		configer.save("criket")
	end

	local config = configer.config()
	data.on = nil
	if not table.deepequal(config, data) then
		config.on = nil
		table.merge(config, data)
		configer.save("config")
	end
end

local KeysetPanelView = class("KeysetPanelView", EditablePanelView)

function KeysetPanelView:initialize(sw, sh, keyboard, controller, theme)
	EditablePanelView.initialize(self, sw, sh, _("MAP_UI_KEYSET_TITLE"), keyboard, controller, configer.default("keyset"), nil, theme)
	self:set_key_label_map({
		pow_1 = _("MAP_UI_KEY_POW_1"),
		pow_2 = _("MAP_UI_KEY_POW_2"),
		hero_1 = _("MAP_UI_KEY_HERO_1"),
		hero_2 = _("MAP_UI_KEY_HERO_2"),
		hero_3 = _("MAP_UI_KEY_HERO_3"),
		hero_4 = _("MAP_UI_KEY_HERO_4"),
		hero_5 = _("MAP_UI_KEY_HERO_5"),
		reinforce = _("MAP_UI_KEY_REINFORCE"),
		reinforce_other = _("MAP_UI_KEY_REINFORCE_OTHER"),
		next_wave = _("MAP_UI_KEY_NEXT_WAVE"),
		slow = _("MAP_UI_KEY_SLOW"),
		quick = _("MAP_UI_KEY_QUICK"),
		normal = _("MAP_UI_KEY_NORMAL"),
		criket_toggle = _("MAP_UI_KEY_CRIKET_TOGGLE"),
		barrack_seek = _("MAP_UI_KEY_BARRACK_SEEK"),
		hero_menu_toggle = _("MAP_UI_KEY_HERO_MENU_TOGGLE"),
		force_next_wave = _("MAP_UI_KEY_FORCE_NEXT_WAVE"),
		wealthy = _("MAP_UI_KEY_WEALTHY"),
		healthy = _("MAP_UI_KEY_HEALTHY"),
		fps = _("MAP_UI_KEY_FPS"),
		restart = _("MAP_UI_KEY_RESTART"),
		damage_trace_toggle = _("INGAME_UI_DAMAGE_TRACE"),
		time_rewind_toggle = _("INGAME_UI_TIME_REWIND"),
		random_towers = _("MAP_UI_KEY_RANDOM_TOWERS")
	})
end

function KeysetPanelView:load()
	self.data_group:set_all_data(configer.keyset())
end

function KeysetPanelView:save()
	local keyset = configer.keyset()

	for k, v in pairs(self.data_group:get_all_data()) do
		keyset[k] = v
	end

	configer.save("keyset")
end

local UISettingsPanelView = class("UIPanelView", EditablePanelView)

function UISettingsPanelView:initialize(sw, sh, keyboard, controller, theme)
	EditablePanelView.initialize(self, sw, sh, _("MAP_UI_UI_SETTINGS"), keyboard, controller, configer.default("ui_settings"), nil, theme)
	self:set_key_label_map({
		hud_scale = _("MAP_UI_UISET_HUD_SCALE"),
		damage_numbers_enabled = _("MAP_UI_UISET_DAMAGE_NUMBERS"),
		heal_numbers_enabled = _("MAP_UI_UISET_HEAL_NUMBERS"),
		perf_enabled = _("MAP_UI_UISET_PERF_ENABLED"),
		coordinate_enabled = _("MAP_UI_UISET_COORDINATE"),
		hero_menu_enabled = _("MAP_UI_UISET_HERO_MENU"),
		tower_menu_enabled = _("MAP_UI_UISET_TOWER_MENU"),
		tower_menu_grid_background_hidden = _("MAP_UI_UISET_TOWER_MENU_GRID_BG_HIDDEN"),
		tower_menu_grid_rows = _("MAP_UI_UISET_TOWER_MENU_GRID_ROWS"),
		tower_menu_grid_cols = _("MAP_UI_UISET_TOWER_MENU_GRID_COLS"),
		game_gui_minified = _("MAP_UI_UISET_GAME_GUI_MINIFIED"),
		time_rewind_enabled = _("INGAME_UI_TIME_REWIND"),
		damage_trace_enabled = _("MAP_UI_UISET_DAMAGE_TRACE")
	})
	self:set_config_ui({
		order = {{
			group = "ui_settings"
		}},
		groups = {
			ui_settings = {{
				title = _("MAP_UI_UISET_GROUP_FEATURES"),
				keys = {"hero_menu_enabled", "tower_menu_enabled", "damage_numbers_enabled", "heal_numbers_enabled", "damage_trace_enabled", "time_rewind_enabled"}
			}, {
				title = _("MAP_UI_UISET_GROUP_TOWER_UPGRADE_MENU"),
				keys = {"tower_menu_grid_rows", "tower_menu_grid_cols", "tower_menu_grid_background_hidden"}
			}, {
				title = _("MAP_UI_UISET_GROUP_DEBUG"),
				keys = {"perf_enabled", "coordinate_enabled"}
			}, {
				title = _("MAP_UI_UISET_GROUP_OTHER"),
				keys = {"hud_scale", "game_gui_minified"}
			}}
		}
	})
end

function UISettingsPanelView:load()
	local ui_settings = configer.ui_settings()

	if IS_ANDROID then
		-- 这里要通过长宽比来判断，因为有些安卓设备虽然是移动平台但屏幕比较大，适合用桌面版的 HUD 布局和大小
		local aspect_ratio = self.sw / self.sh
		if aspect_ratio > 1920 / 1080 and ui_settings.hud_scale < 1.35 then
			-- 屏幕更宽的设备使用放大 HUD，屏幕更窄的设备使用桌面的 HUD
			ui_settings.hud_scale = 1.35
			configer.save("ui_settings")
		end
	end
	self.data_group:set_all_data(ui_settings)
end

function UISettingsPanelView:save()
	local ui_settings = configer.ui_settings()

	for k, v in pairs(self.data_group:get_all_data()) do
		ui_settings[k] = v
	end

	configer.save("ui_settings")
end

return {
	ConfigPanelView = ConfigPanelView,
	KeysetPanelView = KeysetPanelView,
	UISettingsPanelView = UISettingsPanelView
}
