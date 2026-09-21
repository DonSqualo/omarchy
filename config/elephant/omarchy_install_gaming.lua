Name = "omarchy_install_gaming"
NamePretty = "Gaming"
FixedOrder = true
Parent = "omarchy_install"

function GetEntries()
  return {
    { Text = "Steam", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-install-steam" } }
,    { Text = "RetroArch [AUR]", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing RetroArch from AUR...'; yay -S --noconfirm retroarch retroarch-assets libretro libretro-fbneo && setsid gtk-launch com.libretro.RetroArch.desktop\"" } }
,    { Text = "Minecraft", Icon = "󰍳", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Minecraft...'; sudo pacman -S --noconfirm minecraft-launcher && setsid gtk-launch minecraft-launcher\"" } }
,    { Text = "Xbox Controller [AUR]", Icon = "󰖺", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-install-xbox-controllers" } }
  }
end
