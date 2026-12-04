-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:16Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local FriendsCallingParent = FriendsCalling.Parent

local FriendsCallingService = game:GetService("FriendsCallingService")

local FloatingWindow = require(FriendsCallingParent.FloatingWindow)
local Foundation = require(FriendsCallingParent.Foundation)
local React = require(FriendsCallingParent.React)
local Responsive = require(FriendsCallingParent.Responsive)
local RobloxAppEnums = require(FriendsCallingParent.RobloxAppEnums)
local RobloxAppHooks = require(FriendsCallingParent.RobloxAppHooks)

local FriendsCallingExternalContext = require(FriendsCalling.Contexts.FriendsCallingExternalContext)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local passInputThrough = require(FriendsCalling.Utils.passInputThrough)
local CollapsedCallOverlay = require(script.Parent.CollapsedCallOverlay)
local ExpandedCallOverlay = require(script.Parent.ExpandedCallOverlay)
local resolveCardLayout = require(script.Parent.resolveCardLayout)
local useCallPipViewModel = require(script.Parent.useCallPipViewModel)

local DeviceOrientationMode = RobloxAppEnums.DeviceOrientationMode
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local useDeviceInsets = Responsive.useDeviceInsets
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local useTokens = Foundation.Hooks.useTokens

local uDim2 = UDim2.fromOffset(120, 160)
local uDim2_2 = UDim2.fromOffset(44, 120)

local function renderStashedContent(arg1, ref: (...any) -> (...any), visiblePixels: number)
    local num1 = uDim2_2.X.Offset - visiblePixels
    local createElement = React.createElement
    local view = Foundation.View
    local tbl1 = {
        ref = ref,
        tag = "size-full col align-x-center align-y-center radius-large clip bg-surface-200 stroke-standard stroke-default",
        testId = "friends-calling-pip-stashed"
    }

    local tbl2 = {
        Padding = React.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, if arg1 ~= FloatingWindow.Edge.Left then 0 else num1),
            PaddingRight = UDim.new(0, if arg1 ~= FloatingWindow.Edge.Right then 0 else num1)
        }),
        Icon = React.createElement(Foundation.Icon, {
            name = if arg1 == FloatingWindow.Edge.Left then Foundation.Enums.IconName.ChevronLargeRight else Foundation.Enums.IconName.ChevronLargeLeft,
            ref = passInputThrough,
            size = Foundation.Enums.IconSize.XLarge
        })
    }
    return createElement(view, tbl1, tbl2)
end

local function noop() end

local function toggleMicrophone(muted: boolean) -- Luacid: Inlined by compiler; 1 call site recovered
    FriendsCallingService:SetMuted(muted)
end

local function toggleConversationAudio(bool1: boolean)
    FriendsCallingService:SetVolume(if bool1 then 0 else 0.5)
end

local function CallPipContainer(tbl1)
    local host = tbl1.host
    local var1 = useCallPipViewModel(tbl1.call)
    local isExpanded = var1.isExpanded
    local isRinging = var1.isRinging
    local participants = var1.participants
    local var2 = useTokens()
    local deviceBounds = useDeviceInsets()
    local isPortrait = useDeviceOrientation() ~= DeviceOrientationMode.Landscape
    local dragInputTarget, var5 = React.useState(nil)
    local onDragInputTarget = React.useCallback(function(arg1)
        var5(arg1)
    end, {})
    local callId = tbl1.call.callId
    local onEndCall = React.useCallback(function()
        FriendsCallingService:EndCall(callId, "LuaEndAction")
    end, { callId })
    local tryMuteExperienceVoice = FriendsCallingExternalContext.useFriendsCallingExternal().tryMuteExperienceVoice
    local status = if var1.selfParticipant then var1.selfParticipant.status else nil

    React.useEffect(function()
        if status == FriendsCallingParticipantStatus.Joined then
            tryMuteExperienceVoice(false)
        end
    end, { status, tryMuteExperienceVoice })
    local onToggleMicrophone = React.useCallback(function(muted: boolean)
        if not muted then
            tryMuteExperienceVoice(true)

            if GetFriendsCallingStore(false).getCallId(false) ~= callId then
                return
            end
        end

        toggleMicrophone(muted)
    end, { callId, tryMuteExperienceVoice })
    local volume = tbl1.call.volume
    local var9, var10 = React.useState(nil)
    local onPlacementChanged = React.useCallback(function(arg1)
        var10(if arg1.kind == FloatingWindow.PlacementKind.Stashed then arg1.edge else nil)
    end, {})
    local var12 = resolveCardLayout({
        deviceBounds = deviceBounds,
        topStaysOpen = host.isInExperience,
        isPortrait = isPortrait,
        edgeMargin = var2.Padding.Medium
    })
    local stashOptions = var12.collapsed.stashOptions
    local element

    if isExpanded then
        element = React.createElement(ExpandedCallOverlay, {
            connectedAt = var1.connectedAt,
            hasRoundedCorners = var12.expanded.hasRoundedCorners,
            isRinging = isRinging,
            onCollapse = var1.onCollapse,
            onDragInputTarget = onDragInputTarget,
            onEndCall = onEndCall,
            onOpenChat = noop,
            onToggleConversationAudio = toggleConversationAudio,
            onToggleMicrophone = onToggleMicrophone,
            participants = participants,
            selfParticipant = var1.selfParticipant,
            callVolume = volume,
            topPadding = var12.expanded.topPadding
        })
    else
        element = React.createElement(CollapsedCallOverlay, {
            isRinging = isRinging,
            onDragInputTarget = onDragInputTarget,
            onToggleConversationAudio = toggleConversationAudio,
            onToggleMicrophone = onToggleMicrophone,
            participant = participants[1],
            selfParticipant = var1.selfParticipant,
            callVolume = volume
        })
    end
    local createElement = React.createElement
    local window = FloatingWindow.Window
    local tbl2 = {
        behavior = if isExpanded then FloatingWindow.Behaviors.Contained else FloatingWindow.Behaviors.CornerDock,
        boundsInsets = if isExpanded then var12.expanded.boundsInsets else var12.collapsed.boundsInsets,
        children = 0,
        displayOrder = 0,
        dragInputTarget = 0,
        dragThreshold = 0,
        draggable = 0,
        enableStash = 0,
        initialCenter = 0,
        onActivated = 0,
        onPlacementChanged = 0,
        screenInsets = 0,
        size = 0,
        stashOptions = 0,
        testId = "friends-calling-pip"
    }

    if var9 ~= nil then
        element = renderStashedContent(var9, onDragInputTarget, stashOptions.visiblePixels)
    end

    tbl2.children = element

    tbl2.displayOrder = host.displayOrder
    tbl2.dragInputTarget = dragInputTarget
    tbl2.dragThreshold = if var9 ~= nil then 10 else nil

    tbl2.draggable = not (isExpanded and isPortrait)
    tbl2.enableStash = not isExpanded
    tbl2.initialCenter = UDim2.fromScale(0.85, 0.2)
    tbl2.onActivated = if isExpanded then nil else var1.onExpand
    tbl2.onPlacementChanged = onPlacementChanged

    tbl2.screenInsets = Enum.ScreenInsets.None
    tbl2.size = if var9 ~= nil then uDim2_2 elseif isExpanded then var12.expanded.size else uDim2

    tbl2.stashOptions = stashOptions
    return createElement(window, tbl2)
end

return CallPipContainer
