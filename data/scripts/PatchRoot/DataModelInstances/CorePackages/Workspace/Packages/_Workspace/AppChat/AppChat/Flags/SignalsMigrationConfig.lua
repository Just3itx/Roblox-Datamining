-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:46Z
-- Luau bytecode version: 14 | Luau type version: 3
local FFlagAppChatConversationStore = require(script.Parent.FFlagAppChatConversationStore)
local FFlagAppChatUseFoundationConversationRow = require(script.Parent.FFlagAppChatUseFoundationConversationRow)

local FFlagAppChatReadConversationListFromSignalsStore = require(script.Parent.FFlagAppChatReadConversationListFromSignalsStore)
local FFlagAppChatReadMessageListFromSignalsStore = require(script.Parent.FFlagAppChatReadMessageListFromSignalsStore)
local FFlagAppChatUseViewRecyclerMessageList = require(script.Parent.FFlagAppChatUseViewRecyclerMessageList)
local FFlagAppChatIncrementalPaginationProjection = require(script.Parent.FFlagAppChatIncrementalPaginationProjection)

local shouldUseFoundationConversationRow = FFlagAppChatUseFoundationConversationRow and FFlagAppChatConversationStore

return {
    shouldUseFoundationConversationRow = shouldUseFoundationConversationRow,
    shouldReadConversationListFromSignalsStore = FFlagAppChatReadConversationListFromSignalsStore and shouldUseFoundationConversationRow,
    shouldReadMessageListFromSignalsStore = FFlagAppChatReadMessageListFromSignalsStore,
    shouldUseViewRecyclerMessageList = FFlagAppChatUseViewRecyclerMessageList
        and FFlagAppChatIncrementalPaginationProjection
        and FFlagAppChatReadMessageListFromSignalsStore
}
