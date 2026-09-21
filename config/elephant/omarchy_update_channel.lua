Name = "omarchy_update_channel"
NamePretty = "Channel"
FixedOrder = true
Parent = "omarchy_update"

function GetEntries()
  return {
    { Text = "Stable", Icon = "🟢", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-channel-set stable\"" } }
,    { Text = "Edge", Icon = "🟡", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-channel-set edge\"" } }
,    { Text = "Dev", Icon = "🔴", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-channel-set dev\"" } }
  }
end
