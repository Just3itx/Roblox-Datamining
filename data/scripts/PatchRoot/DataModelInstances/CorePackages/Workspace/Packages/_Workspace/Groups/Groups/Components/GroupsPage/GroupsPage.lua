-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:42:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 0
-- Luacid: preserve fresh closures and hash-only table allocation when recompiling.
local Groups = script:FindFirstAncestor("Groups")
local GroupsParent = Groups.Parent

local React = require(GroupsParent.React)
local useEffectOnce = require(GroupsParent.RoactUtils).Hooks.useEffectOnce

local FFlagEnableGroupOverviewPane = require(GroupsParent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = require(GroupsParent.SharedFlags).FFlagEnableGroupSidebarSdui

local var1 = nil
local useIsCompactTouch = if FFlagEnableGroupOverviewPane then require(Groups.Hooks.useIsCompactTouch) else nil
local Foundation = require(GroupsParent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local FullscreenPageWithSafeArea = require(GroupsParent.AppBlox).FullscreenPageWithSafeArea
local GroupOverviewPane = if FFlagEnableGroupOverviewPane then require(Groups.Components.GroupOverviewPane) else nil
local GroupsList = require(Groups.Components.GroupsList)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useGroupsListData = require(Groups.Hooks).useGroupsListData

local useGroupsAnalytics = require(Groups.Hooks.useGroupsAnalytics)
local EventNames = require(Groups.Analytics.EventNames)

local function GroupsPage(_)
    if FFlagEnableGroupSidebarSdui then
        var1 = var1 or require(Groups.Components.GroupSidebarPage)
        return React.createElement(var1)
    end
    local var2 = useGroupsWrapperContext()
    local var3 = useTokens()
    local var4 = useGroupsListData(var2.userId)
    local var5 = useGroupsAnalytics()
    local var6 = if FFlagEnableGroupOverviewPane then useIsCompactTouch() else false

    useEffectOnce(function()
        var5.fireAnalyticsEvent(EventNames.GroupsListPageExposure)
    end, not (var4.isLoading or var4.loadFailure))

    local element = React.createElement(GroupsList, {
        layoutOrder = 1,
        groupsList = var4.groupsList,
        canCreateGroup = var4.canCreateGroup,
        isLoading = var4.isLoading,
        loadFailure = var4.loadFailure
    })
    local element2

    if FFlagEnableGroupOverviewPane and not var6 then
        element2 = React.createElement(View, {
            testId = "GroupsPage.DesktopLayout",
            tag = "row size-full-full"
        }, {
            Sidebar = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(0, 327, 1, 0),
                    tag = "col padding-xlarge",
                    testId = "GroupsPage.Sidebar"
                },
                { GroupsList = element }
            ),
            Divider = React.createElement(View, {
                LayoutOrder = 2,
                Size = UDim2.new(0, 1, 1, 0),
                backgroundStyle = var3.Color.Surface.Surface_300,
                testId = "GroupsPage.Divider"
            }),
            MainPage = React.createElement(
                View,
                { LayoutOrder = 3, tag = "fill size-0-full clip", testId = "GroupsPage.Overview" },
                {
                    GroupOverviewPane = React.createElement(GroupOverviewPane, { groupId = var2.groupId, source = var2.groupOverviewPaneSource })
                }
            )
        })
    else
        element2 = React.createElement(
            View,
            {
                tag = "col size-full-full padding-x-xlarge padding-y-xxlarge",
                testId = "GroupsPage.SinglePane"
            },
            { Content = element }
        )
    end

    return React.createElement(FullscreenPageWithSafeArea, {
        includeStatusBar = true,
        BackgroundColor3 = var3.Color.Surface.Surface_0.Color3,
        BackgroundTransparency = var3.Color.Surface.Surface_0.Transparency
    }, { GroupsPageContent = element2 })
end

return GroupsPage
