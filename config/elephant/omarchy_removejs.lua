Name = "omarchy_removejs"
NamePretty = "RemoveJS"
FixedOrder = true
Parent = "omarchy_remove_development"

function GetEntries()
  return {
    { Text = "Node.js", Icon = "present_terminal \"omarchy-remove-dev-env node\"", Actions = { activate = "" } }
,    { Text = "Bun", Icon = "present_terminal \"omarchy-remove-dev-env bun\"", Actions = { activate = "" } }
,    { Text = "Deno", Icon = "present_terminal \"omarchy-remove-dev-env deno\"", Actions = { activate = "" } }
  }
end
