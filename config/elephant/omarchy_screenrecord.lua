Name = "omarchy_screenrecord"
NamePretty = "Screenrecord"
FixedOrder = true
Parent = "omarchy_capture"

function GetEntries()
  return {
    { Text = "With desktop audio", Icon = "", Actions = { activate = "omarchy-cmd-screenrecord --with-desktop-audio" } }
,    { Text = "With desktop + microphone audio", Icon = "", Actions = { activate = "omarchy-cmd-screenrecord --with-desktop-audio --with-microphone-audio" } }
,    { Text = "With desktop + microphone audio + webcam", Icon = "", Actions = { activate = "omarchy-cmd-screenrecord --with-desktop-audio --with-microphone-audio --with-webcam" } }
  }
end
