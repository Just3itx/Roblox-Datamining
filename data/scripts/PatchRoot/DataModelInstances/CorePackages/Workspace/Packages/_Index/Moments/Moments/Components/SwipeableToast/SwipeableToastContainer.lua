-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:49Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local MomentsParent = script:FindFirstAncestor("Moments").Parent
local React = require(MomentsParent.React)

local SwipeableToastView = require(script.Parent.SwipeableToastView)
local useSwipeableToastViewModel = require(script.Parent.useSwipeableToastViewModel)

local function SwipeableToastContainer(arg1)
    local var1 = useSwipeableToastViewModel(arg1)
    return React.createElement(SwipeableToastView, var1)
end

return SwipeableToastContainer
