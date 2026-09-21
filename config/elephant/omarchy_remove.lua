Name = "omarchy_remove"
NamePretty = "Remove"
FixedOrder = true
Parent = "omarchy_main"

function GetEntries()
  return {
    { Text = "Package", Icon = "󰣇", Actions = { activate = "xdg-terminal-exec --app-id=org.omarchy.terminal omarchy-pkg-remove" } }
,    { Text = "Web App", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-webapp-remove" } }
,    { Text = "TUI", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-tui-remove" } }
,    { Text = "Development", Icon = "󰵮", SubMenu = "omarchy_remove_development" }
,    { Text = "Dictation", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-voxtype-remove" } }
,    { Text = "Theme", Icon = "󰸌", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-theme-remove" } }
,    { Text = "Windows", Icon = "󰍲", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-windows-vm remove\"" } }
,    { Text = "Fingerprint", Icon = "󰈷", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-setup-fingerprint --remove\"" } }
,    { Text = "Fido2", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-setup-fido2 --remove\"" } }
  }
end
