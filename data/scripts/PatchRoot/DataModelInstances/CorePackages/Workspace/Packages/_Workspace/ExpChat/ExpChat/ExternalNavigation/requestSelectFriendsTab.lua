-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:51:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExpChat = script:FindFirstAncestor("ExpChat")
local ExpChatParent = ExpChat.Parent

local ExpChatShared = require(ExpChatParent.ExpChatShared)
local SharedFlags = require(ExpChatParent.SharedFlags)
local FriendsChatTabName = require(ExpChatParent.FriendsChat.FriendsChatTabName)
local requestSelectTab = require(ExpChat.ExternalNavigation.requestSelectTab)
local selectSelectedTabName = require(ExpChat.selectSelectedTabName)
local logStickyTabsExposure = require(ExpChat.StickyTabs.logStickyTabsExposure)

local FriendsChatChannelSelected = ExpChatShared.Actions.FriendsChatChannelSelected
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local FFlagExpChatStickyTabs = SharedFlags.FFlagExpChatStickyTabs
local FFlagExpChatStickyTabsLogExposure = require(ExpChat.Flags.FFlagExpChatStickyTabsLogExposure)

local function requestSelectFriendsTab(): boolean
    local store = ExpChatShared.context.store
    if store == nil then
        return false
    end

    local var1 = if FFlagExpChatStickyTabs then true else nil
    local var2 = if FFlagExpChatStickyTabs then selectSelectedTabName(store:getState()) else nil

    if not requestSelectTab(FriendsChatTabName, var1) then
        return false
    end
    if FFlagExpChatStickyTabs and FFlagExpChatStickyTabsLogExposure then
        logStickyTabsExposure(FriendsChatTabName, var2)
    end

    if not FFlagExpChatUseChannelTabsStore then
        store:dispatch(FriendsChatChannelSelected(FriendsChatTabName))
    end
    return true
end

return requestSelectFriendsTab
