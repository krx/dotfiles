-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

if wezterm.target_triple == "x86_64-pc-windows-msvc" then
  config.font = wezterm.font("CaskaydiaCove Nerd Font")
  config.font_size = 10
  config.default_domain = "WSL:Arch"
  config.window_background_opacity = 0.95
  config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"

  config.keys = {
    -- Binding to spawn PowerShell
    {
      key = "Y",
      mods = "CTRL|SHIFT",
      action = wezterm.action.SpawnCommandInNewTab({
        label = "PowerShell",
        args = { "pwsh.exe" },
        domain = { DomainName = "local" }
      }),
    },
  }
else
  config.font = wezterm.font("CaskaydiaCove Nerd Font")
  config.font_size = 13
end

config.enable_scroll_bar = true
config.automatically_reload_config = true
config.color_scheme = "GruvboxDark"
config.window_close_confirmation = "NeverPrompt"
config.audible_bell = "Disabled"
config.visual_bell = {
  fade_in_function = "EaseIn",
  fade_in_duration_ms = 150,
  fade_out_function = "EaseOut",
  fade_out_duration_ms = 150,
  target = "CursorColor",
}
config.colors = {
  visual_bell = "#ff2020",
  scrollbar_thumb = "#504945",
}
config.window_decorations = "MACOS_USE_BACKGROUND_COLOR_AS_TITLEBAR_COLOR|TITLE|RESIZE" -- https://github.com/wezterm/wezterm/issues/8153

-- and finally, return the configuration to wezterm
return config
