-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:53Z
-- Luau bytecode version: 14 | Luau type version: 3
local AppChatParent = script:FindFirstAncestor("AppChat").Parent
local Signals = require(AppChatParent.Signals)

local createMessageReactionsSheetStore = require(script.createMessageReactionsSheetStore)

return Signals.createComputed(createMessageReactionsSheetStore)
