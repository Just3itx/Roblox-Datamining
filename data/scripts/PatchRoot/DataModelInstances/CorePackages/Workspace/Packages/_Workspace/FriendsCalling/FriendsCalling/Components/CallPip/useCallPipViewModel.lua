-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:21Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local FriendsCallingParent = FriendsCalling.Parent

local Cryo = require(FriendsCallingParent.Cryo)
local React = require(FriendsCallingParent.React)
local Signals = require(FriendsCallingParent.Signals)
local SignalsReact = require(FriendsCallingParent.SignalsReact)
local UserProfileStore = require(FriendsCallingParent.UserProfiles.Stores).UserProfileStore

local _CallParticipantCard = require(FriendsCalling.Components.CallParticipant.CallParticipantCard)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local Logger = require(FriendsCalling.Logger)
local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)

local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local FriendsCallingPhase = Enum.FriendsCallingPhase

local useSignalState = SignalsReact.useSignalState

local function isBeingRung(arg1): boolean -- Luacid: Inlined by compiler; 1 call site recovered
    return arg1.status == FriendsCallingParticipantStatus.Ringing
end

local function toCard(arg1, arg2, tbl1)
    local bool1 = arg2.status == FriendsCallingParticipantStatus.Invited
    local bool2 = arg1.phase == FriendsCallingPhase.Ringing
    return {
        userId = arg2.userId,
        name = tbl1[tostring(arg2.userId)] or "",
        statusText = if bool2 then "Ringing" else nil,
        isMuted = arg2.status == FriendsCallingParticipantStatus.Muted,
        isSpeaking = arg2.isSpeaking,
        isDimmed = bool2 or bool1,
        showStatusAnimation = bool2
    }
end

local function toCards(arg1, tbl1)
    local localUserId = getLocalUserId()
    local result = {}
    local tbl2 = {}
    for _, participant in arg1.participants do
        if participant.userId == localUserId then
            continue
        end

        local tbl3 = toCard(arg1, participant, tbl1)

        if isBeingRung(participant) then
            table.insert(result, tbl3)
        else
            table.insert(tbl2, tbl3)
        end
    end

    for _, value in tbl2 do
        table.insert(result, value)
    end
    return result
end

local function getSelfParticipant(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    local localUserId = getLocalUserId()
    for _, participant in arg1.participants do
        if participant.userId == localUserId then
            return participant
        end
    end
    return nil
end

local function useCallPipViewModel(arg1)
    local friendsCallingStore = GetFriendsCallingStore(false)
    local isExpanded = useSignalState(friendsCallingStore.getIsExpanded)
    local var2 = Cryo.List.map(arg1.participants, function(arg2): string
        return tostring(arg2.userId)
    end)
    local str1 = table.concat(var2, ",")

    local var3 = React.useMemo(function()
        local var3 = UserProfileStore.get().fetchNamesByUserIds(var2)
        return Signals.createComputed(function(arg2)
            local result = {}
            for _, value in var3(arg2).data do
                result[value.userId] = value.names.getCombinedName(arg2)
            end
            return result
        end)
    end, { str1 })
    local var4 = useSignalState(var3)
    local bool1 = arg1.phase == FriendsCallingPhase.Active
    local var5, var6 = React.useState(function()
        if bool1 then
            return os.clock()
        end

        return nil
    end)

    if bool1 and var5 == nil then
        var6(os.clock())
    end
    if not bool1 then
        var5 = nil
    end

    local callId = arg1.callId
    local phaseName = arg1.phase.Name
    React.useEffect(function()
        Logger:debug("{} - pip applied: callId={}, phase={}, connectedAt={}", script.Name, callId, phaseName, tostring(var5))
    end, { callId, var5, phaseName })
    return {
        isExpanded = isExpanded,
        onExpand = friendsCallingStore.expand,
        onCollapse = friendsCallingStore.collapse,
        connectedAt = var5,
        isRinging = arg1.phase == FriendsCallingPhase.Ringing,
        participants = toCards(arg1, var4),
        selfParticipant = getSelfParticipant(arg1)
    }
end

return useCallPipViewModel
