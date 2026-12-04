-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:59Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local AppChatNetworking = require(AppChatParent.AppChatNetworking)
local LocalUserIdStore = require(AppChatParent.LocalUserIdStore).LocalUserIdStore
local Promise = require(AppChatParent.Promise)
local var1 = require(AppChat.Logger):new(script.Name)

local GetMessageReactionsStore = require(AppChat.Stores.GetMessageReactionsStore)
local applyPendingReaction = require(AppChat.Stores.GetMessageReactionsViewModelStore.applyPendingReaction)
local fetchMessageReactions = require(script.Parent.fetchMessageReactions)

local tbl1 = ({})

local function getStoredEmoteId(str1: string) -- Luacid: Inlined by compiler; 1 call site recovered
    local var2 = GetMessageReactionsStore(false).getMessageReactions(str1, false)
    if var2 == nil then
        return nil
    end
    for _, reaction in var2.reactions do
        if reaction.has_user_reacted then
            return reaction.emote_id
        end
    end
    return nil
end

local function sendRequest(conversationId: string, str1: string, sentEmoteId: string?)
    local storedEmoteId = getStoredEmoteId(str1)

    if sentEmoteId ~= nil then
        return AppChatNetworking.http.SetMessagesReactions(nil, conversationId, str1, sentEmoteId, storedEmoteId)
    end
    return AppChatNetworking.http.RemoveMessagesReactions(nil, conversationId, str1, storedEmoteId)
end

local function clearPendingAfterRefetch(str1: string, tbl2)
    fetchMessageReactions(tbl2.conversationId, { str1 }):finally(function()
        if tbl1[str1] ~= tbl2 then
            return
        end
        tbl1[str1] = nil

        GetMessageReactionsStore(false).setPendingReaction(str1, nil)
    end)
end

local var2 = nil

local function onRequestFinished(str1: string, tbl2, bool1: boolean)
    tbl2.isSending = false

    local messageReactionsStore = GetMessageReactionsStore(false)
    local messageReactions = messageReactionsStore.getMessageReactions(str1, false)
    local pending = if messageReactions then messageReactions.pending else nil

    if messageReactions == nil or pending == nil then
        tbl1[str1] = nil
        return
    end

    if bool1 then
        local var3 = tonumber(LocalUserIdStore.getCurrentUserId(false))
        local tbl3 = {
            reactions = messageReactions.reactions,
            pending = {
                emoteId = tbl2.sentEmoteId
            }
        }
        messageReactionsStore.setConfirmedReactions(str1, applyPendingReaction(tbl3, var3))
    end

    if pending.emoteId ~= tbl2.sentEmoteId then
        var2(str1, tbl2, pending.emoteId)
        return
    end

    if bool1 then
        clearPendingAfterRefetch(str1, tbl2)
        return
    end
    tbl1[str1] = nil
    messageReactionsStore.setPendingReaction(str1, nil)
    fetchMessageReactions(tbl2.conversationId, { str1 })
end

var2 = function(str1: string, tbl2, sentEmoteId: string?)
    tbl2.isSending = true
    tbl2.sentEmoteId = sentEmoteId
    Promise.try(function()
        return sendRequest(tbl2.conversationId, str1, sentEmoteId)
    end):andThen(function()
        onRequestFinished(str1, tbl2, true)
    end, function(arg1)
        var1:warning(
            "Failed to update reaction for conversationId: {}, messageId: {}, emoteId: {}, error: {}",
            tbl2.conversationId,
            str1,
            sentEmoteId,
            tostring(arg1)
        )
        onRequestFinished(str1, tbl2, false)
    end)
end

local function sendMessageReaction(conversationId: string, str1: string, emoteId: string?)
    GetMessageReactionsStore(false).setPendingReaction(str1, { emoteId = emoteId })

    local var3 = tbl1[str1]
    if var3 and var3.isSending then
        return
    end

    local tbl2 = { conversationId = conversationId, isSending = false, sentEmoteId = nil }

    tbl1[str1] = tbl2
    var2(str1, tbl2, emoteId)
end

return sendMessageReaction
