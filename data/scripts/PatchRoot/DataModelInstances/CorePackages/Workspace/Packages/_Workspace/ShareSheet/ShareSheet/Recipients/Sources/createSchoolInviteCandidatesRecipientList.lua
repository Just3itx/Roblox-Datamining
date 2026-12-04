-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T09:31:54Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local ShareSheet = script:FindFirstAncestor("ShareSheet")
local ShareSheetParent = ShareSheet.Parent

local LocalUserIdStore = require(ShareSheetParent.LocalUserIdStore).LocalUserIdStore
local SchoolInviteCandidates = require(ShareSheetParent.SchoolInviteCandidates)
local Signals = require(ShareSheetParent.Signals)
local ListRecipientsStatus = require(ShareSheet.Recipients.ListRecipientsStatus)
local _Types = require(ShareSheet.Types)
local createFriendRecipientList = require(script.Parent.createFriendRecipientList)

local function createSchoolInviteCandidatesRecipientList()
    local currentUserId = LocalUserIdStore.getCurrentUserId(false)
    assert(currentUserId ~= "", "School invite candidates require a local user id")
    local inviteCandidatesStore = SchoolInviteCandidates.getInviteCandidatesStore(false)
    local inviteCandidates = inviteCandidatesStore.getInviteCandidates(currentUserId)

    local getPage = Signals.createComputed(function(arg1)
        local var1 = inviteCandidates.data(arg1)
        local userIds = {}
        if var1 ~= nil then
            for _, value in var1 do
                table.insert(userIds, value.userId)
            end
        end
        return {
            userIds = userIds,
            status = if inviteCandidates.status(arg1) == "Failed" then ListRecipientsStatus.Failed elseif var1 == nil then ListRecipientsStatus.Loading else ListRecipientsStatus.Ready,
            nextPageToken = nil,
            isFetchingNextPage = false
        }
    end)

    return createFriendRecipientList({
        getPage = getPage,
        fetchNextPage = function() end,
        refresh = function()
            inviteCandidatesStore.getInviteCandidates(currentUserId)
        end
    })
end

return createSchoolInviteCandidatesRecipientList
