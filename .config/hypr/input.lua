hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		-- accel_profile = "flat",
		-- force_no_accel = true,

		follow_mouse = 1,

		scroll_factor = 1.2,
		sensitivity = 0,
		-- accel_profile = "flat",

		touchpad = {
			natural_scroll = false,
		},
	},

	cursor = {
		default_monitor = "HDMI-A-1",
	},

	debug = {
		-- damage_blink = true,
	},
})

hl.config({
	input = {
		touchdevice = {
			enabled = false,
		},
	},
})
