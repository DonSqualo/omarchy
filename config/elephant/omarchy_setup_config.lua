Name = "omarchy_setup_config"
NamePretty = "Config"
FixedOrder = true
Parent = "omarchy_setup"

function GetEntries()
  return {
    { Text = "Defaults", Icon = "", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/uwsm/default\"; omarchy-launch-editor ~/.config/uwsm/default" } }
,    { Text = "Hyprland", Icon = "", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/hypr/hyprland.conf\"; omarchy-launch-editor ~/.config/hypr/hyprland.conf" } }
,    { Text = "Hypridle", Icon = "", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/hypr/hypridle.conf\"; omarchy-launch-editor ~/.config/hypr/hypridle.conf" } }
,    { Text = "Hyprlock", Icon = "", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/hypr/hyprlock.conf\"; omarchy-launch-editor ~/.config/hypr/hyprlock.conf" } }
,    { Text = "Hyprsunset", Icon = "", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/hypr/hyprsunset.conf\"; omarchy-launch-editor ~/.config/hypr/hyprsunset.conf" } }
,    { Text = "Swayosd", Icon = "", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/swayosd/config.toml\"; omarchy-launch-editor ~/.config/swayosd/config.toml" } }
,    { Text = "Walker", Icon = "󰌧", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/walker/config.toml\"; omarchy-launch-editor ~/.config/walker/config.toml" } }
,    { Text = "Waybar", Icon = "󰍜", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/waybar/config.jsonc\"; omarchy-launch-editor ~/.config/waybar/config.jsonc" } }
,    { Text = "XCompose", Icon = "󰞅", Actions = { activate = "notify-send \"Editing config file\" \"~/.XCompose\"; omarchy-launch-editor ~/.XCompose" } }
  }
end
