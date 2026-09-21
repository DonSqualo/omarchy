Name = "omarchy_install_font"
NamePretty = "InstallFont"
FixedOrder = true
Parent = "omarchy_install_style"

function GetEntries()
  return {
    { Text = "Meslo LG Mono", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Meslo LG Mono...'; sudo pacman -S --noconfirm --needed ttf-meslo-nerd && sleep 2 && omarchy-font-set 'MesloLGL Nerd Font'\"" } }
,    { Text = "Fira Code", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Fira Code...'; sudo pacman -S --noconfirm --needed ttf-firacode-nerd && sleep 2 && omarchy-font-set 'FiraCode Nerd Font'\"" } }
,    { Text = "Victor Code", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Victor Code...'; sudo pacman -S --noconfirm --needed ttf-victor-mono-nerd && sleep 2 && omarchy-font-set 'VictorMono Nerd Font'\"" } }
,    { Text = "Bistream Vera Mono", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Bistream Vera Code...'; sudo pacman -S --noconfirm --needed ttf-bitstream-vera-mono-nerd && sleep 2 && omarchy-font-set 'BitstromWera Nerd Font'\"" } }
,    { Text = "Iosevka", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Iosevka...'; sudo pacman -S --noconfirm --needed ttf-iosevka-nerd && sleep 2 && omarchy-font-set 'Iosevka Nerd Font Mono'\"" } }
  }
end
