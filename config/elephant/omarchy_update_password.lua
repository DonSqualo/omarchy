Name = "omarchy_update_password"
NamePretty = "Password"
FixedOrder = true
Parent = "omarchy_update"

function GetEntries()
  return {
    { Text = "Drive Encryption", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-drive-set-password" } }
,    { Text = "User", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation passwd" } }
  }
end
