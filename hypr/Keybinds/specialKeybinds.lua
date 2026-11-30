local mainMod = "SUPER_L"

local function isRunning(proc)
  local ok = os.execute("pgrep -xi " .. proc .. " >/dev/null")
  return ok == true or ok == 0   -- Lua 5.1 returns 0, 5.2+ returns true
end

local function openWorkspace(name)
	hl.dispatch(hl.dsp.exec_cmd(name))
	hl.dispatch(hl.dsp.workspace.toggle_special(name))
end

local function openWorkspace2(name)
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