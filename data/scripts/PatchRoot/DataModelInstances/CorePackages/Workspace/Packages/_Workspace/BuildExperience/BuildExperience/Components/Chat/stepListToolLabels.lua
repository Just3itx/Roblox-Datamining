-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:51Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")

local LocalizationStrings = require(BuildExperience.LocalizationStrings)

local tbl1 = {
    execute_luau = "Feature.Build.Label.ToolCodeRunning",
    manage_developer_product = "Feature.Build.Label.ToolDeveloperProductRunning",
    manage_game_pass = "Feature.Build.Label.ToolGamePassRunning",
    manage_subscription = "Feature.Build.Label.ToolSubscriptionRunning",
    manage_monetization = "Feature.Build.Label.ToolMonetizationRunning"
}

return {
    getRunningKey = function(str1: string?)
        local chatToolActivityLocalizationKey = LocalizationStrings.getChatToolActivityLocalizationKey(str1, "in_progress")
        return if chatToolActivityLocalizationKey == nil or str1 == nil then chatToolActivityLocalizationKey else tbl1[str1] or chatToolActivityLocalizationKey
    end
}
