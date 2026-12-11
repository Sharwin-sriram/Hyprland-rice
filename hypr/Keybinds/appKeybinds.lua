local mainMod = "SUPER_L"

local terminal = "kitty"
local steam = "steam"

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal), { repeating = true })
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(steam))

hl.bind(
	mainMod .. " + M",
	-- Nah exiting clean is for pussies
	hl.dsp.exec_cmd("~/.config/scripts/fuckOff.sh")
	-- hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("hyprpicker | wl-copy"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + J", hl.dsp.exec_cmd("code"))