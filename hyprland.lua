-- Sunbreak: compositor styling for Omarchy 4.6+ (Hyprland Lua config).
-- Border colors match hyprland_*_border in colors.toml.
local border = {
  active = { colors = { "rgba(debc93ee)", "rgba(cf7360cc)", "rgba(929cc2bb)" }, angle = 45 },
  inactive = "rgba(5d656b44)",
}

hl.config({
  general = {
    gaps_in = 3,
    gaps_out = 6,
    border_size = 2,
    col = {
      active_border = border.active,
      inactive_border = border.inactive,
    },
  },
  group = {
    col = {
      border_active = border.active,
      border_inactive = border.inactive,
    },
  },
  decoration = {
    rounding = 8,
    rounding_power = 3,
    shadow = {
      enabled = true,
      render_power = 3,
      range = 20,
      color = "rgba(080a0bb8)",
      color_inactive = "rgba(080a0b66)",
    },
    -- Fog: soft, slightly grainy and almost without added saturation.
    blur = {
      enabled = true,
      size = 8,
      passes = 3,
      ignore_opacity = true,
      noise = 0.018,
      contrast = 1.02,
      brightness = 0.88,
      vibrancy = 0.08,
      vibrancy_darkness = 0.0,
    },
  },
})

-- Terminals, Files and the other apps Omarchy tags as transparent: solid when
-- focused, a little see-through when not. The same value for all of them.
o.window({ tag = "transparent-window" }, { opacity = "1 0.88" })

-- Blur behind the shell's translucent surfaces (see shell.toml).
hl.layer_rule({ match = { namespace = "^omarchy-bar$" }, blur = true, blur_popups = true, ignore_alpha = 0.3 })
hl.layer_rule({
  match = {
    namespace = "^(omarchy-menu|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-clipboard|omarchy-emojis|omarchy-image-selector|omarchy-keyboard-panel|omarchy-network-qr|omarchy-dock|omarchy-dock-apps)$",
  },
  blur = true,
  ignore_alpha = 0.3,
})

-- Workspaces glide sideways and settle gently.
hl.curve("sunbreak_drift", { type = "bezier", points = { { 0.05, 1 }, { 0, 1 } } })
hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "sunbreak_drift", style = "slide" })
