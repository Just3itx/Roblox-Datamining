-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:32:08Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local React = require(AppChatParent.React)
local _ReactionsUserList = require(AppChatParent.ReactionsUserList)
local Signals = require(AppChatParent.Signals)
local SignalsReact = require(AppChatParent.SignalsReact)

local GetEmojiSetsStore = require(AppChat.Stores.GetEmojiSetsStore)
local GetMessageReactionsViewModelStore = require(AppChat.Stores.GetMessageReactionsViewModelStore)
local toSheetUserReactions = require(script.Parent.toSheetUserReactions)

local function useSheetUserReactions(str1: string)
    local var1 = React.useMemo(function()
        local messageReactionsViewModelStore = GetMessageReactionsViewModelStore(false)
        local displayReactions = messageReactionsViewModelStore.getDisplayReactions(str1)
        local reactionCounts = messageReactionsViewModelStore.getReactionCounts(str1)
        return Signals.createComputed(function(arg1)
            local emojiSetsStore = GetEmojiSetsStore(arg1)
            return toSheetUserReactions(displayReactions(arg1), reactionCounts(arg1) or {}, function(str2: string)
                return emojiSetsStore.getReactionType(str2, arg1)
            end)
        end)
    end, { str1 })

    return (SignalsReact.useSignalState(var1))
end

return useSheetUserReactions
