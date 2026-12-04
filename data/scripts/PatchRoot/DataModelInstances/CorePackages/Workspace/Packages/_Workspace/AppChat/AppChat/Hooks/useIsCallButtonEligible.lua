-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:41:48Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local React = require(AppChatParent.React)
local Signals = require(AppChatParent.Signals)
local SignalsReact = require(AppChatParent.SignalsReact)

local ConversationChannels = require(AppChat.Models.ConversationChannels)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local fetchConversationDetailsToSignals = require(AppChat.Stores.Networking.fetchConversationDetailsToSignals)
local ConversationRoduxSeed = require(AppChat.Utils.ConversationRoduxSeed)
local Logger = require(AppChat.Logger)

local FFlagFriendsCallingClientGate_DEV = require(AppChatParent.SharedFlags).FFlagFriendsCallingClientGate_DEV

local function useIsCallButtonEligible(id: string?): boolean
    if not FFlagFriendsCallingClientGate_DEV then
        return false
    end

    local var1 = React.useMemo(function()
        return Signals.createComputed(function(arg1): boolean
            if id == nil then
                return false
            end
            local var1 = GetConversationStore(false).getConversation(id, arg1)
            if var1 == nil or var1.id ~= id then
                var1 = nil
            end

            return not (var1 == nil) and var1.callButtonEligibility == ConversationChannels.CallButtonEligibility.Eligible
        end)
    end, { id or false })
    local var2 = React.useMemo(function()
        return Signals.createComputed(function(arg1): boolean
            if id == nil then
                return false
            end
            local var2 = GetConversationStore(false).getConversation(id, arg1)
            if var2 == nil or var2.id ~= id then
                var2 = nil
            end

            return not ConversationRoduxSeed.isFriendsPlaceholderConversation(id, var2) and (not var2 or var2.callButtonEligibility == nil)
        end)
    end, { id or false })
    local var3 = SignalsReact.useSignalState(var1)
    local var4 = SignalsReact.useSignalState(var2)

    React.useEffect(function()
        if var4 and id then
            fetchConversationDetailsToSignals(id):catch(function(arg1)
                Logger:warning(`Failed to fetch call button eligibility for {id}: {tostring(arg1)}`)
            end)
        end
    end, { id or false, var4 })

    return var3
end

return useIsCallButtonEligible
