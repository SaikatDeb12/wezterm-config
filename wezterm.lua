local wezterm = require("wezterm")
local config = wezterm.config_builder()
local act = wezterm.action

-- ==============================
-- General
-- ==============================

config.font_size = 13
config.font = wezterm.font("FiraCode Nerd Font")
config.color_scheme = "Catppuccin Mocha"

config.window_decorations = "RESIZE"
config.enable_tab_bar = true
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true

config.window_padding = {
	left = 8,
	right = 8,
	top = 6,
	bottom = 6,
}

config.colors = {
	-- cursor_bg = "#7aa2f7",
	cursor_border = "#7aa2f7",
}

-- ==============================
-- Performance
-- ==============================

config.enable_wayland = false
config.max_fps = 120
config.animation_fps = 120

-- ==============================
-- Key Bindings
-- ==============================

config.keys = {
	-- Close pane
	{
		key = "x",
		mods = "CTRL|SHIFT",
		action = wezterm.action.CloseCurrentPane({ confirm = true }),
	},

	-- Split panes
	{
		key = "l",
		mods = "CTRL|SHIFT",
		action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	{
		key = "j",
		mods = "CTRL|SHIFT",
		action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
	},

	-- Move between panes (vim style)
	{
		key = "h",
		mods = "CTRL",
		action = wezterm.action.ActivatePaneDirection("Left"),
	},
	{
		key = "j",
		mods = "CTRL",
		action = wezterm.action.ActivatePaneDirection("Down"),
	},
	{
		key = "k",
		mods = "CTRL",
		action = wezterm.action.ActivatePaneDirection("Up"),
	},
	{
		key = "l",
		mods = "CTRL",
		action = wezterm.action.ActivatePaneDirection("Right"),
	},

	{
		key = ";",
		mods = "CTRL",
		action = wezterm.action.ClearScrollback("ScrollbackAndViewport"),
	},

	-- Next tab
	{
		key = "l",
		mods = "ALT",
		action = wezterm.action.ActivateTabRelative(1),
	},

	-- Previous tab
	{
		key = "h",
		mods = "ALT",
		action = wezterm.action.ActivateTabRelative(-1),
	},

	{
		key = "r",
		mods = "ALT",
		action = wezterm.action.PromptInputLine({
			description = "Rename tab:",
			action = wezterm.action_callback(function(window, pane, line)
				if line then
					window:active_tab():set_title(line)
				end
			end),
		}),
	},

	-- Toggle zoom
	{
		key = "f",
		mods = "ALT",
		action = wezterm.action.TogglePaneZoomState,
	},

	-- Arrange Tabs
	{ key = "{", mods = "SHIFT|ALT", action = act.MoveTabRelative(-1) },
	{ key = "}", mods = "SHIFT|ALT", action = act.MoveTabRelative(1) },

	-- Resize panes (vim style)
	-- {
	-- 	key = "h",
	-- 	mods = "CTRL|SHIFT",
	-- 	action = wezterm.action.AdjustPaneSize({ "Left", 5 }),
	-- },
	-- {
	-- 	key = "j",
	-- 	mods = "CTRL|SHIFT",
	-- 	action = wezterm.action.AdjustPaneSize({ "Down", 5 }),
	-- },
	-- {
	-- 	key = "k",
	-- 	mods = "CTRL|SHIFT",
	-- 	action = wezterm.action.AdjustPaneSize({ "Up", 5 }),
	-- },
	-- {
	-- 	key = "l",
	-- 	mods = "CTRL|SHIFT",
	-- 	action = wezterm.action.AdjustPaneSize({ "Right", 5 }),
	-- },

	-- Copy / Paste (tmux-like comfort)
	{ key = "c", mods = "CTRL|SHIFT", action = wezterm.action.CopyTo("Clipboard") },
	{ key = "v", mods = "CTRL|SHIFT", action = wezterm.action.PasteFrom("Clipboard") },
}

-- ==============================
-- UI Styling
-- ==============================

config.window_background_opacity = 0.85
-- config.window_background_image = "/home/remotestate/Downloads/wallpaperflare.com_wallpaper (8).jpg"
-- config.window_background_image_hsb = {
-- 	brightness = 0.02,
-- 	saturation = 1.0,
-- 	hue = 1.0,
-- }

-- config.inactive_pane_hsb = {
-- 	saturation = 0.9,
-- 	brightness = 0.7,
-- }

config.colors.split = "#7078b8"

config.window_frame = {
	border_left_width = 2,
	border_right_width = 2,
	border_top_height = 2,
	border_left_color = "#1e2030",
	border_right_color = "#1e2030",
	border_bottom_color = "#4b507a",
	border_top_color = "#1e2030",
}

config.tab_bar_at_bottom = false
config.use_fancy_tab_bar = false

return config
