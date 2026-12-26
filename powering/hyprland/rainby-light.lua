-- Rainby Light palette for Hyprland Lua configuration
local colors = {
    mode = "light",

    -- Surfaces & Neutrals
    base     = "rgb(F6F6F6)", -- neutral-50
    surface0 = "rgb(E7E7E7)", -- neutral-100
    surface1 = "rgb(D1D1D1)", -- neutral-200
    border   = "rgb(B0B0B0)", -- neutral-300
    muted    = "rgb(737373)", -- neutral-500
    subtext  = "rgb(5D5D5D)", -- neutral-600
    text     = "rgb(262626)", -- neutral-950

    -- Spectral Accents (600 shade for crisp contrast on light canvas)
    red    = "rgb(D84534)", -- red-600
    orange = "rgb(D16100)", -- orange-600
    yellow = "rgb(B48B1E)", -- yellow-600
    green  = "rgb(688A2A)", -- green-600
    cyan   = "rgb(167B94)", -- cyan-600
    blue   = "rgb(2F65E8)", -- blue-600
    violet = "rgb(6E56DE)", -- violet-600

    -- Semantic Accent Roles
    accent           = "rgb(2F65E8)", -- blue-600
    accent_secondary = "rgb(6E56DE)", -- violet-600
    accent_fg        = "rgb(F6F6F6)", -- neutral-50

    -- Ready-to-use Hyprland RGBA Strings
    active_border_start = "rgba(2F65E8FF)", -- blue-600 @ 100%
    active_border_end   = "rgba(6E56DEFF)", -- violet-600 @ 100%
    inactive_border     = "rgba(B0B0B0CC)", -- neutral-300 @ 80%
    glow_start          = "rgba(2F65E866)", -- blue-600 @ 40%
    glow_end            = "rgba(6E56DE66)", -- violet-600 @ 40%
    shadow              = "rgba(26262644)", -- neutral-950 @ 27%
}

return colors
