-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:02:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperienceParent = script:FindFirstAncestor("BuildExperience").Parent

local React = require(BuildExperienceParent.React)
local AppPage = require(BuildExperienceParent.RobloxAppEnums).AppPage
local CompositionTags = require(BuildExperienceParent.AppComposition).CompositionTags
local SduiSharedUtilities = require(BuildExperienceParent.SduiSharedUtilities)

local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local createBuildInspirationPageTimer = require(script.Parent.createBuildInspirationPageTimer)
local fetchBuildInspirationSeeMorePage = require(script.Parent.fetchBuildInspirationSeeMorePage)
local getBuildInspirationSeeMorePageKey = require(script.Parent.getBuildInspirationSeeMorePageKey)
local useBuildInspirationPageScope = require(script.Parent.useBuildInspirationPageScope)

local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint

return React.memo(function(tbl1) -- name: BuildInspirationSeeMorePage
    local sort = tbl1.sort
    local configKey = getBuildInspirationSeeMorePageKey(sort)

    useBuildInspirationPageScope(configKey, { onOpenChat = tbl1.onOpenChat })

    local pageTimer = React.useMemo(function()
        return createBuildInspirationPageTimer(configKey, BuildInspirationConstants.SeeMoreSurfaceLoadTimeEventName, "mount")
    end, { configKey })

    React.useEffect(function()
        fetchBuildInspirationSeeMorePage(sort, pageTimer)
    end, { sort, pageTimer })

    local refresh = React.useCallback(function()
        local buildInspirationPageTimer = createBuildInspirationPageTimer(configKey, BuildInspirationConstants.SeeMoreSurfaceLoadTimeEventName, "refresh")

        return fetchBuildInspirationSeeMorePage(sort, buildInspirationPageTimer, true):finally(
            buildInspirationPageTimer.logRefreshComplete
        )
    end, { configKey, sort })

    return React.createElement(SduiPageEntryPoint, {
        appPage = AppPage.Build,
        routeName = BuildInspirationConstants.SeeMoreScreen,
        configKey = configKey,
        pageTimer = pageTimer,
        refresh = refresh,
        includeNavigationHeaderBar = true,
        onCloseActivated = tbl1.onClose,
        layoutTag = CompositionTags.Layout.Detail,
        contentTag = CompositionTags.ContentRegion.Body,
        scrollPerformanceIntervalName = BuildInspirationConstants.SeeMoreScrollPerformanceIntervalName
    })
end)
