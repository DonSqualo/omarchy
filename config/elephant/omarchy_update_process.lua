Name = "omarchy_update_process"
NamePretty = "Process"
FixedOrder = true
Parent = "omarchy_update"

function GetEntries()
  return {
    { Text = "Hypridle", Icon = "", Actions = { activate = "omarchy-restart-hypridle" } }
,    { Text = "Hyprsunset", Icon = "", Actions = { activate = "omarchy-restart-hyprsunset" } }
,    { Text = "Swayosd", Icon = "", Actions = { activate = "omarchy-restart-swayosd" } }
,    { Text = "Walker", Icon = "󰌧", Actions = { activate = "omarchy-restart-walker" } }
,    { Text = "Waybar", Icon = "󰍜", Actions = { activate = "omarchy-restart-waybar" } }
  }
end
