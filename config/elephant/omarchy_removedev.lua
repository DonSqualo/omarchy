Name = "omarchy_removedev"
NamePretty = "RemoveDev"
FixedOrder = true
Parent = "omarchy_remove"

function GetEntries()
  return {
    { Text = "Ruby on Rails", Icon = "󰫏", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-remove-dev-env ruby\"" } }
,    { Text = "JavaScript", Icon = "show_remove_javascript_menu", Actions = { activate = "" } }
,    { Text = "Go", Icon = "present_terminal \"omarchy-remove-dev-env go\"", Actions = { activate = "" } }
,    { Text = "PHP", Icon = "show_remove_php_menu", Actions = { activate = "" } }
,    { Text = "Python", Icon = "present_terminal \"omarchy-remove-dev-env python\"", Actions = { activate = "" } }
,    { Text = "Elixir", Icon = "show_remove_elixir_menu", Actions = { activate = "" } }
,    { Text = "Zig", Icon = "present_terminal \"omarchy-remove-dev-env zig\"", Actions = { activate = "" } }
,    { Text = "Rust", Icon = "present_terminal \"omarchy-remove-dev-env rust\"", Actions = { activate = "" } }
,    { Text = "Java", Icon = "present_terminal \"omarchy-remove-dev-env java\"", Actions = { activate = "" } }
,    { Text = ".NET", Icon = "present_terminal \"omarchy-remove-dev-env dotnet\"", Actions = { activate = "" } }
,    { Text = "OCaml", Icon = "present_terminal \"omarchy-remove-dev-env ocaml\"", Actions = { activate = "" } }
,    { Text = "Clojure", Icon = "present_terminal \"omarchy-remove-dev-env clojure\"", Actions = { activate = "" } }
  }
end
