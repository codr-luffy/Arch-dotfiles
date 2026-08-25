-----------------------
---- ANIMATIONS -------
-----------------------
require("modules.curve")
hl.animation({ leaf = "windows", enabled = true, speed = 10, spring = "rubber" })
hl.animation({
	leaf = "windowsIn",
	enabled = true,
	speed = 7,
	bezier = "easeInOutQuint",
	style = "popin 75%",
})
hl.animation({ leaf = "windowsOut", enabled = true, speed = 12, spring = "rubber" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 10, bezier = "softSnap" })

hl.animation({
	leaf = "layers",
	enabled = true,
	speed = 5,
	bezier = "easeInOutQuint",
	style = "popin 75%",
})
hl.animation({
	leaf = "layersIn",
	enabled = true,
	speed = 5,
	bezier = "easeInOutQuint",
	style = "popin 75%",
})
hl.animation({
	leaf = "layersOut",
	enabled = true,
	speed = 7,
	bezier = "easeInOutQuint",
	style = "popin 75%",
})

hl.animation({ leaf = "fade", enabled = true, speed = 5, bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 5, bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 7, bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 5, bezier = "easeInOutQuint" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 5, bezier = "easeInOutQuint" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 7, bezier = "easeInOutQuint" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 5, bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 5, bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 7, bezier = "easeOutQuint" })

hl.animation({ leaf = "border", enabled = true, speed = 17, bezier = "easeOutQuint" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 15, bezier = "easeOutBack" })

hl.animation({
	leaf = "workspaces",
	enabled = true,
	speed = 10,
	bezier = "easeOutQuint",
	style = "slidefade 10%",
})
hl.animation({
	leaf = "workspacesIn",
	enabled = true,
	speed = 8,
	bezier = "easeOutQuint",
	style = "slidefade 20%",
})
hl.animation({
	leaf = "workspacesOut",
	enabled = true,
	speed = 6,
	bezier = "easeOutQuint",
	style = "slidefade 10%",
})
hl.animation({
	leaf = "specialWorkspace",
	enabled = true,
	speed = 7,
	bezier = "easeOutQuint",
	style = "slidefadevert -10%",
})
hl.animation({
	leaf = "specialWorkspaceIn",
	enabled = true,
	speed = 7,
	bezier = "easeOutQuint",
	style = "slidefadevert -10%",
})
hl.animation({
	leaf = "specialWorkspaceOut",
	enabled = true,
	speed = 7,
	bezier = "easeOutQuint",
	style = "slidefadevert -10%",
})
-- Global
-- hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
--
-- -- Windows
-- hl.animation({ leaf = "windows", enabled = true, speed = 5.39, bezier = "easeOutQuint", style = "slide" })
-- hl.animation({
-- 	leaf = "windowsIn",
-- 	enabled = true,
-- 	speed = 4.1,
-- 	bezier = "easeOutQuint",
-- 	style = "popin 87%",
-- })
-- hl.animation({
-- 	leaf = "windowsOut",
-- 	enabled = true,
-- 	speed = 4.9,
-- 	bezier = "linear",
-- 	style = "popin 87%",
-- })
-- hl.animation({ leaf = "windowsMove", enabled = true, speed = 3, bezier = "easeInOutCubic" })
--
-- -- Fade
-- hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
-- hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
-- hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
--
-- -- Border
-- hl.animation({ leaf = "border", enabled = true, speed = 5, bezier = "easeOutQuint" })
-- hl.animation({ leaf = "borderangle", enabled = true, speed = 100, bezier = "linear", style = "loop" })
--
-- -- Layers (bars, rofi, etc.)
-- hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
-- hl.animation({
-- 	leaf = "layersIn",
-- 	enabled = true,
-- 	speed = 4,
-- 	bezier = "easeOutQuint",
-- 	style = "fade",
-- })
-- hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
-- hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
-- hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
--
-- -- Workspaces
-- hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "slide" })
-- hl.animation({ leaf = "workspacesIn", enabled = true, speed = 3, bezier = "easeOutExpo", style = "slide" })
-- hl.animation({ leaf = "workspacesOut", enabled = true, speed = 2.5, bezier = "easeOutQuint", style = "slide" })
--
-- -- Special workspace / scratchpad
-- hl.animation({
-- 	leaf = "specialWorkspace",
-- 	enabled = true,
-- 	speed = 3.5,
-- 	bezier = "easeOutExpo",
-- 	style = "slidevert",
-- })
--
-- -- Zoom
-- hl.animation({ leaf = "zoomFactor", enabled = true, speed = 5, bezier = "quick" })
