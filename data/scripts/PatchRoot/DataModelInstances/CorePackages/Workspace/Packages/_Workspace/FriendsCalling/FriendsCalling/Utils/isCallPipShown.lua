-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:30Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCalling = script:FindFirstAncestor("FriendsCalling")

local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)

local FriendsCallingPhase = Enum.FriendsCallingPhase

local function isRingingForSomeoneElse(tbl1): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    local initiatorUserId = tbl1.initiatorUserId
    return tbl1.phase == FriendsCallingPhase.Ringing and initiatorUserId ~= 0 and initiatorUserId ~= getLocalUserId()
end

local function isCallPipShown(tbl1): boolean
    return not (tbl1 == nil) and not isRingingForSomeoneElse(tbl1)
end

return isCallPipShown
