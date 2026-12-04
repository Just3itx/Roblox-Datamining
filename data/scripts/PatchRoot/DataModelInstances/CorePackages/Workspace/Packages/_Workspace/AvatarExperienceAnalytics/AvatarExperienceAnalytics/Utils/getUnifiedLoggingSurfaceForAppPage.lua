-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:11:25Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceAnalyticsParent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent

local AvatarExperienceNavigation = require(AvatarExperienceAnalyticsParent.AvatarExperienceNavigation)
local _RobloxAppEnums = require(AvatarExperienceAnalyticsParent.RobloxAppEnums)
local _UnifiedEventEnums = require(AvatarExperienceAnalyticsParent.UnifiedEventEnums)
local AvatarScreenProperties = AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties

local function getUnifiedLoggingSurfaceForAppPage(arg1)
    if typeof(arg1) ~= "string" or arg1 == "" then
        return nil
    end
    local var1 = AvatarScreenProperties[arg1]
    return if var1 and var1.analyticsData then var1.analyticsData.unifiedLoggingSurface else nil
end

return getUnifiedLoggingSurfaceForAppPage
