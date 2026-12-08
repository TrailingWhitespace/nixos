hl.on("hyprland.start", function()
    -- Clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Cursor
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 26")

    -- Vicinae
    hl.exec_cmd("vicinae server --replace")

    -- Monitor profile
    hl.exec_cmd("hyprmon --profile LAPTOP_ONLY")

    -- Monitor failsafe
    -- hl.exec_cmd("~/.config/hypr/scripts/monitor-failsafe.sh")

    -- DankMaterialShell
    hl.exec_cmd("dms run")
end)