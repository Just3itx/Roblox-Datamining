-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T05:52:07Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ExpChatParent = script:FindFirstAncestor("ExpChat").Parent

local TelemetryService = game:GetService("TelemetryService")

local FriendsChatTabName = require(ExpChatParent.FriendsChat.FriendsChatTabName)

local config = {
    eventName = "ExpChatStickyTabStarted",
    backends = { "RobloxTelemetryCounter" },
    lastUpdated = { 2026, 11, 12 },
    description = "The sticky tab observer started, once per join. customFields: tab (the saved tab's category, or none), has_restorable_tab.",
    links = ""
}

local tbl1 = {
    eventName = "ExpChatStickyTabRestored",
    backends = { "RobloxTelemetryCounter" },
    lastUpdated = { 2026, 11, 12 },
    description = "The pending sticky tab was resolved. customFields: tab, outcome (switched/already_on_tab/other_tab_pinned/too_late/developer_default/tab_removed).",
    links = ""
}

local function getTabCategory(str1: string): string -- Luacid: Inlined by compiler; 2 call sites recovered
    if str1 == "RBXGeneral" then
        return "general"
    elseif str1 == "RBXGlobal" then
        return "global"
    end

    if str1 == FriendsChatTabName then
        return "friends"
    end

    if string.sub(str1, 1, 7) == "RBXTeam" then
        return "team"
    end

    if string.sub(str1, 1, 11) == "RBXWhisper:" then
        return "whisper"
    end

    if string.sub(str1, 1, 3) == "RBX" then
        return "other"
    end

    return "developer"
end

local function logCounter(config2, customFields) -- Luacid: Inlined by compiler; 2 call sites recovered
    TelemetryService:LogCounter(config2, { customFields = customFields }, 1)
end

local module = { getTabCategory = getTabCategory }

function module.reportStarted(str1: string?, bool1: boolean)
    logCounter(config, { tab = if str1 then getTabCategory(str1) else "none", has_restorable_tab = tostring(bool1) })
end

function module.reportRestored(str1: string, outcome: string)
    local tbl2 = tbl1
    local tab = getTabCategory(str1)
    logCounter(tbl2, { tab = tab, outcome = outcome })
end

return module
