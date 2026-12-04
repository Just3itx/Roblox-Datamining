-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:15Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local FriendsCallingParent = FriendsCalling.Parent

local _FloatingWindow = require(FriendsCallingParent.FloatingWindow)
local Foundation = require(FriendsCallingParent.Foundation)
local React = require(FriendsCallingParent.React)
local RoactUtils = require(FriendsCallingParent.RoactUtils)
local SignalsReact = require(FriendsCallingParent.SignalsReact)

local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local isCallPipShown = require(FriendsCalling.Utils.isCallPipShown)
local CallPipContainer = require(script.Parent.CallPipContainer)

local ColorMode = Foundation.Enums.ColorMode
local FoundationProvider = Foundation.FoundationProvider
local useSelectedTheme = RoactUtils.Hooks.useSelectedTheme
local useSignalState = SignalsReact.useSignalState

local function CallPip(tbl1)
    local call = useSignalState(GetFriendsCallingStore(false).getCall)
    local var2 = useSelectedTheme()
    local colorMode = if tbl1.host.followsAppColorMode and var2 == "light" then ColorMode.Light else ColorMode.Dark
    local createElement = React.createElement
    local var4 = FoundationProvider
    local tbl2 = { colorMode = colorMode }
    local tbl3 = if call == nil or not isCallPipShown(call) then nil else {
        [call.callId] = React.createElement(CallPipContainer, { call = call, host = tbl1.host })
    }
    return createElement(var4, tbl2, tbl3)
end

return CallPip
