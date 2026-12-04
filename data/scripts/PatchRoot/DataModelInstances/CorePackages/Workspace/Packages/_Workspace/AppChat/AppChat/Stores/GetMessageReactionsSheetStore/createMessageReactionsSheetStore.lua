-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:55Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChatParent = script:FindFirstAncestor("AppChat").Parent

local Signals = require(AppChatParent.Signals)

local function createMessageReactionsSheetStore()
    local getOpenSheet, var2 = Signals.createSignal(nil)

    return {
        getOpenSheet = getOpenSheet,
        openSheet = function(conversationId: string, messageId: string)
            var2({ conversationId = conversationId, messageId = messageId })
        end,
        closeSheet = function()
            var2(nil)
        end
    }
end
return createMessageReactionsSheetStore
