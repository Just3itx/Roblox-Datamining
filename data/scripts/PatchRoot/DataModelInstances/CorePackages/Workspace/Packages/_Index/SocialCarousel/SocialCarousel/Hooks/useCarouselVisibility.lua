-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-04T01:41:40Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local SocialCarouselParent = script:FindFirstAncestor("SocialCarousel").Parent

local React = require(SocialCarouselParent.React)
local RobloxAppHooks = require(SocialCarouselParent.RobloxAppHooks)
local useNavigationFocus = require(SocialCarouselParent.Navigation).useNavigationFocus

local FFlagEnableOnScreenAPIIntegration = require(SocialCarouselParent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local useIsRouteOnScreen = if FFlagEnableOnScreenAPIIntegration then require(SocialCarouselParent.RobloxAppNavigation).useIsRouteOnScreen else nil
local useScreenSize = RobloxAppHooks.useScreenSize

local function useCarouselVisibility(bool1: boolean, tbl1)
    local var1 = if FFlagEnableOnScreenAPIIntegration then useIsRouteOnScreen() else useNavigationFocus()
    local var2 = useScreenSize()

    return React.useCallback(function(): boolean
        if not (bool1 and var1) then
            return false
        end

        local current = if tbl1 then tbl1.current else nil

        if not current then
            return false
        end

        local absolutePositionY = current.AbsolutePosition.Y

        return absolutePositionY + current.AbsoluteSize.Y > 0 and absolutePositionY < var2.Y
    end, {
        tbl1,
        bool1,
        var1,
        var2
    })
end
return useCarouselVisibility
