Name = "omarchy_update"
NamePretty = "Update"
FixedOrder = true
Parent = "omarchy_main"

function GetEntries()
  return {
    { Text = "Omarchy", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-update" } }
,    { Text = "Channel", Icon = "󰔫", SubMenu = "omarchy_update_channel" }
,    { Text = "Config", Icon = "", SubMenu = "omarchy_update_config" }
,    { Text = "Extra Themes", Icon = "󰸌", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-theme-update" } }
,    { Text = "Process", Icon = "", SubMenu = "omarchy_update_process" }
,    { Text = "Hardware", Icon = "󰇅", SubMenu = "omarchy_update_hardware" }
,    { Text = "Firmware", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-update-firmware" } }
,    { Text = "Password", Icon = "", SubMenu = "omarchy_update_password" }
,    { Text = "Timezone", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-tz-select" } }
,    { Text = "Time", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-update-time" } }
  }
end
