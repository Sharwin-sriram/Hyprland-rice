-- Move cursor to an absolute position (global coordinates, spans all monitors)
local function move_cursor_to(x, y)
	hl.dispatch(hl.dsp.cursor.move({ x = x, y = y }))
end

local terminal = "kitty"
local fileManager = "thunar"
-- local menu = "hyprlauncher"
local menu =
	"tofi-drun -c ~/.config/tofi/config --drun-launch=true --num-results 7 --font /usr/share/fonts/TTF/JetBrainsMonoNerdFont-Regular.ttf --hint-font false"
local lockscreen = "loginctl lock-session"
local lockMenu = "wlogout"

local mainMod = "SUPER_L" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
local closeWindowBind = hl.bind(mainMod .. " + W", hl.dsp.window.close(), { repeating = true })
hl.bind(
	mainMod .. " + M",
	-- Nah exiting clean is for pussies
	hl.dsp.exec_cmd("~/.config/scripts/fuckOff.sh")
	-- hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal), { repeating = true })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(lockscreen))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + O", function()
	hl.dispatch(hl.dsp.exec_cmd(lockMenu))
	move_cursor_to(1920, 0)
end)

-- Screenshot keybind
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/screenshot.sh"))

hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/screenshot.sh -fs"))
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("hyprpicker | wl-copy"))



hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:spotify" }))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.window.move({ workspace = "special:discord" }))

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Power Button behaviours

hl.bind("XF86PowerOff", hl.dsp.exec_cmd("poweroff"))