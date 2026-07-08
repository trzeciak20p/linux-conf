-- SOURCES
require("programs")
require("env")
require("autostart")
require("keybinds")
require("input")
require("look")

-- MONITORS

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "auto",
})

-- WINDOWS

hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
		force_split = 2
	},
})

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name  = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name  = "fix-xwayland-drags",
	match = {
		class      = "^$",
		title      = "^$",
		xwayland   = true,
		float      = true,
		fullscreen = false,
		pin        = false,
	},
	no_focus = true,
})

hl.window_rule({
	name  = "misc",
	match = { class = "*" },
	focus_on_activate = true,
})

-- MISC
hl.config({
	misc = {
		focus_on_activate = true,
		middle_click_paste = false,
		mouse_move_enables_dpms = true,
		key_press_enables_dpms = true,
		allow_session_lock_restore = true,
		initial_workspace_tracking = 1,
	},
})
