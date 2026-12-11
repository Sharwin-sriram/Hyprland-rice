hl.window_rule({
	name = "spotify",
	match = { class = "^([Ss]potify)$" },
	workspace = "special:spotify",
})

hl.window_rule({
	name = "discord",
	match = { class = "^([Dd]iscord)$" },
	workspace = "special:discord",
})

hl.window_rule({
	name = "luciole-float",
	match = { class = "^dev\\.noctalia\\.luciole$" },

	float = true,
	size = "1400 900",
	center = true,
})

hl.window_rule({
	name = "steam-workspace",
	match = { class = "^([Ss]team)$" },
	workspace = "3",
})

hl.window_rule({
	name = "firefox-workspace",
	match = { class = "^([Ff]irefox)$" },
	workspace = "1",
})

hl.window_rule({
	name = "code-workspace",
	match = { class = "^([Cc]ode-oss)$" },
	workspace = "2",
})

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
suppressMaximizeRule:set_enabled(true)

hl.window_rule({
	-- Fix some dragging issues with XWayland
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