-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices
config.font = wezterm.font("JetBrainsMono Nerd Font")
config.font_size = 13

config.enable_tab_bar = false

config.color_scheme = "Catppuccin Mocha"
config.window_decorations = "RESIZE"

-- config.window_background_opacity = 0.8
-- config.macos_window_background_blur = 10

config.keys = {
  -- Disable Cmd+t (macOS)
  { key = "t", mods = "CMD", action = wezterm.action.DisableDefaultAssignment, },
}

return config
