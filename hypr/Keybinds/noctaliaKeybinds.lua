-- noctalia msg panel-toggle launcher

local mainMod = "SUPER_L"
local ipc = "noctalia msg "
local filemanager = "luciole"
local noctalia = "noctalia msg panel-toggle "
local lockscreen = "loginctl lock-session"

local menu = noctalia .. "launcher"
local clipboard = noctalia .. "clipboard"
local wallpaper = noctalia .. "wallpaper"
local settings = "noctalia msg settings-toggle"

-- noctalia msg osd-show safas asfafa

hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(clipboard))
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd(settings))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(wallpaper))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(filemanager))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(noctalia .. "control-center"))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(noctalia .. "session"))

-- ALT TAB using noctalia
hl.bind("ALT + TAB", hl.dsp.exec_cmd(ipc .. "window-switcher hold"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd(ipc .. "window-switcher hold reverse"))

-- Screenshot
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(ipc .. "screenshot-fullscreen pick"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(ipc .. "screenshot-region"))

-- lockscreen
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(lockscreen))