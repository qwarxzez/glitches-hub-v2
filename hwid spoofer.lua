local fakeHWID = "yoo_spoofed_here"

local hwidFunctions = {
    "gethwid", "getexecutorhwid", "get_hwid", "GetHWID", "syn_get_hwid", "krnl_gethwid"
}

local function fakeGetHWID(...)
    return fakeHWID
end

for _, funcName in ipairs(hwidFunctions) do
    if getgenv()[funcName] then
        local success = pcall(function()
            if hookfunction then
                hookfunction(getgenv()[funcName], fakeGetHWID)
            else
                getgenv()[funcName] = fakeGetHWID
            end
        end)
        if success then print("[Spoofer] successfully swapped func:", funcName) end
    end
end

local success, clientId = pcall(function()
    return game:GetService("RbxAnalyticsService"):GetClientId()
end)

if success and clientId then
    local mt = getrawmetatable and getrawmetatable(game)
    if mt and setreadonly then
        setreadonly(mt, false)
        local oldNameCall = mt.__namecall
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            if method == "GetClientId" and self == game:GetService("RbxAnalyticsService") then
                return fakeHWID
            end
            return oldNameCall(self, ...)
        end)
        setreadonly(mt, true)
    end
end
