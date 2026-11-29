local json = require("cjson.safe")
local ports = { REDIS_PORT = true, REDIS_DATABASE = true }
local flags = { REDIS_SSL = true, REDIS_SSL_VERIFY = true }

local function scalar(name, default)
    local value = os.getenv(name)
    if not value or value == "" then
        value = default
    end

    if name == "JWT_PUBLIC_KEY" then
        assert(value ~= "", "JWT_PUBLIC_KEY is required")
        value = value:gsub("\\n", "\n")
    elseif ports[name] then
        assert(value:match("^%d+$"), name .. " must be an integer")
        return value
    elseif flags[name] then
        assert(value == "true" or value == "false", name .. " must be true or false")
        return value
    end

    return assert(json.encode(value))
end

local input = assert(io.open(arg[1], "r"))
local template = input:read("*a")
input:close()
local config = template:gsub("%${([A-Z_]+):?([^}]*)}", scalar)

local output = assert(io.open(arg[2], "w"))
assert(output:write(config))
output:close()
