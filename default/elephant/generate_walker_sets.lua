#!/usr/bin/env lua
--
-- Generate Walker provider sets configuration
--
-- Run this script to output the provider sets TOML config
-- Then add the output to ~/.config/walker/config.toml
--

package.path = package.path .. ";/home/heye/.config/elephant/menus/?.lua"
local menus = dofile("/home/heye/.config/elephant/menus/omarchy_menus.lua")

local output_file = arg[1]

local toml = menus.generate_provider_sets_toml()

if output_file then
  local f = io.open(output_file, "w")
  if f then
    f:write(toml)
    f:close()
    print("Written to: " .. output_file)
  else
    print("Error: Could not write to " .. output_file)
  end
else
  print(toml)
end
