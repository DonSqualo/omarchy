Name = "omarchy_install_javascript"
NamePretty = "JavaScript"
FixedOrder = true
Parent = "omarchy_install_development"

function GetEntries()
  return {
    { Text = "Node.js", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env node\"" } }
,    { Text = "Bun", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env bun\"" } }
,    { Text = "Deno", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env deno\"" } }
  }
end
