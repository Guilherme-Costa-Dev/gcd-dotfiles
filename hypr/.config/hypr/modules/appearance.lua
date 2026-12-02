----------------------
---- LOOK AND FEEL ----
----------------------

hl.config({
	general = {
		gaps_in = 5,
		gaps_out = {
			top = 10,
			right = 5,
			bottom = 13,
			left = 5,
		},

		border_size = 3,

		col = {
			active_border = "#ffffff",
			inactive_border = "rgba(0,0,0,0)",
		},

		resize_on_border = false,
		allow_tearing = false,

		layout = "scrolling",
	},

	decoration = {
		rounding = 20,
		rounding_power = 4,

		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 30,
			render_power = 4,
			color = "rgba(0,0,0,0.4)",
		},

		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},
})
