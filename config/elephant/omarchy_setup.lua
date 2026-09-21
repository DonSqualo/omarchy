Name = "omarchy_setup"
NamePretty = "Setup"
FixedOrder = true
Parent = "omarchy_main"

function GetEntries()
  return {
    { Text = "Audio", Icon = "", Actions = { activate = "omarchy-launch-audio" } }
,    { Text = "Wifi", Icon = "", Actions = { activate = "omarchy-launch-wifi" } }
,    { Text = "Bluetooth", Icon = "󰂯", Actions = { activate = "omarchy-launch-bluetooth" } }
,    { Text = "Power Profile", Icon = "󱐋", SubMenu = "omarchy_setup_power" }
,    { Text = "System Sleep", Icon = "", SubMenu = "omarchy_setup_system" }
,    { Text = "Monitors", Icon = "󰍹", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/hypr/monitors.conf\"; omarchy-launch-editor ~/.config/hypr/monitors.conf" } }
,    { Text = "Keybindings", Icon = "", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/hypr/bindings.conf\"; omarchy-launch-editor ~/.config/hypr/bindings.conf" } }
,    { Text = "Input", Icon = "", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/hypr/input.conf\"; omarchy-launch-editor ~/.config/hypr/input.conf" } }
,    { Text = "DNS", Icon = "󱔐", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-setup-dns" } }
,    { Text = "Security", Icon = "󰱔", SubMenu = "omarchy_setup_security" }
,    { Text = "Config", Icon = "", SubMenu = "omarchy_setup_config" }
  }
end
