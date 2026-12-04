-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:13Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local FriendsCallingParent = FriendsCalling.Parent

local React = require(FriendsCallingParent.React)

local CallPip = require(FriendsCalling.Components.CallPip.CallPip)
local host = {
    displayOrder = require(FriendsCalling.CallPipDisplayOrder).InApp,
    isInExperience = false,
    followsAppColorMode = true
}

local function AppFriendsCallingCallPip()
    return React.createElement(CallPip, { host = host })
end

return AppFriendsCallingCallPip
