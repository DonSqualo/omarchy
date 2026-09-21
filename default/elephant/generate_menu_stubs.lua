#!/usr/bin/env lua
--
-- Generate stub files for all menus defined in omarchy_menus.lua
--
-- Run this script to regenerate all menu stub files after editing MENU_DEF
--

package.path = package.path .. ";/home/heye/.local/share/omarchy/default/elephant/?.lua"
local menus = require("omarchy_menus")

local ELEPHANT_DIR = "/home/heye/.local/share/omarchy/default/elephant"
local SYMLINK_DIR = "/home/heye/.config/elephant/menus"

local MENUS_PATH = "/home/heye/.config/elephant/menus/omarchy_menus.lua"

local STUB_TEMPLATE = [[--
-- %s Menu for Walker (auto-generated)
--
local menus = dofile("%s")

local info = menus.get_menu_info("%s")

Name = info.name
NamePretty = info.pretty_name
Icon = info.icon
Parent = info.parent

function GetEntries()
  return menus.get_menu_entries("%s")
end
]]

local function write_file(path, content)
  local f = io.open(path, "w")
  if f then
    f:write(content)
    f:close()
    return true
  end
  return false
end

local menu_names = menus.get_menu_names()

print("Generating menu stubs...")
for _, name in ipairs(menu_names) do
  -- Skip Main menu as it's handled by omarchy_main_menu.lua
  if name ~= "Main" then
    local filename = "omarchy_" .. name:lower() .. ".lua"
    local filepath = ELEPHANT_DIR .. "/" .. filename
    local content = string.format(STUB_TEMPLATE, name, MENUS_PATH, name, name)

    if write_file(filepath, content) then
      print("  Created: " .. filename)
    else
      print("  FAILED: " .. filename)
    end
  end
end

print("\nCreating symlinks...")
for _, name in ipairs(menu_names) do
  if name ~= "Main" then
    local filename = "omarchy_" .. name:lower() .. ".lua"
    local source = ELEPHANT_DIR .. "/" .. filename
    local target = SYMLINK_DIR .. "/" .. filename

    -- Remove existing symlink if present
    os.remove(target)
    -- Create new symlink
    local cmd = string.format('ln -sf "%s" "%s"', source, target)
    if os.execute(cmd) then
      print("  Linked: " .. filename)
    else
      print("  FAILED to link: " .. filename)
    end
  end
end

-- Also link the global search and menus module
os.execute(string.format('ln -sf "%s/omarchy_global.lua" "%s/omarchy_global.lua"', ELEPHANT_DIR, SYMLINK_DIR))
os.execute(string.format('ln -sf "%s/omarchy_menus.lua" "%s/omarchy_menus.lua"', ELEPHANT_DIR, SYMLINK_DIR))
print("  Linked: omarchy_global.lua")
print("  Linked: omarchy_menus.lua")

print("\nDone! Restart elephant to apply changes:")
print("  systemctl --user restart elephant.service")
