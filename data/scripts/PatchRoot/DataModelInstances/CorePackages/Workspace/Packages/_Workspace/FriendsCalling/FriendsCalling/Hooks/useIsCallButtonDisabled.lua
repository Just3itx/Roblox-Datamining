-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:25Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCalling = script:FindFirstAncestor("FriendsCalling")

local useIsCallPipShown = require(FriendsCalling.Hooks.useIsCallPipShown)

local function useIsCallButtonDisabled()
    return useIsCallPipShown()
end

return useIsCallButtonDisabled
