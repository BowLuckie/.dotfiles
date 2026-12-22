-- /etc/greetd/config.toml
-- [terminal]
-- vt = 1
--
-- [default_session]
-- command = "start-hyprland -- -c /home/bowluckie/.dotfiles/greeter/hyprland.lua"
-- user = "greeter"

hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 0,
		resize_on_border = false,
		allow_tearing = false,
		col = {
			active_border = "#7c6f64aa",
			inactive_border = "#00000000",
		},
	},
	animations = {
		enabled = false,
	},
})

-- prevent emergency mode
hl.bind("SUPER + Q", hl.dsp.exec_cmd("true"))

hl.on("hyprland.start", function()
	hl.exec_cmd("swaybg -o DP-2 -c '#282828'")
	hl.exec_cmd("swaybg -o HDMI-A-1 -c '#282828'")

	hl.exec_cmd(
		"ghostty --config-default-files=false --config-file=/home/bowluckie/.dotfiles/.config/ghostty/config.ghostty --title=tuigreet -e tuigreet --config /home/bowluckie/.dotfiles/greeter/tuigreet.toml --cmd start-hyprland; "
			.. "hyprctl dispatch 'hl.dsp.exit()'"
	)
	-- cage -s -- ghostty --config-default-files=false --config-file=/etc/greetd/ghostty.conf -e tuigreet --cmd start-hyprland --mock
end)

-- hl.on("hyprland.start", function()
-- 	hl.exec_cmd(
-- 		'hyprlogin --verbose -c /home/bowluckie/.dotfiles/greeter/hyprlogin.conf || notify-send "hyprlogin failure" "failed too load hyprlogin" '
-- 	)
-- end)
