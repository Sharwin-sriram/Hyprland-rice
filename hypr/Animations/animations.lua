-- Default springs
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.5, bezier = "slide", style = "slide 100%" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 2.5, bezier = "slide", style = "slide 100%" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 2.5, bezier = "slide", style = "slide 100%" })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 1.79, spring = "window" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 9.4, spring = "window", style = "popin 1%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 9.49, spring = "window", style = "popin 1%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

hl.animation({
	leaf = "specialWorkspace",
	enabled = true,
	speed = 3.3,
	bezier = "specialEase",
	style = "slidevert 100%",
})
