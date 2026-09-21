Name = "omarchy_capture"
NamePretty = "Capture"
FixedOrder = true
Parent = "omarchy_trigger"

function GetEntries()
  return {
    { Text = "Screenshot", Icon = "", SubMenu = "omarchy_screenshot" }
,    { Text = "Screenrecord", Icon = "", SubMenu = "omarchy_screenrecord" }
,    { Text = "Color", Icon = "󰃉", Actions = { activate = "pkill hyprpicker || hyprpicker -a" } }
  }
end
