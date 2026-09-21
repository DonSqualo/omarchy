Name = "omarchy_share"
NamePretty = "Share"
FixedOrder = true
Parent = "omarchy_trigger"

function GetEntries()
  return {
    { Text = "Clipboard", Icon = "", Actions = { activate = "omarchy-cmd-share clipboard" } }
,    { Text = "File ", Icon = "", Actions = { activate = "xdg-terminal-exec --app-id=org.omarchy.terminal bash -c \"omarchy-cmd-share file\"" } }
,    { Text = "Folder", Icon = "", Actions = { activate = "xdg-terminal-exec --app-id=org.omarchy.terminal bash -c \"omarchy-cmd-share folder\"" } }
  }
end
