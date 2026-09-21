Name = "omarchy_toggle"
NamePretty = "Toggle"
FixedOrder = true
Parent = "omarchy_trigger"

function GetEntries()
  return {
    { Text = "Screensaver", Icon = "󱄄", Actions = { activate = "omarchy-toggle-screensaver" } }
,    { Text = "Nightlight", Icon = "󰔎", Actions = { activate = "omarchy-toggle-nightlight" } }
,    { Text = "Idle Lock", Icon = "󱫖", Actions = { activate = "omarchy-toggle-idle" } }
,    { Text = "Top Bar", Icon = "󰍜", Actions = { activate = "omarchy-toggle-waybar" } }
  }
end
