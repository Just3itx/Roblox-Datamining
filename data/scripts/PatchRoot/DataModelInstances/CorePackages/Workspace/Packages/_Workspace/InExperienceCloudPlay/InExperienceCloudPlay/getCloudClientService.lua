-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local engineFeature = game:GetEngineFeature("CloudClientSessionApi")

local function getCloudClientService(arg1)
    if not engineFeature then
        return nil
    end
    return ((arg1 or game):GetService("CloudClientService"))
end

return getCloudClientService
