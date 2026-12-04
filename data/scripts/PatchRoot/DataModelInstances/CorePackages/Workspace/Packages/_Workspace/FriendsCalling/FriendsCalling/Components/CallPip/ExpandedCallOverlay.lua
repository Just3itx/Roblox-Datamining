-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:18Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local FriendsCallingParent = FriendsCalling.Parent

local Foundation = require(FriendsCallingParent.Foundation)
local React = require(FriendsCallingParent.React)

local CallParticipantCard = require(FriendsCalling.Components.CallParticipant.CallParticipantCard)
local _GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local passInputThrough = require(FriendsCalling.Utils.passInputThrough)

local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local HeaderBar = Foundation.HeaderBar
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local FoundationText = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function useElapsedText(connectedAt: number?)
    local var1, var2 = React.useState(nil)
    React.useEffect(function()
        if connectedAt == nil then
            var2(nil)
            return
        end

        local bool1 = true
        local function tick()
            if not bool1 then
                return
            end
            local num1 = math.max(0, math.floor(os.clock() - connectedAt))
            var2(string.format("%02d:%02d", math.floor(num1 / 60), num1 % 60))
            task.delay(1, tick)
        end
        tick()
        return function()
            bool1 = false
        end
    end, { connectedAt })
    return var1
end

local function ExpandedCallOverlay(tbl1)
    local participant = tbl1.participants[1]
    local var1 = useTokens()
    local selfParticipant = tbl1.selfParticipant
    local bool1 = not (selfParticipant == nil) and selfParticipant.status == FriendsCallingParticipantStatus.Muted
    local bool2 = tbl1.callVolume == 0
    local var2 = useElapsedText(tbl1.connectedAt)
    local var3, ref = React.useState(nil)
    local var5, var4 = React.useState(nil)
    local var7, var8 = React.useBinding(UDim2.fromScale(0, 0))
    React.useLayoutEffect(function()
        if var3 == nil or var5 == nil then
            return
        end

        local var9 = var3
        local var10 = var5
        local function sync() -- Luacid: Inlined by compiler; 1 call site recovered
            local var11 = var10.AbsolutePosition - var9.AbsolutePosition + var10.AbsoluteSize / 2
            var8(UDim2.fromOffset(var11.X, var11.Y))
        end

        sync()
        local connection = var5:GetPropertyChangedSignal("AbsolutePosition"):Connect(sync)
        local connection2 = var5:GetPropertyChangedSignal("AbsoluteSize"):Connect(sync)
        return function()
            connection:Disconnect()
            connection2:Disconnect()
        end
    end, { var3, var5 })
    local createElement = React.createElement
    local var9 = View
    local tbl2 = {
        ref = ref,
        tag = {
            ["size-full bg-surface-100"] = true,
            ["stroke-standard stroke-default radius-large clip"] = tbl1.hasRoundedCorners
        }
    }
    local tbl3 = { Stack = 0, Collapse = 0 }
    local createElement2 = React.createElement
    local var10 = View
    local tbl4 = {
        padding = {
            top = UDim.new(0, tbl1.topPadding)
        },
        ref = tbl1.onDragInputTarget,
        tag = "col align-x-center size-full",
        testId = "friends-calling-pip-drag-target"
    }

    local tbl5 = { Header = 0, Body = 0, Actions = 0 }
    local createElement3 = React.createElement
    local var11 = View
    local tbl6 = { LayoutOrder = 1, ref = passInputThrough, tag = "size-full-0 auto-y" }

    local tbl7 = { Bar = 0 }

    local createElement4 = React.createElement
    local root = HeaderBar.Root
    local tbl8 = { hasBackground = false, testId = "friends-calling-pip-header" }

    local tbl9 = {
        Leading = React.createElement(
            HeaderBar.Leading,
            nil,
            {
                Spacer = React.createElement(View, { ref = var4, tag = "size-1000-1000" })
            }
        ),
        Content = 0,
        Trailing = 0
    }

    local createElement5 = React.createElement
    local content = HeaderBar.Content
    local var12 = nil
    local tbl10 = { Titles = 0 }
    local createElement6 = React.createElement
    local var13 = View
    local tbl11 = { tag = "col align-x-center auto-xy" }

    local tbl12 = {
        Title = React.createElement(FoundationText, {
            LayoutOrder = 1,
            Text = if participant ~= nil then participant.name elseif tbl1.isRinging then "Ringing" else "",
            tag = "auto-xy text-title-large content-emphasis",
            testId = "friends-calling-pip-title"
        }),
        Timer = if var2 == nil then nil else React.createElement(
            FoundationText,
            {
                LayoutOrder = 2,
                Text = var2,
                tag = "auto-xy text-body-medium content-default",
                testId = "friends-calling-pip-timer"
            }
        )
    }
    tbl10.Titles = createElement6(var13, tbl11, tbl12)
    tbl9.Content = createElement5(content, var12, tbl10)

    tbl9.Trailing = React.createElement(HeaderBar.Trailing, nil, { Spacer = React.createElement(View, { tag = "size-1000-1000" }) })
    tbl7.Bar = createElement4(root, tbl8, tbl9)
    tbl5.Header = createElement3(var11, tbl6, tbl7)

    tbl5.Body = React.createElement(
        View,
        {
            LayoutOrder = 2,
            ref = passInputThrough,
            tag = "fill size-full-0 padding-x-xlarge padding-bottom-xxlarge"
        },
        {
            PlayerCard = if participant == nil then nil else React.createElement(CallParticipantCard, {
                userId = participant.userId,
                name = participant.name,
                statusText = participant.statusText,
                isMuted = participant.isMuted,
                isSpeaking = participant.isSpeaking,
                isDimmed = participant.isDimmed,
                showStatusAnimation = participant.showStatusAnimation,
                testId = "friends-calling-pip-player-card"
            })
        }
    )

    local createElement7 = React.createElement
    local var14 = View
    local tbl13 = { LayoutOrder = 3, tag = "auto-xy padding-x-xlarge padding-bottom-xlarge" }

    local tbl14 = { Pill = 0 }
    local createElement8 = React.createElement
    local var15 = View
    local tbl15 = {
        tag = "row align-y-center gap-medium auto-xy padding-medium radius-circle bg-over-media-0"
    }
    local tbl16 = {
        Message = React.createElement(IconButton, {
            LayoutOrder = 1,
            icon = IconName.SpeechBubbleAlignCenter,
            isCircular = true,
            onActivated = tbl1.onOpenChat,
            size = InputSize.Large,
            testId = "friends-calling-pip-message"
        }),
        Speaker = 0,
        Microphone = 0,
        EndCall = 0
    }

    local createElement9 = React.createElement
    local var16 = IconButton
    local tbl17 = {
        LayoutOrder = 2,
        icon = if bool2 then IconName.SpeakerSlash else IconName.Speaker,
        isCircular = true,
        onActivated = 0,
        size = 0,
        testId = "friends-calling-pip-speaker"
    }
    function tbl17.onActivated()
        tbl1.onToggleConversationAudio(not bool2)
    end
    tbl17.size = InputSize.Large
    tbl16.Speaker = createElement9(var16, tbl17)

    local createElement10 = React.createElement
    local var17 = IconButton
    local tbl18 = {
        LayoutOrder = 3,
        icon = if bool1 then IconName.MicrophoneSlash else IconName.Microphone,
        isCircular = true,
        onActivated = 0,
        size = 0,
        testId = "friends-calling-pip-microphone"
    }
    function tbl18.onActivated()
        tbl1.onToggleMicrophone(not bool1)
    end
    tbl18.size = InputSize.Large
    tbl16.Microphone = createElement10(var17, tbl18)

    tbl16.EndCall = React.createElement(View, {
        LayoutOrder = 4,
        onActivated = tbl1.onEndCall,
        tag = "align-x-center align-y-center size-1200-1200 radius-circle bg-system-alert",
        testId = "friends-calling-pip-end-call"
    }, {
        Icon = React.createElement(
            Icon,
            {
                name = IconName.X,
                ref = passInputThrough,
                size = IconSize.Medium,
                style = var1.Color.Extended.White.White_100
            }
        )
    })
    tbl14.Pill = createElement8(var15, tbl15, tbl16)
    tbl5.Actions = createElement7(var14, tbl13, tbl14)
    tbl3.Stack = createElement2(var10, tbl4, tbl5)

    tbl3.Collapse = React.createElement(IconButton, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = var7,
        ZIndex = 2,
        icon = IconName.TwoArrowsToCenter,
        onActivated = tbl1.onCollapse
    })
    return createElement(var9, tbl2, tbl3)
end

return ExpandedCallOverlay
