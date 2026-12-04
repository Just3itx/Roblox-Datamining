-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T07:11:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local InExperienceShopParent = InExperienceShop.Parent

local React = require(InExperienceShopParent.React)

local _AbuseVector = require(InExperienceShopParent.GenericAbuseReporting.AbuseVector)

local shopOverflowConstants = require(InExperienceShop.Components.Shared.shopOverflowConstants)

local FFlagEnableContentPersonalizationForExperienceShop = require(InExperienceShop.Flags.FFlagEnableContentPersonalizationForExperienceShop)

return {
    useShopReportOverflow = function(tbl1)
        local isOverflowMenuOpen, var2 = React.useState(false)

        local reportSession, var4 = React.useState(nil)

        local onOverflowActivated = React.useCallback(function()
            var2(function(arg1): boolean
                return not arg1
            end)
        end, {})

        local onOverflowMenuClosed = React.useCallback(function()
            var2(false)
        end, {})

        local onMenuItemActivated = React.useCallback(function(arg1)
            var2(false)

            if FFlagEnableContentPersonalizationForExperienceShop
                and tbl1.isContentPersonalizationEnabled
                and tostring(arg1) == shopOverflowConstants.CONTENT_PERSONALIZATION_MENU_ITEM_ID
            then
                local accountSettingsEntryPoints = require(InExperienceShopParent.AccountSettingsEntryPoints)
                accountSettingsEntryPoints.openAccountSettings(
                    accountSettingsEntryPoints.Page.PersonalizedRecommendations,
                    { surfaceKey = "InExperience_Shop_RecommendedItems" }
                )
            elseif tostring(arg1) == shopOverflowConstants.REPORT_MENU_ITEM_ID and tbl1.isReportingEnabled then
                var4(tbl1.buildReportSession())
            end
        end, { tbl1.isReportingEnabled, tbl1.buildReportSession, if FFlagEnableContentPersonalizationForExperienceShop then tbl1.isContentPersonalizationEnabled else nil })

        local onReportClose = React.useCallback(function()
            var4(nil)
        end, {})

        local tbl2 = {
            isOverflowMenuOpen = isOverflowMenuOpen,
            reportSession = reportSession,
            isReportingEnabled = tbl1.isReportingEnabled,
            onOverflowActivated = onOverflowActivated,
            onOverflowMenuClosed = onOverflowMenuClosed,
            onMenuItemActivated = onMenuItemActivated,
            onReportClose = onReportClose
        }
        if FFlagEnableContentPersonalizationForExperienceShop then
            tbl2.isContentPersonalizationEnabled = tbl1.isContentPersonalizationEnabled == true
        end
        return tbl2
    end
}
