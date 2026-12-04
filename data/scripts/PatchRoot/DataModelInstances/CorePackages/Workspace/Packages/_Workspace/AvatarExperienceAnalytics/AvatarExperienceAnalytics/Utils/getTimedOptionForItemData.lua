-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:11:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceAnalyticsParent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent

local _AvatarExperienceModel = require(AvatarExperienceAnalyticsParent.AvatarExperienceModel)
local _UnifiedEventEnums = require(AvatarExperienceAnalyticsParent.UnifiedEventEnums)
local UnifiedEventLogEnums = require(script.Parent.Parent.UnifiedEventLogEnums)

local tbl1 = {
    [0] = UnifiedEventLogEnums.MarketplaceTimedOption.PERMANENT,
    [3] = UnifiedEventLogEnums.MarketplaceTimedOption.DAYS_3,
    [7] = UnifiedEventLogEnums.MarketplaceTimedOption.DAYS_7,
    [14] = UnifiedEventLogEnums.MarketplaceTimedOption.DAYS_14
}

function getTimedOptionForItemData(tbl2)
    if not (tbl2 and tbl2.timedOptions) then
        return UnifiedEventLogEnums.MarketplaceTimedOption.PERMANENT
    end

    for _, timedOption in tbl2.timedOptions do
        if timedOption.selected then
            return tbl1[timedOption.days]
        end
    end

    return UnifiedEventLogEnums.MarketplaceTimedOption.PERMANENT
end

return getTimedOptionForItemData
