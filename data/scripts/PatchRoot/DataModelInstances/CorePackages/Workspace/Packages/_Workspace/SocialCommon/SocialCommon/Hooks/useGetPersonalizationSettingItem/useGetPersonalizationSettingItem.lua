-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T10:01:30Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialCommon = script:FindFirstAncestor("SocialCommon")
local SocialCommonParent = SocialCommon.Parent

local React = require(SocialCommonParent.React)
local useLocalization = require(SocialCommonParent.Localization).Hooks.useLocalization
local useAppPolicy = require(SocialCommonParent.UniversalAppPolicy).useAppPolicy

local IconName = require(SocialCommonParent.Foundation).Enums.IconName

local SocialPersonalizationSurfaceKeys = require(SocialCommon.Enums.SocialPersonalizationSurfaceKeys)

local Gear = IconName.Gear

local tbl1 = {}
tbl1[SocialPersonalizationSurfaceKeys.Friends_AddFriends_PeopleYouMayKnow] = function(arg1)
    return arg1.getShowInContextPersonalizedRecommendationsFriendsAddFriendsPeopleYouMayKnow()
end

tbl1[SocialPersonalizationSurfaceKeys.Friends_AddFriends_Search] = function(arg1)
    return arg1.getShowInContextPersonalizedRecommendationsFriendsAddFriendsSearch()
end

tbl1[SocialPersonalizationSurfaceKeys.Search_Omnisearch_People] = function(arg1)
    return arg1.getShowInContextPersonalizedRecommendationsSearchOmnisearchPeople()
end

local function useGetPersonalizationSettingItem(tbl2)
    local surfaceKey = tbl2.surfaceKey
    local openPersonalizationSettings = tbl2.openPersonalizationSettings

    local var1 = useAppPolicy(function(arg1)
        if not arg1.getShowInContextPersonalizedRecommendationsSettings() then
            return false
        end
        local var1 = tbl1[surfaceKey]
        if var1 then
            return (var1(arg1))
        end

        return false
    end)

    local personalizationSettingsLabel = useLocalization({ personalizationSettingsLabel = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations" }).personalizationSettingsLabel

    return React.useMemo(function(): {icon: any, id: string, onActivated: () -> (), text: any}?
        return if var1 then {
            id = "personalizationSettings",
            icon = Gear,
            text = personalizationSettingsLabel,
            onActivated = function()
                openPersonalizationSettings(surfaceKey)
            end
        } else nil
    end, {
        var1,
        personalizationSettingsLabel,
        surfaceKey,
        openPersonalizationSettings
    })
end
return useGetPersonalizationSettingItem
