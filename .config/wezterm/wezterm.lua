local wezterm = require("wezterm")

local config = wezterm.config_builder()
config.font = wezterm.font("Menlo")
config.font_size = 15
config.hide_tab_bar_if_only_one_tab = true

-- macOS IME swallows Ctrl+Space (tmux prefix) when enabled
config.use_ime = false

-- Force Ctrl+Space to send NUL (0x00) so tmux sees C-Space as prefix;
-- this wezterm version doesn't reliably send it, esp. on non-US layouts
config.keys = {
	{ key = "phys:Space", mods = "CTRL", action = wezterm.action.SendString("\x00") },
	-- Karabiner rewrites Ctrl+J to Opt+Enter (newline); unbind WezTerm's
	-- default Opt+Enter = ToggleFullScreen so it reaches the shell instead
	{ key = "Enter", mods = "ALT", action = wezterm.action.DisableDefaultAssignment },
}

-- START: reload appearance
function scheme_for_appearance(appearance)
  if appearance:find 'Dark' then
    return 'Tokyo Night'
  else
    return 'Warm Neon (Gogh)'
  end
end

wezterm.on('window-config-reloaded', function(window, pane)
  local overrides = window:get_config_overrides() or {}
  local appearance = window:get_appearance()
  local scheme = scheme_for_appearance(appearance)
  if overrides.color_scheme ~= scheme then
    overrides.color_scheme = scheme
    window:set_config_overrides(overrides)
  end
end)
-- END: reload appearance

return config
