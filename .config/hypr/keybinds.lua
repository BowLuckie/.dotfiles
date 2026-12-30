local terminal = "ghostty"
local browser = "zen-browser"
local fileManager = "thunar"
local menu = "rofi -show run -theme ~/.dotfiles/.config/rofi/themes/gruvbox.rasi -show-icons"

local mainMod = "SUPER"

hl.bind("ALT + SPACE", hl.dsp.exec_cmd("pkill rofi || " .. menu), { description = "toggle rofi" })

local function cycle_visible(step)
	local list = {}
	for _, monitor in ipairs(hl.get_monitors()) do
		local ws = monitor.active_workspace
		if ws then
			for _, w in ipairs(hl.get_windows({ workspace = ws })) do
				list[#list + 1] = w
			end
		end
	end
	if #list == 0 then
		return
	end

	local current = 0
	for i, w in ipairs(list) do
		if w.active then
			current = i
			break
		end
	end

	local nxt = ((current - 1 + step) % #list) + 1
	hl.dispatch(hl.dsp.focus({ window = list[nxt] }))
end

hl.bind("ALT + TAB", function()
	cycle_visible(1)
end, { description = "Cycle windows on visible workspaces" })
hl.bind("ALT + SHIFT + TAB", function()
	cycle_visible(-1)
end, { description = "Cycle windows backward" })

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))

hl.bind(mainMod .. " + TAB", function()
	hl.plugin.overview.toggle("all")
	hl.dsp.exec_cmd("pkill -SIGUSR1 waybar")
end, { description = "Toggle Hyprspace overview on all monitors" })

for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(
	mainMod .. " + SHIFT + S",
	hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy && notify-send "Screenshot" "Copied to clipboard"')
)

hl.bind(mainMod .. " + Z", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("swayosd-client --output-volume raise"),
	{ locked = true, repeating = true }
)

hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("swayosd-client --output-volume lower"),
	{ locked = true, repeating = true }
)

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { locked = true })

hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"), { locked = true })

hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd("swayosd-client --brightness raise"),
	{ locked = true, repeating = true }
)

hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd("swayosd-client --brightness lower"),
	{ locked = true, repeating = true }
)

-- Media
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind("XF86Tools", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

-- Revolution Macro
hl.bind("F2", hl.dsp.global("com.revolutionmacro.RevolutionMacro:Pause"), { locked = true })
hl.bind("F1", hl.dsp.global("com.revolutionmacro.RevolutionMacro:Start"), { locked = true })
hl.bind("F3", hl.dsp.global("com.revolutionmacro.RevolutionMacro:Stop"), { locked = true })

local touchpad_enabled = true

hl.bind("XF86TouchpadToggle", function()
	touchpad_enabled = not touchpad_enabled
	hl.device({
		name = "elan1206:01-04f3:3200-touchpad",
		enabled = touchpad_enabled,
	})
	hl.exec_cmd("notify-send 'Touchpad' '" .. (touchpad_enabled and "Enabled" or "Disabled") .. "'")
end, { locked = true })

hl.bind(
	"XF86KbdBrightnessUp",
	hl.dsp.exec_cmd("brightnessctl -d '*::kbd_backlight' set +1"),
	{ locked = true, repeating = true }
)

hl.bind(
	"XF86KbdBrightnessDown",
	hl.dsp.exec_cmd("brightnessctl -d '*::kbd_backlight' set 1-"),
	{ locked = true, repeating = true }
)
