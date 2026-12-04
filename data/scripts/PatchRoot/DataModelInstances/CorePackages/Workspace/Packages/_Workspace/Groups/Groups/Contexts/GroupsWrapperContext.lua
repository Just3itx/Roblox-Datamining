-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:42:08Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent
local React = require(GroupsParent.React)
local _Signals = require(GroupsParent.Signals)

return React.createContext({
    navigateTo = {
        previousView = nil,
        webView = function() end,
        groupDetails = function() end,
        seeAllGroups = function() end,
        createGroup = function() end
    },
    userId = "",
    groupId = nil,
    groupOverviewPaneSource = nil
})
