hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, border_size = 0, rounding = 0 })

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
	name = "blueman-floating",
	match = {
		class = "^(blueman-manager)$",
	},
	float = true,
	center = true,
	size = "800 600",
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

local has_hdmi = hl.get_monitor("HDMI-A-1") ~= nil
local has_dp = hl.get_monitor("DP-2") ~= nil

if has_hdmi and has_dp then
	hl.workspace_rule({
		workspace = "1",
		monitor = "HDMI-A-1",
		default = true,
		persistent = true,
	})

	hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1", persistent = true })
	hl.workspace_rule({ workspace = "3", monitor = "HDMI-A-1", persistent = true })
	hl.workspace_rule({ workspace = "4", monitor = "HDMI-A-1", persistent = true })

	hl.workspace_rule({
		workspace = "5",
		monitor = "DP-2",
		default = true,
		persistent = true,
	})

	hl.workspace_rule({ workspace = "6", monitor = "DP-2", persistent = true })
	hl.workspace_rule({ workspace = "7", monitor = "DP-2", persistent = true })
end

hl.on("window.open", function(w)
	if w and w.title:match("Special Offers") then
		hl.dispatch(hl.dsp.window.close({
			address = w.address,
		}))
	end
end)
