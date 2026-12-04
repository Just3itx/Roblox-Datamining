-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T08:11:28Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ProfilePlatformParent = script:FindFirstAncestor("ProfilePlatform").Parent
local NavigationRodux = require(ProfilePlatformParent.NavigationRodux)
local RoactNavigation = require(ProfilePlatformParent.RoactNavigation)
local AppPage = require(ProfilePlatformParent.RobloxAppEnums).AppPage
local FFlagSignalsNavP2NavigationPrimitives = require(ProfilePlatformParent.SharedFlags).FFlagSignalsNavP2NavigationPrimitives
local NavigationCommands = if FFlagSignalsNavP2NavigationPrimitives then require(ProfilePlatformParent.RobloxAppNavigation).NavigationCommands else nil

local function homeAction()
    local tempRnSwitchNavigatorName = NavigationRodux.Constants.TempRnSwitchNavigatorName
    return RoactNavigation.Actions.navigate({
        routeName = tempRnSwitchNavigatorName,
        key = tempRnSwitchNavigatorName,
        action = RoactNavigation.Actions.navigate({ routeName = AppPage.Home, key = AppPage.Home })
    })
end

local function navigateToGroupPage(arg1, callback: (...any) -> (...any))
    if FFlagSignalsNavP2NavigationPrimitives then
        NavigationCommands.resetStack(
            {
                {
                    routeName = AppPage.Home,
                    key = AppPage.Home
                },
                NavigationCommands.fromLegacyPage(arg1)
            },
            {
                wrapAction = function(_, arg2)
                    if arg2.routeName == AppPage.Home then
                        return (homeAction())
                    end

                    return nil
                end
            }
        )

        return
    end

    callback(NavigationRodux.Thunks.RNAdapterThunk.new("NavigateToCommunityPage", function(arg2, callback2)
        if arg2:getState().Navigation.lockNavigationActions then
            return
        end
        local params = {
            detail = arg1.detail,
            extraProps = arg1.extraProps
        }
        arg2:dispatch(NavigationRodux.Thunks.SetNavigationLocked(true))
        callback2(
            RoactNavigation.StackActions.reset({
                index = 2,
                actions = { homeAction(), RoactNavigation.Actions.navigate({ routeName = AppPage.Groups, params = params }) }
            })
        )
    end))
end

return navigateToGroupPage
