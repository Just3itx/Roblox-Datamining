-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:42:03Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local FFlagFriendsCallingClientGate_DEV = require(AppChatParent.SharedFlags).FFlagFriendsCallingClientGate_DEV

local Logger = require(AppChat.Logger)

local function startConversationCall(conversationId: string)
    if not FFlagFriendsCallingClientGate_DEV then
        return
    end

    local FriendsCallingService = game:GetService("FriendsCallingService")
    local success, result = pcall(function()
        FriendsCallingService:StartCall({ conversationId = conversationId })
    end)

    if not success then
        Logger:debug(`FriendsCallingService:StartCall failed: {tostring(result)}`)
    end
end

return startConversationCall
