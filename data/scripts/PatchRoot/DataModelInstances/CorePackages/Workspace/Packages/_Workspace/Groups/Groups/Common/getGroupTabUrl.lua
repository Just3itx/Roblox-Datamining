-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:35Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent
local UrlBuilder = require(GroupsParent.UrlBuilder).UrlBuilder

local string2 = UrlBuilder.fromString("www:communities/{groupId}#!/{tab}")
local string3 = UrlBuilder.fromString("www:communities/{groupId}")

local function getGroupTabUrl(groupId: string, tab: string?)
    if tab then
        return string2({ groupId = groupId, tab = tab })
    end
    return string3({ groupId = groupId })
end

return getGroupTabUrl
