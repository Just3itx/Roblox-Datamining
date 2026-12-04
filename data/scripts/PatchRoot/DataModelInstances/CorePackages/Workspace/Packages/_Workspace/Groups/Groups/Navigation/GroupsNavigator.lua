-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:51:17Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Groups = script:FindFirstAncestor("Groups")
local GroupsParent = Groups.Parent

local _Navigation = require(GroupsParent.Navigation)
local React = require(GroupsParent.React)
local RoactNavigation = require(GroupsParent.RoactNavigation)
local FFlagEnableGroupSidebarSdui = require(GroupsParent.SharedFlags).FFlagEnableGroupSidebarSdui

local GroupOverviewPane = require(Groups.Components.GroupOverviewPane)
local GroupsPage = require(Groups.Components.GroupsPage)
local GroupsRoutes = require(script.Parent.GroupsRoutes)
local getGroupsTransitionConfig = require(script.Parent.getGroupsTransitionConfig)

local tbl1 = {
    [GroupsRoutes.GroupsPage] = {
        screen = function(_) -- name: renderGroupsPage
            return React.createElement(GroupsPage)
        end
    }
}

local tbl2 = {
    [GroupsRoutes.GroupOverviewPane] = {
        screen = function(tbl2) -- name: renderGroupOverviewPane
            return React.createElement(GroupOverviewPane, { navigation = tbl2.navigation })
        end,
        navigationOptions = { disableBackButton = false }
    }
}

local tbl3 = { tbl1, tbl2 }

local createRobloxStackNavigator = RoactNavigation.createRobloxStackNavigator
local tbl4 = {
    initialRouteName = GroupsRoutes.GroupsPage,
    keepVisitedScreensMounted = false,
    backBehavior = RoactNavigation.BackBehavior.History,
    transitionConfig = 0
}
if not FFlagEnableGroupSidebarSdui then
    getGroupsTransitionConfig = nil
end

tbl4.transitionConfig = getGroupsTransitionConfig
return createRobloxStackNavigator(tbl3, tbl4)
