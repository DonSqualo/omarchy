Name = "omarchy_install"
NamePretty = "Install"
FixedOrder = true
Parent = "omarchy_main"

function GetEntries()
  return {
    { Text = "Package", Icon = "󰣇", Actions = { activate = "xdg-terminal-exec --app-id=org.omarchy.terminal omarchy-pkg-install" } }
,    { Text = "AUR", Icon = "󰣇", Actions = { activate = "xdg-terminal-exec --app-id=org.omarchy.terminal omarchy-pkg-aur-install" } }
,    { Text = "Web App", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-webapp-install" } }
,    { Text = "TUI", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-tui-install" } }
,    { Text = "Service", Icon = "", SubMenu = "omarchy_install_service" }
,    { Text = "Style", Icon = "", SubMenu = "omarchy_install_style" }
,    { Text = "Development", Icon = "󰵮", SubMenu = "omarchy_install_development" }
,    { Text = "Editor", Icon = "", SubMenu = "omarchy_install_editor" }
,    { Text = "Terminal", Icon = "", SubMenu = "omarchy_install_terminal" }
,    { Text = "AI", Icon = "󱚤", SubMenu = "omarchy_install_ai" }
,    { Text = "Windows", Icon = "󰍲", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-windows-vm install\"" } }
,    { Text = "Gaming", Icon = "", SubMenu = "omarchy_install_gaming" }
  }
end
