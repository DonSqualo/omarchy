Name = "omarchy_systemsleep"
NamePretty = "SystemSleep"
FixedOrder = true
Parent = "omarchy_setup"

function GetEntries()
  return {
    { Text = "Disable Suspend", Icon = "󰒲", Actions = { activate = "omarchy-toggle-suspend" } }
,    { Text = "Enable Suspend", Icon = "󰒲", Actions = { activate = "omarchy-toggle-suspend" } }
,    { Text = "Disable Hibernate", Icon = "󰤁", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-hibernation-remove" } }
,    { Text = "Enable Hibernate", Icon = "󰤁", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-hibernation-setup" } }
  }
end
