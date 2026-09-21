Name = "omarchy_install_development"
NamePretty = "Development"
FixedOrder = true
Parent = "omarchy_install"

function GetEntries()
  return {
    { Text = "Ruby on Rails", Icon = "󰫏", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env ruby\"" } }
,    { Text = "Docker DB", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-install-docker-dbs" } }
,    { Text = "JavaScript", Icon = "", SubMenu = "omarchy_install_javascript" }
,    { Text = "Go", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env go\"" } }
,    { Text = "PHP", Icon = "", SubMenu = "omarchy_install_php" }
,    { Text = "Python", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env python\"" } }
,    { Text = "Elixir", Icon = "", SubMenu = "omarchy_install_elixir" }
,    { Text = "Zig", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env zig\"" } }
,    { Text = "Rust", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env rust\"" } }
,    { Text = "Java", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env java\"" } }
,    { Text = ".NET", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env dotnet\"" } }
,    { Text = "OCaml", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env ocaml\"" } }
,    { Text = "Clojure", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-dev-env clojure\"" } }
  }
end
