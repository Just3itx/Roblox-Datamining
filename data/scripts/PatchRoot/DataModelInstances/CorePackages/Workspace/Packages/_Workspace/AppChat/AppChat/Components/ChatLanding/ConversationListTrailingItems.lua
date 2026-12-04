-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:16Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChatParent = script:FindFirstAncestor("AppChat").Parent

local _FriendsRequests = require(AppChatParent.DataHydration.FriendsRequests)
local _React = require(AppChatParent.React)

local ConversationListItemKind = require(script.Parent.ConversationListItemKind)

return table.freeze({
    sectionHeader = function(str1: string, text: string)
        return {
            id = "trailing:" .. str1,
            kind = ConversationListItemKind.SectionHeader,
            text = text
        }
    end,
    statusText = function(str1: string, text: string)
        return {
            id = "trailing:" .. str1,
            kind = ConversationListItemKind.StatusText,
            text = text
        }
    end,
    suggestedUser = function(tbl1)
        return {
            id = `trailing:suggestedUser:{tbl1.userId}`,
            kind = ConversationListItemKind.SuggestedUser,
            userId = tbl1.userId,
            source = tbl1.source,
            request = tbl1.request
        }
    end
})
