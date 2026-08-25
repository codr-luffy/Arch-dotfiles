-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("awww init")
	hl.exec_cmd("waybar")
	hl.exec_cmd("dunst")
	hl.exec_cmd("awww-daemon")
	hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme miku-cursor-linux")
	hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size 24")
	hl.exec_cmd("XCURSOR_THEME=miku-cursor-linux XCURSOR_SIZE=24")
	hl.exec_cmd("wl-paste --watch cliphist store &")
	hl.exec_cmd("udiskie &")
end)
