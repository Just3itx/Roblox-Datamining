-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MemStorageService = game:GetService("MemStorageService")

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local _CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)

return {
    markUnsuccessfulJoin = function(arg1)
        MemStorageService:SetItem("CloudPlayUnsuccessfulJoin", arg1 or "true")
    end,
    consumeUnsuccessfulJoin = function()
        local item = MemStorageService:GetItem("CloudPlayUnsuccessfulJoin")
        if item == "" then
            return false, nil
        end
        MemStorageService:RemoveItem("CloudPlayUnsuccessfulJoin")
        return true, if item == "cloud" then "cloud" elseif item == "restyle" then "restyle" else nil
    end
}
