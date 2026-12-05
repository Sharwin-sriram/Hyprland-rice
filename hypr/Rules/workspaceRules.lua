hl.config({
	general = {
		gaps_in = 3,
		gaps_out = 5,

		border_size = 1,

		col = {
			active_border = "rgba(33ccffee)",
			-- active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},

		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		-- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
		allow_tearing = false,

		-- layout = "scrolling",
		layout = "dwindle",
	},

	dwindle = {
		preserve_split = true, -- You probably want this
	},
	master = {
		new_status = "master",
	},

	decoration = {
		rounding = 6,
		rounding_power = 9,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 0.8,

		shadow = {
			enabled = false,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		blur = {
			enabled = true,
			size = 8,
			passes = 3,
			vibrancy = 1,
		},
	},

	animations = {
		enabled = true,
	},

	debug = { disable_logs = false },

	misc = {
		vrr = 1,
		force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
	},

	cursor = {
		no_hardware_cursors = 1,
	},
})

hl.workspace_rule({ workspace = "1", persistent = true, default_name = "firefox" })
hl.workspace_rule({ workspace = "2", persistent = true, default_name = "code" })
hl.workspace_rule({ workspace = "3", persistent = true, default_name = "steam" })
hl.workspace_rule({ workspace = "4", persistent = true, default_name = "game" })
hl.workspace_rule({ workspace = "5", persistent = true, default_name = "design" })