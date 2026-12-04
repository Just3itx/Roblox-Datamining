-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T04:51:31Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local BuildExperienceParent = BuildExperience.Parent

local _Foundation = require(BuildExperienceParent.Foundation)
local Localization = require(BuildExperienceParent.Localization)
local React = require(BuildExperienceParent.React)

local createBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
local GetBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore)
local GetSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore)
local _createSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useBuildHomeTabsPageLayout = require(script.Parent.useBuildHomeTabsPageLayout)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceHomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)

local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)

local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB
local useLocalization = Localization.Hooks.useLocalization

local function useBuildHomeTabsViewModel(tbl1)
    local var1 = tbl1.tabStore or GetBuildHomeTabStore()
    local var2 = var1.useTab()
    local var3 = if FFlagBuildUpdatedSearchUXForGA then nil else (tbl1.searchQueryStore or GetSearchQueryStore()).useIsSearchActive()
    local var4 = useLocalization({
        games = LocalizationStrings.BUILD_HOME_TAB_GAMES,
        previews = LocalizationStrings.BUILD_HOME_TAB_PREVIEWS,
        inspiration = if FFlagBuildInspirationTab then LocalizationStrings.BUILD_HOME_TAB_INSPIRATION else nil
    })

    local tabs = React.useMemo(function()
        local tbl2 = {
            {
                id = BUILD_HOME_TAB.Games,
                text = var4.games
            },
            {
                id = BUILD_HOME_TAB.Previews,
                text = var4.previews
            }
        }

        if FFlagBuildInspirationTab then
            table.insert(tbl2, { id = BUILD_HOME_TAB.Inspiration, text = var4.inspiration })
        end
        return tbl2
    end, { var4.games, var4.previews, var4.inspiration })

    local onTabActivated = React.useCallback(function(arg1)
        if arg1 ~= BUILD_HOME_TAB.Games and arg1 ~= BUILD_HOME_TAB.Previews and arg1 ~= BUILD_HOME_TAB.Inspiration
            or arg1 == BUILD_HOME_TAB.Inspiration and not FFlagBuildInspirationTab
        then
            return
        end

        if FFlagBuildExperienceHomeTelemetry then
            sendBuildExperienceEvent("TAB_CLICK", {}, { tab = tostring(arg1), context = "build_home" })
        end

        var1.setTab(arg1)
    end, { var1 })

    local var7 = if FFlagBuildUpdatedSearchUXForGA then nil else not var3

    if not (FFlagBuildUpdatedSearchUXForGA or var7) then
        var2 = BUILD_HOME_TAB.Games
    end

    local var8 = useBuildHomeTabsPageLayout(
        {
            tabs = tabs,
            activeTab = var2,
            showTabs = if FFlagBuildUpdatedSearchUXForGA then nil else var7
        }
    )
    if FFlagBuildExperienceHomeTelemetry then
        local bool1 = if FFlagBuildUpdatedSearchUXForGA then tbl1.isFocused ~= false else var7 and tbl1.isFocused ~= false

        React.useEffect(function()
            if not bool1 then
                return
            end
            sendBuildExperienceEvent("TAB_IMPRESSION", {}, { tab = var2, context = "build_home" })
        end, { var2, bool1 })
    end

    local tbl2 = {
        showTabs = 0,
        activeTab = 0,
        tabs = 0,
        onTabActivated = 0,
        pageOffset = 0,
        tabOrder = 0
    }

    if FFlagBuildUpdatedSearchUXForGA then
        var7 = nil
    end

    tbl2.showTabs = var7
    tbl2.activeTab = var2
    tbl2.tabs = tabs
    tbl2.onTabActivated = onTabActivated
    tbl2.pageOffset = var8.pageOffset
    tbl2.tabOrder = var8.tabOrder
    return tbl2
end

return useBuildHomeTabsViewModel
