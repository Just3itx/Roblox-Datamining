-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:31:46Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChat = script:FindFirstAncestor("AppChat")
local AppChatParent = AppChat.Parent

local useIsChatBesideSideSheet = require(AppChat.App.useIsChatBesideSideSheet)

local function useDisplayOrderAboveFriendsChat()
    if useIsChatBesideSideSheet() then
        return require(AppChatParent.InExperienceSideSheetStore.Constants).FriendsChatOverlayDisplayOrder
    end

    return nil
end

return useDisplayOrderAboveFriendsChat
