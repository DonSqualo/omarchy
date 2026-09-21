Name = "omarchy_install_php"
NamePretty = "PHP"
FixedOrder = true
Parent = "omarchy_install_development"

function GetEntries()
  return {
    { Text = "PHP", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env php\"" } }
,    { Text = "Laravel", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env laravel\"" } }
,    { Text = "Symfony", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env symfony\"" } }
  }
end
