-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T03:32:07Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local AppChatParent = script:FindFirstAncestor("AppChat").Parent

local _AppChatNetworking = require(AppChatParent.AppChatNetworking)
local Reactions = require(AppChatParent.Reactions)
local _ReactionsUserList = require(AppChatParent.ReactionsUserList)

local function toSheetUserReactions(tbl1, tbl2, func1: (...any) -> (...any))
    local tbl3 = ({})
    for _, value in tbl1 do
        local var1 = func1(value.emote_id)
        if var1 == nil then
            continue
        end

        local var2 = tbl3[var1] or {}
        tbl3[var1] = var2
        local reactionsPage = value.reactions_page
        if reactionsPage ~= nil then
            table.move(reactionsPage.reactors, 1, #reactionsPage.reactors, #var2 + 1, var2)
        end
    end

    local result = {}
    for _, reactionType in Reactions.Utils.getTopReactions(tbl2, math.huge).reactions do
        local var1 = tbl3[reactionType] or {}

        for i = #var1, 1, -1 do
            table.insert(result, { userId = tostring(var1[i].user_id), reactionType = reactionType })
        end
    end

    return result
end

return toSheetUserReactions
