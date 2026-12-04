-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:23Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCallingParent = script:FindFirstAncestor("FriendsCalling").Parent

local React = require(FriendsCallingParent.React)

local Context = React.createContext({
    tryMuteExperienceVoice = function() end
})

return {
    Context = Context,
    useFriendsCallingExternal = function()
        return React.useContext(Context)
    end
}
