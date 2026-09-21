Name = "omarchy_install_ai"
NamePretty = "AI"
FixedOrder = true
Parent = "omarchy_install"

function GetEntries()
  return {
    { Text = "Dictation", Icon = "", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation omarchy-voxtype-install" } }
,    { Text = "Claude Code", Icon = "󱚤", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Claude Code...'; sudo pacman -S --noconfirm claude-code\"" } }
,    { Text = "Copilot CLI", Icon = "󱚤", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Copilot CLI...'; sudo pacman -S --noconfirm github-copilot-cli\"" } }
,    { Text = "Cursor CLI", Icon = "󱚤", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Cursor CLI...'; sudo pacman -S --noconfirm cursor-cli\"" } }
,    { Text = "Gemini", Icon = "󱚤", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Gemini...'; sudo pacman -S --noconfirm gemini-cli\"" } }
,    { Text = "OpenAI Codex", Icon = "󱚤", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing OpenAI Codex...'; sudo pacman -S --noconfirm openai-codex\"" } }
,    { Text = "LM Studio", Icon = "󱚤", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing LM Studio...'; sudo pacman -S --noconfirm lmstudio\"" } }
,    { Text = "Ollama", Icon = "󱚤", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Ollama...'; sudo pacman -S --noconfirm $(command -v nvidia-smi &>/dev/null && echo ollama-cuda || command -v rocminfo &>/dev/null && echo ollama-rocm || echo ollama)\"" } }
,    { Text = "Crush", Icon = "󱚤", Actions = { activate = "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing Crush...'; sudo pacman -S --noconfirm crush-bin\"" } }
  }
end
