Name = "omarchy_system"
NamePretty = "System"
FixedOrder = true
Parent = "omarchy_main"

function GetEntries()
  return {
    { Text = "Lock", Icon = "", Actions = { activate = "omarchy-lock-screen" } }
,    { Text = "Screensaver", Icon = "󱄄", Actions = { activate = "omarchy-launch-screensaver force" } }
,    { Text = "Suspend", Icon = "󰒲", Actions = { activate = "systemctl suspend" } }
,    { Text = "Hibernate", Icon = "󰤁", Actions = { activate = "systemctl hibernate" } }
,    { Text = "Restart", Icon = "󰜉", Actions = { activate = "omarchy-cmd-reboot" } }
,    { Text = "Shutdown", Icon = "󰐥", Actions = { activate = "omarchy-cmd-shutdown" } }
  }
end
