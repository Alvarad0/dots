--Directorio en windows: /mnt/c/Users/Developer
-- Import the wezterm API
local wezterm = require("wezterm")

-- Initialize an empty configuration table
local config = {}

-- Vesper Theme
config.colors = {
  foreground = "#FFC799",
  background = "#101010",
  cursor_bg = "#e0c15a",
  cursor_fg = "#06080f",
  cursor_border = "#e0c15a",
  selection_bg = "#f3f6f9",
  selection_fg = "#263356",

  -- Normal Colors
        ansi = {
                "#101010", -- black
                "#f5a191", -- red
                "#90b99f", -- green
                "#e6b99d", -- yellow
                --"#aca1cf", -- blue
                "#aca1cf", -- blue
                "#e29eca", -- magenta
                "#ea83a5", -- cyan
                "#a0a0a0", -- white
        },

-- Bright Colors
        brights = {
                "#7e7e7e", -- black
                "#ff8080", -- red
                "#99ffe4", -- green
                "#ffc799", -- yellow
                "#b9aeda", -- blue
                "#ecaad6", -- magenta
                "#f591b2", -- cyan
                "#ffffff", -- white
        },


}

-- This is where you actually apply your config choices
config.window_padding = {
	top = 0,
	right = 0,
	left = 0,
	bottom = 0
}

-- Cursor
config.default_cursor_style = "SteadyBlock"
config.cursor_blink_rate = 500
config.cursor_blink_ease_in = "Constant"
config.cursor_blink_ease_out = "Constant"

-- Set the terminal font
config.font = wezterm.font("IosevkaTerm NF")

-- Hide the tab bar if only one tab is open
config.hide_tab_bar_if_only_one_tab = true

-- Font Size
config.font_size = 12.0

-- Smooth hack
config.max_fps = 240

-- Enable Kitty Graphics
config.enable_kitty_graphics = true

-- Scrollback
config.scrollback_lines = 10000

-- Image support
config.enable_kitty_graphics = true

-- Input handling
config.use_dead_keys = false
config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = false

-- Terminal & Colors
config.term = "wezterm"
config.enable_csi_u_key_encoding = true
config.bold_brightens_ansi_colors = false

-- Undercurl support (LSP diagnostics, spelling)
config.underline_thickness = 2
config.underline_position = -2

-- Disable Scroll Bar
config.enable_scroll_bar = false

-- activate ONLY if windows --

config.default_domain = 'WSL:Ubuntu'
config.front_end = "WebGpu"

return config
