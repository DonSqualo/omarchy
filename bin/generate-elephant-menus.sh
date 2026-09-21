#!/bin/bash
#
# Generate hardcoded elephant Lua menu files from omarchy-menu.def
# File names = action names from show_*_menu (the way menus are accessed)
#

set -e

SCRIPT_DIR="$(dirname "$0")"
DEF_FILE="$SCRIPT_DIR/omarchy-menu.def"
OUTPUT_DIR="$SCRIPT_DIR/../config/elephant"

mkdir -p "$OUTPUT_DIR"

# Escape string for Lua
lua_escape() {
  local str="$1"
  str="${str//\\/\\\\}"
  str="${str//\"/\\\"}"
  echo "$str"
}

# Expand helper functions to actual commands
# These are bash functions defined in omarchy-menu that need to be expanded
# for elephant/walker which runs commands in a fresh shell
expand_action() {
  local action="$1"

  # open_in_editor FILE -> notify-send + omarchy-launch-editor
  if [[ "$action" =~ ^open_in_editor[[:space:]]+(.+)$ ]]; then
    local file="${BASH_REMATCH[1]}"
    echo "notify-send \"Editing config file\" \"$file\"; omarchy-launch-editor $file"
    return
  fi

  # present_terminal CMD -> omarchy-launch-floating-terminal-with-presentation CMD
  if [[ "$action" =~ ^present_terminal[[:space:]]+(.+)$ ]]; then
    local cmd="${BASH_REMATCH[1]}"
    echo "omarchy-launch-floating-terminal-with-presentation $cmd"
    return
  fi

  # terminal CMD -> xdg-terminal-exec --app-id=org.omarchy.terminal CMD
  if [[ "$action" =~ ^terminal[[:space:]]+(.+)$ ]]; then
    local cmd="${BASH_REMATCH[1]}"
    echo "xdg-terminal-exec --app-id=org.omarchy.terminal $cmd"
    return
  fi

  # install "Name" "package" -> present_terminal with pacman
  if [[ "$action" =~ ^install[[:space:]]+\"([^\"]+)\"[[:space:]]+\"([^\"]+)\"$ ]]; then
    local name="${BASH_REMATCH[1]}"
    local pkg="${BASH_REMATCH[2]}"
    echo "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing $name...'; sudo pacman -S --noconfirm $pkg\""
    return
  fi

  # install_and_launch "Name" "package" "desktop" -> present_terminal with pacman + gtk-launch
  if [[ "$action" =~ ^install_and_launch[[:space:]]+\"([^\"]+)\"[[:space:]]+\"([^\"]+)\"[[:space:]]+\"([^\"]+)\"$ ]]; then
    local name="${BASH_REMATCH[1]}"
    local pkg="${BASH_REMATCH[2]}"
    local desktop="${BASH_REMATCH[3]}"
    echo "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing $name...'; sudo pacman -S --noconfirm $pkg && setsid gtk-launch $desktop\""
    return
  fi

  # install_font "Name" "package" "font-name" -> present_terminal with pacman + font-set
  if [[ "$action" =~ ^install_font[[:space:]]+\"([^\"]+)\"[[:space:]]+\"([^\"]+)\"[[:space:]]+\"([^\"]+)\"$ ]]; then
    local name="${BASH_REMATCH[1]}"
    local pkg="${BASH_REMATCH[2]}"
    local font="${BASH_REMATCH[3]}"
    echo "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing $name...'; sudo pacman -S --noconfirm --needed $pkg && sleep 2 && omarchy-font-set '$font'\""
    return
  fi

  # install_terminal "terminal" -> present_terminal omarchy-install-terminal
  if [[ "$action" =~ ^install_terminal[[:space:]]+\"([^\"]+)\"$ ]]; then
    local term="${BASH_REMATCH[1]}"
    echo "omarchy-launch-floating-terminal-with-presentation \"omarchy-install-terminal $term\""
    return
  fi

  # aur_install "Name" "package" -> present_terminal with yay
  if [[ "$action" =~ ^aur_install[[:space:]]+\"([^\"]+)\"[[:space:]]+\"([^\"]+)\"$ ]]; then
    local name="${BASH_REMATCH[1]}"
    local pkg="${BASH_REMATCH[2]}"
    echo "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing $name from AUR...'; yay -S --noconfirm $pkg\""
    return
  fi

  # aur_install_and_launch "Name" "package" "desktop" -> present_terminal with yay + gtk-launch
  if [[ "$action" =~ ^aur_install_and_launch[[:space:]]+\"([^\"]+)\"[[:space:]]+\"([^\"]+)\"[[:space:]]+\"([^\"]+)\"$ ]]; then
    local name="${BASH_REMATCH[1]}"
    local pkg="${BASH_REMATCH[2]}"
    local desktop="${BASH_REMATCH[3]}"
    echo "omarchy-launch-floating-terminal-with-presentation \"echo 'Installing $name from AUR...'; yay -S --noconfirm $pkg && setsid gtk-launch $desktop\""
    return
  fi

  # No expansion needed
  echo "$action"
}

# Build mapping: for each show_*_menu action -> which menu it navigates to
# First build the reverse: for each menu, what is its parent action (from back nav)
declare -A MENU_PARENT_ACTION  # Menu -> parent's action name (e.g., JavaScript -> install_development)
declare -A MENU_TO_ACTION      # Menu -> its own action name (e.g., JavaScript -> install_javascript)

# Pass 1: Get each menu's parent action
while IFS= read -r line; do
  [[ "$line" =~ ^# ]] && continue
  [[ -z "$line" ]] && continue

  menu=$(echo "$line" | awk -F'\t' '{print $1}')
  label=$(echo "$line" | awk -F'\t' '{print $2}')
  action=$(echo "$line" | awk -F'\t' '{print $4}')

  if [[ "$label" == "*" && "$action" =~ ^show_(.+)_menu$ ]]; then
    MENU_PARENT_ACTION["$menu"]="${BASH_REMATCH[1]}"
  fi
done < "$DEF_FILE"

# Pass 2: For each show_*_menu action, find which menu it targets
# by matching: target menu has parent_action == action's parent prefix
while IFS= read -r line; do
  [[ "$line" =~ ^# ]] && continue
  [[ -z "$line" ]] && continue

  source_menu=$(echo "$line" | awk -F'\t' '{print $1}')
  label=$(echo "$line" | awk -F'\t' '{print $2}')
  action=$(echo "$line" | awk -F'\t' '{print $4}')

  [[ "$label" == "*" ]] && continue

  if [[ "$action" =~ ^show_(.+)_menu$ ]]; then
    action_name="${BASH_REMATCH[1]}"

    # Get the action name of the source menu (if it has one)
    source_action="${MENU_TO_ACTION[$source_menu]}"
    if [[ -z "$source_action" ]]; then
      source_action=$(echo "$source_menu" | tr '[:upper:]' '[:lower:]')
    fi

    # Find target menu: its parent action should match source_action
    for target_menu in "${!MENU_PARENT_ACTION[@]}"; do
      target_parent_action="${MENU_PARENT_ACTION[$target_menu]}"
      if [[ "$target_parent_action" == "$source_action" ]]; then
        # Check if action_name (with underscores removed) ends with target menu name (lowercased)
        target_lower=$(echo "$target_menu" | tr '[:upper:]' '[:lower:]')
        action_no_underscore=$(echo "$action_name" | tr -d '_')
        if [[ "$action_no_underscore" == *"$target_lower" ]]; then
          MENU_TO_ACTION["$target_menu"]="$action_name"
          break
        fi
      fi
    done
  fi
done < "$DEF_FILE"

# Set Main menu's action name
MENU_TO_ACTION["Main"]="main"

# Pass 3: For any menus without an action name yet, use their lowercase name
while IFS= read -r line; do
  [[ "$line" =~ ^# ]] && continue
  [[ -z "$line" ]] && continue

  menu=$(echo "$line" | awk -F'\t' '{print $1}')
  [[ -z "$menu" ]] && continue

  if [[ -z "${MENU_TO_ACTION[$menu]}" ]]; then
    MENU_TO_ACTION["$menu"]=$(echo "$menu" | tr '[:upper:]' '[:lower:]')
  fi
done < "$DEF_FILE"

# Get all unique menu names (preserving order from def file)
declare -a ALL_MENUS=()
while IFS= read -r line; do
  [[ "$line" =~ ^# ]] && continue
  [[ -z "$line" ]] && continue
  menu=$(echo "$line" | awk -F'\t' '{print $1}')
  [[ -z "$menu" ]] && continue

  found=0
  for m in "${ALL_MENUS[@]}"; do
    [[ "$m" == "$menu" ]] && found=1 && break
  done
  [[ $found -eq 0 ]] && ALL_MENUS+=("$menu")
done < "$DEF_FILE"

# Get entries for a menu
get_entries() {
  local menu="$1"
  awk -F'\t' -v m="$menu" '$1 == m && $2 != "*" && $2 != "(dynamic)" && $2 != "" {
    print $2 "\t" $3 "\t" $4
  }' "$DEF_FILE"
}

# Generate Lua file for each menu
for menu in "${ALL_MENUS[@]}"; do
  action_name="${MENU_TO_ACTION[$menu]}"
  parent_action="${MENU_PARENT_ACTION[$menu]}"

  outfile="$OUTPUT_DIR/omarchy_${action_name}.lua"

  # Write header
  cat > "$outfile" << EOF
Name = "omarchy_${action_name}"
NamePretty = "${menu}"
FixedOrder = true
EOF

  # Add Parent if exists
  if [[ -n "$parent_action" ]]; then
    echo "Parent = \"omarchy_${parent_action}\"" >> "$outfile"
  fi

  # Start GetEntries function
  echo "" >> "$outfile"
  echo "function GetEntries()" >> "$outfile"
  echo "  return {" >> "$outfile"

  # Write entries
  first=true
  while IFS=$'\t' read -r label icon action; do
    [[ -z "$label" ]] && continue

    label_escaped=$(lua_escape "$label")
    icon_escaped=$(lua_escape "$icon")

    # Add comma separator
    if [[ "$first" == "true" ]]; then
      first=false
    else
      echo -n "," >> "$outfile"
    fi

    # Check if action is a submenu reference
    if [[ "$action" =~ ^show_(.+)_menu$ ]]; then
      submenu_name="${BASH_REMATCH[1]}"
      echo "    { Text = \"${label_escaped}\", Icon = \"${icon_escaped}\", SubMenu = \"omarchy_${submenu_name}\" }" >> "$outfile"
    else
      # Expand helper functions to actual commands
      expanded_action=$(expand_action "$action")
      expanded_escaped=$(lua_escape "$expanded_action")
      echo "    { Text = \"${label_escaped}\", Icon = \"${icon_escaped}\", Actions = { activate = \"${expanded_escaped}\" } }" >> "$outfile"
    fi
  done < <(get_entries "$menu")

  # Close function
  echo "  }" >> "$outfile"
  echo "end" >> "$outfile"

  echo "Generated: $outfile"
done

echo "Done!"
