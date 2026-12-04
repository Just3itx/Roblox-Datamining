-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:01:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local UserSearchParent = script:FindFirstAncestor("UserSearch").Parent

local React = require(UserSearchParent.React)
local CollectionHeader = require(UserSearchParent.CollectionViews).CollectionHeader

local View = require(UserSearchParent.Foundation).View

local useGetPersonalizationSettingItem = require(UserSearchParent.SocialCommon).Hooks.useGetPersonalizationSettingItem

local function openPersonalizationSettings(surfaceKey: string)
    local accountSettingsEntryPoints = require(UserSearchParent.AccountSettingsEntryPoints)
    accountSettingsEntryPoints.openAccountSettings(
        accountSettingsEntryPoints.Page.PersonalizedRecommendations,
        { surfaceKey = surfaceKey }
    )
end

local function UserSearchResultsHeader(tbl1)
    local var1 = useGetPersonalizationSettingItem(
        {
            surfaceKey = tbl1.personalizationSettingsSurfaceKey or "",
            openPersonalizationSettings = openPersonalizationSettings
        }
    )

    local menuItems = React.useMemo(function(): {any}?
        return if var1 then { var1 } else nil
    end, { var1 })

    if not menuItems then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y",
            LayoutOrder = tbl1.layoutOrder
        },
        {
            Header = React.createElement(CollectionHeader, { title = tbl1.title, menuItems = menuItems })
        }
    )
end

return UserSearchResultsHeader
