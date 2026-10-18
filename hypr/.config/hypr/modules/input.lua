--------------
---- INPUT ----
--------------

hl.config({
	input = {
		kb_layout = "br",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		-- Moving the cursor does not change window focus. Clicking still focuses.
		follow_mouse = 0,

		-- Also avoid focus changes when the cursor crosses floating/tiled boundaries.
		float_switch_override_focus = 0,

		sensitivity = 0.15, -- -1.0 - 1.0, 0 means no modification.
		accel_profile = "flat",

		touchpad = {
			natural_scroll = false,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "epic-mouse-v1",
	sensitivity = 0,
})
