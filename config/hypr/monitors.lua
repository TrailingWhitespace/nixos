-- Laptop display
hl.monitor({
    output = "eDP-1",
    mode = "1920x1080@60.0",
    position = "0x0",
    scale = 1.0,
})

-- External display: Lenovo L2250p Wide
-- 1920x0 positions the external display to the right
-- of the laptop display.

-- hl.monitor({
--     output = "HDMI-A-1",
--     mode = "1680x1050@59.98",
--     position = "1920x0",
--     scale = 1.0,
-- })

-- External display: Samsung S3
hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@60.0",
    position = "0x0",
    scale = 1.0,
})

-- Disable laptop display
-- hl.monitor({
--     output = "eDP-1",
--     disabled = true,
-- })

-- Disable external display
-- hl.monitor({
--     output = "HDMI-A-1",
--     disabled = true,
-- })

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