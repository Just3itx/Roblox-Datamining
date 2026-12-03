-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-03T23:51:25Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local Moments = script:FindFirstAncestor("Moments")
local MomentsParent = Moments.Parent

local React = require(MomentsParent.React)

local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)

local Context = React.createContext(0)
local RatioContext = if FFlagMomentsHideNavBarOnScroll then React.createContext(nil) else nil

return {
    Context = Context,
    RatioContext = RatioContext,
    useMomentOverlayInset = function()
        return React.useContext(Context)
    end,
    useMomentOverlayInsetRatio = function()
        if RatioContext == nil then
            return nil
        end

        return React.useContext(RatioContext)
    end,
    mapSlidingInsetPadding = function(arg1, num1: number, num2: number)
        return arg1:map(function(num3: number)
            return UDim.new(0, num2 + math.round(num1 * num3))
        end)
    end
}
