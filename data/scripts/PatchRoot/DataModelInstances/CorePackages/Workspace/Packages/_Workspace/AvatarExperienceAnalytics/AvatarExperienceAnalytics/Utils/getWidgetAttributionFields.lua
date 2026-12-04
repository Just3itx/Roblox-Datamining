-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:11:28Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local AvatarExperienceAnalyticsParent = AvatarExperienceAnalytics.Parent

local _AvatarExperienceCommon = require(AvatarExperienceAnalyticsParent.AvatarExperienceCommon)
local _UnifiedEventTypes = require(AvatarExperienceAnalytics.Generated.UnifiedEventTypes)

local function getWidgetAttributionFields(arg1): {requestId: number, uiTreatmentType: number, widgetId: any, widgetItemIds: number, widgetType: any}?
    if arg1 == nil or arg1.widgetType == nil then
        return nil
    end
    return {
        widgetId = arg1.widgetId,
        widgetType = arg1.widgetType,
        widgetItemIds = if arg1.widgetItemIds then table.concat(arg1.widgetItemIds, ",") else nil,
        requestId = arg1.requestId,
        uiTreatmentType = arg1.uiTreatmentType
    }
end

return getWidgetAttributionFields
