-- ==========================================
-- General settings
-- ==========================================

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 0,

        col = {
            active_border = "rgba(00000000)",
            inactive_border = "rgba(00000000)",
        },

        resize_on_border = true,
        allow_tearing = false,

        -- no_border_on_floating = true,

        layout = "dwindle",
    },


    -- ==========================================
    -- Decorations
    -- ==========================================

    decoration = {
        rounding = 10,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },

        blur = {
            enabled = true,
            size = 6,
            passes = 4,
            new_optimizations = true,
            ignore_opacity = true,
            xray = false,
        },
    },


    -- ==========================================
    -- Enable animations
    -- ==========================================

    animations = {
        enabled = true,
    },

    -- input = {
    --     follow_mouse = 1,
    --     mouse_refocus = false,
    -- },
})


-- ==========================================
-- Bezier curves
-- ==========================================

hl.curve("easeOutQuint", {
    type = "bezier",
    points = {{0.23, 1}, {0.32, 1}},
})

hl.curve("easeInOutCubic", {
    type = "bezier",
    points = {{0.65, 0.05}, {0.36, 1}},
})

hl.curve("linear", {
    type = "bezier",
    points = {{0, 0}, {1, 1}},
})

hl.curve("almostLinear", {
    type = "bezier",
    points = {{0.5, 0.5}, {0.75, 1.0}},
})

hl.curve("quick", {
    type = "bezier",
    points = {{0.15, 0}, {0.1, 1}},
})

hl.curve("myBezier", {
    type = "bezier",
    points = {{0.05, 0.9}, {0.1, 1.05}},
})


-- ==========================================
-- Animations
-- ==========================================

local function anim(leaf, speed, bezier, style)
    hl.animation({
        leaf = leaf,
        enabled = true,
        speed = speed,
        bezier = bezier,
        style = style,
    })
end

-- Global and border animations
anim("global", 10, "default")
anim("border", 5.39, "easeOutQuint")

-- Window animations
anim("windows", 7, "myBezier")
anim("windowsIn", 8, "myBezier", "slide")
anim("windowsOut", 7, "myBezier", "slide")

-- Fade animations
anim("fadeIn", 1.73, "almostLinear")
anim("fadeOut", 1.46, "almostLinear")
anim("fade", 3.03, "quick")

-- Layer animations
anim("layers", 3.81, "easeOutQuint")
anim("layersIn", 4, "easeOutQuint", "fade")
anim("layersOut", 1.5, "linear", "fade")
anim("fadeLayersIn", 1.79, "almostLinear")
anim("fadeLayersOut", 1.39, "almostLinear")

-- Workspace animations
anim("workspaces", 3, "almostLinear", "slide")
anim("workspacesIn", 3, "almostLinear", "slide")
anim("workspacesOut", 3, "almostLinear", "slide")