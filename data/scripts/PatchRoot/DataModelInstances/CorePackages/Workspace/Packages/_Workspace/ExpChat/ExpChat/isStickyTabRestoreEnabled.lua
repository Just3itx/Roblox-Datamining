-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:52:01Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExpChat = script:FindFirstAncestor("ExpChat")
local ExpChatParent = ExpChat.Parent

local FFlagExpChatStickyTabs = require(ExpChatParent.SharedFlags).FFlagExpChatStickyTabs
local FFlagExpChatStickyTabsIxpEnabled = require(ExpChat.Flags.FFlagExpChatStickyTabsIxpEnabled)

local function isStickyTabRestoreEnabled()
    return FFlagExpChatStickyTabs and FFlagExpChatStickyTabsIxpEnabled
end

return isStickyTabRestoreEnabled
