-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:41Z
-- Luau bytecode version: 14 | Luau type version: 3
local AppChat = script:FindFirstAncestor("AppChat")

local FFlagAppChatShareLinkV2Fallbacks = require(AppChat.Flags.FFlagAppChatShareLinkV2Fallbacks)

return game:DefineFastFlag("AppChatGenericShareLinkCard", false) and FFlagAppChatShareLinkV2Fallbacks
