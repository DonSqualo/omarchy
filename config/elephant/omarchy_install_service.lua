Name = "omarchy_install_service"
NamePretty = "Service"
FixedOrder = true
Parent = "omarchy_install"

function GetEntries()
  return {
    { Text = "Dropbox", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-install-dropbox" } }
,    { Text = "Tailscale", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-install-tailscale" } }
,    { Text = "Bitwarden", Icon = "󰟵", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Bitwarden...'; sudo pacman -S --noconfirm bitwarden bitwarden-cli && setsid gtk-launch bitwarden\"" } }
,    { Text = "Chromium Account", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-install-chromium-google-account" } }
  }
end
