-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:31:49Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ServerTriggeredModalsParent = script:FindFirstAncestor("ServerTriggeredModals").Parent

local SystemInfoProtocol = require(ServerTriggeredModalsParent.SystemInfoProtocol).SystemInfoProtocol

local tbl1 = {
    [Enum.Platform.IOS] = "iOS",
    [Enum.Platform.Android] = "Android"
}

local function getOsInfo()
    local osName = tbl1[game:GetService("UserInputService"):GetPlatform()]
    if osName == nil then
        return nil
    end

    local success, result = pcall(function()
        return SystemInfoProtocol.default:getSystemInfo({ SystemInfoProtocol.InfoNames.SYSTEM_VERSION })
    end)
    if not success or typeof(result) ~= "table" then
        return nil
    end

    local systemVersion = result.systemVersion
    local osMajorVersion = if typeof(systemVersion) == "string" then string.match(systemVersion, "^%s*(%d+)") else nil
    return if osMajorVersion == nil then nil else {
        osName = osName,
        osMajorVersion = osMajorVersion
    }
end

return getOsInfo
