---------------------
---- KEYBINDINGS ----
---------------------
---------------------
---- MY PROGRAMS ----
---------------------

local terminal = "kitty"
local fileManager = "spf"
local menu = "~/.config/rofi/launchers/type-4/launcher.sh || pkill rofi"
local Vesktop = "vesktop"
local waybar = "waybar & disown"
-- local notifications = "swaync-client -t -sw"
-- local bluetooth = "kitty --class bluetooth-tui -e bluetuith"
-- local wifi = "kitty --title 'Network Manager' nmtui"
-- local cpu = "kitty -e btop"
-- local memory = "kitty -e htop"
--

local mainMod = "SUPER"
local rofi = "~/.config/rofi/scripts"

-- Core
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit")
)
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("kitty -e " .. fileManager .. " || pkill -f " .. fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen(0))
hl.bind(mainMod .. " + N", hl.dsp.window.move({ workspace = "special" }))
hl.bind(mainMod .. " + B", hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd(Vesktop))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(waybar))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("killall waybar"))
-- Focus (vim keys)
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Workspaces
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Resize with SUPER+SHIFT + hjkl
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.resize({ x = 30, y = 0 }))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.resize({ x = -30, y = 0 }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.resize({ x = 0, y = 30 }))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.window.resize({ x = 0, y = -30 }))

-- Scratchpad
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Rofi scripts (ALT+R chord)
hl.bind("ALT + 1", hl.dsp.exec_cmd(rofi .. "/wifi.sh"))
hl.bind("ALT + 2", hl.dsp.exec_cmd(rofi .. "/bluetooth.sh"))
hl.bind(
	"ALT + 3",
	hl.dsp.exec_cmd(
		"rofi -show music -modi music:~/.config/rofi/scripts/rofi-music-simple.sh -theme ~/.config/rofi/music.rasi"
	)
)
hl.bind("ALT + 4", hl.dsp.exec_cmd("rofi -show calc -modi calc -no-show-match -no-sort"))
hl.bind("ALT + 6", hl.dsp.exec_cmd(rofi .. "/power.sh"))
hl.bind("ALT + 7", hl.dsp.exec_cmd("rofimoji --action copy"))
hl.bind("ALT + 8", hl.dsp.exec_cmd("/home/luffy_codr/.local/bin/passman.sh"))
hl.bind("ALT + 0", hl.dsp.exec_cmd(rofi .. "/battery.sh"))
hl.bind("ALT + 5", hl.dsp.exec_cmd(rofi .. "/volume.sh"))

-- Clipboard
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("cliphist wipe"))

-- Wallpapers (ALT + 0-9) — awww transitions
hl.bind("ALT + W", hl.dsp.exec_cmd("~/.config/hypr/wallpaper.sh"))
hl.bind("ALT + B", hl.dsp.exec_cmd("~/.config/hypr/wallpaper_select.sh"))
-- Mouse
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +10%"), { locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"), { locked = true })

-- Volume
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)

-- Playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd("grim ~/Pictures/$(date +%s).png"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd('grim -g "$(slurp)" ~/Pictures/$(date +%s).png'))
hl.bind("CTRL + Print", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))

-- Screen recording
hl.bind(mainMod .. " + F10", hl.dsp.exec_cmd("wf-recorder -f ~/Videos/$(date +%s).mp4"))
hl.bind(mainMod .. " + SHIFT + F10", hl.dsp.exec_cmd("killall wf-recorder"))
hl.bind(mainMod .. " + CTRL + F10", hl.dsp.exec_cmd('wf-recorder -g "$(slurp)" -f ~/Videos/$(date +%s).mp4'))

-- Misc
hl.bind(mainMod .. " + F9", hl.dsp.exec_cmd("showmethekey-gtk"))
