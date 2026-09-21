Name = "omarchy_style"
NamePretty = "Style"
FixedOrder = true
Parent = "omarchy_main"

function GetEntries()
  return {
    { Text = "Theme", Icon = "󰸌", Actions = { activate = "omarchy-launch-walker -m menus:omarchythemes" } }
,    { Text = "Font", Icon = "", SubMenu = "omarchy_font" }
,    { Text = "Background", Icon = "", Actions = { activate = "omarchy-theme-bg-next" } }
,    { Text = "Hyprland", Icon = "", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/hypr/looknfeel.conf\"; omarchy-launch-editor ~/.config/hypr/looknfeel.conf" } }
,    { Text = "Screensaver", Icon = "󱄄", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/omarchy/branding/screensaver.txt\"; omarchy-launch-editor ~/.config/omarchy/branding/screensaver.txt" } }
,    { Text = "About", Icon = "", Actions = { activate = "notify-send \"Editing config file\" \"~/.config/omarchy/branding/about.txt\"; omarchy-launch-editor ~/.config/omarchy/branding/about.txt" } }
  }
end
