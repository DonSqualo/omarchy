Name = "omarchy_removephp"
NamePretty = "RemovePHP"
FixedOrder = true
Parent = "omarchy_remove_development"

function GetEntries()
  return {
    { Text = "PHP", Icon = "present_terminal \"omarchy-remove-dev-env php\"", Actions = { activate = "" } }
,    { Text = "Laravel", Icon = "present_terminal \"omarchy-remove-dev-env laravel\"", Actions = { activate = "" } }
,    { Text = "Symfony", Icon = "present_terminal \"omarchy-remove-dev-env symfony\"", Actions = { activate = "" } }
  }
end
