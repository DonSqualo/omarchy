Name = "omarchy_setup_security"
NamePretty = "Security"
FixedOrder = true
Parent = "omarchy_setup"

function GetEntries()
  return {
    { Text = "Fingerprint", Icon = "󰈷", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-setup-fingerprint" } }
,    { Text = "Fido2", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-setup-fido2" } }
  }
end
