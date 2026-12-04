-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T06:11:20Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local FriendsCallingParent = script:FindFirstAncestor("FriendsCalling").Parent

local Edge = require(FriendsCallingParent.FloatingWindow).Edge

local tbl1 = {
    edges = { Edge.Left, Edge.Right },
    minimumHiddenFraction = 0.25,
    visiblePixels = 28
}

local tbl2 = {
    edges = { Edge.Left },
    minimumHiddenFraction = 0.25,
    visiblePixels = 28
}

local tbl3 = {
    edges = { Edge.Right },
    minimumHiddenFraction = 0.25,
    visiblePixels = 28
}

local function screenEdgeInsets(deviceBounds, edgeMargin: number) -- Luacid: Inlined by compiler; 2 call sites recovered
    return {
        bottom = math.max(deviceBounds.bottom, edgeMargin),
        left = math.max(deviceBounds.left, edgeMargin),
        right = math.max(deviceBounds.right, edgeMargin),
        top = math.max(deviceBounds.top, edgeMargin)
    }
end

local function collapsedStashOptions(deviceBounds, edgeMargin: number) -- Luacid: Inlined by compiler; 1 call site recovered
    local bool1 = edgeMargin < deviceBounds.left and deviceBounds.left > deviceBounds.right
    local bool2 = edgeMargin < deviceBounds.right and deviceBounds.right > deviceBounds.left
    return if bool1 or bool2 then if bool1 then tbl3 else tbl2 else tbl1
end

local function resolveExpandedCard(tbl4)
    if not tbl4.isPortrait then
        return {
            boundsInsets = screenEdgeInsets(tbl4.deviceBounds, tbl4.edgeMargin),
            hasRoundedCorners = true,
            size = UDim2.new(0, 416, 1, 0),
            topPadding = 0
        }
    end

    local top = tbl4.deviceBounds.top
    local topStaysOpen = tbl4.topStaysOpen
    return {
        boundsInsets = {
            bottom = 0,
            left = 0,
            right = 0,
            top = if topStaysOpen then top else 0
        },
        hasRoundedCorners = topStaysOpen,
        size = UDim2.fromScale(1, 1),
        topPadding = if topStaysOpen then 0 else top
    }
end

local function resolveCardLayout(tbl4)
    return {
        collapsed = {
            boundsInsets = screenEdgeInsets(tbl4.deviceBounds, tbl4.edgeMargin),
            stashOptions = collapsedStashOptions(tbl4.deviceBounds, tbl4.edgeMargin)
        },
        expanded = resolveExpandedCard(tbl4)
    }
end

return resolveCardLayout
