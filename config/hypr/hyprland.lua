-- Other configuration files
require("monitors")
require("autostart")
require("decorations")

-- Variables
local mainMod = "SUPER"
local terminal = "kitty"
local fileManager = "nautilus"
local menu = "vicinae toggle"

local bind = hl.bind
local dsp = hl.dsp

-- Helper for command keybinds
local function exec(keys, command)
    bind(keys, dsp.exec_cmd(command))
end


-- ==========================================
-- Configuration
-- ==========================================

hl.config({
    xwayland = {
        enabled = true,
        use_nearest_neighbor = false,
    },

    dwindle = {
        preserve_split = true,
    },

    input = {
        natural_scroll = false,
    },
})


-- ==========================================
-- Gestures
-- ==========================================

-- Three-finger horizontal workspace swipe
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})


-- ==========================================
-- Main keybinds
-- ==========================================

exec(mainMod .. " + Space", terminal)
exec(mainMod .. " + E", fileManager)
exec(mainMod .. " + O", menu)

bind(mainMod .. " + Q", dsp.window.close())
bind(mainMod .. " + M", dsp.exit())

bind(mainMod .. " + B", dsp.window.float({
    action = "toggle",
}))

-- Maximize
bind(mainMod .. " + D", dsp.window.fullscreen({
    mode = "maximized",
    action = "toggle",
}))

-- Fullscreen
bind(mainMod .. " + F", dsp.window.fullscreen({
    mode = "fullscreen",
    action = "toggle",
}))


-- ==========================================
-- Special workspace (scratchpad)
-- ==========================================

bind(mainMod .. " + S",
    dsp.workspace.toggle_special("magic")
)

bind(mainMod .. " + SHIFT + S",
    dsp.window.move({
        workspace = "special:magic",
        follow = true,
    })
)


-- ==========================================
-- Workspace navigation
-- ==========================================

-- Scroll through existing workspaces
bind(mainMod .. " + CTRL + mouse_down",
    dsp.focus({ workspace = "e+1" })
)

bind(mainMod .. " + CTRL + mouse_up",
    dsp.focus({ workspace = "e-1" })
)

-- Move to left/right workspaces
bind(mainMod .. " + CTRL + Right",
    dsp.focus({ workspace = "r+1" })
)

bind(mainMod .. " + CTRL + Left",
    dsp.focus({ workspace = "r-1" })
)

-- Move active window to workspace 1-10
for i = 1, 10 do
    local key = tostring(i % 10)

    bind(mainMod .. " + SHIFT + " .. key,
        dsp.window.move({
            workspace = tostring(i),
            follow = true,
        })
    )
end


-- ==========================================
-- Mouse bindings
-- ==========================================

-- Move window with SUPER + LMB
bind(mainMod .. " + mouse:272",
    dsp.window.drag(),
    { mouse = true }
)

-- Resize window with SUPER + RMB
bind(mainMod .. " + mouse:273",
    dsp.window.resize(),
    { mouse = true }
)


-- ==========================================
-- Screenshots
-- ==========================================

-- Select area, save screenshot and copy
exec("SHIFT + Print",
    [[grim -g "$(slurp)" - | tee ~/Pictures/Screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png | wl-copy]]
)

-- Fullscreen screenshot
exec("Print",
    "flameshot full -c -p ~/Pictures/Screenshots"
)


-- ==========================================
-- Monitor profiles
-- ==========================================

exec(mainMod .. " + F1", "hyprmon --profile BOTH")
exec(mainMod .. " + F2", "hyprmon --profile LAPTOP_ONLY")
exec(mainMod .. " + F3", "hyprmon --profile HDMI_ONLY")
exec(mainMod .. " + F4", "hyprmon --profile SAMSUNG_S3")


-- ==========================================
-- Monitor configuration
-- ==========================================

hl.monitor({
    output = "eDP-1",
    disabled = true,
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1680x1050@59.97",
    position = "1920x0",
    scale = 1.0,
})


-- ==========================================
-- Emoji picker
-- ==========================================

exec(mainMod .. " + period",
    "rofimoji --selector tofi"
)


-- ==========================================
-- Window pinning
-- ==========================================

bind(mainMod .. " + SHIFT + B",
    dsp.window.pin({ action = "toggle" })
)


-- ==========================================
-- DankMaterialShell
-- ==========================================

local dms = "dms ipc call "

exec(mainMod .. " + A", dms .. "spotlight toggle")
exec(mainMod .. " + H", dms .. "clipboard toggle")
exec(mainMod .. " + T", dms .. "processlist toggle")
exec(mainMod .. " + N", dms .. "notifications toggle")
exec(mainMod .. " + comma", dms .. "settings toggle")
exec(mainMod .. " + P", dms .. "notepad toggle")
exec(mainMod .. " + L", dms .. "lock lock")
exec(mainMod .. " + X", dms .. "powermenu toggle")
exec(mainMod .. " + Y", dms .. "dankdash wallpaper")
exec(mainMod .. " + C", dms .. "control-center toggle")
exec(mainMod .. " + TAB", dms .. "hypr toggleOverview")

-- Night mode
exec(mainMod .. " + SHIFT + N", dms .. "night toggle")


-- ==========================================
-- WirePlumber / PipeWire
-- ==========================================

local sink = "@DEFAULT_AUDIO_SINK@"

exec(mainMod .. " + Up",
    "wpctl set-volume " .. sink .. " 5%+"
)

exec(mainMod .. " + Down",
    "wpctl set-volume " .. sink .. " 5%-"
)

exec(mainMod .. " + V",
    "wpctl set-mute " .. sink .. " toggle"
)

-- hyprmon: managed monitor profile include
require("hyprmon")
