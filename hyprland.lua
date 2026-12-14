-- Phonk (D02) — Deep Nocturnal Ground / NightShot Green Gradient / Tight Drift Snap
-- Omarchy 4.5+ theme-level presentation only.
local activeBorderColor = { colors = { "rgb(4AFF3B)", "rgb(FF8C2B)" }, angle = 45 }
local inactiveBorderColor = "rgba(3B2878AA)"
local shadowColor = "rgba(0B0514CC)"
local shellSurfaces = "^(omarchy-bar|omarchy-menu|omarchy-image-selector|omarchy-emojis|omarchy-clipboard|omarchy-keyboard-panel|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-network-qr|omarchy-network-speedtest|omarchy-disk-speedtest|omarchy-speed-test)$"

hl.config({
  general = {
    col = { active_border = activeBorderColor, inactive_border = inactiveBorderColor },
    border_size = 2,
    gaps_in = 8,
    gaps_out = 14,
  },
  group = {
    col = {
      border_active = activeBorderColor,
      border_inactive = inactiveBorderColor,
      border_locked_active = "rgb(E2DF34)",
      border_locked_inactive = inactiveBorderColor,
    },
  },
  decoration = {
    rounding = 3,
    rounding_power = 2,
    blur = {
      enabled = true,
      size = 7,
      passes = 2,
      noise = 0.045,
      contrast = 0.96,
      brightness = 0.84,
      vibrancy = 0.20,
      vibrancy_darkness = 0.72,
      ignore_opacity = true,
    },
    shadow = {
      enabled = true,
      color = shadowColor,
      range = 24,
      render_power = 3,
    },
  },
})

hl.curve("driftSnap", { type = "bezier", points = { { 0.14, 1.0 }, { 0.22, 1.0 } } })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.0, bezier = "driftSnap", style = "popin 86%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.2, bezier = "easeInOutCubic", style = "popin 94%" })
hl.animation({ leaf = "border", enabled = true, speed = 3.4, bezier = "driftSnap" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.2, bezier = "driftSnap", style = "slide" })

hl.layer_rule({
  name = "phonk-shell-blur",
  match = { namespace = shellSurfaces },
  blur = true,
  blur_popups = true,
  ignore_alpha = 0.18,
})
