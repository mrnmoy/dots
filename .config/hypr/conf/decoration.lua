hl.config({
    decoration = {
        rounding = 16,
        rounding_power = 2,
        active_opacity = 0.9,
        inactive_opacity = 0.9,
        -- fullscreen_opacity = 0.9,

        blur = {
            enabled = false,
            size = 8,
            passes = 2,
            noise = 0,
            contrast = 1.5,
            brightness = 0.5,
            vibrancy = 1,
            vibrancy_darkness = 0,
            ignore_opacity = true,
            new_optimizations = true,
            special = false,
            xray = false,
            popups = true,
            popups_ignorealpha = 0.0,
            input_methods = true,
            input_methods_ignorealpha = 0.0
        },
        shadow = {
            enabled = false,
            range = 4,
            render_power = 4,
            color = "#E3701B",
            color_inactive = "#00000000",
        },
        glow = {
            enabled = false
        }
    },
})
