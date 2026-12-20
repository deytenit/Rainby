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
    red    = "rgb(E24420)", -- red-600
    orange = "rgb(EA630C)", -- orange-600
    yellow = "rgb(CA9704)", -- yellow-600
    green  = "rgb(6E8B25)", -- green-600
    cyan   = "rgb(257D95)", -- cyan-600
    blue   = "rgb(2358ED)", -- blue-600
    violet = "rgb(6043E8)", -- violet-600

    -- Semantic Accent Roles
    accent           = "rgb(2358ED)", -- blue-600
    accent_secondary = "rgb(6043E8)", -- violet-600
    accent_fg        = "rgb(F6F6F6)", -- neutral-50

    -- Ready-to-use Hyprland RGBA Strings
    active_border_start = "rgba(2358EDFF)", -- blue-600 @ 100%
    active_border_end   = "rgba(6043E8FF)", -- violet-600 @ 100%
    inactive_border     = "rgba(B0B0B0CC)", -- neutral-300 @ 80%
    glow_start          = "rgba(2358ED66)", -- blue-600 @ 40%
    glow_end            = "rgba(6043E866)", -- violet-600 @ 40%
    shadow              = "rgba(26262644)", -- neutral-950 @ 27%
}

return colors
