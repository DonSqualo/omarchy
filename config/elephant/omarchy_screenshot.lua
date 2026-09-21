Name = "omarchy_screenshot"
NamePretty = "Screenshot"
FixedOrder = true
Parent = "omarchy_capture"

function GetEntries()
  return {
    { Text = "Snap with Editing", Icon = "", Actions = { activate = "omarchy-cmd-screenshot smart" } }
,    { Text = "Straight to Clipboard", Icon = "", Actions = { activate = "omarchy-cmd-screenshot smart clipboard" } }
  }
end
