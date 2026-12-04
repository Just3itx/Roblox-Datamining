-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:32Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local GroupsParent = script:FindFirstAncestor("Groups").Parent
local var1 = require(GroupsParent.UrlBuilder).UrlBuilder.fromString("www:communities/{groupId}#!/forums/{category}")

local function getGroupPostsUrl(groupId: string, str1: string)
    return var1({ groupId = groupId, category = `category-{str1}` })
end

return getGroupPostsUrl
