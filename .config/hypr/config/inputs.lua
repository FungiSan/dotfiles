-- Input configuration

hl.config({
	input = {
		follow_mouse = 2,
		numlock_by_default = true,

		scroll_method = "on_button_down",
		scroll_factor = 1,

		-- sensitivity = -0.25,
		accel_profile = "flat", -- Options: adaptive, flat, or custom
		kb_layout = "us,ru",
		kb_options = "grp:alt_shift_toggle",
	},
	-- Uncomment the section below to enable software cursors; this can help with cursor display or behavior issues
	-- cursor = {
	--     no_hardware_cursors = 1,
	-- },
})

hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "down", action = "close" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "left", action = "float" })
