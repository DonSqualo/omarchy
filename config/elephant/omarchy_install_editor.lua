Name = "omarchy_install_editor"
NamePretty = "Editor"
FixedOrder = true
Parent = "omarchy_install"

function GetEntries()
  return {
    { Text = "VSCode", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-install-vscode" } }
,    { Text = "Cursor", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Cursor...'; sudo pacman -S --noconfirm cursor-bin && setsid gtk-launch cursor\"" } }
,    { Text = "Zed", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"sudo pacman -S zed && setsid gtk-launch dev.zed.Zed\"" } }
,    { Text = "Sublime Text", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Sublime Text...'; sudo pacman -S --noconfirm sublime-text-4 && setsid gtk-launch sublime_text\"" } }
,    { Text = "Helix", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Helix...'; sudo pacman -S --noconfirm helix\"" } }
,    { Text = "Emacs", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Emacs...'; sudo pacman -S --noconfirm emacs-wayland\"" } }
  }
end
