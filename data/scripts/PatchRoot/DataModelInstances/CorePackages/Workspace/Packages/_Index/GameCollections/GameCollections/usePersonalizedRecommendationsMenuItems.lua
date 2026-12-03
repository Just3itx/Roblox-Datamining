-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T22:51:40Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GameCollectionsParent = script:FindFirstAncestor("GameCollections").Parent

local React = require(GameCollectionsParent.React)
local Foundation = require(GameCollectionsParent.Foundation)
local useLocalization = require(GameCollectionsParent.Localization).Hooks.useLocalization

local IconName = Foundation.Enums.IconName

local function usePersonalizedRecommendationsMenuItems(surfaceKey: string?)
    local var1 = useLocalization({ label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations" })

    return React.useMemo(function(): {{icon: any, id: string, onActivated: () -> (), text: any}}?
        return if surfaceKey == nil then nil else {{
            id = "personalizedRecommendations",
            icon = IconName.Gear,
            text = var1.label,
            onActivated = function()
                local accountSettingsEntryPoints = require(GameCollectionsParent.AccountSettingsEntryPoints)
                accountSettingsEntryPoints.openAccountSettings(
                    accountSettingsEntryPoints.Page.PersonalizedRecommendations,
                    { surfaceKey = surfaceKey }
                )
            end
        }}
    end, { surfaceKey, var1.label })
end

return usePersonalizedRecommendationsMenuItems
