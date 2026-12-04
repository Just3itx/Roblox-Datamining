-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:31:52Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ShareSheet = script:FindFirstAncestor("ShareSheet")
local ShareSheetParent = ShareSheet.Parent

local Signals = require(ShareSheetParent.Signals)
local Recipient = require(ShareSheet.Recipients.Recipient)
local _Types = require(ShareSheet.Types)

local function validateUserId(str1: string) -- Luacid: Inlined by compiler; 1 call site recovered
    if (tonumber(str1) or 0) <= 0 then
        error(`Friends returned an invalid user id: {str1}`)
    end
end

local function areSameRecipients(tbl1, tbl2)
    if #tbl1 ~= #tbl2 then
        return false
    end
    for value, value2 in tbl1 do
        if tbl2[value] ~= value2 then
            return false
        end
    end
    return true
end

local function createFriendRecipientList(tbl1)
    local tbl2 = ({})

    local computed = Signals.createComputed(function(arg1)
        local result = {}
        local tbl3 = ({})

        for _, userId in tbl1.getPage(arg1).userIds do
            validateUserId(userId)

            if tbl3[userId] then
                error(`Duplicate user id in the friends page: {userId}`)
            end
            tbl3[userId] = true
            local var1 = tbl2[userId] or Recipient.fromUserId(userId)
            tbl2[userId] = var1
            table.insert(result, var1)
        end
        return result
    end, areSameRecipients)

    local getResult = Signals.createComputed(function(arg1)
        local page = tbl1.getPage(arg1)
        return {
            recipients = computed(arg1),
            status = page.status,
            nextPageToken = page.nextPageToken,
            isFetchingNextPage = page.isFetchingNextPage
        }
    end)

    return {
        getResult = getResult,
        refresh = tbl1.refresh,
        search = tbl1.search,
        loadMore = function(nextPageToken: string)
            local var1 = getResult(false)
            if var1.nextPageToken == nextPageToken and not var1.isFetchingNextPage then
                tbl1.fetchNextPage()
            end
        end
    }
end

return createFriendRecipientList
