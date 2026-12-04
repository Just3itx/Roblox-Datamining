-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:51:43Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExpChat = script:FindFirstAncestor("ExpChat")

local isStickyTabRestoreEnabled = require(ExpChat.isStickyTabRestoreEnabled)

local function canReplaceUserSelectedTab(bool1: boolean?): boolean
    return not (isStickyTabRestoreEnabled() and bool1)
end

return canReplaceUserSelectedTab
