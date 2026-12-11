local mainMod = "SUPER_L"

local function isRunning(proc)
  local p = io.popen("pgrep -xi " .. proc .. " 2>/dev/null")
  if not p then return false end
  local out = p:read("*a")
  p:close()
  return out ~= nil and out ~= ""
end

local function openWorkspace(name)
  if isRunning(name) then
    hl.dispatch(hl.dsp.workspace.toggle_special(name))
  else
    hl.dispatch(hl.dsp.exec_cmd(name))
  end
end

-- Overlay workspaces
hl.bind(mainMod .. " + S", function() 
	openWorkspace("spotify")
end)

hl.bind(mainMod .. " + A", function()
	openWorkspace("discord")
end)

-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:spotify" }))
-- hl.bind(mainMod .. " + SHIFT + A", hl.dsp.window.move({ workspace = "special:discord" }))