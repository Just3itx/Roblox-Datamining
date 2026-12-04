-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:31:50Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local RecipientSource = {
    ChatInbox = "chatInbox",
    OneToOneFriends = "oneToOneFriends",
    SchoolInviteCandidates = "schoolInviteCandidates"
}

local tbl2 = ({})
for _, value in RecipientSource do
    tbl2[value] = true
end

return {
    RecipientSource = RecipientSource,
    DefaultRecipientSource = RecipientSource.ChatInbox,
    isValidRecipientSource = function(str1: string): boolean
        return tbl2[str1] == true
    end
}
