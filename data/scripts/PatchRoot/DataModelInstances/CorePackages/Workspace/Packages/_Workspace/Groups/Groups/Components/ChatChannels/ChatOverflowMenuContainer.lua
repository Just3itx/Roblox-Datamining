-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:43Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent

local React = require(GroupsParent.React)
local ChatOverflowMenuView = require(script.Parent.ChatOverflowMenuView)
local useChatOverflowMenuViewModel = require(script.Parent.useChatOverflowMenuViewModel)

local function ChatOverflowMenuContainer(arg1)
    local var1 = useChatOverflowMenuViewModel(arg1)
    return React.createElement(ChatOverflowMenuView, var1)
end

return ChatOverflowMenuContainer
