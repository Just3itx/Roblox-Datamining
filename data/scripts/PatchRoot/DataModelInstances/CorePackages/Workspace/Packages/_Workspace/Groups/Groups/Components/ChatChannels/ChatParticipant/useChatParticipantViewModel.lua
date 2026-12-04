-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:41:50Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local _ChatParticipantView = require(script.Parent.ChatParticipantView)
local useChatOverflowMenu = require(script.Parent.Parent.useChatOverflowMenu)
local escapeRichText = require(script.Parent.Parent.escapeRichText)

local function useChatParticipantViewModel(tbl1)
    local menu = useChatOverflowMenu(tbl1.overflowActions)
    local icon = tbl1.iconType == "user" and {
        iconType = "user",
        iconTargetId = tbl1.iconTargetId
    }
        or {
            iconType = "role",
            iconText = tbl1.iconText
        }
    return {
        title = tbl1.title,
        titlePill = tbl1.titlePill and {
            label = escapeRichText(tbl1.titlePill.label),
            variant = tbl1.titlePill.variant
        } or nil,
        description = tbl1.description,
        icon = icon,
        ctaButton = tbl1.ctaButton,
        menu = menu,
        LayoutOrder = tbl1.LayoutOrder,
        testId = tbl1.testId or "--groups-chat-participant"
    }
end

return useChatParticipantViewModel
