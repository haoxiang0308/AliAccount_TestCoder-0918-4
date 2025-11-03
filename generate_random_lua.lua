#!/usr/bin/env lua

-- Function to generate a random string of specified length
local function random_string(length)
    local result = {}
    for i = 1, length do
        result[i] = string.char(math.random(97, 122)) -- ASCII 'a' to 'z'
    end
    return table.concat(result)
end

-- Function to add two numbers
local function add(a, b)
    return a + b
end

-- Generate a random filename with .lua extension
local random_name = random_string(10) .. ".lua"

-- Write the add function to the randomly named file
local file = io.open(random_name, "w")
if file then
    file:write("-- Function to add two numbers\n")
    file:write("function add(a, b)\n")
    file:write("    return a + b\n")
    file:write("end\n\n")
    file:write("-- Example usage\n")
    file:write('print("5 + 3 = " .. add(5, 3))\n')
    file:close()
    
    print("Lua script with add function saved to: " .. random_name)
else
    print("Error: Could not create file " .. random_name)
end