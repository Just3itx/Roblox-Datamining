-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:01:39Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialExperimentsParent = script:FindFirstAncestor("SocialExperiments").Parent

local ExperimentCacheManager = require(SocialExperimentsParent.ExperimentCacheManager).ExperimentCacheManager

local str1 = game:DefineFastString(
    "ExpChatOpenChatWindowHasChatAccessExperimentLayer",
    "User.Communication.OpenChatWindow.HasChatAccess.UserId"
)

local bool1 = false

return {
    logExposure = function()
        if bool1 then
            return
        end

        bool1 = true

        pcall(function()
            ExperimentCacheManager.default:logLayerExposure(str1)
        end)
    end
}
