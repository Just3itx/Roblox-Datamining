-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:36Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent
local _Signals = require(GroupsParent.Signals)
local SduiSharedUtilities = require(GroupsParent.SduiSharedUtilities)

local function getSidebarEntryIdentifier(str1: string, arg1): string?
    local sduiApiStore = SduiSharedUtilities.getSduiApiStore()

    return if sduiApiStore.getRootConfig(str1, arg1, `{str1}_groupSidebar`) == nil
        and sduiApiStore.getRootConfig(str1, arg1, str1) ~= nil then nil else "groupSidebar"
end

return getSidebarEntryIdentifier
