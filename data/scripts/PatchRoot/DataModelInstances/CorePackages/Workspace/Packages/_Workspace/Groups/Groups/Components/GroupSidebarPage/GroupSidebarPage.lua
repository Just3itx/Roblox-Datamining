-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:42:01Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent
local React = require(GroupsParent.React)
local GroupSidebarPageView = require(script.Parent.GroupSidebarPageView)
local useGroupSidebarPageViewModel = require(script.Parent.useGroupSidebarPageViewModel)

local function GroupSidebarPage()
    local var1 = useGroupSidebarPageViewModel()
    return React.createElement(GroupSidebarPageView, var1)
end

return GroupSidebarPage
