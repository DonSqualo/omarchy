Name = "omarchy_trigger"
NamePretty = "Trigger"
FixedOrder = true
Parent = "omarchy_main"

function GetEntries()
  return {
    { Text = "Capture", Icon = "", SubMenu = "omarchy_capture" }
,    { Text = "Share", Icon = "", SubMenu = "omarchy_share" }
,    { Text = "Toggle", Icon = "󰔎", SubMenu = "omarchy_toggle" }
  }
end
