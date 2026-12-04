-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:02:18Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceAnalyticsParent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent

local UnifiedEventEnums = require(AvatarExperienceAnalyticsParent.UnifiedEventEnums)

local function getMarketplaceUnifiedAssetType(arg1)
    if arg1 == nil then
        return nil
    end

    return UnifiedEventEnums.toAssetType(tonumber(arg1))
end

return getMarketplaceUnifiedAssetType
