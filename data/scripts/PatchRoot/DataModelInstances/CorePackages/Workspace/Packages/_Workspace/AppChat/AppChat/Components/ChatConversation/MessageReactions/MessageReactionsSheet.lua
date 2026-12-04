-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:32:05Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent
local UserInputService = game:GetService("UserInputService")

local LocalUserIdStore = require(AppChatParent.LocalUserIdStore).LocalUserIdStore
local useLocalization = require(AppChatParent.Localization).Hooks.useLocalization
local React = require(AppChatParent.React)
local ReactionsUserList = require(AppChatParent.ReactionsUserList)
local Signals = require(AppChatParent.Signals)
local SignalsReact = require(AppChatParent.SignalsReact)

local BackHandlerContext = require(AppChat.Contexts.BackHandlerContext)
local Enums = require(AppChat.MessageData.Enums)
local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)
local GetMessageReactionsSheetStore = require(AppChat.Stores.GetMessageReactionsSheetStore)
local sendMessageReaction = require(AppChat.Stores.GetMessageReactionsStore.sendMessageReaction)
local useSheetUserReactions = require(script.Parent.useSheetUserReactions)

local function closeSheet()
    GetMessageReactionsSheetStore(false).closeSheet()
end

local function OpenSheet(tbl1)
    local userReactions = useSheetUserReactions(tbl1.messageId)
    local var2 = SignalsReact.useSignalState(LocalUserIdStore.getCurrentUserId)
    local var3 = useLocalization({
        title = "Feature.Chat.Label.Reactions",
        removeHint = if UserInputService.TouchEnabled then if UserInputService.MouseEnabled then "Feature.Chat.Label.SelectToRemove" else "Feature.Chat.Label.TapToRemove" else "Feature.Chat.Label.SelectToRemove"
    })

    local var4 = React.useMemo(function()
        return Signals.createComputed(function(arg1): boolean
            local var4 = GetConversationMessageStore(false).getMessage(tbl1.messageId, arg1)
            return var4 == nil or var4.visibility == Enums.MessageVisibility.Hidden
        end)
    end, { tbl1.messageId })
    local var5 = SignalsReact.useSignalState(var4)

    local var6 = React.useContext(BackHandlerContext)
    React.useLayoutEffect(function()
        return var6(closeSheet)
    end, { var6 })

    local onRemoveReaction = React.useCallback(function()
        sendMessageReaction(tbl1.conversationId, tbl1.messageId, nil)
    end, { tbl1.conversationId, tbl1.messageId })

    local createElement = React.createElement
    local reactionsUserListSheet = ReactionsUserList.ReactionsUserListSheet
    local tbl2 = {
        title = var3.title,
        userReactions = userReactions,
        localUserId = 0,
        tapToRemoveText = 0,
        onRemoveReaction = 0,
        onClose = 0
    }

    if var5 then
        var2 = nil
    end

    tbl2.localUserId = var2
    tbl2.tapToRemoveText = var3.removeHint
    tbl2.onRemoveReaction = onRemoveReaction
    tbl2.onClose = closeSheet
    return createElement(reactionsUserListSheet, tbl2)
end

return React.memo(function() -- name: MessageReactionsSheet
    local var1 = SignalsReact.useSignalState(GetMessageReactionsSheetStore(false).getOpenSheet)

    if var1 == nil then
        return nil
    end

    return React.createElement(
        OpenSheet,
        {
            key = var1.messageId,
            conversationId = var1.conversationId,
            messageId = var1.messageId
        }
    )
end)
