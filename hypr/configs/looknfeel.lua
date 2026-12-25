local colors = require("configs.colors")

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 6,
        border_size = 1,

        col = {
            active_border = colors.outline,
            inactive_border = colors.outline_variant,
        },

        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 4,
        rounding_power = 3,

        active_opacity = 1.0,
        inactive_opacity = 0.85,

        shadow = {
            enabled = false,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },

        blur = {
            enabled = true,
            size = 5,
            passes = 3,
            ignore_opacity = true,
            new_optimizations = true,
            special = false,
            popups = true,
            xray = true,
            vibrancy = 0.1696,
        },
    },
})
