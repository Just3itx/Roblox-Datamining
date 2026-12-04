-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:47Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent

local React = require(GroupsParent.React)
local ChatParticipantView = require(script.Parent.ChatParticipantView)
local useChatParticipantViewModel = require(script.Parent.useChatParticipantViewModel)

local function ChatParticipantContainer(arg1)
    local var1 = useChatParticipantViewModel(arg1)
    return React.createElement(ChatParticipantView, var1)
end

return ChatParticipantContainer
