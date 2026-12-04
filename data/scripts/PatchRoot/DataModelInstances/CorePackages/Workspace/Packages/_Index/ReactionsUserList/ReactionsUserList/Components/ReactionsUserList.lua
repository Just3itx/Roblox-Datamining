-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T00:32:50Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ReactionsUserListParent = script:FindFirstAncestor("ReactionsUserList").Parent

local React = require(ReactionsUserListParent.React)
local Reactions = require(ReactionsUserListParent.Reactions)
local UserList = require(ReactionsUserListParent.UserList)

local Reaction = Reactions.Reaction
local ReactionSize = Reactions.Enums.ReactionSize
local VerticalUserList = UserList.VerticalUserList.VerticalUserList
local EntityType = UserList.Enums.EntityType

local configs = { showPresence = false, showSubtitle = false }

local function ReactionsUserList(tbl2)
    local localUserId = tbl2.localUserId

    local entities, var2 = React.useMemo(function()
        local tbl3 = {}
        local tbl4 = ({})
        local var1 = nil

        for _, userReaction in tbl2.userReactions do
            local userId = userReaction.userId
            if tbl4[userId] ~= nil then
                continue
            end

            tbl4[userId] = userReaction.reactionType
            local tbl5 = {
                id = userId,
                type = EntityType.User
            }

            if userId == localUserId then
                var1 = tbl5
            else
                table.insert(tbl3, tbl5)
            end
        end

        if var1 then
            table.insert(tbl3, 1, var1)
        end

        return tbl3, tbl4
    end, { tbl2.userReactions, localUserId })

    local renderRow = React.useCallback(function(arg1, arg2)
        local bool1 = arg2.id == localUserId
        return arg1({
            trailingContent = React.createElement(Reaction, { reactionType = var2[arg2.id], size = ReactionSize.Medium }),
            contextualInfo = bool1 and {
                text = tbl2.tapToRemoveText
            } or nil,
            onRowActivated = bool1 and function()
                tbl2.onRemoveReaction()
            end or nil
        })
    end, {
        var2,
        localUserId,
        tbl2.tapToRemoveText,
        tbl2.onRemoveReaction
    })

    local onRowSelected = React.useCallback(function(str1: string)
        if tbl2.onUserSelected then
            tbl2.onUserSelected(str1)
        end
    end, { tbl2.onUserSelected })

    if #entities == 0 then
        return nil
    end

    return React.createElement(VerticalUserList, {
        entities = entities,
        renderRow = renderRow,
        onRowSelected = onRowSelected,
        configs = configs,
        isScrollEnabled = tbl2.isScrollEnabled,
        layoutOrder = tbl2.layoutOrder
    })
end

return ReactionsUserList
