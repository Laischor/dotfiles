-- See https://wiki.hypr.land/Configuring/core/animations/

hl.config({
    animations = {
        enabled = true,
    },
})

-- Animation curves (Bezier)
-- hl.curve(NAME, { type = "bezier", points = { {X0, Y0}, {X1, Y1} } })
hl.curve("linear",        { type = "bezier", points = { { 0.00, 0.00 }, { 1.00, 1.00 } } })
hl.curve("md3_standard",  { type = "bezier", points = { { 0.20, 0.00 }, { 0.00, 1.00 } } })
hl.curve("md3_decel",     { type = "bezier", points = { { 0.05, 0.70 }, { 0.10, 1.00 } } })
hl.curve("md3_accel",     { type = "bezier", points = { { 0.30, 0.00 }, { 0.80, 0.15 } } })
hl.curve("overshot",      { type = "bezier", points = { { 0.05, 0.90 }, { 0.10, 1.10 } } })
hl.curve("crazyshot",     { type = "bezier", points = { { 0.10, 1.50 }, { 0.76, 0.92 } } })
hl.curve("hyprnostretch", { type = "bezier", points = { { 0.05, 0.90 }, { 0.10, 1.00 } } })
hl.curve("menu_decel",    { type = "bezier", points = { { 0.10, 1.00 }, { 0.00, 1.00 } } })
hl.curve("menu_accel",    { type = "bezier", points = { { 0.38, 0.04 }, { 1.00, 0.07 } } })
hl.curve("easeInOutCirc", { type = "bezier", points = { { 0.85, 0.00 }, { 0.15, 1.00 } } })
hl.curve("easeOutCirc",   { type = "bezier", points = { { 0.00, 0.55 }, { 0.45, 1.00 } } })
hl.curve("easeOutExpo",   { type = "bezier", points = { { 0.16, 1.00 }, { 0.30, 1.00 } } })
hl.curve("softAcDecel",   { type = "bezier", points = { { 0.26, 0.26 }, { 0.15, 1.00 } } })
hl.curve("md2",           { type = "bezier", points = { { 0.40, 0.00 }, { 0.20, 1.00 } } }) -- use with .2s duration

-- Animation configs
hl.animation({ leaf = "windows",          enabled = true, speed = 3,   bezier = "md3_decel",  style = "popin 60%" })
hl.animation({ leaf = "windowsIn",        enabled = true, speed = 3,   bezier = "md3_decel",  style = "popin 60%" })
hl.animation({ leaf = "windowsOut",       enabled = true, speed = 3,   bezier = "md3_accel",  style = "popin 60%" })
hl.animation({ leaf = "border",           enabled = true, speed = 10,  bezier = "default" })
hl.animation({ leaf = "fade",             enabled = true, speed = 3,   bezier = "md3_decel" })

-- hl.animation({ leaf = "layers",        enabled = true, speed = 2,   bezier = "md3_decel",  style = "slide" })
hl.animation({ leaf = "layersIn",         enabled = true, speed = 3,   bezier = "menu_decel", style = "slide" })
hl.animation({ leaf = "layersOut",        enabled = true, speed = 1.6, bezier = "menu_accel" })
hl.animation({ leaf = "fadeLayersIn",     enabled = true, speed = 2,   bezier = "menu_decel" })
hl.animation({ leaf = "fadeLayersOut",    enabled = true, speed = 4.5, bezier = "menu_accel" })

hl.animation({ leaf = "workspaces",       enabled = true, speed = 7,   bezier = "menu_decel", style = "slide" })
-- hl.animation({ leaf = "workspaces",    enabled = true, speed = 2.5, bezier = "softAcDecel", style = "slide" })
-- hl.animation({ leaf = "workspaces",    enabled = true, speed = 7,   bezier = "menu_decel", style = "slidefade 15%" })
-- hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "md3_decel", style = "slidefadevert 15%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3,   bezier = "md3_decel",  style = "slidevert" })
