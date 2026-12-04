-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:17Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local FriendsCallingParent = FriendsCalling.Parent

local Foundation = require(FriendsCallingParent.Foundation)
local React = require(FriendsCallingParent.React)

local _CallParticipantCard = require(FriendsCalling.Components.CallParticipant.CallParticipantCard)
local ParticipantAvatar = require(FriendsCalling.Components.CallParticipant.ParticipantAvatar)
local _GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local passInputThrough = require(FriendsCalling.Utils.passInputThrough)

local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local AvatarSize = Foundation.Enums.AvatarSize
local IconName = Foundation.Enums.IconName
local IconButton = Foundation.IconButton
local InputSize = Foundation.Enums.InputSize
local FoundationText = Foundation.Text
local View = Foundation.View

local function CollapsedCallOverlay(tbl1)
    local participant = tbl1.participant
    local var1 = if participant ~= nil then participant.showStatusAnimation else tbl1.isRinging
    local selfParticipant = tbl1.selfParticipant
    local bool1 = not (selfParticipant == nil) and selfParticipant.status == FriendsCallingParticipantStatus.Muted
    local bool2 = tbl1.callVolume == 0
    local createElement = React.createElement
    local var2 = View
    local tbl2 = {
        ref = tbl1.onDragInputTarget,
        tag = "col align-x-center align-y-center gap-small size-full padding-medium stroke-standard stroke-default radius-large clip bg-surface-200",
        testId = "friends-calling-pip-drag-target"
    }

    local tbl3 = { Avatar = 0, Actions = 0 }
    local createElement2 = React.createElement
    local var3 = View
    local tbl4 = {
        LayoutOrder = 1,
        ref = passInputThrough,
        Size = UDim2.fromOffset(70, 70)
    }
    local tbl5 = { Content = 0 }
    local element

    if var1 then
        element = React.createElement(FoundationText, {
            Text = if participant == nil then "Ringing" else participant.statusText or "",
            tag = "auto-xy text-body-medium text-align-x-center content-default",
            testId = "friends-calling-pip-ringing"
        })
    elseif participant == nil then
        element = nil
    else
        element = React.createElement(ParticipantAvatar, {
            avatarSize = AvatarSize.XLarge,
            isDimmed = participant.isDimmed,
            isSpeaking = participant.isSpeaking,
            ringSize = 70,
            userId = participant.userId
        })
    end

    tbl5.Content = element
    tbl3.Avatar = createElement2(var3, tbl4, tbl5)
    local var4

    if var1 then
        var4 = nil
    else
        local createElement3 = React.createElement
        local var5 = View
        local tbl6 = {
            LayoutOrder = 2,
            tag = "row align-x-center align-y-center gap-xsmall auto-xy padding-xsmall radius-circle bg-over-media-300"
        }

        local tbl7 = { Speaker = 0, Microphone = 0 }
        local createElement4 = React.createElement
        local var6 = IconButton
        local tbl8 = {
            LayoutOrder = 1,
            icon = if bool2 then IconName.SpeakerSlash else IconName.Speaker,
            isCircular = true,
            onActivated = 0,
            size = 0,
            testId = "friends-calling-pip-speaker"
        }
        function tbl8.onActivated()
            tbl1.onToggleConversationAudio(not bool2)
        end
        tbl8.size = InputSize.Medium
        tbl7.Speaker = createElement4(var6, tbl8)

        local createElement5 = React.createElement
        local var7 = IconButton
        local tbl9 = {
            LayoutOrder = 2,
            icon = if bool1 then IconName.MicrophoneSlash else IconName.Microphone,
            isCircular = true,
            onActivated = 0,
            size = 0,
            testId = "friends-calling-pip-microphone"
        }
        function tbl9.onActivated()
            tbl1.onToggleMicrophone(not bool1)
        end
        tbl9.size = InputSize.Medium
        tbl7.Microphone = createElement5(var7, tbl9)
        var4 = createElement3(var5, tbl6, tbl7)
    end

    tbl3.Actions = var4
    return createElement(var2, tbl2, tbl3)
end

return CollapsedCallOverlay
