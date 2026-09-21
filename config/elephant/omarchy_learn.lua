Name = "omarchy_learn"
NamePretty = "Learn"
FixedOrder = true
Parent = "omarchy_main"

function GetEntries()
  return {
    { Text = "Keybindings", Icon = "", Actions = { activate = "omarchy-menu-keybindings" } }
,    { Text = "Omarchy", Icon = "", Actions = { activate = "omarchy-launch-webapp \"https://learn.omacom.io/2/the-omarchy-manual\"" } }
,    { Text = "Hyprland", Icon = "", Actions = { activate = "omarchy-launch-webapp \"https://wiki.hypr.land/\"" } }
,    { Text = "Arch", Icon = "󰣇", Actions = { activate = "omarchy-launch-webapp \"https://wiki.archlinux.org/title/Main_page\"" } }
,    { Text = "Neovim", Icon = "", Actions = { activate = "omarchy-launch-webapp \"https://www.lazyvim.org/keymaps\"" } }
,    { Text = "Bash", Icon = "󱆃", Actions = { activate = "omarchy-launch-webapp \"https://devhints.io/bash\"" } }
  }
end
