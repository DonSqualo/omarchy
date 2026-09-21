Name = "omarchy_removeelixir"
NamePretty = "RemoveElixir"
FixedOrder = true
Parent = "omarchy_remove_development"

function GetEntries()
  return {
    { Text = "Elixir", Icon = "present_terminal \"omarchy-remove-dev-env elixir\"", Actions = { activate = "" } }
,    { Text = "Phoenix", Icon = "present_terminal \"omarchy-remove-dev-env phoenix\"", Actions = { activate = "" } }
  }
end
