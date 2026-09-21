Name = "omarchy_main"
NamePretty = "Main"
FixedOrder = true
RecursiveSearch = true

function GetEntries()
  return {
    { Text = "Apps", Icon = "󰀻", Actions = { activate = "walker -p \"Launch…\" -m \"desktopapplications\"" } }
    , { Text = "Learn", Icon = "󰧑", SubMenu = "omarchy_learn" }
  , { Text = "Trigger", Icon = "󱓞", SubMenu = "omarchy_trigger" }
  , { Text = "Style", Icon = "", SubMenu = "omarchy_style" }
  , { Text = "Setup", Icon = "", SubMenu = "omarchy_setup" }
  , { Text = "Install", Icon = "󰉉", SubMenu = "omarchy_install" }
  , { Text = "Remove", Icon = "󰭌", SubMenu = "omarchy_remove" }
  , { Text = "Update", Icon = "", SubMenu = "omarchy_update" }
  , { Text = "About", Icon = "", Actions = { activate = "omarchy-launch-about" } }
  , { Text = "System", Icon = "", SubMenu = "omarchy_system" }
  }
end
