-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:02:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceAnalyticsParent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent

local BundleTypeIdStrings = require(AvatarExperienceAnalyticsParent.AvatarExperienceModel).Constants.BundleTypeIdStrings
local UnifiedEventEnums = require(AvatarExperienceAnalyticsParent.UnifiedEventEnums)

local function getMarketplaceUnifiedBundleType(str1: string?)
    if str1 == nil then
        return nil
    end

    local toMarketplaceBundleType = UnifiedEventEnums.toMarketplaceBundleType
    local var1 = tonumber(str1) or tonumber(BundleTypeIdStrings[str1])
    return toMarketplaceBundleType(var1)
end

return getMarketplaceUnifiedBundleType
