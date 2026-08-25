-----------------------
---- LOOK AND FEEL ----
-----------------------
------
local colors = require("~/.config/hypr/colors.lua")

hl.config({
	general = {
		gaps_in = 4,
		gaps_out = 4,

		border_size = 1,

		col = {
			active_border = colors.col4,
			inactive_border = colors.col_bg,
		},

		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",
	},

	decoration = {
		rounding = 04,
		rounding_power = 18,

		active_opacity = 0.78,
		inactive_opacity = 0.82,

		shadow = {
			enabled = true,
			range = 20,
			render_power = 3,
			color = colors.col_bg,
			color_inactive = colors.col1,
			offset = { 0, 4 },
			scale = 1.0,
		},

		blur = {
			enabled = true,
			size = 30,
			passes = 0,
			vibrancy = 0.2,
			vibrancy_darkness = 0.2,
			new_optimizations = true,
			xray = true,
			ignore_opacity = false,
		},
	},

	animations = {
		enabled = true,
	},

	dwindle = {
		preserve_split = true,
	},

	master = {
		new_status = "master",
	},

	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = true,
		focus_on_activate = false,
		enable_swallow = true,
		swallow_regex = "^(kitty|alacritty|foot)$",
	},

	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "caps:swapescape",
		kb_rules = "",

		follow_mouse = 1,
		sensitivity = 0,

		touchpad = {
			natural_scroll = true,
		},
	},
})
