----------------------
---- LOOK AND FEEL ----
----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	general = {
		-- CSS-style gaps: each side is independent (top, right, bottom, left).
		gaps_in = 5,
		gaps_out = {
			top = 10,
			right = 5,
			bottom = 13,
			left = 5,
		},

		border_size = 0,

		col = {
			active_border = "#ffffff",
			inactive_border = "#000000",
		},

		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		-- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
		allow_tearing = false,

		layout = "scrolling",
	},

	decoration = {
		rounding = 20,
		rounding_power = 4,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		-- Dim inactive windows so the focused one stands out without borders.
		dim_inactive = true,
		dim_strength = 0.3,

		shadow = {
			enabled = false,
			range = 4,
			render_power = 4,
			color = "#000000",
		},

		-- Inner glow on the active window. Since it is inner, it stays visible
		-- even with border_size = 0 and does not depend on the gaps.
		glow = {
			enabled = true,
			range = 10,
			render_power = 4,
			color = 0x88ffffff,
			color_inactive = 0x00000000,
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
