-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:19Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Groups = script:FindFirstAncestor("Groups")
local GroupsParent = Groups.Parent

local React = require(GroupsParent.React)

local GroupsPage = require(Groups.Components.GroupsPage)
local FFlagEnableGroupOverviewPane = require(GroupsParent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = require(GroupsParent.SharedFlags).FFlagEnableGroupSidebarSdui

local var1 = nil
local var2 = nil
local GroupsNavigator = if FFlagEnableGroupOverviewPane then require(script.Parent.GroupsNavigator) else nil
local GroupsRoutes = if FFlagEnableGroupOverviewPane then require(script.Parent.GroupsRoutes) else nil
local useIsCompactTouch = if FFlagEnableGroupOverviewPane then require(Groups.Hooks.useIsCompactTouch) else nil
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local initializeGroupsAnalytics = require(Groups.Analytics.initializeGroupsAnalytics)
local GroupsAnalyticsContext = require(Groups.Analytics.GroupsAnalyticsContext)

local function GroupsWithContext(arg1)
    local var3 = useGroupsWrapperContext()
    if FFlagEnableGroupSidebarSdui then
        var1 = var1 or require(Groups.Contexts.GroupSidebarProvider)
        var2 = var2 or require(Groups.Common.getGroupSduiPageConfig).isValidGroupId
    end
    if FFlagEnableGroupOverviewPane then
        local var4 = useIsCompactTouch()
        local var5 = React.useRef(nil)
        React.useEffect(function()
            if var3.groupId == nil then
                var5.current = nil
                return
            end

            if var3.expandedBranch or not arg1.navigation or not var4 or var5.current == var3.groupId then
                return
            end

            var5.current = var3.groupId
            arg1.navigation.navigate(
                GroupsRoutes.GroupOverviewPane,
                {
                    groupId = var3.groupId,
                    source = var3.groupOverviewPaneSource
                }
            )
        end, {
            var3.groupId,
            var3.groupOverviewPaneSource,
            var3.expandedBranch,
            arg1.navigation,
            var4
        })
    end

    local value = React.useMemo(function()
        local var4 = initializeGroupsAnalytics()
        var4.updateInfoForAllEvents({ userId = var3.userId })

        return var4
    end, { var3.userId })

    local initialExpanded = if FFlagEnableGroupSidebarSdui then React.useMemo(function()
        if not var2(var3.groupId) then
            return nil
        end
        local tbl1 = {
            [`group:{var3.groupId}`] = true
        }

        if var3.expandedBranch == "posts" then
            tbl1[`forums:{var3.groupId}`] = true
        end
        return tbl1
    end, { var3.expandedBranch, var3.groupId }) else nil

    local var6 = FFlagEnableGroupOverviewPane and {
        GroupsContent = React.createElement(GroupsNavigator, arg1)
    }
        or {
            GroupsPage = React.createElement(GroupsPage, arg1)
        }

    local createElement = React.createElement
    local provider = GroupsAnalyticsContext.Provider
    local tbl1 = { value = value }

    if FFlagEnableGroupSidebarSdui then
        var6 = React.createElement(var1, {
            resetKey = `{var3.userId}:{var3.groupId or "primary"}:{var3.expandedBranch or ""}`,
            initialGroupId = if var3.expandedBranch then nil else var3.groupId,
            initialExpanded = initialExpanded,
            revealGroupId = var3.groupId
        }, var6)
    end

    return createElement(provider, tbl1, var6)
end

if not FFlagEnableGroupOverviewPane then
    return GroupsWithContext
end

local var3 = React.PureComponent:extend("GroupsNavigatorWithProviders")

function var3.render(arg1)
    return React.createElement(GroupsWithContext, arg1.props)
end

var3.router = GroupsNavigator.router

return var3
