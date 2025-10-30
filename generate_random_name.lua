-- Script to generate a random filename and save the Lua table with metatable to that file
math.randomseed(os.time()) -- Initialize random seed

-- Function to generate a random string
local function randomString(length)
    local result = {}
    for i = 1, length do
        -- Generate a random character (a-z, A-Z, 0-9)
        local rand = math.random(1, 62)
        if rand <= 26 then
            result[i] = string.char(96 + rand) -- a-z
        elseif rand <= 52 then
            result[i] = string.char(38 + rand) -- A-Z
        else
            result[i] = string.char(rand - 4) -- 0-9
        end
    end
    return table.concat(result)
end

-- Generate a random filename with .lua extension
local randomName = randomString(10) .. ".lua"

-- Read the content from the original file
local inputFile = io.open("lua_table_with_metatable.lua", "r")
if inputFile then
    local content = inputFile:read("*all")
    inputFile:close()

    -- Write the content to the new file with random name
    local outputFile = io.open(randomName, "w")
    if outputFile then
        outputFile:write(content)
        outputFile:close()
        print("File saved with random name: " .. randomName)
    else
        print("Error: Could not create the file with random name")
    end
else
    print("Error: Could not read the original file")
end