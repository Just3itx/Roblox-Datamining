-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:26Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local FriendsCallingParent = FriendsCalling.Parent

local React = require(FriendsCallingParent.React)
local Signals = require(FriendsCallingParent.Signals)
local SignalsReact = require(FriendsCallingParent.SignalsReact)

local FFlagFriendsCallingCallPip = require(FriendsCalling.Flags.FFlagFriendsCallingCallPip)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local isCallPipShown = require(FriendsCalling.Utils.isCallPipShown)

local useSignalState = SignalsReact.useSignalState

local signal = Signals.createSignal(nil)

local function useIsCallPipShown()
    local var1 = if FFlagFriendsCallingCallPip then GetFriendsCallingStore(false).getCall else signal

    local var2 = React.useMemo(function()
        return Signals.createComputed(function(arg1)
            return isCallPipShown(var1(arg1))
        end)
    end, { var1 })
    return (useSignalState(var2))
end

return useIsCallPipShown
