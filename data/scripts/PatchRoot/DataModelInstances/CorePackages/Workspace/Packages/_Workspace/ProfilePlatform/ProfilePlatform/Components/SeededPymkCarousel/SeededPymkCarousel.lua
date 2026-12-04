-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:01:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local ProfilePlatformParent = ProfilePlatform.Parent

local _AppCommonLib = require(ProfilePlatformParent.AppCommonLib)
local CollectionLayoutStoreProvider = require(ProfilePlatformParent.CollectionViews).CollectionLayoutStoreProvider
local React = require(ProfilePlatformParent.React)
local HorizontalPageMargin = require(ProfilePlatformParent.UIBlox).App.Container.HorizontalPageMargin

local SduiSharedUtilities = require(ProfilePlatformParent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useComponentConfig = SduiSharedUtilities.useComponentConfig

local Enums = require(ProfilePlatform.Common.Enums)
local SeededPymk = require(ProfilePlatform.Networking.SeededPymk)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)

return React.memo(function(arg1) -- name: SeededPymkCarousel
    local configKey = SeededPymk.getConfigKey(arg1.profileSessionId, arg1.seedUserId)
    local var1 = useComponentConfig(configKey)
    local container, ref = React.useState(nil)

    local names = useProfileJsonComponent(Enums.Components.UserProfileHeader).names
    local primaryName = if names then names.primaryName else nil

    React.useEffect(function()
        local profileSessionId = arg1.profileSessionId
        local seedUserId = arg1.seedUserId
        return function()
            SeededPymk.clearSeededPymkRow(profileSessionId, seedUserId)
        end
    end, { arg1.profileSessionId, arg1.seedUserId })

    local extraLocalProps = React.useMemo(function()
        return {
            analyticsSurface = arg1.analyticsSurface,
            onRecommendationsShown = arg1.onRecommendationsShown,
            seedUserDisplayName = primaryName,
            scrollViewPositionChangedSignal = arg1.scrollViewPositionChangedSignal
        }
    end, {
        arg1.analyticsSurface,
        arg1.onRecommendationsShown,
        primaryName,
        arg1.scrollViewPositionChangedSignal
    })

    if var1 == nil then
        return nil
    end

    return React.createElement(
        HorizontalPageMargin,
        {
            size = UDim2.new(1, 0, 0, 0),
            backgroundTransparency = 1,
            layoutOrder = arg1.layoutOrder,
            useAutomaticSizing = true
        },
        {
            Row = React.createElement("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ref = ref
            }, {
                CollectionLayoutStoreProvider = React.createElement(CollectionLayoutStoreProvider, {
                    container = container
                }, {
                    SduiFeatureEntryPoint = React.createElement(SduiFeatureEntryPoint, {
                        appPage = arg1.appPage,
                        configKey = configKey,
                        shouldDisplayLoading = false,
                        shouldDisplayError = false,
                        extraLocalProps = extraLocalProps
                    })
                })
            })
        }
    )
end)
