-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:57Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local AppChatNetworking = require(AppChatParent.AppChatNetworking)
local var1 = require(AppChat.Logger):new(script.Name)

local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)

local function fetchMessageReactions(str1: string, tbl1)
    return AppChatNetworking.http.GetMessages(nil, str1, tbl1, { include_reactions = true }):andThen(function(arg1)
        if arg1.responseBody then
            GetMessageReactionsStore(false).ingestMessageReactions(arg1.responseBody.messages)
        end
    end):catch(function(arg1)
        var1:warning(
            "Failed to fetch reactions for conversationId: {}, messageIds: {}, error: {}",
            str1,
            table.concat(tbl1, ","),
            tostring(arg1)
        )
    end)
end

return fetchMessageReactions
