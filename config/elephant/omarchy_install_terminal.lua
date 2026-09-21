Name = "omarchy_install_terminal"
NamePretty = "Terminal"
FixedOrder = true
Parent = "omarchy_install"

function GetEntries()
  return {
    { Text = "Alacritty", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-terminal alacritty\"" } }
,    { Text = "Ghostty", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-terminal ghostty\"" } }
,    { Text = "Kitty", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-terminal kitty\"" } }
  }
end
