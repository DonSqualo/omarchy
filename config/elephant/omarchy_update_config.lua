Name = "omarchy_update_config"
NamePretty = "UpdateConfig"
FixedOrder = true
Parent = "omarchy_update"

function GetEntries()
  return {
    { Text = "Hyprland", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-refresh-hyprland" } }
,    { Text = "Hypridle", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-refresh-hypridle" } }
,    { Text = "Hyprlock", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-refresh-hyprlock" } }
,    { Text = "Hyprsunset", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-refresh-hyprsunset" } }
,    { Text = "Plymouth", Icon = "󱣴", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-refresh-plymouth" } }
,    { Text = "Swayosd", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-refresh-swayosd" } }
,    { Text = "Walker", Icon = "󰌧", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-refresh-walker" } }
,    { Text = "Waybar", Icon = "󰍜", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-refresh-waybar" } }
  }
end
