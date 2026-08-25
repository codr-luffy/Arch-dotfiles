--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },
	move = "40 monitor_h-120",
	float = true,
})

hl.window_rule({
	name = "move-bluetooth-tui",
	match = { class = "bluetooth-tui" },
	float = true,
})

hl.window_rule({
	name = "terminal-desktop",
	match = { class = "kitty" },
	float = false,
	size = "800 600",
})

hl.window_rule({
	name = "showmethekey",
	match = { class = "showmethekey-gtk" },
	float = true,
	pin = true,
	suppress_event = "focus",
	opacity = 0.7,
	move = "0 90%",
	size = "400 600",
})

hl.window_rule({
	name = "rofi-blur",
	match = { class = "rofi" },
	float = true,
	opacity = 0.75,
	move = "0 50%",
})
local hypr_config = {
	windowrulev2 = {
		{ rule = "float", target = "title:^(DesktopPet)$" },
		{ rule = "noblur", target = "title:^(DesktopPet)$" },
		{ rule = "noshadow", target = "title:^(DesktopPet)$" }, -- Ya naye syntax ke liye: "prop:noshadow_general 1"
		{ rule = "nodim", target = "title:^(DesktopPet)$" },
		{ rule = "pin", target = "title:^(DesktopPet)$" },
		{ rule = "noinitialfocus", target = "title:^(DesktopPet)$" },
	},
}

-- Rules ko execute karne ka dynamic loop
for _, item in ipairs(hypr_config.windowrulev2) do
	local cmd = string.format("hyprctl keyword windowrulev2 %s, %s", item.rule, item.target)
	os.execute(cmd)
end
