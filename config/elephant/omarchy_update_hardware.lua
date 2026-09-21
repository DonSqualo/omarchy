Name = "omarchy_update_hardware"
NamePretty = "Hardware"
FixedOrder = true
Parent = "omarchy_update"

function GetEntries()
  return {
    { Text = "Audio", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-restart-pipewire" } }
,    { Text = "Wi-Fi", Icon = "󱚾", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-restart-wifi" } }
,    { Text = "Bluetooth", Icon = "󰂯", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-restart-bluetooth" } }
  }
end
