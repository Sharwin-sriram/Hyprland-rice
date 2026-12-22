------------------
---- MONITORS ----
------------------
hl.monitor({
	output = "eDP-1",
	mode = "1920x1200@165",
	position = "1920x0",
	scale = "1",
	-- cm    = "srgb" -- "srgb" or "auto" or  "dcip3"
	-- transform = 1 -- To rotate the display
})

hl.monitor({
	output = "HEADLESS-2",
	mode = "1920x1080@144",
	position = "0x0",
	scale = "1",
	-- cm    = "srgb" -- "srgb" or "auto" or  "dcip3"
	-- transform = 1 -- To rotate the display
})

hl.monitor({
	output = "DP-2",
	mode = "1920x1080@180",
	position = "-1920x0",
	scale = "1",
	-- cm    = "srgb" -- "srgb" or "auto" or  "dcip3"
	transform = 1 -- To rotate the display
})

--
require("startupApps")

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
require("environmentVariables")

-------------------------------
--------- ANIMATIONS ----------
-------------------------------
require("Animations.springs")
require("Animations.animations")

----------------
----  MISC  ----
----------------
require("scrollOverview")
require("scrollingLayout")

---------------
---- INPUT ----
---------------
hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = true,
		},
	},
})


-------------------------------
---------- GESTURES -----------
-------------------------------
require("gestures")

---------------------
---- KEYBINDINGS ----
---------------------
require("Keybinds.hyprlandKeybinds")
require("Keybinds.multimediaKeybinds")
require("Keybinds.specialKeybinds")
require("Keybinds.noctaliaKeybinds")
require("Keybinds.appKeybinds")

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
require("Rules.windowRules")
require("Rules.workspaceRules")

--------------------------------
------------ THEME -------------
--------------------------------
require("theme")
