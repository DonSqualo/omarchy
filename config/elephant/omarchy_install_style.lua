Name = "omarchy_install_style"
NamePretty = "InstallStyle"
FixedOrder = true
Parent = "omarchy_install"

function GetEntries()
  return {
    { Text = "Theme", Icon = "󰸌", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-theme-install" } }
,    { Text = "Background", Icon = "", Actions = { activate = "omarchy-theme-bg-install" } }
,    { Text = "Font", Icon = "", SubMenu = "omarchy_install_font" }
  }
end
