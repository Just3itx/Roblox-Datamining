-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:06Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local React = require(BuildExperienceParent.React)
local AppPage = require(BuildExperienceParent.RobloxAppEnums).AppPage
local CompositionTags = require(BuildExperienceParent.AppComposition).CompositionTags
local Foundation = require(BuildExperienceParent.Foundation)
local SduiSharedUtilities = require(BuildExperienceParent.SduiSharedUtilities)

local BuildNavigationParams = require(BuildExperience.utils.BuildNavigationParams)
local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local fetchBuildInspirationPage = require(script.Parent.fetchBuildInspirationPage)
local createBuildInspirationPageTimer = require(script.Parent.createBuildInspirationPageTimer)
local useBuildInspirationPageScope = require(script.Parent.useBuildInspirationPageScope)

local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(tbl1) -- name: BuildInspirationTab
    local configKey = BuildInspirationConstants.ConfigKey
    local var1 = useTokens()
    local var2, var3 = React.useState(tbl1.isActive)

    useBuildInspirationPageScope(configKey, { onOpenChat = tbl1.onOpenChat, onOpenSeeMore = tbl1.onOpenSeeMore })

    React.useEffect(function()
        if tbl1.isActive and not var2 then
            var3(true)
        end
    end, { tbl1.isActive, var2 })

    local pageTimer = React.useMemo(function()
        if not var2 then
            return nil
        end
        return createBuildInspirationPageTimer(configKey, BuildInspirationConstants.SurfaceLoadTimeEventName, "mount")
    end, { configKey, var2 })

    React.useEffect(function()
        if pageTimer then
            fetchBuildInspirationPage(pageTimer)
        end
    end, { pageTimer })

    local refresh = React.useCallback(function()
        local buildInspirationPageTimer = createBuildInspirationPageTimer(configKey, BuildInspirationConstants.SurfaceLoadTimeEventName, "refresh")
        return fetchBuildInspirationPage(buildInspirationPageTimer, true):finally(buildInspirationPageTimer.logRefreshComplete)
    end, { configKey })

    if pageTimer == nil then
        return nil
    end

    return React.createElement(SduiPageEntryPoint, {
        appPage = AppPage.Build,
        routeName = BuildNavigationParams.BUILD_HOME_SCREEN,
        configKey = configKey,
        pageTimer = pageTimer,
        refresh = refresh,
        includeNavigationHeaderBar = false,
        feedTopMargin = var1.Gap.XLarge,
        layoutTag = CompositionTags.Layout.Detail,
        contentTag = CompositionTags.ContentRegion.Body,
        scrollPerformanceIntervalName = BuildInspirationConstants.ScrollPerformanceIntervalName
    })
end)
