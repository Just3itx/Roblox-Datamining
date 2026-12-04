-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:42:07Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Groups = script:FindFirstAncestor("Groups")
local GroupsParent = Groups.Parent
local React = require(GroupsParent.React)
local GroupSidebarContext = require(script.Parent.GroupSidebarContext)
local createGroupSidebarState = require(Groups.Stores.createGroupSidebarState)
local FFlagEnableGroupSidebarSdui = require(GroupsParent.SharedFlags).FFlagEnableGroupSidebarSdui

local function GroupSidebarProvider(tbl1)
    local resetKey = if FFlagEnableGroupSidebarSdui then tbl1.resetKey else nil

    local value = React.useMemo(function()
        return createGroupSidebarState(tbl1.initialGroupId, tbl1.initialExpanded, tbl1.revealGroupId)
    end, {
        resetKey,
        tbl1.initialGroupId,
        tbl1.initialExpanded,
        tbl1.revealGroupId
    })

    React.useEffect(function()
        return value.dispose
    end, { value })
    return React.createElement(GroupSidebarContext.Provider, { value = value }, tbl1.children)
end

return GroupSidebarProvider
