-- Create a Lua table with methods and metatable functionality
local myTable = {}
myTable.data = {}

-- Define methods for the table
function myTable:add(value)
    table.insert(self.data, value)
    print("Added: " .. tostring(value))
end

function myTable:remove()
    if #self.data > 0 then
        local removed = table.remove(self.data)
        print("Removed: " .. tostring(removed))
        return removed
    else
        print("Table is empty!")
        return nil
    end
end

function myTable:size()
    return #self.data
end

function myTable:print()
    print("Table contents: " .. table.concat(self.data, ", "))
end

-- Store reference to table.concat to use in __tostring
local table_concat = table.concat

-- Create a metatable with custom behavior
local mt = {}

-- Define __index metamethod to handle method calls
mt.__index = function(table, key)
    if myTable[key] then
        return myTable[key]
    else
        print("Method or property '" .. tostring(key) .. "' does not exist")
        return nil
    end
end

-- Define __tostring metamethod to customize how the table is printed
mt.__tostring = function(table)
    return "Custom Table with " .. table:size() .. " elements: [" .. table_concat(table.data, ", ") .. "]"
end

-- Define __add metamethod to allow adding two tables
mt.__add = function(table1, table2)
    local newTable = {}
    setmetatable(newTable, mt)
    newTable.data = {}
    
    -- Combine data from both tables
    for _, v in ipairs(table1.data) do
        table.insert(newTable.data, v)
    end
    for _, v in ipairs(table2.data) do
        table.insert(newTable.data, v)
    end
    
    return newTable
end

-- Define __len metamethod to customize the length operator
mt.__len = function(table)
    return table:size()
end

-- Create an instance of our table and set the metatable
local instance = {}
instance.data = {}
setmetatable(instance, mt)

-- Example usage
print("Creating a table with metatable functionality...")
instance:add("Hello")
instance:add("World")
instance:add(42)
instance:print()
print("Size: " .. instance:size())
print("String representation: " .. tostring(instance))
print("Length: " .. #instance)

-- Test removing an element
instance:remove()
instance:print()

-- Create another instance to test addition
local instance2 = {}
instance2.data = {"Lua", "Metatable"}
setmetatable(instance2, mt)

-- Test adding two tables together
local combined = instance + instance2
print("Combined table: " .. tostring(combined))

return instance