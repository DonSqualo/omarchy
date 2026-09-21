Name = "omarchy_install_elixir"
NamePretty = "Elixir"
FixedOrder = true
Parent = "omarchy_install_development"

function GetEntries()
  return {
    { Text = "Elixir", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env elixir\"" } }
,    { Text = "Phoenix", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env phoenix\"" } }
  }
end
